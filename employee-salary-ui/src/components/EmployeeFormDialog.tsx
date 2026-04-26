import { Dialog, DialogActions, DialogContent, DialogTitle, Button, Grid, MenuItem, TextField } from "@mui/material";
import { useEffect, useState } from "react";
import type { Employee, EmployeeFormData } from "../types/employee";

const employmentTypes = [
  { value: "full_time", label: "Full Time" },
  { value: "part_time", label: "Part Time" },
  { value: "contractor", label: "Contractor" },
  { value: "intern", label: "Intern" }
] as const;

const defaultForm: EmployeeFormData = {
  full_name: "",
  job_title: "",
  country: "",
  department: "",
  employment_type: "full_time",
  email: "",
  hire_date: "",
  salary: ""
};

interface Props {
  open: boolean;
  employee?: Employee;
  loading?: boolean;
  onClose: () => void;
  onSubmit: (payload: EmployeeFormData) => void;
}

export function EmployeeFormDialog({ open, employee, loading = false, onClose, onSubmit }: Props) {
  const [form, setForm] = useState<EmployeeFormData>(defaultForm);

  useEffect(() => {
    if (!employee) {
      setForm(defaultForm);
      return;
    }
    setForm({
      full_name: employee.full_name,
      job_title: employee.job_title,
      country: employee.country,
      department: employee.department,
      employment_type: employee.employment_type,
      email: employee.email,
      hire_date: employee.hire_date,
      salary: employee.salary
    });
  }, [employee, open]);

  const setField = (key: keyof EmployeeFormData, value: string) => {
    setForm((prev) => ({ ...prev, [key]: value }));
  };

  return (
    <Dialog open={open} onClose={onClose} fullWidth maxWidth="md">
      <DialogTitle>{employee ? "Edit Employee" : "Add Employee"}</DialogTitle>
      <DialogContent>
        <Grid container spacing={2} sx={{ mt: 0.5 }}>
          <Grid item xs={12} md={6}><TextField fullWidth label="Full Name" value={form.full_name} onChange={(e) => setField("full_name", e.target.value)} /></Grid>
          <Grid item xs={12} md={6}><TextField fullWidth label="Email" value={form.email} onChange={(e) => setField("email", e.target.value)} /></Grid>
          <Grid item xs={12} md={6}><TextField fullWidth label="Job Title" value={form.job_title} onChange={(e) => setField("job_title", e.target.value)} /></Grid>
          <Grid item xs={12} md={6}><TextField fullWidth label="Department" value={form.department} onChange={(e) => setField("department", e.target.value)} /></Grid>
          <Grid item xs={12} md={6}><TextField fullWidth label="Country" value={form.country} onChange={(e) => setField("country", e.target.value)} /></Grid>
          <Grid item xs={12} md={6}>
            <TextField select fullWidth label="Employment Type" value={form.employment_type} onChange={(e) => setField("employment_type", e.target.value)}>
              {employmentTypes.map((item) => (
                <MenuItem key={item.value} value={item.value}>{item.label}</MenuItem>
              ))}
            </TextField>
          </Grid>
          <Grid item xs={12} md={6}><TextField fullWidth type="date" label="Hire Date" InputLabelProps={{ shrink: true }} value={form.hire_date} onChange={(e) => setField("hire_date", e.target.value)} /></Grid>
          <Grid item xs={12} md={6}><TextField fullWidth type="number" label="Salary" value={form.salary} onChange={(e) => setField("salary", e.target.value)} /></Grid>
        </Grid>
      </DialogContent>
      <DialogActions>
        <Button onClick={onClose}>Cancel</Button>
        <Button onClick={() => onSubmit(form)} variant="contained" disabled={loading}>
          {employee ? "Save changes" : "Create"}
        </Button>
      </DialogActions>
    </Dialog>
  );
}
