Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796423334;
	b=QnSS4mZk7X9gnuQM1Boo2b8zVRVYPksJzm8JDwwvdNDhIdZqbL0mtthCAd55ytWz8h/u
	 qO0fv/3EzIpJU61NjPv+gVpzrc66rtQ0XGz3pXfw8bhc3S6x4NZa9ntbs5/UBjLb9oC0j
	 hPpql69w7mz8x7YqtO9i8BR49ZuL6mBVjnINyLoOCKBImGP0qsPIhvb8AV5+w06th6xCB
	 OKWHa2GN5IrDbzKDVq/wm/9Y16VM45QxMS5Sg6iDtAS/JqK/H41YkuMtqYyb92WIAsUjS
	 5VlqrVKVD/J55uJ/0R02chjd158mcKxeYoapacpDTxYXQFP2cXUKixFkgp2MrwJ0kPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796423334;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=nuIGcyxmSpNXOHo2KMHjzufZDILVm9+cs2o1aI45GKw=;
	b=bns3rDsUT+Fl34mSRrCZlL1x9HrW1XJ0MmShfXHE/Ahr4jeBn+9aDbVFrECGQOAvTUYn
	 d9DpcLYzqVmXTc5Pl26r5y4R4Y5kt2uu/N08t6g99wD1PypgWLCPu7X1dEzkSbbfuDMn3
	 KSd0mmYNr7JTOPR6YXk8ZWFF79HBE/f6jFI7QrT6QOgslH/+w0sOrtpzbaBlrSxmqdoy8
	 ir+bpGs5fwdaVLNUy82n2h247t6bVVYwju+gPBOrmPxigrwNYW6Lrz0ow7xdQzM9fLgmZ
	 f/36AbZX5C4IoXNRL9yNZzcBhnLmAXUZHKVHTOr0LaYUb98pIJXBKiYDNd2V9bNRHAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HcK6y2VH;
	arc=none smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CDAD606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 22:28:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CDAD606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HcK6y2VH
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-86103aaac12so1500526a34.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 14:28:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796423333; x=1797028133; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=nuIGcyxmSpNXOHo2KMHjzufZDILVm9+cs2o1aI45GKw=;
        b=HcK6y2VHv+cm2iVQ1GoHMK0jQWI2r2A8suP1lpawf0LyFb2ZAnYCIOmvQTtTa1JI2S
         hflLURW7u+PYvuS5NeNMFwhUp6T6AvnEP7st1gWsgSUOSbLDMMkalGhSzE2gkTXnNhiR
         QckfciRf3QtjZzTAUWAKENJMKAkTLntIC7zmdMZUrgHFdq28xdoTjj0OKVnVHKZvyg/c
         x9wiKtj7bbXetM68mO+EbD5yZc3DCdQsUnY5r1cGZw9m07/EnWR2ZkBkhcGdm3761Y/I
         ECb/RRWqoSrCrhF0FJ/K7nxSvm4+QX+0FmTbQrvzigz4NKluILNCfeOyMU/o8VrH8sQq
         le3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796423333; x=1797028133;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=nuIGcyxmSpNXOHo2KMHjzufZDILVm9+cs2o1aI45GKw=;
        b=Cc5svUkFBgQl68heNJKBYL8rzDYsESx7QF8CDI54N7cpFTBvxSg6oJeqi7EXjpYXaX
         TZ2BMg3VMeTVX53q21hyTL9wJtqOJOuQV1TAMH8xrUM+fw9KqfYvXEzTnXPdYUbMM/EY
         aGi4MzwG294mRQyjoCorsdiYwlKkoTGwncVnlYNuKo+4wBYMt4Yrqes7GCivnWn2JUbS
         RDCQwDkm3N6pniAGwTvhlIYQZpHawbKzSz3837vEd9LQUmg1xlgbQ4qvqg0iOJh+HaIP
         zoAngH+SarQG3HR0A6lqLzQfXggJ4bEOphYeRV6HQ/hbS0/Z3G8icyjHAVwmMUos1uo2
         oT3A==
X-Forwarded-Encrypted: i=1; AL+hErHXWp03rLK0pE5JD7ncF2cCeTc/k524HwBbaDoKKS9T6k+iWBdpDdtkRP7Cc7nTv594KkjcCjoUFv/V1ZE=@vger.kernel.org
X-Gm-Message-State: APuU4Z95dmR5yvR5ps1W1rLBp5sz/yuPTmdbLyr+MDf+3Ie/m6MksMUD
	jkisGyxfQ+E1l/V+DfQs054ZYJX5mDU51lozGCO7zT/BRN4DjkC1ycdy
X-Gm-Gg: AZFdTZdwl02trSgda2s09JJtgdedksNazfACedEO+E8HmunxJo3tcWnBjGQoF1SLiPh
	3i9rLjDKzAheMQqqIpSyquZG3ZBPFK0astUbHipBtmhIRv6P+4irsRZhmyuaHi/vi73+wu1+zy5
	xqps44fvvByxniOItTcvvvDvrjp//QIL69MXCaH0tBa4/eQ14I1OzFDurrCj5cU2kbGXjb7TlQP
	hRYpAZKqgWye72eH6UJVnbY+QNOA/GfhnXpIpPf1SMQSWU9DiGTP9WGw1q26+yYv5lJnVqUmMtb
	qauGZMrhcC0PBCEWV2JmA8f5/OlKJ7djROAO7zFHHEgB+8oI3EQUTzuiKhA8vqVmkkY9yMh3YJs
	ZaDeyNmGdlg8WvVw6onkFM/Qp3LeYa5OGYJG68WTE3UNTuPVkVBq6N5cZTAlhj88jKNXK4a5b7N
	iksxc5IIZ4xQT2JzpJ4nn4tvYEk/TorHPGW48h1Tdoo9u6YMNBkkcv+W+uEBTxVP7XzFBLnBuoz
	VuofSGCrO4+UWqHTnzbdVeTKlRC6QVO1XWdcIMLOj4R3g9Xu8yLUmSEOZdS++WEFF92w6i6sLwv
	qa4TnGOUaUbUL1wF5m+yVtBJixlECGae577DgGMB7ZfEKXK4RbLMA0Fgh06xloPWjBxqYVgqwte
	kufZBZzMISTjA1c9O0pbkcikMAQHchCcLhAcHfgB6A3V0AnUFXlbFyU6M112+9Yp0Nmh5OjhwiS
	pZTxNdyQ3WnCEY3AaAeGZcUXXaJfCT9YBeckqq9bHm8j0UKmd/thRPRg==
X-Received: by 2002:a05:6820:81ca:b0:71a:f4ed:7022 with SMTP id 006d021491bc7-71bdf734545mr4953162eaf.52.1796423333147;
        Fri, 04 Dec 2026 14:28:53 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f815f267sm3422501a34.2.2026.12.04.14.28.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 14:28:52 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 15:28:36 -0700
Subject: [PATCH v3] mtd: leave the device type unset when naming fails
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
Message-Id: <20261204-submit-mtd-devname-retry-v1-v3-1-fdde839e3d32@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5XOuw4CIRAF0F8x1I4u4D608j+MBY/BxQhrAInG7
 L8L2lhqwhQXhpP7JBGDxUh2iycJmG20ky+BLxdEjcKfEKwumbCGdZQ2A8SbdDaBSxo0Zi8cQsA
 UHpApcNMryVAPzcBJEa4Bjb2/9cPxk8v3M6pUybohRUSQQXg11quirut4vKf6PNqYpvB4t8u0M
 r8VKYeC6HrDOVPtRuv9yQl7WanJkVoksz8sVqxma9q+k0q11Hxb8zy/AN3Df0ZDAQAA
X-Change-ID: 20261108-submit-mtd-devname-retry-v1-3f7cb2ed8083
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Jens Axboe <axboe@kernel.dk>, Jan Kara <jack@suse.cz>, 
 Edward Adam Davis <eadavis@qq.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

add_mtd_device() uses dev.type to reject a second registration of the
same MTD. It sets that field before dev_set_name(), but the failure path
for the name allocation leaves it set even though no device was
registered. Retrying registration then warns and fails with -EEXIST.

Set the type only after naming succeeds. The later registration error
paths already clear it before releasing the device.

Fixes: 6697dae1e2da ("mtd: capture device name setting failure when adding mtd")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Changes in v3:
- Rebase on mtd/next after the partition-node lookup change.
- Link to v2: https://patch.msgid.link/20261108-submit-mtd-devname-retry-v1-v2-1-09f576bcc51f@gmail.com

Changes in v2:
- Correct the Fixes tag to identify the commit that added the
  device-name allocation error path.
- Link to v1: https://patch.msgid.link/20261108-submit-mtd-devname-retry-v1-v1-1-a67f332c54dd@gmail.com
---
 drivers/mtd/mtdcore.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/mtd/mtdcore.c b/drivers/mtd/mtdcore.c
index 0d041892e173..50f63a86de49 100644
--- a/drivers/mtd/mtdcore.c
+++ b/drivers/mtd/mtdcore.c
@@ -790,12 +790,12 @@ int add_mtd_device(struct mtd_info *mtd)
 	/* Caller should have set dev.parent to match the
 	 * physical device, if appropriate.
 	 */
-	mtd->dev.type = &mtd_devtype;
 	mtd->dev.class = &mtd_class;
 	mtd->dev.devt = MTD_DEVT(i);
 	error = dev_set_name(&mtd->dev, "mtd%d", i);
 	if (error)
 		goto fail_devname;
+	mtd->dev.type = &mtd_devtype;
 	dev_set_drvdata(&mtd->dev, mtd);
 	mtd_set_of_node(mtd, mtd_find_of_node(mtd));
 	error = device_register(&mtd->dev);

---
base-commit: 4e5457fcbc14d21e7c004c3159e78fc63838029e
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/mtd/linux.git mtd/next
change-id: 20261108-submit-mtd-devname-retry-v1-3f7cb2ed8083

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

