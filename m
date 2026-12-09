Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844371;
	b=tZwusUjOVfOc5sIWt49oKDLlWQJh6fuMadVQkif+Btfs8u4RXyW/j14KeR/U+Fipeyzj
	 0yBlWCgOHEtly0NYNm5p+6KZf5zXfD4aPi5TAn1bjcAqN/DkQGA5pA+zte3lXF8wYXdfa
	 o20IaHP8B1wkvsFiovc1m9DYXyhqFC2lETFyyNAT6I04M63AD4OsUlsNH8OU4S+8xSiKC
	 z7UFBmVTkWI/OVccbzQuiKqJjkr7uCH5MeW+yIZsqCCy+ICNp2wQjfQ+lrrNQPPOhoz5Z
	 WQzuzQnflRiePe2GyKaHxflH5p+eT6BG/9854KipIZ9abPnmCk9lEgc8Y7N+KYmu/hQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844371;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=rwgHxNs2yP60G0EKECWYS1069SpfPPOwXB9PytKF3Cs=;
	b=2oIwVk2riHxJx/fTFRf8tgmfDx9Vjeg8JEoicdup0cQ7N+lH18gEqLR8fNp7RAY1XVOK
	 Ogr53CAEdJbkXxyzYPVWxxrvbhTO/0hsJ6qbx/wayinsfaY+m6LKWGN0Kws+u0PgN+R6C
	 MYrMW2Q8jqyQ7wAU9v2Vps76t9K2qrm7y0zhr0tvdY50ONh8pyKeZtla5BzRJjVOvbBRt
	 ewJfEO89nNProcUrD9fTsNlTurCQFWPcE7YtCUxq0/nV/wW2ZCv9iaS9Ja4e5S/RjePGP
	 6ycdZtmTwEyaNUGY252sGmlXAZKVvCs/ra4D8ITD/ckUfFo/HZQRlmTeg3pry+q5s6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YSUunPQp;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=aZKxyFzM;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48925606A68B
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 19:26:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48925606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YSUunPQp;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=aZKxyFzM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796844371;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=rwgHxNs2yP60G0EKECWYS1069SpfPPOwXB9PytKF3Cs=;
	b=YSUunPQpt9ch+KFZ5DBMvOiw8ivpGGPbxteE0riXmVRwSJXmdoIVB4v5U4COtmBb6x+sMp
	D60ELSsJf5iEC7oGuadSzoUhJ2JYBQwVBgW84f5eWEFzo2DgG6gRlJ1+VnFgwCX9O7GwII
	DfmpBTEI+b7hsymc0oVdWaIzTo1J8uE=
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-574-0cju5SgrNGu-mNkF7ptOXw-1; Wed, 9 Dec 2026 19:26:07 +0000
X-MC-Unique: 0cju5SgrNGu-mNkF7ptOXw-1
X-Mimecast-MFC-AGG-ID: 0cju5SgrNGu-mNkF7ptOXw_1796844367
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9495a1f5e47so241925685a.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 11:26:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796844366; x=1797449166; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rwgHxNs2yP60G0EKECWYS1069SpfPPOwXB9PytKF3Cs=;
        b=aZKxyFzM/OkVnrTsvfWZjGAwwpWXH1GSmmT8hL3DhiLWLDqjfbrrWW/OyJ0b34IyBm
         L58C2iA/JW8AcK19eRgorbmvsGmJ6VVEW/8uXzJiycG6kaqxNZNyVCbq3FZG/Oe1BIR1
         9rDaiYsf2fWC1pXCidupUcD8YIc9iFWPq/3grcpF2oH319inyqit3PE1yKdmx7TsTHQI
         P2VcXl17St/nBNfOPknFXb1FF8t0kCVSkygSValOKqBxE7Qhs1XLY6eY0XiRoQ2J6omW
         F/Mo2wRg820/zidQtx7VAwlHGMolIY568F3A6BUaJdeQdXFeBN4xALoxz0FDRmxhUQOP
         6oYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844366; x=1797449166;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rwgHxNs2yP60G0EKECWYS1069SpfPPOwXB9PytKF3Cs=;
        b=TlEmMsc278KyF2+JI/2KT2HmC7pgSqNy+T0ECVGlpzITd3lcrph+yeI70g+Kn+arcE
         sbFJELJJYDpBwjHaq96D/Rhg9PIU+yHHiNWy7/qcWdiLBtZ7WP94ngSRiFi1HqknbKGN
         Woy/6ke0Tvl1PgY1ZPV4jNt5NRZuQOmwZ7FicTHRzFGX+xthhrAseSyF/EbMfw4WSmHG
         yAzkKA8bgrjJ9j8zAycm+5bbVWyUBoOrca9i8cnky1e5pH7PNBF73hZmtIQojC2xttmz
         nGcG0Sb/VJo84KpCVQCXPMY9cZ/Cm7jGvCYoO8Ue8QfnpbUciuXyPCf0bXYTN55Yd+WU
         bNnQ==
X-Forwarded-Encrypted: i=1; AL+hErH2B65MyR4Z9edxNB5syjz8ai60ZDjhdu3FhEva2cTNDeX9VlDmLT/jXPZHZb7Nm4B/UhkyBLN22pb/kRA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9UgcWs9bR7DXd+LdENiSzoVGQgNqMj4e4BmTQfBHXuDHZvP6zM
	/Cg9uSu3etUjk+HmzNjhxpLOdvNaq799nD8Yk9372DGPcmR6Rx0zAfpx41CpD5o4rFSQJujJDId
	44nhupMwW+uZRLyopoppO+9wb/DiLX1oQ0syszoI/hzaMU1q5IdM9exkQgWIuz8pjSA==
X-Gm-Gg: AZFdTZeLSWeVXbg3a1C4R8iY1WiF33N0h6GQegH+XCXrLJh7g1TRux51NnwiPaEdET4
	AMc0BOfF/PVjA5eHwpUFrIOOreEN2hKIlfeil8kKF1b0CYCIxxjHXQ8nCcti2LfIZUoYWn9CeM+
	5Prr23q8Ex+GspZaJYo1gw1XjkiJvzL0y9YAdCZ9xBdyOxowol9iiH3nWtFvWBgM2HJ2ztrq1+o
	rR7jfXViO9tiIYdW3uZV9pK5OKxWFDCxUiEPyd1DVpzNtXBespvwnyZ89UHx5MiW8X04UUxBaDc
	w8sfPI0L+h17wUGvGTPznrnzvS9MWZho2ixi/4q3UmWdmt2+YJ0NXIcIMKuwpQwL6ds9zRwNaIm
	XE8UO6QOAorLJn6CtoKVV+7jkvmi2rsl3zbJd/AG11bWNisIaza2f4yzxwIsY9oaQz+fZwNtkWs
	VWE6kaMHmhCc8ov/rjUQ==
X-Received: by 2002:a05:620a:29d4:b0:949:6fd4:354f with SMTP id af79cd13be357-94ac2f2fd88mr709481685a.18.1796844366570;
        Wed, 09 Dec 2026 11:26:06 -0800 (PST)
X-Received: by 2002:a05:620a:29d4:b0:949:6fd4:354f with SMTP id af79cd13be357-94ac2f2fd88mr709475785a.18.1796844365949;
        Wed, 09 Dec 2026 11:26:05 -0800 (PST)
Received: from jberring-thinkpadx1carbongen13.redhat.corp ([2600:1700:f361:20bf:7f3b:b380:d0a3:dad4])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac4331d07sm251683185a.6.2026.12.09.11.26.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:26:05 -0800 (PST)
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
Subject: [PATCH v2 1/2] riscv: dts: spacemit: k3-com260-ifx: Enable PCIe
Date: Wed,  9 Dec 2026 14:24:07 -0500
Message-ID: <20261209192408.2214327-2-jberring@redhat.com>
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

K3 CoM260 Dev Kit uses PCIe for three M.2 slots:

- M.2 M-key 2280: PCIe 3.0 x4 (pcie0_rc)
- M.2 M-key 2230: PCIe 3.0 x1+1 (pcie3_rc)
- M.2 E-key 2230: PCIe 3.0 x1 (pcie4_rc)

The M.2 M-key 2230 slot is connected to two PCIe lanes, with lane 0
on combo phy 4 and lane 1 on combo phy 3. The K3 combo phy cannot be
configured to use these as one PCIe 3.0 x2 device; treat this slot as x1
only instead.

Signed-off-by: Jennifer Berringer <jberring@redhat.com>
---
 .../riscv/boot/dts/spacemit/k3-com260-ifx.dts | 45 +++++++++++++++++++
 arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi  | 33 ++++++++++++++
 2 files changed, 78 insertions(+)

diff --git a/arch/riscv/boot/dts/spacemit/k3-com260-ifx.dts b/arch/riscv/boot/dts/spacemit/k3-com260-ifx.dts
index c5c5e6d449186..4cb7dfdcf7acd 100644
--- a/arch/riscv/boot/dts/spacemit/k3-com260-ifx.dts
+++ b/arch/riscv/boot/dts/spacemit/k3-com260-ifx.dts
@@ -21,6 +21,14 @@ chosen {
 		stdout-path = "serial0:115200n8";
 	};
 
+	reg_sys_3v3: regulator-sys-3v3 {
+		compatible = "regulator-fixed";
+		regulator-name = "SYS_VDD3V3";
+		regulator-min-microvolt = <3300000>;
+		regulator-max-microvolt = <3300000>;
+		regulator-always-on;
+	};
+
 	reg_hub_5v: regulator-usb3-hub-5v {
 		compatible = "regulator-fixed";
 		regulator-name = "USB30_HUB";
@@ -76,6 +84,43 @@ eeprom@50 {
 	};
 };
 
+&pcie0_rc {
+	pinctrl-names = "default";
+	pinctrl-0 = <&pcie0_1_cfg>;
+	num-lanes = <4>;
+	status = "okay";
+
+	pcie@0 {
+		vpcie3v3-supply = <&reg_sys_3v3>;
+		phys = <&combophy 0 PHY_TYPE_PCIE>,
+		       <&combophy 1 PHY_TYPE_PCIE>;
+	};
+};
+
+&pcie3_rc {
+	pinctrl-names = "default";
+	pinctrl-0 = <&pcie3_0_cfg>;
+	num-lanes = <1>;
+	status = "okay";
+
+	pcie@0 {
+		vpcie3v3-supply = <&reg_sys_3v3>;
+		phys = <&combophy 4 PHY_TYPE_PCIE>;
+	};
+};
+
+&pcie4_rc {
+	pinctrl-names = "default";
+	pinctrl-0 = <&pcie4_1_cfg>;
+	num-lanes = <1>;
+	status = "okay";
+
+	pcie@0 {
+		vpcie3v3-supply = <&reg_sys_3v3>;
+		phys = <&combophy 5 PHY_TYPE_PCIE>;
+	};
+};
+
 &usb2_host {
 	status = "okay";
 };
diff --git a/arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi b/arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi
index cb4f4f4e33aff..5289b402487a5 100644
--- a/arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi
+++ b/arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi
@@ -788,4 +788,37 @@ mmc1-uhs-clk-pins {
 			power-source = <1800>;
 		};
 	};
+
+	pcie0_1_cfg: pcie0-1-cfg {
+		pcie0-0-pins {
+			pinmux = <K3_PADCONF(79, 5)>,   /* pcie0 perst */
+				 <K3_PADCONF(81, 5)>;	/* pcie0 clkreq */
+
+			bias-pull-up = <1>;
+			drive-strength = <38>;
+			power-source = <3300>;
+		};
+	};
+
+	pcie3_0_cfg: pcie3-0-cfg {
+		pcie3-0-pins {
+			pinmux = <K3_PADCONF(3, 4)>,	/* pcie3 perst */
+				 <K3_PADCONF(5, 4)>;	/* pcie3 clkreq */
+
+			bias-pull-up = <1>;
+			drive-strength = <38>;
+			power-source = <3300>;
+		};
+	};
+
+	pcie4_1_cfg: pcie4-1-cfg {
+		pcie4-0-pins {
+			pinmux = <K3_PADCONF(76, 5)>,	/* pcie4 perst */
+				 <K3_PADCONF(78, 5)>;	/* pcie4 clkreq */
+
+			bias-pull-up = <1>;
+			drive-strength = <38>;
+			power-source = <3300>;
+		};
+	};
 };
-- 
2.56.0

