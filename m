Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798383118;
	b=ygUf3/vwO3McMtqYWc1mHBK9VTcY1ukULbTKpGLOJeUDGvVYuA58vpSbBiHtg53GnEcZ
	 SuuO49HCp8udoK9J/q1ablJUkvEU1TMvTOgR8LBx63FK1oQ9GoHHOLncr/idzIEsz8gor
	 JajWx8m2TUf1BvX0Q18/iwLvcxcnMnnN/B+lriLqzopSBboEjVQLXu9HsU42UbKZWHN2g
	 I1XtAG+l7Ymw4Fbq5KKupP95zV7/E0Djseokx4HOQy+QUVvepc282+s4b1Lj+wx117NsA
	 h4kaAsLdj2TyZnsLqM4NVdsjNJNfJf1kYM4Yz5GOv/2ZWq2yIV3ETTorih6xWwv3yrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798383118;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dr5Jx8b/GtnrvcuHsog1eXwNHUumPzQFGbMMG1/f/p8=;
	b=Du4Z54lcauyvn+IsfnNDwEzha7xYqpnpNcZNU1JPxNl8OQTKwJpFB51mWY+Lh3xBteXP
	 iaesPi1tIlsh2PSbovZfb4Nv/szKnruSGJS2wTOcNWtIuNodVVrY9mPU3NQpJ/fuv0s+b
	 8nl3Q45H1E2+kfVsbAJWEGlG4gJKUIkaW+tbM907aFss4dn0pCNVdlbGUF84XfGuu5O/1
	 AnV6iaOiaT2oVUb5bIJIOo/YQPpH2ClNv0ptKWQFyKOLHJBqnpLVy96cmNNTFbgyxnCkO
	 +rbkC6oUdSW8g1ZDXNqLGIJvLTcTPw1F4TSyi4DKQjKOYN2+rkptMPhzIWZ0ItKMaYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hOG+Qi6M;
	arc=none smtp.remote-ip=209.85.219.41
Received: from mail-qv1-f41.google.com (mail-qv1-f41.google.com [209.85.219.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82B0E606A31F
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 14:51:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82B0E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hOG+Qi6M
Received: by mail-qv1-f41.google.com with SMTP id 6a1803df08f44-92679414c12so6913136d6.1
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 06:51:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798383117; x=1798987917; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dr5Jx8b/GtnrvcuHsog1eXwNHUumPzQFGbMMG1/f/p8=;
        b=hOG+Qi6Mh7Xhc54DeBNipPP18gKvX4CzHvDhQ28movT6ObXbAlV/U2rgXe/IkT1zul
         DmTNTPEu9YWxnk0kCyOlSJgyu95fFXD7j/ZZ+oTHp8/UOpBWdVfKJ90c9h2qwn8HdnvM
         fh7YDubgxEn8tQ74+fmpR6A8glaP8GfBe6d7pwWbSUZJdx9qANFH3vxEjXdkTm7/3C7Z
         h6y1PSBDQDwk8Km8CzNJkHij/th3a1ZNMfeaFPwC6A1LsF2nkj2pxj51UyBHK+JZ2rgz
         4Muk4AB9kYKBdsBGFO888vl5e63BLuat/Ob0jJsccNHgWAZUrOJ8GQRMzFyIXU0hnMd4
         qL3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798383117; x=1798987917;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dr5Jx8b/GtnrvcuHsog1eXwNHUumPzQFGbMMG1/f/p8=;
        b=i6JA/zwfmYV2vpWYcNr1hJLxVYzg440/eaLSNPGg3nCx4mbubXtIxNSgiBApkYg92X
         +QsVbqV6O6RJGAeNHYa7tcqEHg0ijzQkHu5wTtmVQP4LFDjF3Rgq0nkI5JMRLX1Kh+8J
         c76sdnDJoP7vooByaPSQKZsJw4RAhNb1Fope7sSDlKNmPrawNJtQWhyok2SHkOM/2zzK
         9YgdyWOMZxdwbWEX6DcJ8JE5VkP7CHUJ+Y3muYKuutaQYndq9nmGs5R5HCWk27rINgXg
         TYy0f204NT2/BTrYvd9WE91qPJM0HJ83EWYaE53I6y7kzL626VYQ42LLXW7+Qdq1Q8WF
         xI8Q==
X-Forwarded-Encrypted: i=1; AL+hErFahYF+znkpiubmq5+4bLhvOYfdRpnR+irWTXO1Tv0tkjcKNTludPE4kt9M1JeZL1ph+geYCdmF1WkQ8+4=@vger.kernel.org
X-Gm-Message-State: AB4q+uECjr3Jx6HVDUR5kFRT0M5ORI5rXYUL3SFpL2o67mlPWNGlq7L3
	K7MvI8VDtXsfcbbCjqe/FeIapY3HBJALKcRU7HgritrfE3w4HWE8hNQX
X-Gm-Gg: AZFdTZfMRqUHDaL2sCOSD4+jR7OxwpJ6lV1+DEPo9nQVMOZAZ+ClT520UPk9uNe2qUd
	ALbB8IxnTwg+c0LNTkVat/DLUsyUJPOAxqXBUIy1YMZB/tpRncN7TNP3aUuOgejeKKkPrb+eqME
	Wrfgh29YXTRYayrNlxN9qFjQqy2BaGLKUhasUNa6pcGuK/2RgR5wry5vtlnjbNxi+5+SUfrH44x
	ysuUzcg8jqgUPHW1aPspNeAOk25HvHUBHsqJXeunmmbLLKjO5JFBhM1gbEJHQJ0HozKTLL1wFaC
	MCP/sXMKjlWb/X5/eh/b4dUxRVTJqgpjTjsm4JOxXen0TS34ISqFgvDVd9qrvyjc0ijinItfdNU
	xbKwMQkY5zzSkTiYBXXU2oZh2SdY5KOpq2tJu8bhRjUrcchxNjFI35Z7elI4gAxcL9NuyWvKEEe
	KJw10K5Sk1YN7+rYw/ZEOq6PBRwi4CUmX+ed3MFgu/Hl1MDsUGgV1m207c1ylB4LIpe0TCLQ9SG
	6cmsQP2mMyDzE5Jd7v7JOtipKfNwxFcaYo6Mgl9y1Ti13MhGea8iz/kMrJMigskguRXdO34MBgq
	h92Q9N6rnG7Il3K+YhHtzY1Jl3aEfTGB1yZdSSKj6IGfuztwpKj/sGWiUKz99stKILTiSthv/cn
	G9M6unPpu5txvpwUe6gX780289Kux4pZnBFkM8reCF2i4BWYkcSs=
X-Received: by 2002:a05:6214:3d10:b0:926:5d00:93fd with SMTP id 6a1803df08f44-9265d0095edmr169715856d6.50.1798383117169;
        Sun, 27 Dec 2026 06:51:57 -0800 (PST)
Received: from localhost.localdomain ([2600:4040:203c:a500:1016:a66c:3ddd:3b5])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9247ca269d3sm199071306d6.19.2026.12.27.06.51.56
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 06:51:56 -0800 (PST)
From: Pengfei Zhang <zhangfeionline@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>
Cc: devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	zhangpengfei16@xiaomi.com
Subject: [PATCH 0/6] of: Fixes for the sysfs side of the devicetree
Date: Sun, 27 Dec 2026 09:51:49 -0500
Message-ID: <20261227145155.70808-1-zhangfeionline@gmail.com>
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

Four fixes for the sysfs side of the devicetree, drivers/of/kobj.c, and
two changes to the unittest. They were found while testing other
changes to that file, which are posted separately on top of this.

Patch 1: updating a property of a node that is detached removes and
adds a sysfs file in a directory that is gone. kernfs warns, and the
name of the file is freed twice.

Patch 2: when safe_name() cannot allocate, a NULL name gets to kernfs,
at once or when the property is updated or removed later.

Patch 3: when a node could not be added to sysfs, detaching it drops a
reference that was never taken, and the node is freed under its owner.

Patch 4: when a node could not be added to sysfs, attaching a child to
it dereferences a NULL pointer.

Patch 5: the unittest adds the sysfs files of the properties of
__symbols__ twice, which leaks the names of the first ones.

Patch 6: a unittest that updates a property of a detached node. With
KASAN or slub_debug it shows the bug of patch 1.

Patch 1 needs no failure to trigger, but no in-tree caller updates a
property of a detached node today. Patches 2 to 4 need an allocation to
fail and were seen with failslab. The traces are in the patches.

Tested on arm64 under QEMU:
- each patch builds without warnings (W=1) for arm64, also without
  CONFIG_OF_DYNAMIC and without CONFIG_SYSFS, for powerpc
  (pseries_le_defconfig) and for sparc64; checkpatch --strict; sparse
- the OF unittest: 466 tests pass before, 471 after
- KASAN, lockdep and kmemleak, with a test module (not part of this)
  that adds, updates and removes properties and attaches and detaches
  nodes while readers list and read them: 4.8 million changes in 5
  minutes, no reports, and kmemleak finds nothing after the unittest
  and the test. Without the series the same test triggers the bug of
  patch 1 within seconds.
- failslab: every allocation in turn failed (fail-nth) while a property
  is added, updated and removed, while a child node is attached and
  detached, also with the name taken so that safe_name() has to rename,
  and while a node is attached that gets a child afterwards: no oops
  and no KASAN report. Without the series this oopses as described in
  patches 2 and 4. What remains is the WARN in
  __of_add_property_sysfs() when sysfs_create_bin_file() fails, which
  is there on purpose.

Pengfei Zhang (6):
  of: Fix use after free in __of_update_property_sysfs()
  of: Fix NULL pointer dereference after a failed safe_name()
  of: Fix refcount underflow in __of_detach_node_sysfs()
  of: Fix NULL pointer dereference when the parent of a node is not in
    sysfs
  of: unittest: Do not add the files of __symbols__ properties twice
  of: unittest: Test of_update_property() on detached node

 drivers/of/kobj.c     | 17 ++++++++++---
 drivers/of/unittest.c | 59 +++++++++++++++++++++++++++++++++++++++----
 2 files changed, 68 insertions(+), 8 deletions(-)


base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.47.3

