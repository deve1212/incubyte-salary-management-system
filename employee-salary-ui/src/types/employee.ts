export type EmploymentType = "full_time" | "part_time" | "contractor" | "intern";

export interface Employee {
  id: number;
  full_name: string;
  job_title: string;
  country: string;
  department: string;
  employment_type: EmploymentType;
  email: string;
  hire_date: string;
  salary: string;
}

export interface EmployeeFormData {
  full_name: string;
  job_title: string;
  country: string;
  department: string;
  employment_type: EmploymentType;
  email: string;
  hire_date: string;
  salary: string;
}

export interface EmployeeListResponse {
  data: Employee[];
  meta: {
    page: number;
    per_page: number;
    total_count: number;
    total_pages: number;
  };
}
