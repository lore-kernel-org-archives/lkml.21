Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797189486;
	b=YAA1WX/GDSBM50ZwvXkQXUw96kKmFLx78YRk2lSGR8Pwd5dXoBI+1qS42fM2gfW0o2ya
	 sxFpED0Unc74HKGzkA5C8ptpSZAkPRWDvBytBDFWo4Z3IVhlxnzK8XKWIo0VIIRu4y5bz
	 uy5C+DJ0O8jh6wmnvQzhypIhYprtnzYIl1KLDazXo1tnGQfrXxQCP269pQVSwb7R3UaF0
	 LBnPjnRFBQSaVWhKFlzGzrM1Nom/ztXbWgtrdwqHtfmyk+CBsnHN0LENN22orsfDpQkbe
	 G75yhOEotlcIbMkuc5Y9jWE1thRaw0NBNP8dYarP0HRHuHaG80sfmCalmMa61SdoehA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797189486;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=TKxogOx2BvHpC0fSDrE1/UCQgd9KirkQ9fRUasp57Lc=;
	b=fUy6Mszh0NTgA0Lg+b9az86kYrrug0oRgLFos7QS7nj93XEIwX2R1sj7dfJIDo+FxW2N
	 h1zFLmrhrcSY47L6/jeY2PMcoxPD7SJPMSrdQkv4XVadftTByQ2OqOvN7OkB9tiPLOPAB
	 8pN9UEnAff1FdjV3VEY2TMW0xAAkcCBPTyaU96YOIb2xCWQApWJtd8zvowFU4AcdISntq
	 kGhfeZuFBh0AZRBP/PaPAZqhvq9HntGYSDE5hT6Dbz84DQkoiBebLLR5O2oLglfEpxDdL
	 SXkKdwjfad1xndYHnhNPVGqpHhd/6ePeQRhG6k9nFkeeWo/tCIOEwznld5Wn2BYLGTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VA8bSSrL;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 369A5606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 19:18:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 369A5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VA8bSSrL
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-386b3524415so262694eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 11:18:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797189485; x=1797794285; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TKxogOx2BvHpC0fSDrE1/UCQgd9KirkQ9fRUasp57Lc=;
        b=VA8bSSrLW+wMhVrjOPqN4fGwaPUr5PPj+aQdiFoL7Ki2PzykhxvMWajWZ6wxgbgc9W
         Kwmqw8KtH53d8LbcEpmG2eiXMDg79u0PLDFGmAQmmdDBs6mjEte7l94HoZC+aMTMU1v6
         NYqIq5LiDZzk3Wdt3JHf63FFmVAu3DEyEE+7WpSiW9vgc4tKFqgplzLQR6UcDkOclJTl
         SXLeqR2mp+Wl7lwTY6wJt/N3gFXEMC7uSbZoBo/TxqMXYNsWVAVlcPt1kS+9srknW8GA
         Qz1DIovS6WaAE2RNLybQUQMJvDob3e1BOxJu5DYBrWLKPAnQKPbpL8q84wIIvci1j36L
         4ixg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797189485; x=1797794285;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TKxogOx2BvHpC0fSDrE1/UCQgd9KirkQ9fRUasp57Lc=;
        b=HRjbtszUr9y3zIzljbi2jDDCSpXbyCHJuFUZVKJ+US6P034mj1sn4HB6Yzjo19SCFF
         LcICfbc4JVyUtLTDMSoUXz/7t8a+w0mZnWZnLLp7mNNSyUqh+QmKHUQGtM2/mL5Ubg1B
         D9ezP+8igWtEtNQ7CQ1rhVGA8JmIDNT4aoWDuTLZoDd9035ml5HNOWVJmmN33J/ozc8R
         ViHL0+Ct/L7R1kJfFbZ+xEoxaSE5Qy04rSLG8pQ2JngCl403p4w/7ThN0EI6rhetP3CY
         XcgQ25UvvsY3d8HYqN7+QAybjMT2a0csX+NJNyNrj6DlLDqr7j5hsCjkxY+ghZSopbh7
         nK1g==
X-Forwarded-Encrypted: i=1; AL+hErHD9q1gK2LNrDPMrmShmrexZUTfjn/HiuY5v39V8qqMKcilRJ3jC0ZANeeg6OuGQw5yM/ELcHM8nDpy8+w=@vger.kernel.org
X-Gm-Message-State: AB4q+uGFqy57lDEJXNmibggpC4J+4wAMVL5wNVX6XlRtli+wWl77yK5G
	qFAN9Z850+eWNYGYcSVUIjRTsCgO+6nPQYsQBB/OKidQ7LuW+JSROq2t
X-Gm-Gg: AZFdTZd1O2FBymFLgYOkz38yublRyexv907dHt27P79zWIwxkXiIQKUYBi5Ny8nRPzP
	BU3oVR/57mROU1EjvT3V0rgpoK6FzT8kftqdood263FP9kCI8ZpY8ffO0NAUR7jh+blRRG+1rru
	/i6OO5lTwq+dqnr5XQe5DmWFbQr5hDWp6v0bhoyMt0vI7NrEnaVV2wZ4dyaFCY0vEXA3mvSQ8L8
	opXFMxNC+ubsRlKkuQnvSM88DiuMcXdUX5YL51ezuN+Z23meW4QzKSylKPn/qk6iaf+3i8K/F8e
	zCx+gC2DnGowf7lx6AQh7G6KQ/eCYGb827J7oJRmHEAX0Um74Ft7nMf92PRJ3GmRHgjw9wTFEVw
	ubgWDgeAilmdte+5g6CeMhp7EixETdivGwYKYdUPJIDiwI4L0kWK+faMiKjjHZkImF1JNRHoXHS
	LYz4V4JQHEcvmiF/2bq6mmUJkZelg8DlFK20Q45EelRkc8ZROlYAiczJrGqKEp59pJzESpCq9Ta
	JxIVLHkFNGDG7xkZWn0qGt8jOUYw3oSTGyQokdrV63qmMeEnp8hj2ZEjeJ7Y9sRjnptNMWLRWpS
	pDgryClDJ9rMc1VXErTNP52MUVTCCCNjNhTu9BfqdQ==
X-Received: by 2002:a05:7301:78c:b0:384:cea9:a109 with SMTP id 5a478bee46e88-389ea3ee7b8mr10411614eec.0.1797189485325;
        Sun, 13 Dec 2026 11:18:05 -0800 (PST)
Received: from [10.192.232.252] ([2409:40c2:5047:a832:160b:ae75:f668:e740])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f772f97asm22589134eec.28.2026.12.13.11.17.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 11:18:04 -0800 (PST)
From: Bhargav Joshi <j.bhargav.u@gmail.com>
Date: Mon, 14 Dec 2026 00:45:49 +0530
Subject: [PATCH v3 8/9] ARM: dts: ti: omap: omap4-panda-es: drop redundant
 fallback compatibles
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
Message-Id: <20261214-ti-omap-dts-fix-v3-8-9d26a909f619@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797189380; l=897;
 i=j.bhargav.u@gmail.com; h=from:subject:message-id;
 bh=SmNs409/H7+v1efIkeAHUNJ+HwrPcpf9Bgf7WKxy1H4=;
 b=p+SCJ1c5jMfh+6QWgtzw81HQqRUUBQAjWlN1z+nID42fr+RA1gxOTqKGnEGNc1Kz4H6u/tGYY
 4dfKVpkJNsHBq4EYcb7mLR+S693n6vR9u00IMNNx5fGQDz0FOPtw+gT
X-Developer-Key: i=j.bhargav.u@gmail.com; a=ed25519;
 pk=IqNDwUZKECEA+n8wXctFLBbYL9NhFstZNbOznm/nX1k=

PandaBoard-ES uses the OMAP4460 SoC rather than OMAP4430, and no driver
matches "ti,omap4-panda". Drop both redundant strings to match omap.yaml
binding.

Signed-off-by: Bhargav Joshi <j.bhargav.u@gmail.com>
---
 arch/arm/boot/dts/ti/omap/omap4-panda-es.dts | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm/boot/dts/ti/omap/omap4-panda-es.dts b/arch/arm/boot/dts/ti/omap/omap4-panda-es.dts
index 70c609811d119..2c7de0bb02d55 100644
--- a/arch/arm/boot/dts/ti/omap/omap4-panda-es.dts
+++ b/arch/arm/boot/dts/ti/omap/omap4-panda-es.dts
@@ -9,7 +9,7 @@
 
 / {
 	model = "TI OMAP4 PandaBoard-ES";
-	compatible = "ti,omap4-panda-es", "ti,omap4-panda", "ti,omap4460", "ti,omap4430", "ti,omap4";
+	compatible = "ti,omap4-panda-es", "ti,omap4460", "ti,omap4";
 };
 
 /* Audio routing is different between PandaBoard4430 and PandaBoardES */

-- 
2.56.1

