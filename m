Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796312206;
	b=QQY1O6Zq8qwX+Pbr6ZdxsmvKIZCT1K5iIz3rGUz76a1FMzpvcYw0gz5F6JRa5AUW0Opk
	 rZ/876tn6jnOOQU64LnU6UUNabnnpeUmclBtW5u52++7d7mcQbw4OnQvAGraCLYwfc5Cr
	 0W28Bznk0NqrN3sKHjqOjcQesvdHmaGXeUqyq0p+Mpc7y3cijBIlWdELd1wllqtNi2yWW
	 ZWV8TsHXSUGY6TisKUrl/7kH42UrN+H73Kfb9j7R0tNrd2gF2hzLeYJ9YUVxV9yfZHVCy
	 /0ArwH8Ye6Reix4GyBAbcCQyJO5fyGeZ5B14KJbJt03660me2pD/vuR0ZsoPSthuarw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796312206;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=gPGhZ0lU7AMUjuSwZkVNohjCJ59Efy6EwyzpdKv/pF0=;
	b=yvSPbRN8ifY3HPSDAPhY+fKfxIOoq26vKqe1umSQtLuyy1CvuoOKKbn0PqJT1+PoskZP
	 5w8IFltdNMgyHleu8Os5VZlsHMIGLYSxg/vSTsVUnDTIlaso2s4ecBygHDR08qYxpui4k
	 QNKnY1PloGHu0w8A7OWYS7mbbJ/UD9AovI/FiBIybIs8YicU8NUPcXNfnlafiVwBl536n
	 t/nxRedK5g9Pryg4jDxVZlKTxUGkBlh1i6oge0eLjAH4Lrtx1dWBQ6BNKvEsaSNCHif36
	 IKoZ9UqcbmhXjGU/bHb+/LeSkW0kM8WqLZwLnlBAx5SFVkMug63fQlFdfzHblBx0k8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.com;
	spf=pass smtp.mailfrom=fastmail.com;
	dkim=pass header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm3 header.b=joNcdOvw;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=WX2YeZnU;
	arc=none smtp.remote-ip=103.168.172.136
Received: from flow-a1-smtp.messagingengine.com (flow-a1-smtp.messagingengine.com [103.168.172.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D9AC606A32F
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 15:36:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D9AC606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm3 header.b=joNcdOvw;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=WX2YeZnU
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailflow.phl.internal (Postfix) with ESMTP id B3111138036B
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 10:36:45 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-06.internal (MEProxy); Thu, 03 Dec 2026 10:36:45 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.com; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm3; t=1796312205; x=
	1796315805; bh=gPGhZ0lU7AMUjuSwZkVNohjCJ59Efy6EwyzpdKv/pF0=; b=j
	oNcdOvwc7Zd2u2OlsbC28jt4Kxi8lavwmxWw2twgpABe3hKN/I5WqGMJACXHAWWq
	ZuAiJrNuUu8AfMPNC6OqfLFI/UAITlU7VZXpHLWzFdN1yuPxAeQM+azDWEhgH/dd
	X5SsfmoL0vJrwpg9/YvEcrPeQrNRaF4JZhXyozST7y+fl+SPDvxY32BxSWc8wdUF
	zdknugJP0z2yQK8IJ0jpVtOHCrhZZ10r0+cQg3ANu9cU/lh2Q05BxVtwyA3Ls+T8
	aygzZiMLW9cEbDCjqYL9l54gM7aurDT+l5OFMDgu0nRJ6r8ci55s35Tpb5l9EUyf
	BhOV8yoWpWWQ89UdNRTQg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm3; t=1796312205; x=1796315805; bh=g
	PGhZ0lU7AMUjuSwZkVNohjCJ59Efy6EwyzpdKv/pF0=; b=WX2YeZnUASflrsrBI
	+qLSQ2rI/esorAUjjJTMHOnHiGkdRv9VOlxXBUBQkHlk6orEGkmaprqEu/EWeMpU
	3bFGmwmsK6O4oF2NinSwF7KguDE+ussWY/xPaYHlgUV0rKSIQO1CWuyokMPx8qKz
	ZHbbcVYO7F709Eff/lY68+YbokdKhd+QLizRiEKNNy+2n08Eb/UaSzx2EZC//Dwt
	8mpE3s0uT9GUyP42LscNvMJ825C0tgyw/QP+rDixbBJ+BYi0Aghb2+cAmmNwLMFf
	OdIbpaq1vuy7x7uNKLWWSYgJ20PtnJS2msmAytEs0MqrQTbuNfpGa0SsuuyYI/XV
	Mp+7A==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796312205; d=fastmail.com;
	mf=PGV2YW4uemVhbkBmYXN0bWFpbC5jb20+;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:g6WN4zkhC3khZ/eZN5UUv6oWZxZ/N/8QH37yVuSEzlne00w
	ZL7x/s+OWPiBtbwiUTS08r2+l0ECcvABcb2vQ2aQPS5eGlw3iqLPs51HgPNDlt5M
	UV0NFr9nyL09vV8adQL4Fl4eQKcyCxhJPf5ZnrJYAAJlcGHQTWSXuwIMCnRW9fIP
	Bvj0ERGB4ht748QqxgG10toMpyFpKMNUhCJagRL/N+leEIGtcTjCd2nD5OgHRqLr
	xGG4GqLuIdHvrbw3M/g9BlwAow4mQNmEVI9WUaSM3ChUnWtol3bBwIOQeihsxf20
	EGJAFckAiA5iSeawtsQ2EcDzPKnZXKnwAC1UI/g==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:glsfz0rq75ZDgJz9yBPBEw/7qGYz5hsEiNWsRNYTA5o=:O4D5+2T6HzohTLg63gyQD3rv9MyA9+/GBJvs27+HVzw=;
X-ME-Sender: <xms:jYwRa2JqxF9Ix_fnTjLl0XujC7hFU9QDy-7pT7MXit7t7USx0SGJlw>
    <xme:jYwRazWfDX2UUBFo4YhP8gJ8FOsvA6lZ7CS4C4jIzIO3G_9E6iKMpjjjfCfRSGOMn
    WEnQCoxqVnHzF58PEy4k-efk2mxWcD42hmqb6UVe2V0OpCAlt0jSw>
X-ME-Received: <xmr:jYwRa6HvHFZXGtj6DXBNfy_pU9SMQri7u8OIJgeljy6HPGJxhZovDA1YQ3w>
X-ME-Proxy-Cause: dmFkZTGKMlfEs0UVsOCqIgipsKnwxH+upXf3yWXTgnayE0AR+9OrQj6PyYYjd2oMbescAB
    O0e08ZR1j+ZeGR9d31vz1ArOzmqbdFi9ZNQuRwZq3KmpXjAAXvZsDsq6h6VmnunBCFy+2w
    kf1FIFbPXmrOJrPeyIGEPCijwIZcHzZq5ldnEbKj3mYg9Wk1+wj3OmNgpRK5tK3dCp2tmy
    YOVwZDC3HM9HAEDS/WQpS5+ySKEN0R1IJCOscFxURQftwGjC4QXxuK+1xhavmCXBNnOTK8
    R/TSi8fhCGeQkA/N96iykodhgo9sKXccuQCJeU073of8+x4JStJklRx9Z7cMiNHd9XBLYo
    8B0/bzxKBpARBw+6hLk8UTKXCFZ/AZz0Ff2s5QDcpYEcZTnQo8NDumnGfxl0XOIVVqNgtN
    WNuHq21eNavu8OvHxdmpP0BqjU5juwV052aZ+LSJJCAANn0PT30mgeMvbrornDqDRLLvze
    ip4Noz1YavFjgSom4zoCX/6ZzEsKYRJLr+lXseDK6FYgL0FTEgArvGyMUMS04jmgz0bNVn
    om18XsSubWiX3J6Su73EmMVlS2d5+JXxrRGrBBgVWRnDBJOtVcYoqD8sJFVprh9NHzs2An
    35k8Q21tZbR7grXMqNrxWHKjZz2OWIGUZ+y0WUO/tRNlBfyQJ3TJrw/3bt9g
X-ME-Proxy: <xmx:jYwRa67sJs5hMiw5DlHQhi_tR-Hgu7PoVCWOiu_XFGAs9S3FcDpWhA>
    <xmx:jYwRa4etGrYszzvicvk5UCLSW1KShfZhY8hLTvE0Hsbkeo7HdW6Ztg>
    <xmx:jYwRa2msl8xjGWEYa1DoZO6Fzy6TD8JyhUI15nlRNWj8-KwVzkkg4Q>
    <xmx:jYwRa99PAqPM-yt9uvq2xr-s-JqVrWYsOUP-bfE4C0xEDtu4cYPceg>
    <xmx:jYwRa66E4y9mgttdbF3k_o12qu4AQ5mF9b757g0XLW4Xg3JxkLI-ziCp>
Feedback-ID: i7c6e4a98:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 3 Dec 2026 10:36:39 -0500 (EST)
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
Subject: [RFC PATCH v3 2/4] arm: novatek: Add NT9856x SoC support
Date: Thu,  3 Dec 2026 23:34:38 +0800
Message-ID: <ed7f315745d79e3f223fb8a62c8babb0d2ba9e3d.1796311961.git.evan.zean@fastmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796311961.git.evan.zean@fastmail.com>
References: <cover.1796311961.git.evan.zean@fastmail.com>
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

Add the ARMv7 platform option for NT98560, NT98562 and NT98566.
Select generic power domains when device power management is enabled.

Signed-off-by: Evan Zane <evan.zean@fastmail.com>
---
 MAINTAINERS                   |  1 +
 arch/arm/Kconfig              |  2 ++
 arch/arm/mach-novatek/Kconfig | 21 +++++++++++++++++++++
 3 files changed, 24 insertions(+)
 create mode 100644 arch/arm/mach-novatek/Kconfig

diff --git a/MAINTAINERS b/MAINTAINERS
index ab5350eaacc5..42951d66a72c 100644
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
index 0cc289a7184a..051ce5addff9 100644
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
index 000000000000..0e0f2f9ad3c5
--- /dev/null
+++ b/arch/arm/mach-novatek/Kconfig
@@ -0,0 +1,21 @@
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
+config MACH_NT9856X
+	bool "Novatek NT9856x SoC support"
+	default ARCH_NOVATEK
+	select ARM_GIC
+	select ARM_GLOBAL_TIMER
+	select CACHE_L2X0
+	select PM_GENERIC_DOMAINS if PM
+	help
+	  Support for the Novatek NT98560, NT98562 and NT98566 SoCs.
+
+endif
