CREATE TABLE Banks (
    BankName VARCHAR(100),
    City VARCHAR(100),
    NoAccounts INT NOT NULL CHECK (NoAccounts >= 0),
    Security VARCHAR(100),
    PRIMARY KEY (BankName, City)
);

CREATE TABLE Robberies (
    BankName VARCHAR(100),
    City VARCHAR(100),
    Date DATE NOT NULL,
    Amount DECIMAL NOT NULL CHECK (Amount >= 0),
    PRIMARY KEY (BankName, City, Date),
    FOREIGN KEY (BankName, City) REFERENCES Banks(BankName, City)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE Plans (
    BankName VARCHAR(100),
    City VARCHAR(100),
    PlannedDate DATE,
    NoRobbers INT NOT NULL,
    PRIMARY KEY (BankName, City, PlannedDate),
    FOREIGN KEY (BankName, City) REFERENCES Banks(BankName, City)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

CREATE TABLE Robbers (
    RobberId SERIAL PRIMARY KEY,
    Nickname VARCHAR(100) NOT NULL,
    Age INT NOT NULL,
    NoYears INT CHECK (NoYears >= 0 AND NoYears <= Age)
);

CREATE TABLE Skills (
    SkillId INT PRIMARY KEY,
    Description TEXT NOT NULL UNIQUE
);

CREATE TABLE HasSkills (
    RobberId INT,
    SkillId INT,
    Preference INT NOT NULL CHECK (Preference > 0),
    Grade VARCHAR(100) NOT NULL,
    PRIMARY KEY (RobberId, SkillId),
    FOREIGN KEY (RobberId) REFERENCES Robbers(RobberId)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    FOREIGN KEY (SkillId) REFERENCES Skills(SkillId)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

CREATE TABLE HasAccounts (
    RobberId INT,
    BankName VARCHAR(100),
    City VARCHAR(100),
    PRIMARY KEY (RobberId, BankName, City),
    FOREIGN KEY (RobberId) REFERENCES Robbers(RobberId)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    FOREIGN KEY (BankName, City) REFERENCES Banks(BankName, City)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

CREATE TABLE Accomplices (
    RobberId INT,
    BankName VARCHAR(100),
    City VARCHAR(100),
    Date DATE,
    Share DECIMAL CHECK (Share >= 0),
    PRIMARY KEY (RobberId, BankName, City, Date),
    FOREIGN KEY (RobberId) REFERENCES Robbers(RobberId)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    FOREIGN KEY (BankName, City, Date) REFERENCES Robberies(BankName, City, Date)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);
