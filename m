Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796001624;
	b=uSogS3CguIg10uWMBUht/0g/AXS6oMUE1mW2D/OlD1XLBfiCw88S7Q7xPXHHM/jVHGdX
	 Ddcr40a71eZ1f+ycEWWqnFpxlgjOfCKuMgTbm57gwXenRtFZfxtFqYWeoml0onHDpqZcd
	 c4ONnKHdaluIfrXHv/LRJt0MjCXhzjco6XcKnGbeS7b6vf7Ad/DHZaKdJtFDhpS4lm0at
	 Gv8Gg5Wlhue2s+tZ/T1kwYYtWU/br6dSG5qvjIUb7aI08rBRJrb0/o+vtSqJDm0lsNV35
	 dbIdk5AbggNlqz+PDPehypxwv9dGD1v0stbgJgFJFqx7GlhXDQfRZvy+MvcKMPkl/xQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796001624;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7YWcmZZMPUpVFSn5LkuQemPfGGdx5AItvutnCkR2t9s=;
	b=YxbJwovrbtqH6qeeBwzwvo/EbQkwaefm1PTi71M7msg816M+qbGOXgrR36pnutWA9m0U
	 6x5btVzRAMkIc+O3prRwveAZuwcAv5tM3j/pupJBJMg6U/zxNBQHgDb7pFN8l5qH7Um/Q
	 3CedadmQzl1il4pyDkjsjdTd6Wiwb7i4uC6kjYsXmTh0+Cn2rzXxUYFSTv7Mr8GJTjzkL
	 cevLukclRmDpGBKaGepS3Mu9YhAU7SygR1XOnP3XpXH5SQ2XtlZz7WrQPcH8WcVWCxh6L
	 Y1vB8cZ1df6L3nCOES4MDrx+NzorfFn5yOYBbEgRPUBi8X8+OFstGRvGTDGHcBdcUrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uhpesQ2R;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 168DB606A32A
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 01:20:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 168DB606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uhpesQ2R
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb6c7b6dbdso91221245e9.0
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 17:20:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796001622; x=1796606422; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7YWcmZZMPUpVFSn5LkuQemPfGGdx5AItvutnCkR2t9s=;
        b=uhpesQ2RsjrrGoyf/csbC6QHOpF4JL/xSgwkQAvJkGXUe/dQolhYGH7/VXWAiTBu0Z
         xO38OxQJBEPU4uKp2sD+hsGa+CkzPYXRgGzWmUuaIC6lEyAFZo6jFmVqwkVqhi/j9XA+
         LFdWaleXDzj+fbdE7tPXpIjxuK6uv3bPTNJ606+HqZ95bD4mWCHm+n8SZwKeJ8r4MYfJ
         g/HziakYQKHqUaLXQ7eUMzTYJ0GihO+YdYFHj6ny50EVRc3EWATUdqeD1tYsqsiaiGg5
         oKjNkCGZOs6fUV6QE/rZn9HvKzYALxfuz3BuO6fO4Wx/pkahpry0x60PijJwJr17gytr
         iMTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796001622; x=1796606422;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7YWcmZZMPUpVFSn5LkuQemPfGGdx5AItvutnCkR2t9s=;
        b=zmiE6HJRQQlYlYm5YoeP3/5MynhBhheAcwi5CBbhuABvfy0g6SWSc29Wl+GkIkZFza
         cvSO4e8OvQraSdywxW4mQyAuMgF7I1Phn+6V1I/eFM1kr2+tZsr324YDEOPjxBgqsOr2
         4YIf1CE/8iwac5jQBQU7SP5T9iTglytGYlVSXtTZVHmz0kDIAQoooj48o62MepQJ1+U+
         rPV/uoSJlK7TCElYQqs1wAz8edzqNADF4DKAS8Ou/TtWgxiwf6Le+QVTr1MshJ1eyBEw
         TCVsgfO9ymm4mqYuZqu1fixHPYpSDnhFma8gxri/M81LSuVYOMlVXbVzytGzKJr7Qawo
         YRqA==
X-Forwarded-Encrypted: i=1; AL+hErHv53BpwihIwXSUUT8sRpqgy6ocC1TKTG76K4/JApdBTm0e5eGL1LpOrC6TAyaxutfE9omW7n7JpqCBSeQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+3MIe5iQNpUOdUJW7M5UDReGBH1q4/+/BXLsu+umJQD38lUMPU
	Loc+9jl4s52BIrjpRGFN+auvvxduA1Ceh/tITzREibdb3DWIICa/It0=
X-Gm-Gg: AZFdTZfEINRhQa9eAh9fVqPKlgOd4AqtMNx+SjNrGHLq85hwxoebvTLbj9N5W1d62si
	iOD7qLFLLmeZbX5lesvO713cOOOoqQIgyBK2aU6OgwlQKRovRSHN4KYy8Lve9+cbSK4eiYhCji+
	QD7zn0kIfcRbzleIR0K+ehwfls4sUgznShirQnRabKWcHb51s1QCRxcULpmEhuGBxzFdueD+fUy
	c2kgJMcz4IdmCwHcFaPMXXr3ovZvOyUmSEjGSpCqHVuDDteuch5nQdx5hkZ87xHsW1txTVgTbBw
	j2k9e+J6xA5+Dkuqw3/bPDcwQymamQqyzNpbhQen/SigRwrSA6hXbRmROoVFivipKXAh62DG3xk
	BgGfQFw0M58WW0jY6GVRcmrx5DV5R/QTsKhR8tBhubRDwWBi4zpUtzMdbUCkXSmeDGJV7C9koCl
	mnMLG1sco5590dTyRdAa8+FaTFqJQ8UrgqhjzBIjKBVasRcF0aM9YjyfGltharP6Sf864Lq1K+d
	FVbcUhFOUZH/jLWlzx120hzu6Gtmc6osq5qtkQtU8zVE7yH0mFwnVtLyA1m46IM6D8xbkR5kwtS
	iyzaIA9yi+DsQvUroOUumB0e1tPn8dGxtFzPwyUCbnFaSc8MuJILw7BgWejSUgssp/SBEdeNZT1
	mwIGIuydpUwjbErvGOtmH
X-Received: by 2002:a05:600c:1c08:b0:4bb:7757:fe6d with SMTP id 5b1f17b1804b1-4bb88804c5fmr792383795e9.11.1796001622384;
        Sun, 29 Nov 2026 17:20:22 -0800 (PST)
Received: from h7015t.. ([193.207.232.28])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853368d3sm860513975e9.1.2026.11.29.17.20.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 17:20:22 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>,
	Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
	Abel Vesa <abelvesa@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Subject: [PATCH 1/3] ASoC: dt-bindings: qcom,sm8250: add arduino,monza-sndcard compatible
Date: Mon, 30 Nov 2026 02:20:12 +0100
Message-Id: <20261130012014.181326-2-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130012014.181326-1-gianfranco.mariotti94@gmail.com>
References: <20261130012014.181326-1-gianfranco.mariotti94@gmail.com>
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

Arduino VENTUNO Q (Monza) uses a board-specific MAX98091 analog audio
topology that should not be tied to the generic "qcom,qcs8275-sndcard"
compatible shared by other QCS8275 boards such as Monaco EVK.

Add "arduino,monza-sndcard" with "qcom,qcs8275-sndcard" as fallback so
the Monza sound card can match its own board configuration while keeping
forward and backward Device Tree compatibility.

Fixes: 4ba2678ad03e ("ASoC: qcom: sc8280xp: add monaco/monza controls for qcs8275")
Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
---
 Documentation/devicetree/bindings/sound/qcom,sm8250.yaml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/sound/qcom,sm8250.yaml b/Documentation/devicetree/bindings/sound/qcom,sm8250.yaml
index e2e3fc99e6d9..dadefd41ae8b 100644
--- a/Documentation/devicetree/bindings/sound/qcom,sm8250.yaml
+++ b/Documentation/devicetree/bindings/sound/qcom,sm8250.yaml
@@ -16,6 +16,9 @@ description:
 properties:
   compatible:
     oneOf:
+      - items:
+          - const: arduino,monza-sndcard
+          - const: qcom,qcs8275-sndcard
       - items:
           - enum:
               - lenovo,yoga-c630-sndcard
-- 
2.34.1

