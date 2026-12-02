Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796197122;
	b=pW7eJHsuWPG4uGQQI5yrTVdoV9dgfKLReUL/UpxZauFCpKzGfX/QwcoSIPp1OPAe5fi8
	 ReOH4UeYpwYbuktdDF5kiZKQScVhZGSSPZ8BxGTMtGF9xdFKeuowbfOgDsH/sFhoH+vmB
	 CF6zcvwpXd8DC9dJjvv5ya9W4y4R8KAqHh02TFlUYJaLT6JxYAhAq9XDk0cvj7mROPhkZ
	 lJRDFRkOov8yPOVhuq3dINIEZZkc7AOlNI1FWixUhuSy4DN4anHhgk/Ztzv4aMS7QadHI
	 C3VEmE74vE8we71CvjFhFCSQoXpl4WubZvG9rtSYXC6mtaJRCj8YE1//6u814gY/f5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796197122;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/05luk3zLa8dlgz4Hg6EiA7Rw1awK8dU+VtnobtxvgY=;
	b=lpPJ4lGb/jDXuCoD0DgNENK0HeO6oBjin0jeXIO2WCyx0wVXqHTj47JjQEcGs6w00Ufz
	 eiNCJ1Dpf7W7aA8l7ILTtMseQJwJTsJnKXDqDe5b/oYdzEe4R/fgYAhwIhKDFaPBppqpv
	 jcqu5He1DRAMaERh6TsDZQXTmNVxGpqYBk3wT5O9Gtk3fboxcdTAk1JLhQhkfZ/x9BM7w
	 YOO2Ej0WOjV0WYsAeb6zsFp3bCQvZ3hkDxT3drVKkgYSUUtUZWxLL4gIeWjpPLY19z8I8
	 1QygNPILC8+KwWZYHSU6oeS8SyLN5+b+oOAoR017pRH5/YTxBsmgccqlTtVgAkjqiTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P6TxU6Iz;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E59C606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 07:38:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E59C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P6TxU6Iz
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-cd69954c755so9181191a12.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 23:38:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796197121; x=1796801921; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/05luk3zLa8dlgz4Hg6EiA7Rw1awK8dU+VtnobtxvgY=;
        b=P6TxU6IzsSS6yC+jWbYgbodsSBhFOx8k7utEfR1BjSe1JfWXaR4utFXLBTE4ZaYqkz
         Hqpa/NmnR5YZ8CLBgDSHEeA0luAttd6YLJktBlAz9yGrlJMmreWS9+yPro/Pq2+LADQk
         a0USYEUJOJXKyqorQtCIvR2HDmBpEvCr54XyT6N9z6dTyBLGxlK2O0hhzNgPPt6I51En
         s/aBgsB/9PVnoYrA0eCIZC5RQKVlWtRVjj/ZrMDBi4ISv7GAoZctfx7HCeRw5JrPY/yy
         e4Zti21I/pJ9wG3XzySPxjSMAnC892pbBVDnWSLsDHSyX0NivcWMphoSPfUnzxVLUvo1
         XyhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796197121; x=1796801921;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/05luk3zLa8dlgz4Hg6EiA7Rw1awK8dU+VtnobtxvgY=;
        b=cQlcUf6JZLWUTmdr+NyDn6omM10/3+OlrIfFWUqf06SKLUViwjwMJLewYbgymne+OC
         K78H6lnIIbBM3BqPhyvNSpXt5UJde3cqGQtIF/CQ/KYiOs34e3juDEyVyPnVKWglHFWT
         1Z/pjhWLOsgiStoMSwk9m91O2AZEp72ViC8eDEGzWbdKMs5Tdti9q0Gw7ELzELuuZQxB
         zWAanJ23N/CpN7c1ppEcsba/VGrjTEDcbYeqZo2cw9mOKzQPZnA34HjX34AgBAkqsDHc
         KNh9EpQu1K/QSa7Pr4oiLsh0xIhF/KlcpbVEVwIumcw63DiYESAvSKRoKHKJfxILHmiu
         pRIw==
X-Forwarded-Encrypted: i=1; AL+hErFGKZpcWZoZNopy5Sb8G1Cnk9VO6WsrEiZkHXLE1t3zony/OPSHRAnOd0yVjynZuXA96OAxm2NlQsWz8e4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/b5455JTWGMJmafEuYa4Mk9z87Z1AvlucPn1FLIgqZQeH6WLN5
	SEMQZUKyyl1JYBa70d+fzYov61uGC8/i1a9q33xTPDb45vZCnNc/EmzG
X-Gm-Gg: AZFdTZfdsrr9e/nkyv5YkNuqQ8qcACzzm3kNX9cDfm/w4W8uBAqnsxYA2xJV2VDe2gh
	6DkfSSLXBLdR68bshGLx5O/DfZq1GDpjV+knZwIDosNdJVyTm6WMEtO2ewOuXDn5BrsKRc8YCzm
	MHMJHhfms9m0ckuFePVNjnbSmSm1IhRL6qKkRO+miaL7r2NePhtT53kJ9mRg+6kSBLQg0ZS9Slx
	6gDUb3vCEUTDTIqK/MYY95XhxkZL/cVNxf8nUSqZysU+sbWVXKKShmYv1BViBC1x7zGvlegHIRf
	odUge1aRq814M1W4jo+CtO7rExvmhJvxGxPJg7Om4JofrjRvAdOlsj0ybN03OEav08xGBVRaNgR
	p/EkSUBv6u+tHvpoLNAFYhvMj0rUOEqG5groQC/mJcgd0OymKfuC2nZpaNmRlTKkPyCjyShhWz3
	LHD/LoLIC4IOu7l7MCcpZ/ME0UJGXaCIMrkXQopgmnM9Wz9eJLvQ4S21EgVTNsfwPFA4YV6BEcH
	jmJbp/eaxbYT6u/kyFr1nzZbIajRD0poeKBmnlYYmJdEjPPgk/i89lAnCOsUhbH7n58CsiRzKPr
	b344gSUj7k8OoA6tcePR8PxqhU0S998COLNDZKx2qxqoG/yJXYmC7P+Ws/r9mzy7SrzDikvPRiz
	CpNv7+DuAbYE6HzxJg1t1bbvZLJUUp3zXa8C5FmCerXLuwWlphmDLMh8SBok8p3dDEsD9bcUHnS
	GgyhlYlTwD58MO9gw1uT4F3Q==
X-Received: by 2002:a17:90b:248e:b0:3b5:29e:11a8 with SMTP id 98e67ed59e1d1-3b5029e13e8mr18331095a91.8.1796197121506;
        Tue, 01 Dec 2026 23:38:41 -0800 (PST)
Received: from LAPTOP-3B99V33A ([240c:c983:10:3f3:204f:902a:c2ed:bb15])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b4efb59622sm18530971a91.4.2026.12.01.23.38.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 23:38:41 -0800 (PST)
From: "Bin Luo (University of Electronic Science and Technology of China)" <luob87709@gmail.com>
To: mkp@kernel.org
Cc: michael.christie@oracle.com,
	bvanassche@acm.org,
	linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] scsi: target: use kref_get_unless_zero() in PR deve lookups
Date: Wed,  2 Dec 2026 15:38:31 +0800
Message-ID: <20261202073831.1198-1-luob87709@gmail.com>
X-Mailer: git-send-email 2.51.0.windows.1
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

core_get_se_deve_from_rtpi(), __core_scsi3_do_alloc_registration(), and
__core_scsi3_check_aptpl_registration() look up a struct se_dev_entry on
nacl->lun_entry_hlist under rcu_read_lock() without holding
nacl->lun_entry_mutex, and then unconditionally call kref_get() on
deve->pr_kref.

Concurrently, core_disable_device_list_for_node() (and the dynamic-to-
explicit replacement path in core_enable_device_list_for_node()) unlinks
the entry via hlist_del_rcu(), drops the last pr_kref via kref_put(),
waits on orig->pr_comp, and frees the entry via RCU.  If an RCU reader
finds the entry before hlist_del_rcu() completes and reaches kref_get()
after pr_kref has already dropped to zero, it resurrects a zero refcount
and later dereferences a freed se_dev_entry after rcu_read_unlock():

  refcount_t: addition on 0; use-after-free.
  WARNING: lib/refcount.c:34 at refcount_warn_saturate+0xc0/0xe0
  Workqueue: target_submission target_queued_submit_work
  Call Trace:
   __core_scsi3_do_alloc_registration.isra.0+0x6ce/0x8e0
   __core_scsi3_alloc_registration+0x9b/0xd60
   core_scsi3_emulate_pro_register+0x5c4/0xe60
   target_scsi3_emulate_pr_out+0xe93/0x2040

Use kref_get_unless_zero() in all three RCU readers, skip entries whose
pr_kref has already reached zero, and avoid storing a dying se_dev_entry
pointer into pr_reg->pr_reg_deve before a reference is acquired.

Fixes: 29a05deebf6c ("target: Convert se_node_acl->device_list[] to RCU hlist")
Signed-off-by: Bin Luo (University of Electronic Science and Technology of China) <luob87709@gmail.com>
---
Found by static call-chain audit and reproduced on v7.4-rc4 (same code in
v7.4-rc5 / current master) in QEMU x86_64 with CONFIG_KASAN=y,
CONFIG_TARGET_CORE=y, CONFIG_LOOPBACK_TARGET=y, and preempt=full using
tcm_loop + configfs mapped LUN unlink/relink racing against SG_IO
PERSISTENT RESERVE OUT (with a kretprobe scheduling-delay helper on
target_nacl_find_deve()).

Validation:
- scripts/checkpatch.pl --strict: 0 errors, 0 warnings, 0 checks
- W=1 KASAN build of drivers/target/target_core_device.o and
  drivers/target/target_core_pr.o: 0 warnings, 0 errors
- Patched QEMU regression: 1000 PR iterations with workqueue preemptions,
  0 refcount warnings and 0 crashes.

 drivers/target/target_core_device.c |  3 ++-
 drivers/target/target_core_pr.c     | 20 +++++++++++---------
 2 files changed, 13 insertions(+), 10 deletions(-)

diff --git a/drivers/target/target_core_device.c b/drivers/target/target_core_device.c
index c5d5d6a..46ade15 100644
--- a/drivers/target/target_core_device.c
+++ b/drivers/target/target_core_device.c
@@ -220,7 +220,8 @@ struct se_dev_entry *core_get_se_deve_from_rtpi(
 		if (lun->lun_tpg->tpg_rtpi != rtpi)
 			continue;
 
-		kref_get(&deve->pr_kref);
+		if (!kref_get_unless_zero(&deve->pr_kref))
+			continue;
 		rcu_read_unlock();
 
 		return deve;
diff --git a/drivers/target/target_core_pr.c b/drivers/target/target_core_pr.c
index ca1a280..3a866af 100644
--- a/drivers/target/target_core_pr.c
+++ b/drivers/target/target_core_pr.c
@@ -626,6 +626,7 @@ static struct t10_pr_registration *__core_scsi3_do_alloc_registration(
 	int aptpl)
 {
 	struct t10_pr_registration *pr_reg;
+	struct se_dev_entry *deve;
 
 	pr_reg = kmem_cache_zalloc(t10_pr_reg_cache, GFP_ATOMIC);
 	if (!pr_reg) {
@@ -652,15 +653,15 @@ static struct t10_pr_registration *__core_scsi3_do_alloc_registration(
 		pr_reg->pr_reg_deve = dest_deve;
 	} else {
 		rcu_read_lock();
-		pr_reg->pr_reg_deve = target_nacl_find_deve(nacl, mapped_lun);
-		if (!pr_reg->pr_reg_deve) {
+		deve = target_nacl_find_deve(nacl, mapped_lun);
+		if (!deve || !kref_get_unless_zero(&deve->pr_kref)) {
 			rcu_read_unlock();
 			pr_err("Unable to locate PR deve %s mapped_lun: %llu\n",
-				nacl->initiatorname, mapped_lun);
+			       nacl->initiatorname, mapped_lun);
 			kmem_cache_free(t10_pr_reg_cache, pr_reg);
 			return NULL;
 		}
-		kref_get(&pr_reg->pr_reg_deve->pr_kref);
+		pr_reg->pr_reg_deve = deve;
 		rcu_read_unlock();
 	}
 	pr_reg->pr_res_mapped_lun = mapped_lun;
@@ -927,6 +928,7 @@ static int __core_scsi3_check_aptpl_registration(
 {
 	struct t10_pr_registration *pr_reg, *pr_reg_tmp;
 	struct t10_reservation *pr_tmpl = &dev->t10_pr;
+	struct se_dev_entry *deve;
 	unsigned char i_port[PR_APTPL_MAX_IPORT_LEN] = { };
 	unsigned char t_port[PR_APTPL_MAX_TPORT_LEN] = { };
 	u16 tpgt;
@@ -958,14 +960,14 @@ static int __core_scsi3_check_aptpl_registration(
 			 * is released by __core_scsi3_add_registration() below.
 			 */
 			rcu_read_lock();
-			pr_reg->pr_reg_deve = target_nacl_find_deve(nacl, mapped_lun);
-			if (!pr_reg->pr_reg_deve) {
-				pr_err("Unable to locate PR APTPL %s mapped_lun:"
-					" %llu\n", nacl->initiatorname, mapped_lun);
+			deve = target_nacl_find_deve(nacl, mapped_lun);
+			if (!deve || !kref_get_unless_zero(&deve->pr_kref)) {
+				pr_err("Unable to locate PR APTPL %s mapped_lun: %llu\n",
+				       nacl->initiatorname, mapped_lun);
 				rcu_read_unlock();
 				continue;
 			}
-			kref_get(&pr_reg->pr_reg_deve->pr_kref);
+			pr_reg->pr_reg_deve = deve;
 			rcu_read_unlock();
 
 			pr_reg->pr_reg_nacl = nacl;
-- 
2.43.0

