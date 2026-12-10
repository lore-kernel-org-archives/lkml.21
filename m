Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919303;
	b=j+IBlOGG+mr/X1aoywxMUuC5Bsyop+78OVBZwOaV06NPYJj96J10f7ShKbQOsT399+bm
	 32THYkLFGiFiG/SLk9QzAks4o8xj8vyzQgkHSxDBeeortu7g+3ko2y4ND7/iM4nxIhEZ+
	 LUb2F6X5HFjD8YoiCvUu6SrrBEGzHV12EcQZW7b1/o2v5vx5AW6HRZHrMKmce9IPPw2SK
	 2gzGVfXZv2azQawsFUem8p72e1c87qLe5IAW9BoO2roIt7GSfldRxeGv/yZkZNs8kkhMw
	 JbKTJgbreaGMc2WoFj/bCv4Q4VikFwrTtsFsDeC2PtnHHcGpotNlqHPBPYrJ4nNIZ/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919303;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aF1J48m/wBP8hLbdOLbax2U+NQO7KNF/DDKxwyjUZKE=;
	b=ttBGubhvlGySNfXkIOFnkTQrHHaXTm/VN4WaIZoW1vrrIJ+NeUcSYB2l4DTs1uYtX2Au
	 is8P0m3jCGtWRxkFiI8FW9MEAVFbzCvq9prAEviRORt24Yg5NdJButpg5pol4SWRYYBh2
	 3YH3BLI+zOn7Hea83JYSSINo0z5J1hRSYM7e+jvORTvyr3h3XXd6+sCy7xR1tTGDNHHtW
	 9JMv7eSxRc4VoTIyUybaoHr2TgehUGEkk9lgc0OEXdZb0ergXSXMyteXq1PsaVP1bi4ug
	 wijv3s90oMxuOf8rJSG6CTynpPOGMkI+uWbVtnoTAuXuZl3PiMqqU5f0KCn+iVvIXyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arduino.cc;
	spf=pass smtp.mailfrom=arduino.cc;
	dkim=pass header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b=cBwFLxTX;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6B9A606A329
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:15:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6B9A606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=arduino.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arduino.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b=cBwFLxTX
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc1e2f1082so6202845e9.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:15:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=arduino.cc; s=google; t=1796919301; x=1797524101; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aF1J48m/wBP8hLbdOLbax2U+NQO7KNF/DDKxwyjUZKE=;
        b=cBwFLxTXE1CjyYLL4SkyNGF1koIASO2sb+GWQN8SSf2V1VYltqZ2YDu4XgB0fdJNik
         bLmE4EtGgnaKQ3XElaVx7N3OJzXnkhMplSU6CSMv0jhXo462ljuLDlH4ybnzUtcICUMP
         XuOmhLWIcJA2pCE3S/KRbgBtPwc5mVQKyq0bU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796919301; x=1797524101;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aF1J48m/wBP8hLbdOLbax2U+NQO7KNF/DDKxwyjUZKE=;
        b=P0sMWX9y5YbJje1nK++cG+3TYmOLT0RQswQTBg7n/ROYWodqDW/e+dfRwk6YCMbA+3
         GD4SMAMD1aiWKU7/IVXlp6KQIjZKc+r6R/J+9q9Vqh/Zh435ETGmEcHtPRE9kMTvIN/G
         ERdtTbYlwHYJovsq/d2ifFZxOwuu5dA+sd4VW4TVndNqUPcFFPsaGDPIr5rbCj21IeYS
         SEUricb26KlGVb/fVOK/rT+W+tR8H7zZc5uvP0DgVyV17v3es74mWasL9Woj23BY2GBd
         kRfEGdgr+x93r9Dprr2yV1VLXFrcnU+MmQV3rcdvSitzMXaxMB9OjDQrdEQ7MErzy6E/
         vEKw==
X-Forwarded-Encrypted: i=1; AL+hErE9xJSBGpOZrZ4Fhhbv+kQ2zi6R+Xdr1uh3x50SNzQC8/5UV7LT7etmSLAiqycweY7NrP+BX9bjYva2+XA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8KnWfQD0+wvxAQj9pUhzfOgrkHoQ+TD/Rang/iHorl2N9kHF6z
	zRI+CxVVSmxoNNlm5CLO8G8zJrzVWEOVcLgia2+a/4Vv+GbHlG1uHIaQXZVisGNw2nc=
X-Gm-Gg: AZFdTZeyyxr7chN2fCFBecRUpjqVghwWm8XS97/gbg1X9M5qA08P9XFjd6dVeiUlKPS
	GOmtgC6nMmGvL0t5WgYBfQa0CkfmA1WOqOCItpKjl7Q323dAf6gONNQ/KOEu+2M3mndnH9b+C2Y
	qi4rEGGku3aKu8lN1SsEPCkZgCZPzyWTppRNixbHhKmE3qCWk/jIItgoMnAkD/wtH0JC4HKoGab
	xOwomvNQkOGoa+oBvR27szV1AI/Zq43VUPx+BxCVgR9o7WfvkQIJ/sRoXf+0TLCZT3eoz9TtcBG
	yoz4vUdjzQK3jZ04vr4bJYCWcbVePrXAZf9eUFoKRfauaIjDI9n+1adCgwNimXhxGoXpqySf+9j
	gqq/wSaeQ8qtz3HMbl2wPJta+99TVGXW8X2Sf78HWvc0sajfwR2OPLkW6/IAeJolLOrb+WDUnc4
	yk7Ax+32SE8rw7LZgE71jnKuIXWWWU21aZQ1k6ou8cbEpydMBTWwdd/HruhnH/SwXu8PG1V5GM/
	KlQ9WFDeOA+osj9BbuPm2Cvc3MVRHpuCWMvggcX4B7MdSzIIxeBJyQlMCadt4LxayB7BuhAJ9AY
	XRrBekmDAOQcwokkygx4JzrL7Qpuj3UHx9V84ff8o9X3G7TVxBAvArpUWuBaHA==
X-Received: by 2002:a05:600c:848c:b0:4bc:1347:f92d with SMTP id 5b1f17b1804b1-4bc1347fafemr91117085e9.8.1796919301129;
        Thu, 10 Dec 2026 08:15:01 -0800 (PST)
Received: from riccardo-work (public.toolboxoffice.it. [213.215.163.27])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1aadb107sm56246965e9.3.2026.12.10.08.14.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:15:00 -0800 (PST)
From: Riccardo Mereu <r.mereu.kernel@arduino.cc>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Robert Foss <rfoss@kernel.org>,
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Xin Ji <xji@analogixsemi.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>
Cc: Riccardo Mereu <r.mereu.kernel@arduino.cc>,
	Srinivas Kandagatla <srini@kernel.org>,
	Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Alexey Klimov <alexey.klimov@linaro.org>,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/3] arm64: qcom: Arduino UNO Q: DisplayPort audio playback
Date: Thu, 10 Dec 2026 17:14:54 +0100
Message-ID: <20261210161459.642000-1-r.mereu.kernel@arduino.cc>
X-Mailer: git-send-email 2.56.1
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

The Arduino UNO Q (QRB2210) drives DisplayPort over its USB-C port
through an ANX7625 bridge. The bridge takes audio on an I2S input wired
to the LPASS Secondary MI2S interface. This series adds DP audio
playback on top of the sound card support for the board that is already
in linux-next.

The ANX7625 has its I2S channel length fixed to 32 bits. The ASoC side
of this (32-bit MI2S slots in the sm8250 machine driver, plus two
fixes) was patches 1-3 of v1 and is now in linux-next. What is left:

 - 1: the ANX7625 binding allows #sound-dai-cells.
 - 2: the ANX7625 driver accepts a 32-bit sample width.
 - 3: the board DT describes the DP audio path. An overlay that takes
      the DSI output away from the ANX7625 (a DSI panel) must also
      disable &dp_audio_link, otherwise the sound card waits for the
      missing codec and does not register at all.

Patch 3 needs patch 1 to pass dtbs_check, and patch 2 for the link to
work at runtime. Patches 1-2 can go through drm-misc and patch 3
through the qcom tree.

Tested on the Arduino UNO Q on next-20261127 (v1, same code):

 - The I2S bus captured with a logic analyser: S16_LE, S24_3LE and
   S32_LE reach the bridge bit-exact, MSB aligned in the 32-bit slots,
   with a 3.072 MHz bit clock. S32_LE keeps all 32 bits.
 - S16_LE, S24_3LE and S32_LE at the same level on a DP monitor, left
   and right correct, also through PipeWire, which now picks S32_LE.
 - 20 stop/prepare cycles of an open stream, 44.1 kHz resampled by the
   DSP, and DP and headphones playing at the same time.
 - With the DP link disabled by an overlay, the card registers without
   it and the analog paths still work.

Changes in v2:
- Dropped v1 patches 1-3, applied to the ASoC tree (for-7.5):
  ead74c6ae651 ("ASoC: qcom: common: setup fe dais before be dais"),
  48c6e14ddc33 ("ASoC: codecs: pm4125: add compander channels to the RX
  channel table"), a31ce44872ab ("ASoC: qcom: sm8250: support 32-bit
  MI2S slots").
- Rebased on next-20261209; no code changes.
- Added Konrad's Reviewed-by to the DT patch.
- v1 went out with a confidentiality footer added by my mail server,
  which made it unusable for some of you. Sorry about that; it is gone.
- Link to v1: https://lore.kernel.org/r/20261201131212.161224-1-r.mereu.kernel@arduino.cc

Riccardo Mereu (2):
  dt-bindings: display: bridge: analogix,anx7625: add #sound-dai-cells
  arm64: dts: qcom: qrb2210-arduino-imola: add DP audio playback

Srinivas Kandagatla (1):
  drm/bridge: anx7625: accept 32-bit I2S sample width

 .../display/bridge/analogix,anx7625.yaml      |  4 ++
 arch/arm64/boot/dts/qcom/Makefile             |  1 +
 .../boot/dts/qcom/qrb2210-arduino-imola.dts   | 43 +++++++++++++++++++
 drivers/gpu/drm/bridge/analogix/anx7625.c     |  1 +
 4 files changed, 49 insertions(+)


base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a
prerequisite-patch-id: 0000000000000000000000000000000000000000
-- 
2.56.1

