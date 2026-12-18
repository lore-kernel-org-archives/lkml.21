Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797611994;
	b=OV8ELyoxQI84SiLbODvhXR7QyosggkykswzP7NDiM5mEqraHZCj7QCplDQwzZiko0o2x
	 EuB0jJk0wTA7t3JUvVMfe+wNHyTZ5Z4tj4ZOVJkH3WX9h/YulKZrpHtV3SdwHsB//Btjn
	 KXWtuV9Qw4iwbm7sfpnvq1hRqKshLM7nb9oHF0CBdq3ZI2nGIApluquqdaDZvnNetWqA8
	 ZrT4sE8WVgoQH3lUDSn/5G3C6gjOtmbzB7/ymDxQIWttElZYYOxG6aTNHnUDpODQY+6Dq
	 UnldSS8bJLKTjp1DsInHLbtenZ2KNUSPBYnXz2sTQb8kqDtv5MRWaguGaIN13uZmrlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611994;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=a14rZR1qXkOOq2dk2gKkwau5Xfyew0o9fUSrDe1UlUk=;
	b=oR3uy7fSC7WhoVk87/62XJMS1xs5b0P8XbIc/QCSbHmnaErD2JzemZg0N6v1ggtVtHUS
	 L7p6gtXxphirW8SmWitMajHVHGl18jQmknA9Lds6f63EFUyz0iGTopQkJFh/73McCWibV
	 PYo1QiGXzx/aEE9MuQSLs56ECVLRcGdj8M+ZN96DYtt/KaxYLlk86A6y0dpodH+pkXW5O
	 rXHrKzQzQVQF7Wqqu0ow8mZwX9rVGBkE27HBMHDPjpYfc5uQKN8Dmc/4hoy8EYG6d085N
	 ETH+BVztVlVbO1+/lB8UNVENJj949w39V8EMQ3s3EAfQyNkgkLDJElO63U265USBKUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=TUnw81Ib;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AF8D606A682
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 16:39:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AF8D606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=TUnw81Ib
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c598e30a5a8so46388066b.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:39:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797611992; x=1798216792; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a14rZR1qXkOOq2dk2gKkwau5Xfyew0o9fUSrDe1UlUk=;
        b=TUnw81Ib1h+qXzxWe1jSxTwxUOSlCbGx/OhrN+pVjqNl2XiWJ5bYbaLa9q/j+2fI0n
         WLxXC6uRP0uOpEpqTzLOcQ5X+zhqAtESGArZZxjVQpdH8JgP4j5gn82RRpQSVCV5y6A8
         F1up9Db7/1kaOBuT/1vObbgujt+iUlVo8PiWTnDs2y1YkVvBuX+GezKlcSDVwW0H0AC+
         yjIrKDoh+sebEtKbHLVWJX4pVG1KqF9EtiIErXh/j+ISSLSYR3eUbN3OErtiY9Y5TFxD
         beBfM9VchetXkhFYmHXt4l/TPuffqAXEFBIS3befcYNvsV5oJJv4RNbDyXA/RJmascrT
         doYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797611992; x=1798216792;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a14rZR1qXkOOq2dk2gKkwau5Xfyew0o9fUSrDe1UlUk=;
        b=2pD2La8NWZC2UCfQVgKMgmoATWGBda6ge5fHtFej/MNhHbVkpUCTEuXKfjGcIayqBW
         WW/q8Hx0y50ZlhtMBGgvMjdoKSiMxLxG3KBd3cNdA8/Ki0TPhCThNUzCjfl47mjeq4g2
         xMd7D9/rkNaIMswvlZWEZTwfrdta43r/Wakw42/N10pcK4rro7UV2RcZJIibipFzenKP
         bTpF5TTpN0po406IUViAFHwuL2SqhWSaC/kuDaI3e5Prt2RDvJx0UXoVpsQG7tVa0Ek5
         8SiPQ7hT7K0vY+d05TFt3LSN0wMFn5pCsOu6nzsOxnvS84gdTsKWTd7mqTTvYdwR8o8A
         qT/A==
X-Forwarded-Encrypted: i=1; AL+hErEZgH7WkFYVtSpmrg0VHn2roMVdJojsrSbot/COSPXzNi+IOA2k1M2B7mXHZBuFv9cTDmJ4ZTDFlhk39RU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHlMIPdQdkQvv2xCZ1UbmRfZYNcEfrmftn/JE33rncyhxvBcf8g
	up47lUbnVM+sVr1eSbs0PutEjAreLnXLJIHI4Q0U0MopA4ffynQShYix3oii6w+pYdk=
X-Gm-Gg: AZFdTZewAthVIyFcOi5sujb4qP4Mj5MQSds5GNr0nRJCkEc6YsnW3R3JoVNasbPWShg
	d5oQyGinFoS31c5hObiuXse3lhn0eUBoPixYkp/nWjvGDgHBCSW8sWlGWM3qCaiP0K5DT7Sc8Vh
	KEYgmWIEQvy8C2KSnsh5IEATd9IqLzc+IZmYQMbwBVgGvsz71gexC4e4s3xlmE7dJfz//nOQMNz
	o32HDkkp/mlJagzt6lNbCqX7SlLblguF2aNef/eoz4wEdH+lIKxIY1eJ9irlJp8oNigguJBZqA1
	RwNLx723fxsTy1S4upZpf/fkDQWeY9Hghp5FQfewT0vG2Q/lOhNwBMhZXZ+Lm6Pyj4qYzFNUZtk
	MyqVzTlvtKRivkbfRABRyE2DWsz8Fo5zUseLvtVEIhXSNruzVIm9gSk4IM8HbBe0p7sn/dtPtJ/
	X2YrAORvIBIPfiulVwA1mTK3aaEdawdxpxuXNbY6oZLNsMJwnw9Yj5k6VsmvsYbTnMCUP/NO4+z
	IkQ5tiHNXDT1LiEVKSXvC4dGwagw/DYTOlf6r9g8X8d8UNu9p+UZfZg5LN1i2PEQ7aVnxGKsLNH
	w/JQDqFoLNai7ahdpkX6sxNJ1GMZnMSLf0XNqUSzWet/ojHf/47dz3+uee2ncScpJy7XOTJy9vL
	A4TuW3CEwiIsDG14H5SE4O6i+NA3m
X-Received: by 2002:a17:907:2d26:b0:c33:ca5e:8ddb with SMTP id a640c23a62f3a-c56a35bfe27mr433025966b.28.1797611991996;
        Fri, 18 Dec 2026 08:39:51 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670f122e1sm273991466b.83.2026.12.18.08.39.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:39:51 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Fri, 18 Dec 2026 17:39:40 +0100
Subject: [PATCH 2/8] arm64: dts: qcom: pmk8350: Add clkdiv node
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
Message-Id: <20261218-px8618-v1-2-ec6569ea3b1c@fairphone.com>
References: <20261218-px8618-v1-0-ec6569ea3b1c@fairphone.com>
In-Reply-To: <20261218-px8618-v1-0-ec6569ea3b1c@fairphone.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797611989; l=1021;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=OHIEN6dGdrq60E+yQElIjU75pcOY3kq1OLACBGPV4ok=;
 b=zrcxvVU2LPo6ajnM2ir67LfveYIEN6hjfVIXsjILgJN6W2RxBHz7TkM/EffDDScCqM4DFLoDI
 K1T7OjZw1KIAg7TdxDgACi74bQRv1+VSWK8Y1QTDJAQvMdhDXqKu9w/
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

Add a node for the DIV_CLK1 block found on the PMK8350. This clock
output can be muxed on GPIO_01 (special function 1) or GPIO_03 (special
function 2).

Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 arch/arm64/boot/dts/qcom/pmk8350.dtsi | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/pmk8350.dtsi b/arch/arm64/boot/dts/qcom/pmk8350.dtsi
index 565752af2204..b846af3f5ec3 100644
--- a/arch/arm64/boot/dts/qcom/pmk8350.dtsi
+++ b/arch/arm64/boot/dts/qcom/pmk8350.dtsi
@@ -68,6 +68,16 @@ pmk8350_adc_tm: adc-tm@3400 {
 			status = "disabled";
 		};
 
+		pmk8350_clkdiv1: clock-controller@5e00 {
+			compatible = "qcom,spmi-clkdiv";
+			reg = <0x5e00>;
+			#clock-cells = <1>;
+			/* 'clocks' need to be set to XO (rpmcc/rpmhcc) in the consumer */
+			clock-names = "xo";
+			qcom,num-clkdivs = <1>;
+			status = "disabled";
+		};
+
 		pmk8350_rtc: rtc@6100 {
 			compatible = "qcom,pmk8350-rtc";
 			reg = <0x6100>, <0x6200>;

-- 
2.56.1

