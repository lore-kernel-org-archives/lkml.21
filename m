Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844371;
	b=HmSnx/IePx0BYFVqWwLCDlK6NO0Vtn6p4bxqSHpLgNugVkEWFh0VI/TjmIq79PrzSxKy
	 FkcljsUFARTuJRYWOaEr0s+O666BAOnP/BAFZk3c1mhxPkn5kvCJ/TZD8Zfd6q70KY/Vt
	 F6DHGgajSpLQ/j//AwvtkzhN/9MBQ0EZu/IBRoCmG+VPrxgkCBorm2WddTKrwq+3on8vr
	 bV0nim0q378LBlvm4ttagqSPSu53wQ9Qg15dojSmOQQM9DzpYUUH8sUU3g8C4407MVPIk
	 lrqFw9R82CNf2IaoHA+b+uia0cRy/cexaihd5IC/kaED1O/ASu816lPDYLgqE3GY/2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844371;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=IHpuEYhmnKWZ0ueBm6q9XgRlHxXD3V2U7AviUqK31YE=;
	b=apP7j+Algb3kOBnyTDVa4GkcapiD5EWziuMB9DhItI1ZHDJdrPA4MEvVdtcNkrpV5WXC
	 KtPInij2I9ZkAru8qmg2UQdJJyOXT1xfSYDC5Wt1R1TGnNbaGdtZc7kFYOasCN9wVbgLR
	 kgE+Yu1k1bDROPBgscinm7vyuLQxcioIbn2owHsQFi0djJOvheQnJeODHm/HCTXvnYusn
	 iPZG/158qwr1m15JoIEFREFtO5MJErAT8L2lzXCUNDdeqZyRlIcpnTDosr4PbFQp6c65x
	 J7z/YiMI7dSMuryylbeHXqSFYZXV3BpJ7xLCn+6cpB1mAtYQ+ZIQadd/gcsbBClb2gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FBAIMHXV;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ZbSwmXHO;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9498606A687
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 19:26:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9498606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FBAIMHXV;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ZbSwmXHO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796844370;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=IHpuEYhmnKWZ0ueBm6q9XgRlHxXD3V2U7AviUqK31YE=;
	b=FBAIMHXVSRBKetBHEyeEn3ihuPI0xTie/XopbFl/IbyDZskFtEo1ic+N9fcpPtiuiGHRQp
	hPxXb1+zZMHFpXdv2Y1C/vtfsCANlTpcBUOKMaX0QheHg23S61VLOJomW2Qb29Hj78uncq
	ygY/4jkB0uWJObYvjGDIyT5VBQne1z8=
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-556-IMzC1LXhPSCYDW6g9vmxOA-1; Wed, 9 Dec 2026 19:26:08 +0000
X-MC-Unique: IMzC1LXhPSCYDW6g9vmxOA-1
X-Mimecast-MFC-AGG-ID: IMzC1LXhPSCYDW6g9vmxOA_1796844368
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94a75bc3bf3so236684285a.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 11:26:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796844368; x=1797449168; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IHpuEYhmnKWZ0ueBm6q9XgRlHxXD3V2U7AviUqK31YE=;
        b=ZbSwmXHOIivwya1g018XkLBB2RHPI1nB+FMmpY7XbfKmhckgQTNsyxnCbo+t1HpvM5
         i0jQ0MWc4Jh0jZjYJVH1xcr2zQt5qqhP/FJH3bBS9q5E9MdygkYl5Plbdo8HdPFDCMXq
         QUnHvQit7zoax585/4eWpahBKWVthoa4ni/xlgSVJTNFOBaCTx5P7rvVKvm5mnJiShK6
         z5pw49GBKzZxn53C4T0fDxTGcR9DBKlZDB6mgBDP3AfYGPkbV2TRZ3/3kjK914z7SCz2
         h2rF+8hj9gXDbV7CN5UuI8Q919HsqPg+EWENqCMwXQwWKLNH5LaAkwzQu37Ds/kGDypt
         0R3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844368; x=1797449168;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IHpuEYhmnKWZ0ueBm6q9XgRlHxXD3V2U7AviUqK31YE=;
        b=eiZIGp0aJn7NADhJ0i2kvEHrjvNT1rJDkFc34V6LoakCvVqrAR7OvNWhSqK67zRWaF
         QjHhHIdzEtpFi8jlBYmFmOLGzNe1+eOdrR7DRUm6irsMGo/QlemKHVNC9BN1nrdwqlmR
         vAfxlE9jvKpBN/gPc8f9DGnCI8L5uHqImKDdVUXPhPN0rTV3EPQ4Lcv46gt/1d7/Lr5J
         PM3PAceCCFIDgQScjTXBIHiWgyXQNXjV+zFDI1vTSGlFcYoHHjI3Mms+ToaCh5oHVruQ
         /a2lybpBZ7ujZrKqDzU6Klk+Jdh1TQvmJI7f0fDMADlx6swTQHFRXwl2Yn55NEoq717Y
         bW6A==
X-Forwarded-Encrypted: i=1; AL+hErGtLNCGUTWP7FhuFXIHpm3en9QjR1Byg7OwjAhmwd7167noS1NzKlElUmwh4VsUfjy/a5IcQTpdsFBp2IA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+UdfqNQiptSidGqX1zjfqq4R4Qt4jdolNsj/C3knfNYx1UBMa2
	J15YKCNdJv3fIzBlvKcGFYwXaYElJ2FnAWKJcQ9rZ+lOWJ1GW8KXyiNee3o8BZtuclb4GmpuLmz
	TqW+v2VAdOqNK5opmsx8k3kNAed1ypcmri1cPIDhATrXtvYc6ixvejAZeIhlxIYw1FA==
X-Gm-Gg: AZFdTZdh4AAR8X1OseFw8mokmUAyuEbiPqc/7RixBujWMASYXKuNbqVzGyBj4CQwyWa
	0UdWXdKU7ENauFYm9csY0vnifBWRtsagJ4yGthUyeL1yBXQPBvt7Gxgxy1PKiXm5glucCTVuAVl
	JXOggS1tN03H4p4oXk9FMOm27lkNfOdF3LzKJejx/qI7tGuyZTqYRXthqkj+5m1vbXUj7dnRbEP
	Fk2LmaxmUjHr8HIauTzrBxqWCGXPWwGQYzbQcLP5n5eN+Cnz5V/5p38i/LQcqprar6Nqfgef5EH
	DrPC8wqw6eL39dbLtmSrr4WVvN9ELeSYIYbuO+2m8KjdSnqNzL0yOfu7OEiMBWu9Vq1ZQWs+N2H
	mgr90gCUXcgdkxKQHzm0kJVWUB7mfET4mt72KD96nAlTUuwT2dhqEseQe+Dp4UpnAr/i8T6I05x
	sT3IE44uvwHSiFhco7Ow==
X-Received: by 2002:a05:620a:440c:b0:949:73f3:840 with SMTP id af79cd13be357-94ac2f589fbmr675197185a.27.1796844367867;
        Wed, 09 Dec 2026 11:26:07 -0800 (PST)
X-Received: by 2002:a05:620a:440c:b0:949:73f3:840 with SMTP id af79cd13be357-94ac2f589fbmr675192285a.27.1796844367262;
        Wed, 09 Dec 2026 11:26:07 -0800 (PST)
Received: from jberring-thinkpadx1carbongen13.redhat.corp ([2600:1700:f361:20bf:7f3b:b380:d0a3:dad4])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac4331d07sm251683185a.6.2026.12.09.11.26.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:26:06 -0800 (PST)
From: Jennifer Berringer <jberring@redhat.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Yixun Lan <dlan@kernel.org>,
	Troy Mitchell <troy.mitchell@linux.spacemit.com>
Cc: devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Jennifer Berringer <jberring@redhat.com>
Subject: [PATCH v2 2/2] riscv: dts: spacemit: k3-com260-tq: Enable PCIe
Date: Wed,  9 Dec 2026 14:24:08 -0500
Message-ID: <20261209192408.2214327-3-jberring@redhat.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209192408.2214327-1-jberring@redhat.com>
References: <20261209192408.2214327-1-jberring@redhat.com>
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

Each module of the SpacemiT K3 Shelf cluster server has one M.2 M-Key
slot offering PCIe 3.0 x4. Enable it.

This system does not use the K3 combo phy for USB or any other PCIe
devices.

Signed-off-by: Jennifer Berringer <jberring@redhat.com>
---
 arch/riscv/boot/dts/spacemit/k3-com260-tq.dts | 27 +++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/arch/riscv/boot/dts/spacemit/k3-com260-tq.dts b/arch/riscv/boot/dts/spacemit/k3-com260-tq.dts
index 758347f30b3c5..e2c4fedee9b7c 100644
--- a/arch/riscv/boot/dts/spacemit/k3-com260-tq.dts
+++ b/arch/riscv/boot/dts/spacemit/k3-com260-tq.dts
@@ -17,6 +17,33 @@ aliases {
 	chosen {
 		stdout-path = "serial0:115200n8";
 	};
+
+	reg_pci_3v3: regulator-pci0-3v3 {
+		compatible = "regulator-fixed";
+		regulator-name = "PCI_VDD3V3";
+		regulator-min-microvolt = <3300000>;
+		regulator-max-microvolt = <3300000>;
+		gpio = <&gpio K3_GPIO(73) GPIO_ACTIVE_HIGH>;
+		enable-active-high;
+	};
+};
+
+&combophy {
+	spacemit,apmu = <&syscon_apmu 0x10>;
+	status = "okay";
+};
+
+&pcie0_rc {
+	pinctrl-names = "default";
+	pinctrl-0 = <&pcie0_1_cfg>;
+	num-lanes = <4>;
+	status = "okay";
+
+	pcie@0 {
+		vpcie3v3-supply = <&reg_pci_3v3>;
+		phys = <&combophy 0 PHY_TYPE_PCIE>,
+		       <&combophy 1 PHY_TYPE_PCIE>;
+	};
 };
 
 &phy1 {
-- 
2.56.0

