Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.86.107.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798415481;
	b=Uv8wehCv+LnkH8y0gTMaXGkRaPpdUSIcuhtd/3nYgY2w/4dPKvugFEz47kd0FerYjQdV
	 6iamSmRd+z1YF6rKTxiXFoLZq5Kvt7B8qw1HbkBJG73uRf5cNpwcHpO6NTfYoY4+zTFi8
	 CHPorm0itsTvKCqfasG6Ym7tTeyLSEbERVoQ6j1lIaUXhDjAlHgkLvxkdkjaLRkDsuHBh
	 Arni7ntcLOEgicU/Qdg3Dp910WPtMp+L0RsErB3byUfvSH0oSIBuC4AduSOu6nELyrPM8
	 EmM/kOuBbSGr9BEX/lVDU34Q6t2VfJwf/ACZNnI5DKoMmaSQi0NduXm5zvGe7nc77NA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798415481;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=EGLCnOn3RckG6GS/vEgKkQrOLqT8oFrmUuNX+YHi45Q=;
	b=a/6wgMYcVRT4h+XFURUTHHQf+9u/8AcNlJfwaE2dkQV3VVqiYHoIRWxni9EHh+4xBiDc
	 hCNw9cBT2hYNOz7EZGuUjdS4m9IbL+0sP3LahwinvBQqGjKiPclY36Q6wDtH97d3jwAle
	 +H+W1iyqK96w3oLD8UaMjueq3mn+Z0QJEmpFGbEoYCHrQvCVaicJOwhQwgi1GFadnjTXU
	 5cnVp/29wJ1WRt+MYQRTCdl/lM5HOcFo1Hc6rFBqgCQEHv0NQSBbAOVtgXYRY1g1+b3dQ
	 waoaIhxmzl8A0eGu6WG5JIKxI7+Co2Tx4rPxf+ium5qPgOWRD6fDBAOI/pdskmbPH+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rendec.net;
	spf=pass smtp.mailfrom=rendec.net;
	dkim=pass header.d=rendec.net header.i=@rendec.net header.a=rsa-sha256 header.s=default header.b=jDxrfOTK;
	arc=none smtp.remote-ip=80.86.107.70
Received: from mail.mindbit.ro (xs1.mindbit.ro [80.86.107.70])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73CFD606A32A
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 23:51:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73CFD606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=rendec.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rendec.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rendec.net header.i=@rendec.net header.a=rsa-sha256 header.s=default header.b=jDxrfOTK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=rendec.net;
	s=default; t=1798415473;
	bh=kcFB6TKyxcytiXYZsc5tmeNwueywdQKLhqtYA2XzCUA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=jDxrfOTKEXUr53j9sDWoH3LsfBkJxwnga4tRzsC9xnVsiC+3zc0jAuBfnCIkmGMf+
	 eMb/msPX+TuckmQaZIFskDvefKChk3At9N0YZDsrBiTKFz7ilYgVG6zU3f7uvVxl5B
	 NGg7MDokPe1pM+ih0i+GEwLSCZQHZ9Txo0vE1BPKWqTN5vN7LQNALDv3bjata+8Qxv
	 A6ZxD1g1hMIzpsa46wZhzbnTAyoIXpDTlZAWuHNOjH9Yw3jPTcGullG/ZQLWM2BsON
	 D8dJ1qsjkhxKuP9QYdxfARpWdNG/Dt7RZqZkHOl0c29GFBRKJRGMMJ3b0TZ6GWsm9N
	 XfvfFOigL3YVQ==
Received: from dog.kanata.rendec.net (unknown [174.112.193.187])
	by mail.mindbit.ro (Postfix) with ESMTPSA id 870DB1C0414;
	Mon, 28 Dec 2026 01:51:12 +0200 (EET)
From: Radu Rendec <radu@rendec.net>
Date: Sun, 27 Dec 2026 18:50:15 -0500
Subject: [PATCH RFC 1/2] irqdomain: Add a refcount to struct irq_domain
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261227-b4-irqdomain-lifecycle-v1-1-eeea1f048e31@rendec.net>
References: <20261227-b4-irqdomain-lifecycle-v1-0-eeea1f048e31@rendec.net>
In-Reply-To: <20261227-b4-irqdomain-lifecycle-v1-0-eeea1f048e31@rendec.net>
To: Thomas Gleixner <tglx@kernel.org>
Cc: linux-kernel@vger.kernel.org, Radu Rendec <radu@rendec.net>
X-Mailer: b4 0.14.2

The typical pattern for creating hierarchical irqdomains is to first get
a pointer to the parent domain through one of the irq_find_*() helpers,
then pass it to irq_domain_create_hierarchy(). However, nothing protects
the struct irq_domain from being freed in-between if the parent domain
is being torn down. Then irq_domain_create_hierarchy() ends up with a
dangling pointer, and this becomes a UAF case.

Add a refcount to struct irq_domain and defer the deallocation of the
structure until the refcount reaches zero. This does *not* prevent the
irqdomain from being torn down; it just prevents the struct irq_domain
from being freed while a reference is still held. The lifecycle problem
will be solved in a future commit, but this change is necessary as a
first step.

With the refcount added, provide an alternate set of helper functions
that find an irqdomain in the global list of registered domains. These
helper functions have similar names (using "get" instead of "find") and
signatures as the existing ones, but internally they increment the
refcount on the returned domain while holding the mutex that protects
the global domain list. Holding the mutex protects against a concurrent
irq_domain_remove() call, which removes the domain from the list while
also holding the same mutex:
* If the helper "wins", the refcount is incremented; irq_domain_remove()
  removes the domain from the list but the refcount doesn't reach zero,
  and the struct irq_domain is kept alive.
* If irq_domain_remove() "wins", the domain is removed from the list and
  the helper will not find it there. Then the refcount reaches zero, and
  the struct irq_domain is freed.

The caller of these new helpers becomes the owner of the extra reference
and is responsible for dropping it. A new irq_domain_put() function is
added to explicitly drop the reference.

The behavior of the irq_find_*() helpers is preserved to avoid breaking
the many call sites that are unaware of the new refcount. This will be
an incremental change; once all call sites are modified to use the new
irq_get_*() helpers, the old ones can be removed. More specifically, the
changes in this patch are meant to be transparent to all code outside
the irqdomain core, which should continue to work without requiring any
change.

Signed-off-by: Radu Rendec <radu@rendec.net>
---
 include/linux/irqdomain.h | 48 +++++++++++++++++++++++++++++++++++++++++++++--
 kernel/irq/irqdomain.c    | 20 +++++++++++++++-----
 2 files changed, 61 insertions(+), 7 deletions(-)

diff --git a/include/linux/irqdomain.h b/include/linux/irqdomain.h
index 3ba75a4ed3da7a28d86db3dbd9dd04346c12056d..8575922b95ba6ea603c24a4297a408f619611733 100644
--- a/include/linux/irqdomain.h
+++ b/include/linux/irqdomain.h
@@ -139,6 +139,9 @@ struct irq_domain_chip_generic;
  * @mapcount:	The number of mapped interrupts
  * @mutex:	Domain lock, hierarchical domains use root domain's lock
  * @root:	Pointer to root domain, or containing structure if non-hierarchical
+ * @refcount:	Refcount of the irq_domain structure itself. It does *not* prevent
+ *		the domain from being removed, it just prevents the irq_domain
+ *		structure from being freed.
  *
  * Optional elements:
  * @fwnode:	Pointer to firmware node associated with the irq_domain. Pretty easy
@@ -174,6 +177,7 @@ struct irq_domain {
 	unsigned int			mapcount;
 	struct mutex			mutex;
 	struct irq_domain		*root;
+	refcount_t			refcount;
 
 	/* Optional data */
 	struct fwnode_handle		*fwnode;
@@ -367,8 +371,9 @@ struct irq_domain *irq_domain_create_simple(struct fwnode_handle *fwnode, unsign
 struct irq_domain *irq_domain_create_legacy(struct fwnode_handle *fwnode, unsigned int size,
 					    unsigned int first_irq, irq_hw_number_t first_hwirq,
 					    const struct irq_domain_ops *ops, void *host_data);
-struct irq_domain *irq_find_matching_fwspec(struct irq_fwspec *fwspec,
-					    enum irq_domain_bus_token bus_token);
+struct irq_domain *__irq_find_matching_fwspec(struct irq_fwspec *fwspec,
+					      enum irq_domain_bus_token bus_token, bool take);
+void irq_domain_put(struct irq_domain *domain);
 void irq_set_default_domain(struct irq_domain *domain);
 struct irq_domain *irq_get_default_domain(void);
 int irq_domain_alloc_descs(int virq, unsigned int nr_irqs, irq_hw_number_t hwirq, int node,
@@ -383,6 +388,12 @@ static inline bool is_fwnode_irqchip(const struct fwnode_handle *fwnode)
 
 void irq_domain_update_bus_token(struct irq_domain *domain, enum irq_domain_bus_token bus_token);
 
+static inline struct irq_domain *irq_find_matching_fwspec(struct irq_fwspec *fwspec,
+							  enum irq_domain_bus_token bus_token)
+{
+	return __irq_find_matching_fwspec(fwspec, bus_token, false);
+}
+
 static inline struct irq_domain *irq_find_matching_fwnode(struct fwnode_handle *fwnode,
 							  enum irq_domain_bus_token bus_token)
 {
@@ -410,6 +421,39 @@ static inline struct irq_domain *irq_find_host(struct device_node *node)
 	return d;
 }
 
+static inline struct irq_domain *irq_get_matching_fwspec(struct irq_fwspec *fwspec,
+							 enum irq_domain_bus_token bus_token)
+{
+	return __irq_find_matching_fwspec(fwspec, bus_token, true);
+}
+
+static inline struct irq_domain *irq_get_matching_fwnode(struct fwnode_handle *fwnode,
+							 enum irq_domain_bus_token bus_token)
+{
+	struct irq_fwspec fwspec = {
+		.fwnode = fwnode,
+	};
+
+	return irq_get_matching_fwspec(&fwspec, bus_token);
+}
+
+static inline struct irq_domain *irq_get_matching_host(struct device_node *node,
+						       enum irq_domain_bus_token bus_token)
+{
+	return irq_get_matching_fwnode(of_fwnode_handle(node), bus_token);
+}
+
+static inline struct irq_domain *irq_get_host(struct device_node *node)
+{
+	struct irq_domain *d;
+
+	d = irq_get_matching_host(node, DOMAIN_BUS_WIRED);
+	if (!d)
+		d = irq_get_matching_host(node, DOMAIN_BUS_ANY);
+
+	return d;
+}
+
 #ifdef CONFIG_IRQ_DOMAIN_NOMAP
 static inline struct irq_domain *irq_domain_create_nomap(struct fwnode_handle *fwnode,
 							 unsigned int max_irq,
diff --git a/kernel/irq/irqdomain.c b/kernel/irq/irqdomain.c
index 4fdcb6df53065e596b4c39b97a4d0592e889057c..85afc2f3167cd1091f5ca10dfc7b2eecb77f9a5e 100644
--- a/kernel/irq/irqdomain.c
+++ b/kernel/irq/irqdomain.c
@@ -284,6 +284,7 @@ static struct irq_domain *__irq_domain_create(const struct irq_domain_info *info
 	domain->root = domain;
 
 	irq_domain_check_hierarchy(domain);
+	refcount_set(&domain->refcount, 1);
 
 	return domain;
 }
@@ -307,6 +308,13 @@ static void irq_domain_free(struct irq_domain *domain)
 	kfree(domain);
 }
 
+void irq_domain_put(struct irq_domain *domain)
+{
+	if (refcount_dec_and_test(&domain->refcount))
+		irq_domain_free(domain);
+}
+EXPORT_SYMBOL_GPL(irq_domain_put);
+
 static void irq_domain_instantiate_descs(const struct irq_domain_info *info)
 {
 	if (!IS_ENABLED(CONFIG_SPARSE_IRQ))
@@ -374,7 +382,7 @@ static struct irq_domain *__irq_domain_instantiate(const struct irq_domain_info
 	if (info->dgc_info)
 		irq_domain_remove_generic_chips(domain);
 err_domain_free:
-	irq_domain_free(domain);
+	irq_domain_put(domain);
 	return ERR_PTR(err);
 }
 
@@ -422,7 +430,7 @@ void irq_domain_remove(struct irq_domain *domain)
 		irq_domain_remove_generic_chips(domain);
 
 	pr_debug("Removed domain %s\n", domain->name);
-	irq_domain_free(domain);
+	irq_domain_put(domain);
 }
 EXPORT_SYMBOL_GPL(irq_domain_remove);
 
@@ -523,8 +531,8 @@ EXPORT_SYMBOL_GPL(irq_domain_create_legacy);
  * @fwspec: FW specifier for an interrupt
  * @bus_token: domain-specific data
  */
-struct irq_domain *irq_find_matching_fwspec(struct irq_fwspec *fwspec,
-					    enum irq_domain_bus_token bus_token)
+struct irq_domain *__irq_find_matching_fwspec(struct irq_fwspec *fwspec,
+					      enum irq_domain_bus_token bus_token, bool take)
 {
 	struct irq_domain *h, *found = NULL;
 	struct fwnode_handle *fwnode = fwspec->fwnode;
@@ -552,6 +560,8 @@ struct irq_domain *irq_find_matching_fwspec(struct irq_fwspec *fwspec,
 			       (h->bus_token == bus_token)));
 
 		if (rc) {
+			if (take)
+				refcount_inc(&h->refcount);
 			found = h;
 			break;
 		}
@@ -559,7 +569,7 @@ struct irq_domain *irq_find_matching_fwspec(struct irq_fwspec *fwspec,
 	mutex_unlock(&irq_domain_mutex);
 	return found;
 }
-EXPORT_SYMBOL_GPL(irq_find_matching_fwspec);
+EXPORT_SYMBOL_GPL(__irq_find_matching_fwspec);
 
 /**
  * irq_set_default_domain() - Set a "default" irq domain

-- 
2.47.3

