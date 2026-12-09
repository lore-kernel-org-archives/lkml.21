Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796811870;
	b=crT2BHVWvTZWS0KmsHYK+ZKduwilDrw9pHwHU8ee+NP4QRKoypPJ65T6d4sUeeTvKBP9
	 jNkW4+30MeT/udRbAMyAr1x12D0JQF12S826OwXk8TSo6ltGCR2u+YNF+cKjo3gu/tBvs
	 kBmxZPXM3MoFmz/jWNEKShPSZCtBv6vVM0ljheGCpBQ7JIKL4tRCdWYfoFcFwi2bpv+hj
	 ui4ieeSSdoieysoPuCqcx+CWcls4fYYeSFRfW3njqQbAajeUD0ASYLr8y7nk3JN0qFBNO
	 3VNm8CQZx2Dbzm5JrMwiixUzRoPgstsDKfy9O2DzLnQE5nYjngM1QMO2J42Cu+VT+fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796811870;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=ozf54inZbjM/lYIXwnXpLHnphyitSl8wkS8A9Q1oiRE=;
	b=RXsqVcBzY5RuZwZDQO11E0cw7lvki94l6uaXAwibN8tThm7ab/WthKQ6e/sp9kpQJokI
	 xpOMn5lwfp8LoEb/UtLkEsIUKcrfbQ8OOT7mKQUsRca1szXI1VwYlHmwEtGbL/nsd6AVn
	 EnaStqgxLWXx+a9eMiIW/befG4L1qurSM3+sEN2njAF4Ah3hEGvcKsClC4LebuPNhh1zZ
	 puSG0D5zUUCVLv/ts3zYu9Z6RSr/+Mc/Yl/2f6KKrqOxfDBIuyXLsCYrYcN7dvx6djW9Z
	 iXy3tn7pkmKwsj8/C32Gijde3ww51anvr+qCWUlksEXO9vWaRT1GkMQx7UBxAxxqhag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RR9hH7oF;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEE8560A2618
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 10:24:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEE8560A2618
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RR9hH7oF
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-48e09aa5264so462325f8f.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 02:24:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796811868; x=1797416668; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ozf54inZbjM/lYIXwnXpLHnphyitSl8wkS8A9Q1oiRE=;
        b=RR9hH7oFoxaUzib1pRr+1j/iYdke9XH6wSWOztfHcqvfn/Ttxyln2ssKvSoTGO0vjx
         veqzOd8FIf3kf0KSj9BvcHkyA5wKAn8g1HbRIHdYVRsYNTbF4juNvaqBkaiWQ/kj4miV
         RNclIB7xdknrqaUTs1GmI25HyZkNGzIhnTYz6oDfvMq666qLY8RlLMBji/mxRmEG8/wl
         tEz3XOFoWj34dhSDc8AzX88hstOjbCGZRtgigInCPenJp5jQJ083bjEnryt6sX8hk6Ry
         0nqaA1FvRHSCefQndJt2WBsWIyMDMMZu2YrkenUMbf00GIQ4Fb12weqjNsYNpj2du6F/
         szEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796811868; x=1797416668;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ozf54inZbjM/lYIXwnXpLHnphyitSl8wkS8A9Q1oiRE=;
        b=gO6vSB59L4kIT6YRFLS/1tcX+coaQTLobigJhWtStIKMYXQpbdnKqEaQZW8EXqxum6
         wZjnge81zHT3b4ybiFr1YKOmE/IT7ZShtjnpV+4XjwYfkggV7h67CloumUgmZlZcYY3z
         9RVGyurxwA9Tft187EfKKdEOf+eXceHbwvrf8c1YRpDHwA0rdv9x1x5rtZr24feEYlr7
         AH4JmTwy8UvFkKd3epV2mm3Diz8X2kxt556hA1Hh0DJb8eFpBxadFvcpq2xEqVbhmTeN
         se/6FCAQIy7+jFvVuzTrlxmIstr7fcTaPbAeksFFRm0vL3sZZnGY2Z3D2a5UgKVTaV0N
         QgbA==
X-Forwarded-Encrypted: i=1; AL+hErFg2pnvbxSFYcM4IKLKCybXiz03fNsrB5bxJuQDMdj+89uUfU82M19B4hexJGPLtdJtmDOr+TML/CtUlMc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFgaKjx6v19EZrgqLbZLKHblLROVjxdycDpbMq14/Q7uIwqIGbd
	JmiRH8nWcSHzNvAP4pQ0Oxjcjt6HATQ1AaBZKAEuyZFEZyiALO6cSdS8
X-Gm-Gg: AZFdTZc+6mO6znHAh30lsdnj7UKC10ofOvgEiY94kdKOSLaPQ82W+j8+WH4tXT+WPqb
	7G7DmHHM5EC1LNXcx1vjLD+/H6xkre83icW7oJVdwze37jDSvSTDGnJPcEA4khliE34KNki9IOB
	DLnUNe58PrV3PssxtpoLUnrTJ4IqteX0dWigJr6atCBeZgk6TcS3x+XNlAOH6yf1ogcRjwnTK0n
	FABkvMP5kL6h2T5auZWHDaBtod1PNBB4OpCtzdS+OTy70HgtXjwjQFaWSvUF66aryfKY8Vds1eG
	01XNjxwTFOYu4TD+ZipnDgHiC59H9OFRjE6o66/FVgN5tkBM78C7Ju3FCks7g/N2FYkuUh7NyaR
	eKxfW+d8nyh3LHTz730tTMzVvxDol5byJk2411DqUnonWFc39Y2+NVMvAlFhtxuNVO6IDzsZGew
	VY2Q3XhJUx8EU3w3vE4FuU6PwRqUlVjbABjanrR0tcc1jW5OIelKIIlkCL+QIVADRWPekNeNHpM
	l2WNJVl3tVX25tudE3ZuznsU53h9rFrdjTcwxtZUAfLhskOLvaTu1Pb27g9fnpdxoBpz0IetMoz
	Vo73AQP9fV1V1ecKinlAlWQGugpmqWZ/As/HgnxzUZN0LmVpzne9s7DLvqvwQ6wYWnM/gRa24Cj
	qW72X9sJEr/ecdolnya+rC6G6LVnA
X-Received: by 2002:a05:6000:299c:10b0:4b7:6a63:89b2 with SMTP id ffacd0b85a97d-4e045b74f05mr3219482f8f.20.1796811868147;
        Wed, 09 Dec 2026 02:24:28 -0800 (PST)
Received: from ernest.hoecke-nb (248.201.173.83.static.wline.lns.sme.cust.swisscom.ch. [83.173.201.248])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298adfc2sm5275704f8f.48.2026.12.09.02.24.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:24:27 -0800 (PST)
From: Ernest Van Hoecke <ernestvanhoecke@gmail.com>
Date: Wed, 09 Dec 2026 11:24:21 +0100
Subject: [PATCH v4 6/8] of: unittest: Test fw_devlink with PWM nexus maps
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261209-fw-devlink-nexus-ready-v4-6-f3b591e01f1e@toradex.com>
References: <20261209-fw-devlink-nexus-ready-v4-0-f3b591e01f1e@toradex.com>
In-Reply-To: <20261209-fw-devlink-nexus-ready-v4-0-f3b591e01f1e@toradex.com>
To: Rob Herring <robh@kernel.org>, Saravana Kannan <saravanak@kernel.org>
Cc: "Miquel Raynal (Schneider Electric)" <miquel.raynal@bootlin.com>, 
 Frank Li <Frank.li@oss.nxp.com>, 
 Kieran Bingham <kieran.bingham@ideasonboard.com>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney@redhat.com>, 
 Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>, 
 Herve Codina <herve.codina@bootlin.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Geert Uytterhoeven <geert@linux-m68k.org>, 
 Leonardo Costa <leonardo.costa@toradex.com>, 
 Frieder Schrempf <frieder.schrempf@kontron.de>, devicetree@vger.kernel.org, 
 linux-clk@vger.kernel.org, linux-gpio@vger.kernel.org, 
 linux-pwm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
X-Mailer: b4 0.16.0

From: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>

Extend the fw_devlink OF unit tests with PWM references routed through a
nexus map. Verify that the mapped consumer has exactly one link to the
final PWM provider rather than to the nexus.

Also cover a direct PWM reference to ensure that it continues to resolve
to the original provider when no map is present.

Reviewed-by: Herve Codina <herve.codina@bootlin.com>
Acked-by: Uwe Kleine-König <ukleinek@kernel.org>
Reviewed-by: Saravana Kannan <saravanak@kernel.org>
Signed-off-by: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
---
v3: Route pwm-map entries to two providers, use a middle entry (Herve)
v2: https://lore.kernel.org/r/20260910-fw-devlink-nexus-ready-v2-5-17ac82dbe226@toradex.com
---
 drivers/of/unittest-data/tests-phandle.dtsi | 22 ++++++++++++++++++++++
 drivers/of/unittest.c                       |  2 ++
 2 files changed, 24 insertions(+)

diff --git a/drivers/of/unittest-data/tests-phandle.dtsi b/drivers/of/unittest-data/tests-phandle.dtsi
index f5d7ee072c90..1fd465bb8f79 100644
--- a/drivers/of/unittest-data/tests-phandle.dtsi
+++ b/drivers/of/unittest-data/tests-phandle.dtsi
@@ -89,13 +89,27 @@ gpio_provider_b: gpio-controller-b {
 					#gpio-cells = <2>;
 				};
 
+				pwm_provider_a: pwm-controller-a {
+					#pwm-cells = <2>;
+				};
+
+				pwm_provider_b: pwm-controller-b {
+					#pwm-cells = <2>;
+				};
+
 				fwdevlink_nexus: nexus {
 					#gpio-cells = <2>;
+					#pwm-cells = <2>;
 					gpio-map = <1 0 &gpio_provider_a 3 0>,
 						   <2 0 &gpio_provider_b 5 0>,
 						   <3 0 &gpio_provider_a 7 0>;
 					gpio-map-mask = <0xffffffff 0>;
 					gpio-map-pass-thru = <0 0xffffffff>;
+					pwm-map = <1 0 &pwm_provider_a 3 0>,
+						  <2 0 &pwm_provider_b 5 0>,
+						  <3 0 &pwm_provider_a 7 0>;
+					pwm-map-mask = <0xffffffff 0>;
+					pwm-map-pass-thru = <0 0xffffffff>;
 				};
 
 				gpio-compat-consumer {
@@ -117,6 +131,14 @@ gpio-direct-consumer {
 				gpio-singular-consumer {
 					test-gpio = <&fwdevlink_nexus 2 1>;
 				};
+
+				pwm-consumer {
+					pwms = <&fwdevlink_nexus 2 1000>;
+				};
+
+				pwm-direct-consumer {
+					pwms = <&pwm_provider_a 1 0>;
+				};
 			};
 		};
 	};
diff --git a/drivers/of/unittest.c b/drivers/of/unittest.c
index efabf7e2baca..dd41205e2981 100644
--- a/drivers/of/unittest.c
+++ b/drivers/of/unittest.c
@@ -769,6 +769,8 @@ static void __init of_unittest_fw_devlink(void)
 		{ "gpio-consumer", "gpio-controller-b" },
 		{ "gpio-direct-consumer", "gpio-controller-a" },
 		{ "gpio-singular-consumer", "gpio-controller-b" },
+		{ "pwm-consumer", "pwm-controller-b" },
+		{ "pwm-direct-consumer", "pwm-controller-a" },
 	};
 	struct device_node *tests;
 	int i;

-- 
2.43.0

