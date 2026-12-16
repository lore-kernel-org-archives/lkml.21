Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417173;
	b=ZwnchByzObnUaq9PXowBoXEsRjbQnDuXecdZBJpIg7BLQ1NAnSkdbWBZcnDDJZHr8DbH
	 djRWJRL2O/OcECMpgdOHpcVmjzML9ZAKIDN+L0DtgkelzMQKg8GBsFIDQZf/3B3IkazXq
	 M3vBXfIwDxzmdkD1Oh8NNXy7SS47ejdS7wgFqu2pbtIlFVFuvH9J9KhjS66ZzJgY3wXKX
	 93mAFh7bcc06nuAejZ2Vm+H4xZWRNnPMMXBngfKtVOwUHJcoq0LcdxyRBUaY7dfXeBHFW
	 Op1gJ5JM5Y9pJVTw8lTpRIa5D0yTH3K4mHIdUGsX8cLKP3moMErloVXx1Z5q3VLGLMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417173;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dLx8TwNDN35rKn2XcP1/n/a4R/kSwC1sC3EZHE25ODg=;
	b=1sO08ELwWs1B+JalRhKkyOKeVeG3VDQNj9Pn0GBGG0dWdB6RTemzhBZCzvC7JRca+p/5
	 HOt6ehIsfsIXnIrATKAEb8qDcLXbGfLNKzAmfSViOOEMCMX234aCgYioovtGHl01XM8x5
	 YRVC+k9h0kvqJ99fxylRv+atWSnPCZmgcLgl9jYYUSDuepSpDkKUfXEVeolPysL1NvbBd
	 6addzVzkwrt2tJcHGCvMFIdT5Af8GyqP00BvZWyvfOF4rSLZHvWKAEz98J4KDKTEVO04g
	 9O7spRi7NGYBK5KpXNicmDKB9+C72Ng6NqnQTriogi1NGUIeckwJxhvrJPE1dFWV7mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=mswin.me;
	spf=none smtp.mailfrom=mswin.me;
	dkim=pass header.d=mswin-me.20260707.gappssmtp.com header.i=@mswin-me.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=in10R3xx;
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4457B606A331
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 10:32:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4457B606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=mswin.me
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mswin.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mswin-me.20260707.gappssmtp.com header.i=@mswin-me.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=in10R3xx
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1e8so2499228a12.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 02:32:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mswin-me.20260707.gappssmtp.com; s=20260707; t=1797417171; x=1798021971; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dLx8TwNDN35rKn2XcP1/n/a4R/kSwC1sC3EZHE25ODg=;
        b=in10R3xxG7tHj3xMTANo4Wxf/mcYf5DJECWp+WBsSIPHAYLP7ojpkh7PGtROLOMxyu
         2MOfqdTV4LzmM18KiMu/pelVcUIfp3EidwfE7606GwG1kOlLuX8JUsBWIuldSOwTTH/j
         uPFYM+FaqDWrnaSyhMZRxfvq5sTaejVE75Cr/IKjJP/FkzBOsPAe6WV3BImwrnn6L8dm
         NydWutkeZq9PN1JC+M3RTwYSLLa036BkaU0zeL6hQ5K0L11RGd6dGHWxNhiE2mCgZv8N
         TaYxTUmP5ATHlGnTYs2Uj2d9Tn6WNkjqg8lr0baxTPL8X1yhEBL24db57lqKBq34L4J/
         39wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797417171; x=1798021971;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dLx8TwNDN35rKn2XcP1/n/a4R/kSwC1sC3EZHE25ODg=;
        b=illtT2SZ0hLh8fxYd3On/yzSvR68mKOvljQGQmpRVi6IJRunaVpyXufjKwdBiiFFb7
         sPZfh6vAhfrURpYJMMcPukdOXHIjDqznepUEuetENJExH3NyEbM/8qr5n6RR9/PrIiBu
         EneAKKd0/6bfo64oRzIWg9PzHAuCEuzFnLPSMzVpiv0mjixBG3ULiYa6gdnPDGD1gPCX
         FONL7nSsD/UfLO60Dv7oYcuRN9J1Ye1IfT0URvnzokG8P6RJ+Igz4/0921bTPgxP6/qi
         vrd+ZXxPWEgH0okz6a1i8xsfv5pwIkWnEBrcVlQ6jeamMoUqSJ2gsvGDodfF+VcwF+el
         8H8Q==
X-Forwarded-Encrypted: i=1; AL+hErHtYd7rSl+zDMOyoNRb55r/8m5FrGfRKT1tl8ioS7rTDs3FDcVWMoWfiWsYCneYuA3OeTZ+kmLmdfiNrHI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFPO0200con5WSstiFaJiPuX4S+5V2i32zgh6mQsplp4Ox5p/ma
	j/BXMhkMcT/z016slQ6IZ1sQ7wQmjMUCmziBiBSspBHOC6NDGshXtoOrhf/0K90jJ3m95KsZg68
	p5ps29UH7Nw==
X-Gm-Gg: AZFdTZcei2MAtZOTiBa+EyrjpDuvq6Ya3mHDFjfFJYfXX/6UQRPda1jGSNLZePZIalE
	GZJJxdUpk08KJPRa8BK3Gf+voKJQENgQ68ghZrvUwAuNPw3PrhD0kfNt05RSMpU64IZij2T/RVM
	Exq+z3M4qT5fZKm9lqctCaX1bHf3HW2atq/FoLKIMdT2bRE5EFJpc9nunw2Bb9LVqiVqLuBZict
	Kbypc0cg1/UitL5+CqCgJZISr6TQx+hdeZJiLPdYRplsvSwagYQ5dKwAeabgG7ngLQd0QaFwaJ5
	50T32V143B42suxKQPmp+65xXHiE0GaiqydpAGc8JyhDvnqhrAAPYqfaNWZmCghcc9nS1qp31Y/
	SnEKWdiwj/438w6BGnQI/bxfGyELgVBup30i1Kl10km4p2DI0fw+jUcvuIxoTlyvCUxnU3dvDif
	QlpBSZLln9e712XSEExauK30FKt1sMXvK5GmyrDNLBOhCfX0CKElcDRyvJi88sT1kBLpKDCbBBr
	KkWTgO9rbXcuq6s6VDg60r+Pe0UCrX9NCL0p/PCluTS42lVKh/hvFU1bqVKe7hNdE4XnbcDb/08
	9qeAvjsccmVYtejPGBYexwkgUh14h5Vs5/rGVQ==
X-Received: by 2002:a05:6402:13cd:b0:6bc:703f:63d3 with SMTP id 4fb4d7f45d1cf-6c95af41628mr1171385a12.0.1797417171137;
        Wed, 16 Dec 2026 02:32:51 -0800 (PST)
Received: from zephyr.guest.lc ([169.40.129.30])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805b286d2sm1607006a12.17.2026.12.16.02.32.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:32:50 -0800 (PST)
From: Roman Linev <admin@mswin.me>
To: andersson@kernel.org,
	konradybcio@kernel.org
Cc: abelvesa@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	vkoul@kernel.org,
	neil.armstrong@linaro.org,
	mani@kernel.org,
	linux-phy@lists.infradead.org,
	jonathan@marek.ca,
	lumag@kernel.org,
	freedreno@lists.freedesktop.org,
	robin.clark@oss.qualcomm.com,
	dri-devel@lists.freedesktop.org,
	abhinav.kumar@linux.dev,
	jesszhan0024@gmail.com,
	sean@poorly.run,
	marijn.suijten@somainline.org,
	maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	tzimmermann@suse.de,
	airlied@gmail.com,
	simona@ffwll.ch
Subject: [PATCH v3 1/3] dt-bindings: phy: qcom,dsi-phy-7nm: Add SC8180X
Date: Wed, 16 Dec 2026 13:32:41 +0300
Message-ID: <20261216103243.345527-2-admin@mswin.me>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216103243.345527-1-admin@mswin.me>
References: <20261216103243.345527-1-admin@mswin.me>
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

SC8180X has two 7 nm DSI PHYs. The downstream SDMshrike device tree
identifies both as v4.0, the same revision as on SM8150. Using the
SM8150 PHY configuration restored readable output on the Huawei
MateBook E Go LTE.

Document the SC8180X compatible with qcom,dsi-phy-7nm-8150 as its
fallback.

Suggested-by: Krzysztof Kozlowski <krzk@kernel.org>
Link: https://github.com/yhnu/op7t/blob/611f5f8640441eb3a9da8409017f96d5b84443bb/blu7t/op7-r70/arch/arm64/boot/dts/qcom/sdmshrike-sde.dtsi#L545-L583
Signed-off-by: Roman Linev <admin@mswin.me>
---
New in v3. An OpenAI coding assistant compared the PHY descriptions,
prepared this patch and message, and ran the host checks.

 Documentation/devicetree/bindings/phy/qcom,dsi-phy-7nm.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/phy/qcom,dsi-phy-7nm.yaml b/Documentation/devicetree/bindings/phy/qcom,dsi-phy-7nm.yaml
index f397ba3f..d6358daf 100644
--- a/Documentation/devicetree/bindings/phy/qcom,dsi-phy-7nm.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,dsi-phy-7nm.yaml
@@ -39,6 +39,10 @@ properties:
               - qcom,qcs8300-dsi-phy-5nm
               - qcom,sc8280xp-dsi-phy-5nm
           - const: qcom,sa8775p-dsi-phy-5nm
+      - items:
+          - enum:
+              - qcom,sc8180x-dsi-phy-7nm
+          - const: qcom,dsi-phy-7nm-8150
 
   reg:
     items:
