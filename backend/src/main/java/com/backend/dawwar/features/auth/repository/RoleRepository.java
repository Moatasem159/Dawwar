package com.backend.dawwar.features.auth.repository;
import com.backend.dawwar.features.auth.entity.Role;
import org.springframework.cache.annotation.Cacheable;
import org.springframework.data.jpa.repository.JpaRepository;
import java.util.Optional;
public interface RoleRepository extends JpaRepository<Role, Long> {
    @Cacheable("roles")
    Optional<Role> findRoleByName(String name);
}
