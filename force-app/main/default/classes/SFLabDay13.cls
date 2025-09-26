public with sharing class SFLabDay13 {

    public interface IVehicle {
        String startEngine();
        Integer getMaxSpeed();
    }

    public abstract class VehicleDesign {
        public String brand;
        public String model;
        public String fuelType;
        
        public VehicleDesign(String vehicleBrand, String vehicleModel, String fuel) {
            this.brand = vehicleBrand;
            this.model = vehicleModel;
            this.fuelType = fuel;
        }
        
        public abstract String getMaintenance();
        
        // Concrete method all vehicles can use
        public void displayInfo() {
            System.debug('Vehicle: ' + brand + ' ' + model + ' (Fuel: ' + fuelType + ')');
        }
        
        public String getFullName() {
            return brand + ' ' + model;
        }
    }

    public virtual class BasicTransport {
        public Integer yearMade;
        
        public BasicTransport(Integer year) {
            this.yearMade = year;
        }
        
        public virtual String checkOil() {
            return 'Oil level is normal';
        }
        
        public virtual String scheduleService() {
            return 'Service scheduled in 30 days';
        }
        
        // Method that shouldn't be overridden
        public void logUsage() {
            System.debug('Vehicle usage logged at ' + DateTime.now());
        }
    }

    public class Car extends VehicleDesign implements IVehicle {
        public Integer numDoors;
        
        public Car(String brand, String model, Integer doors) {
            super(brand, model, 'Gasoline');
            this.numDoors = doors;
        }
        
        public String startEngine() {
            return 'Car engine started with key';
        }
        
        public Integer getMaxSpeed() {
            return 120;
        }
        
        public override String getMaintenance() {
            return '**Car maintenance info**';
        }
    }


    public class Motorcycle extends VehicleDesign implements IVehicle {
        public Motorcycle(String brand, String model) {
            super(brand, model, 'Gasoline');
        }
        
        public String startEngine() {
            return 'Motorcycle kicked to start';
        }
        
        public Integer getMaxSpeed() {
            return 180;
        }

        public override String getMaintenance() {
            return '**Motorcycle maintenance info**';
        }
    }


    public class Airplane extends BasicTransport implements IVehicle {
        public String model;

        public Airplane(String model, Integer year) {
            super(year);
            this.model = model;
        }
        
        public String startEngine() {
            return 'Broooooooom-poooooom';
        }
        
        public Integer getMaxSpeed() {
            return 500;
        }
        
        public override String checkOil() {
            return 'Hydraulic fluid checked';
        }
    }
}