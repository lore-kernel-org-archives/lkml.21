Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797457965;
	b=zMJPSb/a4Y8IBv+8oBNhcj4CfZw2KoCJXHu/GcSpK8jY44xW37rfimfNAlxg57KaBUJy
	 rqjm93w3MoJHs04JCXMPGG/dE/4r/bbjIYQPuGzrtxSrc7mkGk/Vm1jnz0+yoF29gm9Hu
	 hk4KSEPZvvqsZD9/oldwQ6Mo79m5b9cFpHY9IhGq4GWIRNfVBfgMWGxmqcGDhDU90y2UN
	 VIjBshkDbqLdDXK4D6o8hTblgTY0U2n8tL/qbPAuTDd35Rp5lg2TuTl/N9PYBN798x6AR
	 X3uqjExm7sQzv0MwFdxzgh3N3Jq+MspmdNfBSxsP98LvKjjFfcVXQtK0iGjccFR8ZXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797457965;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sWc5KlXxXYDIHPWHko2jE9PqTA5L1DGX0WRKxB+uPn4=;
	b=zYGrS36otRtL7B69Hg++dESU1RWCnG4GVs5DsZUAJElyzNnE+DsaIfVoS5wKEIOG2FrN
	 OoGvVVzknG0O6k/Rn4T9pkH23UHpznnXv2EzNV3PsGURsb7hpibV+NonFH3DqksHj2CPb
	 fj8K5O/pOjPQQLLonSI/YDzZT4P9+7uJSfkb6GS5eGwr5XBtTnbK0yYvUbl2mIlAtWd5G
	 2U7QxJEB0LWuVkTkoexjRCqMan3peQNaoqYRU5CmVcGW/4XQbZPNYlbiLSOn7i4nnux1s
	 sfuc9R3tlLAxVpPTCgHeyIx8ZzPyuISD3CwU/4ZEM0hzlD13IkOjbqPoabDliFkj43w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZqV1rtKi;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32F0A606A33B
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 21:52:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32F0A606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZqV1rtKi
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f4f5bf835dso753665ad.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:52:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797457963; x=1798062763; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sWc5KlXxXYDIHPWHko2jE9PqTA5L1DGX0WRKxB+uPn4=;
        b=ZqV1rtKikBt19Gr1qy/65IowjFbdS2uPU0JtqIOBsMI/wqgcou9PIGnXOwwyy2naQk
         st1lXW7U1GKlhhCr6F3g6T3vbzSUWl9sCQa3FVNZcsxwNE10yiPBXrn0y1Y98XgAIoxF
         hvWblBmXWXBIdma+KMNtNVgYB3dPa4MYSYB65gL1zS7wfT1bzOF7TF17tl0f+Fuk2LlX
         Gbd1M+M4DyQ6Rm94GErUUKbwhwB74gGnGU68r+kZ/hOX+EfdEZa6DLaia/hpGYYdZH8q
         ystP1Qs6GvKVFJa33W76cK2gxF12jx6Gli+ghgZ9pDtppcE7MexJus5tV8DHOKMTTHms
         BBUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797457963; x=1798062763;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sWc5KlXxXYDIHPWHko2jE9PqTA5L1DGX0WRKxB+uPn4=;
        b=E8JoBe5zDJZ24HKIt7KlDqfiVktWA2iQqA8SmO6BAJ1jLcolJrORvxEOKCYoXZyF1u
         GD/ql1iXR1JKJPNQOXo8k22V6wpaT2ySlOvIoTiItkaZiJdE4oXcZ3u7lj+306AZfMeU
         //Hk0SzYrq8K/yXK0hUptP/VcP7OUyaFbjrB5ZggN8qhnlWlHBmjihvZhqxn5Yx5AvtO
         +oC15AyEYJI7I178DMzWBsIl/pWlKwGu0vtW0mIPhBkk/CXFsT7GxhVYzrhDMjvrPDLH
         M0rYmioyYhGhm0unxfjS03AFIEYZR2uMgxVhILeaPXGZSYzTtBiIw0hW6RqiZsOb6X1h
         5Wuw==
X-Forwarded-Encrypted: i=1; AL+hErHSrjJoaByqt67zaHFwkQ9e0/dJHlTW5bf20bw0BpiLWbOxGQyk4U8BU5YJLLxq7Oq3ZhAOHbYIHfYB+fA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFtpc5emcncEr7YMNBgDCjDgd9qXEjZqXIB35t3jeKlSk4P4dwG
	sRRbX2WSV88CW37BmzBeUiwCTdTSHQDEUWeYIHM72Qj4mRuCvGqXGIl9
X-Gm-Gg: AZFdTZdst86Yhqwyj1jNWlnNZQQokJKmznBvejU3aYPxZprjdzjy2Kdb3ckReDc/tvz
	nbLuMfRElpHsH4XJNmECyGkBj6bxxy28F8YULw8llVWAGLte8y9jJ7vlZvwgPGNOd+SQn5/kLqb
	eS6oRfVmXyNGP90lw/xpDVpvjtPeWYNa4l3dM9LirDJEOWsESDOGhnGgViI/+V66hfwwD1swOgc
	YmG43AY8I4C05FUZxDZp5UsDO3UDNQhuYMgKtTr7pDxic/sceM18auwmtpcDz+DOGPGsBE0Sis7
	jXorIv7evcCYIcvk1TC39hNXHy7aHNY7fk6q1L2ERXYMIJD9+rHYIVTGeOFprLnkanyOpX38/RZ
	piKNATUrH40jMLNNdZTcSF5Qaz/GHBoNEu4+MCrsllBtsOLDgqAAT9O0CY1xnFhxc7GUL2LhyYY
	lE9dZimLc036d4wAS4DTSHId5qYsb/D0htVmBHhtEHxbuvWnpN+5DdzAC5ZYpuCo6dlFrpbj15o
	NkFE0o3TnjVWFBxzIPJL7FvCa3K/3d58C/zoJlexXD9h4k0eWmnrHJ4DCpuYyHd2vs/Vlhnh4pO
	+J//XVA4d9bvoS7sUiNXtLi38sxJuyIbetMlEmzCgPP4v82pt7APzfIqQ43AIaeWR8aiSjM+p1j
	pifCzjzIxmxMFWVFLCu28+rJdx7CoK8sN5OJE/OBzPdCg0ufYB1EgthIOK19qI0bWyq//WFOXNQ
	eI4aSNQMA1
X-Received: by 2002:a17:903:32c7:b0:2e8:4f3f:60dd with SMTP id d9443c01a7336-2f51f299a64mr33231215ad.37.1797457963372;
        Wed, 16 Dec 2026 13:52:43 -0800 (PST)
Received: from rahuls-x2elite ([14.139.157.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cfc028sm56060085ad.74.2026.12.16.13.52.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 13:52:42 -0800 (PST)
From: Rahul Pon <theflyingrahul@gmail.com>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Guenter Roeck <linux@roeck-us.net>,
	platform-driver-x86@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/2] platform: arm64: HP OmniBook 5 16 embedded controller
Date: Thu, 17 Dec 2026 03:22:31 +0530
Message-ID: <20261216215233.1962-1-theflyingrahul@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.1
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

This series adds a binding and a driver for the embedded controller of
the HP OmniBook 5 Laptop 16-bf1xxx, a laptop with the Snapdragon X2
Plus/Elite SoC.

The EC sits on I2C at 0x76 and takes commands through a mailbox. Its
protocol and its command and event codes follow HP's ACPI methods on
this laptop. The driver exposes the fan speed and four thermistors
through hwmon (the thermistors can also serve as thermal sensors for
skin temperature zones), the mute and mic mute LEDs, the keyboard
backlight level as a read-only LED and its timeout, the function-key
lock, and the F9 and F11 hotkeys, which only the EC reports. On suspend
and resume it tells the EC what HP's modern standby _DSM tells it.

The hwmon device is registered from the platform driver, as the other
EC drivers in drivers/platform/arm64/ do.

The board device tree that uses this binding will follow in a separate
series to the Qualcomm maintainers.

I would like this to make 7.5 if it is not too late; the ABI entries
say 7.5 and can move to 7.6 if it is.

Testing: the driver has run on the laptop daily since late September,
on Qualcomm's qcom-next, including suspend and resume. The board device
tree with the EC node passes dtbs_check against this binding.

Changes in v2:
- dt-bindings: describe the EC's event interrupt, make it required and
  add it to the example
- Drop the kbd_backlight_level attribute; register the level as a
  read-only platform::kbd_backlight LED with LED_BRIGHT_HW_CHANGED,
  notified on the EC's keyboard backlight events
- Read the LED state through a named mask instead of "& 1"
- Explain in a comment why commands without a reply do not read the
  reply buffer, as HP's ACPI does not
- Add a read-only fn_lock attribute, notified when Left Shift+Fn
  switches the mode inside the EC
- Add suspend and resume: display off and standby entry, then standby
  exit and display on, as HP's modern standby _DSM; retry the standby
  exit, since the first transfer after wake-up can fail
- Retry the event read and clear in the interrupt handler: the EC holds
  its event line until the event is cleared
- Link to v1: https://lore.kernel.org/r/20261109104914.1534-1-theflyingrahul@gmail.com

Rahul Pon (2):
  dt-bindings: embedded-controller: Add HP OmniBook 5 16 EC
  platform: arm64: Add HP OmniBook 5 16 embedded controller driver

 .../ABI/testing/sysfs-driver-hp-omnibook-5-ec |  26 +
 .../hp,omnibook-5-16-bf1xxx-ec.yaml           |  54 ++
 MAINTAINERS                                   |   8 +
 drivers/platform/arm64/Kconfig                |  17 +
 drivers/platform/arm64/Makefile               |   1 +
 drivers/platform/arm64/hp-omnibook-5-ec.c     | 555 ++++++++++++++++++
 6 files changed, 661 insertions(+)
 create mode 100644 Documentation/ABI/testing/sysfs-driver-hp-omnibook-5-ec
 create mode 100644 Documentation/devicetree/bindings/embedded-controller/hp,omnibook-5-16-bf1xxx-ec.yaml
 create mode 100644 drivers/platform/arm64/hp-omnibook-5-ec.c


base-commit: 7689e5ba871e9f586cf016f475187f3a31f645bd
-- 
2.53.0

