Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797189474;
	b=0wi19eCum1igkAW+7+FvZN99AZCcBb9lK2GmsCQeqQoWoWaqwRJ+kGP+dapm08d3b5eI
	 I2Y56PNODrjcyTUA2cFyYMQ76rDwYlDbCg64v2CctjSwLBDogpdcsWeK1WkbIwYOe1y0c
	 n6wpfpgkFzgMciV5AWXwxFK7aRxgZQ+mLf3qBcI6BmL7HeWFYOWQQ3sURsHnoR4rlxOMY
	 Ps88Y51n2Rdu8KUm5vvTMg5qzZ+3Gu+W+N1W8E/hhJjtfdq8uKBqvv8NtPVYucPiKc45F
	 wtUgTm79e9s8jZsmKQqRqfaCYsF+zXq/YTnQgaXade/+fcAHTzky8+BdUb4UfkqfOvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797189474;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=7SX2aTY8JYrG8xLBotg9MbuRVdWgI5/gmOg+v2eXOcI=;
	b=kuj5DuOEonp56z9gqmD26xSCCsBgWIyGn+kpxPdUe4cdaCIGlNJBlHxj0h2H0JzLStjK
	 vzFPdlJ2P+QOCNeZboZmuabfNHlbkoC/ZWDohSHUbr/qfI1BXMo/lRp83My//9PFhYbu8
	 GowXEYjfCYG4akU/4M8bURX3mmOdFsTXfo2I7qfmZaPpvqgkzeNGMoYcAN4XstMabwdYn
	 XQlLFH3D26i9AcA1R7Srq5VtvQ9XWLNGc8JfS+5lbfPvBIa4ca9vdOm7AIpdgehLK47wQ
	 Nvgb4/tL0OjQp1w+XIYL7qu/USo7A4ybTyzia60IjxAqZDtagC/rVU6e0+j6cPj112Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d3K7mOBD;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F01E6606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 19:17:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F01E6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d3K7mOBD
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-389c0b3ede3so190586eec.2
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 11:17:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797189473; x=1797794273; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7SX2aTY8JYrG8xLBotg9MbuRVdWgI5/gmOg+v2eXOcI=;
        b=d3K7mOBDRi8RcqwOP9prR5S9mYpBR09SnZ77NCIDUaXdKrfS6uLAP3b4bAFSaO50FO
         Cxx+C5WWJeazlnEoRMrZ+x0BXf+OaCyIxnWgkAkTfPh04bEk1soBPGOuFFPYlUdLLoVc
         HjvExVqezbdf3+Ce5b3uzNXUpiqAyvqcM2cljWh8UVrDNQaGCHvbhl1jWQ8vIbf02otZ
         JCozvNtcOXCbcCQ3OqPY5N6bzjS82FctvfpWaRv9uznKrslUTUolgU1eC1jFgED6yNUa
         egYc+MdEu0SFOc28QWo2wuSx7dRgrCROUE5LraLsW61tyqcQdm+tAi8Dr+AAkosiWbvw
         wBgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797189473; x=1797794273;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7SX2aTY8JYrG8xLBotg9MbuRVdWgI5/gmOg+v2eXOcI=;
        b=vPfYyNwcolFOHNXs2ER4rCB2Bztxd+/GAGMv+ID6xqPGUaJqPPAg6PAD+8YSLa1elz
         /230u56Piyej056mGnIz5vk2vXAt2j69yfxcOOaeP4kkpftiZLBr9z74JqmIgns2FkKy
         1c1QYGIJuJNgZvfu4uZH3BuSh3kh2bm2bdZEpyeSlR43p2hu7qo/gOcCjDpR4l1pMAe2
         G0f9CKbVo/l/44XrfTk+gpbZ6MRqsmTYJ8N50/E9fuNlHBENp6qWDA5VHLptDcBF4Vrh
         EdxykIWHYpHaBtNGPbESbi1TicMvKPB17fzFjXo/rHI2JriQgygUOPKg75H5rfD5ULVB
         oYSw==
X-Forwarded-Encrypted: i=1; AL+hErF+fvaQ+rC47GqKpZ88Sz33s/scXWJUgDkgvi9PtRRawi0OIry5kE/CZa6+4yOZLt+9wP6iIU434MGE0dM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGevJuB5aA1VlsDdT8JSuBKnpqoA+uHLTsWlbxjTH9zzPbORkxe
	TeI4edV3JHTgVeTCr8MGYQNCakyWQu71ARYG2G0GANPnaAZUfrRIccNc
X-Gm-Gg: AZFdTZeEtSTzIpDa0o/flGXuP3t1i23aDl3gdpflTlvN62/bQtCF6CNCixbmfQUW0IT
	avTHa9bG8HXEdssEfR9v9MDTIESZeoA0ZtXLdTUKrlZ5Ic7N3e+efX2LCCod9ZHWk1k9o5iOsiQ
	eXTTQLMioe33UGKchN1arJutt45EMlZQSOtFEwVUsj6NWIR/biYrl+u7t4gFdrbQhH7wK/c7Xb8
	EsbZ2eWIqVsP7lhrkwZTu/M0Ppj2C8eSzoxdEyGgT5cJVLMPhmvyHHgNJd5+Pwrh6+Y4CejfL5F
	xUXVvXdeFeI44em0hYQq9EukA6+xRgeXWpnbATxYGzVqcFH5YIcBLlI8zW/LtCV/yBEUWXrGNQ6
	Dl6mGIPBQL6hHddfRy50WIKeyESlWVE/COm1dzr58we4QeoqiMjV3g1yLAY6ShDEBzBoIv0WPiC
	qnpqfl/iMteGnldCxS3U9jCkB7d4ay8NoTwt3oK65QnLFMBz0rK3aZDbA332h4+SVzM4ne+XXes
	1FYteihrzJcxGuHXlJ2SRThoCWu2pNcz/sM2/NCsDroguZiiCcCmuG/UAqpuhlDlFmOZW95qC3j
	bOE6tpoA+chEV0qOm29eE7QnKmT/VULB/YLKFGd1GQ==
X-Received: by 2002:a05:693c:8210:b0:386:c9b4:86e9 with SMTP id 5a478bee46e88-389f483b28fmr8444949eec.2.1797189473004;
        Sun, 13 Dec 2026 11:17:53 -0800 (PST)
Received: from [10.192.232.252] ([2409:40c2:5047:a832:160b:ae75:f668:e740])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f772f97asm22589134eec.28.2026.12.13.11.17.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 11:17:52 -0800 (PST)
From: Bhargav Joshi <j.bhargav.u@gmail.com>
Date: Mon, 14 Dec 2026 00:45:48 +0530
Subject: [PATCH v3 7/9] ARM: dts: ti: omap: am335x: add board compatibles
 for nano and pdu001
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
Message-Id: <20261214-ti-omap-dts-fix-v3-7-9d26a909f619@gmail.com>
References: <20261214-ti-omap-dts-fix-v3-0-9d26a909f619@gmail.com>
In-Reply-To: <20261214-ti-omap-dts-fix-v3-0-9d26a909f619@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Aaro Koskinen <aaro.koskinen@iki.fi>, 
 Andreas Kemnade <andreas@kemnade.info>, Kevin Hilman <khilman@baylibre.com>, 
 Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>, 
 Mark Jackson <mpfj@newflow.co.uk>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-omap@vger.kernel.org, Bhargav Joshi <j.bhargav.u@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797189380; l=1387;
 i=j.bhargav.u@gmail.com; h=from:subject:message-id;
 bh=jW7sr5jj3bhRcZ4V1MpuvV9adrhmBatk5n3S4PSQJ8A=;
 b=JI3gABtxgPcTrzyYhMsaxkcgkWe26+e2jRrUysFvtIGPkIoJLqel1jZuM8ulthLTd0g3AL07S
 SOqEOPeO9cOACuGTHOAot5WPiVMGIq2LcoHG7VTkAZiYIASxn/Qxa3J
X-Developer-Key: i=j.bhargav.u@gmail.com; a=ed25519;
 pk=IqNDwUZKECEA+n8wXctFLBbYL9NhFstZNbOznm/nX1k=

am335x-nano.dts (Newflow NanoBone) and am335x-pdu001.dts (EETS PDU001)
only list the SoC compatible "ti,am33xx", so the root compatible does
not identify the board. Add board specific "newflow,am335x-nanobone" for
the Newflow NanoBone and "eets,pdu001" for the EETS PDU001 keeping
"ti,am33xx" fallback.

Signed-off-by: Bhargav Joshi <j.bhargav.u@gmail.com>
---
 arch/arm/boot/dts/ti/omap/am335x-nano.dts   | 2 +-
 arch/arm/boot/dts/ti/omap/am335x-pdu001.dts | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm/boot/dts/ti/omap/am335x-nano.dts b/arch/arm/boot/dts/ti/omap/am335x-nano.dts
index d51cdd6e1ab40..40e60e0abaa87 100644
--- a/arch/arm/boot/dts/ti/omap/am335x-nano.dts
+++ b/arch/arm/boot/dts/ti/omap/am335x-nano.dts
@@ -8,7 +8,7 @@
 
 / {
 	model = "Newflow AM335x NanoBone";
-	compatible = "ti,am33xx";
+	compatible = "newflow,am335x-nanobone", "ti,am33xx";
 
 	cpus {
 		cpu@0 {
diff --git a/arch/arm/boot/dts/ti/omap/am335x-pdu001.dts b/arch/arm/boot/dts/ti/omap/am335x-pdu001.dts
index 9f611debc2090..c36e1b7922c9c 100644
--- a/arch/arm/boot/dts/ti/omap/am335x-pdu001.dts
+++ b/arch/arm/boot/dts/ti/omap/am335x-pdu001.dts
@@ -18,7 +18,7 @@
 
 / {
 	model = "EETS,PDU001";
-	compatible = "ti,am33xx";
+	compatible = "eets,pdu001", "ti,am33xx";
 
 	chosen {
 		stdout-path = "serial3:115200n8";

-- 
2.56.1

