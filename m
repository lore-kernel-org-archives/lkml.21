Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797063998;
	b=aDOOTQ+vX/n6kNnMitNkMGQVdI+6ixULhtivk7Ln1vMrKN70/ajNdQZ355OGEAS1caBC
	 Ko5EdeG2Bcb8zfY4HuK5Q0kDurj/rzcX6cxCd3rkfZK/tad9OaY2XKdFla/XUNlc+fYPV
	 zvAzKiQln/++A3mvH8aDwC/mAhCBmJmxHJC8gJJ0few5dD8ZtA4yrKNGFAE1ysbMDj+Nz
	 1I0s6pBcluAs19UdiPCnJdjesjq3F8meAidKrCI9MKkQBtYstUKtVmS0g7grzGToiV3yz
	 tVHENVyHqdm3DXXdFPHmepRs1j9TrFLQeuwZJWLdGU2De516I59zeImUxy0w3tl4/ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797063998;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9TzQmL/Ze2wIKJ3h+j+mgTeP/W0kalJ0iDuHOYMIMDk=;
	b=08DdS4Yc4YWXw2TkcYiF51fpxFfkNrYGNRP6jtaVHup3Gf7woNKose7lEQJaoCev5bez
	 ftnSZis2vWr7pfcXFZbkBHNkw1eQgeuXJ0yXpfl8wf4Cf+KYjNwWwXi6RrSOlj5tdrSJz
	 wvh/wgt+yVN9k5FI444yvkWVyYkmeN3p71c1aZgL6oKzCKWXzDIxEHvCpd/poVv69WlRq
	 nWu0opM3xSCo0FohvPOiAPtHcru83SqRWv2n8lVTZlbKE+LYVyB/R6Lhn5CNUx2IaZUQQ
	 KFKG93hKty+OWbbYKulQbuYR5jbePynYiRok/2z6j0gk2Y6MehuwoN5IYpwTSyUS+vQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wt73bB6D;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99A49606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 08:26:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99A49606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wt73bB6D
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8e060f22dc2so732881b3a.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 00:26:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797063997; x=1797668797; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9TzQmL/Ze2wIKJ3h+j+mgTeP/W0kalJ0iDuHOYMIMDk=;
        b=Wt73bB6D3orxD0MAyeedOWPgW9z9kBvRqrWfk1uNNvOImOO5nS2tVgZ8S6YhtJRjS2
         n7KJCBzN0DR2At02QyxVujsJlBWYzPwGkG9LxAbeT1dapNb8cyyiqPN5qBwTjdD2Lfb1
         X4orIv+gZdWDqMN0VNZCigJOxNPF0laKUq3qLobQy/GUYg+JARMr1MwWmL7VRuxK91iV
         jhJrt5onDr+Gm3r9ZQDATTsLGpV3QR+htZD/tNT3Sl/9IuAtfws9yHuLEc6fFMIFau7y
         jov3BA8dpLsvSlkuyTfA4P7adjzpQGHW7P7b6u+G7RJOTrYm63rmcg6lX26YVBFmt/kO
         Rzkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797063997; x=1797668797;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9TzQmL/Ze2wIKJ3h+j+mgTeP/W0kalJ0iDuHOYMIMDk=;
        b=fUFqs9SrrieTdCzUOPPLf2ffhR5d/8GUfnZa5rlE7kDLIzHvLK29FTtG3svxT2rFv2
         QDFbugDrL13c5aKBQ48SuVylKbW9S8KlA/CzQjMElTr7jXqj2XHtLeIS8Q4LHOs2iny4
         ZBTo2nSUneyWmRMg4k5z539M9/pMFp3mQXlBTNzmrcmHE/KJhYOriglRFKkqZuUR2vJk
         ubvS1Usj0H1o61W4yZL9HdAx5WQNXtZk96p2gYin5v8SlhfAg01rG2JRll3bTQEn1u3/
         IMK49G6X14K6nTeXuZymc52EcbbnOg2c7+PhdQuqSvAYCuQdZ3osQBYiVeD/lYzPEw5R
         XeSg==
X-Forwarded-Encrypted: i=1; AL+hErEHykJxPD8MI2guGQz9eWZY8k4tErLbViXM7lD3PcAcqN8iqvX8P+6JPHquAjNqYz9IceWZL/ArawjDJck=@vger.kernel.org
X-Gm-Message-State: AB4q+uF8g7CivpwWF4W4Ch/E/8XDeZWZz5IpUw8A4FYYOhHZ+bunpQNp
	fVvQd/PlJI2b0yoWVWvIDPCDSvO5XJNSs4nGIj9lVNggJ20BEdk3DeoS
X-Gm-Gg: AZFdTZfND8kstTPIpNKKJW1Q6KfKWupIgmGYXCH2mNBqepqRjtFFJCsvnkKWlw2wk8W
	RA66QOL92PLcA9sAXgo6Z2KHIPZI4Vwum2glbXhShywiAA9sPHEGvuYHhVIrUqXWXxAKmiqalzb
	5+nZHZv6NbYs9E+lnkDulc6+LMW+PJmrZrCHAvIkkBkFBc2NIHQrnw2ESxjePzoeEN5bXfKATnK
	ZHBpDBJpKyM75SWrr0VRH5JAEzckUkdi94vsIWfGVNNEiCNPlGTnr+ZFzSlx7I7Ud1vNS7h6wkQ
	PLLlDhL+UOBX6im+btbip6Lf+jSBdT+ukgJKRF5ZrIzPPa7WYWB5fYshM/PX7H3Ehkz+YWhT38r
	ZXDbz9pfWLL0WGI+Ju4TnYRPrF33WOgeskb52k8l3hdulxPqnSpyMx9alYpF3HmYHC6muJevyuq
	gB6y3Jp3yV5/QydAPpo6xty2ne1gfB+uea1SGpQn/ecTshAn/NJI5+BVgehu2yAYR01DSOZggbd
	vJs+35sGrs30zv/RgJRpgFjgYRSR810NMNSFXgTNJUHk/nvUaYO9C5M0ciKvQFzD2BboLrFe0bi
	nsabQgZaeH2JUaMVMm2cYlGJwdsKnM4h+Q3yH0ENlD+4qUJ60MNPRkSVC4kEZVvcwIWRyxZBqFt
	klJ89J16Mrnph7ZRdjbLxTyOuKfJhAYSo41w9A+x1
X-Received: by 2002:a17:90a:e7cc:b0:39d:f08e:e6e7 with SMTP id 98e67ed59e1d1-3b8e03f782emr789401a91.9.1797063996926;
        Sat, 12 Dec 2026 00:26:36 -0800 (PST)
Received: from arch.localdomain (ec2-18-162-110-22.ap-east-1.compute.amazonaws.com. [18.162.110.22])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc3cabc9sm4125160a91.2.2026.12.12.00.26.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 00:26:36 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH v5 0/3] arm64: dts: rockchip: Add Meibeike BeikeYun P1 support
Date: Sat, 12 Dec 2026 16:26:26 +0800
Message-ID: <20261212082629.81478-1-jerrysteve1101@gmail.com>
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

This series adds support for the BeikeYun P1, an RK3328 based set-top
box from Shenzhen Meibeike Technology Co., Ltd.

The first two patches add the Meibeike vendor prefix and the board
compatible string, the last one adds a device tree based on unifreq's
out-of-tree Linux v6.18 tree, reworked to follow mainline bindings and
conventions.

Changes in v5:
- Drop the snps,aal and snps,pbl properties from gmac2io.
Link to v4: https://lore.kernel.org/linux-rockchip/20261209142015.722249-1-jerrysteve1101@gmail.com/

Changes in v4:
- Fix the Acked-by tag of the vendor-prefix patch.
Link to v3: https://lore.kernel.org/linux-rockchip/20261207124838.434594-1-jerrysteve1101@gmail.com/

Changes in v3:
- Use generic node names for the vdd_arm and vdd_logic regulators.
Link to v2: https://lore.kernel.org/linux-rockchip/20261206034545.183825-1-jerrysteve1101@gmail.com/

Changes in v2:
- Add the new DTB to the Rockchip Makefile.
- Add the ethernet0 alias and drop the redundant serial2 alias.
- Use generic node names for the fixed clock and fixed regulators.
- Add vin-supply for vccio_1v8 and vccio_3v3.
- Drop regulator-ramp-delay from vdd_arm and vdd_logic, their settling
  times are already described by regulator-settling-time-up-us.
- Add compatible = "ethernet-phy-id001c.c916" to the PHY node.
Link to v1: https://lore.kernel.org/linux-rockchip/20261205121507.52434-1-jerrysteve1101@gmail.com/

Jun Yan (3):
  dt-bindings: vendor-prefixes: Add Meibeike
  dt-bindings: arm: rockchip: Add Meibeike BeikeYun P1
  arm64: dts: rockchip: rk3328: Add Meibeike BeikeYun P1

 .../devicetree/bindings/arm/rockchip.yaml     |   5 +
 .../devicetree/bindings/vendor-prefixes.yaml  |   2 +
 arch/arm64/boot/dts/rockchip/Makefile         |   1 +
 .../boot/dts/rockchip/rk3328-beikeyun-p1.dts  | 256 ++++++++++++++++++
 4 files changed, 264 insertions(+)
 create mode 100644 arch/arm64/boot/dts/rockchip/rk3328-beikeyun-p1.dts

