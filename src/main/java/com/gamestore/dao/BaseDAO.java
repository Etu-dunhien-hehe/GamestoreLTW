package com.gamestore.dao;

import java.util.List;

import org.hibernate.SessionFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.transaction.annotation.Transactional;

public abstract class BaseDAO<T> {

    @Autowired
    protected SessionFactory sessionFactory;

    private Class<T> clazz;

    public void setClazz(Class<T> clazz) {
        this.clazz = clazz;
    }

    @Transactional(readOnly = true)
    public List<T> findAll() {
        return sessionFactory.getCurrentSession()
                .createQuery("from " + clazz.getName(), clazz)
                .list();
    }

    @Transactional(readOnly = true)
    public T findById(Long id) {
        return sessionFactory.getCurrentSession().get(clazz, id);
    }

    @Transactional
    public void save(T entity) {
        sessionFactory.getCurrentSession().save(entity);
    }

    @Transactional
    public void update(T entity) {
        sessionFactory.getCurrentSession().update(entity);
    }

    @Transactional
    public void delete(T entity) {
        sessionFactory.getCurrentSession().delete(entity);
    }
}