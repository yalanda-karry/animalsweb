package com.zoo.model;

import java.util.List;

public interface TicketService {
    Ticket getTicketById(int id);
    List<Ticket> getAllTickets();
}