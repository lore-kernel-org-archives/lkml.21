Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997533;
	b=Ii4YUdHNCIlJWiHLGDFnM6Ki7l+Ssm9Dap6iPYIuzWswClxCzWJAGLbdeeg3Grtmp02y
	 4/vIXunoLqtCWs+cB/3wihIeZHRg2NR1MUZKTiLrnNk1uxNeX9ABAcL+BVghAN8qg6KKE
	 9kKoeXBIPUyQMBcsDZGqDY3snVrGi25ah661liVL3f7Lva5wTZbZwPrT6GAEUIyIIgFuQ
	 LAdPisz3R05s27OdRhLlB0AALNRLsL7hMp33v+y9mG+IKyYqmb5f3QfLZDyZe82cSt1P2
	 8AUcZmhtasVX6UxvrOjeQLEWfUH0W4s28GFXI+M011p/k0zqt12TWsdgX9PhEQCz5Kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997533;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Cpx9rZoOOtFyiZ9r4mKHsHCFVHdoxHuatlorxFbcECo=;
	b=tA8qv2YjbG7dh9EQLKJLBHG+gW3kMImRINjLVj6UI157zC4iTs/uTWHJrnRYNcEVY+6e
	 Augg6voIYJGBeEvI5WvE/sajRzcleC0+ltaS4pubmAS2hm9cfJbGJLT0qCs0tMCQNbW9o
	 zw7KN4P+ixXeqx87XdApHuTEsljePK1i2yjJ+V9LFNbNEpvBddF8agWi8GYYqXO5T6aoN
	 FQ6FfjXi7tu5TFJTssuV5fMJcgTAr/LfzPx4yKKAUJbIW0XD9GbZm5L9dMi2xfZzXPRPQ
	 LyogDVE1fmGu7CJxYetwalDoPFdLzpXvJh6iykhvR8ZQonChwt/S2Xp4oNJvv8JKkGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T5clPgBC;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4CA7606A695
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:58:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4CA7606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T5clPgBC
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc309cb7afso48755e9.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 05:58:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796997531; x=1797602331; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cpx9rZoOOtFyiZ9r4mKHsHCFVHdoxHuatlorxFbcECo=;
        b=T5clPgBCzXTgS4DiMWwTjaaNRdeqJOYiZ+nU8cL+IF7l5PgX8LLPDFa1xn1Xgn3DSD
         yY4BiXlbvjVqWV/C+KZCLZ3LRf3mx4pdOBf84b4LUQ3g1VG/BmFFU02N6VGlEwMrMoUw
         dR/1L/xcNM7xk0yDbIkZ+rAM67YQxUWB3f1GLYqQj2uUtKQqGYM9GZTchKRCboMx96Uo
         a1neDGBNL2A0FXzi+j/J9ekia2p9XE9u2l3+EfnemGOjRIOiwzAkDGA40oSG4Zs00FAg
         uxvw32BRFBSXHH10lQIFohPT074s56SnMDoz3b9Oi40JJQ/L9933HlgKFaUSFhRi+42r
         S7hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997531; x=1797602331;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Cpx9rZoOOtFyiZ9r4mKHsHCFVHdoxHuatlorxFbcECo=;
        b=SgajnOR+xk5/8ArfVd/aOGKIrrWFfzIU/Z2ajc0TA75wJR8p/qU4V2onWZSvH48XWA
         yJFCan5PUQLK6+R+Nrd2gTCgc0tBhNkb3N9nTeA3mSvgfIJvG2PnTTuIHp4Vsc0YVpR5
         QAq6RNcydZj2H3VR8X7AtPgxyKjorK8ZxIFPkiSY93i124pdl/fpDV+07oBUz9HyMoDf
         NLSCaOqqLVGP/Ltxbs3Ip16/G0SBR4vS9XwtLZt2duRNc3hwz0mIgX8xx7SPQagyMzhG
         dGiOQIdnCLLQ7MfgeIIG/FgZQNUTDC2zLFCMrppx/UFnVhfCvK5x9QOrleCoSXnRRDfz
         lvzg==
X-Forwarded-Encrypted: i=1; AL+hErG472KSWS/12QJuwl/lb25EKDR7g+JKJrR1L3aBePtJzO7/k7kVWVTrXrnHr6YcLnVVwkKtZBgtTeX40WE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/grGIgKHgGgwUMXGGQjD18hu9z6NBqkjmD2sd1e81oUYRm6NQJ
	y71nOTdWItKdU2e8EuFQ0vSYjuV9lbz+FSqyG9hId43/edETFCJlS7vX
X-Gm-Gg: AZFdTZdyuGOUuGPMtn9TFLD8taGR1yUXEporx7HKG7Wqbftdn0fjvi/o/+K6elO4pWb
	z53ZG7VMxuIXANjBIgrWToninDnod/i45jUD22BQPb9/TrSG3YuMZuPlrGQV5s8xxVFHM4i6H0P
	Wc0JLWlTPCsStLAmDxbnWgAX6hmOYE1/ZrK6mTWbYWhp78szkhEhDFOVRVzB+F5xp4F9thsg/31
	FIMeM04ZvS0qsUzYP9ukkW4drnJ2nF6qUuWqr0vX0IqyX835RKVv/ogn+ekJf8yfd0NwaBluRN1
	/8gN8xjwzpmOjfkcfK7dnGR7/WbaGsTl2GZZo59T6/XH+0/S9KsKkIRW5vNMr/pdb7JojhtqLet
	+Tr9gLc2FvC/EUh8HeOzXMcII/vMwC8n0H/8JPLodbFIDDBZXWO0YABpKZCqkCSiXF4j/+osX9F
	c7Xdr4sTKC1SBUrX2Wcfd3gt3BkzlqoND/Ne/uIf6Z1HfjF0zwzgtZwR5DF1YaMSlQm+GEi2mrt
	t21goSR6itBSgc++S4eXhzPVoE5tPDx6ITky/YOqZtuBA10rQLBK0qwEjbCpcWSEIgsPMqL0x4b
	R4ZQOm0A/+NxobyGcJomBRrbOrxYsV4Ad4KkrLtAkgmnXWoasPU=
X-Received: by 2002:a05:600c:8519:b0:4bc:1a45:73ed with SMTP id 5b1f17b1804b1-4bc27a543f3mr53835855e9.35.1796997531150;
        Fri, 11 Dec 2026 05:58:51 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28b2dfe1sm42448275e9.4.2026.12.11.05.58.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:58:50 -0800 (PST)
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
Subject: [PATCH v3 6/9] ARM: dts: sigmastar: infinity2m: ssd202d: Correct memory node name
Date: Fri, 11 Dec 2026 14:58:34 +0100
Message-ID: <20261211135837.1216279-7-angelo.compagnucci@gmail.com>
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

Memory node name didn't include the address which was causing
validation for all of the boards using the dtsi.

Signed-off-by: Daniel Palmer <daniel@0x0f.com>
Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 arch/arm/boot/dts/sigmastar/mstar-infinity2m-ssd202d.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm/boot/dts/sigmastar/mstar-infinity2m-ssd202d.dtsi b/arch/arm/boot/dts/sigmastar/mstar-infinity2m-ssd202d.dtsi
index 176e10a298968..74621a7628b21 100644
--- a/arch/arm/boot/dts/sigmastar/mstar-infinity2m-ssd202d.dtsi
+++ b/arch/arm/boot/dts/sigmastar/mstar-infinity2m-ssd202d.dtsi
@@ -7,7 +7,7 @@
 #include "mstar-infinity2m-ssd20xd.dtsi"
 
 / {
-	memory {
+	memory@20000000 {
 		device_type = "memory";
 		reg = <0x20000000 0x8000000>;
 	};
-- 
2.53.0

