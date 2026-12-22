Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797942837;
	b=Q7VaoQ62V0uk06xgZz8EKrAtCMUIFo+Pma9BMqshgGpjvO0dBgAr8yglc2AKsOfgdLq4
	 vXds8RWP/ASQMBlikVFlvIHGVhlnwp0p8dPR7BQZgnvCgZrzTkf8I89ftGqmIuRBqTwB6
	 +DPA45HoBcXqUjt1gqibH/At2nqGnNZYgCcUumtt/cgC99bOuJ60e7sCxNjzvds9l0WVX
	 hjaK7wC0usNQFkiBPweM14AxedNkNS/7mkxKeyPPgGGW52ct4o42Sveo8RXpNL92IQ/XK
	 QFAHPop2qkoR/KyOuNA1V7y0kEZKLltE3Ut4UfjZTIGS4CJqtxjUjjMSXU2TN71Kt7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942837;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=rW/bl6g9368DCwjYG+ViNHHno7uLhi4Rrsbas9+KnlA=;
	b=JOMgwW3MZ50kvJRsdmp1RExrKKStXIrZIagnp2UsaER79Q6Q5iWbaxkiaJ8WZ5FLW1pI
	 tZDAd0APk5pTEytq6B4+uAgle+Cq1YJdQOghgDbDL3gxFDwQZasuicT6FqVxywtXLbtkz
	 G2xSundGCgU49RqZRefHpTcL6GqGQ7oHkOvx+W5lICjKANFrAv9yUvjyWMiAlJXWZI2fd
	 wwgR94qcQE4+pvIqRn6Tuv6JV2m202qGQcydfZCauo1IBdnBi8PmnsxGkG1h2sUF2xce1
	 4cw1xQL30KrZGTXoPf1/crKu1zqfivVUKXW4W9pUdOPA2j2ZJVS2Uo+xjNDHMjEZVZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dpBv5Rq6;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13D7860A2635
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:33:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13D7860A2635
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dpBv5Rq6
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bdd16d737bso4858825e9.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 04:33:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797942835; x=1798547635; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rW/bl6g9368DCwjYG+ViNHHno7uLhi4Rrsbas9+KnlA=;
        b=dpBv5Rq6Va7kLRBlHtgwNjX0S4TIMVJobxPA4yDIzfaJXnzcoN2v2Iet51dZSZgpU6
         0bAqXO2LM0H+bDxVrVrIAtcIb+Ia0FO6vfWU1q8h0c+4ZiSz32tJllcnoL0H9+dkyjkA
         lGb+DDLntFxGVAcHd7LsyijqJPVGuZjBnDpnsTkAM7Bg9eq31w/k4ts/yLg0QYRO58nW
         +N6JobIdfNIhJ/dOjM+GuWxW+WT/kfLQInQ8jXCSq4+zp5PvL7JNc/DB9e/X6kK7RTjH
         l9sLhikHJH+f798JkSaiiqN7zRs7SEyD8lsJx/IPFbgfDygc5uQCwsSfkwU+niczViTF
         r3jQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797942835; x=1798547635;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rW/bl6g9368DCwjYG+ViNHHno7uLhi4Rrsbas9+KnlA=;
        b=oksIglX84UWKwskYtY4PR7xgWUlSf8Ephd5ddQfVdlcSY2fBl1Ywos5+Ho8aGsTZXV
         g5b2ECQ+JWQNK1VLb76QCxS0qojud26GGuoptC5gpUwYIRGzI1ikgmBSJu9s8awvxYt8
         b9oaCfYyhZzbtvPWpX6QcId/9tR8VBCGCt1EHKrtPDSg3NMeC22AsN5rZIFOGVuZh5sA
         sg9igMjMOINiFC5JsJjFe2GseBOqKSOA4EdvGAsBtsq+aYFxYmeMmXxNd7gpCrQk5LNM
         eHlSZO0YHIinHYS60K9KLd5pZ3tSDt7bVHzt36KV1GcTBl6iUvJrtiNudgqUY3hkcIPj
         o8bA==
X-Gm-Message-State: AB4q+uEgtJTzZNsBWY0D6GtWT2pjHqKprF5SemCu/BSmsEaGFCmo6YQ3
	c+dnsnclVo6klK4xaksHzTYwwbWQrI4kuzUaHJHd95B/zUhr14tD+4ZRgvnDFQSb
X-Gm-Gg: AZFdTZcNev9ju8xBNOPvdGXrStQLy+N5yoE/P/27hYpWU/jf0LaDNaWWAm3XpXgoS07
	rSbXIIRLJ1wQr0HDomd/OCCrzeU1fg9ZB2jpFXWn0yptgbVsG92+cgLK/fSRrjaq3x2s+9/TP8T
	ohbPaDp2Kj4kuImhEhZhvXx6GdjKWdzuSMPw5ZB/FUWndcVzmYpHbSoMF7wS3UKIT46IrociG5h
	68LBOrPCXrqmY+s1NlTQxHyyVgF9zi0wWH73wgM+Ax2N8Chl80/WKkarN6WhwoncyflMfDDxhXB
	y2+yUyAMnkzWQ/9qV9yUxSZcDYkp79g/3P5Ibs80pQxMCDyD3q0NWxQghTwobffXSWFtqdbOAye
	t0bhqnBN/SbkpOUqQD07VfIyc652a08rCY86j/NF6PckXOHUtFGqSjxRyysK6xMoOs/+EK8b5v7
	UPOOTVc1doRjnBjAGL1uoHncSl0xDigEkE9V72PKPtI091l/ZhcFBGh7A5PPBuj5XycopENIww2
	YtWCLQv5saxQk7AbfahPI+L4anmwRtvpiJgwiP6llF9bj7RYsimx9MeOexsly03cK7N18Jv5cuk
	eva1BQFWp79InRkE8QBHNGPPMEzyUZ0rUA4nMeupNb/qxECp+gkWN+k6ZiX+OqJUmxRg5pe2RBj
	z0oTzuD30TKLURaZMtc93
X-Received: by 2002:a05:600c:350e:b0:4bd:b5ad:cc74 with SMTP id 5b1f17b1804b1-4bdcf85c52fmr39421485e9.2.1797942835255;
        Tue, 22 Dec 2026 04:33:55 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056a43sm266809355e9.14.2026.12.22.04.33.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 04:33:54 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Jonas Karlman <jonas@kwiboo.se>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v12 00/05] RK3568 NPU device tree support (DT series)
Date: Tue, 22 Dec 2026 13:33:49 +0100
Message-Id: <20261222123354.89289-1-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Device-tree side of the RK3568 NPU support for the mainline rocket
accelerator, split out of the combined v9 series per Krzysztof
Kozlowski's review ("DTS CANNOT go via accel subsystem"): the driver
series ("[PATCH v12 00/09] RK3568 NPU support for the rocket
accelerator (driver series)", sent separately to dri-devel) does not
depend on these patches.

Fresh thread on purpose (b4-style).

Changes since v11:
- 02/05: commit message and the rk3568.dtsi comment now reflect that
  the RK3566 has an NPU too and works with this driver (Jiaxing Hu,
  TaishanPi 1M), but its MMU is a v2 revision (rockchip,rk3568-iommu)
  while the RK3568 NPU MMU is an earlier v1 revision — so the nodes
  stay in rk3568.dtsi and must not move to the shared rk356x-base.dtsi
  (Dragan Simic's and Jiaxing Hu's reviews of v11, 2026-12-21/22;
  rk3562.dtsi does not include rk356x-base.dtsi).
- 04/05: the YAML comment no longer references the driver series (the
  binding stands on its own).
- 05/05: added a Link: tag to the Rockchip lore thread documenting
  why the NPU MMU is an earlier revision with 32-bit DTE/PT fetch
  (Diederik de Haas' review of v11, 2026-12-21). All other patches
  are identical to v11.

Note: 05/05 depends on the driver series landing 09/09 (the
rockchip,rk3568-npu-iommu compatible is matched by the IOMMU driver
change); the driver does NOT depend on this DT series, so the DT
series can be applied after the driver one.

The whole series was run through scripts/checkpatch.pl and
scripts/checkpatch.pl --strict; no warnings remain.

Same base as v11 (v7.4-rc4; also applies cleanly on v7.4 final).

Verified on a Radxa ROCK 3B (RK3568, 8 GiB) with this exact DT content:
the NPU probes, powers and submits cleanly, conv2d-cal int8 maxdiff=1,
MobileNetV1 int8 top1 match, 0 WARN.

Tooling disclosure: drafted with AI assistance (Mistral Vibe), then
reviewed, modified and verified by the author on a ROCK 3B board.

Midgy BALON (5):
  dt-bindings: npu: rockchip,rk3588-rknn-core: Add RK3568
  arm64: dts: rockchip: rk356x: Add the NPU and its IOMMU
  arm64: dts: rockchip: rk3568-rock-3b: Enable the NPU
  dt-bindings: iommu: rockchip: Add the rockchip,rk3568-npu-iommu
    compatible
  arm64: dts: rockchip: rk3568: Use the NPU-specific IOMMU compatible
    for the NPU MMU

 .../devicetree/bindings/iommu/rockchip,iommu.yaml  |  3 ++
 .../devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml | 15 ++++++++-
 arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts    | 16 ++++++++-
 arch/arm64/boot/dts/rockchip/rk3568.dtsi           | 38 ++++++++++++++++++++++
 arch/arm64/boot/dts/rockchip/rk356x-base.dtsi      |  9 +++++
 5 files changed, 79 insertions(+), 2 deletions(-)

-- 
2.39.5

