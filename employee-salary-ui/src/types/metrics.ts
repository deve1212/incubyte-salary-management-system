export interface CountryMetrics {
  country: string;
  employee_count: number;
  min: string;
  max: string;
  average: string;
  median: string;
}

export interface JobTitleMetrics {
  job_title: string;
  country: string | null;
  employee_count: number;
  average: string;
  min: string;
  max: string;
}

export interface TopJobTitle {
  job_title: string;
  employee_count: number;
  average: string;
}

export interface TopJobTitlesResponse {
  country: string;
  top_job_titles: TopJobTitle[];
}
