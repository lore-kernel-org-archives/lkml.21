Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796114331;
	b=3nf7btIFqdkDzQRR0h5Z50mVk9RgeLI2Eo7xijRbT/9LViIglVUje8p9MZMcV8D07Ti+
	 MdBXIozMzTRJ8cGwz7QjnHWeIPQzDQEiUNRZ6tNEdNqLm9mFQ00iKE3TtmaetjvLWRu7G
	 avPFa5j2Pbe+Yxw43YKhqdtJlkTjFWyVB4EE6wpyIn3HpSq44n9vFwd2bqfTmX/B4Ft5+
	 Oo/JTxYWU+eDUuKyx2/QCrbhTublGO7KUPRQVjTbUeHxGBTLFrZaoegBiw/KtYIeVw/Mk
	 FAzwdyUKAx+DQZd2JcsqmvEq2SuaJg1fCFnBFcObLl4LKPYToZ8Bo3lIj2IwRvYd5vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114331;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/UrgNqU/UaI3X8NKDMAtbVjUT4MQwtDcwfQPWErCG00=;
	b=ZCVkSX1/HIZkOnXExG7iztONB9gxu6mqmOCPQKQNPpsR6amiXIAhgJLnVF1n6lX30uKM
	 pd+EuurRPJBpdDBjnktd3Z/lIUCbYGcY5Daau7x/p2IZaKYMfWiTcDMFPNAYZXBCTsEvh
	 vFl/Lf1JdoHdO14aOxHwrAAd11gW9WZN0DHSqdb3XN2+8gh970ykxFoBbzOu9jj5vL5Ke
	 zHLnslk52gsy4aL7KmFH++OI6VQEIPustSTacMQ84ZbZy2Pu6LK9C/G/+Fbi58oWTUJ+V
	 kbuoWX0zlnjJLe4cRaEXk0syzNkqQnHrGFahpGo+zf/FYIwgKsl3+SuLeWci5IJb3XA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zHYjU4Ao;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52C1F606A329
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 08:38:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52C1F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zHYjU4Ao
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bba5e17728so53558055e9.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 00:38:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796114330; x=1796719130; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/UrgNqU/UaI3X8NKDMAtbVjUT4MQwtDcwfQPWErCG00=;
        b=zHYjU4Aomms/Hjdo2dkI2Enx/bPlQlzfVOVqaWCKc+EqvuzubdSFg8OIGL2EZ8sQdv
         BUbco89PxdDmHhqLRzj2xfOU6AZyg9mpa8avI3XmM6y4EHTtw+xk2IZX+W9iSJh+V+Fd
         i5zSjbf8l1mv2wMZmdZ2rlCiq397ofdTrmNlmRSF29L7hL7Y4ga9S50iS1p+5LJtsGP0
         jjH6XDJIp2xAXSRifq1Fj0/OE3zA8oYP/KpLxcKWtweAYuz1qt9CiFCoP5Uqm3BIikwE
         xlBIh3y7wRkKaSvlxoclLPkhHYu37fWoo6pLPmHJuiTPKxcnXuCsERcy3efeWfV0tZIG
         5vgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796114330; x=1796719130;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/UrgNqU/UaI3X8NKDMAtbVjUT4MQwtDcwfQPWErCG00=;
        b=jFlC/FdjM/bgzYtDnyzxoaaGow7qx1j/3eh+CC7i2+pmJ2L+CHKyAbu9qXxS6rpWRL
         H//IKshTILDMDzi+9ShWyJsIbaZ2bzGXlYCCHP9GrabqljrjTjiZ+XseM54E53DfRlvz
         /ynKeogFxndB/AlcSAyXlHofGujf3X/HdAfo5wAqXuAqyCFLBbe7Uqy6486t2kXY6r5c
         EY7WoZPj0wFXVvqPvl/ns1Rgv8XMWDmgsl7oCOvLuDfvg9Vo5+4JyMS+n6fpyZj6FlXn
         Rvrfglx20Q4TPWgqbmSyKTaGjeyUdtnulmyX2bV+3mUzi3TdLg4OcC3YF+OumwDO5R8i
         1aPg==
X-Forwarded-Encrypted: i=1; AL+hErG3RN1JeKrpO3WYXa4fLTGkKMRMRTQD0EEMPOgMz/0l1baxmuv4yuRa6MEzZT9x+D8VW7RO7H6VkMZU6tk=@vger.kernel.org
X-Gm-Message-State: APuU4Z9JBSUBOlLUKtkswCtJcjDJRjl/ErKs6E1RmWOb4F/OJwAh5Jad
	+MMijpBJqFleKpJiJjqrK/ouKE5phm0rtH69GBbcHaisakqkJLMmqOuc
X-Gm-Gg: AZFdTZeQtPfwe2/K3ESefc7kNsAhih55zDNBB9+mHy5eMeMQEH5NDn4tekiV8f3Epgd
	WtlqjJfqQ30KPenO7qJP+8V9iEb0FNMeLOaOnPN228gS/eg+jibMvi2tYUsyR8w/ekiTWvFCihv
	QFacHbptgiyqzO3F2iXWhrQSI/eQFfbfEm70aIGwWY3PHICwqyvkz55LIeuNS8FlDBupjUw/cn8
	b1d79rrbDvRNHQ96lPM8veNhoKGzMLPwembvMbjyJwBXvqaBU4KTJmeGqJVA/1OcYFm8wGWc7J3
	7aMZVzsvXdMrGX0LX+Y3ov6bnkp6Sy1EXxG7esY7reVtHQ8WRDwY4b8s0cVZnrKUKokRpXcmJ1J
	LsbGdPby4F6jdKhJc3FeUdXjP0+HzX6VqwUjBkPINq+zRNOc9QC4nVT9iiJ90KlPfbScLcQLuUL
	T2VxSVt0szgami+k9om3JGuf2WFnW40mAiv+Jr7gsS5235TSevjj33NXLE3qAX+MrFbC7z2XnXR
	ACJN3nY2lBzDDqgQzxiPCZUn0xlBccpNMhoSBl5bodPZZOBSDx+UdNGQI2U894N/yx7ea6FCDG+
	MODsMQYYpLxrEChA8ikBm1kPuExarmRVrHh4KTtHlB7PNR6/THxsnfkxJe26hjbwCRy8ZpDbf48
	rZEqLtdNmIlqsurxlRybf2cUnW7e4OPG/munXpNM=
X-Received: by 2002:a05:600c:670b:b0:4a6:30c3:1114 with SMTP id 5b1f17b1804b1-4bb88922df3mr676084885e9.12.1796114329414;
        Tue, 01 Dec 2026 00:38:49 -0800 (PST)
Received: from vitor-21h1cto1ww.corp.toradex.com (248.201.173.83.static.wline.lns.sme.cust.swisscom.ch. [83.173.201.248])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884865b1sm1015999825e9.5.2026.12.01.00.38.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:38:48 -0800 (PST)
From: Vitor Soares <ivitro@gmail.com>
To: Francesco Dolcini <francesco.dolcini@toradex.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>
Cc: Vitor Soares <vitor.soares@toradex.com>,
	linux-bsp@toradex.com,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] arm64: dts: imx8mp-toradex-smarc: Add PCIe WAKE# GPIO
Date: Tue,  1 Dec 2026 08:38:38 +0000
Message-ID: <20261201083839.25423-2-ivitro@gmail.com>
X-Mailer: git-send-email 2.53.0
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

From: Vitor Soares <vitor.soares@toradex.com>

Add the wake-gpios property to the pcie0_port0 Root Port node,
describing the SMARC PCIE_WAKE# signal (S146) routed to GPIO4_IO00.
The pin is already muxed in pinctrl_pcie.

This allows the PCI core to use WAKE# as a wake-up source, so a PCIe
device can wake the system from suspend.

Signed-off-by: Vitor Soares <vitor.soares@toradex.com>
---
 arch/arm64/boot/dts/freescale/imx8mp-toradex-smarc.dtsi | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/arm64/boot/dts/freescale/imx8mp-toradex-smarc.dtsi b/arch/arm64/boot/dts/freescale/imx8mp-toradex-smarc.dtsi
index f3d21d788b85..46e2c164b56f 100644
--- a/arch/arm64/boot/dts/freescale/imx8mp-toradex-smarc.dtsi
+++ b/arch/arm64/boot/dts/freescale/imx8mp-toradex-smarc.dtsi
@@ -664,6 +664,10 @@ &pcie {
 	reset-gpios = <&gpio4 19 GPIO_ACTIVE_LOW>;
 };
 
+&pcie0_port0 {
+	wake-gpios = <&gpio4 0 GPIO_ACTIVE_LOW>;
+};
+
 &pcie_phy {
 	clocks = <&hsio_blk_ctrl>;
 	clock-names = "ref";
-- 
2.53.0

