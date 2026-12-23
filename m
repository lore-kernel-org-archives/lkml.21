Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798048772;
	b=zL36Qf6VunaecB8sgDDlbefr3aqFdqAvS5pFbEc3euOpRUfQm2yM5kQipLir9epbgMDm
	 LeOzoGqhJ9ySKq2W3v7SI3hXOottVzF6H3btI5sREDpfgTioyQ270bH7brrC/NquMqxjT
	 K40vqhTNv0ROTZUI5YV8kOtLvm4rQZUNSLbDrtzCGzTo2+5pJUhWLEEjINN+TzA5lReOT
	 +jP70r8u1K4+Yma80Vm2NksgBVdWjqLmplK2gXDrllImtLQikpleX34YDz2CRdPs6iXN6
	 p/liKaHsZC5G/FHXAKY/Nbk5nJi2TiiB0RQLF5MeyctU8jc3gRw9jpBYQjNWrIl3tbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798048772;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zVpSZ+4kLTGRbtluZy/kAltGlEqbtfP8sjy0jqThhho=;
	b=cdAMvcgjjtGoKzZYmhVBAyqeQX8usAkB/XHfupMNcPPkzJzitsz2IbUHhnVjo8e+Qeny
	 yHMIZzBL5KkLRKnOBeChncEWifEQWKp1lNc8GDITjaGV+IJop1D167DUt604MU2j2Igo/
	 U1YDwq/2PqUIQIQcbS0UX4rPLLVz/UmSq9697OCDwJPKku52IeqrK1Owhx/tPRatkBJHC
	 e+LkWHeu/xfWeP4T3WUbXZQpNmeGh0FwIlnaO5yKrLaSUOEKQz4DgcMgnfoUnFJiPvwjF
	 CQoUYYl0y83Tu2VCr6rwcc3HqrnMRb7D4tzmV389WKGZ8i2t2W8yQNcFHxENtmb1cFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fIgdUQC9;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 724A2606A337
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 17:59:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 724A2606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fIgdUQC9
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38a3a7cb097so4069114eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 09:59:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798048770; x=1798653570; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zVpSZ+4kLTGRbtluZy/kAltGlEqbtfP8sjy0jqThhho=;
        b=fIgdUQC9X0Z9FqXjuFmKqsMilu9xT4jTjJaIZIae+u7MxC07FzEyBTbqsE+PSdYYcR
         R8nWrC0akIGYLFbWo+8PaXoTKw0294i++ffk++UBLdDWONBEGGPJa9EKAH1gquH0H2ma
         YbmqoOGLVSP2Cx7FrBMJY89ocU8Bqk4Nf/KGHcd0ux7Nbyhyz/RHX1G9sSTwPtCqZmV0
         yZWeJKQ/TkWKgKMboWiLYQJyrP72AcQ0+Sm1w4araFmtJxqpWzPr7ExOT+hkSlA67BB+
         Pxkhwdaj9guuzkrng9oQ0Gvmd0QtYeUTgAym2QL7D44iEQmYbszyDvQNOs3JKUpqqOtE
         Qgjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798048770; x=1798653570;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zVpSZ+4kLTGRbtluZy/kAltGlEqbtfP8sjy0jqThhho=;
        b=RPS+mMWePMtM/6Db/NRBC8KoQBlRUBhbKK9e2QwMv0/3x8vv4jALxRIq5vYnzPKXPo
         Ic6AK03TPpHaYdpvzvwaCyvSJqdSZORf/Q519aLhGxQZeZPmBWyVQAxWILQ7itcD7lSw
         uuQ2tzPOJBcJadX6oGp/TjUOthvUyDAMRszt7o8FOjlY7Q+Ae9KIoZ/NiXQnMqRoD85u
         UQUjasvVILu6N1qpOW8i4doeFvJ7mWdBYXVbvzi/VJ6SXJJ248KYsoYOPXqVzSxc21a6
         HaC6X30lxSJUnzRKhRO5dy0DaTGm1MEjHnun8Kf7F6rMKiuuSPZvR4e7IW7rJfYxcyON
         gPXQ==
X-Forwarded-Encrypted: i=1; AL+hErGZIoz2edLI2LBnVoONaoykubSTGNwn3VuOL5dU8LNWYKI98Sd3RKkVzfxvTOp/jXcDBPnjvxKg0aBCfYU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFUHPn1pIUFSvJ88+rDAvZ02HER90AMsgjTdMxkOv87VPhOJ6nB
	jgO7ftwtr4H9MS5W6b3JVlXQjOIO7tx4Tp+3mz/Z4ebbhZT5rJJ2vA3v
X-Gm-Gg: AZFdTZdyo8o4Z9ZutGlPNP+SJnr3d9HI0ZwMP1jWwx7/trrjwatZ7H1JjWak270Kc6U
	zxa5wRTgKUhaa/9n07Wh6ZQKAlFreUvB9AgRpBLpoqNchnZOdJCubD+IbrqH1A91gn0YvwzxYR3
	X8c3iQeLhazUtlvxSY/yTrTxg50v3rtC9A4Qsp4qNWykoJ52DrLD34dOlnI80lZFjQeM1LVDXqO
	xcii11J0yRX+eHyzxiX3CWB8Uxi/762pu7zMh9yQwF/82p8vV/+t9OY4m/pEnsYsz+7JAaNJ/gS
	flmLgRdFfegYET93uJAzMgmJTck7r2o7kQ1J5S2L8tab4w6lDXjfq9sjGqkKUReCTBcYfvhpVyM
	EZBe00nwCeWYcqnCb2h1VM/X86hm/+3HRnwwuPwH5M2hxbm6Zht6AnIXQUqEitCJJxQTDviZJib
	sWedSdsde99qJuRsvB+DMQpi/bUh6Lf49zfz/njjYNrAfiK6o/7y7WunDZpacL5WF+CePsNktKm
	oeeTCVAyAkfWuQ0bmdJDNVjQPaZzq2b+WlWXPF7hH8zxKTGmN2rEiMrGfOVtp8gQQywsop//v6C
	Zq1+2lVL428CXqgSKtUbEt1w3C4v+WsrjDeKRMTM9H4VsM7AqEyJTXt3mXLMUlEQ/avBxX4ScFI
	65krE1ucgvi/DhXQ=
X-Received: by 2002:a05:7300:80d5:b0:376:19bd:2af9 with SMTP id 5a478bee46e88-38b2787ba68mr8714696eec.5.1798048770265;
        Wed, 23 Dec 2026 09:59:30 -0800 (PST)
Received: from localhost.localdomain ([128.14.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38bfd67a38asm18109686eec.3.2026.12.23.09.59.27
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 09:59:29 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
X-Google-Original-From: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
To: Miklos Szeredi <miklos@szeredi.hu>,
	Amir Goldstein <amir73il@gmail.com>,
	fuse-devel@lists.linux.dev
Cc: Dan Williams <djbw@kernel.org>,
	Vishal Verma <vishal.l.verma@intel.com>,
	Dave Jiang <dave.jiang@intel.com>,
	Alison Schofield <alison.schofield@intel.com>,
	John Groves <jgroves@micron.com>,
	Matthew Wilcox <willy@infradead.org>,
	Jan Kara <jack@suse.cz>,
	nvdimm@lists.linux.dev,
	linux-cxl@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] fuse: avoid touching torn-down DAX pages on inode eviction
Date: Thu, 24 Dec 2026 01:59:25 +0800
Message-ID: <20261223175925.94740-1-zhuruofan.zrf@alibaba-inc.com>
X-Mailer: git-send-email 2.50.1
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

When a fsdev DAX device is unbound, kill_dax() notifies the FUSE holder
with MF_MEM_PRE_REMOVE.  fuse_dax_notify_failure() only records
dax_error, while the vmemmap pages backing the device are freed.  DAX
entries left in an extent-map inode's address_space are invalidated
later from fuse_evict_inode() via dax_break_layout_final(), which walks
them with dax_to_folio()/pfn_to_page() and faults on the released
vmemmap.

Add dax_zap_mapping_range() to drop DAX entries without dereferencing
their pages, with periodic rescheduling for large mappings.  Keep DAX
backings referenced on the inode after the last passthrough close while
the mapping still has cached entries, so eviction can check both
dax_alive() and dax_error for each extent and detach from dax_srcu only
after dax_break_layout_final().  For non-cyclic extent maps zap only the
ranges of dead devices before handling the remaining live entries.
New faults and I/O are already rejected via dax_error.

Fixes: e8bc74b6ed1b ("fuse: add extent map I/O support")

Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
---
 fs/dax.c            | 40 ++++++++++++++++++++++++++
 fs/fuse/ext_map.c   | 68 +++++++++++++++++++++++++++++++++++++++++++++
 fs/fuse/fuse_i.h    |  6 ++++
 fs/fuse/inode.c     |  9 ++++--
 fs/fuse/iomode.c    | 17 +++++++++++-
 include/linux/dax.h |  7 +++++
 6 files changed, 144 insertions(+), 3 deletions(-)

diff --git a/fs/dax.c b/fs/dax.c
index 9d161d7..085f955 100644
--- a/fs/dax.c
+++ b/fs/dax.c
@@ -945,6 +945,46 @@ void dax_delete_mapping_range(struct address_space *mapping,
 }
 EXPORT_SYMBOL_GPL(dax_delete_mapping_range);
 
+/*
+ * Remove DAX entries from @mapping without dereferencing the pages they
+ * point to.  This is used when the backing dax device has already been
+ * torn down and its vmemmap may no longer be valid.
+ */
+void dax_zap_mapping_range(struct address_space *mapping,
+			   loff_t start, loff_t end)
+{
+	void *entry;
+	unsigned int scanned = 0;
+	pgoff_t start_idx = start >> PAGE_SHIFT;
+	pgoff_t end_idx;
+	XA_STATE(xas, &mapping->i_pages, start_idx);
+
+	if (end == LLONG_MAX)
+		end_idx = ULONG_MAX;
+	else
+		end_idx = end >> PAGE_SHIFT;
+
+	xas_lock_irq(&xas);
+	xas_for_each(&xas, entry, end_idx) {
+		if (!xa_is_value(entry))
+			continue;
+		entry = wait_entry_unlocked_exclusive(&xas, entry);
+		if (!entry)
+			continue;
+		xas_store(&xas, NULL);
+		mapping->nrpages -= 1UL << dax_entry_order(entry);
+		put_unlocked_entry(&xas, entry, WAKE_ALL);
+		if (++scanned % XA_CHECK_SCHED)
+			continue;
+		xas_pause(&xas);
+		xas_unlock_irq(&xas);
+		cond_resched();
+		xas_lock_irq(&xas);
+	}
+	xas_unlock_irq(&xas);
+}
+EXPORT_SYMBOL_GPL(dax_zap_mapping_range);
+
 static int wait_page_idle(struct page *page,
 			void (cb)(struct inode *),
 			struct inode *inode)
diff --git a/fs/fuse/ext_map.c b/fs/fuse/ext_map.c
index 0c55440..2b3f607 100644
--- a/fs/fuse/ext_map.c
+++ b/fs/fuse/ext_map.c
@@ -327,6 +327,74 @@ bool fuse_ext_map_is_dax(struct fuse_backing *fb)
 	return fb->extents[0].backing->type == FUSE_BACKING_DAXDEV;
 }
 
+#if IS_ENABLED(CONFIG_FS_DAX)
+static bool fuse_daxdev_dead(struct fuse_backing *fb)
+{
+	return fb->dax_error || !dax_alive(fb->dax_dev);
+}
+#endif
+
+void fuse_ext_map_evict_dax(struct inode *inode, struct fuse_backing *fb)
+{
+#if IS_ENABLED(CONFIG_FS_DAX)
+	unsigned int i;
+	bool dead = false;
+	int id;
+
+	if (mapping_empty(inode->i_mapping))
+		return;
+
+	if (!fb) {
+		dax_break_layout_final(inode);
+		return;
+	}
+
+	id = dax_read_lock();
+	if (fb->type == FUSE_BACKING_DAXDEV) {
+		if (fuse_daxdev_dead(fb)) {
+			dax_read_unlock(id);
+			dax_zap_mapping_range(inode->i_mapping, 0, LLONG_MAX);
+		} else {
+			dax_break_layout_final(inode);
+			dax_read_unlock(id);
+		}
+		return;
+	}
+
+	if (WARN_ON(fb->type != FUSE_BACKING_EXTMAP)) {
+		dax_break_layout_final(inode);
+		dax_read_unlock(id);
+		return;
+	}
+
+	for (i = 0; i < fb->nr_extents; i++) {
+		struct fuse_backing *ext_fb = fb->extents[i].backing;
+
+		if (fuse_daxdev_dead(ext_fb)) {
+			dead = true;
+			if (!fb->cycle_length)
+				dax_zap_mapping_range(inode->i_mapping,
+						(fb->extents[i].start),
+						(fb->extents[i].end - 1));
+		}
+	}
+
+	if (dead && fb->cycle_length) {
+		dax_read_unlock(id);
+		dax_zap_mapping_range(inode->i_mapping, 0, LLONG_MAX);
+		return;
+	}
+
+	/*
+	 * For a non-cyclic map, dead ranges were zapped above and all
+	 * remaining entries still belong to live devices.  dax_srcu
+	 * prevents a concurrent kill_dax() from tearing them down.
+	 */
+	dax_break_layout_final(inode);
+	dax_read_unlock(id);
+#endif
+}
+
 int fuse_ext_map_populate(struct fuse_conn *fc, struct fuse_notify_backing_map_out *arg,
 			  struct fuse_extent *ext)
 {
diff --git a/fs/fuse/fuse_i.h b/fs/fuse/fuse_i.h
index f2acbe4..c72aa62 100644
--- a/fs/fuse/fuse_i.h
+++ b/fs/fuse/fuse_i.h
@@ -1347,11 +1347,17 @@ void fuse_file_release(struct inode *inode, struct fuse_file *ff,
 /* backing.c */
 #ifdef CONFIG_FUSE_PASSTHROUGH
 void fuse_backing_put(struct fuse_backing *fb);
+void fuse_ext_map_evict_dax(struct inode *inode, struct fuse_backing *fb);
 #else
 
 static inline void fuse_backing_put(struct fuse_backing *fb)
 {
 }
+
+static inline void fuse_ext_map_evict_dax(struct inode *inode,
+					  struct fuse_backing *fb)
+{
+}
 #endif
 
 struct fuse_backing *fuse_backing_lookup(struct fuse_conn *fc, u64 backing_id);
diff --git a/fs/fuse/inode.c b/fs/fuse/inode.c
index 98af2bb..3f3adcd 100644
--- a/fs/fuse/inode.c
+++ b/fs/fuse/inode.c
@@ -146,8 +146,13 @@ static void fuse_evict_inode(struct inode *inode)
 	/* Will write inode on close/munmap and in all other dirtiers */
 	WARN_ON(inode_is_dirty(inode, false));
 
-	if (IS_DAX(inode))
-		dax_break_layout_final(inode);
+	if (IS_DAX(inode)) {
+		if (IS_ENABLED(CONFIG_FUSE_PASSTHROUGH) &&
+		    FUSE_IS_EXTMAP_DAX(inode))
+			fuse_ext_map_evict_dax(inode, fuse_inode_backing(fi));
+		else
+			dax_break_layout_final(inode);
+	}
 
 	truncate_inode_pages_final(&inode->i_data);
 	clear_inode(inode);
diff --git a/fs/fuse/iomode.c b/fs/fuse/iomode.c
index a571d54..2ae3f15 100644
--- a/fs/fuse/iomode.c
+++ b/fs/fuse/iomode.c
@@ -11,6 +11,7 @@
 #include <linux/sched.h>
 #include <linux/file.h>
 #include <linux/fs.h>
+#include <linux/pagemap.h>
 
 /*
  * Return true if need to wait for new opens in caching mode.
@@ -134,7 +135,21 @@ void fuse_inode_uncached_io_end(struct fuse_inode *fi)
 	fi->iocachectr++;
 	if (!fi->iocachectr) {
 		wake_up(&fi->direct_io_waitq);
-		oldfb = fuse_inode_backing_set(fi, NULL);
+		oldfb = fuse_inode_backing(fi);
+		/*
+		 * Keep a DAX backing pinned after the last passthrough
+		 * open only while the inode still has cached pages/DAX
+		 * entries.  Eviction needs to check whether the backing
+		 * device was torn down before cleaning them; if the
+		 * mapping is empty there is nothing to clean and the
+		 * backing can be released now.
+		 */
+		if (oldfb && (!IS_ENABLED(CONFIG_FUSE_PASSTHROUGH) ||
+			      !fuse_backing_is_dax(oldfb) ||
+			      mapping_empty(&fi->inode.i_data)))
+			oldfb = fuse_inode_backing_set(fi, NULL);
+		else
+			oldfb = NULL;
 	}
 	spin_unlock(&fi->lock);
 	if (oldfb)
diff --git a/include/linux/dax.h b/include/linux/dax.h
index 2e0797e..381e08b 100644
--- a/include/linux/dax.h
+++ b/include/linux/dax.h
@@ -233,6 +233,11 @@ static inline int __must_check dax_break_layout(struct inode *inode,
 static inline void dax_break_layout_final(struct inode *inode)
 {
 }
+
+static inline void dax_zap_mapping_range(struct address_space *mapping,
+					 loff_t start, loff_t end)
+{
+}
 #endif
 
 bool dax_alive(struct dax_device *dax_dev);
@@ -260,6 +265,8 @@ vm_fault_t dax_finish_sync_fault(struct vm_fault *vmf,
 int dax_delete_mapping_entry(struct address_space *mapping, pgoff_t index);
 void dax_delete_mapping_range(struct address_space *mapping,
 				loff_t start, loff_t end);
+void dax_zap_mapping_range(struct address_space *mapping,
+			   loff_t start, loff_t end);
 int dax_invalidate_mapping_entry_sync(struct address_space *mapping,
 				      pgoff_t index);
 int __must_check dax_break_layout(struct inode *inode, loff_t start,
-- 
2.50.1 (Apple Git-155)

