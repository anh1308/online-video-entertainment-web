package com.fpoly.demoJava4.services;

import com.fpoly.demoJava4.dao.ShareDAO;
import com.fpoly.demoJava4.entities.ShareEntity;

/**
 * Service layer for handling share operations.
 */
public class ShareService {
    private final ShareDAO shareDAO = new ShareDAO();

    /**
     * Persist a {@link ShareEntity}.
     *
     * @param share the entity to save
     * @return true if the operation succeeded, false otherwise
     */
    public boolean addShare(ShareEntity share) {
        if (share == null) {
            return false;
        }
        return shareDAO.add(share);
    }
}
