Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798130184;
	b=gpexQiSZxwNoCrJoGOgbElqBdrtNloGkIz8a4zgIQ9LonZ1fIHzMYtM8zuhilSxNsD+g
	 lJWbd5B/paxIIRFAViBJdvcYrVk66CHD68b/Ki9NagPHLUic1J3F4iYj3/oQ/RArNmMBN
	 A4UNLLmYWw+bHYPCH5B8LSE5VBXft/9OG67eHFpg0FvU/dwtOOv+8DFDlZtWnO+iCLgvE
	 u9IakpYsviKofc3MJZhTyjD7x0anX7Tyw4brLgB75YFBO5np7RRSrIgiohfl8Rc4bOxQ4
	 Pa9ydgAZqYUNqdXH5HaT3FAZOQbCxJrzao7KO7qRZH+NKYH9oQf3A+4se5Dy8I5HSqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798130184;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=33RMEgGJCSI4kpXAbBWifQGtLtOcmrDrSAbkkNu7Fpk=;
	b=W0hgGFyz0ENrMAA4TFfaJkzj0QGE59VPUiGYB6h6J63tL3JIu9xIPhCqO9Y6WDdTaLH4
	 wZb2Ap21oztVWAk1igPx/n9gXuCHAOJpEnX5VfgNl/crJ2IVMIhpBqqYUYcTjUSH9L/UZ
	 OqjTT5ZxiXVkq5mfmTfxAcOZKcri0oG2VTh18c41DimiMEsoPsrAUND8x0PKn5mBXg9XM
	 JSoyaROIElqGank1dWAzSUNDOoHtMXiqEYV0OJBQw/fH4ikuE925CPC8aLPA0pDh0DSF9
	 DmENJjjlphk1JF2Q6R8ujqniHHTksxuOdPqlw74d7jyRrciQaH0Kx6i6A8X/GVBXF2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Loo8++W8;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0B2D606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 16:36:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0B2D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Loo8++W8
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1d1abd4ecfdso581949c88.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 08:36:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798130183; x=1798734983; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=33RMEgGJCSI4kpXAbBWifQGtLtOcmrDrSAbkkNu7Fpk=;
        b=Loo8++W8HhjZBKVI3QTn8hz+xJn2xvLo7/Z1V28T0FKN/SNrLIJmET2Qt5qNL+wwPG
         BuIb89Eyk/0+40kv6whn3Ri8LeXiosICEhJVES04XcFQ6wwiIIbgSNgO0DNnQ2NjRmr5
         lvofetnCj20/P3GsgBksfFGNMgnBAOa+OhrtopHJUbh5CUCC+SyQPQMarAKkpdbN4tpN
         OiRKUtVJ+coiV9TeI0VXbFyAnj6eyFi0FmXAfx2PW5kbWXA4GkabPjAG6duPxulDcJse
         pNTOMZ9U++qy9uJN1JZ+yl2JjeQOiDOuFiNPGgUkoFj0DT3rtGi92M4NzEenBLE5SX/h
         tv5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798130183; x=1798734983;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=33RMEgGJCSI4kpXAbBWifQGtLtOcmrDrSAbkkNu7Fpk=;
        b=KgEt64h58K1uCoAPAjsw86pt4QuNUraaRZBhNAfTpP7jXJw8wWPT5q4pKt367Uf1oL
         o4/3dK+q5d0c8gZFrAthuxRtqfVVDWCVUMF8gtKWiOktUL1IoXUO12ffpx0eoWT7NzHH
         bq+xVh/ZS6gw0yj2Ix8n959P8srRcNPRMr18fDaZIU4up7hZj10xrB3yJHD+Q3Bh6+VL
         mVT43mSGKZ0X7Akhqye/qmbXHwpcKK6MXsYB6+jjxAR5tQlae00oGn/3DoBZ9n/b9vN1
         +jPoWfus12lHu9MRAb/si7W/6NVPOL37xNQNkpVqfZMuSxm1FmGD4Jen9z0FdmEyc2Yy
         Kpzg==
X-Forwarded-Encrypted: i=1; AL+hErE9kYkzQ5El30p2VJQxty98zP+o1lqtN4JdtnDJX1+O0ADmYTSYVCuNKdN+qQPP03XDZXZwugf8q6x4Bwo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHydfEyd/Q24sRSQ3foB8vxsidojQg6n0xMXBek5mbzTDwx2Ioq
	0A/pEBQf43A0W2z7H1DV8EvkD7oBNGTlXR7INSS9YG7jJJWdnN4dF1z2
X-Gm-Gg: AZFdTZeDKDrC9Jy0cdZyG5OlBEqvfWFaAVBlmKQqJdhDP0gnhMua8A7bGrrno4iDR7k
	lnP96s0Evm1yRjC7wZXwWJUK/hA6TPfLbkD4UcnkkBr8NNmWy339qK5/iIJfj3nZcxhx8pTZtPs
	GKN/EeUrhVe8V20Gr25OkV3xpBO7rAGCwr8mcPrlHTY6LL4NFgRSu3aV2rAMYmVFc+BMp6yTW99
	onJwRAPwUn3yS5P8erdyWVCIzOB1BdwAU5SvzADP5fgI4W2u0J0KO6m/KQhTlEvyTsQV8uEK/m0
	+MGTXG/k0jBhonXdKBDkcpyUhLGCPTA36lSvMxY4Bl74POA1KvB83W9lv5DBvp82MQWGTWvZWd0
	cyneN/hNnQmUMN8SOHg1wZVRFBjQp1ztfnBMtecajsg96zZugVqaFcM1dYr/S4aSHxPwQmWcKWE
	G4+QOyJ6tEzY+12f6YeU3P9+503RFJf0ZunGsL5xI2bwvPaGi0aX5105O98O/IIJsfAXOj5hNG4
	qG8LYxfxIvkV7hjU8hLjk+UwQFkGma4zbptPprL56Fkq8aIHntKcfxoN6uBCpngiXdURxRqDQ+G
	65odEI0dFXWy1OyZbppo725ZPtRHtHXMB0zdqV8M0IChBOxjC95ehbVsXtU3RTXfCVA/zm2Nrab
	5HZha+Twlu7wBt69n4ltsAWANcQY1lI0TGwHiN/ffo3Bv7IFlKa50BLbmID0YEBXNctIyCN29xk
	BboEv/chV1pQ==
X-Received: by 2002:a05:701a:cbc5:20b0:1b5:f62f:962c with SMTP id a92af1059eb24-1c9b60cecafmr8187967c88.5.1798130182683;
        Thu, 24 Dec 2026 08:36:22 -0800 (PST)
Received: from rahuls-x2elite ([14.139.157.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c153320c87sm53521117c88.0.2026.12.24.08.36.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 08:36:22 -0800 (PST)
From: Rahul Pon <theflyingrahul@gmail.com>
To: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
Cc: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
	Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Bryan O'Donoghue <bod@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Gourav Kumar <gourav.kumar@oss.qualcomm.com>,
	linux-media@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 2/3] media: iris: add mahua platform data and enable qcom,mahua-iris
Date: Thu, 24 Dec 2026 22:06:12 +0530
Message-ID: <20261224163612.294-1-theflyingrahul@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <20261216-mahua_iris_enable-v5-2-524f89fa4c91@oss.qualcomm.com>
References: <20261216-mahua_iris_enable-v5-0-524f89fa4c91@oss.qualcomm.com> <20261216-mahua_iris_enable-v5-2-524f89fa4c91@oss.qualcomm.com>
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

Hi Deepa,

On Wed, Dec 16, 2026 at 11:15:57AM -0800, Deepa Guthyappa Madivalara wrote:
> +	if (platform_data->num_cores == 1) {
> +		if (select_core0) {
> +			inst->core_id = IRIS_VCODEC0;
> +			return 0;
> +		}

On my HP OmniBook 5 16-bf1xxx (X2E-84-100, Mahua) the video firmware
refuses this core, so H.264 decode and encode both fail.

I tested with qcom-next (tag qcom-next-7.4-20261222), which carries v1
of this series. The code of this patch is the same in v5. The firmware
boots and the decoder and encoder register, but every H.264 session
fails with:

  qcom-iris aa00000.video-codec: session error received 0x4000003: fatal error

An earlier 7.3-rc4 based kernel, with a local one-core change that sent
the same core ID, failed with the same error. It had the firmware's
messages enabled, and they give the reason:

  vDec_SetProperty_c2(2421): Configured core 1 is not supported, Monitor=88000800.
  vDec_Start(2951): Configured core 0 is not supported, Monitor=88000800.

The firmware is the one HP ships for this laptop, qcvss8480.mbn:

  QC_IMAGE_VERSION_STRING=video-firmware.3.6-aeb98f00ce9fd019d4902f480bfe2f73a56f7c4d
  BUILD_TIME: Jan  5 2026 14:07:39

"Monitor" appears to be WRAPPER_EFUSE_MONITOR. My reading is that the
firmware takes bits 28:27 as a mask of disabled cores, and bit 27 is set
here. That fits what I see: HFI_PROP_CORE_ID 1 is refused, while 2 is
accepted but never returns a frame, as vcodec1 does not power up on this
chip.

vcodec0 itself works. Windows decodes H.264 on this laptop with the same
firmware build. In a trace of its driver, it powers only mvs0 and sends
core ID 1, and the firmware accepts it. The Windows driver uses the DX
variant of the HFI properties, so the check seems to be only in the path
that Linux uses.

Could you help with these questions?

1. Is bit 27 expected to be set on Mahua, and does it mean that vcodec0
   is disabled?
2. Which value does WRAPPER_EFUSE_MONITOR have on the board you tested,
   and which firmware build did you use? I have not tried
   vpu36_p4_s7.mbn, as I expect this laptop to accept only firmware
   signed for HP.
3. If the firmware check is wrong for Mahua, can it be fixed, and can the
   fix reach HP's signed image? Or is there something the driver should
   do differently?

I can test patches or collect more logs on this laptop.

Thanks,
Rahul
