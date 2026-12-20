Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797790004;
	b=nh5AZwRuM7K/XeiGLYEI1bViTxVwAfZJvGddKujfhJbU27Btwr/pXAa34nxGho0SpioL
	 Bp/MTAsn2hQ33EkaaFBuvcSPsTFw4nbJE1JYbizTjGnJ1fJ1LUo3C8iVAyvwxovhTOqGR
	 npvSFaoRZbYK/+Ngw6qRii7yklusKtL/SjCzPr9mqq8RcocDuEanMDZDmIojFFkK+5uEF
	 F7YZRIntvZn5i/vJQhdQaCaMWEPw79E7yeEI/77ugpiXMC/4bexVScig5pKQ1omdoyZKA
	 wRfQICiTtZ7UEs1xKWL7w093MA3Nwgff0dv/CbMMDOVnnpur+bhHrX3wC8QzeYvUhtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797790004;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=v4Ye317rzplx3dI1LwyUWTlhiIogH2pmssVDu62jVJk=;
	b=ae+k6OBiZ9ZfIJOXBson9/PHcL6UhaywJpLYlBiLM1e9ZfRmhjy088JcqgEMkRMhC6jx
	 jlJb8juk0j+i7p8s/Nfd7SGLLN6WocT7oa9rPMhy0GxwMKfjY/U3vWTV59t8ELjiA8+ht
	 uoMwEWmA5B1kgxiIScpBYy52EF6WI1l4OVGdwklI6IDRVG5Z3ytBOHOIXCIWumtIrn/qI
	 HiJS6jkSF6yd769Xxdx3KXL+5vSH3YMxggDsdFTvvznOuNCe5aPhBHhzs58j5kZrkADdY
	 H52ZimMbOe/un/+Ql/NKzJ+CmdiHr1qs60pf0+jUvgozJluacJfuDljoIpb96/ycD0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="nx6b/64v";
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B238A606A688
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 18:06:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B238A606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nx6b/64v
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so15203885e9.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 10:06:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797790002; x=1798394802; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v4Ye317rzplx3dI1LwyUWTlhiIogH2pmssVDu62jVJk=;
        b=nx6b/64vWHrCAheJlxCAbid41Ditao49ZL94nNHNWX78RdWEFvCCNMArVQtWXEVrdp
         ++XERG91H+rssVG2xrO5vEJDlFTfWTfUACw0SZ31f/RaWxecPRdnx/BsA1ZUW/VImu5m
         BI0gTolxAcLOVGK3yRBKPchVULkA6VoXwaj25Wqy9bCrpaKt+fQDJlTdoAoM5Jkxk+Gf
         /iLbc9CcvYqiFKnNGWDOzRpoehmtaBAE9/IWYXqoosD7i9jsF3fdYP1toftEsdFcxAEU
         WQqDQQZP18t6lBtJqL8JkCWNMZn0dVSq6ooKtxYJhmsDwn8wZw+Ldq9BknPZ6imAuV/k
         qg3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797790002; x=1798394802;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v4Ye317rzplx3dI1LwyUWTlhiIogH2pmssVDu62jVJk=;
        b=pdla2dj6VDZ6cjfKN7pEvT2/GFjmMZc8E8darPfYSvr8zSrXgA2dhgU4xY10vSjlgu
         IN8g0i8U5eOhmUW1F5F3QxVplZJU6/+QYcM+Q7u5hRXlfkmPv5hL8Lr92YA11OwVH0Sr
         gMPntGuwLwmpugBwG7/3hwh9s09N1DqT1S6N3oViiUmp9w62+3XYLYGMK056cjjMbT4E
         efsI2Hgk800sqgHJ1jb4+P7uEwgOighotvkSyZzN4CFmM0NOLhNGqSAJ/YHCaaVilPWE
         QXxsVhseMrzlxBCNSWto/q5J2g0Yak29Y76clpxQMK5pr4McnZjhza4FBhUgj+WBN6xs
         k5FA==
X-Forwarded-Encrypted: i=1; AL+hErHTNW1TJRb0LwIHNSfvIJ+yqPp1VrQUv/BEXzU82lrauB2iSozA9UaqT2DX0UOscr8vTMrL489QZXGgRnk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEt0Nwh/2f9pWMnBc+SpwVf6zrnhpltvTBf5XMHd4zCV/3dRWPQ
	Ho2Df8CrHwGuy8hrvGKE02jRn0xTqer89f98WXEYiO/jOJyxRgrVaI8F
X-Gm-Gg: AZFdTZe+EbO2kZENX489HP3pJmseRMMHRHcl5JFXuLDJ4WhiFnFWvMeIKctu5Oa3CVi
	uH+s1fWtaFP0wLTEMA5tUtcvncctrjFyPTJ5zT4QeZ+X8FH/A/DjPSzZ8/Q4UbRWPyk0rI/34++
	zQOTQHj1yY+9tSGPZOcz2X9Bf6IusbBkd6tzd6ySwzIzaDzaKADAjTBaJm1U4RfJZABq0op3QAy
	vFjXhvT/Rh/1uv2p0azgZYdRBfcnO5wnHHBMa5WytDZA0B5qMIm06Ie1d6fCU0QHHyKC+gI6N1h
	+sAiUhEOSuhlL+S8ybgfDHrzrIYvHjOqgQw7ioeSpfubDlpTo7WvrDKYPkEvNxUN5BijD33x8ZT
	Jzh0K5+nkmI95egBDZPFmrrxv1ouBZU/9woUpfEkVVbh13OwnBS8ISzRVCQJruBUIDz7SB8cov+
	fnBCOwXXPUSDvZP9tbjXo6FlvAPh5vYJmptMd1+IwpMTEKP4kEzJzut7bxH89l0K1IpUPGqm6LB
	7eGsbvpCVxzoNxVlZHHPTQ101o8j/dtCcxlpxur9yjiqh4oUU8B8P3iCziQqxOXaRqwcNGXhRXW
	l4gF0vDjY75Z8RWuwJ6msMp8cKvpoVGo43qEClwjYidnOEBYHnu6w6PounYGk4uYiwj0uCN8JKQ
	nyB27QuwegMY=
X-Received: by 2002:a05:600c:a09:b0:4bd:84ee:f6d4 with SMTP id 5b1f17b1804b1-4bdb258ba00mr80255765e9.16.1797790002031;
        Sun, 20 Dec 2026 10:06:42 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:74a5:2255:ff69:8a97])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda84c0980sm78881545e9.1.2026.12.20.10.06.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 10:06:41 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Sun, 20 Dec 2026 18:06:36 +0000
Subject: [PATCH v3 2/9] soc: renesas: Introduce ARCH_RZV2H helper config
 symbol
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261220-t2n_bringup-v3-2-0c49efc7d5f2@bp.renesas.com>
References: <20261220-t2n_bringup-v3-0-0c49efc7d5f2@bp.renesas.com>
In-Reply-To: <20261220-t2n_bringup-v3-0-0c49efc7d5f2@bp.renesas.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-serial@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797789996; l=2100;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=86Ub5XGg/522tuDw0g80lK3FPeVF1surZHyl2UUehV8=;
 b=rLyBOIwtRjohQner88XH6ZvYAKJMJotrdAs0qI17mWacRPb9AJcH96oHehYNP0uJmt3+yO27L
 WvWhmFjbieLB5oGIIyo3a91978YtgXt68FmxaI0r2Uxv2xd/iHGrTF7
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

The RZ/G3E, RZ/V2N and RZ/V2H(P) SoCs share a common set of Kconfig
dependencies, but each SoC entry currently selects only
RENESAS_RZV2H_ICU. PM and PM_GENERIC_DOMAINS, which these SoCs also
need, were missed and are not selected.

Introduce a hidden ARCH_RZV2H symbol that collects the options common
to this SoC family (PM, PM_GENERIC_DOMAINS and RENESAS_RZV2H_ICU), and
select it from the SoC entries. This fixes the missing PM selects and
avoids repeating the same list for each SoC, including future members
of the family.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
v3
- No change
v2
- New patch
---
 drivers/soc/renesas/Kconfig | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/drivers/soc/renesas/Kconfig b/drivers/soc/renesas/Kconfig
index 3afa7e1e075d..0853fe4919aa 100644
--- a/drivers/soc/renesas/Kconfig
+++ b/drivers/soc/renesas/Kconfig
@@ -70,6 +70,12 @@ config ARCH_RZT2H
 	select PM_GENERIC_DOMAINS
 	select RENESAS_RZT2H_ICU
 
+config ARCH_RZV2H
+	bool
+	select PM
+	select PM_GENERIC_DOMAINS
+	select RENESAS_RZV2H_ICU
+
 if ARM && ARCH_RENESAS
 
 #comment "Renesas ARM SoCs System Type"
@@ -424,7 +430,7 @@ config ARCH_R9A09G011
 config ARCH_R9A09G047
 	bool "ARM64 Platform support for R9A09G047 (RZ/G3E)"
 	default y if ARCH_RENESAS
-	select RENESAS_RZV2H_ICU
+	select ARCH_RZV2H
 	select SYS_R9A09G047
 	help
 	  This enables support for the Renesas RZ/G3E SoC variants.
@@ -432,7 +438,7 @@ config ARCH_R9A09G047
 config ARCH_R9A09G056
 	bool "ARM64 Platform support for R9A09G056 (RZ/V2N)"
 	default y if ARCH_RENESAS
-	select RENESAS_RZV2H_ICU
+	select ARCH_RZV2H
 	select SYS_R9A09G056
 	help
 	  This enables support for the Renesas RZ/V2N SoC variants.
@@ -440,7 +446,7 @@ config ARCH_R9A09G056
 config ARCH_R9A09G057
 	bool "ARM64 Platform support for R9A09G057 (RZ/V2H(P))"
 	default y if ARCH_RENESAS
-	select RENESAS_RZV2H_ICU
+	select ARCH_RZV2H
 	select SYS_R9A09G057
 	help
 	  This enables support for the Renesas RZ/V2H(P) SoC variants.

-- 
2.43.0

