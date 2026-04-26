import { useMemo, useState } from "react";
import { useMutation, useQuery, useQueryClient } from "@tanstack/react-query";
import {
  Box, Button, Card, CardContent, Dialog, DialogActions, DialogContent, DialogTitle, IconButton, Stack, Table,
  TableBody, TableCell, TableHead, TableRow, TextField, Typography, Pagination
} from "@mui/material";
import DeleteIcon from "@mui/icons-material/Delete";
import EditIcon from "@mui/icons-material/Edit";
import type { Employee } from "../types/employee";
import { createEmployee, deleteEmployee, listEmployees, updateEmployee } from "../api/employees";
import { EmployeeFormDialog } from "../components/EmployeeFormDialog";

export function EmployeesPage() {
  const queryClient = useQueryClient();
  const [page, setPage] = useState(1);
  const [filters, setFilters] = useState({ q: "", country: "", job_title: "" });
  const [editEmployee, setEditEmployee] = useState<Employee | undefined>();
  const [isFormOpen, setIsFormOpen] = useState(false);
  const [deleteId, setDeleteId] = useState<number | null>(null);

  const employeeQuery = useQuery({
    queryKey: ["employees", page, filters],
    queryFn: () => listEmployees({ page, per_page: 15, ...filters })
  });

  const createMutation = useMutation({
    mutationFn: createEmployee,
    onSuccess: async () => {
      await queryClient.invalidateQueries({ queryKey: ["employees"] });
      setIsFormOpen(false);
    }
  });

  const updateMutation = useMutation({
    mutationFn: (payload: { id: number; body: Parameters<typeof updateEmployee>[1] }) => updateEmployee(payload.id, payload.body),
    onSuccess: async () => {
      await queryClient.invalidateQueries({ queryKey: ["employees"] });
      setIsFormOpen(false);
      setEditEmployee(undefined);
    }
  });

  const deleteMutation = useMutation({
    mutationFn: deleteEmployee,
    onSuccess: async () => {
      await queryClient.invalidateQueries({ queryKey: ["employees"] });
      setDeleteId(null);
    }
  });

  const tableRows = useMemo(() => employeeQuery.data?.data ?? [], [employeeQuery.data]);

  return (
    <Stack spacing={3}>
      <Stack direction="row" justifyContent="space-between" alignItems="center">
        <Typography variant="h4">Employees</Typography>
        <Button variant="contained" onClick={() => { setEditEmployee(undefined); setIsFormOpen(true); }}>Add Employee</Button>
      </Stack>

      <Card>
        <CardContent>
          <Stack direction={{ xs: "column", md: "row" }} spacing={2}>
            <TextField label="Search name or email" value={filters.q} onChange={(e) => setFilters((p) => ({ ...p, q: e.target.value }))} fullWidth />
            <TextField label="Country" value={filters.country} onChange={(e) => setFilters((p) => ({ ...p, country: e.target.value }))} fullWidth />
            <TextField label="Job Title" value={filters.job_title} onChange={(e) => setFilters((p) => ({ ...p, job_title: e.target.value }))} fullWidth />
          </Stack>
        </CardContent>
      </Card>

      <Card>
        <CardContent>
          <Table size="small">
            <TableHead>
              <TableRow>
                <TableCell>Name</TableCell>
                <TableCell>Title</TableCell>
                <TableCell>Department</TableCell>
                <TableCell>Country</TableCell>
                <TableCell align="right">Salary</TableCell>
                <TableCell>Actions</TableCell>
              </TableRow>
            </TableHead>
            <TableBody>
              {tableRows.map((employee) => (
                <TableRow key={employee.id}>
                  <TableCell>{employee.full_name}</TableCell>
                  <TableCell>{employee.job_title}</TableCell>
                  <TableCell>{employee.department}</TableCell>
                  <TableCell>{employee.country}</TableCell>
                  <TableCell align="right">{employee.salary}</TableCell>
                  <TableCell>
                    <IconButton onClick={() => { setEditEmployee(employee); setIsFormOpen(true); }}><EditIcon /></IconButton>
                    <IconButton onClick={() => setDeleteId(employee.id)} color="error"><DeleteIcon /></IconButton>
                  </TableCell>
                </TableRow>
              ))}
            </TableBody>
          </Table>

          <Box sx={{ mt: 2, display: "flex", justifyContent: "center" }}>
            <Pagination
              page={page}
              count={employeeQuery.data?.meta.total_pages ?? 1}
              onChange={(_, nextPage) => setPage(nextPage)}
            />
          </Box>
        </CardContent>
      </Card>

      <EmployeeFormDialog
        open={isFormOpen}
        employee={editEmployee}
        loading={createMutation.isPending || updateMutation.isPending}
        onClose={() => { setIsFormOpen(false); setEditEmployee(undefined); }}
        onSubmit={(payload) => {
          if (editEmployee) {
            updateMutation.mutate({ id: editEmployee.id, body: payload });
          } else {
            createMutation.mutate(payload);
          }
        }}
      />

      <Dialog open={deleteId !== null} onClose={() => setDeleteId(null)}>
        <DialogTitle>Delete employee?</DialogTitle>
        <DialogContent>This action cannot be undone.</DialogContent>
        <DialogActions>
          <Button onClick={() => setDeleteId(null)}>Cancel</Button>
          <Button color="error" onClick={() => deleteId && deleteMutation.mutate(deleteId)}>Delete</Button>
        </DialogActions>
      </Dialog>
    </Stack>
  );
}
