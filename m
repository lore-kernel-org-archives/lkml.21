Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798643900;
	b=1kicuebSfJ/uKuWxjVzloLrKS12rG8yy36DTNwrLnoqgNDcspp80mAQKPiCJ/Yhusyx/
	 Pl9QGax8W2zfMK8h1yQGEWhLCHZOzXZWkTijmr8ZHBKtrNL449CuGG+jxLGUYSOM18+UZ
	 9GuzBwqNYJ4uhwemwLd+BpGlXlsxobPbMTOw1w+Se8jjo46aiSSc5fefT85ZNFI9gxxAZ
	 JJg09iQL24Di62HNNG5COW7zfrB6ECBTh9CkezZXPJEGr0GdgJeGuEj7jDshkGmyZkUZz
	 mE7mUO1aGH8N/bhq87TbqjZ//kzRZ0OYGsP/unpnB+UGOU7+TumQVq1lANHuVPQFrDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798643900;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6O/SXQNtWB4+i4s/XsNJt2cPjJYZheUJ0DCrvwaMkWo=;
	b=CnRKCHw/lZFDA9YA2RK+oD08e7exEmto3RnTE11mT8CMyqd4LHGbOkfP2Oe/AldzPH4L
	 npPNHIco5cy/tcwji/R5aMBBIiYNgQCI7C1jvH6LAGHtjkXbywSMwRg9Zspw1xe1dVCPi
	 wAI7bhWWNqx6y5THxJpetGLUjF46+JbYNmm0U3f8CxReFjiD5KExnMhXzMs3qYIi3nIAE
	 ogpdfynmPYWtFOAIfFnCxp/4wQTEk2g6+2ndProH/SMEIt2tQ50eIUhczraW16UCXpEPZ
	 MxaamvGdcs+YCdK6hfkYdTQ4+gafPPrK9ccjcCBxIKO3Sjs33Vj8r8mGN9e/E1mMq8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qZm7xLZ9;
	arc=none smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C406606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 15:18:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C406606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qZm7xLZ9
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-95284f2cf2aso735238585a.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 07:18:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798643898; x=1799248698; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6O/SXQNtWB4+i4s/XsNJt2cPjJYZheUJ0DCrvwaMkWo=;
        b=qZm7xLZ9WEflorT7lGhSBJRsZ5b5bl1Ck2uM93oCZ5DF6O3oClAovwpc4aTp0RtYkg
         m7fBwUh8APsJXI4ItHmWn1vh4hWzwdn+g1CRIEt7IqHJ5f8gFTs0bMmF79LUt/NYQke8
         SU1TKYkSKFdGSUtoK0eHVXCssj6kEFPgok0bNpsFSRPkzCjcNkdf0DO2Ma+5wnkqbjiV
         rxLfbJ7J1rbZBHk7i818L/tZCAXDAHz0qCVStjTxH3a1pBpuAB+Rdq/NtdT8TxwcRBbN
         yy7sNVe5MGJlSnjdazX179pV11PXaZndXcaJd2Hg0eK6vSNh98ABJ431pvbqDY1qwB08
         6gaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798643898; x=1799248698;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6O/SXQNtWB4+i4s/XsNJt2cPjJYZheUJ0DCrvwaMkWo=;
        b=dyofWWvXQ8FK5YDD6o3voHDHKUwU/tRO03jvHoy4JTVoRdSr5fn5ZMDfVmvV0WjW7G
         KIpN+yu1q2ytRQtfhIhfKbey3BUpeNjjgSLNHH0iJBVBNSccZ/eqH2SLDuYarHEfp9e2
         kh99nZsMQt40WBexmXstvLDOR54zBDwZnCFsE6zvBdxGfFh8lvQEAP1eaUcC0Tb6iEQK
         IpE8Zvsueyv2sTIjADqIqgCbbG34cAfIEST1ufh9tBXU8ZY+yvIUY6c4PhYJwBtq8RiW
         MzPBEoMDNujvNXue8zXc6ZIh7qGIrZkUOEuAme9PYarFoMsSK1IaHcM+QPRGsmrYYeeo
         zgFg==
X-Forwarded-Encrypted: i=1; AL+hErG9RvmSzs6xbq/oUYfWzzhVBmlbr/YGmZoaH9wWiOyzWtp3Pt/xAAIlpzD4MbfqKjHvqtxkWRTAbmb8IXA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHReATD01fGV1KwNzhlLFhUbLPEBpjfjNIoT3yzonnNRdI560H2
	jFkFplh2TK56oVVtdXjYLZOAF98vvzPvBHmpLWzlAn2bzygr9MVCvpfU
X-Gm-Gg: AZFdTZetWJnmk9K40ex42/7NsO6ifOyIlNHlg8ugdOXeRGYHNTdSRJFZ9em0L4IEm7J
	qqtc1QK4HzviMwo9aHZD5fnko8sWkyDpyyKqiENV8+oQSpPJiv6b3btv7YaRHKZi/Rj/V9BIGuo
	FsYCW2iELYOSURdaMyaULmmgymz9E7cdWTobheY/ny6TiQHFU1YGcFiiU6VapuMn9W1PrJTrDgG
	/Fgs0Rzc4VdN1TK0hBKPFw4zFaatcC8+3PITFv2gCX359LucVcuVPEAzFtgr8hRWv8Xw1ezNv1J
	B8dZ5HY2HYGZ/esrrvEdj/Hm7InTu2/PkOvio8mI9jZ0S1rVanCCgRaXImS1moa62Bs2yf6F7mU
	upQBOfURSkDhrYManIfyqm5TrjkM1uS8o76+GXV23kbVwSkjrxZr7tOveD2HnCii+vrW0cUj2P/
	oCBSG+++VucQqajyF0PLCD4jWwPR5Lyx06i+KHlXAkuGhVOF0KbfOJXGk0fkOlyY2EXvqDbbkZ5
	WYNka4bEMeXDsDRUDTSwRT85VgNpclj3duwV2EnGSpCmxJGBZu7l2TlUTOmkp2/WuJIbngdU13s
	yCXOPkVlC76rAUyPJkZDcjj0jx8vKkU6fh0cP6t1g6ugytDAiDNx69gw4OQbPrwfqnH7emxAt8q
	MNbb9tsCejE0YzFO4ZTVBNwsScCtW2MotUGz93t85kIoU2gthDE0=
X-Received: by 2002:a05:620a:a70c:b0:955:66ef:178a with SMTP id af79cd13be357-9562d088731mr3705409585a.74.1798643898498;
        Wed, 30 Dec 2026 07:18:18 -0800 (PST)
Received: from localhost.localdomain ([2600:4040:203c:a500:398d:593f:430:db23])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-95323cac1a0sm2442645785a.37.2026.12.30.07.18.17
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 07:18:18 -0800 (PST)
From: "Pengfei Zhang (Xiaomi)" <zhangfeionline@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>
Cc: Johan Hovold <johan@kernel.org>,
	devicetree@vger.kernel.org,
	driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	zhangpengfei16@xiaomi.com
Subject: [PATCH v2 0/3] of: Drop the bin_attribute from struct property
Date: Wed, 30 Dec 2026 10:18:13 -0500
Message-ID: <20261230151816.77175-1-zhangfeionline@gmail.com>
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

struct property embeds a struct bin_attribute for the file that the
property has in /sys/firmware/devicetree. That is 72 of the 112 bytes
of a property on 64-bit, for every property of every node, in memory
that is allocated at boot and never freed. The attribute says nothing
that the property does not say itself: name, length, value.

Two things stood in the way of removing it. The file of a property
could have another name than the property, which had to be kept for
the removal of the file. And sysfs has no file without an attribute.

Patch 1 creates the files with the names of the properties only, so
that only nodes are renamed, which Rob Herring suggested for v1. A
property whose name is taken has no file then. Patch 2 adds a read-only
binary file to sysfs that is described by a pointer of its owner, with
one read function per kobj_type. Patch 3 uses it for the properties and
drops the bin_attribute.

Why a new kind of file in sysfs for one user: because that user has
tens of thousands of files, where the others have a handful per object,
and a smaller bin_attribute would still be one per file. The changelog
of patch 2 has the alternatives that were looked at.

What changes for user space, from patch 1: a property whose name is
taken in sysfs was "name#1" there and has no file now. That happens
when a property is added to a node which has a child node of that name,
and when a node has two properties of one name. A warning says so, as
one did for the renaming. A child node that is attached to a node with
a property of its name is "name#1", as before. Everything else is the
same: names, modes, sizes and contents of the files, checked for the
17659 files of the fourth tree below, which is the one that the
changelogs quote.

Memory saved, measured on arm64 (QEMU virt, defconfig without modules,
Debian 13) with the devicetree of a device hung below the one of the
machine. It is what is reserved at boot for the unflattened tree plus
the pages of the kmalloc-8 to kmalloc-64 caches, where the names of the
files were, with and without the series; the same difference for a boot
without the tree of the device is subtracted. Properties are counted as
the kernel has them, with the name that it adds to every node:

  devicetree                         nodes  properties     saved
  OnePlus, SM8850                     5732       38111  3492 KiB
  Samsung Galaxy S23 Ultra (SM8550)   5340       32538  2912 KiB
  OnePlus, SM8750                     4101       19823  1708 KiB
  OnePlus 12R (SM8550)                3591       17351  1488 KiB
  Google Pixel 9 (Tensor G4)          2320       16891  1460 KiB
  Google Pixel 8 Pro (Tensor G3)      2255       16341  1408 KiB

The table is the one of v1; v2 allocates the same. The OnePlus 12R was
measured again with v2, three boots: 1492 to 1516 KiB, of which
1216 KiB are from patch 3 and the rest, the copies of the names, from
patch 1.

The trees are built from the sources that the vendors publish, base
tree plus the overlay of the device. The two biggest ones needed
MAX_FDT_SIZE raised to boot under QEMU, which doubles the size of a
tree that it is given. Systems that boot with ACPI have no such files
and gain nothing.

This is on top of "of: Fixes for the sysfs side of the devicetree" [1],
of which patches 2 to 6 are in dt/linus, and of v2 of its patch 1 [2].
The base is mainline: patch 2 does not apply to v7.4-rc1, which
dt/linus is based on. Patch 2 is for sysfs, patches 1 and 3 are for the
devicetree. Patch 1 does not need the other two. If the new sysfs
interface is acceptable, it may be easiest to take all three through
the devicetree tree with an Ack for patch 2. I will rebase and resend
after v7.5-rc1 if that helps.

An RFC, "of: Create the sysfs files of properties on demand", goes
further and creates the files only when they are looked up. This series
does not depend on it.

[1] https://lore.kernel.org/r/20261227145155.70808-1-zhangfeionline@gmail.com
[2] https://lore.kernel.org/r/20261229165648.82167-1-zhangfeionline@gmail.com

Tested on arm64 under QEMU:
- each patch builds without warnings (W=1) for arm64, also without
  CONFIG_OF_DYNAMIC and without CONFIG_SYSFS, for powerpc
  (pseries_le_defconfig) and for sparc64; checkpatch --strict; sparse
- the OF unittest passes (471 tests) after patch 1 and after patch 3
- a test module (not part of this) changes properties and nodes on
  request; a script compares what user space sees after each step with
  the kernel without the series: the only differences are the files
  "name#1" of properties, which are not there
- after patch 1 and after patch 3: a property is added, updated and
  removed while a child node has its name; the creation of the file of
  a property fails (fail-nth), a child node gets the name and the
  property is removed; a node is attached with two properties of one
  name and either is removed first. The directory of the child node
  stays, the file of the first of the two properties stays until that
  one is removed, and nothing is reported but the taken names and
  the failed creation.
- the same module changing a node in a loop while readers list and read
  it, with KASAN, lockdep, DEBUG_ATOMIC_SLEEP and kmemleak: 5.3 million
  changes in 5 minutes after patch 1, 6.1 million after patch 3, no
  reports
- failslab: every allocation in turn failed (fail-nth) while a property
  is added, updated and removed, also with the name taken; then 10 % of
  all allocations of readers failed at random. Only -ENOMEM comes back,
  no oops, no leak, and afterwards the tree in sysfs is complete.

Changes in v2:
- new patch 1: the files of properties are not renamed (Rob Herring).
  A property whose name is taken has no file.
- patch 2: the lockdep class of the files is in struct
  sysfs_priv_bin_ops, so that users do not share one; the kernel-doc
  of @read described the arguments wrongly. Both from the Sashiko
  review [3]. sysfs_remove_priv_bin_file() returns nothing.
- patch 3: the file is removed by the name of the property; the search
  for the name it was created with, OF_SAFE_NAME_TRIES and the
  __GFP_NOFAIL allocation are gone
- tested again

v1: https://lore.kernel.org/r/20261227145312.71222-1-zhangfeionline@gmail.com
[3] https://lore.kernel.org/r/sashiko-outbox-289622@kernel.org

Pengfei Zhang (Xiaomi) (3):
  of: Do not rename the sysfs files of properties
  sysfs: add private binary files
  of: Drop the bin_attribute from struct property

 drivers/of/kobj.c       |  48 +++++++++---------
 fs/sysfs/file.c         | 107 +++++++++++++++++++++++++++++++++++++---
 include/linux/kobject.h |   1 +
 include/linux/of.h      |   3 --
 include/linux/sysfs.h   |  38 ++++++++++++++
 5 files changed, 165 insertions(+), 32 deletions(-)


base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
prerequisite-patch-id: c51fe04776d0f37bfc12ceeca43ce6da52b6748b
prerequisite-patch-id: cfc2630693833d1c794d9b07cd2a4eb389faa89d
prerequisite-patch-id: 5df4a3b5026a9cb9e14cd940b9443a8ab5a54f43
prerequisite-patch-id: 9429236fad3685406fdf44346f74bf1e76dc91c8
prerequisite-patch-id: 90d3d333ac77dfa5a71e9f1a81da72031d7ba2cb
prerequisite-patch-id: 4990847871e38b4bb44d01da1b80ba50b5bf1e6a
-- 
2.47.3

