Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798045337;
	b=XxXQpYBGns/elkciP4W8dqGDl+ZDAeuMF4eD8j42/XW0HV1aP73foC8IFNZRbyPJudRy
	 Vdfdf8HTOP3wKEToBpslQulj/09lkIO7B0kUkbeuQK4LU6lEHLjs5AW0nWIpvSAv0KoGj
	 VcQCK6jU3JE+bOWMdJH5SMC2D0Vxm5TbWdUqul73g1D6TEmlcRk8zgtsoBvQo20gY0kjP
	 bQ4EbkRLuDWVHwkKBEsV3tEBP4YVLZgLHzlkvwO5pElh9lnmrfTkWFP5dTlZ3tsDTAvQD
	 lsFkZUhorilNAOeg95nnk8Cef1NPmM3Sy3tF2XoB1H7pdTq8X8bkx83Px5RF0NWT6FA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798045337;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EkIJSS9MOyGTJ2pGx8IH+F935UnxZxGi7XDyi0v6/Vk=;
	b=XGQJIcKC+Lc1x0aIP2uzKkfFZFQCzUhVQnq9mrC9LT1ExAT5mrE8bHEj4z1HjIDPNt9c
	 1BX20b1ZT71GJ12a252e/R3g/XYveSRW8Pe516ZiiLkFfdV75EIyjJGsXM2fKpA/Pa1qA
	 4xF2OiW5r7mtAtCB51k6H3oJDYZ9x2dZ1ytxfbnYyTnntuJ/TuYoYt5oJ0+FVul8C5zrs
	 i3RaywXb0COTgucDAvfxFW+CVmzaoUiQAn1dmctBS1mon6A+tFYdhJ+NphslgqQTMJziF
	 goJNCr8qFSYhjvYMVp1KORCt/Y8OXq28jiOh/SpnEx34MZE9TzN0tBKMAS4mCO/NGIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d7WHWp3N;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80D79606A33B
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 17:02:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80D79606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d7WHWp3N
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1bd2ee5cfbdso456169c88.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 09:02:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798045336; x=1798650136; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EkIJSS9MOyGTJ2pGx8IH+F935UnxZxGi7XDyi0v6/Vk=;
        b=d7WHWp3NB/mkaXQXZ/7R9fbZKd9SP1up4dI0WArpad6xLCQGjlyWyMmdcpP3krZT0Z
         WPElRGRQIfTcTabdfjgHT+1maILKBZO6pUu/lvV4fsqAQe3a/CaZVxvSNS88weNwADS8
         1iAGnSww9IdHroibInkFH/PQ7eKD80fFV8s4Rnx5USsQfZ1YvZWB2CMwKb4VHnq6/dMz
         N/q6U+xnt9v/MwzJdrtOiki10+M61E0QF/oPtspLi7PW7T/Ij0ROsW/AJaeLVjocToWv
         jJcD2QVn3bX3sFH+SAc6uN5ovLp8RQa+M3vKiheF0f+EnMeUdJ0pe49CVW64uC9e8a46
         /M2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798045336; x=1798650136;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EkIJSS9MOyGTJ2pGx8IH+F935UnxZxGi7XDyi0v6/Vk=;
        b=KMPOa3oYPQnp1oQKA9Omqv8ql6arv2eUVv7EkkOGyL5P+mlsKMzYDXuTMEqFxZZdUg
         HZ5KObsRryQY/AfLf96jW1ZQT+lpVXm/15w4xLpH/iVWK6V78lORP4hnckJwyWtUAFPx
         LpN49QEZIPcIflR67Q7Utv32imIZNUQMrAKDvFE7v5vIqj+9gD7sEPxPTMUB85wd7k9o
         ZZAhWvBNkW+7ph/pjVlDr12NoYNRMSwqn+Rw9JPYfmkW+doZIkvrhbvzfhmHeBw5ravl
         ZzmtFZt5F/YMggDZffhAOc1GgVEzfpyC3fHoT48EtY3X0mSSwVF0gjenDDg35hUSd3ch
         aj1w==
X-Forwarded-Encrypted: i=1; AL+hErEMLJBxcvycI/NklTck7fI6kP9ZzLLpE34Ew6q3BrW3KOkqeqvQLf7dpmfY5T9SWJNpqHltT3K9hAkALnA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEMPU0IAA6aQmF84PlpJzZ/U3EKebTVqY1y7Olxu1+3QrFOpo5M
	dWt2r1G38VnphjXuFwqw6w89EMjwZWNEq8Y/iudI7HWjfO5Wjcj8Dzro
X-Gm-Gg: AZFdTZcmhWZN6aoE4Smfnhk/b36+SnzUT3E2Cvw4J8lmurdBNwU+p8d8RrfV7FCd6T9
	Q2xVoCFNCwZzP4XBWOwtnheS1Cd2OiUWz4G309xzxrc+wOV3hfnFtNrOS6XIyhHGFTH1rAtBkPV
	bPOXcp2iZQitDeNxd3aikpuLiV91+GE3Qc5rgxcs9Waeh+oa0A1S0w9FCy/qTkNIgawrU+nAbi4
	nvvBPtefexfcLxgoa4yvrVyO4KzFcXAZkVD4U6wleWkC3I8FwYMymey0pnTb2vdgR8fMHk1A9gQ
	Dy+OGWJCs+wHsZgXm3AKikbwUHwprTdgVz0IGGVRiD1UWd8QEFfOIUHpUMmMHFi41ZgV6eezLN7
	102iv9YlmFIXxCGOw/3wNivoYtOceHuOYXyO7ADkgaO8xEl861ACf8QkRnjJ3LoxLfO9EqII9Uv
	vapMeN3/4ie9fYPqBqPMtoLBDy7CeNGveGWrxrQWJUzOJWVfYfnzujng7KEalKGOwCqGAw9v1/8
	9HwSdHcTlQ6SobEaMS2hbu0v82C9EIv4dBHuJ/gf1IN0sulUn/O1d7eVJbqTBW/vvUSXpaYpZM4
	TsB2XsZcUMoZ/cIu2red3zeT/DvHfI10eOnkh1GhVSLLRTDRaEUjKDsmrCZAgfAOZmag1srbZrQ
	Juz9H5fF7xEIb0nEfCftvBTsAt/iRNCs4/QTg
X-Received: by 2002:a05:7022:b186:10b0:1b7:7637:2513 with SMTP id a92af1059eb24-1c9b818857cmr5863874c88.13.1798045336522;
        Wed, 23 Dec 2026 09:02:16 -0800 (PST)
Received: from localhost.localdomain ([128.14.31.132])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15e18dd03sm43745121c88.5.2026.12.23.09.02.13
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 09:02:16 -0800 (PST)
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
Subject: [PATCH] fuse: avoid touching torn-down DAX pages on inode eviction
Date: Thu, 24 Dec 2026 01:02:11 +0800
Message-ID: <20261223170211.76356-1-zhuruofan.zrf@alibaba-inc.com>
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
their pages.  Keep DAX backings referenced on the inode after the last
passthrough open until eviction so that fuse_evict_inode() can check
whether the backing's dax device is still alive.  If it is not, use
dax_zap_mapping_range() instead of dax_break_layout_final().  New faults
and I/O are already rejected via dax_error.

Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
---
 fs/dax.c            | 33 +++++++++++++++++++++++++++++++++
 fs/fuse/ext_map.c   | 32 ++++++++++++++++++++++++++++++++
 fs/fuse/fuse_i.h    |  6 ++++++
 fs/fuse/inode.c     |  9 +++++++--
 fs/fuse/iomode.c    | 12 +++++++++++-
 include/linux/dax.h |  7 +++++++
 6 files changed, 96 insertions(+), 3 deletions(-)

diff --git a/fs/dax.c b/fs/dax.c
index 9d161d7..259c895 100644
--- a/fs/dax.c
+++ b/fs/dax.c
@@ -945,6 +945,39 @@ void dax_delete_mapping_range(struct address_space *mapping,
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
+	}
+	xas_unlock_irq(&xas);
+}
+EXPORT_SYMBOL_GPL(dax_zap_mapping_range);
+
 static int wait_page_idle(struct page *page,
 			void (cb)(struct inode *),
 			struct inode *inode)
diff --git a/fs/fuse/ext_map.c b/fs/fuse/ext_map.c
index 0c55440..03b2e4f 100644
--- a/fs/fuse/ext_map.c
+++ b/fs/fuse/ext_map.c
@@ -327,6 +327,38 @@ bool fuse_ext_map_is_dax(struct fuse_backing *fb)
 	return fb->extents[0].backing->type == FUSE_BACKING_DAXDEV;
 }
 
+bool fuse_backing_has_dead_dax(struct fuse_backing *fb)
+{
+	unsigned int i;
+	bool dead = false;
+	int id;
+
+	if (!fb)
+		return false;
+
+	id = dax_read_lock();
+	switch (fb->type) {
+	case FUSE_BACKING_DAXDEV:
+		dead = !dax_alive(fb->dax_dev);
+		break;
+	case FUSE_BACKING_EXTMAP:
+		for (i = 0; i < fb->nr_extents; i++) {
+			struct fuse_backing *ext_fb = fb->extents[i].backing;
+
+			if (!dax_alive(ext_fb->dax_dev)) {
+				dead = true;
+				break;
+			}
+		}
+		break;
+	default:
+		break;
+	}
+	dax_read_unlock(id);
+
+	return dead;
+}
+
 int fuse_ext_map_populate(struct fuse_conn *fc, struct fuse_notify_backing_map_out *arg,
 			  struct fuse_extent *ext)
 {
diff --git a/fs/fuse/fuse_i.h b/fs/fuse/fuse_i.h
index f2acbe4..8098834 100644
--- a/fs/fuse/fuse_i.h
+++ b/fs/fuse/fuse_i.h
@@ -1347,11 +1347,17 @@ void fuse_file_release(struct inode *inode, struct fuse_file *ff,
 /* backing.c */
 #ifdef CONFIG_FUSE_PASSTHROUGH
 void fuse_backing_put(struct fuse_backing *fb);
+bool fuse_backing_has_dead_dax(struct fuse_backing *fb);
 #else
 
 static inline void fuse_backing_put(struct fuse_backing *fb)
 {
 }
+
+static inline bool fuse_backing_has_dead_dax(struct fuse_backing *fb)
+{
+	return false;
+}
 #endif
 
 struct fuse_backing *fuse_backing_lookup(struct fuse_conn *fc, u64 backing_id);
diff --git a/fs/fuse/inode.c b/fs/fuse/inode.c
index 98af2bb..f9a0023 100644
--- a/fs/fuse/inode.c
+++ b/fs/fuse/inode.c
@@ -146,8 +146,13 @@ static void fuse_evict_inode(struct inode *inode)
 	/* Will write inode on close/munmap and in all other dirtiers */
 	WARN_ON(inode_is_dirty(inode, false));
 
-	if (IS_DAX(inode))
-		dax_break_layout_final(inode);
+	if (IS_DAX(inode)) {
+		if (FUSE_IS_EXTMAP_DAX(inode) &&
+		    fuse_backing_has_dead_dax(fuse_inode_backing(fi)))
+			dax_zap_mapping_range(inode->i_mapping, 0, LLONG_MAX);
+		else
+			dax_break_layout_final(inode);
+	}
 
 	truncate_inode_pages_final(&inode->i_data);
 	clear_inode(inode);
diff --git a/fs/fuse/iomode.c b/fs/fuse/iomode.c
index a571d54..6e99daa 100644
--- a/fs/fuse/iomode.c
+++ b/fs/fuse/iomode.c
@@ -134,7 +134,17 @@ void fuse_inode_uncached_io_end(struct fuse_inode *fi)
 	fi->iocachectr++;
 	if (!fi->iocachectr) {
 		wake_up(&fi->direct_io_waitq);
-		oldfb = fuse_inode_backing_set(fi, NULL);
+		oldfb = fuse_inode_backing(fi);
+		/*
+		 * Keep DAX backings pinned until inode eviction so
+		 * fuse_evict_inode() can check whether the dax device was
+		 * torn down before touching DAX entries.
+		 */
+		if (oldfb && (!IS_ENABLED(CONFIG_FUSE_PASSTHROUGH) ||
+			      !fuse_backing_is_dax(oldfb)))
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

