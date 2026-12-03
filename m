Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796301123;
	b=XP9F7uqRG4BocPHp4aHskc0m36qF5FEgQg6H79m6BdB0CxRozvxNZsjajKBQ8el0I+8q
	 dUj5af/TLm6SlR0Ou3XA8+ebhkFIV4px/DNzqCozBoMjMdyISdw1HucQyVqzrDMDm6ABj
	 f2uieYrV+ljlfzm/0qQ/H6CZ2ofvzOzBYfWZGYOUcdltfX6jz9juiidIoPoBGz0QdX75P
	 ZT+VVcMmU0sVNzfhyl7qXi7oXvGUtY72lU6Iu6SMaUAMMTo/5j+tK3b/3/ZsZHjHJ/yhG
	 AbDQ76gfyHhRdKestGN/uK9dbzpYS/pw4q0MfENWJV1zBf6u5WBh7hHDotx4bG/LY5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796301123;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tbI+1mLzWlhXuxzH8rkS+9cmhR4FtEYQGJFzGejJfUk=;
	b=YURhksuTAIH8FGX8JMadGKlXtwu7CExNqG2M5BwkxnxoPa/ia33/1bZHbArbZxeEJxjJ
	 VKvY4UYvADF/7dFn4rWv+rXKSEdt3yT4NSBJkBaRpnCwrJaMH//K7neML/G6eN4hcTiPc
	 5/Gx2Mlena3lKlgiD6yKk/vY+n3fpqjS1VoglrMKueWbeGkch1gtbdSXW7KW9YEccE9rx
	 romFKl7IKwaJgvVSO98KpC7O6dOauUKRrW/5lg0SOkA2NroUdYqUBG1rXd45fI1NYy9IA
	 c7QcS6JB5f/pAjj8bQ+USr8jTp0pYqa/FdYZ7C3B9vvUwV9w1/vZ+Vtt2VNdfdjAAMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=WmuQFwQH;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B48A3606A32D
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 12:32:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B48A3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=WmuQFwQH
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f04fab527eso107671855ad.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 04:32:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796301122; x=1796905922; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tbI+1mLzWlhXuxzH8rkS+9cmhR4FtEYQGJFzGejJfUk=;
        b=WmuQFwQHnc5ccAwAdsD/lNdLJUhcWcMxmuVT8CJrGn5j0LulQ+I4OU6jvEEKukozBm
         VNZB80yLcwNdUlKY6yo1zr1hD5ebK+w+RY/4Ph1YtQEhmQNkdu41Y9WgreCE0zMqlyGT
         Aa/eycQDsNZ4V6TKJCsJcaoFw9SLWNw1GDSNyx76M98w5laIEb5KzIkB3DsEMckIQsE+
         rBKmTyIiIkU2sTe6TjiEUsYrkCE/blrGG6q+ZRCVLyXs9jmNrIfshqbZ4io/I7uJpxIV
         fLvFp3IZ/Iyf/w4TktwjeBP7Db7Lw0z7f8d8tLS+5YuEHFFaZ5gxHR7Yq7UCjNyjTe3f
         c1Tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796301122; x=1796905922;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tbI+1mLzWlhXuxzH8rkS+9cmhR4FtEYQGJFzGejJfUk=;
        b=slkxp16iiPEwuYIi2o8c7MUI3D03oJba5SkW0J2HRb6xljs/24GRKodnQpZL6mTCV0
         +FL3EEXLHbdi4G6agB0cSHJ1SRViaxufxy/hBfFV1RHoIsNR1+Br81I614I6XMzClmrC
         n0p0pCu87rQkVngn4oBlTd8dKUkSmZ6DAj7lldUqph4bJ55iLPKnT/KunA7ks9R52kiL
         Xyvyn5KHHONd4WrRUHZxmv/+bAbv5IZ1HxOVKzhmvhmX8yKsV2Vg/0ixeZGa0n+a4rl5
         OgKtsG0459CVTVfmkIgXE8Kzl+c8iP0bMgnSHiEFCmUbl3+4ulbFKCQOYpcc2m7VV29K
         /Zvg==
X-Forwarded-Encrypted: i=1; AL+hErGxOH1l18+s7ap08JBq4xXgwnptM0MSYEtMaFodB3yr29HnFdauysUhDl93IPIwqpatnh/5sIMypBGzqc0=@vger.kernel.org
X-Gm-Message-State: APuU4Z81uzaHGHgeXH5M7XXv6PC1c9PK9T/cQ1AKGuMMtykx/oz8obas
	XJWQntS/kEVibRh1hYte/CNecNXT/EZKOKWTXpFpX0SlYZSzTDAPeLjdgluZS3JH13s=
X-Gm-Gg: AZFdTZegAD+hztDORrYrOPVtDw9eL3OjOug8Y1QJucwL4++a8+z9JjUqQx79CslQRPY
	Wj9c8PIVWbw1G91pu7YqOxW5Tl1tEqob7dsyat5X4sQTzpJscLxmmRrxNXkMWWmDNrG5tWonlQf
	r/kBsbc3p6sOYlN2tzEB0WPCUTYfHdyqm8Gf1x/+sL5xrRs88wr5YxNv9wFze62SBHkGuUFb3Za
	v6PrBbc7wASv4hlqgg9UDrjNMj2nAjpIt9Rs/SvTfU41zmPKk0Co2hH9ot+W4JAlJMlKwnkz3NK
	BO2aV+/eAqxOt1efvE8+oFhsLF60IIT7FmPV9JyJc7g5yc9RURtjZdn7Oqs18ZLjw6I3rQex35A
	XOdKSeGcU5S4jy6/y/n2w2aV9u3eGoCi204IKuPW98mwoLzORzo4Q+9LSKjozwzWUsrUJK3YafM
	VG92gV21ALLRggG+dY7Ip7f2e7X2omEx9qGYxjareDsM+yzwdCPhXdHURInBD5Q2jmLaVP5Q3l9
	LhD39IKcMHJSyjEsn5GTKmORcWiixvdqbRb+RZ05ZXqT2FDazwq9Tb2I5XR42iNVBSScj7ETcEq
	c9qPocPObeS8w0gBbAuS+ZrEB8jeh2+/LfJGntItJySh04pe+K2iPij4D7Qs6yj0CQADue8hVc2
	ypmvOhQ==
X-Received: by 2002:a17:902:da4f:b0:2ef:f3df:7d7d with SMTP id d9443c01a7336-2f03f2527a5mr466046415ad.51.1796301121758;
        Thu, 03 Dec 2026 04:32:01 -0800 (PST)
Received: from FJ7FR2JRQ3.bytedance.net ([63.216.146.179])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f138ca45a6sm81745605ad.30.2026.12.03.04.31.57
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 04:32:01 -0800 (PST)
From: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
To: anup@brainfault.org,
	tglx@kernel.org
Cc: radu@rendec.net,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
Subject: [PATCH v2 1/5] irqchip/riscv-imsic: Cancel pending vector moves on IRQ teardown
Date: Thu,  3 Dec 2026 20:31:43 +0800
Message-ID: <20261203123147.32183-2-zhangzhanpeng.jasper@bytedance.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261203123147.32183-1-zhangzhanpeng.jasper@bytedance.com>
References: <20261203123147.32183-1-zhangzhanpeng.jasper@bytedance.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

IRQ-domain teardown can release the destination vector and the IRQ
descriptor before the old CPU finishes a pending move. The old CPU
can then dereference a NULL irq_data in irq_can_move_in_process_context()
or forward a pending MSI to a recycled destination.

Before releasing the destination, cancel the matching move under the
old CPU's vector lock. This serializes teardown with move completion.
Keep the old ID allocated until its CPU clears the enable and pending
bits through the existing local sync path.

Record the temporary MSI ID before programming it so a cancellation
can find it without consulting the IRQ descriptor. The pending bit
may belong to another IRQ or to a move that is still being programmed.
Serialize publication of new vectors and temporary IDs with the
ownership check and leave the bit pending when the ID is shared.

Skip cleared IRQ mappings in the chained handler. If another live move
uses the retiring ID as its temporary target, keep the ID disabled and
allocated until that move can consume the pending bit.

Fixes: 896f8e436f99 ("irqchip/riscv-imsic: Special handling for non-atomic device MSI update")
Signed-off-by: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
---
 drivers/irqchip/irq-riscv-imsic-early.c    |  5 +-
 drivers/irqchip/irq-riscv-imsic-platform.c |  5 +-
 drivers/irqchip/irq-riscv-imsic-state.c    | 82 +++++++++++++++++++++-
 drivers/irqchip/irq-riscv-imsic-state.h    |  5 +-
 4 files changed, 90 insertions(+), 7 deletions(-)

diff --git a/drivers/irqchip/irq-riscv-imsic-early.c b/drivers/irqchip/irq-riscv-imsic-early.c
index 06726a062..77e6cc849 100644
--- a/drivers/irqchip/irq-riscv-imsic-early.c
+++ b/drivers/irqchip/irq-riscv-imsic-early.c
@@ -95,6 +95,7 @@ static void imsic_handle_irq(struct irq_desc *desc)
 	struct imsic_local_priv *lpriv = this_cpu_ptr(imsic->lpriv);
 	struct irq_chip *chip = irq_desc_get_chip(desc);
 	unsigned long local_id;
+	unsigned int irq;
 
 	/*
 	 * Process pending local synchronization instead of waiting
@@ -118,7 +119,9 @@ static void imsic_handle_irq(struct irq_desc *desc)
 			continue;
 		}
 
-		generic_handle_irq(lpriv->vectors[local_id].irq);
+		irq = READ_ONCE(lpriv->vectors[local_id].irq);
+		if (irq)
+			generic_handle_irq(irq);
 	}
 
 	chained_irq_exit(chip, desc);
diff --git a/drivers/irqchip/irq-riscv-imsic-platform.c b/drivers/irqchip/irq-riscv-imsic-platform.c
index 5f72b2a80..e1c1f36b1 100644
--- a/drivers/irqchip/irq-riscv-imsic-platform.c
+++ b/drivers/irqchip/irq-riscv-imsic-platform.c
@@ -157,7 +157,8 @@ static int imsic_irq_set_affinity(struct irq_data *d, const struct cpumask *mask
 		tmp_vec.cpu = old_vec->cpu;
 		tmp_vec.local_id = new_vec->local_id;
 
-		/* Point device to the temporary vector */
+		/* Register the temporary ID before the device can use it. */
+		imsic_vector_set_tmp_id(old_vec, tmp_vec.local_id);
 		imsic_msi_update_msg(irq_get_irq_data(d->irq), &tmp_vec);
 	}
 
@@ -249,7 +250,7 @@ static void imsic_irq_domain_free(struct irq_domain *domain, unsigned int virq,
 {
 	struct irq_data *d = irq_domain_get_irq_data(domain, virq);
 
-	imsic_vector_free(irq_data_get_irq_chip_data(d));
+	imsic_vector_free_irq(irq_data_get_irq_chip_data(d));
 	irq_domain_free_irqs_parent(domain, virq, nr_irqs);
 }
 
diff --git a/drivers/irqchip/irq-riscv-imsic-state.c b/drivers/irqchip/irq-riscv-imsic-state.c
index 01620373b..453591443 100644
--- a/drivers/irqchip/irq-riscv-imsic-state.c
+++ b/drivers/irqchip/irq-riscv-imsic-state.c
@@ -125,6 +125,28 @@ void __imsic_eix_update(unsigned long base_id, unsigned long num_id, bool pend,
 	}
 }
 
+static void imsic_vector_free(struct imsic_vector *vec);
+
+static bool imsic_tmp_id_shared(struct imsic_local_priv *lpriv,
+				struct imsic_vector *owner, u16 tmp_id)
+{
+	unsigned int i;
+
+	lockdep_assert_held(&lpriv->lock);
+
+	if (READ_ONCE(lpriv->vectors[tmp_id].irq))
+		return true;
+
+	for (i = 1; i <= imsic->global.nr_ids; i++) {
+		struct imsic_vector *vec = &lpriv->vectors[i];
+
+		if (vec != owner && !vec->retiring && READ_ONCE(vec->move_tmp_id) == tmp_id)
+			return true;
+	}
+
+	return false;
+}
+
 static bool __imsic_local_sync(struct imsic_local_priv *lpriv)
 {
 	struct imsic_local_config *tlocal, *mlocal;
@@ -139,6 +161,25 @@ static bool __imsic_local_sync(struct imsic_local_priv *lpriv)
 			goto skip;
 		vec = &lpriv->vectors[i];
 
+		if (vec->retiring) {
+			u16 tmp_id = READ_ONCE(vec->move_tmp_id);
+
+			__imsic_id_clear_enable(i);
+			/* A live move may still need this ID's pending bit. */
+			if (imsic_tmp_id_shared(lpriv, vec, i)) {
+				ret = false;
+				continue;
+			}
+			__imsic_id_read_clear_pending(i);
+			if (tmp_id && !imsic_tmp_id_shared(lpriv, vec, tmp_id))
+				__imsic_id_read_clear_pending(tmp_id);
+			vec->retiring = false;
+			/* Clear the hardware bits before making the ID reusable. */
+			wmb();
+			imsic_vector_free(vec);
+			goto skip;
+		}
+
 		if (READ_ONCE(vec->enable))
 			__imsic_id_set_enable(i);
 		else
@@ -351,6 +392,16 @@ void imsic_vector_force_move_cleanup(struct imsic_vector *vec)
 	raw_spin_unlock_irqrestore(&lpriv->lock, flags);
 }
 
+void imsic_vector_set_tmp_id(struct imsic_vector *vec, u16 tmp_id)
+{
+	struct imsic_local_priv *lpriv = per_cpu_ptr(imsic->lpriv, vec->cpu);
+	unsigned long flags;
+
+	raw_spin_lock_irqsave(&lpriv->lock, flags);
+	WRITE_ONCE(vec->move_tmp_id, tmp_id);
+	raw_spin_unlock_irqrestore(&lpriv->lock, flags);
+}
+
 static bool imsic_vector_move_update(struct imsic_local_priv *lpriv,
 				     struct imsic_vector *vec, bool is_old_vec,
 				     bool new_enable, struct imsic_vector *move_vec)
@@ -451,24 +502,49 @@ struct imsic_vector *imsic_vector_alloc(unsigned int irq, const struct cpumask *
 
 	lpriv = per_cpu_ptr(imsic->lpriv, cpu);
 	vec = &lpriv->vectors[local_id];
-	vec->irq = irq;
+	raw_spin_lock_irqsave(&lpriv->lock, flags);
+	WRITE_ONCE(vec->irq, irq);
 	vec->enable = false;
 	vec->move_next = NULL;
 	vec->move_prev = NULL;
+	raw_spin_unlock_irqrestore(&lpriv->lock, flags);
 
 	return vec;
 }
 
-void imsic_vector_free(struct imsic_vector *vec)
+static void imsic_vector_free(struct imsic_vector *vec)
 {
 	unsigned long flags;
 
 	raw_spin_lock_irqsave(&imsic->matrix_lock, flags);
-	vec->irq = 0;
+	WRITE_ONCE(vec->irq, 0);
+	WRITE_ONCE(vec->move_tmp_id, 0);
 	irq_matrix_free(imsic->matrix, vec->cpu, vec->local_id, false);
 	raw_spin_unlock_irqrestore(&imsic->matrix_lock, flags);
 }
 
+void imsic_vector_free_irq(struct imsic_vector *vec)
+{
+	struct imsic_vector *prev = READ_ONCE(vec->move_prev);
+	struct imsic_local_priv *lpriv;
+	unsigned long flags;
+
+	if (prev) {
+		lpriv = per_cpu_ptr(imsic->lpriv, prev->cpu);
+		raw_spin_lock_irqsave(&lpriv->lock, flags);
+		/* The previous slot may have been reused after completion. */
+		if (prev->move_next == vec) {
+			prev->retiring = true;
+			WRITE_ONCE(prev->irq, 0);
+			WRITE_ONCE(prev->move_next, NULL);
+			__imsic_remote_sync(lpriv, prev->cpu);
+		}
+		raw_spin_unlock_irqrestore(&lpriv->lock, flags);
+	}
+
+	imsic_vector_free(vec);
+}
+
 static void __init imsic_local_cleanup(void)
 {
 	struct imsic_local_priv *lpriv;
diff --git a/drivers/irqchip/irq-riscv-imsic-state.h b/drivers/irqchip/irq-riscv-imsic-state.h
index 189829b86..cc0766b77 100644
--- a/drivers/irqchip/irq-riscv-imsic-state.h
+++ b/drivers/irqchip/irq-riscv-imsic-state.h
@@ -21,7 +21,9 @@ struct imsic_vector {
 	/* Details saved by driver in the vector */
 	unsigned int				irq;
 	/* Details accessed using local lock held */
+	u16					move_tmp_id;
 	bool					enable;
+	bool					retiring;
 	struct imsic_vector			*move_next;
 	struct imsic_vector			*move_prev;
 };
@@ -89,10 +91,11 @@ static inline struct imsic_vector *imsic_vector_get_move(struct imsic_vector *ve
 }
 
 void imsic_vector_force_move_cleanup(struct imsic_vector *vec);
+void imsic_vector_set_tmp_id(struct imsic_vector *vec, u16 tmp_id);
 void imsic_vector_move(struct imsic_vector *old_vec, struct imsic_vector *new_vec);
 
 struct imsic_vector *imsic_vector_alloc(unsigned int irq, const struct cpumask *mask);
-void imsic_vector_free(struct imsic_vector *vector);
+void imsic_vector_free_irq(struct imsic_vector *vec);
 
 void imsic_vector_debug_show(struct seq_file *m, struct imsic_vector *vec, int ind);
 void imsic_vector_debug_show_summary(struct seq_file *m, int ind);
