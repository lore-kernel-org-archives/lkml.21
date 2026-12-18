Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797611999;
	b=2Qw0XquYqNWQsFh4to8SZ5mmJQ4WRFxYU53yoH97bR+BpG80PT63vxIbD8BKSOjelt1x
	 nIkycQF/rv6Izqh1s4QfNEopoMcpG3Xk4U0VgQ0RzbOBxI4iWxlvQKlfO0j4WM13kVyvs
	 gNGv2wktmGSJk/I2H+kpCAnu8UCyiTEBiJ5PAWemUl60PqGmeJxC79KugJLo/blBG96Ah
	 ROR7CuiZxDdgi0QBc2Ve5mgSWxjqusg3hifheHeqGu14ICKtJEx7OSIPX3o/KyNLWdXVR
	 HEsk3VPl87q0JT9FOEec5Vo74gO5tYVyGQVA4xThtY41gJt4N1HVp16Ba4cZC1TGNXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611999;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=vRTEGQ/IX3GyMWGgV79I6zZCZ1/jVnM14bBNO9frMEM=;
	b=swxlnz37tV9h0TbAC+LmMAUv9QCettu95iO6HLfGxHPSGyOjQalXzciqqaFYLTrzMSId
	 RKwBJ/oKSHQUIfmK3OMpkaBAZcY3CZ9lmZxeHXdDXL651WD3QLCjUS/57YHC5v7kRja62
	 +sQCSLL+4e1sAeOvfdG4x2FS3W18Tg5gVt91JJbLRAXCSq0InoeUJfQwtiRcjMkp6cXsI
	 L+OEyoDUGHk5+yhQfk9ESy88SLMOc1CnBPMkA54LDT+gB4nLkmPCjwTYUaBjvDCNfeegJ
	 Rms6fEBPzhCxFByWqsZJsZUCKhTOA2RKnXyKkpy/BdnNzxOhC3oeLkmAJeTahp6T32w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=ArzpLSCn;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8066460A263E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 16:39:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8066460A263E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=ArzpLSCn
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c55ca0025c1so375128466b.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:39:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797611998; x=1798216798; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vRTEGQ/IX3GyMWGgV79I6zZCZ1/jVnM14bBNO9frMEM=;
        b=ArzpLSCnKPzn6WDN8z2usH3aG/+GjW2XcySC3Onuo0yCxUNM6Nmdyo1NAiVsYToQBH
         FlW1HlgjkLlGCUJrd2m463QdG85kaDnnlIpODZeFo/2pgWoDWoRzTRcoocKzB3KAjV6s
         qt+VFftwbvc6qhosOB2zslvxo970W8zJnh4IuQSIOb3oZOd8yJliWmN5VIKRhXm3Yq0I
         p64v12Y82dNWN/n42m4BfkKBA1hr/S1W6diiyfzVAnMjCJEh3JklZC6m5WxyEPj3WB1K
         9T2XtHptKgrzKtpbw9Z7Wv91R8XpZ5HQXCGrFGcSvtxPEbrdACCYPL2Mo1NkhYCJv14k
         FkJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797611998; x=1798216798;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vRTEGQ/IX3GyMWGgV79I6zZCZ1/jVnM14bBNO9frMEM=;
        b=tlDGQZx0dpWtctcDYuSot8u1P9ubswjVTCFoA70U0orm2TdlHMdcXy0hBRB/rkQ8va
         S2dU+6Kq5L4Fum5tcWzIZ8GmiP0gI/aIePrdj0oBlZMYNkIR92U8dBScSAR2U1sS4Pp8
         7WWC4GauFULCp9zFNzcCh4lhEXRHyeeKfqBQ1CMNDNU2c26CrV1S6BxFybxmDYGiFucz
         Ys3DFVkXOv5auuVay4wHJQumklOIHX+FJHlQfvbMGrDHQURxk38R1TECNQpcopiGeoyu
         vvu9axWpSzWIoamnuEuhuBpBzhVc8zST9/n1qywUK5/jKxygQjOyLBAOs4eDLy5ZvMwy
         HNNQ==
X-Forwarded-Encrypted: i=1; AL+hErGWoiOP9/JbEhuR3hufkcaeZg3CkcZ34or2gntSMzJ8nVnwWsm+G3SnQKYwt19iUK/ktf8cCe8Q6lk29Kc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFku9XRpFpi8ZZns2bxLnR4T8ycorbo2ebBHDo0IDhQ3tkXnkwX
	G07GQuOw4oGnZy9+gLAbkjrVRx0a0CF9LR5n7TijlR0mnJoE3Ovp0sTFGS9O88hjL4h5j1Bloz7
	6w5WPwrn9ag==
X-Gm-Gg: AZFdTZffBM8p4uKH36YK60NV6LoARTUwXaqWsxzhnPGxVnMr4VOjT+ihK3jafYLhWdX
	i37pq+eiJ4cUQyLQItAIXcR3H0mhpYlVtA5SJfpwWsKxrauJo4Gs3icwFeoTwUT74l0Mn8JQ1K0
	lqt4uaxp+jXMtAGAhyolqtGYEuuAEjeQ7vC1vHJSIZ25RkYa17zNWzWCRTNPxhaUjhiwji4p5F9
	Ab5jnGQeWTyAMQ6bUJ0wIAY+cWkxgJWq18pq6yartJHuoPLiUCGpggzRgm6Z650iQODu/d7FSJa
	hDcA98sgc7nPcQy1Z4GkeuEzVpmcDSSWVVVflI1O1EnZq+UaX6UVnD/zZ6uGQWy0gJop7BwxVDB
	sEm14Gsi3okS4vw/8qfgk5vvPQBGSPtzd94/DegtODTeTgMeuuF3ERwmrbHJ7prM04uNgII8mhU
	KVvr+PPOPgfT/unR+qMmihw+qqWw9tocnva5vBe/Resf9FRTADvD+h5ryXB46+hDeR4WtzvTnjR
	yH69uDvPsqiv1bbRPnPZIpE8hW1d/ocMDcXfTStL+5OWGQqca72sTWyyFDy5AsKpHkhWFSEFkSL
	xDoPG+bM8ZtsIvKeHvzWcP8xg9y8xpgGx6g6Bgfqd+QxUf+t3i+N0nYcL/X+X0F+1Wx/jie0u/W
	fv/+zmg+5yFQyiaDhIJdfC8k5ltiX
X-Received: by 2002:a17:907:9624:b0:c51:cbde:cbd7 with SMTP id a640c23a62f3a-c56a356b625mr473095566b.17.1797611998003;
        Fri, 18 Dec 2026 08:39:58 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670f122e1sm273991466b.83.2026.12.18.08.39.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:39:57 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Fri, 18 Dec 2026 17:39:46 +0100
Subject: [PATCH 8/8] arm64: defconfig: Enable Pixelworks PX8618 DRM bridge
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
Message-Id: <20261218-px8618-v1-8-ec6569ea3b1c@fairphone.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797611989; l=740;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=MHfM2pO6WfAvVVaXukpgds8K4hj8Z9/KKyfitRzX2v8=;
 b=kv5ynzZ8AtzxFoBz2NgQtZuVTfqDMx9nrzbPzwfCj6N9Y2RUrCV/Nr9lYdTYlGD1HnXFm+QGY
 OwXxPOy1pe3DkYecw1tax8WqsPlbkAalBxtgssntyP3EMvA36cQTr3k
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

The PX8618 is sitting between the SoC and the panel, like on the
Fairphone 4 and Fairphone 5. Enable the driver so that display pipeline
can probe.

Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 arch/arm64/configs/defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index b1d57aa26cff..5b96c852b4d9 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -995,6 +995,7 @@ CONFIG_DRM_LONTIUM_LT8713SX=m
 CONFIG_DRM_ITE_IT66121=m
 CONFIG_DRM_NWL_MIPI_DSI=m
 CONFIG_DRM_PARADE_PS8640=m
+CONFIG_DRM_PIXELWORKS_PX8618=m
 CONFIG_DRM_SII902X=m
 CONFIG_DRM_SIMPLE_BRIDGE=m
 CONFIG_DRM_THINE_THC63LVD1024=m

-- 
2.56.1

