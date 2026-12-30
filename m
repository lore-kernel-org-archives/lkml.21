Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798609293;
	b=V5uQ74duAlOuWZs3b7oswWoVHX61v/GmogUWNejNRsiFqsx964KqW+um10t1sUMFQfUM
	 V3wHhGc2wUKyEHSncOwyadOTTByG29kZDPbEe78J2w8JiQvmKsjc0umEkmWHCjOGLQ+/Q
	 j/tyLdG5is107nt2W78g7yExLWol6aYosObMX8goc7unO+DuYcXqRc4UdkQiNCBox4X5Y
	 kFn7/A0n945eR6cGOkT34PaiuN/drIN47ENMDO1qAW6Fa25rM2+5SyKZfZuJDMRkI+FRR
	 50y1b5Q9zyzgiMHT23K2YZHl00kHF0WU4UNd9Q0yBkCI5f88cUArYEplHM5+gnPdxmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798609293;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=w/WpkpQt6wilIMC/PKtVtWTA2ufYBLIvXD/8jrmBu5k=;
	b=aAu2YeXBq8YBODVUxtrYGORjAgewMedWloHqwO7PCSPNQRQvDNzApGhIJcHQLPFj2q/f
	 Tf7nN7BWFamRg/9x0+n5BPMxR8tQpQZgLGG1rz0Q/0YE1X5vtIYN0FzYvWzeRX+iBeI5h
	 kqt+syBKF0wNwc6XNV2l09u73wiata7u4e97wNLsjeFzU+wufVbSFTgXxPPkMjYNIYhiT
	 3T2vk7afdVPyeQUpYU+H8uG4JKT+RLQ+Tdj1Zy8UOSwEskwh3HxEJx4eaL8dYwTfi5WXK
	 eizjYXfun3Pw2esW2DtdMe8S2bHIV6BuB/8OS+nX5d5yNAgBvQYhq4+ti1tqoV4JQdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ee8v2tGs;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE182606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 05:41:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE182606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ee8v2tGs
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1bd2ee5cfbdso10274352c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 21:41:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798609292; x=1799214092; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=w/WpkpQt6wilIMC/PKtVtWTA2ufYBLIvXD/8jrmBu5k=;
        b=Ee8v2tGsfG3R6PpIFG8KHe7O+LqazFuOaSPa/wYD7wK/JA5a9oGQ4LmfOLMRByIv20
         IQe/bgzGxazTgO7ztoSeitjUM36Q+anfAw8MUTKGfscIp7v2OCAQtSSzr9lKVf99R6LU
         /UIAye8GuNRFl9JCgm1j1I4tfx/cX2E/UI1RpRjp33maBkL3j13BGQMWi1hksePmZcwz
         dSH9il+rYfR6bMh05LDP+0XiQGOw7m5csk7N7ZVW6EkReV8ni1+Vupv/LMSj1VPIEzPh
         oJHDI/ZksPIiuTKCyJHHeZtyGU2c+DHWoInpw3q/PGqesqz6fhk6jamygGcb+vn2EfQV
         X68w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798609292; x=1799214092;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w/WpkpQt6wilIMC/PKtVtWTA2ufYBLIvXD/8jrmBu5k=;
        b=VyDtfskwhl8BNHKyvZJb62hZm7PkgBbR3s0L/LRJBB3CNr5ILCnDNA5IqpcSz0wHEy
         4JZEq1bQ8VLQqo2gj7rutE9FnZoUqfYSun/2x39DzaE3AsqI475vDSx61O6lu5Kyzarg
         C6ZSqpFnFcTu0MKnZT6jQRMqhYo5atc8pqff9XygOp+0KVQftpyRxKxSbfys2rg1AWiv
         nOEf4vjv0fHnBThYgpDK3gh+xX2jn5AbXd8m4R68lyM/nKg9a8raY+UCfX/lAlD/iFtx
         kBR4dLPYyqNc+TQuUTP/gT44xljO557kXhDURN4er9WTSpNnghdt9fB40iUGd9jYv3M7
         Zrig==
X-Forwarded-Encrypted: i=1; AL+hErEhr3N4F2zha7Swxj3dhRvsoIZaYOmhmMD1yC++AtjmrTvSOgXjOcNoYKlLuTK2f1GhoGzqTNSf+2scyQs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGmsP+lf5tMytV96AAk2Ol2vsdy0SL+Z87kLMKHbfzCAyFku0VQ
	oAt0BbfiTxhpC1OxITvhAyFZtpmakHtOU7wukTTNxd5qwc5leZ3m1o8W
X-Gm-Gg: AZFdTZf7O4a2qsUZsRvfNopCxEb9Awpi0Ly0Lv2dKQcjGllg2NjurPZIKTDe2JDQt/O
	JKZmRYTLao3I/c17SaZmOFakxX+xu66AlXsZN0+c+vkb17k7aSBfOTWgdgsFwC4m3m4gUiY7ntJ
	mS4yy4wKc6eYM1gu56k1Eesdrr9gITKS//eZRHILY763eXS72DlOSoIF8InOxRkTZ+jZ1CfxzOu
	9CqXSoNSDZyvk14gM427LKdyrUaMom6GiCIEl0/Kq8lN9bLexwxVGaG+9zJ9bLCcbjzCPKKuin5
	SOaok6GEd9wpBHZ3svHQkb40FeCjsKGNIZM5kDLbGIApCRDey74OILhaK/OrlNqnFbeFfA6DozG
	xLZ2mVi7QZZRk3pYc5j2QH2oqwUwU4ZwulfFtk3w49hDnBUdE8VnC9fJZgHdZtgFxasky+Srtt8
	D8qG3mdNCcloYdDeOr9B3p+VA0NSKWPKX8+5PDCpfTMNZfrx72UNDv/wr8oTHgXphczSYSsucj8
	4KxJI3rVEWJZqOHCUjVmh9hV/ldX3ongB7+lOWBSpfOU3QFJYSEXpis9fRgHyFRcu2oz+9Dq/3A
	rQIJMBVeoI7/hUKYkvpEMMqa4I2P4uu0+TMZtle5qLKKyOGfsDDQbxFSdDN9
X-Received: by 2002:a05:7301:6181:20b0:38d:5dd4:c83f with SMTP id 5a478bee46e88-38d5dd4c882mr6568333eec.6.1798609291795;
        Tue, 29 Dec 2026 21:41:31 -0800 (PST)
Received: from amd.ban-spse ([165.204.217.251])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d047cd103sm79656863eec.0.2026.12.29.21.41.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 21:41:31 -0800 (PST)
From: Priyanka Mani <priyankamani2100@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] mtd: rawnand: nandsim: fix leak on malformed module parameters
Date: Wed, 30 Dec 2026 05:41:16 +0000
Message-ID: <d9337fb70a03913dff4b994857dfb6fdbd963b3f.1798608661.git.priyankamani2100@gmail.com>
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

ns_parse_weakblocks(), ns_parse_weakpages() and ns_parse_gravepages()
add entries to their list while parsing, and leave them there when a
later entry turns out to be invalid or an allocation fails.

When one of them fails, ns_init_module() jumps past the label which
frees that parser's list, so the entries added before the error are
leaked. For example, loading the module with weakblocks=1,2,x fails with
-EINVAL as expected, but kmemleak then reports the entries for blocks 1
and 2 as unreferenced. weakpages and gravepages behave the same way.

Before the commit below, every error path freed all three lists. Jump to
the label which also frees the list of the parser that failed. The lists
are statically initialized, so this is fine even if nothing was added.

Fixes: 73f2b68c51f4 ("mtd: rawnand: nandsim: Manage lists on error in ns_init_module()")
Signed-off-by: Priyanka Mani <priyankamani2100@gmail.com>
---
 drivers/mtd/nand/raw/nandsim.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/mtd/nand/raw/nandsim.c b/drivers/mtd/nand/raw/nandsim.c
index e673fcef08d2..f85d8ce9bdf1 100644
--- a/drivers/mtd/nand/raw/nandsim.c
+++ b/drivers/mtd/nand/raw/nandsim.c
@@ -2265,15 +2265,15 @@ static int __init ns_init_module(void)
 
 	ret = ns_parse_weakblocks();
 	if (ret)
-		goto free_ns_struct;
+		goto free_wb_list;
 
 	ret = ns_parse_weakpages();
 	if (ret)
-		goto free_wb_list;
+		goto free_wp_list;
 
 	ret = ns_parse_gravepages();
 	if (ret)
-		goto free_wp_list;
+		goto free_gp_list;
 
 	nand_controller_init(&ns->base);
 	ns->base.ops = &ns_controller_ops;

base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
