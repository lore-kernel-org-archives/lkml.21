Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.238.236.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796849741;
	b=P8ob2Kco5n062B6sSJTejrFDhtm3agRnQpZ3Lu4YGqc1YhS2KCU8dfU3Ls/ULUtjmW+R
	 KlIw9NUB/jXvrEBr13tB7XXQpDOwPzMX7gXeRvYa98APNHgNtWnEQfECaMQKbIDqd8HJE
	 24sUT+B18QqA2VCzn99o3X6JuKGOjsiyQiJMLybOzy4jBx2RuiiI3U/ny2tr2ipsWogt4
	 OUmfnK38np5VoZxds3wN/rYY0dplDmm7gSK4JCrOE1c9FCz6Zfs7AxryHK+ScN32nD6lq
	 aFt9AS/V9g/+EVkyPGvvccYBOWZpuMrMkleltQiNV6COxfGr2QsjAOl/iUd7gSSiMOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849741;
	h=DMARC-Filter:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=BWsmmcxtMeQa3VI1aQoih0UCAvCM2kYQW/p4BzaYks4=;
	b=e1qwG0XC2hK522efnJWYTAy+lmUfr6vc4SoQu6QFNDvWpfoF0ACQUXFQ0EWawd0GzWY4
	 EyPA1I/p1qsi2uNXMzGXfOm4kMovWwkD3h2sVaftkfJZBovf4P1CrgTyBGTm8z4u3j4rT
	 vql5jvzaWJFjIU8GiTUHMkC+u4ikF0pGM+g9/oTcoPhOnt0On2zJPYTbHLgjBga1oM8vf
	 VWLghKiEwaz/+ylsUVVs/GnRotvZNA8bkBue6bZm3vws7dJcO5Cy6XtOq7S2m1rPunUmD
	 7kqBcRgv3jKXM9Ken63c2wvrbHtLVP+kvGCp/BXpZfnnb5AW5jzO7wHFL4IxUxXJ0Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=eDVMzztS;
	arc=none smtp.remote-ip=178.238.236.174
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59F99606A68D;
	Wed,  9 Dec 2026 20:55:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59F99606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=eDVMzztS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=Cc:To:In-Reply-To:References:Subject:From:
	Reply-To:Content-ID:Content-Description;
	bh=BWsmmcxtMeQa3VI1aQoih0UCAvCM2kYQW/p4BzaYks4=; t=1796849741; x=1798059341; 
	b=eDVMzztSHkJvPOwlBV47mQ04lR7Ghk1OfWDhlQO5Mp3A76BLPXyxNjuLZbTF93fhdbIbOPUrIQa
	zcBRbZTjepJMz+V/9zBweNl2hnCd2e8F+D3N6YVlXq5F6dHuhT5TKNQDiCbIrZNSTuVeTjt9EPDBq
	LJtlUMY3J9FUIy0sTgNP5LVaJ7rnzZb0lBzebJH5N8+WKOpODV42om1Yly03o/LlrzqQFHrFB1jcx
	W9kxTmJtv1jruFSHw537F3GWLPwG5cZWHGnTJTfoggPqPMc42st15wgGvZ52sN2hmvgsVTI83FGRf
	AhCRbxO8D7c+ibdh1SYjQ3r4iL+UI247syEg==;
From: Andreas Kemnade <andreas@kemnade.info>
Date: Wed, 09 Dec 2026 21:53:49 +0100
Subject: [PATCH v3 3/5] dt-bindings: timer: fsl,imxgpt: allow to use 32K
 clock input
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
Message-Id: <20261209-imx6-idlestop-v3-3-802ae284208c@kemnade.info>
References: <20261209-imx6-idlestop-v3-0-802ae284208c@kemnade.info>
In-Reply-To: <20261209-imx6-idlestop-v3-0-802ae284208c@kemnade.info>
To: Russell King <linux@armlinux.org.uk>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Thomas Gleixner <tglx@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Shawn Guo <shawn.guo@linaro.org>
Cc: linux-arm-kernel@lists.infradead.org, imx@lists.linux.dev, 
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux@yoavmoshe.com, Andreas Kemnade <andreas@kemnade.info>
X-Mailer: b4 0.17-dev-1b309
X-Developer-Signature: v=1; a=openpgp-sha256; l=1081; i=andreas@kemnade.info;
 h=from:subject:message-id; bh=6eOpv2hsNxOslA2qvansLJA6yeNRBMJmJI+2VAtRs9Q=;
 b=owEBbQKS/ZANAwAKAYRhRfpAKNzxAcsmYgBrGcAxKLwtDixrX+nFQ4/zNMLv3n5bdrcbs8pxE
 PCfhGHRq/aJAjMEAAEKAB0WIQTY6xCZL0TEE1XHfFiEYUX6QCjc8QUCaxnAMQAKCRCEYUX6QCjc
 8WKpD/9+PWTJSYlp9eMrjM8zZKRXUZJ40/6znh9NOJE1rxKjsWmhqW1T+EPl3qlwY+C5e34mmQ/
 sDJ4pYHShNrKdqPhrKCtEB31in+V40f1cLC80aY1H/MrXom2DA2khCtW4U9LofQrlUz4q/EhWSR
 Ks9qTa1ZO7cFqimA+//jkTulzR0XBsDN3eQnnRK3+txwCmuETOfL1yAlRH8+EO5VKzy+7F4LguU
 J63/Y6wrvk6FvAlw7typbFkd0XEClNItvYpY6XECMrKt5mThIZt+xnFjXOxlS4L8n+cUf/vIJA3
 kNkVI2onsCouEHrCaEM9yf5MhQpyFr7YvTOCIc0uq+zkte+/6A2iOukXjV6WfvtUXrWIma5WLPf
 bERG7F2rr4ledEFsDrPOABVI3tbEIWdXqQyLYb3LJYtNN7ZP7W/9j9oEst1V1h5igbSDWlquh+K
 FASzTeyYklHSaokESeb0srUHp6o4e3HURUJaeGD1tOrPux9EObsNf+7EOwUwrrrD5vgcpMRt4+L
 +IlNfc4/iAj1A7QYkoY09XqRTKp2McheUbe+ODN753MPH2nVJ3uOkhrq/nAcJOqMy9Sc6VQkbrw
 33KJp8FtXSoeU36tLBPTBcZgNL0wt8J07fTHCVFkNsURBwjY6ia50/k5xpT7DQyflVlEbWkv/9y
 eObxgalFXvl7Ccw==
X-Developer-Key: i=andreas@kemnade.info; a=openpgp;
 fpr=EEC0DB858E66C0DA70620AC07DBD6AC74DE29324

The clock of the timer can be selected, to allow that to happen, add
a clock with the name "32k" to give the possibility to alternatively
wire up a 32K clock.

Signed-off-by: Andreas Kemnade <andreas@kemnade.info>
---
 Documentation/devicetree/bindings/timer/fsl,imxgpt.yaml | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/timer/fsl,imxgpt.yaml b/Documentation/devicetree/bindings/timer/fsl,imxgpt.yaml
index 6d41fb1203793..df4e28c27f531 100644
--- a/Documentation/devicetree/bindings/timer/fsl,imxgpt.yaml
+++ b/Documentation/devicetree/bindings/timer/fsl,imxgpt.yaml
@@ -53,14 +53,16 @@ properties:
     minItems: 2
     items:
       - description: SoC GPT ipg clock
-      - description: SoC GPT per clock
+      - description: SoC GPT per or 32k clock
       - description: SoC GPT osc per clock
 
   clock-names:
     minItems: 2
     items:
       - const: ipg
-      - const: per
+      - enum:
+          - per
+          - 32k
       - const: osc_per
 
 required:

-- 
2.47.3

