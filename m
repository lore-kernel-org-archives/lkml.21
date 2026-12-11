Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997526;
	b=XYahKWj43z2kYgtqAirRPO06I3fZjkXBfEILcCu6tJ8Y25+KrwZnBY22KEC9sAGWKdZz
	 5lK91S2JdXEysy9Wt3VDtlaWj857NrRJOaEqY0FhozYTtSM/HT736wv0SOaqIlrE9UtpB
	 y0o6Mw4AmT//5otCcV8zWOksl4cDBj/tkMwDttcnmyUJ6TV8SkEAo5QPpA7RcdjlaiDMt
	 EUEmEdDT8QgmaTe6v4q2WZc7inS8e8IO+9vcL6V8tM6/QELijQ9NrKtPicd55LeXkm+Tr
	 Fj1wGzNda+P+yCf5SJbQJ2KC7wSm94tmCCx7hnwFOt5SPy3AnplnVBikD9ceSlwN59w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997526;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WyinFRh9L1jqz6Iow/5b0Bjlu3MhhFMMHaVOrtT7rU8=;
	b=B91P2V8MH9Ca3eE6N2MXCxdg4PVmIa3q9jO93iTFJjjYId6ykr4WJHNN09wBiAgRPRLv
	 r56sNOMxi/R46bHOCeLpXucQWvw4IWuq0zvunFghYd6K3L5SoBn9rSi4yobxJBnVMt0jd
	 13CRXNpFQNAu8wKNpSmxBTogi+SwF8ImIrC9P2ndp3N0MWis1aD71b1wv4AZUI6U/UX9M
	 sIB1/QrX06ocIvY5QzLfubejnXmM73mcs5pDmIfIso6xHq3cWnMPvKhWwGjwSkxBC6Xdl
	 BKBVRjSj2pVGqmkubYqHd6Uyu2IaTKoBcoGXfOCmkgxMpEENBjcakWT53D8abtbmKAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qebl01vX;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9E02606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:58:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9E02606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qebl01vX
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso6873545e9.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 05:58:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796997524; x=1797602324; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WyinFRh9L1jqz6Iow/5b0Bjlu3MhhFMMHaVOrtT7rU8=;
        b=qebl01vXrZY9SnaeNN4Ql98StOm22n3zpkQK4UOcmna6Cahsp9Fvq+2c6TmRxR/Gpf
         6nH8HgPjtQWaD64AmX2W3YfpfvPzCVNcT46NiAV2tXEtZgLd0hUUxkZfhnTItKdaTs0J
         pbY9aWKg89dUZpA/PAIJ2KaBfipdNLbv0l8GlDtJFEFFjKoK/0fV7AVDAsEQUdwedY27
         hbZwe3uad1rxfK5lBhysOh1/1SY6+B5u6rmuLRFHMSMUxSjjYrGlqwdULAGv5svoDfhc
         n5NsKw8MCjDgW53HTNgC2RWXS3iJsxNyrPJsSuoQAZgu9wgF2mo+SqQbIbUE3ykIBnJ4
         DXgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997524; x=1797602324;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WyinFRh9L1jqz6Iow/5b0Bjlu3MhhFMMHaVOrtT7rU8=;
        b=lrUQxnMG+dcFe7o1hqwT8Gphg9XtT+JsaiHbMMT1gnCThftjJAFcD6IKrDSVqdnhVO
         M+hLRwmzIiQLY0T3vFWtZQ6OkzmZzKeouRmARA1Mt9iWnOlYuGHh6Q8Dx1Di1sUKydmH
         lPp0U1/frw9MeHAG0Roy7tFYTSxisrh1EXjAiRVDfMxnwUDH387nMREGbBIGKFHXJ0e0
         ALRYsEkekhUlLBWLlxsVmfA6TiyW/6ZAY10otg/h/Za1xN/PaAnkWxeSi0oXDrFRDpHJ
         Tvm/24hofVPgZVAtyZYqeqZQKLTXQ2FUXVVYrOYRHpQ6o1nvMpwBpbdfMk480GECoCP0
         4Nsw==
X-Forwarded-Encrypted: i=1; AL+hErE1DQ7cLk+Xb7s17w3OP5zFCTSCmwJlWYb8wvvBPzv/Yihnh6iZ+tgl3jZAVS22aVMpLPISjdOO6hxF+xI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Z9jhT117tLbWYiOlxwggJf43MeF7S7u+COFvpQI5xaEx6clBf
	Ge3BhOS1LaxAJOYR17qu0kHSxtRFaayHzx/GMVPwSeemEYWmvNF1xpeK
X-Gm-Gg: AZFdTZcC9nnwLnBdFtxuWvSAwzciHwICbPbIAMAkvN033rUkLMn/wkHdyPcmH+kzWqU
	qElKNzi/7scxRkWSHBgaB7J2JENWGT28cc2m9kjBTXfIJY8gdnFuwBYJ6PR5fzS3e2VDz41qole
	aqxpLe8CgMMr5lmbiZr39OKMke5yujyWxeaxPA9kNCQlkMl1KRfzkSnMkeqKw4nUHD7kwQncKid
	gUOmHD/6IfPN+lM6mpmY9ujJaqXeGwvPAdA89H2tscH6DINj/vciicJU0dYJntS1XRjjqPCjD3P
	One+RvA10S1pdroiFPbakG1BuEg6PHkUhQkIhGvGxA4YAqEPTKo8hEEnuBFbsiKK96YT9/ZXOGz
	9x6tlLtrNWSpJgNZtj+0Bo+evrHdqQsrt51EA9QT3pYBsEa4Hj2sk5i+JR3Dh16zXSF/i2+LBrE
	4C4OExNB93zOje+6mtj0/3LNSJeLHIpFNG6IppSMyeDHyeqq3gwH39Zmoij9utsTU/5h4ddZNgB
	11kEeRaBZB+17nsMFn8V02w2VhBmv88vRg2nk6emqHxyKRRfsQVgsAOvhzvgkiEi3AcWNtVUCEH
	bE8QaViOE6pD9oQykCsKLB3uMaT/XLk35LAiM+iAToscOAbPaio=
X-Received: by 2002:a05:600c:46c6:b0:4bb:efbd:20fb with SMTP id 5b1f17b1804b1-4bc27baadd5mr53452105e9.32.1796997524307;
        Fri, 11 Dec 2026 05:58:44 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28b2dfe1sm42448275e9.4.2026.12.11.05.58.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:58:43 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Daniel Palmer <daniel@thingy.jp>,
	Romain Perier <romain.perier@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Daniel Palmer <daniel@0x0f.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Russell King <linux@armlinux.org.uk>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH v3 2/9] ARM: dts: sigmastar: breadbee: Correct regulator names
Date: Fri, 11 Dec 2026 14:58:30 +0100
Message-ID: <20261211135837.1216279-3-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211135837.1216279-1-angelo.compagnucci@gmail.com>
References: <20261211135837.1216279-1-angelo.compagnucci@gmail.com>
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

From: Daniel Palmer <daniel@0x0f.com>

The regulator names had a "@<n>" in them so the dt validation
stuff wanted a reg property. Fix the names to match what the regulator
is for and remove the "@<n>" bit.

Signed-off-by: Daniel Palmer <daniel@0x0f.com>
Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 .../boot/dts/sigmastar/mstar-infinity-breadbee-common.dtsi  | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/arch/arm/boot/dts/sigmastar/mstar-infinity-breadbee-common.dtsi b/arch/arm/boot/dts/sigmastar/mstar-infinity-breadbee-common.dtsi
index 507ff2fba8372..99f5a5603dc7d 100644
--- a/arch/arm/boot/dts/sigmastar/mstar-infinity-breadbee-common.dtsi
+++ b/arch/arm/boot/dts/sigmastar/mstar-infinity-breadbee-common.dtsi
@@ -7,7 +7,7 @@
 #include <dt-bindings/gpio/gpio.h>
 
 / {
-	vcc_core: fixedregulator@0 {
+	vcc_core: regulator-core {
 		compatible = "regulator-fixed";
 		regulator-name = "vcc_core";
 		regulator-min-microvolt = <1000000>;
@@ -15,7 +15,7 @@ vcc_core: fixedregulator@0 {
 		regulator-boot-on;
 	};
 
-	vcc_dram: fixedregulator@1 {
+	vcc_dram: regulator-dram {
 		compatible = "regulator-fixed";
 		regulator-name = "vcc_dram";
 		regulator-min-microvolt = <1800000>;
@@ -23,7 +23,7 @@ vcc_dram: fixedregulator@1 {
 		regulator-boot-on;
 	};
 
-	vcc_io: fixedregulator@2 {
+	vcc_io: regulator-io {
 		compatible = "regulator-fixed";
 		regulator-name = "vcc_io";
 		regulator-min-microvolt = <3300000>;
-- 
2.53.0

