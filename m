Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500866;
	b=vpF3AZQQZx6zLUsE2abw9IkT5L8y3T9JUteer2S7+bG+VQWF8pnsdC/r5UCj+51xp5mw
	 YlpeDagIXSY8Oa5eChnLgJZuWt7xhGGWGJll5Y9kAg+k/8aCV3z8x+TehC8IZ65IRttyb
	 sAlSzrY7fMge4yw096nv2bg+J/CyVgxmyX2zhmsUCF6AsEHQxxd1/CvmyhxJZVXQ5Zb+8
	 5ItALS0L6GWSJggof0iu736fImADoGJCCC8b2EhGSDW72inj7hdvnX+knrU81pYk3KXjB
	 Yi8CwLVmafhMho57E3wkMhso6yspd8r3zr0ruenzHuu1ljE4v6+LZV5GcPhneZ7lnow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500866;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=u6t5h/2IZ1+IXNOpCBuiEyAg5tzmTyvZv4xgs19gDzw=;
	b=nqMUa2mVs9X1eDqSGlCYhlyQZS79jkXPGoKc+COjNJCAeXU3sgWXyVozFhTTpdVGY3Xv
	 DK+68QkUTjjrZyGq1WJuncqfmCkq0Nz2rdpAI79OygUqkepmKkzYjvMRI1+gBxJP/PUJS
	 o2fJdZqsBoVLaiKU4vQ+4RvRoophl8Hck0/JW+JWxAExB2OoNIEAo8/84+6HEBctUjixg
	 nCD0zX55Gx9MukJFBVpEVg4FtgIXwf4QywZ51fbChiWjC/XgTmPjeMQngboB1QTg6Syn5
	 ScYO13nRn1T6IpUgk7lUqLGeULfdK8tGZYYWJEqXX5nLYBFYvs6mF/6v0m83RnF0fYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wgz+sUmf;
	arc=none smtp.remote-ip=209.85.167.45
Received: from mail-lf1-f45.google.com (mail-lf1-f45.google.com [209.85.167.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD8E4606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:47:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD8E4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wgz+sUmf
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5c51a145899so443543e87.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 01:47:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797500864; x=1798105664; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=u6t5h/2IZ1+IXNOpCBuiEyAg5tzmTyvZv4xgs19gDzw=;
        b=Wgz+sUmfBtrXO0G9j3AC8aT3gZZpzO+sbhgFipAhTfnFe6EfPOTKZRDHUgZ4Y1Uo0t
         Gy87WEksiyOfYN4EvYwgj9jv1Y23e99wK5XU8eYkSrxAKA+Ucw1XXZfrpgiAl1BX2o/S
         Cg4QhrdTC3wRj2hFPyZz3JT3JavZkFb0QHkprs8XLE8haxwoBs8IosznO+nfe809uFYb
         s1OO2phCHGK59TrnSJrfMaNROtQURo8FFloFvqMBktpa2A9OH1ZNwsiq1achReAeIQxJ
         zioznFh/Vp2Tb2/ZmG3Df6aG82PoGI4fNd/g0ZRH1M72olR1rXAIHeT31YCJPXsTjxZb
         9N3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797500864; x=1798105664;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u6t5h/2IZ1+IXNOpCBuiEyAg5tzmTyvZv4xgs19gDzw=;
        b=shr7nzjwpadvz5+81Uq1Q6KQxHJ2SuoztC8guvsNk0FaW0KW2vwXy+PXKExDPbNuD9
         wkldz83RzDzCoWJ1fJGKSExYpQc6AKW5uW98v06s6bK3tsHlTKq/isVedIOlsu1UKeN0
         AMR/XuH0hgeCqPvAvsy3xd2z/4p07sN/NV3d9csMS1k+7Fc3cmbq1+W6rUHiKwjXXDjs
         Mqi+In9coD6pdjGmr+ZM/ufqLroXnN60XBbQuVstGhb4UeqsduSQAfpsABLyGMLkwURQ
         Z2fKZydVIIyGE68qqucDdxfylMM1gsZI1kEVxavtCHrOsHjTbrOTA3QETGVQ54pZhpor
         pFJw==
X-Forwarded-Encrypted: i=1; AL+hErH68D0ROZ38uHbibr6ydmlBG59Jt0o73ScgHqhCvkN0hylu7TWi3ZkmJ/AdxZIFefkulJIrEWKt79Tizzs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHOu8tYEyO7IetG2gficUznKs+ssPWuUWmocrp7JHYGCuCYNhFQ
	fT7DAnjOk/N+FjT6dtbVyvLatjYFMlED5IJydl7oU/xfNd6YXL6pXPSEMcMS2A==
X-Gm-Gg: AZFdTZfdVvu32r2WWthJNCelNDl9Q7/x+tsq8vAVnBlCmiJthoopvlecxnpHi+W8/PZ
	fyQZGudUdiH2ivuIpK5SL8Cm2u7DWCwMN00iBQgpwL4WzZRKgoZEQwru1KInL4HV5K50+KH/3Go
	Azca/N9SnBEIhyJ8ySP9FhJpeanWbADNYS1rsJ8chKAKvzuv9cR0uAKPNnXm2kYkB/yyBiFrOFg
	fxvqeWLN+Kuk4FZYbEs/S48IZ6e6G71yeBMRTkSiN2w+ZO/McdHuVlp+jcbyZFK0Xbope297vwN
	Cnl5Y1UiTAbdEouKOHCTHi2Xk1uJ6ewOPzRJTjP0J8y0WUQrJeMuSfP4AkcFykKrBvgNvLYbaB5
	EP825xmBeRhM4/PITtQNpxpF2qgQGrml0uawudFopMGb+e8ISu8PdSqE2xR68yIOX4oJFZHBI8a
	pjyAHAIcbswyys8Wrl75E6bF4ElOhROiWLwk5LeAwAczQ36jpZxfdZDGLFQaWYvYpG65aom98C2
	AOPcIAnIzCalTuIsmXx/rgZds0MdM4t/ghAqW57aw4LHirl8jFYrHS71mMglYVVLzZF0GRw+zIL
	cyayzXKY8FLOnrfrWujsosGJslb2ZLAcLuzkZq8GFlOmXmqRM09zN3Pss5I2pNZZcVJQY10WqMd
	EDtBETn8rYsc0NqvQYSvtaskqAe3MAM+AFvZCIpH9hB8uMXB7ycOQhIGMdGvjg7mrPwZQAMrO1u
	/BWuEUFbioiY854mGJc/DBVX/Aa2xReiyxVY/0ID5CbKfvin6NEO65cOey824WfskZvIN08qdZa
	Q==
X-Received: by 2002:a05:6512:b93:b0:5c3:a79a:5067 with SMTP id 2adb3069b0e04-5c55558ffc6mr570008e87.30.1797500863547;
        Thu, 17 Dec 2026 01:47:43 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043d4e3sm1667068e87.75.2026.12.17.01.47.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:47:41 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>
Cc: Richard Acayan <mailingradian@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: nvmem: qfprom: reading the nvmem file resets SDM670
Date: Thu, 17 Dec 2026 11:47:32 +0200
Message-ID: <20261217094732.924772-1-gabin278@gmail.com>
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

Hi Srini,

On SDM670, reading the whole qfprom nvmem file resets the device. The
file (/sys/bus/nvmem/devices/qfprom0/nvmem) is mode 0444, so any user
can do it. qfprom.c has no keepout regions for qcom,sdm670-qfprom, so
the read reaches protected fuse rows, the access aborts in
qfprom_reg_read(), and the SoC resets.

Seen on a Xiaomi Mi 9 SE (SDM712, which uses the SDM670 compatible) on
a 7.3.7-based kernel. nvmem for-next (63b268a54b72) has no SDM670
keepout data either.

  Internal error: synchronous external abort: 0000000096000010 [#1] SMP
  pc : qfprom_reg_read+0x3c/0x68
  lr : nvmem_reg_read+0xac/0x160
  Call trace:
   qfprom_reg_read+0x3c/0x68 (P)
   bin_attr_nvmem_read+0x70/0x94
   sysfs_kf_bin_read+0x88/0xb0
   kernfs_fop_read_iter+0xcc/0x188
   vfs_read+0x1f8/0x2b0

The protected ranges, measured on that device (offsets in the nvmem
file):

  0x000-0x11f  always
  0x180-0x187  early in boot only: reads 17 and 20 s after boot reset
               the SoC, reads after 150 s are fine
  0x328-0x5ff  always

The rest (0x120-0x17f, 0x188-0x327, 0x600-0xfff) reads fine, both after
boot and in a tight loop from 16 to 40 s after boot, which covers the
modem start. Each boundary was checked from both sides, and the
boundaries match the fuse region table in the device's TrustZone image.

With keepouts for those three ranges, as SC7180, SC7280 and SM8350
have, the whole file reads fine here: 4096 bytes, the keepouts read as
zeros, the gpu-speed-bin and hstx-trim cells are unchanged, and the
boot-time loop runs without a fault. I'm happy to test a patch.

Richard, could you check whether the Pixel 3a has the same map? SDM845
may have the same problem, but I have no device to check it on.

Thanks,
Andrey
