Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797949947;
	b=dnEiPAbvU9o+VJJ/zyK1JLR6fgrlk84XOJ9iNa9o49Kg1wgcSXiB/uDSCbkh6zD1gbNM
	 N0tNyMqW+8w408aERUlPEjfiDNAImMBOBoMKxAtBGqk5rGaeVqnlGyTVoq65zB/awN7BD
	 8CLpZ069jdxAix3jXg6tlAxmCvrapSNdheMLy7TP5EqkwC4TcSNG0sF+9VfWzlky45UJ1
	 t34IQO0SDiSeKWjryutA7fXBTmDhaMBDUQv5gDPdwy3iFjm7EPqshD9pJp+0GXgBe7ih8
	 csP7TY4QKRgCqbcCaCNpvNErEir2xYwNDsYUcQaovqVlk2iVnrfkva/TmNQjM3qpzgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797949947;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=YekgkJ85oAmKPH0oXaerHmjb501ZTJDgJSFX+aWYvOE=;
	b=lzY6kYW8gKfN7MvZQdpDBnyai2xoMF7NeKQufBHC8hqruxd3oW7uNKH2OyedRgbARvHE
	 3rLLqFTsKAkSORA9LHFYUF+q7jNlRvBct8OZsucvftEPbgzYUQHG8xDYBGVJ4uTnacPke
	 qSWZDmPEz3vYVJqYMShqzAzP7K5E9ms4Gy+y5yxJYtzr4v1DszmdphQE9psom+l+fY+4B
	 mafsuckLDiGtryQCDAklNgTXF4hEF5N5vxCnhnNff5UiDJVekslBNJMr8usgkO6qe6N71
	 JcJ8chA9WbD335Nc8C9x9XDswBIKP2digYvwKzaSxLxPSRzHbBqsHHAbENY3uX05eNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=taa7oiwm;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E76E1606A68A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 14:32:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E76E1606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=taa7oiwm
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c4d28f75d62so136427066b.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 06:32:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797949944; x=1798554744; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YekgkJ85oAmKPH0oXaerHmjb501ZTJDgJSFX+aWYvOE=;
        b=taa7oiwmL8SIyCyEZKQReJPnSh367pRd0BopjTy9eg+maQoNJdUV3ERHXMNP2YyAMv
         FoELBnXzSDvTbDGcTx6dojrcxX8LRQqI0+cKXye4kWiPcVvR39PCAryCBg4yJVlzRQRl
         uTRSvJVFRloaVD4LJyCtngZgR3Qj3mHvoYCXFmQXJAwvV7frlWJfFffpy0ZEuUpHPakJ
         Dnqeq7jDoW5PbKNTW0kS6jY7jBVBVSM3Q+oD+GyPxoHp2sZO1XeJU+i/vBj3F2YRGUsW
         0JJFJUj0BbDRKdOEGYtDCW0kZ9eD65Z5IUh+pCd5sYSeXb02+RZxacEjQuoihZ7eYQfh
         oYnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797949944; x=1798554744;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YekgkJ85oAmKPH0oXaerHmjb501ZTJDgJSFX+aWYvOE=;
        b=vFQA3IOidkPzvYpi1bZfK45JGgf0FBnDtoNSueDDnut/Praxt1Fv2cF2kQ82gCvXfi
         Iel/qiYrYmIPry/hqCA0WCopbISRUhMjVVyWb58Q8/5oK2zBORthXETjLT760/I8Q4Q4
         XVlC2VZ6BMMITUlLY2PJWjQnA/GH8DaaRk4Ktiw73+tLchVUd3Amd5UzLcyxzB7DTfLd
         f7lVYKY4eeoC+I3/eN1Zx+gJK/kdP3Q92LRyh7pA/XADRJZLO9Y/TEUA1DxrIgLQbElT
         P3DRy3+cz2f53mXvPtecwGOVwk4eaCk5HQhpzD6BSYBxsrl63zO2N3RKzs6p9rNBxVBU
         Dj2g==
X-Forwarded-Encrypted: i=1; AL+hErEZpjVXMi5JHaqUxxE0xxMUoOUkzeU3azRrKi0nYJ1ZdfNJCfxg9zeI6tPufR+v0a1eBAYc7/zPSdSHggo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFWtcCb4ra0vBaALE37FY6HStsQNdnid8XwwnEM/Evex45bQe71
	td6fvPeDMjawa7FPIU1l+4Q3FyibfSNFNR2crwSQ6HJgGfRJAPpohcsTVH4FN3o8C2c=
X-Gm-Gg: AZFdTZdTLPKz5LEWYR+1MLM3xv8aNN6IvnUqVegQD79Hd9AxHToe1L0s9GSobtgILfZ
	Pv2PSy2wFnC1U4rgJ53jY/2SGU8NOTd3WNONJAubywCYdDezI4ysj9KycBV7KHXAqJDf0kwKMk3
	wOb/YobD9/TDgxNu2vMvtshB39GRslwoSEMGcTH1NSjTyVZLqm/NwSz/9u01RdhaKZUBNRIdw5a
	2ruqUvm+uZIqZ9GJQ4h4dG8aAz21IwrcUo33U2P9TFRC893i/KA5h3iLA9OwuN+3BE3wfMEzQc8
	KHbAwwuM6Jei0QsSESRXmaR8H+fWLohDEurqss8ovVaWdlmiDKSie9iFq/Fh2Pbt/ncs/yve7T0
	0LVW0ZZShjJsTuYSC86+rjjaFj9duTIcovv/w+Czn+6mgDtLI63a+f+5FEozX/O7c0AWVm5enMh
	jCWO9L10fRyD/tLWx3JgPnP4rrPJqzrsCi0sioExKwQXcwKuiox1v7dPAb4emmxkO6j/62yDf7C
	ocI5Mnk0AGadUpTmXa9lhACSQ+MaLJvgHw6hOt22D+duF5rhjArQvqKCoLnJ0mfkevmOFax99ER
	JUB7tnyHVl+mYeTYqa7f/zDVYBfbu4cqYB/jw3Gh+rc6OiXXBJk/kVvzhE6/0/OIKuAtlSvWExi
	mpjVmbdoYhxZq2KBjcSCCzYkiXH3C
X-Received: by 2002:a17:907:3e0b:b0:c55:8fff:b92b with SMTP id a640c23a62f3a-c59ea82e4e1mr154022966b.37.1797949944121;
        Tue, 22 Dec 2026 06:32:24 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f3373sm245855266b.44.2026.12.22.06.32.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:32:23 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Tue, 22 Dec 2026 15:32:17 +0100
Subject: [PATCH v2 2/8] arm64: dts: qcom: pmk8350: Add clkdiv node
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
Message-Id: <20261222-px8618-v2-2-5b8052d07339@fairphone.com>
References: <20261222-px8618-v2-0-5b8052d07339@fairphone.com>
In-Reply-To: <20261222-px8618-v2-0-5b8052d07339@fairphone.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev, 
 devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Luca Weiss <luca.weiss@fairphone.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797949941; l=1039;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=31rIq73et/52UiPHyB9Y488Wmutm6BZXLlJTXRH2AfI=;
 b=ldN7Br/mJFiOUtH07YjjqL8sKJJUEg6Ad2iUmOgGkuW6ZhQrx74F0OROrJZbJTR+3oYbXmK5V
 es32g1pkYQfCPuw28xoEsJhNRWuVvU2PBm9vTNkbUM2yttTXoMxLGVW
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

Add a node for the DIV_CLK1 block found on the PMK8350. This clock
output can be muxed on GPIO_01 (special function 1) or GPIO_03 (special
function 2).

Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 arch/arm64/boot/dts/qcom/pmk8350.dtsi | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/pmk8350.dtsi b/arch/arm64/boot/dts/qcom/pmk8350.dtsi
index 565752af2204..2baaaf05e016 100644
--- a/arch/arm64/boot/dts/qcom/pmk8350.dtsi
+++ b/arch/arm64/boot/dts/qcom/pmk8350.dtsi
@@ -68,6 +68,18 @@ pmk8350_adc_tm: adc-tm@3400 {
 			status = "disabled";
 		};
 
+		pmk8350_clkdiv1: clock-controller@5e00 {
+			compatible = "qcom,spmi-clkdiv";
+			reg = <0x5e00>;
+			#clock-cells = <1>;
+			/*
+			 * 'clocks' and 'clock-names' need to be set to XO
+			 * (rpmcc/rpmhcc) in the consumer.
+			 */
+			qcom,num-clkdivs = <1>;
+			status = "disabled";
+		};
+
 		pmk8350_rtc: rtc@6100 {
 			compatible = "qcom,pmk8350-rtc";
 			reg = <0x6100>, <0x6200>;

-- 
2.56.1

