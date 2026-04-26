import { render, screen } from "@testing-library/react";
import { EmployeeFormDialog } from "./EmployeeFormDialog";

describe("EmployeeFormDialog", () => {
  it("renders create form fields", () => {
    render(<EmployeeFormDialog open onClose={() => undefined} onSubmit={() => undefined} />);

    expect(screen.getByLabelText("Full Name")).toBeInTheDocument();
    expect(screen.getByLabelText("Email")).toBeInTheDocument();
    expect(screen.getByLabelText("Salary")).toBeInTheDocument();
  });
});
