import { api } from "./client";
import type { Employee, EmployeeFormData, EmployeeListResponse } from "../types/employee";

export async function listEmployees(params: {
  page: number;
  per_page: number;
  country?: string;
  job_title?: string;
  q?: string;
}): Promise<EmployeeListResponse> {
  const response = await api.get<EmployeeListResponse>("/employees", { params });
  return response.data;
}

export async function getEmployee(id: number): Promise<Employee> {
  const response = await api.get<Employee>(`/employees/${id}`);
  return response.data;
}

export async function createEmployee(payload: EmployeeFormData): Promise<Employee> {
  const response = await api.post<Employee>("/employees", { employee: payload });
  return response.data;
}

export async function updateEmployee(id: number, payload: EmployeeFormData): Promise<Employee> {
  const response = await api.put<Employee>(`/employees/${id}`, { employee: payload });
  return response.data;
}

export async function deleteEmployee(id: number): Promise<void> {
  await api.delete(`/employees/${id}`);
}
