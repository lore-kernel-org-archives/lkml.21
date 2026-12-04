Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796423391;
	b=W2eMtfzllOnAU0fQwOgrUMkdfMbupv2huqQrCp7g3EFkwxMtIP0H3wV5+F+WFSKbzXkJ
	 K/frSWAFPZbnzARzwTBjy6iHtRLPJOmbGmsO38i8EPitKV/2fAMZpb/CFgblrvu9yUM3E
	 Sl+uS6GwPOMIEIpOeIWXMqKSEawC4nttz642ktGCuYB5Fs3d8a/OWnrnXb3mQr33znMA+
	 WI39xRZ1SO45GLRQi2uHVVJu+7E4FCW2tccyDRFYVuFyi83aZXsAtHu3WLdbYlzwM6PwU
	 LeBm9ixRt9oeBa7NPGkwAlz3kgrhFfewMLWiZvqu79RKwF6hXIr2dJpCSbfqpEPsADA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796423391;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=0HIv0A2Wg2s1Q85IJ++4vHmP54K5CL/ZuBXnm7eDuSs=;
	b=4pMWSGn8Dojk36vuxDmx3SgZ+bmSYc8EC0e9od8GCiemmDRBRX3iLy3afMSJyMDFj0+I
	 ojAuVDm0Qw3ksc4XF13W152FmaTAUoMx8yJ2OMF9dfs4rDYzzMUrmGu4HRa4aSLG0OfGd
	 +lsRu4EYtbaVxcwxQ8/032aBEowmeDTrEPpfgXoA15tTGY8Xy2iLDOp9ZxAxZafN38PhI
	 esz88H8ChxeXiuKgeO/iyXL6oSNJJDTknZW6xRzr0zWAX1ATMd+Cg7kRAL5wShcAqN8jT
	 xYwtXr8ifAthupOkBOWTQXzaV7jgusnkQmE5QFLXUX/cXOyESF+vdA2EdzhOUrGLjPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MfMl8lU7;
	arc=none smtp.remote-ip=209.85.160.46
Received: from mail-oa1-f46.google.com (mail-oa1-f46.google.com [209.85.160.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A2A0606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 22:29:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A2A0606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MfMl8lU7
Received: by mail-oa1-f46.google.com with SMTP id 586e51a60fabf-4d02cee5554so573919fac.3
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 14:29:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796423390; x=1797028190; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0HIv0A2Wg2s1Q85IJ++4vHmP54K5CL/ZuBXnm7eDuSs=;
        b=MfMl8lU7KQwXXlZx0EdCJ4vddNPudqAd/bAeyS6G+tcN9OiVyzjvY/S8s5zfIpojfO
         MTMCb1XQR8Hgeo7YAPuVkGUEIhEWXNnkNsu9OHIWVtFUCiAIstZZJZYh/aqbM0LBpEyk
         IIObJQ5dbHPxnZXDcb/cGoczWtq/tVMJrIySP6in1MnhbO+SMQBf9K5/qNk3TA7H/IMj
         BsRkg3BNV4+DCzJ7SmojPgD2w9sRpLnqVqMvOSnqnN21XuZaXIff6LNQmGNNBbFYF5Dq
         3NH53TUh1aAKJEneoL/P0QGFePfC4nwTHOxQLWRAQi7IKbpkZSnnX8sKtOoWkPSF3jAG
         RXkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796423390; x=1797028190;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=0HIv0A2Wg2s1Q85IJ++4vHmP54K5CL/ZuBXnm7eDuSs=;
        b=cW6nBiRivSHRhUbXfZWHQfVzZLag/OTgmJSNsrOlruka0XKpNj/9XLoNHZ/fKPN799
         qCzAEQ/I065JpgeQb3Bs0HE5wtlgpDy9SGI09o7JfkK1hI8nAfC3WtaiRMgoc7ski0dc
         kEWAqway5DL5jisaZk/VZX8nENkhD82Z4mCNRQ5wrBx1eepSr0fhJ7vFXvRLnTvFM5Pd
         tqpp/s2++7AaSGgOGO9HYg1vEkoe38fXzJN7ONzP9Bfequ5XOZGgWmWM/1s6i1Wy79Sm
         RkdNuzOe3Ie0nyiTD5jHRMkMKW+rj3OWqY60Vkhoo3hwfrOe5Dq9ae91MshU2VFZugan
         NQvA==
X-Forwarded-Encrypted: i=1; AL+hErHyLoxSNOqTAkRHA5UNgnVo/99UAwWFHdUKEp58Qlyyhsuz/iXtujdFgcW6cWa6+O/SzMDNhadEwwXht6I=@vger.kernel.org
X-Gm-Message-State: AB4q+uG8BGbd7wySkC+igPGQjnuqEdgc50xXHkLB4kVh30qNsPVySumM
	7zIDFs5MU4YpxHWFvHwP4ASmGzypINWyrfceRPDanyTkDXnTDfmkf//J
X-Gm-Gg: AZFdTZfBuF+jFKXMvhxX+tyr0ec8P6RxkUHh3ksSqnCrJEZxrkttXOxrWVP7VGdVi7o
	kttcqQoOzSzTwqx4fPFjTL2138JPIdXj+UG9xjTPsM31Iq65rnNytkUotsPArLjkCS5fkjoKS3l
	l5Pttpz7OZCaLAaDcH3cSH0JktCqkyKLwbTe5uifiuO7IK+JfMhNR5mbMneqYI86QBbcFnTVTgK
	u30eU9tKFr4P45/6bfrX7F6dtUFnl/x/hFEuB/EVNzPo26fGsppka3AvvRcwKBCTuc22N0/X5oZ
	b8MF4uKe6NiqM1vtfBHfcJJkepVeLN3zjaJ1M1JVDjd6H2jEBpyjJozXgtqnrWaHBm7cnWRFli8
	YHU7JNOTrFRls6TSFx+Io6TnF/F+UK2Uo+nz2NkylGc9xob+mrM5zPkjjqg5gwQ/XLb2idrtFUu
	lufLXapcrNnwnvBmwO4aEPljUEPHOaAqCGUUyttTc5F4U1NPRsuLTN0DnzDp8Ireqkthr1fHL1T
	g1uKFsoJGkRKg7FaR4rcC3QMFBTRWCXWv2ew7VFABHmcWAtrl1PasV6T+Xoofyc4KWi7Gf3jZe/
	1PgRVEvcQmBg3x0WkayJ1FegXY9mNIJQbg49xubFgA/HkVIM145JdvqmTjbGb1V+fdeqv4nsFJG
	g8VZikf2P8kr0+ipb1QSI4VaAlhoecikIVu6t3LABiku+Feyc+Maq29Kn6vUK11/pje5frvEa0Q
	O5CkOJVt5NaRUM3iXVRN4495o0PsPtcUvkBdUUmCiEe9VRwdRh64Gz6g==
X-Received: by 2002:a05:6871:3312:b0:49e:59ea:71f3 with SMTP id 586e51a60fabf-4e3d70f07c6mr2741778fac.40.1796423390214;
        Fri, 04 Dec 2026 14:29:50 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4e3c097ada5sm2161356fac.12.2026.12.04.14.29.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 14:29:49 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 15:29:36 -0700
Subject: [PATCH v3] mtd: take a reference when opening an unpartitioned
 master
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-submit-mtd-master-open-reference-v1-v3-1-8db0cbd1fe62@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5XPTW7DIBAF4KtErDuNofWPuuo9qi7G49eYqOAIq
 JUq8t07JJssUwkWj0Efj4vJSB7ZvO0uJmH12S9Rw8vTzsjM8QDyk2bjGtdZ2wyUf8bgC4UyUeB
 ckGg5IVLCFxKigFZLbMe+7SaZ8NoblU469efrKx+ft6zMEVIqXW+MnEFj4ihzPVJ9X3fEudTx7
 HNZ0u+15Wor879CuiwNvWWWQTo07fshsP9+liWYWmh1d6ZrHjOdmq04OOg/wf29uW3bH3VaH4d
 bAQAA
X-Change-ID: 20261108-submit-mtd-master-open-reference-v1-a1b756dcde47
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

With CONFIG_MTD_PARTITIONED_MASTER disabled, a flash device with no
partitions still gets a /dev/mtdX node. Opening that node does not take
a reference on the master MTD. If the driver unregisters the flash
before the file is closed, the core can unregister the MTD device and
its NVMEM provider while the file is still open.

Take a master reference for a handle on the master and drop it when the
handle is released. A handle on a partition still takes a master
reference only when CONFIG_MTD_PARTITIONED_MASTER is enabled.

Fixes: 264725e35fbc ("mtd: Clean refcounting with MTD_PARTITIONED_MASTER")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Changes in v3:
- Rebase on mtd/next after the module-reference ordering change in
  __put_mtd_device().
- Link to v2: https://patch.msgid.link/20261120-submit-mtd-master-open-reference-v1-v2-1-5c2e2ede4ea7@gmail.com

Changes in v2:
- Clarify which handles take a master reference and what is released early.
- Link to v1: https://patch.msgid.link/20261108-submit-mtd-master-open-reference-v1-v1-1-871aac8c6e05@gmail.com
---
 drivers/mtd/mtdcore.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/mtd/mtdcore.c b/drivers/mtd/mtdcore.c
index 0d041892e173..7d3215e44671 100644
--- a/drivers/mtd/mtdcore.c
+++ b/drivers/mtd/mtdcore.c
@@ -1321,6 +1321,7 @@ EXPORT_SYMBOL_GPL(get_mtd_device);
 int __get_mtd_device(struct mtd_info *mtd)
 {
 	struct mtd_info *master = mtd_get_master(mtd);
+	bool master_ref = mtd == master || IS_ENABLED(CONFIG_MTD_PARTITIONED_MASTER);
 	int err;
 
 	if (master->_get_device) {
@@ -1341,7 +1342,7 @@ int __get_mtd_device(struct mtd_info *mtd)
 		mtd = mtd->parent;
 	}
 
-	if (IS_ENABLED(CONFIG_MTD_PARTITIONED_MASTER))
+	if (master_ref)
 		kref_get(&master->refcnt);
 
 	return 0;
@@ -1428,6 +1429,7 @@ void __put_mtd_device(struct mtd_info *mtd)
 	struct mtd_info *master = mtd_get_master(mtd);
 	/* master can be freed in _put_device */
 	struct module *owner = master->owner;
+	bool master_ref = mtd == master || IS_ENABLED(CONFIG_MTD_PARTITIONED_MASTER);
 
 	while (mtd) {
 		/* kref_put() can relese mtd, so keep a reference mtd->parent */
@@ -1438,7 +1440,7 @@ void __put_mtd_device(struct mtd_info *mtd)
 		mtd = parent;
 	}
 
-	if (IS_ENABLED(CONFIG_MTD_PARTITIONED_MASTER))
+	if (master_ref)
 		kref_put(&master->refcnt, mtd_device_release);
 
 	/* must be the last use of master */

---
base-commit: 4e5457fcbc14d21e7c004c3159e78fc63838029e
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/mtd/linux.git mtd/next
change-id: 20261108-submit-mtd-master-open-reference-v1-a1b756dcde47

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

