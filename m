Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796871410;
	b=5lzM3CYhJJiLO8iEFQ7qUbfHxuLs+wJyNNhpfeCNkuEzFEFN6fN2Qd2C41FnogdUfnYo
	 h9yDHlPAfci0i+vW0Xneg5nOZQfrHuEvnGJ01ihGeQZ3t8GGe69vtAIdTYGlgD7NZX/7/
	 rD8pypEXxZfWbNTOck/MzuPUoLRj6oiFNOABRfjRDL0B3VIOVpOmH3KaVzH44yZFDXCRm
	 fnO07UdrUVqSljFQL1mcqS6/hFU4mQX6mNpNVvZPqQC+H4gmu2mkKry/Oe9SvpTDPoSCO
	 jOCEm0hz7RlxLjb7ngNdWNPyqNS3KUTebnHeop40M5TVhEfeRrqp8g7rQYf0wHTsCBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796871410;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SDb+k7B71FJUCw4kQRVDYfD863EF1n8sxNrr2PbcHp4=;
	b=Nhs2mMxedYsies+OS/HUP+9aygSQHMszEFpwpt7VDy2TFh1irbbzdM61V6vFBczU9Fzb
	 l28s6pbFMj40VLnA+JmnKA4dy5uUKRSJfzOS4V3GrTsvj69Z++Jlek+aPzELtg8Xdovxj
	 pc8Pnpf3o4PGeQJQSNyWeJHuN2T1BaXEyodWVEAGVHC+3bc/RFLWWR5RQGPKzTPnyZyyM
	 ZbWjj3J9nNVx+QzvOpytm7W9TbGtDurbB30l8SIaxN+ubWiuU422X7BwcZp6zwxIZHZDk
	 3hdlMrNe/84QmFx8LGbdM//YOcxJUQuSQYa8j+NHS0rScTFDeXgv68dIWq6Rc2M2/gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QhWMEQNs;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75A7C606A325
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 02:56:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75A7C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QhWMEQNs
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8e42d1a7eccso371265b3a.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 18:56:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796871410; x=1797476210; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SDb+k7B71FJUCw4kQRVDYfD863EF1n8sxNrr2PbcHp4=;
        b=QhWMEQNsdTCZPwNFW51peSM/vr0+JgE78JgTIfRMN7zy6yE3wCz/E1OWo0ZG2WWO95
         2hicgnqoCVBm7gmikpaHez3oW4GpgFdzWDmz1jvXrnsuMg5jmuGkXF7UMk1DI9isnTKA
         K08YnzTCchciMgH7aiezTdDXSn1WfcrrDR97kqEASKJjd+ZUe0izuFq/jCt94XF3mGtc
         c1AIE/jSgOnIrnJ394H616+fQi55yNmM12YV3lmCmyT2ovaz+8AwEsY5FTFV203L0aNE
         RHD9HwDt8oc96tbOOqTEVjkiin3sOdrCloEHyWwMjnlfTuK/vntW61whYCX8xc+I+o0L
         hZsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796871410; x=1797476210;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SDb+k7B71FJUCw4kQRVDYfD863EF1n8sxNrr2PbcHp4=;
        b=vMm4nxjdMknVZ2Q2KxuKCDCMKm2fHpLL89tV3NvokeXx5rBYPj7rvvWZ4m4tZWTFuv
         BZ8MUDIydwPQfYFJTWJHPJ2y4yp8JQSpH6AJk/seF+UmbkNxAQjtziBm4LXC0UCNgxil
         TimiuoT9ZrlTSHLJ94xpNDZmBiBKKHZSVOp+glLkM5RizfqYYKLspKBb6m08BvsuMUAT
         ZHm6ZrZjiENZaJHwUHQk0FTm60Wa7rU097YE3+Dfk4mzlCr+ic+gzpEqD9LhgVtQXrI/
         lMQnfSrkPGBeJ+MeZyksJX/wuV+dZEum6I01urEob1eKFc7WUWPhMK6D4i+oW6CqBNj0
         KtkA==
X-Forwarded-Encrypted: i=1; AL+hErGGrFTVb+3Ij3Y8Ukay0B7n3aalSLAKtn8UH1TAPtyXF31x6AxUXu82TYDjoVlLcgRG5x7CSte3UrVLd0Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uFD0EzikgUoUzlja/B03hgWKNbheQrQK/bMGxEIUzVL+SD89e3U
	yDP5ZTs9Ot5p/QO6V9gIIAUY20nIXyxox5KQrsqGeZH9xCh4s55yfWd0
X-Gm-Gg: AZFdTZcE9ZDqqf+B2+uo7gy1daR0fj3VViARo9z2pWj2Aa2d+cu9S++4j3MN/uzwx4E
	zNcOhLL6Kgf7ksdQnczbPQDs3NyPKbGxWXeJYno5gd8e51uGHQwCrp4mgFJdmny4rHZCAOiXCIm
	anljYgJCNI93xW6PdKkojfXAG0Glf4fnCGN5DZ/fSoBw5P/AWrDsRmc8IRo2T5LoKJqjufszg1+
	q2DqZUjGjqn2oznldin/7NZ78iOxwFw3XffKgt7HGGgbl8v71/HUbv/zwi0uYDa+/CZKG14mLo5
	1O2iDWpTWoAiDLWJsvZchvZkb72GC5cBB8rSRZKqq5n6ynnA1FVmntsDphFnpS3+yqBQCrCYOLx
	h0fd29iF/N6Z4+/0Hcl4C0tckZrzcKj3Z0xM+K0q+oBKdITD6CcKnHMmftGiWRtgE5rIuG6EJOx
	oMdPcTpUE6wx41EOhEBj+9C8BdbU3XxMOThQ+TGyi9wk565bDEfmnLAx8tArkKgLH8UjNcsWfVU
	u5rNIKiG72UuBLd1Qr4usokUliY0RFgk/HxtmskdxEZQQQzqR3gJyNe9a4tsJsyASZZj3D95C4R
	A7TcTg6Lgt/eosvP5Uyfr8rm330xB27D
X-Received: by 2002:a17:90b:3c05:b0:3b0:9e2c:9b55 with SMTP id 98e67ed59e1d1-3b87f9342f7mr5245261a91.2.1796871409791;
        Wed, 09 Dec 2026 18:56:49 -0800 (PST)
Received: from localhost.localdomain ([240e:36d:b0b:7850::a60])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89f5f2c04sm610627a91.0.2026.12.09.18.56.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 18:56:49 -0800 (PST)
From: Jianfeng Liu <liujianfeng1994@gmail.com>
To: linux-input@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org
Cc: lujianhua000@gmail.com,
	Jianfeng Liu <liujianfeng1994@gmail.com>,
	Abel Vesa <abelvesa@kernel.org>,
	Alexey Charkov <alchark@flipper.net>,
	Benjamin Tissoires <bentiss@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Fei Shao <fshao@chromium.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Kosina <jikos@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Matthias Kaehlcke <mka@chromium.org>,
	Rob Herring <robh@kernel.org>,
	Rudi Heitbaum <rudi@heitbaum.com>,
	Svyatoslav Ryhel <clamor95@gmail.com>,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/4] HID: xiaomi-elish: support the detachable keyboard
Date: Thu, 10 Dec 2026 10:56:08 +0800
Message-ID: <20261210025628.3190701-1-liujianfeng1994@gmail.com>
X-Mailer: git-send-email 2.47.3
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

The Xiaomi Mi Pad 5 Pro keyboard cover connects through a pogo
connector to a board-level USB MCU, 3206:3ffc. The MCU stays
enumerated when the cover is removed, so a normal HID bind publishes
a keyboard that is not there and the desktop hides its on-screen
keyboard.

Power the MCU with onboard_usb_dev, then let a HID driver own the
four physical interfaces and publish native HID children only while
the cover is connected. Mouse and multitouch collections stay in the
descriptor. Detach waits for two valid replies a debounce interval
apart. Autosuspend is refused: runtime resume has been observed to
leave the MCU reporting a persistent TRX fault.

The USB binding describes the MCU supplies, the default pin state
and the optional notification interrupt. The board device tree
enables the USB 2.0 host and describes the shared GPIO127 supplies,
the GPIO155 pull-up and the GPIO83 interrupt.

On a Xiaomi Mi Pad 5 Pro running a 7.3 kernel, input appears only
while the cover is attached, the on-screen keyboard returns after
removal, and holding Shift across removal does not leave the modifier
stuck. System suspend of the MCU was not tested.

OpenAI Codex helped draft the commit messages, the HID driver, the
onboard USB device match, the MCU binding and the board DTS. The HID
work used USB reports captured from the MCU. The binding example was
checked with dt-schema.


Jianfeng Liu (4):
  dt-bindings: usb: describe the Xiaomi Elish keyboard MCU
  usb: misc: onboard_usb_dev: Add Xiaomi Elish keyboard MCU support
  HID: add support for the Xiaomi Elish detachable keyboard
  arm64: dts: qcom: sm8250-elish: describe the board keyboard MCU

 .../usb/xiaomi,elish-keyboard-mcu.yaml        |  69 +++
 MAINTAINERS                                   |   8 +
 .../dts/qcom/sm8250-xiaomi-elish-common.dtsi  |  69 +++
 drivers/hid/Kconfig                           |  12 +
 drivers/hid/Makefile                          |   1 +
 drivers/hid/hid-ids.h                         |   3 +
 drivers/hid/hid-quirks.c                      |   3 +
 drivers/hid/hid-xiaomi-elish.c                | 564 ++++++++++++++++++
 drivers/hid/hid-xiaomi-elish.h                | 104 ++++
 drivers/usb/misc/onboard_usb_dev.c            |   2 +
 drivers/usb/misc/onboard_usb_dev.h            |   6 +
 11 files changed, 841 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/usb/xiaomi,elish-keyboard-mcu.yaml
 create mode 100644 drivers/hid/hid-xiaomi-elish.c
 create mode 100644 drivers/hid/hid-xiaomi-elish.h

---
base-commit: 065bc586f60ad077f3887e9d1ebf3b8b9600aecf
branch: elish-keyboard-20261207

-- 
2.47.3

