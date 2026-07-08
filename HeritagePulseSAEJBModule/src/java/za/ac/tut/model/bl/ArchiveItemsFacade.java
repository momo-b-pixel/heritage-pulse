/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package za.ac.tut.model.bl;

import java.util.List;
import javax.ejb.Stateless;
import javax.persistence.EntityManager;
import javax.persistence.PersistenceContext;
import za.ac.tut.model.entity.ArchiveItems;

/**
 *
 * @author lucas
 */
@Stateless
public class ArchiveItemsFacade extends AbstractFacade<ArchiveItems> implements ArchiveItemsFacadeLocal {

    @PersistenceContext(unitName = "HeritagePulseSAEJBModulePU")
    private EntityManager em;

    @Override
    protected EntityManager getEntityManager() {
        return em;
    }

    public ArchiveItemsFacade() {
        super(ArchiveItems.class);
    }
    
    @Override
    public List<ArchiveItems> filterByTribe(Integer tribeId) {
    
    return em.createQuery("SELECT a FROM ArchiveItems a WHERE a.tribeId.tribeId = :tId")
             .setParameter("tId", tribeId)
             .getResultList();
}

    @Override
    public List<ArchiveItems> filterByCategory(String category) {
    
    return em.createQuery("SELECT a FROM ArchiveItems a WHERE a.category = :cat")
             .setParameter("cat", category)
             .getResultList();
}
    
    @Override
    public List<ArchiveItems> findPendingSubmissions() {
    return em.createQuery("SELECT a FROM ArchiveItems a WHERE a.status = 'Pending'", ArchiveItems.class)
             .getResultList();

    
    }
    
}
