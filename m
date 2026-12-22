Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797949945;
	b=tFWJx4E/FOvLGjoLrfIlIb+kNleKFB6sSURk8ZbC55rt8BHjW+3CKb727ebFdUqbiwTk
	 mob2rUq6+BdXuBe6Z340gl7hUBq9XZb2P/yYUMl3017HPKk4ZDscIMnFUQzaKz2lwWjTs
	 PGN2gJyZzaVW8kty7PyXXw7hxSBBlzbaHKU7O5Jh5b8hv1367P3/kNfz0jjh1EuVtNEVn
	 J+uuFxOpqLOiAo7Tgzm5LBrwLHPfIPKq0AFkhXh26MPzrTEjLmjg73LTqk9QBvsiVmI+L
	 Y4bhIRSilmDyWcMLDRjmYV74S07a0ulZNSnuuB6Lb9OtiYYSpaSxbELogv5SS6b1InA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797949945;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=QK5ExwTnaUXHo8Mqh93q2VqnLtDY4eh+SLodHzFtS5k=;
	b=3OFjruI44AxnPXE97XeDwl/keD8b/JD2mJMv82da98n8OT9fDZUoE+qzKiuwnbxaRLr+
	 Sefv/fSN0k/0RK+SYoumx51Jy/pAjKgitk1J5nxV99RMjYBa0cBthilQDVbBzUfWNB6zu
	 dceyqSq7MxAVDpnfLtUBQiUjd4oKIL/LI3Gis5c2gMLVLX1Dr0eD3UX8KGDYpdyu7cTky
	 p8sD2d+Y92d0hzIzttYc5RQw6LkP5QHzrN7GV+b2M7ik44EQHvGgiTPifVWswTUoTRlnq
	 hy+ThI9EnIQ1yLUCI6tTv/xYb5modwpKpL85aH/g9arMlEAISk5geClipspFV1JCNsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=Nx80UWWS;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 094A0606A33C
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 14:32:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 094A0606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=Nx80UWWS
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c5990c7b0cdso136034666b.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 06:32:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797949943; x=1798554743; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QK5ExwTnaUXHo8Mqh93q2VqnLtDY4eh+SLodHzFtS5k=;
        b=Nx80UWWS5VeiDeR0yDxsXcbSMTNV0F+CVBGh0mq4xD7s+nGXl4/DlmVWIRkgWLSqJS
         PwLdw/8sEGkSDQXK8cK3JVciqFCth/f0RtrpBSmh7+CFScZwewFEdLw3ieBX9Oeolt66
         aWXPFi+TqAU/KWFc3uSEnkqvLKB6Wfp7vqkwa2y176CWZIkyvowKFEL3sgJOh7mzSF//
         oXoWWmUpRLor6MiI10sWI1c0TX3vvd4SHSTm0MVuQZyFiSDsVPO4gKgDbjF7cEhTsfM0
         EsPXqxb5z20nxe2La/iJ34qIjdp3jQVqnPTH48988FG4Is6DEYEj0ShBaOrApvSr87Gx
         gurA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797949943; x=1798554743;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QK5ExwTnaUXHo8Mqh93q2VqnLtDY4eh+SLodHzFtS5k=;
        b=0cJyVHV9ntw7E1zLheKihMwyD8kmdO6ySre6vLUv3TdDkRMzldVQq/DCy4Ae0LssIK
         x9WAe2RyRnmvJf8DgmoUyOllFDvi42JHEuW+zr7slcEG2N/YZiIDrGKL/N7iLfEE11mF
         o+WSQn3Wt/lqjyjiPbEthWgg5jpfhQj0eQeuAIw8sLjdq4PzYSFxfk5NQE73hNIuJO+F
         VPdWky3dWfGgnWUF9wyDfy8EaAnU68ur1+9P0I0NL9CEmL8XVcrxNnEaEjlFGy9umVmk
         C4RUto5+VyYcrZbIVNcCGTjflDjU6745/eHYAaMkcMgmne/O+GrHp0DbVUuAlwR54Flq
         b3iA==
X-Forwarded-Encrypted: i=1; AL+hErGlV3UekyrBbiDv29kyo230vyxk+VIcEzQmU5PwL1UdBKw7SlUQHmONeRiHQ46GzjM07I3Bf98Td1EXEOo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEgmhDw8quikAjZcXyg6V1RRsaAtjQrboa1tmuWHEAsE0AezS3w
	DGSFEbam3YG91bhZoE6v5NHvafk6Jfx1Gc1vredtcTA7vF4GgTNh9+2T4dPJURlPXxo=
X-Gm-Gg: AZFdTZd0iVVI08yFISC1Kjj2RlQZookmzY8R9QN67YZX2djcePU9PsUrB+UNm1qDWyg
	fbvl5aTiXc8x+eYvDr1Ovx5YYZ0aAkZINnw3HPvzPurN8vC1Fqn3KHYYk8+TS7VTrj83v8RO5Om
	DOCECMPf/IuzvcOeMblZoA3xqYLgII+1DaYc6u1nCh8jxWij3CvC97x87rOXg+g5iuXNkf/3J7Q
	CUM7R7nSBfrgABSmImhinbhglGMOgJj/l3m8yPk8tjGn33hFgu7wpnZ8A0qynHP/9Q78OWAHaYe
	Z/6DQhdmwHAgU4Z6sm4b0k2pr7vGvb10/yyelUHIpSel0QpNNl8UR/P0T8EHebZnWfqyvP1YAMr
	FlYhCYPo/QfAwdZ+yXS9mgwRSzETuFRbCdMM4FgNc1X9SQuqiWtPAzyrKHMahvsWxSl4AXrGe7g
	BZGDCl0SiimF0eiJI8h1YGyc5YgPPM242hDhij3as4wRlhQQifdzJHQqy0lheMZhgQIpf4ZTb3w
	PHb3k0imP9t8jYQ8PZUkrCzj7R+Nf5tQCSAHIJNBmcK23iNYaKQq98M738rwoc4aNOUh8bZO4qK
	GnmCOYNMwPAto8J9Zc6pEb1QxEBnCm++rk05g3/gU7ngs/gYNXppukYUf1duWJMxpm3UZ/t2hVx
	NrEN5rt5HqH0c4LwFhXVayIY9W5mO
X-Received: by 2002:a17:907:7b91:b0:c52:58d6:d69d with SMTP id a640c23a62f3a-c59ea937367mr155251466b.39.1797949943429;
        Tue, 22 Dec 2026 06:32:23 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f3373sm245855266b.44.2026.12.22.06.32.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:32:23 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Tue, 22 Dec 2026 15:32:16 +0100
Subject: [PATCH v2 1/8] dt-bindings: mfd: qcom,spmi-pmic: Add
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
Message-Id: <20261222-px8618-v2-1-5b8052d07339@fairphone.com>
References: <20261222-px8618-v2-0-5b8052d07339@fairphone.com>
In-Reply-To: <20261222-px8618-v2-0-5b8052d07339@fairphone.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797949941; l=1003;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=eFtROkGJrJ794WR+ES7p5UCq2S8V+n2kTJmxSRUDtoQ=;
 b=mAwadMA5Bn+aSYRwPVK7/VYCObpZssfbz6K3GwhH5pAo/KvnApgg7YRYSTrUu5uQUZTn+8Mb7
 IXXSPtHU9tLDNvdhAHmXbFgWAsr9lCXtkONHU8DMojsPqCiRCYqaBo9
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
2.56.1

