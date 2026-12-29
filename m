Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798531178;
	b=I0qqFGLlX2b/x+AoIe5QmeR6PPc/+JIbb/buryfnC/LAuEm8abibOB+FnbJfMjw5EeGy
	 gEPn5oqNojztu5n2xRCtrHpAd97Z8hN4HkcBWlP4gqJNgxvCwe7rlpqBRt1oC0LhtX0FI
	 kBRKCGULNLEWwfxObjnIRWLf72PuQYnOASeiS7cunoBeDD732r0yLPUtuSUPoyoRWhq3n
	 m985QKDi7aeo3WXXOHpXsGuRmf6qxuwqiJ2XrKNxGU7b7SEqjymt/JZmRuujD/igjqbFY
	 WPrkPx15mHECh2FG2osdFDm4y0/Tc1LHu1vDYEcW8NGUIfvZj1TJf/f1gQja1c96ThQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798531178;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=m3R4qjh5klrpJBsWuEa7T/azSLbxJy3f5/wGQ/5W5gU=;
	b=fGKOwqOTLHJRo2d/4gVOADc2YlBvdc441Uzm8fqcq3I5eGlIS8VnerevZEpakb/+zAsC
	 n23MJ4VEyOwkWwEEJbACKkooKg2BrJex2GvIQZ8nn9Rw2bZJNVZdjFiNmZyHeePj2J9+w
	 h1vu1UEK0E2iyHN7oHkY1Q/TJvxWzm9B16QGwhOEaIopa3RowKeZ21gltGluBDsl7pYO8
	 sw7qTbPAi2RuM0YFB8p3J9KBFQ1+Qhbi+N2AsTUyjR4k0k//rkIfIKAu9qg0iwqsPLxEP
	 JStv/6FG5VLXV0q6eXbOYWIuoAJF+QuEGD/pGLVm/gnuyAa5zGIiRJNLOBjasFfyWEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bkhLfO48;
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F12A606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 07:59:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F12A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bkhLfO48
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-cd69954c755so4646585a12.3
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 23:59:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798531177; x=1799135977; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=m3R4qjh5klrpJBsWuEa7T/azSLbxJy3f5/wGQ/5W5gU=;
        b=bkhLfO48DdlznZ6WYPIdJSM/wGVzMIdd0unDtwsnfa6DUQbOFRkJyGwKl3jkBCsxGG
         D2vMMLOyqx5+1hPn0g5/1H/OZu5/Et2QRJBrOfXY3aubtF+7sYcXcb3akVsSg2c4WhuP
         4WzVjbr2pl9vDSEW/9mbLo3VMZItmpWcKc16JYQohUNH/vxeA6EbRU/94s1W0jQYvVIC
         CCJpGiNZtb7jO/msuMS72CTr1e0KPupkpSRaza8HgfAszB5rFVcSjat/1PvS6t9X86t9
         aJHIA7SEJlpPFSb2GUyz+jyNrtCr/bGM0CecEj7+BwX/cex/Mpn5LIGUtLKy7KudbTu/
         cTtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798531177; x=1799135977;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m3R4qjh5klrpJBsWuEa7T/azSLbxJy3f5/wGQ/5W5gU=;
        b=0raIKbRSmSROgTY8GR021DURngdQOhJC+Ch114SKzfXbdzduZZb6yc3+19HYZZEXZ4
         VExu+IroCD/zp1ecPZnVIJmoTDYj3ZJJ8mfihsDfSUveNK8etq+zv1z58aLWUCGKacAA
         0Ve9drK6ewBoEa1cHaWpU3xSNvpAtDFMVvQ/0dQeq5tcPhBaNaYSe9QfLBLZ7gCUyWaU
         Cfz+C/oO1j/qQ1Eh3w3Py+eH3ZxxjJOyfw0Mm5oaXYZxh+q88B2mZaSHvhvqExrDsVzm
         yJnYBK3PmOumRuusRkM5QQHUXgoMDBk0Z7CjuS51oi1zdqHIFwPjtutmrfuJAwlSynRW
         0mVQ==
X-Forwarded-Encrypted: i=1; AL+hErFcnmRHHLXAN+rB51qVi4NIjkZM5ueW2rWSIFwOdT1Z4VFu3NU16BfNoXq3Q0PYCF70SfERTdU1t/mYEQw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHeBdlxa7my7UmCJd90uGorZnJTlOug2xlTT6TkxLllnB6+nFI7
	cLj/6X2A2MlOBqdcbJ4seIBw9bF1jZMkWCV04F6VHdiIeQl/TpZO5PTb
X-Gm-Gg: AZFdTZcbfpJ92a7/MPI+9+r0OWxXiTulK2U4TuO3yVHaveQs+Y0DQ8ZKOgHg3/PCAPV
	PQZTX6Nl53fY0iSXlurr2MuwHuqF9LCWhRhGCMydcEl6UFcOCfHGy4URqeE37BkXR/yUr9eO6cM
	gVTKgKoXzTz2plhX9LYiCZ+qtrTlgyrs8s6r6WgnhbE/6dt8IJjivXwm6Paw+qNh8ViQ0QNgqV6
	Qh6/s199Mp6SBZwfliSrFg8uUzFNHmQGkAniLWtNVdgsr2XLl/7P6t8WRdgL9jamCROJZc7PL6+
	MJf1REQrQf8AZN95zMaKlIZPpu0P089LJa+vSKOMA1SElpndVDHbg2rWRlCFCokEUXO1q5+DWF0
	ThRqzAg4FRtK99QJPR+uNcjp3SuB4Lb6KeIl81NbO4yCDEQLOghgQmrcNxZjDpzEKb1ConK+FC4
	O3Rh0MYcmSL3hXkeoG9GWb9uTQoP1IXq7JAKWh/OTUg4avdqIbIwrnpaNOKZkszzjvHvP+/9/Oz
	TatkWiPVUle1pDPsexXoGJzHD9XW8u/ZNaLMOxs2n2FrMqYqIwZYRXAiyPMIYPWqbkpMvL03FTM
	FFEwihMaqhAquZiDXBxJY4NZp0QwdKKRerWtyv1UV4+qEXbmoEklfgT7SEdoJQ/1uEqvI3RcFg1
	hxcAKn13lsiRB
X-Received: by 2002:a05:6a20:430a:b0:41d:f8b2:6b1d with SMTP id adf61e73a8af0-430dd6144f9mr23076378637.41.1798531177252;
        Mon, 28 Dec 2026 23:59:37 -0800 (PST)
Received: from anon-laptop ([2401:4900:8901:5abd:e8c9:f171:1951:c115])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d143acbsm21000512a12.11.2026.12.28.23.59.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 23:59:36 -0800 (PST)
From: Wahid Khan <wahidzk0091@gmail.com>
To: linkinjeon@kernel.org
Cc: hyc.lee@gmail.com,
	liubaolin12138@163.com,
	ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Wahid Khan <wahidzk0091@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2] ntfs: don't reuse an attribute instance number that is still in use
Date: Tue, 29 Dec 2026 13:29:31 +0530
Message-ID: <20261229075931.2862473-1-wahidzk0091@gmail.com>
X-Mailer: git-send-email 2.56.1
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

The instance number of a new attribute comes from the 16-bit
next_attr_instance counter of the mft record, which wraps to zero after
65536 attributes have been added to that record. The new attribute can
then get the number of one that is still there, $STANDARD_INFORMATION for
instance.

ntfs_external_attr_find() matches an attribute list entry to a record by
instance number, then fails with -EIO when the type or name differs:

  ntfs_external_attr_find(): Base inode 0x1b contains corrupt attribute,
  mft 0x1b, type 0x30. Unmount and run chkdsk.

The damage is on disk. After unmount and mount, writing to the file and
linking it still fail.

One unprivileged task hits this by calling link() and unlink() on a file
with a few link names, after 150000 to 200000 calls, which takes seconds.
The counter is stored on disk, so it also adds up over the life of the
file.

Skip the numbers that are in use in the record. The walk stops at a
record length that does not fit, as the records after the new one have
not been checked. Under KASAN, the same calls then run past the point of
failure without errors.

Fixes: 495e90fa3348 ("ntfs: update attrib operations")
Cc: stable@vger.kernel.org
Signed-off-by: Wahid Khan <wahidzk0091@gmail.com>
---
v2:
- Stop the walk at a record length that does not fit (Sashiko).
- Not changed: next_attr_instance can still end up below a live instance.
  It already wraps without this patch, and ntfs-3g wraps the same way.

 fs/ntfs/attrib.c | 43 ++++++++++++++++++++++++++++++++++---------
 1 file changed, 34 insertions(+), 9 deletions(-)

diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
index c9e5e06a3fc..1daee9fdf02 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -1654,6 +1654,37 @@ int ntfs_attr_lookup(const __le32 type, const __le16 *name,
 			val, val_len, ctx);
 }
 
+/*
+ * Instance numbers are 16 bits and wrap, so skip those which another attribute
+ * in this mft record still uses. @new is the attribute being given a number.
+ */
+static __le16 ntfs_attr_new_instance(struct mft_record *m,
+				     const struct attr_record *new)
+{
+	u16 instance = le16_to_cpu(m->next_attr_instance);
+	u8 *end = (u8 *)m + le32_to_cpu(m->bytes_in_use);
+	struct attr_record *a;
+	u32 len;
+
+again:
+	for (a = (void *)m + le16_to_cpu(m->attrs_offset);
+	     (u8 *)a + offsetofend(struct attr_record, instance) <= end &&
+	     a->type != AT_END;
+	     a = (void *)a + len) {
+		if (a != new && le16_to_cpu(a->instance) == instance) {
+			instance++;
+			goto again;
+		}
+		/* The records after @new have not been checked by a lookup. */
+		len = le32_to_cpu(a->length);
+		if (len < offsetofend(struct attr_record, instance) ||
+		    len > end - (u8 *)a)
+			break;
+	}
+	m->next_attr_instance = cpu_to_le16(instance + 1);
+	return cpu_to_le16(instance);
+}
+
 /**
  * ntfs_attr_init_search_ctx - initialize an attribute search context
  * @ctx:        attribute search context to initialize
@@ -2628,7 +2659,7 @@ int ntfs_resident_attr_record_add(struct ntfs_inode *ni, __le32 type,
 				sizeof(a->data.resident.reserved))) : cpu_to_le16(0);
 
 	a->flags = flags;
-	a->instance = m->next_attr_instance;
+	a->instance = ntfs_attr_new_instance(m, a);
 	a->data.resident.value_length = cpu_to_le32(size);
 	a->data.resident.value_offset = cpu_to_le16(length - ((size + 7) & ~7));
 	if (val)
@@ -2642,8 +2673,6 @@ int ntfs_resident_attr_record_add(struct ntfs_inode *ni, __le32 type,
 	if (name_len)
 		memcpy((u8 *)a + le16_to_cpu(a->name_offset),
 				name, sizeof(__le16) * name_len);
-	m->next_attr_instance =
-		cpu_to_le16((le16_to_cpu(m->next_attr_instance) + 1) & 0xffff);
 	if (ni->nr_extents == -1)
 		base_ni = ni->ext.base_ntfs_ino;
 	else
@@ -2757,7 +2786,7 @@ static int ntfs_non_resident_attr_record_add(struct ntfs_inode *ni, __le32 type,
 					      data.non_resident.compressed_size) +
 			csize_len);
 	a->flags = flags;
-	a->instance = m->next_attr_instance;
+	a->instance = ntfs_attr_new_instance(m, a);
 	a->data.non_resident.lowest_vcn = cpu_to_le64(lowest_vcn);
 	a->data.non_resident.mapping_pairs_offset = cpu_to_le16(length - dataruns_size);
 	/*
@@ -2779,8 +2808,6 @@ static int ntfs_non_resident_attr_record_add(struct ntfs_inode *ni, __le32 type,
 	if (name_len)
 		memcpy((u8 *)a + le16_to_cpu(a->name_offset),
 				name, sizeof(__le16) * name_len);
-	m->next_attr_instance =
-		cpu_to_le16((le16_to_cpu(m->next_attr_instance) + 1) & 0xffff);
 	if (ni->nr_extents == -1)
 		base_ni = ni->ext.base_ntfs_ino;
 	else
@@ -3641,9 +3668,7 @@ int ntfs_attr_record_move_to(struct ntfs_attr_search_ctx *ctx, struct ntfs_inode
 		goto put_err_out;
 	}
 	memcpy(nctx->attr, a, le32_to_cpu(a->length));
-	nctx->attr->instance = nctx->mrec->next_attr_instance;
-	nctx->mrec->next_attr_instance =
-		cpu_to_le16((le16_to_cpu(nctx->mrec->next_attr_instance) + 1) & 0xffff);
+	nctx->attr->instance = ntfs_attr_new_instance(nctx->mrec, nctx->attr);
 	err = ntfs_attr_record_resize(ctx->mrec, a, 0);
 	if (err) {
 		err = -EFSCORRUPTED;
-- 
2.56.1

