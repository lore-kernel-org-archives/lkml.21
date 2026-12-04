Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796366069;
	b=IPacjSbWnMgfxdxVAvo19bkFIr0fc+S/eZ5rS2XM+swFJ9z/V1XgMzg5KHMfp3mtHy1b
	 /pSWzKT1SR2B5mXyozPG0g8PVWPWzKycwrI80zK51TCTDGUr8UF8gDGl+9u/v/ehEGvUV
	 9+o05rKNMyEk70NG/nYnX9o1RE0rT8jmfFzB0b2mX7QGHCwxqVb5rc7rhoD9xoxCFPC1H
	 QPCc7OU6x2Zs5aEDJ6QlbBeT31Q96he0+BcsqgdSTLZVxbVFaQ1w3cNnv2dhUOjyR2UZ4
	 EeEtlpvskM4ItnWY0ZCS6ZR9lXNCPEW0H+8KFi18Ygy6ufTD0B3GTqJISJPqmLoPqpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796366069;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=zoynkAemJXmXw1Fh4zYuidiF+x9o2deDI+/Wi22B9nE=;
	b=ZThJwI4JHnx3JHwUogTUdXZoPbx5CoiuJ74BsShP2xg+2da2EFxsUzjp6keBR6BnR+9u
	 4Rxr34u3NvHw6CTcLwKy958Cs9YNkRFklryuB0Fc1xPrJ69+G3W+KSaKYvjdDIxBCK1Oi
	 AGcW6DhljrbhNuFXvRmX49HKlRkOrUBn0Artyt2sEByAT27kDpHFgAFWLiznb1O5MJkHF
	 3SZUNHV+iM7UcWHi6ToJ1X2MO3UFIdHXxDrH2fpCQtL2pjHebLZGojz+Xvm0t9UI71d0F
	 7BfqWUwmCa+hI4NujlNhRdf6W5DGrhvMcejly9cuSRwvhqB5yVyElsEHHTHC6d+WUFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PjlEKoKR;
	arc=none smtp.remote-ip=209.85.167.51
Received: from mail-lf1-f51.google.com (mail-lf1-f51.google.com [209.85.167.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 747C4606A32D
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 06:34:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 747C4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PjlEKoKR
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c365b3a5f2so309442e87.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 22:34:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796366068; x=1796970868; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zoynkAemJXmXw1Fh4zYuidiF+x9o2deDI+/Wi22B9nE=;
        b=PjlEKoKRj26KIvnnbc/z8tvUHSs50z9wkqIm8b2qvmOLPsyJaDcwne6n4zjnGNacCO
         DT7lVumS/T7L3y+b2irXmOWhh63UCAIxkw/ofzZaYbnV2iM0fUPPgW2H3PUUmI8Wzuux
         t+MiJsXndeinhEuF1Y96CL5HcOBcVyNj32Njb+gvpsExMvXYpXEzGW2eodXN86quqi/Q
         iWROOYMkK5bVlwTU/AruzsIumIpB/XRbKhNcUoxEWkx4nSO6IT0DrguIqM1ojakVmrpG
         wdQm9aWccnE+OAaBwvSsfhB1qFkjs7Iphzet7bRS7sFzeRcyLYYHUskFMh0grrErYHsp
         vsrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796366068; x=1796970868;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zoynkAemJXmXw1Fh4zYuidiF+x9o2deDI+/Wi22B9nE=;
        b=SJFCR9DpIy/Ho+Z9dXq1HuKxUUVZzGjCQMVjmws+mcGFDkPel/kUMrcHN3CPLCNTZE
         f2Zrc7/luW6Yzu2Sr58nRbu4fD4SMgiuMfWVx9oh66lHoQ4D6CRgrMUh5MpNFrpe+QcT
         DK77QE/plvHEs2jiUn/pIdBijmgn0szCqTT9vBh9vB3GQ5+fdU2cYjHqyykUf9O8Swqc
         bVlkWm/wr8N9CAFIazdEAaRsgZveaKOLwpf3qmkBgbsYQGaP3ZH1ufWC34kUsLXKoSa7
         H1ldKtuY80daWhftvcslCxzSIY9jMTzqMJysRO/hPsxTy12I78f5LZmw9EJ4CEeOCAj6
         09Bw==
X-Forwarded-Encrypted: i=1; AL+hErHjeIJzQfAI0RiJ7g+zy3UbePLNwe4g6DNQNtuHgjcDvII9vkQ8ThCFe9/C9aZ/z+IC49Eg1jeksAbea6E=@vger.kernel.org
X-Gm-Message-State: APuU4Z8J+C2jGbijDX4zngCwPxtRAUtsxteT39YO9C8UuQsdNetOecn0
	SEBbsrWjUAgs1bxY7wr1aAjcUY3FYBKSBeeCTE2uEK0FGJPL2JrMiVO6dlEm7w==
X-Gm-Gg: AZFdTZcf3vHVXHWwivGBakXMsDFzCV1GrDRBSYKUiVByDwVVoojohvaX9FJjQQBHCNb
	0YQ6cgVIbf//ZMF1ipo1Krg1/wyCjmdfgqYdOnIh5ekAWBqkpfJr+g+ZT84sbq1vi/ZLDNwOSxk
	W2N3Kpk5v4KqEIk4+w/5qm88wD49J0n/S8yIOCaN1QEX40khJN5gvTXBMzAJxRDkPNmvlyQBTka
	TFedfc81nTsa7cbuP3QvXemrm3tMVKb/4ptLAO+vUNl6PSDn+IgSLf3s0+8BL/OgAeHJFcEPmhF
	Kk2ffkz0a6L5Osno3HhEvTY8eLNnKSk4F9uQRh/LJuXJDS3LecYSbGJ7+sE4alIXEGPJZrb4eWJ
	ZUtVExnEmBCQvGlYCG6bP/Fjv2jTWZg0K6LI2kJHfbc1mqeaKPw0ofZpQ0KyMAOvLRbkJcWHSSH
	3QVyIQD06Ixv0dMH0aLuqj0EIFA1tJQz4qB4ix99dKcY8RNQ/wL4J7GUbNogioxzzJlJltP0tFh
	Ewio5azOhuZov1c2Jv248gF2uS/RAHo2hYEFErHYtIToq/dGG0E21VzaKA29+uGG8BosDfKzzMb
	C0zJHtrGikG9979aJyZdRVDoYDUNRhTuQ+DXSv5lDXHbErGAuEH+qJquyKsbKNyCnZTVIeSy2Gi
	c5Be8vFlTSw==
X-Received: by 2002:a05:6512:108d:b0:5c1:597d:aa93 with SMTP id 2adb3069b0e04-5c386170899mr221866e87.24.1796366067554;
        Thu, 03 Dec 2026 22:34:27 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b0037ad2adsm4446611fa.26.2026.12.03.22.34.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 22:34:25 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Hans de Goede <hansg@kernel.org>,
	Andi Shyti <andi.shyti@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Svyatoslav Ryhel <clamor95@gmail.com>,
	=?UTF-8?q?Micha=C5=82=20Miros=C5=82aw?= <mirq-linux@rere.qmqm.pl>
Cc: linux-i2c@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/2] platform/asus: Add driver for ASUS Transformer's Dock
Date: Fri,  4 Dec 2026 08:34:12 +0200
Message-ID: <20261204063414.63617-1-clamor95@gmail.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ASUS Transformer dock used by Tegra-based devices has an extended I2C
bus where certain devices are hot-pluggable and their presence
is indicated by a GPIO line. The set of hot-pluggable devices must be
predetermined and static.

Tegra20 and Tegra30 Transformers have EC and dockram clients on this line,
while TF600T and Tegra114 Transformers have hid-over-i2c keyboard,
touchpad and EC here.

I have tried to submit this patch in more generic way, but I was rejected.
More details: https://lore.kernel.org/lkml/20251013060018.43851-1-clamor95@gmail.com/

---
Changes in v2:
- schema moved to connector
- added i2c child node into schema to describe i2c-controller part
- added port node to link to tegra USB controller
- added usb node to describe usb-controller part (hub, card-reader)
- added connector nodes
- added I2C and ARCH_TEGRA depencency in Kconfig
- switched parent->algo->* with __i2c_transfer() and __i2c_smbus_xfer()
- added gpiod_get_value_cansleep() check in interrupt handler
- fixed parent_np and parent checks in the probe
- switched of_find_i2c_adapter_by_node() > of_get_i2c_adapter_by_node()
- added gpiod_to_irq() chech in the probe
- added i2c-device parsing from dedicated i2c node
---

Michał Mirosław (1):
  platform/asus: Add driver for ASUS Transformer's Dock of Tegra based
    devices

Svyatoslav Ryhel (1):
  dt-bindings: connector: Document ASUS Transformer's Dock

 .../connector/asus,transformer-dock.yaml      | 171 +++++++++++
 drivers/platform/asus/Kconfig                 |  12 +
 drivers/platform/asus/Makefile                |   1 +
 drivers/platform/asus/asus-transformer-dock.c | 282 ++++++++++++++++++
 4 files changed, 466 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/connector/asus,transformer-dock.yaml
 create mode 100644 drivers/platform/asus/asus-transformer-dock.c

-- 
2.53.0

