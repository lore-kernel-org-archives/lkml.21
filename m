Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662814;
	b=vZ2pSmmfow3vwrJQ5/6CA42aRoBgry7gyZJ5kCK0KEanlGqb7zTwZ6O3ywNdstTTMGpA
	 lE9q1dmZYHOGrTq98mYK0y2Tsax23gRdDTY2f62V1otYzGnEtLp+adueKyUy5f6xuKIAA
	 cFvQMTJBa/7Tso0/tP5YDhe9XmlIRf8lW8CL+ldZrIrdG8oC7/tdakXuP02eznk891lcm
	 rs3vVfaQtCkhlsABsNfNkPLIrjVvg87CsPB7c+ZxZQ+2829llztioslyEWe6A/U1jEBym
	 FLDh4XTsh345JHb1qJBPZmm0uMrMd7F/55vDuIS3Mao1o+9WEc9QJDNkkUrmgkSB/CQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662814;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=N3mf5BuZ9/JGTRwV9Izn9jJJuD2zcBk7GY1erN2ZjCM=;
	b=ByM2ia/Dtemac4JxGEGZd/45kIv3hiKv+jpZ8by5GETV5YxduW076ClYaTfHOdXyJLa/
	 P94wovOcF/2XFUk3qjjbBgvITUxaXZnlNAJH8AU7Kgs/V+cNCMobmyEB4i0slHkjq/bk+
	 TVrBcSQRkyEuueY0riC9ljIPbAl8y2G/sywrIF1gO9bc6OzKR6RxMXUDZtytGASxuRvZn
	 SCQd78hX8632tMmQtTKliZONLbfChynJmfOJbujyzB2y2vNgr51IuK9fsnrNNVMGAih14
	 FzJ9f6idhptLkYQPc3pWvIRAskMUYm2HVvGGoB+IfoVNsRWzXhRMYg8lEfOxvd8eNvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b="Kw84vkN/";
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1BED606A334
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 17:00:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1BED606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=Kw84vkN/
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b5d5f9938cso3990934c88.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 09:00:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796662813; x=1797267613; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=N3mf5BuZ9/JGTRwV9Izn9jJJuD2zcBk7GY1erN2ZjCM=;
        b=Kw84vkN/CuYCZ/55L/xLo22d4fo5aQ39hWCM7QjHsPIRFBvyqgGrreOra3//4HgG3X
         kdHRKzv2q13I9pqK+dH1zFBBGJ7FEyNzB2AjlR5/CTxpCemvsj/AjOK7BrJv+Jy8u5UT
         qGPqIeAWAZm3D3OjWg/evmUf6tWhSnUGVEmYs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662813; x=1797267613;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N3mf5BuZ9/JGTRwV9Izn9jJJuD2zcBk7GY1erN2ZjCM=;
        b=ZyIh6GjAv0r9fUPY4exINXduDEQvMnCpD9oWHOf+HwW/yCHccJJf4S1YQ5SzDCgt2H
         AGqT9Y7V4Umn1uCPEYJV1jXXbS3nd6tcEZZYrCAgbP05n89O5e+CqleRavPig7QSNEix
         wtRlmmmyfRFKJ2OWd18IGpa4JHZ/8sBT79FXtpkYUOACaTyE7j0ac5sibZwVJLcJQSBb
         sgyN6tL+npu6isqUdM563FFAFJDssG6WWhVFGPCpZzyXwK6RQWtGReQ6aOCMQUvwKe4F
         TnCDZob62D3R3uy2gYaz4hG1lcJuQt1RMVM36vRjsjq5dFBef45Wwv+WhmUWzZn8Zu+z
         V1DQ==
X-Gm-Message-State: APuU4Z83sTltoOM9qhlgmo1Wa9x66Rg1rGU6HPTb8rYsQk+tB5iAW7os
	l/PA6QE5qaUHeYTFTg2hyqJ1K/4Gpy43b6gLihKvEBe9Vpw6ukxoqW9/7ofIkT2ngns=
X-Gm-Gg: AZFdTZenR3Mdals3m77NlcOJIUqddUwiOC+2jepMeMXMmxaekCC0ZI28j00SWf9JBxk
	Zy2mcQfxNDKQfRCgJIbBwDtHVCSNa4U2UNCbsvUTzWM4AE2UgYuPdkvLbLAXOi4ynK8uINORG4T
	uVmpVDNjX1hBPn++T+LTgzS5iEuLT8maHXxLQ+McOhOjJkBn5mZo1Qp6ppACCZ6mCXFV+l3EiiZ
	Bi9dQQktMPDwkSf/HPxtpeXCD4nAxtLwv+q/0qSyYmYV3nmctBSzB9BtVqxm5kAKXcojPtLrgBr
	7oMzmkU3OH1pumq1su/G+OEUNuuNquMrfz9CuTMUDUY7s4fNUBGYVj1mYmJErKUDHTXMKPRDwPa
	kROFpCF4zNh8SMxgRkwymXQSbHcWsETBrtaO7IU2a0jC5dTbu373g2GBQNNB7/M9rx4yBEKk76Y
	71QQxt8MoO9DaBjP7bG4gEsvnwCPozKKbfu+pmjHOEqRG9ADrhmDvD0DDe7chgdnZSvxY9oLFhg
	5xxHKj7CtQYYOTw2Eq8gobWblwFTqFcyXrq6GwE6qdFqpUPHifgVFUfHwb6ZSrIiQXsQC6ERz1S
	+8bOFMvMddELonzvJ4bPj2R8FjuWpJbYxakZlZmEH0Xl48dz4tPIdHz9F7gjiDvvJyDdq/opr0c
	RLOgeRQZnDi4DwoFO6A+p1YmDpLdQQBaprRy2SyaagX0P/jXCXNZ/W7wA/qwsFAua
X-Received: by 2002:a05:701a:ccca:20b0:14a:d8fe:3390 with SMTP id a92af1059eb24-1b5d7258d2emr11245936c88.32.1796662812399;
        Mon, 07 Dec 2026 09:00:12 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6323d8esm42707530c88.0.2026.12.07.09.00.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:00:11 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
	ntfs3@lists.linux.dev
Cc: linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: [PATCH] fs/ntfs3: do not return a stream inode from a base inode lookup
Date: Mon,  7 Dec 2026 22:30:07 +0530
Message-Id: <20261207170007.2894137-1-piyus@iiitd.ac.in>
X-Mailer: git-send-email 2.34.1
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

All streams of a file share its inode number.  ntfs_test_inode() tells
them apart by ni->file.ads.len, which is 0 for the base inode but also
for a stream inode until ntfs_init_ads_node() has set it.  A base
lookup (ntfs_iget5_flags() without a stream name) that runs while
another thread sets up a stream inode of the same file matches the
I_NEW stream inode, waits for it and then uses it as the base inode.
A stream inode has no MFT record, so ni->mi.mrec->seq is read from a
NULL pointer.  Lookups in one directory are serialized by
ni_lock_dir(), but a hard link in a second directory is enough: one
thread creating streams through one name and one opening missing
streams through the other got, on a plain volume:

  BUG: KASAN: null-ptr-deref in ntfs_iget5_flags+0x19e/0x2d30
  Read of size 2 at addr 0000000000000010 by task p/9514
   ntfs_iget5_flags (fs/ntfs3/inode.c:746)
   ntfs_iget5_flags (fs/ntfs3/inode.c:705)
   dir_search_flags (fs/ntfs3/dir.c:318)
   ntfs_lookup (fs/ntfs3/namei.c:96)

followed by a NULL pointer dereference oops.

Make ntfs_set_inode() point ni->base of a new stream inode at its base
before the inode is hashed, and let a base lookup match only an inode
whose base is unset or itself.

This was found with syzkaller driven by an AI agent; the fix and this
changelog were drafted with Claude Code and reviewed and tested by us.

Fixes: be310476e886 ("fs/ntfs3: Add basic support for alternative data streams")
Cc: stable@vger.kernel.org
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
---
Tested with KASAN on d70570cf8003 (fs/ntfs3 identical to c3500c5ef648;
applies to next-20261204): the oops above in the first run on 3 of 3
boots before, none in 5 runs (100000 stream creates) after.  The test
then shows a separate problem: stream lookup and creation use the base
MFT record without the base ni_lock, so the base gets marked bad.
Reproducer available on request.

 fs/ntfs3/inode.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/fs/ntfs3/inode.c b/fs/ntfs3/inode.c
index 45f894d182dd..43b1e365e1a8 100644
--- a/fs/ntfs3/inode.c
+++ b/fs/ntfs3/inode.c
@@ -22,6 +22,7 @@
 struct IGET5_PARAM {
 	const struct MFT_REF *ref;
 	const struct cpu_str *name;
+	struct inode *base;
 };
 
 /*
@@ -666,7 +667,11 @@ static int ntfs_test_inode(struct inode *inode, void *data)
 
 	name = ig5->name;
 	if (!name || !name->ads_len) {
-		if (!ni->file.ads.len) {
+		/*
+		 * A stream inode that is still being set up has ads.len 0,
+		 * but ntfs_set_inode() has already pointed its base elsewhere.
+		 */
+		if (!ni->file.ads.len && (!ni->base || ni->base == ni)) {
 			/* default file (not ads) match. */
 			return 1;
 		}
@@ -685,6 +690,8 @@ static int ntfs_set_inode(struct inode *inode, void *data)
 	const struct IGET5_PARAM *ig5 = data;
 
 	inode->i_ino = ino_get(ig5->ref);
+	if (ig5->base)
+		ntfs_i(inode)->base = ntfs_i(ig5->base);
 	return 0;
 }
 
@@ -694,7 +701,7 @@ struct inode *ntfs_iget5_flags(struct super_block *sb,
 {
 	int err;
 	/* Pack params to pass in iget5_locked. */
-	struct IGET5_PARAM ig5 = { ref, name };
+	struct IGET5_PARAM ig5 = { ref, name, NULL };
 	u64 ino = ino_get(ref);
 	struct inode *inode, *base = NULL;
 	bool ads = name && name->ads_len;
@@ -705,6 +712,7 @@ struct inode *ntfs_iget5_flags(struct super_block *sb,
 		base = ntfs_iget5_flags(sb, ref, NULL, 0);
 		if (IS_ERR(base))
 			return base;
+		ig5.base = base;
 	}
 
 	inode = iget5_locked(sb, ino, ntfs_test_inode, ntfs_set_inode, &ig5);
-- 
2.34.1

