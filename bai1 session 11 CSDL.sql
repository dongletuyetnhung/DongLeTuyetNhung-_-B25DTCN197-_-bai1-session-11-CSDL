DELIMITER // 
create procedure cancelAppointment (in p_appointment_id int)
begin
update Appointments
set status = 'cancelled'
where appointment_id = p_appointment_id
		and status = 'pending';
end //
DELIMITER ;
call cancelAppointment();

