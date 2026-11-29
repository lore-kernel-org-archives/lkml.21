Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916952;
	b=KYqKBDTgPokUFxFlNo01r2NVjFgaaPLIBsLIcBWQ2X6astS0nXTPIzA0MEyr4vsf7W6E
	 iCnxEIUHZHLggJFcyRDBECISxChfsK0pMNCIusOz67856Xpa5pY9uR3z0hLyiRfb5PUDA
	 rdIxhBXA8d5fBjixqJMz4o5RzeboWQY3TK7mxDKRndfPYi5693xJOIQ3UcnMHvGZq7f+I
	 V6MZ0lh+3VN7P7cXZDrl7BU8VJ6Fgbuvi5bNjjtMTH34BJGGv8w/px+yUx6LLyWJiQ7hq
	 Yb+LOtD+JFJ5JMYvrotNgJYaVAt30TMoF0XhWFN87ySnYYGgqIxINFqqKW4hsl8Dovg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916952;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=efcsUJs10pKd7xBb4Vhm70nkt2vvo1YdPKexwxObP34=;
	b=0DNM3mePs41cg/GKVGHz5kV2AostTzmGYsdtq4J4XqPozUwmRd2hMALSdIZfIf1J81I8
	 BW+x14WKFXfH/tj3O27bO+C0i1KAgQfWB/UolxfrTx9Dzz7rE0CxsffP54xxoqCTIGrT4
	 Rl/5oNDVmd13c5lGpRDa2JdaPsnhgdANQrl0sreSS9gzlbLySVKH8weeq4TUFAF8Oo+sn
	 4Jnm/Acq/cTzSeD3j3rG06A+Uva0CY/E4wcdUmOHP/G6egFZKbS+FefC2GDAUS4tVoi+V
	 u7K000fVbPZ2/v6LLHgCYb7MjHLcTfg2G36GNVfX7Y0EA5vvyHsoDZwiDtWJD3sYJog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wOftVeYy;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BFF3606A6A5
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 01:49:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BFF3606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wOftVeYy
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso910537eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 17:49:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916950; x=1796521750; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=efcsUJs10pKd7xBb4Vhm70nkt2vvo1YdPKexwxObP34=;
        b=wOftVeYyNIb2wvkfELDsSo7J18SzhHIZq4vDJiU/PsSCP4WcbNlgG4iATIv2xjxWVj
         t+HStZHy3wnwYvaTz2yTZWR6oikmuzXjZDa04ImAYvUK9W0+dHiX6SWBfp6qW23zM/nf
         ADV2BfRL4k1UL6CBlHS9DSFQkUrOtcKni/8tq2E1SkI4hiv8k34Xz35LZFsakzUQUJC/
         tyhDcdnSVKSXMckfp9e7YDD/zxOAGIXdzoDOoUqTvjMXjDi+mfFOLAS77wiN6wYm5nhx
         nPwhu7tUVjppum543mxOYq3CK/hVlhrMPiOxL/813itcputUFIfLSlcPDvT5s1AKD/6U
         tzuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916950; x=1796521750;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=efcsUJs10pKd7xBb4Vhm70nkt2vvo1YdPKexwxObP34=;
        b=sEVfyTR8kGs6YmG15cnryc7HrSDdK984SXUHxDOIilVerm/JlXuqbWDT9CfrlzmS2A
         dvWfoAXFt+frTZbucXcmQStUpBeJ/WkFBFTwlZ23Hgkkf3OLX1kzm9ObOYB+dKw77e16
         aOd5ZwTs0Pj4Lb92DHU4VbHItfOjuCGVlXaO9Vdweut9k8Xo2BVMIiE4a0c96QIEAwVf
         BEcqDT2/SAwmFfv6pztWkodlZil5+5oXedB0V4yDYpsAOknSq9zX2WNArtk5l41QWX6C
         DnlbL+g2XOyVeSqt6JWdMx8J5ZwQIjkdbEOJf7WGX21kHnlLipmQmnbFZ99AvqwMDGZd
         2jmg==
X-Forwarded-Encrypted: i=1; AL+hErEj6zb8K/Cph1Umrs1u96DI/Y8qh8xt26ks4mmH2Kp7MMyLROEAhbB5I5UfAUu2FuTmm0sb4Fx3uGehtWk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/o0pNq3hOdz4iAPMnXY2BMYzMe9eOcUd6ZUjln/J1Ix9KYKqfN
	vo4gQ1wmHTwhIKw7qM/mKjqeJODQucnA24q6tJUdrZPGoxEXKTxKs0+7
X-Gm-Gg: AZFdTZcpQQsbHnaKirXJePo0wBBwJGE4w+GH/5CI/RdDAGnUIcFLZOyWMqJCvZ0L5PV
	z0ccf0Ym3ta7AEYnriF6Pg/6muo8ZVMUvvEW0BnLgBTXY36JOKAV5C53IOuUEWEbqB82gnjgb8k
	hQJIkpylKr4PNgg8CaaYCyiksSEMVhYDNEcNjN1trXGi8LK2HXHzvr98atf1UP6+pyMN+C+W9bO
	9AFB+Wwgy6QbFEgcc6TVNy+m5H4NqxWA7f8RkOrszKSNRvicAxX99slyRGcug7MLzv52PEzLOky
	LJEHrtwmjT1fmVorYi88fwVxrqniV9NP6FV89YTcCTbbMHDOeaDrMfpXmnfNFvagOkovl28+OnX
	ZEnF0it5S9FwAqmqbjj82+ICLHmV7FEqG1Bs93BZQFsNZUjFCtDr24C2/4bKfRqrGXyilA45058
	2V3EmjGb1OJWHeI+gKxtqQGviM1ARPR8DbjYiBoPTkas2vksL27b8SRyV5vxw8wfWyAl0lrvVXa
	6h6rAMnt2DPs3p6cSAn33B4Kw3XYNxnKTvamVFAVoSTq96R3zNuO9hK64SOCOjh9aTgcCmWrkfx
	qID43yYqhfPBxLIKO0xfLhZOxnjLdNY65gg1BtprVg==
X-Received: by 2002:a05:7301:418a:b0:381:3b6:6c3d with SMTP id 5a478bee46e88-38571417ca8mr44317113eec.35.1795916950430;
        Sat, 28 Nov 2026 17:49:10 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.49.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:49:10 -0800 (PST)
From: Akari Tsuyukusa <akkun11.open@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Akari Tsuyukusa <akkun11.open@gmail.com>,
	Chen-Yu Tsai <wenst@chromium.org>,
	Miles Chen <miles.chen@mediatek.com>,
	linux-clk@vger.kernel.org (open list:MEDIATEK CLOCK DRIVERS),
	linux-mediatek@lists.infradead.org (moderated list:MEDIATEK CLOCK DRIVERS),
	linux-kernel@vger.kernel.org (open list:ARM/Mediatek SoC support),
	linux-arm-kernel@lists.infradead.org (moderated list:ARM/Mediatek SoC support),
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS)
Subject: [PATCH linux-next 33/33] dt-bindings: clock: mt8516: Drop unused _NR macros
Date: Sun, 29 Nov 2026 10:47:45 +0900
Message-ID: <20261129014745.3375923-34-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261129014745.3375923-1-akkun11.open@gmail.com>
References: <20261129014745.3375923-1-akkun11.open@gmail.com>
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

Remove obsolete clock-count macros that are no longer referenced
by in-tree sources.

Removed definitions:
- CLK_IFR_NR_CLK
- CLK_AUD_NR_CLK

Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 include/dt-bindings/clock/mt8516-clk.h | 2 --
 1 file changed, 2 deletions(-)

diff --git a/include/dt-bindings/clock/mt8516-clk.h b/include/dt-bindings/clock/mt8516-clk.h
index 816447b98edd..4f8a35cf987e 100644
--- a/include/dt-bindings/clock/mt8516-clk.h
+++ b/include/dt-bindings/clock/mt8516-clk.h
@@ -25,7 +25,6 @@
 #define CLK_IFR_I2C0_SEL		2
 #define CLK_IFR_I2C1_SEL		3
 #define CLK_IFR_I2C2_SEL		4
-#define CLK_IFR_NR_CLK			5
 
 /* TOPCKGEN */
 
@@ -223,6 +222,5 @@
 #define CLK_AUD_DAC			10
 #define CLK_AUD_DAC_PREDIS		11
 #define CLK_AUD_TML			12
-#define CLK_AUD_NR_CLK			13
 
 #endif /* _DT_BINDINGS_CLK_MT8516_H */
-- 
2.56.0

