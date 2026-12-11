Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997430;
	b=DsGKUj4dsa1Zjd9fDGXwo6/Ym/UhNUINm0cuRCt6QjCKv08oSB9MZ/isf5Kn+v4qjPQG
	 IZq5jM8wrbDnISJNKlezJBPZ/7y20T01rTAdS0tdNAx4LUfyMFXJn/SvUwXSoLidYQsBq
	 //g1uV+LsDvw6hIiobhbx1DtvGKBfE7RsqPo02kZ5L8zpnnWfznAfaa7X64wFlKx+rO+a
	 RTtWwOJoGf0tSMLWW6uAqVP1N9qhb1u7Z24fkr5e0zut8jNLudBQAVyAPIOOm+4qijwhD
	 lMIe26IAbsxbM6SJo/Ry+SV5ealUFTDYqh/9MDP2MPr+7EJDPH4S+KGFqhI1MBsvR9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997430;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oT+SO3Grz+RECdBuXMeHjoZOh0NFjKAG/FIwSfOLmiI=;
	b=EioKqdCJRn6cAjD8nKqvf/7sIoK2m8pqPURYrYvg+M+mSCcCfP+NT54Vmp44GBFSv8rl
	 xkQNLTxrjEm+aCcFeFlrzjzTPQ2vPOTYbzL+USSufnlzbYfy0dc6xM2hthbkYWL1KmByt
	 pTRnO/+zw4D1exfiesk8mzwgvD8H4/QHR5wQXipYlpDVykyrDcGRY+jtuVD/RXGrNNZOj
	 jia+qsOOkhqwn62UGAaZa/T0/uWCofho0C9h+6YS47kqwXH55gMN5qyiNAHd/6q28CWt4
	 ifLTjyN0IFwyQYX7I1V65cIRmnaBohwAZdlX9AixVgFl9XTpVexqj91emogZfvWnJcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=rbogKNkc;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C022A606A68F
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:57:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C022A606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=rbogKNkc
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so8346095e9.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 05:57:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1796997428; x=1797602228; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oT+SO3Grz+RECdBuXMeHjoZOh0NFjKAG/FIwSfOLmiI=;
        b=rbogKNkcdTqEnAOI+9D4S99Z8Yz9h08aU9pcwMZMTXFL1MXG2Z+eOhkDHAnvdemb97
         ZwS4e2uU/0FJE3Xj1FucOgA7uVx2C7jFqvCKMReBuIpzfx+KAkuI94AxUViWQ4gYeMd5
         7QCFFZ7jzA4/wtcvNqgPwxDha3ospIVP3ZKok=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997428; x=1797602228;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oT+SO3Grz+RECdBuXMeHjoZOh0NFjKAG/FIwSfOLmiI=;
        b=1u9AjOTljFvOMYsIjGXqoiU4AgzUb9qNAH9SS6Jr0MAc2vbrqsLqf8sDmjwFHJ4UGy
         ZI+sqOaLSZIFAGh/a3wm9OJ5Dpd0D5hgkEjUAutOLIiDSxF9DJstmxJlgJO+4DBacRSt
         xQjyWIuyqYnrGs50g4Sv3Vsek93qzUqSgW1Ac1SkiP+oPeBoQB6WRxN8gfML8KwG9YGb
         9QDCK46XxbN4cP2TSmtvxLoJ+AgGbvq2D7fNS/wa9HoVV6r9rUmp7g35iPXzlclDFJkH
         VfZACJEFdHQb3rqxxNHLwntMtITHNrIW1yKoIgrXt0pMFpoNssL9IVpQAI/rFd/QMEpU
         +sug==
X-Forwarded-Encrypted: i=1; AL+hErEgOrMD5gaVjvDG+cLlQfwvzzhMTAOu04uExfcXhLteS03fTes+8aH9PZqXIqQDlJ1nB47Y9QCB3aqxC7Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z9DdXkaPkyaNUH2CNKMag2/z2VooVdoJzqoRywGUQhnR/Mje0ZN
	4kr4kzjIZ1Po8qO7PPxj1YMTOorTKzSO4UNLUpMl2I6svkEo5nWdtLTNoVy/EcC7H/c=
X-Gm-Gg: AZFdTZdgidDkuy47SsWOnumdaHoDVmHSAh9fOzLOMt6uFJOmrhTIqxTgTIvXYuw/fjK
	l486m4oIxKyTIfpOx8JCyLXrBux/Hz7/8JWARz+fb+HSsQ+EA/niaa2BB7Sd/TvqecmhyB/IIn5
	mZPvIm9Ex56XFcbS0dARzCr+zQwt4J7w3YstzNIN3mDr4f9xMcqmhDCHHAhzT5vj5TLUJLjIt0j
	uNZg7aIKK/3YcIfXmtAS1CaHT3eIZwa8N/3D5n9kWakXZaXSZoknabmt8RD+pvzm/+UJHXnHUS4
	fvlPU/iaaNSyobn4E5NoD2ZW5dlAupO7vEZ+vBJZt0pQ88IlNH3H7TaKqlwbO53prEpFpZTTVsc
	GFveC3GuUPSVDt9EVnydSGaJrgbxJF/nqS8OTU0LEq+FuZnVHbHQyCjE+6mt5NkhwyQI0jFuWWC
	xOQOfawGlTYWsQAgMPTJ0c3dbG/Qo5+sgwgu4u+umDSGGAv5KRhjOhDTukRGz3E9URSaPBu0DbY
	YXF2v0NH0agggf619GQReMl93F12FgXNVfLOQNwgYJKIg9zr0Ivfnefq0Th4bCX74W2CZFTNRqW
	XVtVhgGby8ELBS+QpoCGD2v4VNEoYtyfmLYFtZxgudPaP+eMLNc+55qGW46nhE0+w7scGDWLqmq
	7h05KscuBFgqXaza5bOj2uvuef+rbe23hualye1N4QW4BV7aKeVMMqP6oy4YusTWfJhCq4KxpX+
	s8lstfp9F2/a4oCn4aTmcQ0l1ENw==
X-Received: by 2002:a05:600c:c104:b0:4bb:e561:dda2 with SMTP id 5b1f17b1804b1-4bc27a3d82fmr49533315e9.23.1796997428205;
        Fri, 11 Dec 2026 05:57:08 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it (host-79-14-29-58.business.telecomitalia.it. [79.14.29.58])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342348818sm5867247f8f.33.2026.12.11.05.57.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:57:07 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Maxime Ripard <mripard@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>
Cc: michael@amarulasolutions.com,
	linux-amarula@amarulasolutions.com,
	simon.holesch@bshg.com,
	Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Fabio Estevam <festevam@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Rob Herring <robh@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/2] arm64: dts: imx8mn-bsh-smm-s2/pro: Fix the panel reset polarity
Date: Fri, 11 Dec 2026 14:56:54 +0100
Message-ID: <20261211135659.1610084-3-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211135659.1610084-1-dario.binacchi@amarulasolutions.com>
References: <20261211135659.1610084-1-dario.binacchi@amarulasolutions.com>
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

The reset line of the panel is active low. Fix it.

Reported-by: Maxime Ripard <mripard@kernel.org>
Closes: https://lore.kernel.org/dri-devel/axly1SB9AOMERduQ@houat/
Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>

---

Changes in v2:
- Drop the Fixes tag. The patch must not be applied without the
  driver fix

 arch/arm64/boot/dts/freescale/imx8mn-bsh-smm-s2-display.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/freescale/imx8mn-bsh-smm-s2-display.dtsi b/arch/arm64/boot/dts/freescale/imx8mn-bsh-smm-s2-display.dtsi
index 98dec3c42060..5e4c3f00412f 100644
--- a/arch/arm64/boot/dts/freescale/imx8mn-bsh-smm-s2-display.dtsi
+++ b/arch/arm64/boot/dts/freescale/imx8mn-bsh-smm-s2-display.dtsi
@@ -96,7 +96,7 @@ panel@0 {
 		backlight = <&backlight>;
 		dvdd-supply = <&reg_3v3_dvdd>;
 		avdd-supply = <&reg_v3v3_avdd>;
-		reset-gpios = <&gpio4 29 GPIO_ACTIVE_HIGH>;
+		reset-gpios = <&gpio4 29 GPIO_ACTIVE_LOW>;
 
 		port {
 			panel_in: endpoint {
-- 
2.43.0

