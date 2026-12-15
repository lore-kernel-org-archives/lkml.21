Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797319755;
	b=SuyflZhuZOzfFm3OT/mZCEv1aqNLtEj+evsMV3Kbqno3GUuPJlY6p57gwj1q9+oKUHGi
	 WTrNB9On+jMZ+aCdWErq8yiwV/Ycy2Lr+XXpLtVWkPLjMFpOHJi0n0+LbbecL2j1ZWjxB
	 e5C2x7jya0mPtm/6XyLQeV72YGfVHdIVTgx4dnq2NWYJ1b7Z8t+3P2/mYjB7Hs+vlNJSm
	 UBhyRznX5HWDBDJIjZBQGIMNK85H6AjWD/n4lt+lI6XbCVWqZOk12XujuiVTi0KSbP2cc
	 Ht0moLkbVicubrUGzFfzXvALczjO71nX5nrN/yECfElSDB0ExzRsx5+e1iEs/Oz/EeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797319755;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/lLcbfqxlGLscnrFMdcOfYWbT4123W7lWJ9kMVcZySY=;
	b=NOva+QB7H8/Rad+RW7YrHaJsJC/pSgn4cDFOkzNrOFquHUPVUdDBFwJ5cQ+4hE5VqUUM
	 M7lPucZPFHZcsG8iQ4UsddzXQGajIULQCQmaaOmFCFSPgWccUw2jaESHxSjTF3EfyqjBI
	 6Vg0PRmRQDjclGD05CiIwpMtCtYqwd3MiOKpBIBbsjfyTXn/4FKeKdix3P6vVIuwYiBZK
	 wOtNAxoA90Kh5/LLarFpZ71sSXoC4epG9KE75kmzbIMeJtCxwu0kBVsG5tTzq4CiyEfzy
	 WkO/Tq350/Ceu3HdjS0l+omhreszHHlEnwe7yIFDLz5y3GBtgEowIpWAJHlUo4osNqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=fGBbalLp;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3BF4606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:29:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3BF4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=fGBbalLp
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4a9be758734so226296f8f.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 23:29:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797319753; x=1797924553; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/lLcbfqxlGLscnrFMdcOfYWbT4123W7lWJ9kMVcZySY=;
        b=fGBbalLp6gBage/lBjsC+TUqN7y73+SokQnr+o5YyBGmbY6EpRmTbfm5OnRfB8puqo
         +x9t71tUYz20NJ/B7VIK9+id6umE6QxNKcOK8Tj4RH4DOytNDpCMwWTjj60VygJRRZam
         pNzU0wUzuR9s0I3i6yZiAYVSjuWt1T2y2gopePAolZGk6u+MuiwCtuCP7+eSv7hZtqQj
         yn+cuIWOuzov7NK5y+m4UBmIqiGJkpyE5mzcoLTpwWlEGLqXfZevV1jtfnvV0D7PiA68
         7iDlTKILO4rYHVCbkRu0E/CKANbcr3UXnaNZBPqOhhEdBTLMAePd/YC85zJH5hFKTm2a
         cIDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797319753; x=1797924553;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/lLcbfqxlGLscnrFMdcOfYWbT4123W7lWJ9kMVcZySY=;
        b=LLngDKdo5aMM45pWuZ/XkSFsYVdUWmKxdOE8ZD1F5yv8QevdL2RnrvQwIW+66ofUqp
         uKQ9vIUjK8jNhtsCQTrw6GMTElA5xwwb6dSDCE36MDQG7vngBgwGD+78D3zWmOllQEkV
         tAPsX6RBolAccwmLG9bIXPR6FTjLTkTQVrXauxrFvjpepvY7tZYjoGbulPBrjad8k4VL
         2iNvPEisJt/Qp9hv5kDdEOYcb2En2Wv2KstoN73P4hKFgW+rw1XuLWcktClMzbiXis/t
         7hc6TGxSqwo0d09C+59vIG0MRWOvw2p9jY4OeZlfuDg5HDBBr5XXPY+TC8YCpaObcHYT
         YjFg==
X-Forwarded-Encrypted: i=1; AL+hErFHzGkIK0uocyIiBe4jRcT6lNHx0t+xieXuBl0MsvYAbU3SPZmVUwy7hFFJlPZH11jXrvd1LSWAKOIh0oQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHG7uQCTSjRyIldIlDGo4C7cTMUG+1/HwLRV0zwC2Xf7tkODZb+
	TOkS1lbzHbhOpgpWNd2mzt7d9zySziHJ67K0IRdWODGibsAreM4gu1JY4vWXic5rBObU2OAQ2MC
	y+/vznUQl
X-Gm-Gg: AZFdTZdxCL67W8Ufp2/wIlhy1tJBionwfJA73nq8Ubs/JG/hbEyPEo52qFOrgQ22n1p
	YhreEuRb5iw9qvXPW7H7ej4gz9q6JA64W60gJyDQa46wv8pThwT86sARMg/o4+05bT9g6ARytiD
	3eH+3bMQXwj+qoPQi3auErI9pLI75qPToixx3Xim+t1Q0Bb13G4ij7NRZf2nOmYGl09qVNSIVVa
	+289VeIXRfehWUXfXqKLP5lZnD6EB1oRsOolW99TyoyEWiqqrGu39V3TSpBWoOZ1A+aLaPsg7ay
	9VuzZOVsJkO0J3pQO6K+ePh4B0fZ83nFxOMrRkNCGzc4RQCxPt7kDjqsjvYcyQJ6qtnfEwvtG18
	o+EM/ITYEMtueO0xap8nk+ppd1M1+Y+eI4nxxZZGn8wTB+U62aziPaQgyLPVLgipHqi+0OanQ8M
	Q0KhVVMT2ixIeuhiWFsuw8UB0Ps3t81xYsFAXOf4lXkRNEiNTJsyazVXOkyBrZcqW5k0n0FHswi
	4u3zZa3NErq5rijyeDKe4Zs6qwpv8Nxhb2Qv33hfSTeAG34l/EqHRufY7v50OIkT55z18t4XZVq
	5UJbO/aBwr3sYpqiPVBmi3+Xz5u+WTRNI2X/O+2SKmq1owPBtPpw54CVW+3vWfdPGNz9sYvJRbE
	ja8VIh2ixXmsNdHM1+dzJF+IhkruUzotRZw==
X-Received: by 2002:a5d:59ca:0:b0:4a6:c3f:9d0e with SMTP id ffacd0b85a97d-4e9257de8c5mr1626197f8f.44.1797319753256;
        Mon, 14 Dec 2026 23:29:13 -0800 (PST)
Received: from localhost ([2a07:de40:b240:0:2ad6:ed42:2ad6:ed42])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4e95edc6b55sm1625174f8f.37.2026.12.14.23.29.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 23:29:13 -0800 (PST)
From: Wei Gao <wegao@suse.com>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: Wei Gao <wegao@suse.com>,
	ntfs3@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] fs/ntfs3: add swap_activate support
Date: Tue, 15 Dec 2026 07:29:01 +0000
Message-ID: <20261215072904.15855-1-wegao@suse.com>
X-Mailer: git-send-email 2.43.0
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

Commit 099ef9ab9203 ("fs/ntfs3: implement iomap-based file operations")
converted ntfs3 to iomap, but did not add a .swap_activate handler to the
address_space_operations.

Add ntfs_swap_activate() and hook it into ntfs_aops so ntfs3 uses
iomap_swapfile_activate() for swapfile activation.

This also fixes the LTP swap tests where an ntfs3 swapfile fails with
EINVAL.

Link: https://lore.kernel.org/ltp/awQuj0rKcuvA5ro9@yuki.lan/
Signed-off-by: Wei Gao <wegao@suse.com>
---
 fs/ntfs3/inode.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/fs/ntfs3/inode.c b/fs/ntfs3/inode.c
index 45f894d182dd..f844a1301f23 100644
--- a/fs/ntfs3/inode.c
+++ b/fs/ntfs3/inode.c
@@ -2318,6 +2318,19 @@ const struct inode_operations ntfs_link_inode_operations = {
 	.fileattr_set	= ntfs_fileattr_set,
 };
 
+static int ntfs_swap_activate(struct swap_info_struct *sis,
+			      struct file *swap_file, sector_t *span)
+{
+	struct inode *inode = file_inode(swap_file);
+	struct ntfs_inode *ni = ntfs_i(inode);
+
+	if (is_resident(ni) || is_compressed(ni) || is_encrypted(ni) ||
+	    is_dedup(ni) || unlikely(is_bad_ni(ni)))
+		return -EINVAL;
+
+	return iomap_swapfile_activate(sis, swap_file, span, ntfs_iomap_next);
+}
+
 const struct address_space_operations ntfs_aops = {
 	.read_folio	= ntfs_read_folio,
 	.readahead	= ntfs_readahead,
@@ -2327,6 +2340,7 @@ const struct address_space_operations ntfs_aops = {
 	.migrate_folio	= filemap_migrate_folio,
 	.release_folio	= iomap_release_folio,
 	.invalidate_folio = iomap_invalidate_folio,
+	.swap_activate	= ntfs_swap_activate,
 };
 
 const struct address_space_operations ntfs_aops_cmpr = {
-- 
2.55.0

