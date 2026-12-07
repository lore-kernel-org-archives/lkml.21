Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796657479;
	b=YqbVgVQlPs1ccfS68typZ2zMpnDf8JW9g7HT25N9Ro4IL0pOTs0a+8dKsCo4VYMl1lge
	 RLvXHzqmn8+ee4eg+Yz7lTb61r2UXwuvJzKLtvHavR5e6tyFdXOYfbdRl6PegNDNiXVt7
	 ACywHfMvEDzH8UpwnpyiT5HxrfG+xLoI5vKgKJOiBkelrMBBNpLtwwdDuUNBu4rqccYP/
	 /9xUACihUz4YtgcAhRZlB43KUnIPJg7FmQvQbA5FolpYZZxnb6TorR6qVcReqVNA2k32y
	 FfnA2H6qCTtRSE499IGXOinqL63DaBcEOhrsnBuznkRM66AS6JHY0t/ZuORssuIK/6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657479;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=g9cwQDtQIK1niOV0D2viWyVByRbnMXS/KZhDbqaUCnA=;
	b=XWH83RfL697QghPZkGmMPhlbLc55Y5JiKCpwY6+EPuL5s18MhK3/o2gkY3GClM4vBd1j
	 m7kvi/cZGBx2lfLi57p8ouTtsFQyET9UdgW+dc/QID8NvYiNjQeUyIS8FvOBAYhxKBavj
	 sgbrOyef2ah6eIB0q9sh2XHNGL6/7rO+bANDA4PyVxdEGY2fpiUG7EHnhxvkqCvL+wwTc
	 yThLvs7459GvYMbNLW9QZpcNji1goTyjSOcVD3JT30PkX1yNi/Y+GyWzRqK/Pl5+V6mZD
	 d/y1f5ZBrT0udbrV5MhA5PVwQzM82aSFdhvi+oS1QwUUhQ7rO9m3B+wRNsItBQvLlsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eeXxIbdi;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41FCE606A693
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 15:31:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41FCE606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eeXxIbdi
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8e32ddf6faaso314456b3a.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 07:31:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796657475; x=1797262275; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g9cwQDtQIK1niOV0D2viWyVByRbnMXS/KZhDbqaUCnA=;
        b=eeXxIbdiWDdJSBbYo3IxxN/hL0KSX/dKZDFjslE7GAabI5iDBh21hPxEHQ9CmxY1JW
         duvZVPMlPwutziV2ku/S6ELH1Iot4XAJvm9KmIxTnqGLnQh+f4O5keSBiLNA+pwGIRPq
         DwlbNbUeH8lmw/Kn+OGE/dv3dPZPiEacj/i25rUXB3A3yUZwlNlQHg4EvZZx4zKPnH8M
         6JYtZwDLUmXQzT7MFZeTPzoSMhnCstE37qMb9D9ZSwgyVx+4gsHuaRulmiFb0atV8NFF
         PvPtIhzq3XdvdR7AOduLRdT4VVKp3y1WMdDY8F/bSOwx9ua9OE2H44DhBkGDGYmBQd4t
         YtYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796657475; x=1797262275;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=g9cwQDtQIK1niOV0D2viWyVByRbnMXS/KZhDbqaUCnA=;
        b=v5Wvoq4ZXMQVzaCL6jT1cbx1lW9vYnf4IpHKOPchykSQ70YP0OVHxs4PFImEbwtCIm
         VyOkahI0h144U0iObhOnNBf2S9jTGSNDBZQwUTs7gmNxB5QDHJthwGnV5ToyfCcQUOnE
         Wy9XdAi4rsEcyt2eKQvKE4J0nJZH4T4uFYupkyruyjfjEubFVCEinmH9VR+V9r0pV9B9
         DEa+3jn9PY9QEyPrI1L6EU2IVf0fPD6ffe2eNUnbjbGmAZ8tEDWCwBDtv2cTlo4t1/Eb
         406h+QNcnQ8TJvnc29LDmUOhWa/a2ch7MdIeXV2DgFRc1zF7pwAu4Uon1beVB7Hff08e
         9HQw==
X-Forwarded-Encrypted: i=1; AL+hErGAloJgWpMmIz3nsV+J/sStbCXALcZXyCosMQDHFLVriapzJBBwZ+PVReBaPZx/KhDT0jeubjLIEZfGdY4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8zzFmI+p5G3AADsniWpS4qnGbe07NMyPs2tN4S9mAigyPATzlu
	SHjdcqfPrWdYD4wlmz0J5ahOCNyPb7J6Po/KZO98JKW8N8NbAQmwQVcC
X-Gm-Gg: AZFdTZcPjB8uGnWfXjW7bN3GCodm+e7mVJCSIwoJjO15AeQIRz1lFPS2plQkQyPffXl
	Z8jcAMDsjbUohrTJYoQu5rl47kyaC3M09fVDwzp2xZ2vwUNV8mNCk139q8+Eeno6n4WtNYujwKR
	BaH+d4r4/+Wm244H3EoE6OJlK8u+Cyw+rxDZmDz5CM7RlvYyziNB7cpgObnKohUQM0L9rBrNjmE
	U4+rkVNkCgcR9LRb1jPHfJ9jFsHATFl1BIhdgaidcWpXgWQ8qjZXfJxsQnvaafa5GnvfrOwsxnp
	1doxrtG8d12X7O4D+J8R67W7mnFi9OiWCef3SrQ9tzkbULqXVk1G/Mr8GRRzkalnn96F6ZNDTCE
	FkU7zN4E9aFPVruxNHpY0jfrgprEoqFtnHo9ZYhaRISogtQsA1gWSjpTjjm9QztV7m1CvVdSPdU
	iQMI9EqWh2ytWuvwvyurcg6y0JB6UjNDL38+wWbHQpH1Qz+RCHjt7IKC5gERHDO0y2iyBsBytC2
	hnxyFmFjQ/KzBM2ihqFikSTgYw7t5L2Ee6xnm8ZFl7Flt2g9ooKT7fU2S4xa3u0uqqhPb3D8cs1
	NV/zzHBG3Ma4fDfBMhC2chxWWenROqiXID0bh0Ct
X-Received: by 2002:aa7:88ce:0:b0:8e0:ff80:915c with SMTP id d2e1a72fcca58-8e0ff8097b3mr3493852b3a.50.1796657475305;
        Mon, 07 Dec 2026 07:31:15 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de134963easm6110111b3a.48.2026.12.07.07.31.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:31:14 -0800 (PST)
Subject: [PATCH] drm/tiny: sharp-memory: Handle errors from the optional
 enable GPIO
From: Alex Guo <alexguo1023@gmail.com>
To: Alex Lanzano <lanzano.alex@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Date: Mon, 07 Dec 2026 15:31:07 +0000
Message-ID: <179665746714.1180766.273992870611362194@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

sharp_memory_probe() gets the optional "enable" GPIO with
devm_gpiod_get_optional() and only tests the result for NULL. That
function returns NULL only when the GPIO is absent; other failures, such
as -EPROBE_DEFER when the GPIO controller has not probed yet, or -EBUSY
when the line is already claimed, come back as an ERR_PTR.

In that case probe carries on and succeeds with an error pointer stored
in smd->enable_gpio. The pointer passes the truthiness checks in
sharp_memory_crtc_enable() and sharp_memory_crtc_disable(), and
gpiod_set_value() then rejects it, so the panel enable line is never
driven and the display can stay off. The probe is also never deferred.

Check the result with IS_ERR() and return the error with dev_err_probe(),
as the other tiny DRM drivers do for their optional GPIOs (for example
ili9341).

Fixes: b8f9f21716fe ("drm/tiny: Add driver for Sharp Memory LCD")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

Similar fixes:
  46120745bb4e drm/tiny: sharp-memory: fix pointer error dereference
    (same driver, same kind of missing ERR_PTR check in probe)
  ili9341.c:257/261, ili9163.c, mi0283qt.c, panel-mipi-dbi.c check IS_ERR right
  after devm_gpiod_get_optional() and use dev_err_probe().

 drivers/gpu/drm/tiny/sharp-memory.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/gpu/drm/tiny/sharp-memory.c b/drivers/gpu/drm/tiny/sharp-memory.c
index 434e73bd25a5..fea8c4cc735b 100644
--- a/drivers/gpu/drm/tiny/sharp-memory.c
+++ b/drivers/gpu/drm/tiny/sharp-memory.c
@@ -552,6 +552,9 @@ static int sharp_memory_probe(struct spi_device *spi)
 		return dev_err_probe(dev, ret, "Failed to initialize drm config\n");
 
 	smd->enable_gpio = devm_gpiod_get_optional(dev, "enable", GPIOD_OUT_HIGH);
+	if (IS_ERR(smd->enable_gpio))
+		return dev_err_probe(dev, PTR_ERR(smd->enable_gpio),
+				     "Failed to get GPIO 'enable'\n");
 	if (!smd->enable_gpio)
 		dev_warn(dev, "Enable gpio not defined\n");
 
-- 
2.43.0

