Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797115809;
	b=SazhivNAAs8aYhup4uelaKPeUnxBrGByoEuyqIvwZUGnHyQXs1Qo4att9ld+mDH7ZsxT
	 I2G2cvGEd5NmWGg3LFFNxmDsR1uEm3tG3AGvFUFOIQaO7l29U2V0qOTwpC227xIac4blb
	 FWecxgzitmXzRVJpWiFAHjMGdvNPIzb7FzQ9Rf9g1hXR3IiHkMqnTgRLL1vE1x3rll1h/
	 oF0zMTKjTnUKXmUBO1rmKq3ggkgIc62cwFTV9xZAWkk3VuSP4yvSX1GUuQUWaoSgR/jlI
	 FXIU1sANurj+UqSFWwyRKuqOnG29D2qPmlcagp47aKxhkKsT6NzpG1ruklR7dSJV62g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797115809;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8K1AZRn1BWfQZ3XWDozj35m9EJ7HR3kwFhRU6A+I0sg=;
	b=kZ00MRpqyKGW6f+umywhthiMmh2ezP1uKU/JCH/yHWt8m6vty2dWv18bT3lQHunPf13u
	 fTG9M97KGjMqNiglImJ0QDj3KgPwrJH7jKJM4/AGo/9zhI+Ewycd3yqc2hYmE2YQ/Z2uu
	 Yo7uHHZSPbyg7N4/pZBFOAgDuHaF4xxHbAUw7fngBvgiLR0J4CzzCaEixNw+AI6O2BOKm
	 +DRmamhyLZySzqWjoPaUZ/PiA52XsG9Umi2axl7GIlwj1RU+esShO/FHo4uXejBZkE822
	 EMQumWI8Z3uAAoD9zhaUxDIWdVEutCJ4WbRKFKQcZTLlnB3113Yu4ynTCEgt+o41BhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZM18h01V;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8E1D606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 22:50:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8E1D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZM18h01V
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc1c8e8e73so12310445e9.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 14:50:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797115807; x=1797720607; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8K1AZRn1BWfQZ3XWDozj35m9EJ7HR3kwFhRU6A+I0sg=;
        b=ZM18h01VAIGudFMlqPr8UFTsmPyaYqQqg3GDCqaslhh2ZoNavXyNCxMe0JC4Jb62BD
         X7n5TKd/elZNt5h1slLXWgO5Zxos5HqLRuGVqB7IqLV2s/5NU4eCfxadJYbXcXDcnA8T
         Z8g69utXuP5LlRn0M9ooqlWzCQVnrl0oTYuRd9FetAM1bzvsa7V/jvvbql+MWtAsmHTL
         laPISNQWXy8U2B8g3eoT0JHpLZvydp3xksgf7ejC+di1wO9ex22ZT0eoWwmbiXQLKmBj
         lraQ140PKkwWHeFSn1Ove0YSVxNDzJeihf3WdfJgCuT4upkLJRcyrX/f31jFl4mhB+B2
         VWJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797115807; x=1797720607;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8K1AZRn1BWfQZ3XWDozj35m9EJ7HR3kwFhRU6A+I0sg=;
        b=Q8rOq48lVQeOKrRb5oiDCNlsHE0HbMRxVBd6OXs5lmqVdgc6BMTuNnUBhJ+EQ0WFvF
         BB6TGHS596DKtmW4UEQtWy9Ephgk8xnr5YyoTSoA20DLYxPHVv/GfxavfXP2dNi4XISe
         Qn4Ud/kCmSFkMVvZhVmNuDksiBBpLenukirCL8hplZjVi9CN7I44AO/2kcq2Ru0D6S7C
         1na2H3TbCrErN3xK4HgEQ8XDoH17j80PaaUxqc9wi63G1w+hc61y0h33p2iK9dusjKQ9
         9a+49RVYDemaeh7cQjd8+cltJVysVVIHGRB2oC0ppwj6eLBJod6TeRPa045pR4l3yhM4
         WE7Q==
X-Forwarded-Encrypted: i=1; AL+hErEUxKpLx2tDiwP48s8a5XDk9RVyaB5hP+peTTMWc1SE0fNfV5WdCX06T22HTRpDIGx6CnB28b8L03hwFFg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8g4d6shOrqvCk9TWT1RIujoVlBG8g1ovcPndKXYPYuR8QOhZyt
	6uKWXYYMvM7j/iYxiMEofJvNSeqMMYkE7BOSpscasdWM+JoXrIRMR+Id
X-Gm-Gg: AZFdTZcjExtoTCqs2qnqlluRxuAgTfRUMLLhjNq1IFRT2MnV3snVBSAB0ebrm4Pl1NQ
	aQTRfNbrlW+ditvCHqXjWRy/f5kYEhgIP6IaR8XM+bUjZPppmibRAnjc203DTqednJPfEYkPg06
	qa/NiymqIWVRoudtPMEDurbGtfOJ9ETZUWzA80DHrz+DZ7SeIFpLEN7I5gLtV2HjDm/9icT9xz8
	EU5qV5K77J5DHOBg8tCthcke4BuQWvlctfgDDkqOxpEmW7RR6xOtNW31T2JtlFD1E136qCjkf42
	2vwG3FdeyuCiBLMxDITf86ZzeyQC/F/VT7HxYc63hty/fAdYnBrg8REwjiWTYvPTQWkEVIvn/HE
	3LUoZnSx9r6rvP08e/w27aK0qYrfb4leX7Z5UaH2JKmuDODZbiuolR51+ZRckibQZXj0R2N4bOH
	Tbm/M5pN8KN7c/gnZ7nOTGEgl3wTjq0Gs0bC2covBSGwV8Mri0YqB4aKsAmHH4LovKZ5wFiK/Px
	uyOqk4DtPUpTYKaAdEdZ4OJYwDbIxos616zfylzIrvI0+VQUnKxc3x3Y7GEimsDF6Cf7l5wCVqA
	tluqAbcFbAiIU7vObcm00MX3wxt+ysOsKt5w9h/6xRThtVtXuNO0QHw=
X-Received: by 2002:a05:600c:1988:b0:4bb:f74e:eafc with SMTP id 5b1f17b1804b1-4bc34d74314mr51475085e9.31.1797115807076;
        Sat, 12 Dec 2026 14:50:07 -0800 (PST)
Received: from debian.tfbnw.net ([2620:10d:c092:400::5:7cd8])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm164040165e9.15.2026.12.12.14.50.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 14:50:06 -0800 (PST)
From: Pablo Mazzini <pmazzini@gmail.com>
To: maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	tzimmermann@suse.de,
	airlied@gmail.com,
	simona@ffwll.ch,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: javierm@redhat.com,
	devarsht@ti.com,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/3] drm/solomon: Add SSD2677 e-paper driver
Date: Sat, 12 Dec 2026 22:48:12 +0000
Message-ID: <20261212224815.548589-1-pmazzini@gmail.com>
X-Mailer: git-send-email 2.53.0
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

This series adds a DRM driver for the Solomon SSD2677 e-paper controller,
with the Good Display GDEH0576T81 panel (920x680) of the Veidoo E7
e-book reader.

The panel is driven in black and white. Updates only send the damaged
area and use the fast differential waveform, and enabling the CRTC does
a full 4-grey update. The waveforms are stored in the controller.

Patch 1 is the same as patch 1 of the SSD16xx e-paper series from TI
(v3), which also adds the Good Display vendor prefix and is not merged
yet. Whichever lands first, the other can drop it.

Tested on the Veidoo E7 (RK3126). Its device tree will be sent
separately.

Pablo Mazzini (3):
  dt-bindings: vendor-prefixes: Add Dalian Good Display Co., Ltd.
  dt-bindings: display: Add Solomon SSD2677
  drm/solomon: Add SSD2677 e-paper driver

 .../bindings/display/solomon,ssd2677.yaml     |  73 +++
 .../devicetree/bindings/vendor-prefixes.yaml  |   2 +
 MAINTAINERS                                   |   7 +
 drivers/gpu/drm/solomon/Kconfig               |  14 +
 drivers/gpu/drm/solomon/Makefile              |   1 +
 drivers/gpu/drm/solomon/ssd2677.c             | 593 ++++++++++++++++++
 6 files changed, 690 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/display/solomon,ssd2677.yaml
 create mode 100644 drivers/gpu/drm/solomon/ssd2677.c


base-commit: a2ed11ba63f14b369c5d52b524e83a796338218f
-- 
2.53.1

