Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=82.195.75.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796715158;
	b=uajne/t8Hm7hQBgt4Vj1aNhbMIQ52kK3g+Av9cJYAjD/x2JBywdx51s66NmBM5dVIheC
	 5uU4SGFIfQOrc3pg6Bl6Oqi0dAKRtYszb8H6vlni0HKtAbIDiUAr78cF0eXrZh37hrF5B
	 Ma5pvu5+DYDGQ7AiXz+/K7oLTmKtNO0hIGq/sy33l3CThpH5CwXhkwxZOvi31rwi668xJ
	 ZK3d8btKc1zrI70da5mdMMhlt9JEteZ/yFaHe5A+xasyw7sMRc7JcKPd5eWloZ8HfYJ9J
	 dJQK/wvKF95sFXDbckYQCOjhW9a76zKShKSPhxRm7PTFGA6ps8LLsRje82iTb0LKFqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796715158;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Debian-User;
	bh=7aa9RsJcxroXT27lrg84EUld33+4xiZZ/oBDEC8xjSo=;
	b=1DTlrSoo5OuMSF3KV3cbV1ExcVqYWtHXB7K9IhJY/m7abxpFSpeuoXVZUKesoEa8jZ2q
	 ZLi6YBgwZcGM+pzg9PwqxB2+9a+iKui/bqYw+3Fo4+CXX0DS0LgJplybRog8jJDe9j3LF
	 yKBYuJZXYex0rJ91NcLz8CVjrEpKtnXZxtqQC01h82tXbXHjQNAD6NdeyCBHa4MWWmDB8
	 gddTN+aFm6QARMIrpTZnGjOiy6pvc6yB5XPiID4ciHmQ5zaUu6y1b1Cq1wJUYwcTSimco
	 CN2w4uOC0zk9XkrQS91Wkr8QmJ8wmfvDEYCdwGiiYwkPD4xFg6fQz6g8S4v+L6NW9Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=debian.org;
	spf=pass smtp.mailfrom=debian.org;
	dkim=pass header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=JzAjNtZY;
	arc=none smtp.remote-ip=82.195.75.108
Received: from stravinsky.debian.org (stravinsky.debian.org [82.195.75.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0B14606A31D;
	Tue,  8 Dec 2026 07:32:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0B14606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=debian.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=JzAjNtZY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=7aa9RsJcxroXT27lrg84EUld33+4xiZZ/oBDEC8xjSo=; b=JzAjNtZYCyx3HEGusTT4CyoPQ6
	8Hv6snW7zcZ3HuEs3fm5mYJ1ydj5yKssLuGSr9ty4DsVWzMLMB++a0RML3+ZizMJrB4L9JFpkNyU9
	CFEJ4Kenccx8Bh7Ko/F59snhWV3amuDOQZWKZYOD+/ewc23J8kpMxAlUyjHOmsGsom3IQ/JJ8d+6x
	xLBxuG9loW+vYc8o0SUK0b3cqikNzBZGqRGrZ/p2md8zRXd9x4PsBBwf397pe5IK1zq1qVqkhCqhe
	D5+gia5hVinpvyPCb1VMcTi67vu1SWj0dCMzlwObQQ3ZQdimcO3XMSk8LFv7+1X2cHNi109kuKHrn
	LD8OaKgg==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <emfox@debian.org>)
	id 1xapgh-0061sU-1m;
	Tue, 08 Dec 2026 07:32:36 +0000
From: Emfox Zhou <emfox@debian.org>
To: linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	arnd@arndb.de,
	daniel@thingy.jp,
	romain.perier@gmail.com
Subject: [PATCH 4/4] arm64: dts: mstar: add the FFALCON 65S535D Pro
Date: Tue,  8 Dec 2026 15:31:44 +0800
Message-ID: <20261208073144.2257688-5-emfox@debian.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261208073144.2257688-1-emfox@debian.org>
References: <20261208073144.2257688-1-emfox@debian.org>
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
 .../dts/mstar/m7642-ffalcon-65s535d-pro.dts   | 45 +++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 arch/arm64/boot/dts/mstar/m7642-ffalcon-65s535d-pro.dts

diff --git a/arch/arm64/boot/dts/mstar/m7642-ffalcon-65s535d-pro.dts b/arch/arm64/boot/dts/mstar/m7642-ffalcon-65s535d-pro.dts
new file mode 100644
index 000000000..866d9db24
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
