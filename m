Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997529;
	b=FrnaBRmQU5IPEsPv7ZVWYpbxYP20x0seJqmCR8vmhqkx6TDoxCsR/7oyIeTGrV+eH0YH
	 u+wFNPxK3St66NVDvmJ0Y0lFcxmVVcsEZwv/eDrIlx9Nl1CxWy78/TmH8eaBJZZNhfa/C
	 +W7ytRxjXADiPWvLQYb2Jhrnpq5D9nrGaFDvarlx/bcT331fOKo7HDouw02OrYqrX5ZX5
	 ahN3wwyLtUT0YA2XZZ11BZmjuhZlavLryK9IICSrxsnWEEuxzaQJC/mJ+qGJaogepd8vY
	 VYDDLVp0C2DW/oMXXZRklaAcXNfdZFROhjcEWTompQZoJ4UCKNRSiPNcAecEAS5slBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997529;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NsmtBKeSqBP925SKgMHdxnNOCeCbZZBCm0Oy9kJAc08=;
	b=LGcTov7vEsQU575mZxKldcuZw2PhnDWE1B0PVmrQ9LFVPkqejQkReiDsUwLFux8xWpow
	 i0RGHAvr9NzCRXi5RYD1bsDEq2FsnfMhPgJ6rj3bRV5zvEWD5bcdhwyrjfjR+1IyzfveA
	 y96adw0fT36QtztBhzDI5LMuoC5nKwc9SenWugj65a46CQbfCcl94et6/fYLDCI8+ReGf
	 t9sIYW+ObdtdSjMnHRlVi3IlAxOqfZ7gVRNdkjouDlws+Q+ki6i2WT2VebzF6++ufvfFQ
	 5/dRPzOy3ZROQpjHMzA7emWdjVjylDnA9cwl2wzJv4DD0DsjG+FcUGytGptfpJfA06g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u4m5DQc+;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4585B606A682
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:58:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4585B606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u4m5DQc+
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc20334795so8506605e9.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 05:58:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796997528; x=1797602328; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NsmtBKeSqBP925SKgMHdxnNOCeCbZZBCm0Oy9kJAc08=;
        b=u4m5DQc+/LRemo/CHMyVqkwI0FGC9QRGEi/HvlRC76BrW2sAel2jSeu7Vtl/sSXswY
         UawRovrooWMoYIOcLxZM56IXFVvffMtCcJXk9Df9iopW1fOl3t6Jc65CuJlTbYEjQ1jq
         UidiTU/R/FMxzBCpbA/1cgQZJC/ueCd53q7GLwsli01J15QdtnJNQik5dGm35HrTiwd/
         bcWpUgUsC5NohzY82Q9fsuQGZGKKuUGEtUV7z6uTpNEBehuNaLnvpnASbnA6v+OoSy0v
         LBWyLkzqLUwUtVHGOYDm/u4Ar1oCZUcB2K0i3wAIt0MgYs9e7dgXJwORP62wh+sFACPg
         ki6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997528; x=1797602328;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NsmtBKeSqBP925SKgMHdxnNOCeCbZZBCm0Oy9kJAc08=;
        b=mtpET+LJ6LhG8GDhg3naW1z1kKTVtFKgTjEJp1XBZ9/OMqRYu/5X5gsGGV9ePg2vGh
         KxSPBIyvh7O56V5yiXUqjCUaDynp8sQdbn7CC68c4bYlh/eMEvfM/d47MULQEw3LuAlC
         yF16d+PpYm2Ct7dRI91O2iCuQCa2fCSFAFygPzFvBs6faqeb0G5vJ5r09BBnRf/sRN91
         o4qsEOnI5A6AvKTWJWa2vP9rqFyECabP2J9g3yJpA7rcx3ViKHrgnMJDI4HNYgSwRaGb
         z9srGYygSF1MoJneeN/tc9GqAQSxEA2L0HqSRiExKzdhakyChYyXRzfvRyE1YStyGEU3
         p+Jw==
X-Forwarded-Encrypted: i=1; AL+hErERr7lkn5h1AsJbweYDYJp9xQ45Tz/g1Hsg2gGlZKBxJZMNiwNcJRJY+TIiNFNkKzqdklFJJzrXvmyhzKo=@vger.kernel.org
X-Gm-Message-State: APuU4Z9B5a9PR4YVHPLC1u1pR62C7lSb1MV5a7rymJegelr2Oxde8SAd
	PriL3+96lZGBNw875MvOw7U7dNHoNMdBWVhU53WkxXbzKZ4JGp/n02yk
X-Gm-Gg: AZFdTZflxhfyztmUnI8oxKg8gGA8t94HXdjBHH02l3fqomWIIS2pyXj3YEod3dZriw5
	H0KZ+PnsxoNpZZ7ux97DErvZiY+cobcGyGPqQqvR0es30+1fn7FEgbO5dbk1k/UIvCVr0IyDMpP
	bRUuGFTyUnXppnAU0uHoltO2j9HnH3AVTK4E0NfeYQ6imR+ULaz4EsdCpcolQNIq7FBQ1E/zxf9
	oJG+YV9xTp3b/K6XKaKeDoyhms53ul7NOeIKsNblk3EDcoDzxGJ4+3bX7qgiyg2U0r0NHdnTl0J
	cSEhF9FdWvMqLqR3hzoGNLF/rYL3/idG3yWeF/7YfL+iJPqRilFm0QGwwjEWy8fPSePsXpprH/5
	jkR6DhDTtMnwQkRrzo19CQ811TWYdGWEf+b30S/kA4EOYSDguOzfXtbl7qRkk9ElZtRB8rKTwS3
	/mXSjOoUWzI85z5lj1i5EgGXmOJUZ7zNK1Uhp02BmuY7jU3nQPETty3+KL5GkWsiu0LBn8hFi9y
	GZqgP9CxEWXH7H+8C3D6aZinFcX/4+E5RZr1ARWUJte/vn7Jy7PHqLu1B61wWgUyMCD0mFZVZR1
	z8h2Xfc1jkt1otpqu7/4mR64qO8VJM195+fbA1ycTWvesgq9RW4=
X-Received: by 2002:a05:600c:860b:b0:4bc:2600:b6e6 with SMTP id 5b1f17b1804b1-4bc27ba7409mr50061575e9.31.1796997527756;
        Fri, 11 Dec 2026 05:58:47 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28b2dfe1sm42448275e9.4.2026.12.11.05.58.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:58:47 -0800 (PST)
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
Subject: [PATCH v3 4/9] ARM: dts: sigmastar: breadbee: Switch from "activity" led trigger to "cpu"
Date: Fri, 11 Dec 2026 14:58:32 +0100
Message-ID: <20261211135837.1216279-5-angelo.compagnucci@gmail.com>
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

The activity trigger exists but is not documented in the LED binding.
A patch was sent to document it but wasn't accepted.

The intention of the LED is to show if the system is busy or not
so the cpu trigger is good enough so switch to that to clean up
the warning.

Link: https://lore.kernel.org/all/20210923065500.2284347-4-daniel@0x0f.com/
Signed-off-by: Daniel Palmer <daniel@0x0f.com>
Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 arch/arm/boot/dts/sigmastar/mstar-infinity-breadbee-common.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm/boot/dts/sigmastar/mstar-infinity-breadbee-common.dtsi b/arch/arm/boot/dts/sigmastar/mstar-infinity-breadbee-common.dtsi
index 71da10d9228f7..0f03f471a344c 100644
--- a/arch/arm/boot/dts/sigmastar/mstar-infinity-breadbee-common.dtsi
+++ b/arch/arm/boot/dts/sigmastar/mstar-infinity-breadbee-common.dtsi
@@ -35,7 +35,7 @@ leds {
 		compatible = "gpio-leds";
 		led-red {
 			gpios = <&gpio MSC313_GPIO_SR_IO16 GPIO_ACTIVE_HIGH>;
-			linux,default-trigger = "activity";
+			linux,default-trigger = "cpu";
 		};
 		led-yellow {
 			gpios = <&gpio MSC313_GPIO_SR_IO17 GPIO_ACTIVE_HIGH>;
-- 
2.53.0

