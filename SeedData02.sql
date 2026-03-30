USE RealEstateDB;
GO


INSERT INTO Agent (FullName, Phone, Email, HireDate, Position)
VALUES 
(N'Mostafa Shamy', '01012345678', 'mostafa@takamul.com', '2025-12-01', 'Senior Broker'),
(N'Ahmed Aly', '01122334455', 'ahmed@takamul.com', '2026-01-15', 'Sales Manager'),
(N'Sarah Hassan', '01233445566', 'sarah@takamul.com', '2026-02-10', 'Real Estate Consultant');


INSERT INTO Client (ClientName, Phone, Email, PreferenceType, Budget, AgentID)
VALUES 
(N'Khaled Mohamed', '01555667788', 'khaled@mail.com', 'Apartment', 2500000, 1),
(N'Mona Zaki', '01099887766', 'mona@mail.com', 'Villa', 7000000, 1),
(N'Yassin Ibrahim', '01144332211', 'yassin@mail.com', 'Studio', 1200000, 2);


INSERT INTO Property (Title, Type, Price, Area, Location, Status, AgentID)
VALUES 
(N'Skyline Apartment - 5th Settlement', 'Apartment', 3200000, 160, N'New Cairo, District 5', 'Available', 1),
(N'Luxury Villa with Pool', 'Villa', 8500000, 450, N'Sheikh Zayed, Beverly Hills', 'Available', 2),
(N'Modern Office Space', 'Office', 4000000, 120, N'Administrative Capital', 'Available', 1),
(N'Cozy Studio near AUC', 'Studio', 1500000, 75, N'New Cairo', 'Available', 3);


INSERT INTO PropertyInterest (ClientID, PropertyID, InterestDate)
VALUES 
(1, 1, GETDATE()), 
(1, 3, GETDATE()), 
(2, 2, GETDATE()); 



INSERT INTO Contract (ContractDate, FinalPrice, PaymentMethod, AgentID, ClientID, PropertyID)
VALUES 
('2026-03-20', 3100000, 'Installments', 1, 1, 1);  


UPDATE Property SET Status = 'Sold' WHERE PropertyID = 1;