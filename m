Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797611994;
	b=BtSaU96K5UXxpW6OZRzq1OLCXOKDTGRw96G2NLDA1H4jC8wwdPJ5BvKFAl5wPiJtpXrU
	 jZCLtqn9nr2HxC11sCg2jNJjpH5XQ3j8PLfLcjLp/zEBxmyU/TZTFdnKfsX0cdjPehrxJ
	 yGup3MsfUH/92y9+Q8jvOkl33IpLvPhljUnfltaubzRcMQcNTTEP4cs/BdNlo/96PeKXG
	 8d29zwJIKAb1vwEEcWugAqwogMb2NvpGg1wF9Fz5PHFu5cauLexAKLIk18YMkJwhGAIph
	 s4bNZOqjD0CFNiaLTB4pafwowM7tsKHWgqBAr7vVVljDGp0YXfiM0wlmoD3XFaDnRvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611994;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=4YRZXLTi8WjKkZPbAOArRpTREIFsyfxVr0CNZl6iraI=;
	b=aG1NxQellW6Fx50Ejn3mR5PCH32pMyMBFp38tVdzxzGdMqKKijY4HuxaUoI4B00Sz5Gq
	 0ebk4FVKtQfWnBpSHVzHx451NrVc+HCssTC5NtJ0ZZWmF7hg6mFYW2Y8Vp0wSW80f2aCb
	 9OShq0lkh5OT91HRVDthCg1QTtOFDbfDlm8ZjGVIYk7Nv5PGJgE6zbVAxGWVviVLqPjJI
	 0naWv9QtLEV/B3tryScoO9ziytLexBXrJ9xvwpIum84S+lK4GW8SXEyzjwBGKCtSvT8WU
	 2PLB0utlF6ubDoJXIAvECveJ0zQZhpKb4LWdP/PR5i5DyWST92iCONG+zynabSGcoRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=Ijdu0LXO;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51270606A699
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 16:39:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51270606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=Ijdu0LXO
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c599178442fso21913066b.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:39:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797611993; x=1798216793; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4YRZXLTi8WjKkZPbAOArRpTREIFsyfxVr0CNZl6iraI=;
        b=Ijdu0LXO7XR8yH7KCS1TBfk0TwKamLCRGKR/Skv15Vk7IlmR9uplNPpoyleXx6IPS1
         kHxDSJ4hGdwqGY3RVftI25R2KEYJEjoe44m2SNe3u4tGd9mXmfyz/rP+PsBmGWqZkQNY
         slW5ZUKTFPHctOB5AbgD78ImznE4cfoxNfB820Ak0OYoo3NrvOl2079/9JlPEPMz7k9O
         A1eMuP/AH/KqDZwaGEQQiJqfXAxOWExsSJ523SOZXNtROyVbTgJXyza4OczL0lEvpiIV
         J1oWS8DbaTuf9C7PBV3m+4Y3qK+5rY9mI0wbENO1YaDs0OdTFbmMuqLEo7j2hhUPvHlH
         OcjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797611993; x=1798216793;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4YRZXLTi8WjKkZPbAOArRpTREIFsyfxVr0CNZl6iraI=;
        b=c4S3WFLs6nBdQRYEi46fjeLVW0BMcp5Ha5PCV8u/m3KWliwJj36HIBczqe6oEm/1Iz
         WVtykauCAhbyVmdwfxm87hZ1dXLIqQ7JDJiEUgHnYDO6ifvzlx1Y6ZQLImUsAcp1cwpY
         7hqk5NM5XdH0MKjlptmkuHVo0nXLKcZYtMUA5zx1PjNynebuDdNYlhz5WEMCI6nW4Iaf
         O2AK+bIXsYfu90zUK8nqzC5ktNaN54+HTQDw+ID63EBJk14huWV2InWt8kyrzAqz1iQN
         RpllvUWeq6B0lPSyN3xoix4wj4+pAY3hcZtv5pDMcWaIxV0pW4yc187a4ydkCUsZd7Sy
         O76w==
X-Forwarded-Encrypted: i=1; AL+hErEeYvH15NzMsrhpYM0xU3rXz3TC/3ifkq9AeILfkSk8d1MrNfUk7eaJzLZzfOUTxwFOB2HE3iRiF1X+1FU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFxyc1uuFwPqGV8Sz4C84a0IkvMD+uf6n5czFrJnECEnwMJmj2f
	zbeGVu532MBpkgcSJzmRMb3PEerRnQfU+n3pkBkce96Iv+v9C7oGzSE3NUKwLKlTlDo=
X-Gm-Gg: AZFdTZdcKq5KMsos/I9XUD9jbaH1c8WRjJ9UwkoLxPQfhmj4/lVbPdpbYA27RAFloZ+
	gsYbsi/MfHINFvLrxd4PrlXWYG6M+RITn+ErTXgCPTrPJouICZg3EFEcMReagAvfseov0Bp7YBQ
	44m17zFEqXLs8OXYstZnrGOzWdRkYwtaPLPHTbn8Fb8DDRdvQcT2OWI0Uu2tzq6uyFScC23UL5K
	tvAvpTQqzeycWF9e9Ef/9DAma0KAYB+EYykWWfO54nSW62ZByEMW16noTKRNPPXscoTwPyojXNq
	cNV+GxSLaEDV8T9r7ILtzu/ILDNpx9gNLBXNiv813wn0ya+LJF2UcWk9cT+AT2TTLYJFxEY0IXx
	zdHwWe380snpYY6M/Iv92gzUOLRoR+SJD8frF2spyMuc4pgj5IZ+WT76723IZBf1c7mfpOuHgRw
	kvOElHgTOrz3x0HkF9X9REU0cuI50VJpYCO7Co+eUfMVZbhSr2+hDZBVZJstUrputEZ8Usf0kQP
	38UzSVvy6M3V2PCBlTb1tS9js7OftohKSmJtFfPDSflgx9RqU7uXIHm7INVtjF7YuoBTBQkMnli
	a0qZfuAoOifycO/3DKc2dCtoenMSSWsgYSG6ImkMDEW6hZwn395IbioEyeEMqvUBU/mjqLWt57e
	mrg/wJ0dW9WxM6flw4ZjOnqpEZIBO
X-Received: by 2002:a17:907:d0e:b0:c51:f492:3396 with SMTP id a640c23a62f3a-c56a35c6c9cmr466051466b.19.1797611992833;
        Fri, 18 Dec 2026 08:39:52 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670f122e1sm273991466b.83.2026.12.18.08.39.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:39:52 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Fri, 18 Dec 2026 17:39:41 +0100
Subject: [PATCH 3/8] dt-bindings: vendor-prefixes: Add Pixelworks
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
Message-Id: <20261218-px8618-v1-3-ec6569ea3b1c@fairphone.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797611989; l=818;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=vpWl4mhs42fKPtatK9tXm5kVYfkMuxd5tbhLivJDom4=;
 b=+aIvMToqHuvBVI9sgMoC9mTqCxvP6pAEg/jQPscbJcOq2k9+c/6I4HCnUSY+9tNSVmoAwR+fP
 WTD6q7BfYmRBL7bq/dTaud4XufXmry+IBGl4M66+bNOu7hX/UfVZvFk
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

Add Pixelworks, Inc. to the vendor prefixes.

Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 3dbc42c2ade9..ab4b09c75538 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1363,6 +1363,8 @@ patternProperties:
     description: Shenzhen PineRiver Designs Co., Ltd.
   "^pixcir,.*":
     description: PIXCIR MICROELECTRONICS Co., Ltd
+  "^pixelworks,.*":
+    description: Pixelworks, Inc.
   "^plantower,.*":
     description: Plantower Co., Ltd
   "^plathome,.*":

-- 
2.56.1

