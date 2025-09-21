package com.zoo.model;

import java.util.List;

// 确保实现了正确的接口
public class TicketServiceImpl implements TicketService {
    private TicketDAO ticketDAO = new TicketDAO();

    @Override
    public Ticket getTicketById(int id) {
        return ticketDAO.findById(id);
    }

    @Override
    public List<Ticket> getAllTickets() {
        return ticketDAO.getAllTickets();
    }
}
