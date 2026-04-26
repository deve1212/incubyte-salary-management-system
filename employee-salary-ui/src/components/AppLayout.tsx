import { AppBar, Box, Button, Container, Toolbar, Typography } from "@mui/material";
import { Link, Outlet, useLocation } from "react-router-dom";

export function AppLayout() {
  const location = useLocation();
  return (
    <Box sx={{ minHeight: "100vh", backgroundColor: "#f7f7f7" }}>
      <AppBar position="static">
        <Toolbar>
          <Typography variant="h6" sx={{ flexGrow: 1 }}>
            Salary Management
          </Typography>
          <Button color="inherit" component={Link} to="/" variant={location.pathname === "/" ? "outlined" : "text"}>
            Employees
          </Button>
          <Button color="inherit" component={Link} to="/insights" variant={location.pathname === "/insights" ? "outlined" : "text"}>
            Insights
          </Button>
        </Toolbar>
      </AppBar>
      <Container sx={{ py: 4 }}>
        <Outlet />
      </Container>
    </Box>
  );
}
