from flask_wtf import FlaskForm
from wtforms import StringField, PasswordField, SubmitField, SelectField, DateField, TextAreaField, FileField, IntegerField, RadioField
from wtforms.validators import DataRequired, Email, Length, EqualTo, Optional, Regexp
from email_validator import validate_email, EmailNotValidError

class LoginForm(FlaskForm):
    email = StringField('Email', validators=[DataRequired(), Email()])
    password = PasswordField('Password', validators=[DataRequired()])
    submit = SubmitField('Login')

class ResidentRegistrationForm(FlaskForm):
    email = StringField('Email', validators=[DataRequired(), Email()])
    password = PasswordField('Password', validators=[DataRequired(), Length(min=6)])
    confirm_password = PasswordField('Confirm Password', validators=[DataRequired(), EqualTo('password')])

    full_name = StringField('Full Name', validators=[DataRequired(), Length(min=2, max=300)])
    name_with_initials = StringField('Name with Initials', validators=[DataRequired(), Length(min=2, max=200)])
    nic = StringField('NIC Number', validators=[DataRequired(), Regexp(r'^[0-9]{9}[vVxX]?$|^[0-9]{12}$', message='Invalid NIC format')])
    date_of_birth = DateField('Date of Birth', validators=[DataRequired()])
    gender = SelectField('Gender', choices=[('Male', 'Male'), ('Female', 'Female'), ('Other', 'Other')], validators=[DataRequired()])
    address = TextAreaField('Address', validators=[DataRequired()])

    mobile_no = StringField('Mobile Number', validators=[Optional(), Regexp(r'^[0-9]{10}$', message='Invalid mobile number')])
    residence_phone = StringField('Residence Phone', validators=[Optional(), Regexp(r'^[0-9]{10}$', message='Invalid phone number')])

    district_id = SelectField('District', coerce=int, validators=[DataRequired()])
    ds_area_id = SelectField('DS Area', coerce=int, validators=[DataRequired()])
    gn_area_id = SelectField('GN Area', coerce=int, validators=[DataRequired()])

    submit = SubmitField('Register')

class ServiceRequestForm(FlaskForm):
    service_type = SelectField('Service Type', choices=[
        ('residency_temp', 'Temporary Residency'),
        ('residency_perm', 'Permanent Residency'),
        ('character_cert', 'Character Certificate'),
        ('nic_renewal', 'NIC Renewal'),
        ('nic_change', 'NIC Details Change'),
        ('nic_lost', 'Lost NIC'),
        ('birth_cert', 'Birth Certificate'),
        ('death_cert', 'Death Certificate'),
        ('electoral_reg', 'Electoral Registration')
    ], validators=[DataRequired()])

    submit = SubmitField('Submit Request')

class ResidencyApplicationForm(FlaskForm):
    salutation = SelectField('Salutation', choices=[('Mr.', 'Mr.'), ('Mrs.', 'Mrs.'), ('Ms.', 'Ms.'), ('Dr.', 'Dr.')], validators=[DataRequired()])
    initial_name = StringField('Initial Name', validators=[DataRequired()])
    names_denoted_by_initials = StringField('Names Denoted by Initials', validators=[DataRequired()])
    nic = StringField('NIC', validators=[DataRequired()])
    date_of_birth = DateField('Date of Birth', validators=[DataRequired()])
    gender = SelectField('Gender', choices=[('Male', 'Male'), ('Female', 'Female'), ('Other', 'Other')], validators=[DataRequired()])
    religion = StringField('Religion', validators=[DataRequired()])
    email = StringField('Email', validators=[DataRequired(), Email()])
    mobile_no = StringField('Mobile Number', validators=[DataRequired(), Regexp(r'^[0-9]{10}$')])
    telephone_residence = StringField('Telephone (Residence)', validators=[Optional()])
    private_address = TextAreaField('Private Address', validators=[DataRequired()])
    postal_address = TextAreaField('Postal Address', validators=[DataRequired()])
    move_in_date = DateField('Move-in Date', validators=[DataRequired()])
    length_of_residence_months = IntegerField('Length of Residence (Months)', validators=[Optional()])

    residency_type = RadioField('Residency Type', choices=[('temporary', 'Temporary'), ('permanent', 'Permanent')], validators=[DataRequired()])

    father_name = StringField('Father\'s Name', validators=[DataRequired()])
    father_address = TextAreaField('Father\'s Address', validators=[DataRequired()])
    father_contact = StringField('Father\'s Contact', validators=[Optional()])

    mother_name = StringField('Mother\'s Name', validators=[DataRequired()])
    mother_address = TextAreaField('Mother\'s Address', validators=[DataRequired()])
    mother_contact = StringField('Mother\'s Contact', validators=[Optional()])

    nic_front_photo = FileField('NIC Front Photo', validators=[DataRequired()])
    nic_back_photo = FileField('NIC Back Photo', validators=[DataRequired()])

    submit = SubmitField('Submit Application')

class CharacterCertApplicationForm(FlaskForm):
    reason = TextAreaField('Reason for Certificate', validators=[DataRequired()])
    marriage_status = SelectField('Marriage Status', choices=[
        ('single', 'Single'),
        ('married', 'Married'),
        ('divorced', 'Divorced'),
        ('widowed', 'Widowed')
    ], validators=[DataRequired()])

    nic_front_photo = FileField('NIC Front Photo', validators=[DataRequired()])
    nic_back_photo = FileField('NIC Back Photo', validators=[DataRequired()])

    submit = SubmitField('Submit Application')