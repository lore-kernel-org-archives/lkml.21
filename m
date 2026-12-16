Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430120;
	b=CgCqInM2mSNxfoRmuKSbMh0dWfIY1gzbznme66SnbxiaeNIE1//s3ZZampkfIkuk5K7a
	 laRh8a8gfSzj14XJc05z2mCAeAOqhvo3jZcm21marJlxrvdpKG6xatUvnjUFFmOlOuQL1
	 /i5fhGuQFK3KSgOwlEo1rUcJRsc+gUKu59DoT0Ona3Jd+CLAgBCiD5Txv+aTF1UIcGOuJ
	 cnSrFCy5aFmVBEcvuCKbipQoZdBDhm5LA+zD06X9uJsFHKoy3fwiSWAd1Si9dsWTB79qL
	 H6LgOqXKfumCMroVMlFPdGssO7ttkUX86jADJdZ7dfoR1ITUqXqBAVmEjeY7JYi6IDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430120;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qCdanTa8mJTp74BGHh3U42vPyc5iNX3ziA10aEK987M=;
	b=OB7E0nNYQoKqGYEPzZ2mg6qa0wKw91i5wdeGyq+LS6+DFj49zf5t/hJ8a3wCFfJMHXPZ
	 U8N/EsIIs6yJCnBgfcIReU4lRrfyVabki/gP/34QmM0mhcj1kcDQy2ezkWorTCQ/Kak2j
	 ixbnBUjLB84PZDLJyihqDHwTkDuQYziIOjy44W/vRwUPYgsttfLihIddbQzEQEGzefXr/
	 K0bOw17qW4i/0lDJ0d//UvC4cKbTVDQSIBfI/QGLclc/LM1SFvtJndazBSzXkKK558iI1
	 Wx5cFXzWLVK0uhFap3YNOmbQ+zE4WkS+PMsb9rs9Jh79ZbNNwJZSY/0KQbrFKFgEn3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fqQ6FzZu;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BFD9606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 14:08:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BFD9606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fqQ6FzZu
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b955bb851aso54067a91.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 06:08:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797430119; x=1798034919; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qCdanTa8mJTp74BGHh3U42vPyc5iNX3ziA10aEK987M=;
        b=fqQ6FzZuw4K3cOTYQaKw+2wteOrqie0Rr6Lodfvk3MbELPkNzQKrxRjUbUz2XQ3258
         GksLE1cEGl/Mj5DvO4en67pA6Ust61TchBZp40uZKnspwHCiHhg3PlMQ5xHEiVtSNnch
         bXAgnPIqDboAvFZkeKAjxp9vn47PN9OrCLDJ/hXWJunWlEPmP+LJKRsUG78XinbJ34cx
         tAyxqKerdE7jXN7BpD+MhWZVsLe/Skw7ga5srKfDuZFINiqeUrcFx4XaDh7K7Zo16LCT
         lwHcjk0DNB4puAYv7ZQUAamwd2AFGxykcegpBDNHB4XbmJyj8FT6aHkRN/yU9pk6cPao
         USlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797430119; x=1798034919;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qCdanTa8mJTp74BGHh3U42vPyc5iNX3ziA10aEK987M=;
        b=1or8SDswq4GZrtYv6wules49ZcimUs66cKqE8XLbGDj2O4wSHKm1FdMpmECycCw74V
         H/YmarEUaYKXFIz207YsCfsv4R3ofmdB6H9i6ViKaBXWcOJD+wwm/IRO9YFrYYKWq5IL
         Sw+9GADYVffV5cwdy1RzV6AQpZYOrJ4AdGaKV0Lui2CvkVbnqT5KN68gYyRtl9htTWYr
         n2hqrM6bbhfONJeEDNu666xLMk8l4K6rBcHBIIiqBKd+F1tFnFy3x6z0z1xuU7zqIIoX
         QxraYO6yTGyAv2HC6ZbH+K31HwYDfWImcme+yMEeupCUcez/624z29Iuk0pIsbXAtK3m
         vvog==
X-Forwarded-Encrypted: i=1; AL+hErG6a9fVieB1JbwpnHVUU9UKttj1XdQT41qNHwXyNj6wAowjR4udalpp2r1AJ2FFl3PwB2t3WWNHdMK20w8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHLL5zEroC5np9sdgX/oZkCEHtLRpsftzPVzDrFATTJJDVF+F4a
	AJvzHT//YJ2lKyMQpltu/7rO6Gcmy1Okh8+kn3vfbzkDrg4HdEiBYhKf
X-Gm-Gg: AZFdTZdcAcxfeEgDrFgPW47jjhgmk+bYrldRTgcD0KelaqVW9KTg1ovi/Hv8AxVXpVq
	N6+W+CpWDmo3k14Ha2u958o62ojNmMhBse0jRMA/d1QNTVMVS3oCrUrURjih6D64VYg1QVHdtUJ
	yuwLnhKXju/mvQhJ4hJjhBXKgBKl1KlghkJhYnbvr0rHmkFyvHwE2LzxMUrDVTw99/HzednqpYq
	eCLBnd4K+HQXWTOgI0W6rzhrbQ5wbO2sY/w/YQ9L2zXy99dkXRniG7q/FBG6p2uSl8Lsr94SQ/g
	PmeeIOtnI82lAJTCCoQ5XPUvxGWhNs0/taLFJphpChCLryre7PdEjM7uDVA6RA/wlHWfINLrZui
	LhEZmdgVBE7PwdLcrn5+KV1Qjf0Fntkd48BfIvdox1wKdVH6pMxOYIK/Q7sZZ5QlpKSDkJZE9tg
	GJ4HE+Yc3Pf5+AiRhsiZtK2ysBWn93y/OymjWzT6Yf7pFcXxj8XROUty08TO88jjKYBOqO65Dnw
	wOEVpEXVksg0fdgarANsbKGxLseUqeZe1EW0KgwsPJUKXDkahnkWeZCRX7FlpRRGEJn7SXFJkWh
	QgH/a9CmrCQk3JwqDeKAkXMHVoYNmpq2b4nymigNLyc/x308D9Z+0Q==
X-Received: by 2002:a17:90b:35cb:b0:3b4:9d6:5be1 with SMTP id 98e67ed59e1d1-3b9461c6e2amr4669072a91.4.1797430118773;
        Wed, 16 Dec 2026 06:08:38 -0800 (PST)
Received: from localhost.localdomain ([240e:36d:b0b:7850::a60])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef797055f3sm5324638b3a.16.2026.12.16.06.08.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:08:38 -0800 (PST)
From: Jianfeng Liu <liujianfeng1994@gmail.com>
To: git@fhannenheim.net
Cc: andersson@kernel.org,
	casey.connolly@linaro.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	drgitx@gmail.com,
	jf.bobier@gmail.com,
	konradybcio@kernel.org,
	krzk+dt@kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	phone-devel@vger.kernel.org,
	robh@kernel.org
Subject: Re: [PATCH RESEND v6 2/3] arm64: dts: qcom: Add sm8250-oneplus-common.dtsi
Date: Wed, 16 Dec 2026 22:08:29 +0800
Message-ID: <20261216140829.3579858-1-liujianfeng1994@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207-kebab_dts-v6-2-94aecc0b5bc5@fhannenheim.net>
References: <20261207-kebab_dts-v6-2-94aecc0b5bc5@fhannenheim.net>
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

Hi Frieder,

> +			clocks = <&dispcc DISP_CC_MDSS_AHB_CLK>,

I hit an intermittent boot hang on a OnePlus 8T (kebab) running
Armbian's 7.3.8 kernel. The image combines this framebuffer node
with native MSM DSI support. Armbian carries a port of Caleb
Connolly's out-of-tree Samsung AMB655X panel driver from the
June 2024 OnePlus 8T series on dri-devel [1].

The hung-task stacks suggest a deadlock. While preparing a display
clock, simpledrm held the clock prepare mutex and waited in runtime
resume via clk_pm_runtime_get(). At the same time, the MDSS runtime
suspend worker was waiting for that mutex in clk_unprepare(). On
some successful boots, msm registered first and simpledrm registered
later, leaving both DRM cards present after boot.

I rebuilt and flashed an image with the clocks and MDSS_GDSC
power-domains properties removed from /chosen/framebuffer-0. The
image booted with the native display driver enabled and exposed one
DRM card.

The framebuffer's clock list includes the DSI pixel and byte
clocks. Those references let simpledrm prepare clocks in the same
display pipeline that msm is trying to runtime-suspend. Could we
omit the framebuffer's clocks property in this series if scanout
survives unused-clock cleanup with only the firmware framebuffer?
If that setup needs the clocks, could the follow-up that enables
the native DSI panel also drop the framebuffer clock references?

The upstream Elish and Samsung SM8250 device trees omit clocks and
power-domains from their simple-framebuffer nodes [2][3]. The Sony
Xperia Edo device tree carries the same clock list and documents why
it needs it to survive unused-clock cleanup without a panel driver
[4].

The cover letter mentions follow-up series for additional hardware.
Are there plans to pick up Caleb's AMB655X panel series again and
enable the Adreno 650 GPU on kebab? Armbian also carries the board
DT changes to enable the GPU.

Thanks,
Jianfeng

[1] https://marc.info/?l=dri-devel&m=171977260119406&w=2
[2] https://github.com/torvalds/linux/blob/v7.3/arch/arm64/boot/dts/qcom/sm8250-xiaomi-elish-common.dtsi#L43-L50
[3] https://github.com/torvalds/linux/blob/v7.3/arch/arm64/boot/dts/qcom/sm8250-samsung-common.dtsi#L15-L22
[4] https://github.com/torvalds/linux/blob/v7.3/arch/arm64/boot/dts/qcom/sm8250-sony-xperia-edo.dtsi#L39-L52
