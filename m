Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798704851;
	b=JYpz/myMfwByzRErSMx2mdCQZSPiDses3r7r3ce7F57mUvWrWCzPHuzoQI59w8mKgoDl
	 mzrVGBTSikblM9z7Ogfa6FrUTaqUOPR78pIQo5nhFmpnTMgh8CpTjFeHAsH64VZX8lc2J
	 itg5vorjGsVbnaOnTst/rCvxel4GtChzmMK8b4mShxHqD1VGifIZvB2TXS4zEZ9ctV+GG
	 d7Aa1pPZOXf//cliG5DsWg8NiN5SRs9C9fQ+V4X5AX/BPvEefJApUZkzszSHxfJrQPB+l
	 1xtd5aN30V88Fz5T2wn7yd06cSTyA8C63obv49YgJ+Um7DlqVj12rKQcal8+r1VHjXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798704851;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=4eRirMNYoFFidy/m3YWmY40spTukvseoN/fgFM7BEo8=;
	b=KcTBaQp51dYgKc5vj/wAidpKM6K8r3CBNS6b6Et5fOqwCIOC7xLhdZsNo+pvD3ROmvGh
	 QLNJHejffAaxGgt23gWIG2jWmW5f0HK6HWz6Z4kH3AIcJE4BbyDGYfTR7t18URwO+Cbrm
	 YHLf/mwHiq/TQn/d02aUCIAMhwHT4dUlAOLm7SK477vFrGINVJlL/KKDOOpV2OOY/3fsl
	 N+oLw3rX3yLMmvt52FYEF0SOU7RRYZAdrSCIn2N0hGLLMxPHxMF0xe+3uAMscOEWyyExP
	 VF/nVGnZIOUwOCbF2b+pOTLXdjvdO8akWTTLjb9rI91I4QTL0rRj633hl2+CGIXPMag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=msyv5iNz;
	arc=none smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07F37606A692
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 08:14:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07F37606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=msyv5iNz
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6d9f4089debso6745233a12.3
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 00:14:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1798704849; x=1799309649; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4eRirMNYoFFidy/m3YWmY40spTukvseoN/fgFM7BEo8=;
        b=msyv5iNzL/PAKiAIZmQGSaCpnBVaASHqAAZAsfrZPRGetpaHZDdDK8uVYQMb9pDNhl
         dRpL2tB9+nkYmT9HfuTeZ0UIffvVXTfOL7GHORQ1RXs0BIeeKCwDtYh6Uso7NLzlR3Sp
         rSL30RD5XAZvrAXxCkiIFCYvo2OVvuGKRd65vA9fZIBB69mdvWzqTv4cH1lpEEl60/0t
         5seFUN0NJnUgj27vB/HsyRLzjAp5tEiAxZQA5YAVdxiDMg5jn+Z/2odZ9uCS+WBvRcSW
         b9hVFQybBy2aCEAfDBT/ujnbRqS+u/hKiKxZgcbbZpYEIUb6HDOmInTBPH/yXMLBzs5r
         AoyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798704849; x=1799309649;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4eRirMNYoFFidy/m3YWmY40spTukvseoN/fgFM7BEo8=;
        b=r+NIWPFELkOIJTmLUjtcj5t7Rp4vMqMQN0/NnzlxQF5ybRH+wRlIzy8PSyXwHPzEuQ
         LSnBQu2zth1AZLzGI2ohEkKLKOXlyNws1vA6LAMbq16Q3tX7RyMSgP0ATb2S3AcK6roZ
         oZqp4bDJY01v38q+q4tCo5AL9ZMVK8huKLwzoo6lK3iJVwfD8n7c0qS6b9f3xdrdtnJl
         xXjrNvXMSu4/VNyG9mXSCl7AzzeNbFSn82ELh21184yhcyuijzW2iGzyUgQqoQD3eH13
         Os0WkbeYbM0bt17It7CjIYJ2CpvEoDhbv3b9YkmkcFuHzJRX/IzvZKhhw0zcm4+br8em
         Ag5Q==
X-Forwarded-Encrypted: i=1; AL+hErHEuD5yZ1WccOqB4AIpGQtS9z0HiYdLVzT49GT1mXkdxJA3hEwWe7HELxigUxHz8AzB2uz01EY59G21i8o=@vger.kernel.org
X-Gm-Message-State: AB4q+uEpHtRaKWusBoQZE6BzNUopD/NmL6/e6zK91PS4v25qu5wgLNLl
	8Y4qNqNaiUKJWqk7n0Z+LDYy+BXV2HhqX0Rm9Ubb/7DpWwmaKulRaulXAu0+vcRRB68=
X-Gm-Gg: AZFdTZcWiNwDv/+AI1iHXo1mW3VYlAsPjVjfrBQpjONCGo+nxuUCbay1jRMzKr1deRd
	fRilV/kGk8OL90QRyLKBmaeLJ+MeSPAs/+SBtkldSAMHYZ1Npawbx214+xOadk9HOlzSjaYBKvp
	yIN3a/Y/Ef/SKuEfKR2p8GRpHNsrxaJ1elgyoYeA/V8TQvhXBk2v1qJUFcPZUM+ROzCdUxp73+x
	JzmHyCH9t2BXb0t+rxHFVZTga7yibxKoagzN2mAzbindWyCt458+6Md84oIWCPXOjJ3u28RCmOp
	o6ih8Fq1zVh+miaZJbQJPmV5S2mDydqpG2DaH0f05AC7XXykQzkjGG9kQCjtCWAVP84ks3COn1T
	EzahcaZYsFYvK172yV+h9TuQvCeowyrZCy1Zp/aAl4bl656UZrdW+CSvTO3AVf6x6L76+gEMLNB
	XR7edeNLF0zMFd9lj5YO3CKILgcO2B+ysX9GIfmQrTb1tUpa0TNtsLrNNE7OX47XI1lC5aFcpKq
	ymg+lGdPJwDze2PduHRM5V67BplZ81I6nPxT7wAccYQB/2c4MAnb8qsFjqObc9VEd0CzQ/5tq86
	mbKPDNBBDW31e8Q/XIB8IJDhsvWvkG8Yb0BZCvw5VkC6Xn2BfIZXxLXeGufFiNnDTiOnE3mulBF
	6yDWPdifBxXy5XUse6lNS+/d+V6xo0+oA/VjoXPTPDpbiUPWZ96fgQepxWTTJkveIO2G24A8=
X-Received: by 2002:a05:6402:4596:b0:6d1:f290:a8f6 with SMTP id 4fb4d7f45d1cf-6d2ff8cab69mr14485428a12.20.1798704849365;
        Thu, 31 Dec 2026 00:14:09 -0800 (PST)
Received: from [192.168.178.182] (2001-1c00-e691-6100-6de1-3f75-7d2d-c7a9.cable.dynamic.v6.ziggo.nl. [2001:1c00:e691:6100:6de1:3f75:7d2d:c7a9])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d47381a24fsm7944469a12.22.2026.12.31.00.14.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 00:14:08 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Thu, 31 Dec 2026 09:14:00 +0100
Subject: [PATCH v3 2/8] arm64: dts: qcom: pmk8350: Add clkdiv node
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
Message-Id: <20261231-px8618-v3-2-6d62359c07c0@fairphone.com>
References: <20261231-px8618-v3-0-6d62359c07c0@fairphone.com>
In-Reply-To: <20261231-px8618-v3-0-6d62359c07c0@fairphone.com>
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
 linux-kernel@vger.kernel.org, Luca Weiss <luca.weiss@fairphone.com>, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798704844; l=1106;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=TX7immCEvbwRovhLq8JdGFH9KVesF8Uz0Uq3jT5mXe4=;
 b=rQQmzgE1m6OaNwp02AUAddAmOebKZ55kL/CmsQAtUTh/yGVnL7YE9IrBd9lE9epfi4Fzt0r4o
 FrdoukQuoSKAb6eGvfrJy742cPGVJDuRkjD0gC15a+4VBe99GS5iGNw
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

Add a node for the DIV_CLK1 block found on the PMK8350. This clock
output can be muxed on GPIO_01 (special function 1) or GPIO_03 (special
function 2).

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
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
2.98.0

