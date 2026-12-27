Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.86.107.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798415482;
	b=k57BxASkdpXwijFTv7d1I5G7UMzZGt0Yl6+CYsgyOZ0xHciAkNiGJdUDv87bbn4fpN9X
	 Ux59Xj6rhfxAL/1jqVuyPV11tXJaTpgAjA9C8npvLEC09u7AGHNcOSVKrxRymjkXJi52e
	 kIfwno0nfA+wsuwKKB8zgAc0mza6SOhclJGpYaE3sg/k2Ujr+AX16IpfrOVQPdtXJHNx9
	 VRpRBcPy1udaW5jpWM2j/jBa2L4OKvayI3gPnmFwCsqHcVl9NAI3rFt8+UPJRIWaua8y5
	 7icv3qb7jRypj5/ywvUGay3P/LAgHHX5BzTzQw9Qd1zIGMdiDfyfPhYxevIJkGzlvYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798415482;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=6TDlYbQTnfLeGwQ1xMyDwaVeD8SKuA3khcJ5zXyK4gc=;
	b=3jDVUo2qwPK98cTc3V4fidrpPngojMQPyXxdLcQpm/Tt62ltSb9XXW4kN9yVfaeJD7SN
	 djQWS3eCiRPOCo8Nztq/nqvpKbRoYApwdnO+Anjp3oofGKwfT+1cjjQmXyGHNdiwWsGPA
	 l3U3kTtOaTRJnMceELHAbHRQ3ImLsdQjoQjZNLsxBQ6LsWv1tupuu61GTIx/JYyTz1yIY
	 aKF4OXFL9gSRIUU0H7bHJY2AT2dd6Ze9GQ6F8jn6RfOxUCluOsRQCUOITN7SFfjpcHNtG
	 iRs4JivEsVLCGnj1KY59D/fjf2asIW3hmu36dR0yAdz3YINIdSWb0Gv3Km7WQWzHFsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rendec.net;
	spf=pass smtp.mailfrom=rendec.net;
	dkim=pass header.d=rendec.net header.i=@rendec.net header.a=rsa-sha256 header.s=default header.b=0NqiYMUh;
	arc=none smtp.remote-ip=80.86.107.70
Received: from mail.mindbit.ro (xs1.mindbit.ro [80.86.107.70])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8844C606A332
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 23:51:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8844C606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=rendec.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rendec.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rendec.net header.i=@rendec.net header.a=rsa-sha256 header.s=default header.b=0NqiYMUh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=rendec.net;
	s=default; t=1798415473;
	bh=lAyelsYPTh2A3x24QOHUrAG+L1R/phkvSOsqmsrTI1s=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=0NqiYMUhYRfbkWmkmHYLsue60juksI74QLDjfZGI5ApXLFkfPepd6S/g5niqgPF25
	 mlbkkvXIbSZLppCy+QyJqlnqMn97mpo8nl5VBiy+kmyRWW3F86C3D5bCqEzEpgvULe
	 KlJpN/vOiibsCBRrNK3PiXuuATnB1UHMdLpXLVDImlW/5VV1337/V5RVUtaLxeAfwk
	 stqDcbwGBtRdpYuWbfgSjanYX338ADwpC2faxWcteE6yp5e8G6Noi2IMebTG40V1QE
	 63uX1Ivxyj0VD/cf7kjYQWmilN0B4HyelQLge4dMvCjvPV9UbBFqyF69s9p9mr9WFt
	 uE9SXaF5sOadg==
Received: from dog.kanata.rendec.net (unknown [174.112.193.187])
	by mail.mindbit.ro (Postfix) with ESMTPSA id 568DB1C041A;
	Mon, 28 Dec 2026 01:51:13 +0200 (EET)
From: Radu Rendec <radu@rendec.net>
Date: Sun, 27 Dec 2026 18:50:16 -0500
Subject: [PATCH RFC 2/2] irqdomain: Add an owner to struct irq_domain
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
Message-Id: <20261227-b4-irqdomain-lifecycle-v1-2-eeea1f048e31@rendec.net>
References: <20261227-b4-irqdomain-lifecycle-v1-0-eeea1f048e31@rendec.net>
In-Reply-To: <20261227-b4-irqdomain-lifecycle-v1-0-eeea1f048e31@rendec.net>
To: Thomas Gleixner <tglx@kernel.org>
Cc: linux-kernel@vger.kernel.org, Radu Rendec <radu@rendec.net>
X-Mailer: b4 0.14.2

Track the kernel module that owns each irqdomain by adding an owner
field to struct irq_domain. The field is populated through a similar
field added to struct irq_domain_info.

The existing irq_domain_create_* helpers are modified to automatically
assign THIS_MODULE to the new field. When irq_domain_instantiate() is
called directly, the caller is responsible for populating the field.

Additionally, for hierarchical domains, the parent domain's module is
pinned automatically when the child domain is instantiated, and the pin
is released automatically when the child domain is removed - assuming
the parent domain's owner has been set.

For existing code that uses one of the irq_domain_create_* helpers, the
parent module pinning works transparently without requiring changes.
However, for this to be race free, the pointer to the parent domain must
be obtained through one of the new helpers that also pin the parent's
struct irq_domain before they return a pointer to it. Otherwise, the
parent domain may go away after the pointer is obtained and before the
child is instantiated.

Signed-off-by: Radu Rendec <radu@rendec.net>
---
 include/linux/irqdomain.h |  8 ++++++++
 kernel/irq/irqdomain.c    | 46 ++++++++++++++++++++++++++++++++++++++++++++--
 2 files changed, 52 insertions(+), 2 deletions(-)

diff --git a/include/linux/irqdomain.h b/include/linux/irqdomain.h
index 8575922b95ba6ea603c24a4297a408f619611733..427f99a66eb6be81ec886d543df2875a3bd74c8e 100644
--- a/include/linux/irqdomain.h
+++ b/include/linux/irqdomain.h
@@ -144,6 +144,7 @@ struct irq_domain_chip_generic;
  *		structure from being freed.
  *
  * Optional elements:
+ * @owner:	The kernel module that owns the interrupt domain.
  * @fwnode:	Pointer to firmware node associated with the irq_domain. Pretty easy
  *		to swap it for the of_node via the irq_domain_get_of_node accessor
  * @bus_token:	@fwnode's device_node might be used for several irq domains. But
@@ -180,6 +181,7 @@ struct irq_domain {
 	refcount_t			refcount;
 
 	/* Optional data */
+	struct module			*owner;
 	struct fwnode_handle		*fwnode;
 	enum irq_domain_bus_token	bus_token;
 	struct irq_domain_chip_generic	*gc;
@@ -330,6 +332,7 @@ struct irq_domain_chip_generic_info;
  * @ops:		Domain operation callbacks
  * @host_data:		Controller private data pointer
  * @dev:		Device which creates the domain
+ * @owner:		The kernel module that owns the interrupt domain
  * @dgc_info:		Geneneric chip information structure pointer used to
  *			create generic chips for the domain if not NULL.
  * @init:		Function called when the domain is created.
@@ -350,6 +353,7 @@ struct irq_domain_info {
 	const struct irq_domain_ops		*ops;
 	void					*host_data;
 	struct device				*dev;
+	struct module				*owner;
 #ifdef CONFIG_IRQ_DOMAIN_HIERARCHY
 	/**
 	 * @parent: Pointer to the parent irq domain used in a hierarchy domain
@@ -466,6 +470,7 @@ static inline struct irq_domain *irq_domain_create_nomap(struct fwnode_handle *f
 		.direct_max	= max_irq,
 		.ops		= ops,
 		.host_data	= host_data,
+		.owner		= THIS_MODULE,
 	};
 	struct irq_domain *d = irq_domain_instantiate(&info);
 
@@ -495,6 +500,7 @@ static inline struct irq_domain *irq_domain_create_linear(struct fwnode_handle *
 		.hwirq_max	= size,
 		.ops		= ops,
 		.host_data	= host_data,
+		.owner		= THIS_MODULE,
 	};
 	struct irq_domain *d = irq_domain_instantiate(&info);
 
@@ -510,6 +516,7 @@ static inline struct irq_domain *irq_domain_create_tree(struct fwnode_handle *fw
 		.hwirq_max	= ~0,
 		.ops		= ops,
 		.host_data	= host_data,
+		.owner		= THIS_MODULE,
 	};
 	struct irq_domain *d = irq_domain_instantiate(&info);
 
@@ -643,6 +650,7 @@ static inline struct irq_domain *irq_domain_create_hierarchy(struct irq_domain *
 		.host_data	= host_data,
 		.domain_flags	= flags,
 		.parent		= parent,
+		.owner		= THIS_MODULE,
 	};
 	struct irq_domain *d = irq_domain_instantiate(&info);
 
diff --git a/kernel/irq/irqdomain.c b/kernel/irq/irqdomain.c
index 85afc2f3167cd1091f5ca10dfc7b2eecb77f9a5e..c2b7dd71e368b88281f1a9927afe9e4b76ac1cd3 100644
--- a/kernel/irq/irqdomain.c
+++ b/kernel/irq/irqdomain.c
@@ -11,6 +11,7 @@
 #include <linux/irqdomain.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
+#include <linux/cleanup.h>
 #include <linux/of.h>
 #include <linux/of_address.h>
 #include <linux/of_irq.h>
@@ -327,11 +328,39 @@ static void irq_domain_instantiate_descs(const struct irq_domain_info *info)
 	}
 }
 
+#ifdef CONFIG_IRQ_DOMAIN_HIERARCHY
+static bool domain_module_get(struct irq_domain *domain)
+{
+	struct irq_domain *entry;
+
+	if (!domain->owner)
+		return true;
+
+	/*
+	 * The irq_domain structure is protected by its own refcount (assuming
+	 * the pointer was obtained by one of the newer helpers that increment
+	 * it); but the backing module could have gone away since the pointer
+	 * was obtained. Check if the domain is still on the global domain list.
+	 * That indicates the module is still there, because irq_domain_remove()
+	 * removes it *before* the module goes away. Try to pin the module while
+	 * still holding the mutex to avoid a race where irq_domain_remove()
+	 * goes through and the backing module goes away before domain->owner is
+	 * dereferenced below via try_module_get().
+	 */
+	guard(mutex)(&irq_domain_mutex);
+	list_for_each_entry(entry, &irq_domain_list, link)
+		if (entry == domain)
+			return try_module_get(domain->owner);
+
+	return false;
+}
+#endif
+
 static struct irq_domain *__irq_domain_instantiate(const struct irq_domain_info *info,
 						   bool cond_alloc_descs, bool force_associate)
 {
 	struct irq_domain *domain;
-	int err;
+	int err = -ENOENT;
 
 	domain = __irq_domain_create(info);
 	if (IS_ERR(domain))
@@ -340,18 +369,21 @@ static struct irq_domain *__irq_domain_instantiate(const struct irq_domain_info
 	domain->flags |= info->domain_flags;
 	domain->exit = info->exit;
 	domain->dev = info->dev;
+	domain->owner = info->owner;
 
 #ifdef CONFIG_IRQ_DOMAIN_HIERARCHY
 	if (info->parent) {
 		domain->root = info->parent->root;
 		domain->parent = info->parent;
+		if (!domain_module_get(domain->parent))
+			goto err_domain_free;
 	}
 #endif
 
 	if (info->dgc_info) {
 		err = irq_domain_alloc_generic_chips(domain, info->dgc_info);
 		if (err)
-			goto err_domain_free;
+			goto err_domain_drop_parent_ref;
 		domain->flags |= IRQ_DOMAIN_FLAG_DESTROY_GC;
 	}
 
@@ -381,7 +413,12 @@ static struct irq_domain *__irq_domain_instantiate(const struct irq_domain_info
 err_domain_gc_remove:
 	if (info->dgc_info)
 		irq_domain_remove_generic_chips(domain);
+err_domain_drop_parent_ref:
+#ifdef CONFIG_IRQ_DOMAIN_HIERARCHY
+	if (domain->parent && domain->parent->owner)
+		module_put(domain->parent->owner);
 err_domain_free:
+#endif
 	irq_domain_put(domain);
 	return ERR_PTR(err);
 }
@@ -429,6 +466,11 @@ void irq_domain_remove(struct irq_domain *domain)
 	if (domain->flags & IRQ_DOMAIN_FLAG_DESTROY_GC)
 		irq_domain_remove_generic_chips(domain);
 
+#ifdef CONFIG_IRQ_DOMAIN_HIERARCHY
+	if (domain->parent && domain->parent->owner)
+		module_put(domain->parent->owner);
+#endif
+
 	pr_debug("Removed domain %s\n", domain->name);
 	irq_domain_put(domain);
 }

-- 
2.47.3

