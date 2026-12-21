Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=82.195.75.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797876075;
	b=p4U0zTXRFYA0Wiovq2oITMRr0/FcTGFXBe6mddnc6MsY1GySshAfIo5mJbNdoRyIDiqn
	 hIZK5+74C5tFGLDIQcZsq9gbRWAq1PrklYpNgIp9aqTlJq+SiDCACJulnsMvK0r7AbX8/
	 UuUm9m1ZvRdUEP81q1HpRhSxmyR7gd1RpnKkS5LIymWRBT0JaQ2vzMxb81w9V0rxjDY9B
	 X3l3mVjr8Yl/W0aJu+w+X4HpkjtbRVVjzN+oISChzWI6EsNHxh3AlmCsXes4hjgHFrgbo
	 1acEt6SW+msx3jNFOivkTfSc6VvHweHT0PVRJrCfEoK5Bm9fUp05XZzN+RjT7oJG+Rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797876075;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Debian-User;
	bh=avjVvrPSVGjFL+itLKc8TJmWBXa9Vux/jDoI3837Tw8=;
	b=cgm5HjKWS8adZYsYJnPwbitJFAX78qhx3AKFnnXfHcqjr+gr3xBlDIBsScnB3eQbvdz1
	 OKMhTMJAVDk5QzkLv5EW72A/BAed5bP7WXXtC5GJ6vQgrpjsVY9Tk2iCinNYR3zAl86Wr
	 KjERHBuavZ9L/VqgR09K/OhPWEGoBu+QP6iD4L539ImiJsYA/SoS1S4OUvY4mZb41QU+O
	 Tj8s0HvctZha/5xWOS6FxQangNUua1pyjSVlC45QvogLChC/OQN6hdTWQ25ZlJiJfKQ5Z
	 ISmxuq2WiTO0ufs7xSUsXDS7hVEnt5mxIftWvl1Amly1zlUZ/keoGnzkWPtrc2Mwuog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=debian.org;
	spf=pass smtp.mailfrom=debian.org;
	dkim=pass header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=jDDr6BeN;
	arc=none smtp.remote-ip=82.195.75.108
Received: from stravinsky.debian.org (stravinsky.debian.org [82.195.75.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52D14606A687;
	Mon, 21 Dec 2026 18:01:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52D14606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=debian.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=jDDr6BeN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=avjVvrPSVGjFL+itLKc8TJmWBXa9Vux/jDoI3837Tw8=; b=jDDr6BeNvKGW29G5IyZpzstKp6
	iF1+gdlCzP+O/O8NfTe7A+64UQchm0QliCNBVWrRq4t4kYSry4j41KcOj2v+C/3P4S6HAU0b1QZGT
	gKCg3LMN/6ZfZWuNjo/0s4EKwpNL/vz6ySsCyHewyuT97ENvvxZsDMZPkESlwpNowPAaTTGwunTaO
	PtTTEy2H6PNnNp7eB7p1kZRptzOvba1EZUEhXwtPtrELz87oEg+02XYl8gormElORnI9ZV82kxJEO
	Y5n+Xap2brneTD7yqNHOV4pKgLtda37HriL8OzPSvai04oGbZgfBT3EdYPcGea+CcBJAI8r2SuQnM
	sWTxmd4Q==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <emfox@debian.org>)
	id 1xfhh9-000uXA-0s;
	Mon, 21 Dec 2026 18:01:11 +0000
From: Emfox Zhou <emfox@debian.org>
To: Daniel Palmer <daniel@thingy.jp>
Cc: Romain Perier <romain.perier@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 4/4] arm64: dts: mstar: add the FFALCON 65S535D Pro
Date: Tue, 22 Dec 2026 01:59:42 +0800
Message-ID: <20261221175942.4-5-emfox@debian.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261221175942.4-1-emfox@debian.org>
References: <20261221175942.4-1-emfox@debian.org>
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
X-Debian-User: emfox

A 65 inch 4K television from FFALCON, the TCL FFALCON brand, sold in
2022. The retail box names it TCL FFALCON He6.

The bootloader does not pass a memory description, and the three memory
windows are discontiguous, so they are listed here.

Signed-off-by: Emfox Zhou <emfox@debian.org>
---
 arch/arm64/boot/dts/mstar/Makefile            |  1 +
 .../dts/mstar/m7642-ffalcon-65s535d-pro.dts   | 46 +++++++++++++++++++
 2 files changed, 47 insertions(+)
 create mode 100644 arch/arm64/boot/dts/mstar/m7642-ffalcon-65s535d-pro.dts

diff --git a/arch/arm64/boot/dts/mstar/Makefile b/arch/arm64/boot/dts/mstar/Makefile
index f66554cd5c45..ecf49c66a45c 100644
--- a/arch/arm64/boot/dts/mstar/Makefile
+++ b/arch/arm64/boot/dts/mstar/Makefile
@@ -1 +1,2 @@
 # SPDX-License-Identifier: GPL-2.0
+dtb-$(CONFIG_ARCH_MSTAR) += m7642-ffalcon-65s535d-pro.dtb
diff --git a/arch/arm64/boot/dts/mstar/m7642-ffalcon-65s535d-pro.dts b/arch/arm64/boot/dts/mstar/m7642-ffalcon-65s535d-pro.dts
new file mode 100644
index 000000000000..89299d504250
--- /dev/null
+++ b/arch/arm64/boot/dts/mstar/m7642-ffalcon-65s535d-pro.dts
@@ -0,0 +1,46 @@
+// SPDX-License-Identifier: (GPL-2.0+ OR MIT)
+/*
+ * FFALCON 65S535D Pro, a 4K television built on the MStar m7642.
+ *
+ * The bootloader does not pass a memory description, and the three windows are
+ * discontiguous, so they are spelled out here.  The first window starts at
+ * 0x20200000 and is 0x21600000 bytes; the vendor command line gives that size
+ * as LX_MEM=0x21600000 (not a base), while LX_MEM2=0x54400000,0x49600000 and
+ * LX_MEM3=0x180000000,0x40000000 are the other two (base, size) windows.
+ */
+
+/dts-v1/;
+
+#include "m7642.dtsi"
+
+/ {
+	model = "FFALCON 65S535D Pro";
+	compatible = "ffalcon,65s535d-pro", "mstar,m7642";
+
+	aliases {
+		serial0 = &uart0;
+	};
+
+	chosen {
+		stdout-path = "serial0:115200n8";
+	};
+
+	memory@20200000 {
+		device_type = "memory";
+		reg = <0x0 0x20200000 0x0 0x21600000>;
+	};
+
+	memory@54400000 {
+		device_type = "memory";
+		reg = <0x0 0x54400000 0x0 0x49600000>;
+	};
+
+	memory@180000000 {
+		device_type = "memory";
+		reg = <0x1 0x80000000 0x0 0x40000000>;
+	};
+};
+
+&uart0 {
+	status = "okay";
+};
