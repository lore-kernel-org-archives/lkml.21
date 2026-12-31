Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798704850;
	b=ck8WT9G4MVyRgpZP1TI/p+tszS6tYgvhhkTavAUebrtM14vwSyWP3ImLZz06Hhoi0Vsj
	 c9xCNsh9218IWsR0BbxI1ZJkvNrkFifxg0JrdgusPemkfZ2+dLxGflS42Ge+u5b7oRnit
	 CQTmYYqmHdBcobNkUy84ltblJJdm8MtVmj+rmi/lgglH61dLKdmG2FR3dEF2JVGn02eA7
	 tRW4MCJ4RFWuK9obD+cj7hYodN7CQv5T4JIMdbi3/CbV2E5j9rxxN2B/6LrwqBi3yrS+g
	 6lEzbRrDaaqjrl5UQx0z6m6IkNdq786Wae22X3g5lmTo3uH3RpRa6DqeWEWcOSD8XeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798704850;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=X1tRbfXf+I13YJ4/UjnJu65KDROTqEts6levmeSJuLY=;
	b=DI9mBtVTE+zVw9MIaGrz0D1dsC43NPeipD6lpe31RKfgGHFpHHKQd43t5fMgcFDJmoPi
	 QCRXq8ATKa2cAvxfh0rhwXlUrPXsjNYINqcPETv4qgaNzf0XEd4i7aGewXwxg4oWF5ZYc
	 0cgJVmqX9HgvAzyRX303t8fjzxFxAo7fVc5mCubzf/UnvvYyjfzjDJcWnG5y4JleobTkp
	 HfqKJeOmrmORa6dtgCy1zeViu2Hv5lLSU2wTR4lKp+nv6QsAYMSKi38mV7mtvUhunyjaH
	 I+rOrWRRKszFYdJt2SdgbVtvkhzHJWyBogx/5UmSIeSpqLrutqx3V3nHXM1m9lqftVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=4CWkBd86;
	arc=none smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28A6F606A68C
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 08:14:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28A6F606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=4CWkBd86
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6b8977f2785so9603973a12.3
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 00:14:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1798704847; x=1799309647; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X1tRbfXf+I13YJ4/UjnJu65KDROTqEts6levmeSJuLY=;
        b=4CWkBd86TeQUk0g0wFH5dQRyTbXF6wkfyi+FBcLPp+ET/oPFLaYw4ReF3phOoLYzA+
         tNhPRP/1f+s7A0nNx+WuYOvvBaoqfkIQnYUU9mED87J/UcQWf8I5PvTSkHgPZoEjqZhh
         nhsgdTMpPxFbU97VPQJ14jUspZXX8IJ1LbPNcTcIbNTJZtskMwube5EqoDSFDPWm+FKL
         bu0Hrdq4YVqftNsj2iBph/CNJ90BIUHuloxGL3u/9ZvctYJJfB6PDpftKLA8aeCEKbL+
         9iv2rcb0GcEJGQ5rJafxg4GHuNCNLN3EtVZiN1xzTfHxvQq9weRB4TdAIaZnSMpwtVip
         W89Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798704847; x=1799309647;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X1tRbfXf+I13YJ4/UjnJu65KDROTqEts6levmeSJuLY=;
        b=t6sArCjkenJSNIggXFxjOZXdAgDkVkD9ICxy+gMPg4rEEKHbSjVFNA2p/UbAw56qhx
         9I2hPwpCTkbKX+BeePrSXhvw411sOOw2x07VtLAhPKfCm+yiKu15ISTyMY/Hk6z2OZDk
         CatPuWkGK4n19VvV4uymrqgENMv+HKp5KRJyHOKzBcKzyrMtglRbR9g2sFI6/EqJP2KN
         968X1LDj4TF/gfwAHcFZEG7Igt6da/9B4xp9wbZeeIT13ssRk4su7r+G7cx2RzQScAl1
         avC3MFFvz650FBK15jV1WcKI1XaUNH1De7q+jE8KMkXmRAgtVAM/e23Lfv28+q0rIAEQ
         fZBQ==
X-Forwarded-Encrypted: i=1; AL+hErEzoTxSItLkHpHScN+TMuDbex02qSLsfl307z84UEZQpoeZApavQ4k+XgBGpuhyL1vYkAsya2hp8sfHm+M=@vger.kernel.org
X-Gm-Message-State: AB4q+uEmXaCMmiGqp1b3mGsR+CW8ZgK9HKnts6O5yKJQ5+6KHhL3q1ph
	BM6JamzwbOAG4MvsgPk8tPoAMMOop8p1NWEPaEDJiSm8MMg+CS/df0V3eqtu3DFvfcQ=
X-Gm-Gg: AZFdTZdkth97goGWvd+WsxCh9qgNZIK5ZYaTPVMXriQetQhxtKfguWHYssV+y1hNgo+
	0Gmjx70I0HAbkx/W8ZCLaYeVE3zlS9Z7b+8ISAyOtO80q6rWXscFFOLrVTxm8sfKvTQU8JFQAOA
	L8EijNukS1g+m5nVO9ygD/MAcP8YqnQjub2bgxPt7pjApoHVdBCvRd47u0w6+jh/A0QpK5eb3qk
	Rw3uHbWvRJKnatpmg/Vv87Q/vmCM5tCX9S+F5VSqgh2s1qemC1A/AEE6nTtgh8kbZI7VgRIwsGp
	ZefISFjiNp1aq3pYgJxlpbWJ7xdC9QBT+4YzX3hJLjzcuHZvLzu6LO6FJGgqfpMnaRMGiWEcOBG
	JOoDn1xzM+g62IoduK1xJqO1i8VgqL277Y1hZBFarmC8tvKUSlkDtZJF4So+5+VDG772hVcesaR
	C3OkouQ/DeN+23iThJGfCBmzkw1bBmVzu//qQalb8wqn9a3FURTx0ahCpzfcjJdcjLbAImu/xdk
	g/hs2Z3l/ckm7B1phQX/aVawOE/8+/KAC+IhDNDcS4ot6pP82yOX6Y9Dete+Ay3qPBQ+EWp3tV6
	xa/P2r6St/kD+e8AtGv9qqKb8Q13QmEgD+2qsLAG28iBkZZA+5Gyx8jaeH5i16D8lw5SkQ+wjFD
	1Vecfs9/bLI201OdQnacx60Hi/EoEe2EiT69D1o/JSUpgjz2PsfXFo4axH9TCH2jbUmrhhaU=
X-Received: by 2002:a05:6402:3991:b0:6bb:6ef:49e with SMTP id 4fb4d7f45d1cf-6d2ffda3506mr12934778a12.39.1798704847622;
        Thu, 31 Dec 2026 00:14:07 -0800 (PST)
Received: from [192.168.178.182] (2001-1c00-e691-6100-6de1-3f75-7d2d-c7a9.cable.dynamic.v6.ziggo.nl. [2001:1c00:e691:6100:6de1:3f75:7d2d:c7a9])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d47381a24fsm7944469a12.22.2026.12.31.00.14.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 00:14:07 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Thu, 31 Dec 2026 09:13:59 +0100
Subject: [PATCH v3 1/8] dt-bindings: mfd: qcom,spmi-pmic: Add
 clock-controller to SPMI device types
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
Message-Id: <20261231-px8618-v3-1-6d62359c07c0@fairphone.com>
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
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798704844; l=1003;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=rCTHwOlMD2x7VRKTRLBmQS5jfqxBPJKUzU3nbqseqCQ=;
 b=gVl0+cQ1PY+QcwUGCfIUNai93FdqtsdHWl3O9GAJnYRavw+CLSFsUEIDq7kYOkhOb+gmphL0T
 e0voCJJY7A0CEcy1AxsoVCBCu/MmQwHBPcBUXWfWOl9g9t6yQB4T/fB
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

Add the clock-controller name for spmi-clkdiv to the allowed subnodes.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml b/Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml
index 7a889d888383..05fe2b7f44f4 100644
--- a/Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml
+++ b/Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml
@@ -165,6 +165,10 @@ patternProperties:
       - $ref: /schemas/power/supply/qcom,pm8941-coincell.yaml#
       - $ref: /schemas/power/supply/qcom,pmi8998-charger.yaml#
 
+  "^clock-controller@[0-9a-f]+$":
+    type: object
+    $ref: /schemas/clock/qcom,spmi-clkdiv.yaml#
+
   "gpio@[0-9a-f]+$":
     type: object
     $ref: /schemas/pinctrl/qcom,pmic-gpio.yaml#

-- 
2.98.0

