Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796133014;
	b=vFXVLy+JFop5lwrbBcGJeZPOYM40XhlPKuu8V7Vnq6L3js/yFwqDv8h+Y3dfu2dHMSUt
	 loCG0/GE5nlZADvPSFRoyluQ6bH8mHtK8Jws32zqQ4MKL/wVX+vTGyfwa/U0IWoWxJPax
	 TFJcFM+fsNn/xMqitDKPlrU11AkGj89SjVJoIL45pRF8srI1K+FeGGn4Khi5T1e2rgasL
	 JVb3T2NnQ+v5FUybEUqHZNUd8yZ3mKhRnHhz9YVhNo6zLtDj2yr/Uy8SMcCuszV4B13c/
	 x+rptMhnGa839RNXxMDql6DanEGuZjhnp8la06HuUL3QDzGsGl00dMvVCcFbJTmrUsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796133014;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=OYKrYmmWh/u7fNY32kPDWqe9RVRTzSeVsi06FJ4AiuQ=;
	b=G9jhJKokIrshs8bCX8w4ICp6tFgH52K4wvD4BI9MYJoRfda+f6RRAXjfg/fr+8mYQsL2
	 LggDIXs69deW9FJqLUYYDdTorSxX1QwBA9PTlf63zpoTXcAeNcWFWkcRKx58pdrS0jDtC
	 wszbvcXWJ037cQ90mpTKs7en5nOQiJtKmOgjlxAo1vjD5qOr8ziNLH3XSBnocxCeMj9gu
	 5oWzGnrJGUw1ePwoGxSTs0Tq92mBXVtA/o2M7Qg4L2IgDLI6jryOOj89oEeLXJlBFpczs
	 qj+U+JSjaiTuSPGgw0MKSVk0kLFuuQZMX3zuqwf0WLXZtWO/W+f4dmryDCM99byS7Kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iZRtaoFs;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9599606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 13:50:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9599606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iZRtaoFs
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso118734405e9.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 05:50:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796133012; x=1796737812; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=OYKrYmmWh/u7fNY32kPDWqe9RVRTzSeVsi06FJ4AiuQ=;
        b=iZRtaoFsEyg9K+08ob/xm2zwN1iusIGwkY1bNR6RRNi6U7FuFgY6bgmVV+nTiNy6VK
         kwKXzVM0FYzXZlFIEqaN+AgYQfcXFQ7plKwYoUO1szpkK3h2LDc16o0FtS0SzSYUgulR
         l3u3PkdvBUXPviVXt9wMxtDwKjlmKlQUjMAoziuENi/19uqaIk8d4bVFS2FhbLrHwOr6
         rEZP3fhgjFcGHRYbxKdoTIev/IN2xY+nDYAjm213Crekd50wIXC7dKbORaZQGWrTxYtK
         oQ7YU0D7r2268WpumS9STis5hp38gk3LPLljCEob1G07f/ls+Captgh3BH3psrlbCfsJ
         0Mhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796133012; x=1796737812;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OYKrYmmWh/u7fNY32kPDWqe9RVRTzSeVsi06FJ4AiuQ=;
        b=hS3wvuA5N/u1hIUfwGV+Yp4/0nquxypeB4J02NkQzRY9+YRRigxfOF+JgdziNadCV+
         dCrX+98CrcOo3XjgI3bwj2SwC2wWHte+E5RJpFn4f+dkILsvrwWYKoFn8/FuMriAnhOR
         5fkTKOoEc0L+5hiIJnweGHHkVY3TzimpZBudK9Q1uWQPTljVtuzU4ksAPiJSltheLvSZ
         KFTl14rFyZxwFfQ5yag6icjUdr9i4iwqE6IMcZYNezn8Slp9pJkNpCbN+iTH87vttQlB
         z1uoMgRO88pTUpmOad17bQTuCBFsU+NvSmvZ14PtM2TyRecfm7Lu1jWNBmJ1oqZXz65r
         qXOg==
X-Gm-Message-State: APuU4Z90KtQZBe96ROrDO0o9+iCuwUqm+46umPio+JPAYnlfxLPCvr+H
	zRiALN/ebOJUnoWUaJ/GjAepbYxYAnAPmwdtr2aJmhQm4SJxR6pCG3dH
X-Gm-Gg: AZFdTZenaWT8n1HZtrToIcTqQ5jflMXJlsTrv1EiteHJ7ZjIcW371YExtomDSEviPtj
	mUXKISLb7/Py6/ap14sxEKMluO8jEvU/oF89plcLDU1YaEPIQQ50bNKlMuQ1K1hE0SVx9uZacUE
	pP4RMFJFgWahTV4XqRLo8swOjgbwapjzCZifeZVcByD1sk7cNm5HsdB1EoiSDdfawdMlMBpdZm0
	xsW4PQt98+8PY7LhjRi3cUcHUO2vic7gYJhd+PDksBooBBvefuCnxXveOKJS9VEGjxhXmuk0Ml5
	qu3vIsT8kPSdGE6JlhRrgVXxhKUEdl/fs5FdYH5nTiacTZxzFDlpGjCazFXF7IZDNYTHf5f23TU
	d5PG8Nw0pc8FxEEOVHHIcBfkfLqh/lmse4OZ/e3+45bPl+NrtVkTsxuRyGJ5inbe04AhVopiCU0
	XoCoXc+6aLrFb8JgYStU3hvETVQIyQBtCW2EaIBJVlZ05WzFBBx3pkQiSdiI7JtnhBXTdrPktXP
	4zH9/TQhKZKAt47fK/2OZV3YEZ7Lep4E7tbP8Jz3D4VjBD62t3OwFHT88Gq1H0PR2RIbYXIPNA6
	xvgYK3DG1ru93jt5kGSS+iv7N+hKwn8nkeSKDpt2SVQ0PlcmyLqPB5SUHS+oBvZU52B/jLGQqHx
	lkGnhbMTubbz5G9a7ddHvGvuxglM7EnfN++sf+w==
X-Received: by 2002:a05:600c:530f:b0:4ba:6d8:dfad with SMTP id 5b1f17b1804b1-4bb88811eecmr698148725e9.14.1796133012120;
        Tue, 01 Dec 2026 05:50:12 -0800 (PST)
Received: from zeus.unificl3slsbnxe8mz.com (212.71.14.70.adsl.dyn.edpnet.net. [212.71.14.70])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8533579csm861351085e9.2.2026.12.01.05.50.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:50:11 -0800 (PST)
From: Sander Speetjens <sander.speetjens@gmail.com>
Subject: [PATCH v6 0/3] hwmon: add Raspberry Pi 5 PMIC driver
Date: Tue, 01 Dec 2026 14:49:41 +0100
Message-Id: <20261201-hwmon-da9091-v6-0-3e08054ea066@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/33QS27DIBAG4Ksg1sHmYSB41XtUXfAYO6ixnQJxU
 0W5e2V7k1pVdjDw/cxwxxlShIxbdMcJ5pjjNOIWqQPC/mTHHkgMuEWYU64YY5qcvodpJMEaahj
 RFsB6FY7QHfEB4UuCLt7WuPePbZ/g6xpzLFsRO5uBlATQolMpl9zWdR9L9QlphHM1pb6+XF2d/
 VCf43i91dvBcqce4Va2KlmWVR8LGmwukJan12A/DUMsLdJBMnDWhM7qIKh11lGnpdQUTKcVlUI
 paKTDS5OnmMuUftYvmNna5f/Tzoww0knZUdsZr6x46wcbz5WfhjVo5s/Y7DAnlATlFW+45tbAH
 otXWBBKmDRSUSGDdnKPm1e4IZTQoEA00gul1B7LJ8zVDssFeyE1ddYw8Wfmx+PxC6I8O9xBAgA
 A
X-Change-ID: 20261117-hwmon-da9091-7aeeac6d8ef8
To: Florian Fainelli <florian.fainelli@broadcom.com>, 
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
 Stefan Wahren <wahrenst@gmx.net>, Guenter Roeck <linux@roeck-us.net>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: linux-kernel@vger.kernel.org, linux-rpi-kernel@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-hwmon@vger.kernel.org, 
 linux-doc@vger.kernel.org, Peter Robinson <pbrobinson@gmail.com>, 
 Sander Speetjens <sander.speetjens@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=3028;
 i=sander.speetjens@gmail.com; h=from:subject:message-id;
 bh=oO708dWNzygNA42uRG4ZcNchhtfASw7+nbyfYSJAhK0=;
 b=owEBbQKS/ZANAwAKAXjNeEUMBchnAcsmYgBrDtCTW5dbCfs4ltJqWuZDWQ5dNt5dSqSMig5iP
 dabSjV8NUmJAjMEAAEKAB0WIQRWUkqLABoRw+7JUQF4zXhFDAXIZwUCaw7QkwAKCRB4zXhFDAXI
 Z+OZD/4i8HhJMye5Kw0U19KOKHZhcikAAg1jadw8K0+8Woz+lZzQukopXMsze5hV5TUZ6ZrXydz
 xWCrf2tyP12rtd5TtLkgtaXsN+CGGBeVvf+POGtQZSKWT1OSLesr68zDnaagAnPWLGoA0OL/vfg
 JCNtV+IEOjAeQ4QraeOv059cq7cDgtJBJLFr0bBuSUXVqNCw078R9SREkLAIQZdg/vD+bfe7ToM
 gXIxM+zsEMnvvAIrvU06U7Ie6V2u4o2C1/a0BN2BjAz8m5WnL9UStM9/GXaNUWBPyx7ksgysBR0
 dZZWbkI6el1/PSQ2bh7839u4sl3Wb6k8guJwI2SnRACFfkPJMOFD+ozbnXA/32cJaVHUVfjef2U
 1l15rAnnSb7RKkSoijv4GmZcApSSl2dmcvieR0McMpszFdIP4a4eBJzSbl0cEYetgKYrNFnhj/g
 +9ax0PH9mzEi9AosybgMPAJr56lygUoAg9KaBeBbMFBeF4AwGVduiufVTFZFnqG/jECvcAdHwVJ
 0LeKmkzW/evPkgEFddtMbu+RAnm/uf3iexj753JKCGAoMnj7HquvPl3feJhCTAdQ1LljumxSLi1
 LQHBdugJoX8K21OZTSPmEH7LdWcX6v3Luvtab43UjBX2Fr//9k8zgIg05e9uZ+4k1cml/8yYb20
 DxXX5dS2lDidtcw==
X-Developer-Key: i=sander.speetjens@gmail.com; a=openpgp;
 fpr=56524A8B001A11C3EEC9510178CD78450C05C867

This patch adds an hwmon driver for the PMIC used on the
Raspberry Pi 5.

The PMIC exposes a set of voltage, current and temperature sensors.
Access is only available through the VideoCore firmware mailbox
interface; there is no direct register access from the ARM side.

A structured property tag (0x0003009f) was recently added to the
firmware. It returns the ADC values in binary form (index + length +
array of values), which is much cleaner for a kernel driver than
parsing the text output of the existing gencmd interface.

The driver follows the same instantiation pattern as the Raspberry Pi 5
RTC driver: the raspberrypi-firmware driver creates a platform device
at runtime, and this driver binds to it. All channels are read in a
single mailbox call and a short refresh-on-read cache is used.

The sensors are exposed through the standard hwmon sysfs interface so
tools such as `sensors`, collectd and node-exporter work without
modification.

Dependencies:
- Raspberry Pi firmware that implements property 0x0003009f
- CONFIG_RASPBERRYPI_FIRMWARE

Tested on a Raspberry Pi 5 with recent firmware.

Signed-off-by: Sander Speetjens <sander.speetjens@gmail.com>
---
Changes in v6:
- Add a check before registering the driver
- Log mismatched msg len once
- Remove goto
- Add a log for the initial mbox call
- Link to v5: https://lore.kernel.org/r/20261126-hwmon-da9091-v5-0-0c3570ba9133@gmail.com

Changes in v5:
- Split include into a separate patch 
- Move the firmware registration before the driver
- Link to v4: https://lore.kernel.org/r/20261119-hwmon-da9091-v4-0-0d6e345c3666@gmail.com

Changes in v4:
- Fix sashiko reported bug 
- Link to v3: https://lore.kernel.org/r/20261119-hwmon-da9091-v3-0-15956035d7b5@gmail.com

Changes in v3:
- Fix sashiko reported bugs
- Link to v2: https://lore.kernel.org/r/20261119-hwmon-da9091-v2-0-d6c624272a9e@gmail.com

Changes in v2:
- Add documenation
- Split firmware in a separate patch
- Remove DA9091 mention
- Remove extra lock
- Use 64-bit jiffies
- Remove lookup function
- Link to v1: https://lore.kernel.org/r/20261117-hwmon-da9091-v1-1-f55f0af9c6a3@gmail.com

---
Sander Speetjens (3):
      soc: bcm2835: raspberrypi-firmware: Add PMIC ADC property tag
      firmware: raspberrypi: Register PMIC hwmon driver on Pi 5
      hwmon: add Raspberry Pi PMIC driver

 Documentation/hwmon/index.rst                  |   1 +
 Documentation/hwmon/raspberrypi-pmic-hwmon.rst |  49 ++++
 drivers/firmware/raspberrypi.c                 |  28 +++
 drivers/hwmon/Kconfig                          |  11 +
 drivers/hwmon/Makefile                         |   1 +
 drivers/hwmon/raspberrypi-pmic-hwmon.c         | 300 +++++++++++++++++++++++++
 include/soc/bcm2835/raspberrypi-firmware.h     |   1 +
 7 files changed, 391 insertions(+)
---
base-commit: 7d51eba9dfa7d30abab0b75570e9f7605366e45b
change-id: 20261117-hwmon-da9091-7aeeac6d8ef8

Best regards,
-- 
Sander Speetjens <sander.speetjens@gmail.com>

