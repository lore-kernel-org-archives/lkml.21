Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796534165;
	b=xaF9Ad7asyAVaHxm3to3ATtRUSGJIN4FqnGmLyFhIYOaNOtm99/XVh9OMnBdvlT4WMJC
	 faxHCmQvLdGp2VveSJZ0G4gn5sJwRnC//r3zhmXxrJQobd5ff/Hvs6EZn1zBHV/a9PAyu
	 +EWeKhkxYCN8wyLFuaowh9QPXjUmP/W5uDMnfczeKCiT9fexEFcx0D1kZV7X1yx0onxjg
	 eZZc8VT80euofUvtzuVnZQv4QQTgFvPnm+YScKhFVgh6QhrI4ngoGUXIGZW8pMuGW0+DU
	 AtOXj+MGiAwHV+/p6W1hBUkb05ZMrwm/hWoZc1Rm9M8pEqiWMTpSrnICaJxQdy9CnFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796534165;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=EeO2WF63/yKUFUpXEAprnCeWHU7VbmFocz9il1S82FA=;
	b=KSh9M8e3nLdoEBHoJPtSL+ANAvmXt01C0pYMSbLM07lzm+AwM0bMS7KgY974fiI4jJSQ
	 6VUxFnItsEM1x2CkouwBHZMVys/Yw0yq7A5wvMoFpNy3lU8WrYwrR1pme6STpr6it9SL2
	 YQ10j3GHTL/EFsNNFpPuVIvHtpfcbc80LsKNkZaX2HZTfl9Q6POFfJfOJl7LTg8/A1aXr
	 YUIo13wKWCnOCgF0VRS4sYVR9Mmo9Z8eiXUoPeww+70WSU416zFH6RqtMHmD6t4Q6gVkn
	 yMTHXtUhRFiSQ1T9uC4buLBs88j54LJyBuorxB1Ri3ElKbkK2ec2bzQ1TqWVPP1enSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0tgnKmBe;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3967606A32F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 05:16:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3967606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0tgnKmBe
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-386c71feeeaso2926848eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 21:16:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796534164; x=1797138964; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EeO2WF63/yKUFUpXEAprnCeWHU7VbmFocz9il1S82FA=;
        b=0tgnKmBeOC+UcB/by+DbRmijqKTirWbTfj+/DPMNLO2TK8fz16T57Wk8+pCl0/0JuZ
         gZGoT9dFjs75mvcV2UrMyr0F9Tot9EmQCyft7q96G4BuC4OFnuFhb9DroWiU6xmlvMBH
         4E2cLFQAkUDMpETvzFDWFsy3+jYB7OUPfZdwyi1xwv+A22dM30Yeun74KZdrhRAInA4N
         +P8tM8K0k3GS9XyJgKeeVkgOhATnOe0wvnFYtNi1I482qhvyEZibV2nTnMfdu+X35I0f
         +4QDv5VK9lOxYzBuCaLTogkesjWYpjUnD/QlH1nA1Yg+0W9G9uLDvjBU0/MUbpkV47SN
         NXHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796534164; x=1797138964;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EeO2WF63/yKUFUpXEAprnCeWHU7VbmFocz9il1S82FA=;
        b=MwlVHphtL60BQpjbw7GTIsIHifFyOUnYu2XZtOfzL0bQWuUO5U3cWPmqSYBvHpZ6VZ
         jPk7AcsRl0cgse1tbmlxrZfloXd+5cDEtxctKmMi/XxH6to5CCQhmth6jM181uYHsq8p
         pgWKWB+QDaM8eL2p34Ml+RwfdLR3v2an/8D0ewnt2MqBnumTUTjp/EpS6srhhFZfeEaL
         LMuunPh8oXgMjpGviTHk1Tgtnv0IrcfjGl0abuCvLeDU7w4RQQzUr/RUdrNnuv/PxYOY
         W7llRU0nLc6IlFPaMksKF3SHjsjCxhst5vPxuh6B7TNGqRuYKERxoTGX2Q0i0p71vvyX
         698g==
X-Forwarded-Encrypted: i=1; AL+hErEo1rRFXMH+k+nD6W4fEDfF1fzs6xEcaWP+LNwj6yn9CBaSb8gdSxt+kMc9We4LSs4eJVEYuaAth1nouIw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGEM+vFDUjoeCp/18/A3Jeqh+m2hOZAFubD4+Z7ka833TkUEek7
	7nFwkMF2sTiwr28VPccbg7TCFCwv2CJ19Xt7z2IIUDwmL3OrSuRxCxmZ
X-Gm-Gg: AZFdTZf5JOo7MQbQ66Px9Yr74BGms7aiEcuhR17Q33RS76eXIfR0yvAG4a6K4Ft1eZd
	zkYgqqnrs/2dXi7GznIkumOEp8GQZveqBJTl0y9jq0Dv6aiPriTH9mZ9wtQkkTJhZ9EDvJLrnc9
	xAl1RbIMP2lghjr+NmMo1HehRHvzbmm9vdPK6+8oRhDPEIX9XOMWz0n6ngMpIUhibGxHFYVUifw
	/B6jdnjjFivScL5vO9kMFM2ljE13KudGYUPCBdDqRmkSg5TRnJ28dWWFqjZFAsF+YUp12rEDBpo
	IbRGKZE6EyXhistpDgArUHFzjUlqT3PO7qACg6EXGJeLQrKOBrA6Zw9zz0bR3ykqSSDrGX7ACJY
	s+2fTflf9OY4UhSQZaqmePSBRCA+WJg4fRAtcClFCCGvM7MXA0/aBqmSKPZkdMBpbujbDk11vPL
	gAjV80mufWI6sY+rmMdfVTmhkig8PD/v5cUAxhNS/2Wm/PwA7OQfF+mXevwgfYkAy1eP6+uvUKL
	KXAB41yoGPPtN6BNj0H50x65Y/8R/Ao9JuayA+/b9kz2HGu3Q71/tFSOiGxms4ryUCbWMcjgpTf
	EenJ7uB3tvRT7DcjcREiAC1XiD3XeDmAwHBvUgny78yO3A9IavjAq5KVZLYjnjfjygoZ3VPFtol
	mKQ1tPlCZD8PggfGwu6dfLWWDCYzi
X-Received: by 2002:a05:7300:72ce:b0:36f:202c:48 with SMTP id 5a478bee46e88-38752155739mr9582747eec.14.1796534164092;
        Sat, 05 Dec 2026 21:16:04 -0800 (PST)
Received: from Sobhana.localdomain ([152.59.222.253])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5c89sm42643132eec.18.2026.12.05.21.15.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 21:16:03 -0800 (PST)
From: Sreeshankar K <sreeshankar0910@gmail.com>
Date: Sun, 06 Dec 2026 05:15:15 +0000
Subject: [PATCH v18 4/8] dt-bindings: thermal: lmh: Document SM7250 LMh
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
Message-Id: <20261206-sm7250-v18-4-954befb935bb@gmail.com>
References: <20261206-sm7250-v18-0-954befb935bb@gmail.com>
In-Reply-To: <20261206-sm7250-v18-0-954befb935bb@gmail.com>
To: Taniya Das <taniya.das@oss.qualcomm.com>, 
 Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
 Amit Kucheria <amitk@kernel.org>, Thara Gopinath <thara.gopinath@gmail.com>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Robert Marko <robimarko@gmail.com>, 
 Guru Das Srinagesh <linux@gurudas.dev>, 
 Viresh Kumar <viresh.kumar@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-pm@vger.kernel.org, Sreeshankar K <sreeshankar0910@gmail.com>, 
 Petr Vorel <pvorel@suse.cz>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796534114; l=833;
 i=sreeshankar0910@gmail.com; s=20261029; h=from:subject:message-id;
 bh=OtKuoR3ySOVkH/ZCrsLxwkdKTJY/dBdjl4ns7Mty/xA=;
 b=st8qVEjnyzLyBzacSQ0YXVgNjLZ0dpLl587ASM4i6DQ/UtPPx2PkX3LTiWw1DM9d3atj5xEpI
 L0/8ZplgQGjBM6Q49f7oWUxNiBKgyx69xemQ/1wRzWGvHZbmATtZgjN
X-Developer-Key: i=sreeshankar0910@gmail.com; a=ed25519;
 pk=CGSHduvtn2hwLCNRXRc9s/fh6X8PH/zNdp08zC8hOuQ=

Document the LMh compatible for Qualcomm SM7250 SoC.

Acked-by: Rob Herring (Arm) <robh@kernel.org>
Reviewed-by: Petr Vorel <pvorel@suse.cz>
Signed-off-by: Sreeshankar K <sreeshankar0910@gmail.com>
---
 Documentation/devicetree/bindings/thermal/qcom-lmh.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/thermal/qcom-lmh.yaml b/Documentation/devicetree/bindings/thermal/qcom-lmh.yaml
index ce72347e2..e1d5cb871 100644
--- a/Documentation/devicetree/bindings/thermal/qcom-lmh.yaml
+++ b/Documentation/devicetree/bindings/thermal/qcom-lmh.yaml
@@ -21,6 +21,7 @@ properties:
       - enum:
           - qcom,sc8180x-lmh
           - qcom,sdm845-lmh
+          - qcom,sm7250-lmh
           - qcom,sm8150-lmh
       - items:
           - const: qcom,sdm670-lmh

-- 
2.43.0

