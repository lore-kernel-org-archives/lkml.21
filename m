Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796719531;
	b=Qu/YSgTCWv5iIW+ayTOz5PtVfyR4gPshZS1Sd0/4Bo0J9x3MIYP1LBRgJbnuvnidVNgp
	 Zd07/ZdkzE+gas/CUsYxLdw77aFrezwCYrnL3o9azpw6VQ1CFKE/+Jx8U/P0UQvgciivE
	 nswN5hHu2OrE2FWAV63ePRG5aaNGZQJTEg75UO4ex1h12hYG6u0KCDG6CGvGObweCTpDH
	 DxRoOwWHBX26YQTRTpk56AmYcaxbYUhm8EZD1hXlIVIkKoiRN6hfcfWj1JGzDjskAXNHO
	 uvQZdfsEyI7Mg522Z0b9gAFFEgyxkYFSBVbZO6fgTLEPGulry30BOgLlTNxX7HvHlgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796719531;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Mno3BkotpxLK9RANpqW6DvNayiUOPsirqO0w+a8FHzo=;
	b=3MoiUaISsRAYvOIGL706Ev9qQtBOa7SZbpslrphNGO/q6PIe6RDySOXFmQYRaNz3EE+z
	 mJTL55/E1t1vOyoyqK9zDmc71H9IywRhhfdQFka7gT/ktOGs3w9ohEJjsgMl/tkRXSZIB
	 Ffr8tXNckAIeP/oWwTh3D7ilWwThjr5QC9d6t9htWrZhypUaI2FuHtFO+3Fuhf+s0d7IL
	 fA7eiGPYXvo0EYdyXuC0Px60IhKr10j8DPslWtig9l6uq19ZMtcUyxmPh1RKEWBz9ag69
	 QJ50tv4HseHCEnKdpKSZZBWlC5yCjCsaOMWf5TzAcuwDDOgr/pc2GEYH7W9llKsBqhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=Qd190Kdc;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90967606A335
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 08:45:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90967606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=Qd190Kdc
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8b6b22be970so1739864b3a.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 00:45:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796719530; x=1797324330; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Mno3BkotpxLK9RANpqW6DvNayiUOPsirqO0w+a8FHzo=;
        b=Qd190KdcgtRMb0TAXNEwdo8Q7ne6EnS8h88WoBcNYsO8h22rGV3AXWsmf1HAhBnhD+
         Porkd8Qh09dAvnY+o1YSxM/b4jZ7O9A6EcNmCZiUhVPIrt0zpLfVVZcslC9xb3+pMTyB
         QEDPvMVHfxA+ouoTNDvlXq5PxrQSIgFzN+4n0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796719530; x=1797324330;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Mno3BkotpxLK9RANpqW6DvNayiUOPsirqO0w+a8FHzo=;
        b=VyF3wUgBAjljJhHr0Slkz6alZODfQ66YX6NkO7Tp7zzZEQDVTkmVutSogomTI6F/p0
         yaFSXv3rXw8IDqEtfStcWIIZvZwEWTWgwojtrcM3Gs+MJpGWtbOQU8Ri7fWAwFgabFnA
         H9n9mcqZzUFK31BvQLfpL+bJ0/sTKmYXcHp9Q7o5pSIs0g7TOBVPv6l4S8aop8VivhZt
         jD4kUi5GBnJstPKKaI78+6T0l403wqOKc8FhDX0xdpi0eLHen42re/ReoHUusNVTraJL
         LgH2egwA2o4PbTwE8yE1FB2aA1ZB3Zx/2ytG8of7FWV+ZWmu8X8V10yDyc2xeRlUj0S4
         X6rg==
X-Gm-Message-State: APuU4Z9c8tXGymtfiDOOvRJ8V3EK/vIeuy3aHfjKKQizQQnLwijTVtSm
	WFOiQWxrZQJxzqVCQF7YX/NAzhizX8mUDxp/ezfFFBkt6izATuo99mp9ASZpL+KCs04gU2G1UcK
	wYcCS5ZVPQQ==
X-Gm-Gg: AZFdTZeWxPrFTwdZwP6rbx1CGXYyaSziEA1FK864rwKTyFq2lSODMjYUpZrDvLHBr6p
	VqjE1LGl5m8o2tLw9lykO7+PS+aIFkqruncF52XYMUf09X622aB/WauliA4uhmb6Wg7JWYjAnbz
	EN8xvz9MPRPSaiAqel4xjKUuJybFDHSehy0XPl9mT1F9Nrp1bVIcUbg+ZNNvg/hvLmp+BrgaBi7
	csz2JrrcvBFHvaP0sVhZOntskvXtr09JizKrXAUYSqoiaNjOu0Lr6XwUf0Z5PYapBikXlEGzxLN
	vCJL/5E5rzrNo7YwZYlL5CqGq8/SWsbm6Wl9AUpGDL7Sb0o8PhzdG7JAnA70f1G/qP+WwDGbr0l
	R7wZJdcQkrh70lT4pZ79ezmdLsGKHGoHsy1cxpKApkx04z+X9YqLiMqKezQcAzgE2ol3x+vfR8N
	khly5DBoEor0ubBoHO28xDeKmWCxwKqRFTkq556XmESG8NqZmzvnbubCgvIqdbrLM4yxgrXkeEM
	BogIPoaCfjf5SxAJAZxhQDnp1eks7SEno76mxUJyAho4Q4yI54Qd9RosoASLvbf7R2uvZnxbFkZ
	kXefHlDxsLwJhkHMNEQTtg/4JmScA4FYTtAJIwccoOnaICqmyk03WSlNH5jgswZWr+n93D4nlO6
	M5SuE+/YjziApNuEUDFbtLuL3IXJmlHF1urXOohl6uvF/Rb8Pr46I9EiBLKJH3pm8ODQqLqiRC6
	KKmml9V8hhVA==
X-Received: by 2002:a05:6a00:158c:b0:8e2:4cfb:d156 with SMTP id d2e1a72fcca58-8e24cfbd66dmr4076115b3a.31.1796719529868;
        Tue, 08 Dec 2026 00:45:29 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de13882c8asm7350190b3a.52.2026.12.08.00.45.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 00:45:29 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
	ntfs3@lists.linux.dev
Cc: linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: [PATCH] fs/ntfs3: clear an open attribute's name_len when it has no name
Date: Tue,  8 Dec 2026 14:15:25 +0530
Message-Id: <20261208084525.3879597-1-piyus@iiitd.ac.in>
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

log_replay() keeps the name of an open attribute in oe->ptr and its
length in oe->name_len.  For a version 1 log it takes the entries as
they are in the log, name_len included, and sets ptr to NULL: for the
open attribute table and for an OpenNonresidentAttribute record without
undo data.  Only the version 0 conversion clears name_len as well.
Unless the attribute names dump gives the entry a name, the loop that
reopens the attributes then passes the NULL name and the name_len from
the log to ni_find_attr() and attr_create_nonres_log().  Mounting a
crafted image whose OpenNonresidentAttribute record has name_len 4 and
no undo data:

  BUG: KASAN: null-ptr-deref in log_replay+0x779e/0x8c30
  Read of size 8 at addr 0000000000000000 by task hunt/9470
   __asan_memcpy (mm/kasan/shadow.c:105)
   attr_create_nonres_log (fs/ntfs3/fslog.c:3091)
   log_replay (fs/ntfs3/fslog.c:4926)
   ntfs_loadlog_and_replay (fs/ntfs3/fsntfs.c:330)
   ntfs_fill_super (fs/ntfs3/super.c:1470)

If the file has an attribute of that type and name length,
mi_find_attr() calls memcmp() on the NULL name first and the mount
oopses.

Clear name_len together with ptr.

This was found with syzkaller driven by an AI agent; the fix and this
changelog were drafted with Claude Code and reviewed and tested by us.

Fixes: b46acd6a6a62 ("fs/ntfs3: Add NTFS journal")
Cc: stable@vger.kernel.org
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
---
Needs a crafted image.  Tested with KASAN on d70570cf8003 (fs/ntfs3 as in
mainline c3500c5ef648) and with next-20261204's fslog.c on it.  Before,
on each: this report from the image above (3 of 3, 2 of 2) and from one
with name_len 4 in the open attribute table (1 of 1), and the memcmp()
oops from one that opens the root directory's $INDEX_ALLOCATION (1 of 1).
After: 0 of 14 and 0 of 7, all mounts succeed.  With name_len 0 the image
mounts on every kernel.  Reproducer available on request.

 fs/ntfs3/fslog.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/fs/ntfs3/fslog.c b/fs/ntfs3/fslog.c
index bb8d40bb5869..0136f3d5a05b 100644
--- a/fs/ntfs3/fslog.c
+++ b/fs/ntfs3/fslog.c
@@ -4492,6 +4492,7 @@ int log_replay(struct ntfs_inode *ni, bool *initialized)
 		}
 
 		oe->is_attr_name = 0;
+		oe->name_len = 0;
 		oe->ptr = NULL;
 	}
 
@@ -4809,6 +4810,7 @@ int log_replay(struct ntfs_inode *ni, bool *initialized)
 		} else {
 			oe->ptr = NULL;
 			oe->is_attr_name = 0;
+			oe->name_len = 0;
 		}
 
 		goto next_log_record_analyze;
-- 
2.34.1

