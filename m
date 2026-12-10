Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=82.195.75.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796907048;
	b=WpaK+mWf42sykm47qcaAYLS0eEe8oVE9EnK13Zn280y6au6r9EtLmPeIUYjjNA3SwSJ+
	 twDK0sqemLcOSP6XlsVTgrtKQ7JCAWYzoudLqsNdcFWK3iH7B0esySBNnj5VYamO4MS5m
	 BLWxHeFzQtVrLtQ/bji1kyyR0EpQHE3bP0MvFuCIwwhXlpgb48dJs/ZL6fYgL3cTRODAh
	 7RqgZ+MY/cA5wLjgCkwDqVCQSXpuNByLg92S8XmBf3VBN/03QhEkVfVslFk1BoemgwaLB
	 fPYSqXQM9gku98I9RGut+9/IfSpJCXT+UJa3H6MGXqivuMZou4JbHSimUji9RubXUzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796907048;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Debian-User;
	bh=o+tZXUQrEib7UWGYFJNMp7YT8+cW6ExZbiP7qZlfdSM=;
	b=VoChEpFOScQPR25ep6z56X54ugv5uP/+dUQt7Ng7QEeOrcBH5yoMiU8lfas7TuSOzYgw
	 DEfh5w2qc8YJsXmSJSLVOaumvT3ypBBy7CRsZ86b2K39fzvBLFKDxnpDAB+yojVjsBMjn
	 H9M3dGPJtDZ4uOCjTircfctXo9N9kcM4uAOCtZ2Owsx/zbZR/FR91ivys0vyYgVE9ZNCA
	 QDW2NOEzpN+u76+4MWmjCgYfvbTIAOoc5LNoS7tbxUM4DY9u9BciRRCUE2216cNS7JZBZ
	 L45kZL48XoFftOrmHcrZAXZsgvZ5M3pU8T1pMQTG5L7CNHlbxHAOIb2CJEA5jUycX3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=debian.org;
	spf=pass smtp.mailfrom=debian.org;
	dkim=pass header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=YdTLWzJU;
	arc=none smtp.remote-ip=82.195.75.108
Received: from stravinsky.debian.org (stravinsky.debian.org [82.195.75.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FA1C606A31D;
	Thu, 10 Dec 2026 12:50:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FA1C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=debian.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=YdTLWzJU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=o+tZXUQrEib7UWGYFJNMp7YT8+cW6ExZbiP7qZlfdSM=; b=YdTLWzJUfz41afiKr1n1ZcZW4j
	ghtLVFt4J0BXOHYpvtUJ2BBd0xVqBmBdaOUNe7HMmu0X4ePAwxrdsIpdC/RZf/LOJp30L6Of3Mx4Z
	98Yly//xCAkJwLLfsKtClGC/yI3rE9SZmOTW8nxbzTkU19YKVPbME+oxF4PgnkFmP58m5PqSvohTa
	pBgQmrw7nGrnMsnJIkv0BT3zqondHv/KQ7Ur4XJ22e7O6bcjCWReS0I6eNrNIaiaRrOX2XbHIqe+A
	I6V/tvqTUiFteJP6axpxfC/Y7XjnPthJSE1u3LEJEK7IYTX+rfs/6P2BvWwQlSPZeomIOnfcI/gWz
	FyE8m5fw==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <emfox@debian.org>)
	id 1xbdbg-000Xdq-0J;
	Thu, 10 Dec 2026 12:50:44 +0000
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
Subject: [PATCH 4/4] arm64: dts: mstar: add the FFALCON 65S535D Pro
Date: Thu, 10 Dec 2026 20:50:00 +0800
Message-ID: <20261210125000.7-5-emfox@debian.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261210125000.7-1-emfox@debian.org>
References: <20261210125000.7-1-emfox@debian.org>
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
 .../dts/mstar/m7642-ffalcon-65s535d-pro.dts   | 45 +++++++++++++++++++
 2 files changed, 46 insertions(+)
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
index 000000000000..866d9db24c33
--- /dev/null
+++ b/arch/arm64/boot/dts/mstar/m7642-ffalcon-65s535d-pro.dts
@@ -0,0 +1,45 @@
+// SPDX-License-Identifier: (GPL-2.0+ OR MIT)
+/*
+ * FFALCON 65S535D Pro, a 4K television built on the MStar m7642.
+ *
+ * The bootloader does not pass a memory description, and the three windows are
+ * discontiguous, so they are spelled out here.  They match the vendor command
+ * line: total_memory=3G LX_MEM=0x21600000, LX_MEM2=0x54400000,0x49600000 and
+ * LX_MEM3=0x180000000,0x40000000.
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
