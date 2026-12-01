Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796124162;
	b=qHs7Mg742eNn6VhyUEEf+dFWebdCUadv1lsiqPOJX55B7POgrnfFF12NTJGcOOFgbM0n
	 xMikodFb3AqB0gNJ4By14P4wTP4fxL8Aq0duHCsUXbDDFQV0fjuy/5s87WDCaiUhO69C8
	 ZZt0Yx61h60oZUQnQBLc+G55idbXCap+/Dx64vhL6NZjQ684y5rsA7v4sEfC7HKjWWHGI
	 NykYuRg01oEjLuhezRD9o/D45vTSJfCWCaJolDz7zDT06V8pu7WF0O77EKB/tMWHVuwNR
	 EGrtCqpFtm6X/UlEe3LXv3srTXOgWUBsEU48Wi44zS1hJPWldbljmL/bJU3Pv3gIPUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796124162;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZddXJh8IpQBI1Yg9iKryYdhcMvkQ8/LMmzqtfPkHe9A=;
	b=Nlzxlj/cbC3cYNKlpCFjGhlQJe/W+qCxAQL53Z3uxklN9JcD94tiwVT55jM46v1isM/H
	 QnvLAHz6lvOVP2nE/nRkA2s/dkuC1eheA5tGxxILzKToUOjeXJF0gE3sW1sxDeC8YaEBc
	 HCk4Vsgno1YJuaRzlTdQ7Ca70fv+xZ3iq/2xFKQj/ZiMiu0KCZby8Yvp4h11CgnZ4eWVr
	 7KbD8Aw7KJAXjHWharSuF0titb1P044mAYJu/nsVeNigC4Li+QNdspXCJ45z71aNDSGDp
	 9d5r+QyxH1DoIp4tUnE4hhPpz2sgS91wEHCXtskh0Pp70USCXbY2VycUfvermagXjJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CBbdO8sa;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32EDC606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 11:22:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32EDC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CBbdO8sa
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so119818785e9.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 03:22:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796124161; x=1796728961; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZddXJh8IpQBI1Yg9iKryYdhcMvkQ8/LMmzqtfPkHe9A=;
        b=CBbdO8saE5EzEFAAOtzdqXgjRE1aX4VzVPX+HOmSVUAuQCJSSo9ua4y7OKxhUz/fjF
         6M3OJsG+mJoeSJKbmHexOiMUtV6AirwCSVGeNm66pwbNdWowWxqlQTjWlvhNEWD1f5A3
         3Cx8003tHTIb3mz1Tgdh09iBuiOrTsFJGXGCMwxAU1c3EFpGo+Yl9gNvHNKRC8ewdT+1
         41HrQ07a2Ryy0CLvpbbWTaoaWnL/cGQjC9UGQYFydNiOnQnvatrHbP12EwFlBUYlmsdo
         nID+00/KWJeHpAE9fDwQ2DJ9zdMgKEKdiE6PJcq29x3Vy9R32R/9JoCCTT2lYQqLrB/1
         2CAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796124161; x=1796728961;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZddXJh8IpQBI1Yg9iKryYdhcMvkQ8/LMmzqtfPkHe9A=;
        b=ZbyLlTB0zAWfTiETbpgdN8WKtepf8eFVFZBVxuS96rezbCU45/tH3PzDDHfs0GKT6L
         JZmt9SkOmqS9XUI95e/67cLZI6ACXaIzNuzzR8tCuEZ3NVE5t1TJZreFelpTkLt8bY/Y
         kHzthStbb+Xp5PW1OswknP8ATPrr62Zs2vXwgPtAB3b82Kwn7BogWpDzERJH+eKR71J4
         cDGBN63vXB+SLLCLA6qm1MFUs7tkdT3gZZzP9mOJqwqXj0Rr+ZEJsMcM2W/XZHjMty64
         a4uCFbCr4HC5npuanCaMdLC8DtURNuNU7G5kHcUyyC+Q1qQsy4li0F4El0jyQjavmiff
         1rMw==
X-Forwarded-Encrypted: i=1; AL+hErG4YbiehHoDagqK7Q8H8kzhqjnAPjz4qvYjoCvNuHpNgXB7ClMmJhjYXh7+ZqjCfugDAeQSRA9tLak0plg=@vger.kernel.org
X-Gm-Message-State: APuU4Z9TO1HLQRi5W9uOw7QixW9PB0eZnKUdgOTBsGjn5947/1ZoPdoA
	geQwhW07QFgcoom5uifIrNUky7UcL6wkDcrXuH8JPgTMs1hhbePKES+v
X-Gm-Gg: AZFdTZe3biGFbGi13CR+LeCdB2+huZuBfh1VktOnRglyfkJap/UcZSfj8BywO3OWM2L
	0pkgYBGfEdr73ZUb0KV+riUD3TZou0mSlgzgtIvLdNnfOJC7boOnuyc10ttz+6d7QG6KPS7qwME
	QaYUsXvYAXCoJp/wOAHP7MebQgtha0/hYG7ZBIFiTBIomMOIDLcSih1DxvlLv2le1PQ8hBnt5qg
	PNWBjCimyZ1959owXS3KCEu8rEGOKbZrlOT7k0xHOd2ZAbfRJXNAmmQS6t2eRUHNIE/GtQdaHC8
	LWXgaWXzn65vwDLzpCMqoEqKbv9RZIllyGF6SyNRs8bN3LabZBDY+XK/s2DT1HkK2JLNFffYC33
	19GORIVpY0sSXwZxq4giOXtya0Rww96knqcn9pEoXKWFoP1ihIZljKmp8HHBPmAfQhO/BF1OpFL
	UkZJTZIsKP752BKdnziS8Z/ls3on+EfsPQJT6BE1IhFNzWBG8bRxgK21vFaLg4wxzgikjF6FZbQ
	Tlp0uqRERzstITT+xUEl6Q+j4DvAcx8l0S2ZEm7S5l4vCIK59U0TPNNVr4xUbTIio/ewqoabBws
	SqYrmgYFwP6ozb6vGBAzMSOZ86Fzom50ZkczSyoFlRsaaY4=
X-Received: by 2002:a05:600c:45d4:b0:4a2:84c:52f3 with SMTP id 5b1f17b1804b1-4bb8880988cmr755579455e9.6.1796124160587;
        Tue, 01 Dec 2026 03:22:40 -0800 (PST)
Received: from localhost.localdomain ([2a04:ee41:4:b2de:1ac0:4dff:fe0f:3782])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbc98e876asm110261205e9.7.2026.12.01.03.22.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:22:40 -0800 (PST)
From: Anton Protopopov <a.s.protopopov@gmail.com>
To: Vignesh Raghavendra <vigneshr@ti.com>,
	Siddharth Vadapalli <s-vadapalli@ti.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Rob Herring <robh@kernel.org>,
	Aksh Garg <a-garg7@ti.com>,
	linux-pci@vger.kernel.org,
	linux-omap@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Cc: Anton Protopopov <a.s.protopopov@gmail.com>
Subject: [PATCH v2 1/2] PCI: j721e: Check the error of the ACSPCIE syscon lookup
Date: Tue,  1 Dec 2026 11:34:23 +0000
Message-ID: <20261201113427.342670-1-a.s.protopopov@gmail.com>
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

The syscon_regmap_lookup_by_phandle_optional() function returns NULL
only when the property is missing (-ENODEV). On other errors it
returns an error pointer. The j721e_pcie_ctrl_init() function checks
only for NULL and passes an error pointer to j721e_enable_acspcie_refclk(),
which uses it as a regmap. This leads to an oops.

The lookup may fail with a correct device tree too: it returns
-EPROBE_DEFER when the hwspinlock of the syscon or the driver which
registers its regmap is not probed yet. Propagate the error, so that
the probe is retried.

Fixes: 82c4be4168e2 ("PCI: j721e: Enable ACSPCIE Refclk if "ti,syscon-acspcie-proxy-ctrl" exists")
Reviewed-by: Aksh Garg <a-garg7@ti.com>
Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>
---
v1 -> v2:
- Drop "Properly" from the subject
- Say that the error pointer leads to an oops and that the lookup
  may return -EPROBE_DEFER

v1: https://lore.kernel.org/linux-pci/20261127101915.1348807-1-a.s.protopopov@gmail.com/

 drivers/pci/controller/cadence/pci-j721e.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/pci/controller/cadence/pci-j721e.c b/drivers/pci/controller/cadence/pci-j721e.c
index 822602836b12..fdae51e368e0 100644
--- a/drivers/pci/controller/cadence/pci-j721e.c
+++ b/drivers/pci/controller/cadence/pci-j721e.c
@@ -334,6 +334,8 @@ static int j721e_pcie_ctrl_init(struct j721e_pcie *pcie)
 						"ti,syscon-acspcie-proxy-ctrl");
 	if (!syscon)
 		return 0;
+	if (IS_ERR(syscon))
+		return PTR_ERR(syscon);
 
 	return j721e_enable_acspcie_refclk(pcie, syscon);
 }
