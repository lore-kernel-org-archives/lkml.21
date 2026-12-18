Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797611993;
	b=xl9i9aZ97IVFh4H3JH2rNb/fKLeg10NP0I0MoB5/z5zEbg3rWEMliw3BlJEto/68gsnF
	 8l2VT9py7WJ04A0xMpu2XomOWlJefrEw2c9JhJO3RkTHGoqS7d/Afa4hB1kV64a+LHxxP
	 nIk0viD0SD6o9Ko6+/I3+cxWeKgksCgTQsBEYJI4jICZjuI+JsQRT/H9XrZbJl6gWGvfk
	 U8mfA65Anc4awFHH+R+25xyxwWOAmG82pL3csVDzShsZeFrF0a0o2UUshVz3wo96C5U3m
	 jJZFGn7R43baF+UrwtJZBp7GsS2KyiFbpSzVwGTZqOIM1JB7zWzTPZthEB3WWCRYNIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611993;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=ZjPXWzu8vyReVZzLoNQ6XM/fWVhUYrtT8KhO1YUGF/M=;
	b=PzXHSrknpakyEL1AVcnqoBI4DGwCA/t5HRw2D5ZlO5urPWFObfhzTdOMLPlt6ZA4gpFI
	 A1e+JtpEa4WFhRtRFrKO1jH5DGXBUGi8l8q0IHkyDvDFqpxHnUr9ouH/zMVH7+W7F+GYB
	 U4rh5HgmY/xf9BCS7Dp2lvsy/LqGIGyzXyBBpNgEmUjvM2IHNDvSqMJ84Yu1EiQx7JNa6
	 47Q/SWCSqnnhIUh419PuRK8i7RYcLCBo5wBPOBxJLeq6EEJbLavbEmUBq8x9isPXKF9z4
	 owRHE3jmbTOckE7fi8Wgw2iccL1XSAwwkq1QIAVLPzY7xl1CBe+v0ktzmu5AzRKB7+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=KaIqpOiy;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7816606A338
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 16:39:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7816606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=KaIqpOiy
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c598f0c533fso38939366b.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:39:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797611991; x=1798216791; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZjPXWzu8vyReVZzLoNQ6XM/fWVhUYrtT8KhO1YUGF/M=;
        b=KaIqpOiyEbSsa4T1cBWttmepz3B5dw3STlCSDHFuv3f/Ftdjywq6SvnSQgSi7Khglk
         s0omhT5y4JVDX3iFiZYKUys/KOl1GjeD5MyJb8qYkA9uhIK3HuJjd+Wh1UiQP4dpkdf9
         gjf9T/CVxRhseSSsuHrKju1cyuWpmSCJNxwAcl2eq5Ju9aDSh+VY3GO9kGLAjAUHeykN
         yGEA9LHNaMkFCYRAKnHX8LMG6KcpN2ATb/52GC0Zk9e5yjOVqctY9OW4uu603UQU9eXi
         02VhzPW0DvEpRRq3iIBKPGWm9nAs1bylporHib11LiJeqk4absBqLbLJSga1EDkB95F4
         hElw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797611991; x=1798216791;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZjPXWzu8vyReVZzLoNQ6XM/fWVhUYrtT8KhO1YUGF/M=;
        b=CYXGolRQQ9TmmzYpxNj2mQcCbpin4lCNZRQx0Fcsza217gy3HIDMaV3mIW6BsazaEP
         k0YF3DlAn00BFELKjmwQdodzfL/CrPRRq6y2K2oz87HQjPe0Wc0rcK6FEOnxtVjoI6lP
         sUTW8/cFpfNIRS/JIxDDKptUxMRANPNSuQO0XE5fF8Jy5UikfRWR9XtOHtEgzoCPab7e
         XdYmETTOhk9TWLY6n6qYPcHURadLJk0TwDUe/BLzWep5IxOlsYUYkHoWtEXPsQDqUPQp
         s4aLuHo7VOsXJi/eNCLhd0AbBqoFEyr88CycAPLO6AVFkRSJ+eds0LfAyWeKz7TL6Nm6
         cT9Q==
X-Forwarded-Encrypted: i=1; AL+hErEFHoAo5vXXfV652zNI+vRIxpddM26Vi5hFroxhTSJWMBaUxoLa2GITmj4NUGPvNSTdxxQnBmF9A4JC8sE=@vger.kernel.org
X-Gm-Message-State: AB4q+uF5ejc5SkDZkA2bw46FRgfIVxCNOhS+koaBqaWb4eahRM2IqKHX
	t23DVu9QX5K3fSMtMDd93k69M2EG3hRppVuFnwRDDx+i74l4LdXdhNgzX6ES63CAi0o=
X-Gm-Gg: AZFdTZcT6XK50MuMSOqLgUcY359GHVwqnLzojy0C5x+27FD5FjBaevPFdBGxHKI1Ris
	CoWWcc9yngEPxuCg/WFzikkwH7sZ+vSUFt5m0db/DZOPcVT9WoiaN/7EwwS9uDkDbRptkzJCgZe
	0OG0hlRdUz4svj7a7GwLfe3fplYog3HZvlzQG/0JTINy6xMyI6b0z6fkIHQSc30jAF7WgUFfZgr
	XmigOCMFAuDfELVwsrg+e5uCvhKNXfgiNbalnlNHiAHdFhD1CCtmqqUipHVFiZ8M/ifSz0G0nMR
	ekh737UQYZx4b7XFPRSFVSC2WUP4hkxJCt9U5KQJQ6D+BDlsnc550NGmjKC1Ax+oErWnnN3ohxO
	0JDG9YiEtUrvEtpqHVZRsIQkD0kBIGhP9OhcA46c8wq0StkoWd6LprOwVvIlTm2A9drcWGUL1hm
	YaQqH0SUCTmKYPliBDNd1orZEzQUZO4oWBlU8NQqrFrYApyxe6seJx1UmDEpyYcvs+u3o3Rf6Tq
	+noqL1w7B4ehsPDB2wnpQDxpbrl1CCAk06XodUO8ivwQMSIOHaq4t3uqYUm6o12OX3UIaDBvMCo
	CdMeSf+lcNcnwa7E9thwLNdwMpMp5VVNuldcZ8XjBKi6hwMQaG+OFOkNfrt2AcEA9O8ujNnrssR
	JnntX/dzZ2y/YRWvd5/2C/UNiVFgj
X-Received: by 2002:a17:907:3c8f:b0:c55:92a2:9136 with SMTP id a640c23a62f3a-c56a37589a8mr451362666b.37.1797611991245;
        Fri, 18 Dec 2026 08:39:51 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670f122e1sm273991466b.83.2026.12.18.08.39.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:39:51 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Fri, 18 Dec 2026 17:39:39 +0100
Subject: [PATCH 1/8] dt-bindings: mfd: qcom,spmi-pmic: Add clock-controller
 to SPMI device types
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
Message-Id: <20261218-px8618-v1-1-ec6569ea3b1c@fairphone.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797611989; l=930;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=ZuvFJ5rE2dsYcoRfIZO+6ep+Vr9H7Q8d6P0f/pKM0yE=;
 b=Y/H6G9mvAHq1MFLcmCSodl5O17zDU2OVi2je2e7bY2Hy5Pjaxocb6dMyOUGYPYZoRM150V6Pv
 Qc42S790btlDO7/MiDurnFU02lfVJE6NaqT8RZlcJWe4FzWv/CtCNxZ
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

Add the clock-controller name for spmi-clkdiv to the allowed subnodes.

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
2.56.1

