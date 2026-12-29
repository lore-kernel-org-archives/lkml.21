Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798544649;
	b=VuE6O7oMGTuxi+jcCXt175aHGIHsfyg+UNgdDqzRByA5rN5hy7OODa2KUpPWKGFvd/1n
	 UKv5EnsCJlDYsqfLwpCA9R/U3KsUIugOX4A8T2gvpNaMn7cQmFca9jyzTk6Ho7pWX/vjS
	 r5hwyt7g5nr7yDojLcKz5WzqcM+o5cwKk9hNTGxKpn6QEfUGfkXuJanoSjeFeaPTcBqvN
	 +nbDmaGPt1tthNAbZaS8EOYAfnZEwGiCMtg06loi5eH9MLAPy5221q97vzasAcz8c8DJc
	 pNXZ+ijq4tAYPlDqN8FUpZtKle6EXmuZcFOzGxVE1/TRo482th5U/rb7cJf+GjwQjZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798544649;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=PaQBBg1MQp9A/Uso+aNtFqHLMTxW3qpA8+XQaxNyPnU=;
	b=wJjrZ8PSqePQkG+5lC+bl0X7fcjqYaBqnWmd3CA8s6eNZy2IL5D5xC4bzyyX+aIMGepl
	 pliER8MQtGePCdneCWbX8skuFwvlQAEGitzqMB/lVv2pBky2AEI1kZ2wE+TIpXkws/bOh
	 c6QVMKyumT1jZM3QYYNskpOZy6fNeqRmq+FdrhwY0jihxQUZecmrg7Ixg5M5kx68iL7Zm
	 Pdxu/HRKDO4sF4iYbwaA0lhVY045cvfYeSkaO6KbJO5VM7sV+8vKckLBxB+gOYCQ4Y6Tw
	 9blIBSKWEGo8TEKFKP+3cTgENctqnNi0V2lWMd3o1ef1FZsCfTM1MQeJ+CYIozMksSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=bmbtl9Uy;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59941606A682
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 11:44:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59941606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=bmbtl9Uy
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4ef905a69b2so3920247f8f.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 03:44:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798544648; x=1799149448; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PaQBBg1MQp9A/Uso+aNtFqHLMTxW3qpA8+XQaxNyPnU=;
        b=bmbtl9UyCb72GYtpo4KOHlqbsgukjcXGQwwDLfP5McnEKb3BXw/YaUglEEY8SAnI0L
         JwJSWWfdawtN2HT1E7HTcDglni9PKESxY4aTDEVfbu1QbwHIXgFdrIFNzFpW0S4eZxZF
         vcGmDAcO6rvZFuXA5vgGV/5PJc2CGcbMMllFQi6PP/oOwJKF3d/4CEWM+8GZLwElmCdr
         TO6SAU8KaVJuotWk9dtJSeV179JBaK9P58MaLpBF8/wC7Xy63axPkHd9wsX6Z70GhCyF
         wLAzk3RlQZDShv6ikBAjWx1j8eDs3jlTz9OwziKGfqaKAl2bAirO27WHETXz3cg0LFi6
         52Bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798544648; x=1799149448;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PaQBBg1MQp9A/Uso+aNtFqHLMTxW3qpA8+XQaxNyPnU=;
        b=c5jsXhDgqgMBW0UKo9la+ewDSDrEqSmOBewNQCoQAh7mcKtOGHgFBSJLyFGDlVq4rZ
         Ih4m/j6oQR5sc7s5o2eHXThhfbQrwymH2HRpJKMzBlvCc4wfAWMiNtCQBlSFd5vZ2mqO
         kmjbtBCickdQKf4xjqwsYIVwgRr2C8QZr+c8A2mDB9AqK9XuWjtsg7qNsIs7+uikqbID
         Zdtb4xaVhY6Anf5aoptVKuiOrEr6UXtm9BSRJfn7TfpS+QpFgCva+uIWcpAWKBCf3bhh
         XIaYAgU5Gh9FuePW1TlFRAhpKwjoZAl0TrnrNtedFjfmM+DjvVURjoP+dqGD3m/SIqbj
         1vng==
X-Forwarded-Encrypted: i=1; AL+hErGmOHLTI/uvAZVMBcirGyrbyjKoTmjTuVlcNVoOKuQkx3+hN7jZ1+0bEdGk7+U9lHUx+3AmQAcWDUN94Yg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHWF1P87rvOJQxbSPoFQSa491WUbcyIDNTvuPTdAsvtIsasoynA
	u058BXgSekcWv3+nM+woakOUs+I6olZBKl62DWwYv17IbF4HqxcH8gFzU39QLuq+J28=
X-Gm-Gg: AZFdTZf4yUEGif3Z4EhMWIHExvT7sQd3EX5CA12A97A9YM2WulHAwc4gzoWT9AKD9vu
	9Ja/ljMGldghoJ4EUFWHPBPZrCKxVld8x2MyheeQBSDWTKWArVa+yVaNg631foj9yb6xMz39lvE
	nrlXOSO/aGZ/F/XPZJ9aZGIZJGUxFil3vGyDiOjdLi12gMeggtYvEh95K+XIX1I6Gli+ksz0qdj
	idv4KwqwsteQL7WyEhWA6U1Y9wePouTeQj3SNmJICgR8XALmhuCDXl0Lo0yct8zqXjo47plx4k2
	vNdQ2fJjNrEjhUN04ggqLJgny/dr4OT9jfPNiRrc+0y/SifAIsgAY4e2hTrZjV6vRMi70SO/PFB
	FHqU0q/2JVV6YHNVq5RpHMl1WOXwEF0GtJ0dfsga8MR3S1Za/CewKlWgA4SBvUYA0kbU/fDh/sk
	xOVairJeHTBDgqNPqAySWY9viFBBMvoitOmswppLA0jB4znvFDTNFWAd/jjm2K8GjkprmH0xVf8
	xioLmtVzl5xkoi8TOtC5JANhlp+FIfi9PXAjxcUMXLWqLZW6A5MSoobiKJAyLlJN9Him57xhtgM
	o44TuN7OBPNt+p8dAgtImPmXkzIlXcQ0cQG0V2YtaIZeewDkXVHLW69/EKvi3p0OzPX97M14WLv
	axgU/Ne7ittKAkwZW7/5aIbTpk4lc/xvpCAl0bjwfnFmjjE6dC7rzcsFoxT4sbXJePVDKu8sUyT
	d2TIw=
X-Received: by 2002:a05:600c:3acf:b0:4bd:8956:753a with SMTP id 5b1f17b1804b1-4bdcf8b091emr367302685e9.24.1798544647839;
        Tue, 29 Dec 2026 03:44:07 -0800 (PST)
Received: from macbook.tail959722.ts.net (host-95-246-144-141.retail.telecomitalia.it. [95.246.144.141])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5598671sm775495545e9.9.2026.12.29.03.44.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 03:44:07 -0800 (PST)
From: Carlo Caione <ccaione@baylibre.com>
Date: Tue, 29 Dec 2026 12:44:04 +0100
Subject: [PATCH 1/2] dt-bindings: clock: meson: Add S7 audio clock
 controller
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
Message-Id: <20261229-s7-audio-clk-v1-1-3e46e97f5e82@baylibre.com>
References: <20261229-s7-audio-clk-v1-0-3e46e97f5e82@baylibre.com>
In-Reply-To: <20261229-s7-audio-clk-v1-0-3e46e97f5e82@baylibre.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jerome Brunet <jbrunet@baylibre.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: Chuan Liu <chuan.liu@amlogic.com>, Jian Hu <jian.hu@amlogic.com>, 
 Jiebing Chen <jiebing.chen@amlogic.com>, linux-amlogic@lists.infradead.org, 
 linux-clk@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Carlo Caione <ccaione@baylibre.com>
X-Mailer: b4 0.16.0

The S7 audio clock controller derives from the S4 one, but it has no
PDM, eARC RX or audio top clock selection, so it can't use the S4
compatible.

Add a compatible for it. Like on S4, the controller sits in a power
domain and provides resets.

Signed-off-by: Carlo Caione <ccaione@baylibre.com>
---
 Documentation/devicetree/bindings/clock/amlogic,axg-audio-clkc.yaml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/clock/amlogic,axg-audio-clkc.yaml b/Documentation/devicetree/bindings/clock/amlogic,axg-audio-clkc.yaml
index 75ddaf8d8091..a1b32c20c209 100644
--- a/Documentation/devicetree/bindings/clock/amlogic,axg-audio-clkc.yaml
+++ b/Documentation/devicetree/bindings/clock/amlogic,axg-audio-clkc.yaml
@@ -21,6 +21,7 @@ properties:
       - amlogic,axg-audio-clkc
       - amlogic,g12a-audio-clkc
       - amlogic,s4-audio-clkc
+      - amlogic,s7-audio-clkc
       - amlogic,sm1-audio-clkc
 
   '#clock-cells':
@@ -120,6 +121,7 @@ allOf:
             enum:
               - amlogic,g12a-audio-clkc
               - amlogic,s4-audio-clkc
+              - amlogic,s7-audio-clkc
               - amlogic,sm1-audio-clkc
     then:
       required:
@@ -133,6 +135,7 @@ allOf:
           contains:
             enum:
               - amlogic,s4-audio-clkc
+              - amlogic,s7-audio-clkc
     then:
       required:
         - power-domains

-- 
2.56.1

