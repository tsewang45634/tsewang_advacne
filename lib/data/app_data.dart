// For now the app keeps its data here, in memory.
// Later (step 6) this data will come from the cloud database.

// ---------- Users ----------
import 'package:gharmanager_advance/models/booking.dart';
import 'package:gharmanager_advance/models/hotel.dart';
import 'package:gharmanager_advance/models/admin_hotel.dart';
import 'package:gharmanager_advance/models/apartment.dart';
import 'package:gharmanager_advance/models/owner_booking.dart';
import 'package:gharmanager_advance/models/report_booking.dart';
import 'package:gharmanager_advance/models/staff.dart';
import 'package:gharmanager_advance/models/user.dart';

List<User> users = [
  User(
    name: "Tsewang Bista",
    email: "guest@ghar.com",
    phone: "9873635425",
    password: "123456",
    role: "Guest",
    paymentMethod: "esewa",
  ),
  User(
    name: "Nima Tamang",
    email: "owner@ghar.com",
    phone: "9801220014",
    password: "123456",
    role: "Hotel Owner",
    paymentMethod: "esewa",
  ),
  User(
    name: "Admin",
    email: "admin@ghar.com",
    phone: "9800000000",
    password: "123456",
    role: "Admin",
    paymentMethod: "esewa",
  ),
];

// The person who is logged in right now
User? currentUser;

// ---------- Hotels ----------
const Hotel annapurna = Hotel(
  name: "Hotel Annapurna",
  city: "Pokhara",
  floor: 1,
  price: "3,500",
  maxGuests: 2,
);

const Hotel boudhaStay = Hotel(
  name: "Boudha stay",
  city: "Kathmandu",
  floor: 1,
  price: "3,500",
  maxGuests: 2,
);

const Hotel himalayaRetreat = Hotel(
  name: "Himalaya Retreat",
  city: "Pokhara",
  floor: 1,
  price: "3,500",
  maxGuests: 2,
);

const Hotel lakesideInn = Hotel(
  name: "Lakeside inn",
  city: "Pokhara",
  floor: 1,
  price: "3,500",
  maxGuests: 2,
);

// ---------- Guest data ----------
List<Booking> bookings = [
  Booking(
    hotel: annapurna,
    checkIn: "Fri 20 Dec, 2pm",
    checkOut: "Fri 30 Dec, 11am",
    status: "Confirmed",
  ),
  Booking(
    hotel: boudhaStay,
    checkIn: "Mon 2 Dec, 2pm",
    checkOut: "Wed 4 Dec, 11am",
    status: "Completed",
  ),
  Booking(
    hotel: himalayaRetreat,
    checkIn: "Sat 9 Nov, 2pm",
    checkOut: "Tue 12 Nov, 11am",
    status: "Completed",
  ),
  Booking(
    hotel: lakesideInn,
    checkIn: "Thu 26 Dec, 2pm",
    checkOut: "Sun 29 Dec, 11am",
    status: "Pending",
  ),
];

List<Hotel> savedHotels = [lakesideInn, himalayaRetreat, boudhaStay];

// ---------- Hotel owner data ----------
// The owner's hotel
const String ownerHotelName = "Lakeside Apartments";
const String ownerHotelCity = "Pokhara";

List<Apartment> apartments = [
  Apartment(
    number: "A01",
    type: "2BHK",
    floor: 4,
    price: "6,500",
    maxGuests: 4,
    status: "Occupied",
  ),
  Apartment(
    number: "A02",
    type: "1BHK",
    floor: 4,
    price: "4,300",
    maxGuests: 2,
    status: "Available",
  ),
  Apartment(
    number: "A03",
    type: "Studio",
    floor: 3,
    price: "3,500",
    maxGuests: 2,
    status: "Available",
  ),
  Apartment(
    number: "A04",
    type: "2BHK",
    floor: 3,
    price: "6,500",
    maxGuests: 4,
    status: "Maintenance",
  ),
  Apartment(
    number: "A05",
    type: "1BHK",
    floor: 2,
    price: "4,300",
    maxGuests: 2,
    status: "Occupied",
  ),
];

List<OwnerBooking> ownerBookings = [
  OwnerBooking(
    id: "BK-1032",
    guestName: "Tsewang Bista",
    phone: "9873635425",
    email: "guest@ghar.com",
    apartmentNo: "A02",
    dates: "22 Dec – 26 Dec",
    amount: "17,200",
    isToday: true,
    status: "Confirmed",
    payment: "Paid",
  ),
  OwnerBooking(
    id: "BK-1033",
    guestName: "Sumit Sharu",
    phone: "9801220014",
    email: "sumit@gmail.com",
    apartmentNo: "A03",
    dates: "22 Dec – 24 Dec",
    amount: "7,000",
    isToday: true,
    status: "Confirmed",
    payment: "Unpaid",
  ),
  OwnerBooking(
    id: "BK-1028",
    guestName: "Nima Tamang",
    phone: "9812345678",
    email: "nima@gmail.com",
    apartmentNo: "A01",
    dates: "20 Dec – 27 Dec",
    amount: "45,500",
    isToday: false,
    status: "Checked-in",
    payment: "Partly paid",
  ),
  OwnerBooking(
    id: "BK-1021",
    guestName: "Mishan Rai",
    phone: "9845123456",
    email: "mishan@gmail.com",
    apartmentNo: "A05",
    dates: "15 Dec – 18 Dec",
    amount: "12,900",
    isToday: false,
    status: "Checked-out",
    payment: "Paid",
  ),
];

List<Staff> staffList = [
  Staff(
    name: "Tsewang Bista",
    phone: "9801220014",
    email: "tsewang@apartment.com",
    role: "Manager",
  ),
  Staff(
    name: "Sumit Sharu",
    phone: "9801220015",
    email: "sumit@apartment.com",
    role: "Reception",
  ),
  Staff(
    name: "Samir Gurung",
    phone: "9801220016",
    email: "samir@apartment.com",
    role: "Cleaning",
  ),
  Staff(
    name: "Nima Sherpa",
    phone: "9801220017",
    email: "nima@apartment.com",
    role: "Helper",
  ),
];

// Inventory problems shown on the owner dashboard.
// The two lists go together: item 0 has problem 0, item 1 has problem 1.
List<String> inventoryItems = ["A01 · Kettle", "A01 · Towel set"];
List<String> inventoryProblems = ["Damaged", "Missing"];

// ---------- Admin data ----------
List<AdminHotel> adminHotels = [
  AdminHotel(
    name: "Lakeside Apartments",
    city: "Pokhara",
    owner: "Nima Tamang",
    rooms: 5,
    price: "3,500",
    documentsComplete: true,
    status: "Active",
  ),
  AdminHotel(
    name: "Hotel Annapurna",
    city: "Pokhara",
    owner: "Tashi Lama",
    rooms: 12,
    price: "3,500",
    documentsComplete: true,
    status: "Active",
  ),
  AdminHotel(
    name: "Boudha stay",
    city: "Kathmandu",
    owner: "Pema Sherpa",
    rooms: 8,
    price: "3,500",
    documentsComplete: true,
    status: "Suspended",
  ),
  AdminHotel(
    name: "Lakeside inn",
    city: "Pokhara",
    owner: "Sumit Sharu",
    rooms: 6,
    price: "4,000",
    documentsComplete: true,
    status: "Pending",
  ),
  AdminHotel(
    name: "Patan hotel",
    city: "Lalitpur",
    owner: "Mishan Rai",
    rooms: 10,
    price: "5,000",
    documentsComplete: true,
    status: "Pending",
  ),
  AdminHotel(
    name: "Himalaya Retreat",
    city: "Pokhara",
    owner: "Samir Gurung",
    rooms: 4,
    price: "3,500",
    documentsComplete: false,
    status: "Pending",
  ),
];

List<ReportBooking> reportBookings = [
  ReportBooking(
    id: "BK-1032",
    guestName: "Tsewang Bista",
    hotelName: "Lakeside Apartments",
    dates: "22 Dec – 26 Dec",
    amount: 17200,
    status: "Confirmed",
  ),
  ReportBooking(
    id: "BK-1030",
    guestName: "Tashi Lama",
    hotelName: "Hotel Annapurna",
    dates: "20 Dec – 27 Dec",
    amount: 24500,
    status: "Confirmed",
  ),
  ReportBooking(
    id: "BK-1027",
    guestName: "Nima Lama",
    hotelName: "Himalaya Retreat",
    dates: "28 Dec – 30 Dec",
    amount: 20000,
    status: "Pending",
  ),
  ReportBooking(
    id: "BK-1019",
    guestName: "Dawa Sherpa",
    hotelName: "Boudha stay",
    dates: "10 Dec – 12 Dec",
    amount: 7000,
    status: "Cancelled",
  ),
];
