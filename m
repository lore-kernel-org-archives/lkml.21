Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797715866;
	b=LP9GuupivzQ2ZKNYuUfE/18Wzma0q/5NXKjYnRje8EOPWHedSb0sWfupKtj+kG9ESqAn
	 G4vMcqszZ9FFNyXug47ZM8WyvtNHsstoitrBrEYRSI6JShws9qVlrinbioplNo+WTeI71
	 NMGZzccNaWweZQ6hjQp6CcgdaJxgs+MmD0oduYFTxTC/HCd0ujz6UHp7Y6uoVCegwgzti
	 3VE0E4CDQ2qx6hWb/uY0JNlSoyNKq+tSxP6i5mvOyU0WRM50ibBN6QQr2yuYqBEWeN0xr
	 huagLJb3aTWhKYa3Je/bR5gXqjgQ7agQ/7R2z1LBSww51RJ6yCyBFeDos/bCflIXjRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797715866;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=INgDkeIPH2qARQSX7QjpB/AxVq2IrWxuH5F9P2N9QmI=;
	b=yHDoIRSzoWVgYHANQ74nUgd1kYde9FVV8+neiuWiTG5OiyLfIH8UZVu3fxswBCJ7K/Rf
	 wzpPzeyuBKrGhwTQ4IL6ChR6pQ4nZPf0dHrUUtqV0iaVAuJOqmzeqm2o7VCgOkIvbqDaz
	 9h5i5UIar5XD5zuH3Q1LkaM5LD2YlD80mzNADTwkzrDt9RnlWjs+r0pqF0yY4VSojAcb+
	 yklX6tWRL07sqgar6MdOQ9We7tIJlpJ2XBCr7yLd7n8SvcHbnFQJKm0p83BnCmytA80Xc
	 zQtkxgws0SHg3ZGWVk+AQe6tP5Xaf+Vz/bAmFAJquYKK11MJCHpdRCKrDCQEO7vB4Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="hhPEeP/O";
	arc=none smtp.remote-ip=209.85.217.51
Received: from mail-vs1-f51.google.com (mail-vs1-f51.google.com [209.85.217.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8257F606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 21:31:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8257F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hhPEeP/O
Received: by mail-vs1-f51.google.com with SMTP id ada2fe7eead31-7dd8fa8e291so229951137.3
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 13:31:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797715865; x=1798320665; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=INgDkeIPH2qARQSX7QjpB/AxVq2IrWxuH5F9P2N9QmI=;
        b=hhPEeP/OloeZGjbWqe8swPUThYDz5kMjvib4RaJcs9E4jzO/q6VYawqeyA47jA4/Im
         10xQpI5IeJqMNib0AiwO0biyB8jHeM4ryVzBPgtaaiTFNrRLgBwNZlcRbeeN+rIjYOAM
         t/HEwGvMHoR437o494NC4dp5Qe0qRpgAd71hPLzgu+emMEv/WJxvhbwOrhallAO+wwi7
         RSFAX4Tz+Zh+LNjBQND2Q/Z9icrgpJv2kMkMxyQK7RPucoEs7YY6zC4JOMyjsBERwhZV
         S+ffuV4YUh+NWw5NOsffz3dGUn2PhxU0CgYjoBv5j3BTrcRND3Cv3fHiIZ+LCXy9Z5cz
         2lUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797715865; x=1798320665;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=INgDkeIPH2qARQSX7QjpB/AxVq2IrWxuH5F9P2N9QmI=;
        b=APqk48g64ceeYhmKPHX0/+SknwmuGRz87S8f9IST3S3i3qo720jlu36Bd3SBqyIY94
         UhJqIx5bJiDqMnjHBqroeBi7Df3Be7xAHIWEoJm5myK25rZGsMIf4OLKbNsytO3sq52b
         WzNw8R2GSRaPh7B9fMrpFE00xC4LlZ5KQA5cxW4d2Zv/odppn6gaZ7K2+TjhqurOxkMS
         dL8rHAVQupDuj4Ar7SMcJROKYFTR3FaX9W6tmvFlFomIkl3Dn7Qguut/bYiIFZf512Do
         43muGQlobjccDqKge2zBB9/PAB1RukqqazEnIp3r0D0ZHQN9E314thOR8xY++LiXxW1x
         jtNw==
X-Forwarded-Encrypted: i=1; AL+hErGAWuFMQ5jLfmP0KTzZfHWGlIdJPRsknQu7jA1wbb+YIZ5JIJSKY6nF4lbdwFDasSKhNiMnV3G0MV7EICM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGS0mIizgoU+pMvu9YOm7U3VgBArl0atpMdc3b/Du1rTJTIX4dt
	YoP0+sQJbJam7EWl2fL5s0BxV6Hw2A5ikcrducj9qKQpG7Du2WcXtXvI
X-Gm-Gg: AZFdTZe3QVKwesXJjArhLF3dM51sfERkF3VQpnORTv+/NXvjUeskBZy111Qy+rVShlm
	/oluYD1ID5xorhy8CZpf5z1nTla8DiLGC0tI5mDb0/5ycoS9psxQ/p4XFoNxCY2je6dy+m89J0z
	1Oj+yMsKnnRwM1J85iH56ZHo2Yu7vI4lwFw4JKplJw7exajhknWZPr6G3p+2k+CCmkB233+Z72t
	kfF2QkkJVqGpKkHiAEloIf+iFI6OpsIcpKGJglGMF2BzyrPHo4lur/8PxKnB/ahxcxAFWVcFO5o
	oxdt9MKXaLILi9gSAC9k967a5ofLVzd3xYDx2B72r34jYbr6El4i5AnBcftVHFAwNiOxRuYXxii
	pljP/N/RLmFeWIr+f/A06CElOpdvdt3dwOvSLYVHaS5xhtlyc8knX89F/GlkAlFT2nsA8QjcP4u
	y2Z5t0IPogFp0TrdiAQLONqqL5JmxLcCa9FvRhFXtd+5ItXIkOS6m8Ta7ykcUlZo/CH1AS+ar+1
	Ivd/dMRRsUd9qP1/8vcfbBJJqVLVw0hKdllGWtUaeM1H0HTbSKvffjcDMbWzhZ86CfkFK9RcJ+b
	66u92DzgCOFLoSdvbo2Jzo2+9Dzu7LNMGSqPlBmrRP+g3WqLwuqC8UFgzMG5Fbe+3EMEPXN233n
	h0uEq6kMXqrYGPEg9nMQ6t5uEZRW7XD9MrT9APohuquieWBNG8CK2a6zjed2skMvBDqIZis/O1W
	da1Q==
X-Received: by 2002:a05:6102:41a5:b0:7db:30d6:defc with SMTP id ada2fe7eead31-7dd930bdb55mr595910137.31.1797715865449;
        Sat, 19 Dec 2026 13:31:05 -0800 (PST)
Received: from instance-20261219-201330.us-east1-c.c.kerneles-bugger.internal (12.7.24.34.bc.googleusercontent.com. [34.24.7.12])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dd908f8bd3sm800238137.9.2026.12.19.13.31.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 13:31:05 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: Ilya Dryomov <idryomov@gmail.com>,
	Alex Markuze <amarkuze@redhat.com>,
	Xiubo Li <xiubo.li@clyso.com>
Cc: Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Subject: [PATCH] libceph: allocate osd_primary_affinity before updating osdmap
Date: Sat, 19 Dec 2026 21:30:53 +0000
Message-ID: <20261219213053.21970-1-davemadmaxxx@gmail.com>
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

In osdmap_set_max_osd(), if map->osd_primary_affinity is non-NULL and the
kvmalloc() for the resized affinity array fails, the function returns
-ENOMEM after having already freed and replaced map->osd_state,
map->osd_weight, and map->osd_addr with arrays of size max, without
updating map->max_osd.

When called from osdmap_apply_incremental(), this leaves the live
ceph_osdmap in an inconsistent state where those arrays do not match
map->max_osd (and are smaller than map->max_osd if max < map->max_osd).

Allocate the new affinity array up front alongside state, weight, and
addr before mutating or freeing any fields of map.

Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
Found by static analysis; compile-tested only.

 net/ceph/osdmap.c | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/net/ceph/osdmap.c b/net/ceph/osdmap.c
index 619e61ae..46cbc5b8 100644
--- a/net/ceph/osdmap.c
+++ b/net/ceph/osdmap.c
@@ -1212,6 +1212,7 @@ static int osdmap_set_max_osd(struct ceph_osdmap *map, u32 max)
 {
 	u32 *state;
 	u32 *weight;
+	u32 *affinity = NULL;
 	struct ceph_entity_addr *addr;
 	u32 to_copy;
 	int i;
@@ -1223,10 +1224,15 @@ static int osdmap_set_max_osd(struct ceph_osdmap *map, u32 max)
 	state = kvmalloc(array_size(max, sizeof(*state)), GFP_NOFS);
 	weight = kvmalloc(array_size(max, sizeof(*weight)), GFP_NOFS);
 	addr = kvmalloc(array_size(max, sizeof(*addr)), GFP_NOFS);
-	if (!state || !weight || !addr) {
+	if (map->osd_primary_affinity)
+		affinity = kvmalloc(array_size(max, sizeof(*affinity)),
+				    GFP_NOFS);
+	if (!state || !weight || !addr ||
+	    (map->osd_primary_affinity && !affinity)) {
 		kvfree(state);
 		kvfree(weight);
 		kvfree(addr);
+		kvfree(affinity);
 		return -ENOMEM;
 	}
 
@@ -1249,14 +1255,7 @@ static int osdmap_set_max_osd(struct ceph_osdmap *map, u32 max)
 		memset(map->osd_addr + i, 0, sizeof(*map->osd_addr));
 	}
 
-	if (map->osd_primary_affinity) {
-		u32 *affinity;
-
-		affinity = kvmalloc(array_size(max, sizeof(*affinity)),
-					 GFP_NOFS);
-		if (!affinity)
-			return -ENOMEM;
-
+	if (affinity) {
 		memcpy(affinity, map->osd_primary_affinity,
 		       to_copy * sizeof(*affinity));
 		kvfree(map->osd_primary_affinity);
-- 
2.39.5
