Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796733721;
	b=yYfLWByIRgmiLNJ5mCJuMG8FnLXk/mPYPTbxaccNNpPXO5wqLOycnzhSbqlqjGSQk9r6
	 80dMxoPQ1/YZk1gImCrBp884D6TQdH5wyl16vEBU9ao1MqGdK9ipOlUlRMGZtrfHmxR2y
	 xfZ/BwKPnSF51w3rM+hnCaG3/MNU6bYsepWv2MKKoCPocrQXl5Ae4KgSGyenrSLdss2Ae
	 qN8QK5BJx2+pFJJT3GG3Zsbe7VivCVLqaEg8GvBloamDGxc84MwGxmKTPTh3LnnNT/pAx
	 PitNcyOokI14WqL4XyNng8K2A4FJ0IdaC1ZuWw3pbb0kYBmtMVHKbpeWVV+klFbRyVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796733721;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RasVRzt5BSAwU9nANSyfsH3MNXe+l8Z8yVQSBiyQGz8=;
	b=yNFNwk+dgX7U2ptMBTxndyV2g+y+KSb58RIwZEvdG/0ZkQYsRZesqwDxxTpLtkN3Msn6
	 s7EwtfuvU5FmN3fv7Pr9fqJTnQ0ojo++IJw8+MV2T9cm/imkHp9vIFrRqEPaSu7PYSgUI
	 J5TqAudmKIs5oQSMgdxILoiYFeizVJzfaoKAWwRmD2X2luc686SiyFU3+Zn/PhMI6t/5i
	 jEN9rosCPTEUQE3ElXWagvjDDj4sN6CxyY/hVPVyC9/T0iN7r7MWNdmq8ZZdWEX0jr2eb
	 i7uhdth1pNKsDRgN457Huf+LNpw9WFFisFf6KT8cibOCHkTZ0KBu9RHDA5lI9EUpctA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SnZV4WFb;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44023606A33A
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 12:42:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44023606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SnZV4WFb
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c52640e8b95so607019666b.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 04:42:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796733720; x=1797338520; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RasVRzt5BSAwU9nANSyfsH3MNXe+l8Z8yVQSBiyQGz8=;
        b=SnZV4WFb7l2eMmWH/uPTkGAmLBFhollFm0LLPvuO60gMQKQaLdsHh9q7b3B6NTdc2/
         EaShfKP9X7AXxqARPuxznz2wy1CLTN2ct+agLDbSH+6h+ek1ILxBX60J73SkFO78vitW
         Fo9frlm1iLecMfUrHr2Oy30e1wtcKLgfjzW2d58Xlf7uxg4MwcLHHsvT2F+D/Vs7GDOn
         nlNCw+Fd82rqj3fMoDB0gQd8dVaJ3A+dKNNreNfZSO47zmvZWK3RM+kg4YE5y23G5ISh
         uB17YIsq7jbO2H9UNoQBG4AcnP73OKkS6Sf/xAVBSW27qBcej4wm+pD+gka4PuwdcJw9
         2GZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796733720; x=1797338520;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RasVRzt5BSAwU9nANSyfsH3MNXe+l8Z8yVQSBiyQGz8=;
        b=M73Za56KhOZalysfKYYl71ncBDw1bnx0CCk7l4mlEcFozHewZPgesqrujxVAOZHt2y
         7DmFn35XeskXvx+uQMulZcWt/CUN4FYQ9qgvjbcvmO55GhRb/4gftFP85RXVNwA9E882
         oRxnYXf9ZQI73V4E08gTli+8pVTq4/5d+YvRffmNGCqC8+4jjJVZnQxPnZ7qrnBccbTX
         bNxhHus6FZ3QR2WDKtQluF7x2bB3g9Y8AGdISmBByI0Wov5dJ51vn0xEaOkBnHc9ngQg
         /I7iw5VglA9GaXb+T8AkLUK2ckukz+DNDR05x4AMq0bcxg3TYUFmClWf3jG1DI2BAZFT
         iBgA==
X-Forwarded-Encrypted: i=1; AL+hErErGSWwbusBjaOj5qa7b8VgIj6v0rnnHW/e0FvnA6uJMqrmbCIBjbbHH5kP8ctnVYGqBzA1VZMMrZTvNxw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGLiLCWvIYi6EsYkvo6Z4JJ5hPT3zBD5lVhnVgxttS38TksyP2Q
	YIdonsizrWUi2isJFzLzBcXpPWHC9tnZJAZO9sJma2qUrQ4lKd6kWacE
X-Gm-Gg: AZFdTZe2alEvVecbwg+1cPucGMNsvVgTb1rfncwfj0yFh0hNEwRfOmHwpfnZq85zHH0
	0x4yOJaoceXhSh78AmRXLHe6kGEonFP1OrBv5dvAwtATu7YXDvkjZ0Q6mmXMb5FEaOXemtytPvV
	/8bgXzo8BB45aK7TFpvtJKNs1GBAYCIsMZfF4rVc0LcTez5WhWIBUSIQ4HqJvxv3QYvHnGdSYRj
	vukILa44+GmWk9AjXeG/yfQ4dONR2vdXjyEY2ZE1rRlTkA+QUIpUxsOJssliDOfNfaw+WNs1xvX
	3uqNVWm+pb72Fs3eW5xBfUGKDO+n5btbox4xom+XdL5DaLwj/hZtNNTgI8ZlL8kIjdo9tsSqnVc
	E2Dn1CotyYHdkyjnCap4cVPWV62PIY+fvEKCvH7vLHj0Cg1doA4fKmEqk1+z6GFHZofw4U1ojBq
	e01d1l2TxPpKGuwqZp8H62WlBRXidKbwrc74h2zqY5cOhTxZRAbyXgs5gRQJLDrT7E8Eraiwphh
	Rn9mazwqPGMgaqvWPUyn1xLWzt6DY89lsv8F+IlhpqRJ69dRKrsoVQcERqEiW/kQo6xdtZhi0yu
	F5/4IGWPSzC51WGF9cHGCseFo00gHcZpCGYblNgveBKqLIU9OvC6l0hHQL/NcdkE38kVVQxj2o/
	GtOYCXVRdqA==
X-Received: by 2002:a17:906:d555:b0:c46:d493:501a with SMTP id a640c23a62f3a-c52621f7019mr860964766b.22.1796733719334;
        Tue, 08 Dec 2026 04:41:59 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b7624sm513146866b.5.2026.12.08.04.41.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 04:41:58 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Mikko Perttunen <mperttunen@nvidia.com>,
	Svyatoslav Ryhel <clamor95@gmail.com>
Cc: dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v10 07/12] dt-bindings: display: tegra: Document Tegra20 DSI port
Date: Tue,  8 Dec 2026 14:41:36 +0200
Message-ID: <20261208124141.181932-8-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208124141.181932-1-clamor95@gmail.com>
References: <20261208124141.181932-1-clamor95@gmail.com>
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

Document the optional port node, which is required for correctly modeling
a dual-mode panel.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 .../bindings/display/tegra/nvidia,tegra20-dsi.yaml          | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dsi.yaml b/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dsi.yaml
index 59e1dc0813e73..0f4837648d179 100644
--- a/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dsi.yaml
+++ b/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dsi.yaml
@@ -83,6 +83,12 @@ properties:
       gang up with in order to support up to 8 data lanes
     $ref: /schemas/types.yaml#/definitions/phandle
 
+  port:
+    description: specifies the connection port for the dual-mode panel
+      and is required only when the panel is operating in dual-mode
+      configuration.
+    $ref: /schemas/graph.yaml#/properties/port
+
 allOf:
   - $ref: ../dsi-controller.yaml#
   - if:
-- 
2.53.0

