Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.140
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796228160;
	b=BP8KC3AlNrxf6Eip1CSpw2ktfQD7zN/kben9dtH4nQ1HUvKk/ps/Vv46+mOyM3fDJD+A
	 veyc2VUIV1SZ6ZbncciZsvF1hdQS3G/n/duY+9GZQ+yQH1HQcDdNOuzkNIXuf3MdvEb3A
	 8m18Z0cnQSXUGyJt87VMUks6FW7rEVTXct7UsoPhysVW5gsxW1K/cjpEs7jA/CUdTvhbw
	 LPsAqmoARZs/wYoht23WHq5qfHsd80Rr/d/iJ5NELiWQiRdx609UJEeBRxaMeY8fbHfxJ
	 Xp4mfet69obA0H4CLvsvTWeatzxPQ5+9SyL5jaB8Q0LEW/8IOL4z5KsrajtfBwDB73g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796228160;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WZcB7sNJv8H/b7ogcXsT4mf1ZLWf0xPIeL6eni+VGWY=;
	b=A3nmQFZ4U4+6Wv+YpmvtCun9bKY9g9lDrVAK+SuPOTx9LDixAynjZzkeWFbGfixFUWdy
	 8xFwg7RTTqcPjDuZusJledgA17CVmDB1y8ghDy1XsbURPNt595hKGUrhr1DTekyHwm4Yb
	 m0v0FkQYYHiN8qrOtZ18r4TzRaacjSigqtakieRLzVjqdAtT5C+cgXa/9rUO1vD///4Cv
	 k2Ja+uAi6cCKLr0W20xVSZhD1Ywr5YvgzT+8ca8c0kPk/HN/t95M4X+MTWJpNKhV50AAR
	 AcfaIBz5uUSbsHW2l3K1tHldO+F7C/+79aTHsdP4hWh6OXTnATRrGFEm8xDzP5LpOTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.com;
	spf=pass smtp.mailfrom=fastmail.com;
	dkim=pass header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm3 header.b="i39PWg/q";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=GNLOVe03;
	arc=none smtp.remote-ip=103.168.172.140
Received: from flow-a5-smtp.messagingengine.com (flow-a5-smtp.messagingengine.com [103.168.172.140])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A21C2606A323
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 16:15:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A21C2606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm3 header.b=i39PWg/q;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=GNLOVe03
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailflow.phl.internal (Postfix) with ESMTP id DCFF513801F4
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 11:15:58 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-01.internal (MEProxy); Wed, 02 Dec 2026 11:15:58 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.com; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm3; t=1796228158; x=
	1796231758; bh=WZcB7sNJv8H/b7ogcXsT4mf1ZLWf0xPIeL6eni+VGWY=; b=i
	39PWg/qaRP9ooZ5NoX2OlokYkUMsE1NccD96d9ws1P7W3bpn+w73qpbyEHnAIReY
	zJdbEu++j/29Cw58zs7sr/EluS6wzybQvYbhemL/3j4YHkKHBDbMcpSuHoDZqkdd
	xoTgkNIZQxS0XSjXwp1z4pftK5DTBe6tudAdTzhrRHAElNqSxlJttVZfiP9fog8t
	lyuXDGa1/cnc/ZjLlBO8dNTPYkJgGIvkyla04epJXDag/oq3GvhpzTYmY006x3bS
	gQE9Rqm1c+R89OQqRjZMQ6roNzn4/tiw5Ed+bhw/wQlPTD7ToDjqdGhZnPlS5dRs
	sFEYQRbdPcSESu3g/YWGg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm3; t=1796228158; x=1796231758; bh=W
	ZcB7sNJv8H/b7ogcXsT4mf1ZLWf0xPIeL6eni+VGWY=; b=GNLOVe03VSsxk87Jp
	U+o6qwkXgnUVwxLXSbhGYoeOYcYzvHqB4WCgMB8lcOIatL8z5Cql5Daa5XtHoUdT
	2VPolNgXZfO2QYwtG2kgAe5aPLuXwR7CFC9imhUPkGt4V0stOM7NBXCgrW4qHQPD
	4b5flQqQxDsLJGjnsh5rR1dLsU38ABJJ3Gh6mkcsBWhM+biI7PF0CjohHEveZzF4
	ekb6RQU4iL3iVnz3Ba2lCvpcH+G8SIMwGgrFAP7MB+z96bfVtq5HKlucyhJRSwpc
	PbQ+YyKRFPW6cgq+msCYRFBeHrkVvhbRiot0LH7U8qTPT0BMkmaj9FBffFYhh3Z3
	iqU9Q==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796228158; d=fastmail.com;
	mf=PGV2YW4uemVhbkBmYXN0bWFpbC5jb20+;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:OxQkI80lJ+nj9C9YPeWjcCC2ne1jWPCIglc9YJK2KH9ogKs
	XBJ5kdixsjg2GFoLxF0gOvMuO3S25wH3avMtCSPF+2tDTLGQWp+dG239jfr2fQ2L
	57/0GVn8MjyHRgt9mYQQ93jt+AdDbKQTXK4AoFYdjHajyOzUijfXG1muSje6UBro
	HpOQTAzMU4nKKf/5FRuWX8W0+sSXqI5ijONlBd14ECLRYFjrw6/W1WwbCNOhcOnS
	wYg52EQ1r8va+ADS+Fq2hOJRiA5gu8zgxz+I573sv9zq2ELp4MzAzGKmBvYDSfSc
	rQu5TzbfcERJlurth4DJX5xs0+HR9DBs/rMb05g==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:p0tnr9E2wNbZLrpsmKjyv2wqHYgDC9t5LKxPl00kR5Y=:VlybWv54muyYO421HS6mIW53qz3aNhFGTlnT7HG1hjk=;
X-ME-Sender: <xms:PkQQazIHkGlo6XdvGVXfmoy2MXuT8YhlmkVbERmo6xxS2brz2jlMLg>
    <xme:PkQQaxMHzO91LQNbb7mpW_iR5ERRRiZIWy_Vjxo_uMsmipHEeMqXiNHtYuq_JpixF
    OvDlylC3P2XSU2j_ZvL7tcgX22IGKywsCYf7x0XrjecYs2mblRTwA4>
X-ME-Received: <xmr:PkQQawphaHUYYcx3s21V-BWmvOgqpoxFhg8GafBg8KL_oYBwf-6OEnNk8NY5-1U>
X-ME-Proxy-Cause: dmFkZTGK+PCTWlRQRc/MbiEHq19DU++FyOpd/rVZL79TGAkTCxsMjOJpkZFhSicJWNzUfe
    asEXf6VHP1GZ+mX9AwXVwLm03dzviO4HS1o6uo1Y4SpsNFCtS1IcGrYgBJ6PDCrIKRe+2n
    mXePoG4m5bYQzgdVCHpn1dH4YOC7F31G43mH0MpPtknat3qWr2TjIfz7DOZA979UF8QELW
    zXG2TVaq4DEi5FUL1AMFPivdFvmKdjsaD2PeoMKDG7Rmdf7XXpiU4pVHLyx8j1RoA3Oym1
    7yMJ1xjRPgxiTYMqMLPwAePlWDis9/XEQL0Dqx8Hesc0nZIfniiTR48TH6BmieTt3vMVGz
    KqHTL5QZ/P+3x7hZBQAopmYNvCSTWBcD04m/mF7sSeyOxeXL0G8Tb4ljbxlAR3Avmnu0sz
    W9hHoNMiLWQNwnMLRFEgNp2crxh+/j9SbORw/bdsnKmrItfVR3i4Gh2F1+BIZQUcXKN9Kx
    S9AjjExDhu02LDQ65BQjHJ+vZeicNh6GfolFxV/WbzQP/Txy47Yh5OvinaR/sf9sCRZhJ9
    utQjpqZX8K21aFAOCzgA/IRleWZcHsijU839pkkiQ6jH+fZqYDUxKtSTOo9c661hjqtzzd
    iffa0bycgf+NNNE/STEeORQrdfP/9eshjswrsZRs9TKxQQPSOB1DnQVCCP9w
X-ME-Proxy: <xmx:PkQQa0Iwxl9nQXXV0lYi9SD0Nnb6rtKpwVyWkOJ-BFpkNI4mN6I3gA>
    <xmx:PkQQa33LWy0vRZxwbDs4nNP_ihYIQ3PBDk9bF86xbP8S2v3zIarwBw>
    <xmx:PkQQa9U_m40_x5CrwlvarbnSYlRp644hu32Sw16YgcxbJJo8-X_n1Q>
    <xmx:PkQQayzTT4WhG-NOoIEnGWo-kuiQq5WTJJkBxVAD61-BW5w44-HJCQ>
    <xmx:PkQQa4Ef9mxfzV5panUqykfHbg5O-ifRfpo0sZxSqQ4rKOcKx05fVunM>
Feedback-ID: i7c6e4a98:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 2 Dec 2026 11:15:52 -0500 (EST)
From: Evan Zane <evan.zean@fastmail.com>
To: linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org
Cc: arnd@arndb.de,
	linux@armlinux.org.uk,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	alexandre.belloni@bootlin.com,
	linusw@kernel.org,
	fustini@kernel.org,
	soc@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 2/3] arm: novatek: Add NA51089 SoC support
Date: Wed,  2 Dec 2026 16:15:39 +0000
Message-ID: <08de0c51e04b7c42c6eaf4738c1da74048331cfa.1796227386.git.evan.zean@fastmail.com>
In-Reply-To: <cover.1796227386.git.evan.zean@fastmail.com>
References: <cover.1796227386.git.evan.zean@fastmail.com>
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

Add ARMv7 platform support for NA51089.

Signed-off-by: Evan Zane <evan.zean@fastmail.com>
---
 MAINTAINERS                   |  1 +
 arch/arm/Kconfig              |  2 ++
 arch/arm/mach-novatek/Kconfig | 22 ++++++++++++++++++++++
 3 files changed, 25 insertions(+)
 create mode 100644 arch/arm/mach-novatek/Kconfig

diff --git a/MAINTAINERS b/MAINTAINERS
index ab5350eaacc5a..42951d66a72c0 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -3374,6 +3374,7 @@ M:	Evan Zane <evan.zean@fastmail.com>
 L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
 S:	Maintained
 F:	Documentation/devicetree/bindings/arm/novatek.yaml
+F:	arch/arm/mach-novatek/Kconfig
 
 ARM/NUVOTON MA35 ARCHITECTURE
 M:	Jacky Huang <ychuang3@nuvoton.com>
diff --git a/arch/arm/Kconfig b/arch/arm/Kconfig
index 0cc289a7184ab..051ce5addff9e 100644
--- a/arch/arm/Kconfig
+++ b/arch/arm/Kconfig
@@ -421,6 +421,8 @@ source "arch/arm/mach-mxs/Kconfig"
 
 source "arch/arm/mach-nomadik/Kconfig"
 
+source "arch/arm/mach-novatek/Kconfig"
+
 source "arch/arm/mach-npcm/Kconfig"
 
 source "arch/arm/mach-omap1/Kconfig"
diff --git a/arch/arm/mach-novatek/Kconfig b/arch/arm/mach-novatek/Kconfig
new file mode 100644
index 0000000000000..466cfb84f80d8
--- /dev/null
+++ b/arch/arm/mach-novatek/Kconfig
@@ -0,0 +1,22 @@
+# SPDX-License-Identifier: GPL-2.0-only
+
+menuconfig ARCH_NOVATEK
+	bool "Novatek SoC support"
+	depends on ARCH_MULTI_V7
+	help
+	  Support for Novatek ARMv7 SoCs.
+
+if ARCH_NOVATEK
+
+config MACH_NA51089
+	bool "Novatek NA51089 SoC support"
+	default ARCH_NOVATEK
+	select ARM_GIC
+	select ARM_GLOBAL_TIMER
+	select CACHE_L2X0
+	select PM
+	select PM_GENERIC_DOMAINS
+	help
+	  Support for Novatek NT9856x (NA51089) SoCs.
+
+endif
