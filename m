Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.142
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796309490;
	b=0Wq7RoRP2BXjp52a2my1whwU7wCJtMD2gACxCubZ3BPoo1BNvu2bn6yeEgBTMhP9QvPf
	 YgshAvC1bTTi/2Gt1BvZQrmMZJtLN4u78dcWtKmB8E/PDlYJyqdx8TM36EvKgSG4lsayN
	 QUQLi76lcM2Rbq6FOMoNm0Nx8Tbr6pdPa+nF7HMPObJcwgbfqQ2wHhOwFlamv/68RZ+91
	 9SUtA/khMRnCWuPGoISrwilLofOiklTCXYKATTN70CU/KuqCRIc6KImTGAW8EI2TPx6z3
	 5zflve1zuy8U+8Hct+BwkhBbtxxXp93OGcmnjtAL0nTc1WPzDlbKNx/CXzUTJSdOXYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796309490;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CIXQpmazWY/WhXqBQ+Dk95u1FDmsTEXMvEy9XYEnFEs=;
	b=hKa1aXKLyZulE7/970DGlM54t4kiICNS+t+mY5eaHy2cC7N86yXPtTZnyHEJ9AHndg3j
	 EcGSuD6V7e4e7izH6WbydTIpZ45uriO8QWKs7xQN/3H3yRDFKurb5UFm97qSBe7kGIiH8
	 3mGRIPhf9qYTYuv6A//i3QGRL2Gk/7MwEG3LSbi5MK13a8U0khlKWyDpr8lFNInMjdodt
	 PFVAu5QH+XqXyHpMBb3hVDyjYMQLSezjbAimWhPAAVWTaBP3GUwoAapERePOb5Kk62CFD
	 svqPyrCqin8miqAuRd4JwvISe+KSaOfeHNRHanF1BIJlAOKnlH72b+nXTstHH+rCzXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.com;
	spf=pass smtp.mailfrom=fastmail.com;
	dkim=pass header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm3 header.b=SjBL8fna;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=gI5v9sTe;
	arc=none smtp.remote-ip=103.168.172.142
Received: from flow-a7-smtp.messagingengine.com (flow-a7-smtp.messagingengine.com [103.168.172.142])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B967606A33E
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 14:51:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B967606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm3 header.b=SjBL8fna;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=gI5v9sTe
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailflow.phl.internal (Postfix) with ESMTP id 4E1051380370
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 09:51:28 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-03.internal (MEProxy); Thu, 03 Dec 2026 09:51:28 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.com; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm3; t=1796309488; x=
	1796313088; bh=CIXQpmazWY/WhXqBQ+Dk95u1FDmsTEXMvEy9XYEnFEs=; b=S
	jBL8fna59E2ynxKHBKoXM3A0gZbqIa4iyrwH69Y3g+iz1BetrBt89tDz5jZmOYs6
	SsIUDzayR8fyQLQ5W++IQM2eJbQnJ4SevDuuXZXk6EwTf9XjmKOQUNiPiH06r44l
	u9U0EQLF+ndqTIanYRpoUwfEi76Rpa0mSrvZB66vxz39zrIrOuewLWTQ4ysUrHC4
	2BxwpH8YFgBZChgqZgzfgJKTfHO8OEVtBlzcbhvtBBYjpgyZDGjRe76sDg80kfMr
	cqlS2DdUIG+p+rTgPVeQ9Kf/IqIGCv2m5Fq+zKlKJoe40YcuMYWSY98nz56gAHSW
	Jmp/FOrCofJl94Hfokuzw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm3; t=1796309488; x=1796313088; bh=C
	IXQpmazWY/WhXqBQ+Dk95u1FDmsTEXMvEy9XYEnFEs=; b=gI5v9sTejHo+/Dk7h
	8hM79lY9/MONcxzEf6xM8wVYDdVWYqE20DGJ5lJRtNJSQ0Ac05I9MH/svcaTXc4T
	fK7ydD0SMNxJbY5i5eSdmlZfZa5kfFYdTWgh5b7Sy2PB7WBuuEjU1ZYkRtH6Opqu
	O22RwryDArBeTMioPu0+Lolzv7xysdl24LtOyQDpmoVuJN7bJsF6FqLDFjDAWt1y
	bugmoEsBLqah3KZn08DAxscyDhp5oIBMaK9rqK3HjnHCrWDex/XHiic0AutTEC5f
	Zg36v84XNeD2L1z32RE/VXNq/mYRtnQ47nwsMZ5RbY+B2IfC6xdSDI771nREgOAp
	FZycQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796309488; d=fastmail.com;
	mf=PGV2YW4uemVhbkBmYXN0bWFpbC5jb20+;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:KpRji/wqJv2UyIjGu8oQQkIaJBhTqD1xl/5DQslPQIa8e1q
	RXJJex25GnZcge4bUclkP7n0dOndf9TFm68j2nTLtivIyYYZYq62wOOfi1GAQSXD
	dx5xnspTsJ/3YSMeTO0FjD31zBfcIgwJ4bMiDbIYHvEEOipnIs74CjFGteFZGEIJ
	h7/V/lIbp2KWISfgYRvCABHVwFtZYn87BxfDHvi3zjBV6KPZe0LqrUTDI0l80iKH
	imwAYEYPDgYDxE4sqhTD34/X1M0P7fKgHHDJzDu+cbZeJEelNWehRAIsf6C9gWht
	kaJmAhTjBT5fG7C3jUqeiDoG5/s1llCVB24ieuQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:uDgeSpxcxAt0jirTHqpVVmuvulPyREfsxQ74bQNTHWA=:UByvNTxXDGHdFJUCg2n+ZjcGJD+Wc/YEHseFlU0oJLw=;
X-ME-Sender: <xms:74ERa6geVsg_tw0n8kBX2AxLWhMOoraCTPpyFnfCWGa4zu-CR45Tcg>
    <xme:74ERawNFls_GitWOnCz12hesKWmM9qlIHggdatKUe3g3p8pgfsL3xbG4UVaZYHa6A
    RnNCIarWu5FLZnQODukfE1OPr3e9CJOR_LHyyXtER9USEdwKHtbZYro>
X-ME-Received: <xmr:74ERa1ecKr0InMOIdjfAd0vpMRjhgwGHOjSSYNLBZntxWxjrBUtwX73MSMMm3Q>
X-ME-Proxy-Cause: dmFkZTGcxm+DPltJBujdB40fgnNBoHImsRbCeDbJ1Dm5hv/MxwDVUeU7DZqT73NmiBOjla
    AUA2Te1Dmj6qCLfk09P4115WmiIQ2wmORBI9Baw/vPORj3FKaHz1wrzNwnZYXWa69n/3pj
    UhcwgsHeJrP3WkkAkf01J1kEb2aZZu3FnLVwt5KwWWkIRVbgsLxbWfRUxw8KPvds2BEhUr
    nC6Xonbj9DTvwXZiaWvYb4hJuSPD7RJrmv7uv+2FedZKC5JaDZB+dxd4vssr7GRMmbEF3d
    SqeJaZEz3Sdvz3qzcH8GHmRWI5nZXBKCoFZftYzFdSvdkvxL7422izlJxQBi9TPV9LUvU3
    /Lz6X+Wz5GORdueuYh7Sc4ECUX9QGnh08ZvLSCXghdBlq8nTTGFTPvguVnsgC3o+owhSRZ
    4C8+d4QBBEL6rz79yj4ZhN3FNXcMVzz47PmDobrpaGwkfT1Q+mJBpzQngg128umGz/rxsp
    GL/osPSFKw2iVXVtLe7PKUHrbt0HbNgRU/0M7bL7FB5noXjoDdtGKfyVffr8MYLAstN+U4
    yr2VrV0egOZXDj4xlQIUU5VSMrQUYm8JQC+k/X6zW31t7GIjCf3cFoq/KAZkQmwtlH5dcu
    qLQczw6mriC0PFlo0ggevvEednH0Tnc1BA4JLU6plp3KmLcGyg1SzcVuF5BA
X-ME-Proxy: <xmx:74ERayz67AOmYK6dJmLBB0c-MPGUKgVW9oeTl_S5xhQZpDuzzPSwvA>
    <xmx:74ERay2gtT-5aFgkWfM-oY0XkXhe3OmUZKXmhOJT8Oa79TZxemzoZQ>
    <xmx:74ERaxchmj47Tjr7Ut3TUe7KnR69PuyKFJnPng4KE9rBLqTWUIkrmA>
    <xmx:74ERa_VRSte3GzK9qqOXXcDyzpO3US5dhu8g5_kknXyQgYt2bXjIMg>
    <xmx:74ERaywINInUQ9bDcH6V7pYaZoVeQX5iz3NCatdMvt3CbOl0ezGZ15Z6>
Feedback-ID: i7c6e4a98:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 3 Dec 2026 09:51:21 -0500 (EST)
From: Evan Zane <evan.zean@fastmail.com>
To: linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org
Cc: Russell King <linux@armlinux.org.uk>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Linus Walleij <linusw@kernel.org>,
	Drew Fustini <fustini@kernel.org>,
	soc@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Evan Zane <evan.zean@fastmail.com>
Subject: [RFC PATCH v2 1/4] dt-bindings: arm: novatek: Document NT9856x platforms
Date: Thu,  3 Dec 2026 14:49:48 +0000
Message-ID: <ade0bc6e6a5044c79871dfe9ba62ab402fa6b41f.1796308246.git.evan.zean@fastmail.com>
In-Reply-To: <cover.1796308246.git.evan.zean@fastmail.com>
References: <cover.1796308246.git.evan.zean@fastmail.com>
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

Document the NT98560 and NT98562 SoCs and the NT98566 EVB 2V3.
The EVB lists its board compatible followed by the NT98566 SoC.

Signed-off-by: Evan Zane <evan.zean@fastmail.com>
---
 .../devicetree/bindings/arm/novatek.yaml      | 32 +++++++++++++++++++
 MAINTAINERS                                   |  6 ++++
 2 files changed, 38 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/arm/novatek.yaml

diff --git a/Documentation/devicetree/bindings/arm/novatek.yaml b/Documentation/devicetree/bindings/arm/novatek.yaml
new file mode 100644
index 000000000000..17c7bd69be90
--- /dev/null
+++ b/Documentation/devicetree/bindings/arm/novatek.yaml
@@ -0,0 +1,32 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/arm/novatek.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Novatek ARM platforms
+
+maintainers:
+  - Evan Zane <evan.zean@fastmail.com>
+
+description:
+  The Novatek NT98560, NT98562 and NT98566 SoCs combine an ARM Cortex-A9
+  processor with integrated peripheral controllers.
+
+properties:
+  $nodename:
+    const: '/'
+
+  compatible:
+    oneOf:
+      - enum:
+          - novatek,nt98560
+          - novatek,nt98562
+      - items:
+          - const: novatek,nt98566-evb-2v3
+          - const: novatek,nt98566
+
+required:
+  - compatible
+
+additionalProperties: true
diff --git a/MAINTAINERS b/MAINTAINERS
index 84cb98ef4c49..ab5350eaacc5 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -3369,6 +3369,12 @@ F:	drivers/rtc/rtc-ab8500.c
 F:	drivers/rtc/rtc-pl031.c
 F:	drivers/soc/ux500/
 
+ARM/NOVATEK SOC SUPPORT
+M:	Evan Zane <evan.zean@fastmail.com>
+L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
+S:	Maintained
+F:	Documentation/devicetree/bindings/arm/novatek.yaml
+
 ARM/NUVOTON MA35 ARCHITECTURE
 M:	Jacky Huang <ychuang3@nuvoton.com>
 M:	Shan-Chun Hung <schung@nuvoton.com>
