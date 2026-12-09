Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796847118;
	b=wodtFA7Hf7XhKfEoIiTafV+kduAaNUcF6XNykDieGhyJB80NMmgSh9DmvwqiK9v6wxY0
	 YeC+bhAq/TR66ggbJksKSDbIOayd1fu6uvE7rnz8++Of3/XhsqwcRzpt5DyrTN2eCf+mg
	 1NHPPeyJLFu6ro/AIOkNZNYmhK7FDHX+k6KynVyEJ//fB5ZCPAH2S5h3PR0JpGK2OIYKh
	 X2qC3AXBeuuo9lTLHb8qLXngZhe3fxQN9uSOXnc6/brP1T2XxgV9xSj55xKxCoKC4/6LM
	 I7zMQJcXN2/prhj/26V8+RVSD3bEPD8FHDwHkT55kTRu6BzfWskow0bp0l42kzUnb+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796847118;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=9xAnZC4BqPi0g36PTMAcsu0NqZbv5oucOL9k/FoIIs0=;
	b=lExjGYsf672kKI38sQ34qYOJNwAvj0XKJt1TPgIAKC8xiSCRyny4CAAo4uvhoLD+utLN
	 1tw/+9vwfxUdQGybpHkefofe32OryNQ7ip1g7SdzO9vQ3SzegryQlTqmEOMHdcnHiJ7vS
	 1xXHjmJGnA86eQu8WyV6p4GOzSxgo3lQ7GgZcWKiOTaxV2Kqq9DXQkcIVHDBfJkG4YNfc
	 FxoGCKR0a7SSb0TdsC/5mWEPm4LIa+upMWltNENB24kG5vxPgcEn8sXFDeOF5cv1BE2Ht
	 ksCmxsSv3TtOVudLYI+CZ42LZreESG380199kduaCzZ5AFS6B9nxupm76O2G0jjsCEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=dLQ3Aktm;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b="u9br7H/e";
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C0B9606A31D;
	Wed,  9 Dec 2026 20:11:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C0B9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=dLQ3Aktm;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=u9br7H/e
Date: Wed, 09 Dec 2026 20:11:53 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796847115;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=9xAnZC4BqPi0g36PTMAcsu0NqZbv5oucOL9k/FoIIs0=;
	b=dLQ3AktmSRIgZUv5LVZET874/ACO3HMmzJrcb2L3gTPYTwWQl1HicI842S+hZNrFvNv2c7
	Cz1W/qex+5pBGPBThdRVmEV88xUcq8VUa60r1VegfLeijdu4FrujuUHdQ6uaJCJJYHVrSS
	CueUTRPa/VUN6XpUce6wWja6JDcST/IFbKCcNe6LvcckiQcVM7VnsBreQI5p6GTpXohvGU
	k34IsqgFI+zwS6xcqlQel5JZrxkD6th+W2owt7MlJOq0AsaVHX6yOVQbVNKv32cPI6fUUj
	m+am2JQp0MB592mozXo2AWEs48ey5iFlvp/uOFzOfRT2LqoZx+TrUPbOuvdFUw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796847115;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=9xAnZC4BqPi0g36PTMAcsu0NqZbv5oucOL9k/FoIIs0=;
	b=u9br7H/eo2/17oRqMIYcTh+oHbeLIrALodYNIc0UUMG2s8MxvgCulhJVLmlhz+lqpxMgGd
	/0hNaqe1UNEx9RCQ==
From: "tip-bot2 for Evangelos Petrongonas" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: irq/core] genirq/cpuhotplug: Look up each descriptor once in
 the hotplug walks
Cc: Evangelos Petrongonas <epetron@amazon.de>,
 Thomas Gleixner <tglx@kernel.org>, x86@kernel.org,
 linux-kernel@vger.kernel.org, maz@kernel.org
In-Reply-To: <20261208145105.69017-1-epetron@amazon.de>
References: <20261208145105.69017-1-epetron@amazon.de>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179684711319.2286038.6670667353769848827.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the irq/core branch of tip:

Commit-ID:     c0572de782bb6ee9111ee9a7f1cc34dc42a95f01
Gitweb:        https://git.kernel.org/tip/c0572de782bb6ee9111ee9a7f1cc34dc42a=
95f01
Author:        Evangelos Petrongonas <epetron@amazon.de>
AuthorDate:    Tue, 08 Dec 2026 14:51:05=20
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Wed, 09 Dec 2026 21:07:07 +01:00

genirq/cpuhotplug: Look up each descriptor once in the hotplug walks

When a CPU goes online or offline, irq_affinity_online_cpu() and
irq_migrate_all_off_this_cpu() walk all interrupt descriptors with
for_each_active_irq(). That iterator finds each descriptor in the maple
tree but returns only its number, so with SPARSE_IRQ the irq_to_desc()
in the loop body searches the tree a second time.

Add for_each_active_irq_desc(), which hands out the descriptor the
search found, and use it in both walks. Commit 171cc0d9eed1
("genirq/proc: Speed up /proc/interrupts iteration") made a similar
change for /proc/interrupts.

Both walks hold sparse_irq_lock, the offline one through
takedown_cpu(), so a descriptor stays valid after the RCU section of
the search and needs no reference count.

Signed-off-by: Evangelos Petrongonas <epetron@amazon.de>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Link: https://patch.msgid.link/20261208145105.69017-1-epetron@amazon.de
---
 kernel/irq/cpuhotplug.c | 10 +++-------
 kernel/irq/internals.h  |  6 ++++++
 kernel/irq/irqdesc.c    | 15 +++++++++++++++
 3 files changed, 24 insertions(+), 7 deletions(-)

diff --git a/kernel/irq/cpuhotplug.c b/kernel/irq/cpuhotplug.c
index cd5689e..6669e45 100644
--- a/kernel/irq/cpuhotplug.c
+++ b/kernel/irq/cpuhotplug.c
@@ -171,12 +171,10 @@ static bool migrate_one_irq(struct irq_desc *desc)
 void irq_migrate_all_off_this_cpu(void)
 {
 	struct irq_desc *desc;
-	unsigned int irq;
=20
-	for_each_active_irq(irq) {
+	for_each_active_irq_desc(desc) {
 		bool affinity_broken;
=20
-		desc =3D irq_to_desc(irq);
 		scoped_guard(raw_spinlock, &desc->lock) {
 			affinity_broken =3D migrate_one_irq(desc);
 			if (affinity_broken && desc->affinity_notify)
@@ -184,7 +182,7 @@ void irq_migrate_all_off_this_cpu(void)
 		}
 		if (affinity_broken) {
 			pr_debug_ratelimited("IRQ %u: no longer affine to CPU%u\n",
-					    irq, smp_processor_id());
+					    irq_desc_get_irq(desc), smp_processor_id());
 		}
 	}
 }
@@ -233,11 +231,9 @@ static void irq_restore_affinity_of_irq(struct irq_desc =
*desc, unsigned int cpu)
 int irq_affinity_online_cpu(unsigned int cpu)
 {
 	struct irq_desc *desc;
-	unsigned int irq;
=20
 	irq_lock_sparse();
-	for_each_active_irq(irq) {
-		desc =3D irq_to_desc(irq);
+	for_each_active_irq_desc(desc) {
 		scoped_guard(raw_spinlock_irq, &desc->lock)
 			irq_restore_affinity_of_irq(desc, cpu);
 	}
diff --git a/kernel/irq/internals.h b/kernel/irq/internals.h
index 13c247d..b6e841b 100644
--- a/kernel/irq/internals.h
+++ b/kernel/irq/internals.h
@@ -158,6 +158,12 @@ static inline void irq_proc_update_valid(struct irq_desc=
 *desc) { }
 #endif
=20
 struct irq_desc *irq_find_desc_at_or_after(unsigned int offset);
+struct irq_desc *irq_get_next_desc(unsigned int offset);
+
+/* sparse_irq_lock must be held across the walk */
+#define for_each_active_irq_desc(desc)					\
+	for (desc =3D irq_get_next_desc(0); desc;				\
+	     desc =3D irq_get_next_desc(irq_desc_get_irq(desc) + 1))
=20
 extern bool irq_can_set_affinity_usr(unsigned int irq);
=20
diff --git a/kernel/irq/irqdesc.c b/kernel/irq/irqdesc.c
index 3f7bfe0..960dca6 100644
--- a/kernel/irq/irqdesc.c
+++ b/kernel/irq/irqdesc.c
@@ -946,6 +946,21 @@ unsigned int irq_get_next_irq(unsigned int offset)
 	return desc ? irq_desc_get_irq(desc) : total_nr_irqs;
 }
=20
+/**
+ * irq_get_next_desc - get the next allocated interrupt descriptor
+ * @offset:	where to start the search
+ *
+ * The caller has to keep the returned descriptor alive, usually by holding
+ * sparse_irq_lock. RCU only covers the search itself.
+ *
+ * Return: the descriptor at or after @offset, or NULL if there is none.
+ */
+struct irq_desc *irq_get_next_desc(unsigned int offset)
+{
+	guard(rcu)();
+	return irq_find_desc_at_or_after(offset);
+}
+
 struct irq_desc *__irq_get_desc_lock(unsigned int irq, unsigned long *flags,=
 bool bus,
 				     unsigned int check)
 {
