Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797951491;
	b=qOzYQWPTobGfSvxluMVCa7eWG1mO6zr3m3TvsK1Vl3mJhWVFFp+UN2z75Uk/b3sQqKOZ
	 rctv65r6jDSI+QzBomuIiI0/aI/AgI50To/xvIKc+qlSqCiHD6h7j4R8bjHHWt9FGybD2
	 j+bpPqePXZIq3fmvSDE5jiAlol/ysW/mFAYrxVK+gzorGYEcr3NN2HSN4qJh4MTD0HN7J
	 YG9pXXRZuf3NVXotug+xtXOK2g9kucBx6/+oVj2XrvhvFN8pZDzyo/7cvnLTN4RjOjCnn
	 Re1+7ACbGmQBx7dzLUeLzhgXrz0nvBnie7lO7WQQsM+qMbWGYYpOVSo6rLgHV14iL9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797951491;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/Y9YqPe42at5Di7ILBMiN3HABJ4aITkXfHVD8sOi5Rc=;
	b=m9utuGZl6eoJPwdhXDzBKie0tAfCBUV2ApEzTITFkjwBAhftgMRG3W/v4MptErPkvib9
	 W3p9lVJ54uHVnwYWi6GJFjbzu9ARPHKy2ozG8oAeYv9TSF59Md6JRm8Rhr6nmFV7abvVO
	 K5sdHmJe6x3vDpOkaVcH1+SQHafJ/MF9zYW+RGCvDYmNHT384AcfgqNQOO/wJtgL8Y1e2
	 1v6SU4edkCjZg2EPIGWgmNkGb3r/Ee6sVPDjj36GrYB2Xlke2XrpM6arYedDiN/iNYHKO
	 cjK83PqA9mdOAfuU8D1lqQQAntnw1chkitASJ59ofjzI+5WnRaTK54PC0tUWIVgvTtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SnVNHqMD;
	arc=none smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6685606A339
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 14:58:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6685606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SnVNHqMD
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-952a565e2b2so46142685a.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 06:58:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797951490; x=1798556290; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/Y9YqPe42at5Di7ILBMiN3HABJ4aITkXfHVD8sOi5Rc=;
        b=SnVNHqMDpW1HN9w8cAbMqYn/r70tBvGURlvAeueDTDDPBglnPkUYJ5W79DCDRpDGJB
         Ms6D/Ui1iGfEygT5M3xY75ttfj32jYxblWn13zR1FihAAEGAoYjw4WUUoMo9DkUCS3rS
         oSc12UONeWrEtatv/8TBXLC7JLeWWGSstfjaX14dLgREze87X84zUsYt2dQztsOppZuj
         ZG6/bxzCi9kstz8CRSw3Zp0l8+y/qGSLsc6ZxultzQh2mNDkTiRmTVM85gICwfkgoOyt
         AcWYdDdH912ETKfwfvCsQqgPs0/Nm3zx8EfqoiCNT9GpOuw8VoJomO/TAUxZJCprJC7T
         NMOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797951490; x=1798556290;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/Y9YqPe42at5Di7ILBMiN3HABJ4aITkXfHVD8sOi5Rc=;
        b=zEyeP0qH9KWt+amXaaZsXFhwWYpNUeoOdJ0LxUuO6tJD1YakF5LhlcwApkjTW74au6
         5EwEABBkcC9zl/KktRCJLCnvjJ0i8LnjnLsvZYbY7fCqpVuDXNe/yMza0Vf0w2XDa3qq
         6w6azDRin50onc28CDq+pdx9g7QVUfKb/nG3RXuVNP+Xq1v78//Bocz/ez6wv/ZiXOCc
         TkcLWhMhUJya5JNuytexCgrQdh/T4tDv4A0yYrve5WsoTy5ky6PryuwRwu3OV5wBBd+/
         zY2Dbr0DYESn7hshj3yl7C+CeCjbKQ8HWUk4rJt544PqYYETlw5tJP/iAFDAQ2M2oa7Z
         Wg8w==
X-Forwarded-Encrypted: i=1; AL+hErEdZHsowHGirlCfz2CqJcNdYPZQ7sjfHJ+UD4RP3rgMj5EloZFkDuaVgqX7LaKUsoOHVzxEpz7iJImVIKQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGIQVSDHnrk1mHo315oLYWQLpZPW/Roa7DxvZ6wLkC4Pw1QFWye
	K6mSdnqL1yfYawxdH09IYvL5fYmyuEIdO7D03sUYcnuXIbkzy3MhTHeD
X-Gm-Gg: AZFdTZeTmo3OamTeqEcsUzCZ/53EjrmfpPQCU5NUbXUPRm2CRQFBXjoBFcH5zPGyzqr
	/t3E6JfXMISTTrDCbiyEia622z/Ln3V/mZsCJdYsFNVpWDhZX/EsWE8hRdrfD02xY6IY5Gu5iwk
	2IOUOGRmTrpBp3oTHsAFdU66tzKcuIf4i/PncCEG8DxOpk+EhfDURl/cEKIk3wLKfcAtlBH8fov
	n7WmqmyOkjw0R2prHZkWFVUjiEJbIvcVeI5Roe7UHa79sqYAq6TIkJNGhMnAixQq86ymYeOpD9X
	IEcR5cC7lG/7Bzmr4C30vbG12AX8wknNGFlMd7tcEN0/hW7IJCpauqGWc5tg5a5BgSedMjHSXvy
	olyq25rrkgwHjzU2MZC99haK86AcGSte/YVMvROCqUaRTzW6c7kZpGwyiYH4AVir9lcR7a6oHEu
	JARtzOeDPMSq1w4fQIrPsyUGAS11zVPaAv2SOissoz4aqTLPly3l+Vb66fP8LB7NAAMp0JQrRk6
	5V2dToyaGDiOwB1ku4tesisiUi0lhn6ytq2bRS+XR8XDXSlVFEF/wugcl00G46nuoEsu6323/8t
	ikzC8tjRhNqHhyFiovEJVM7u0TnkeR6z5QHh98Y6uJcXhfTbd6YrNQsnPDwJQmkIh2mvWcRM7Lc
	4LH0QNZiphRXeSzurcGPmEHhopwjF
X-Received: by 2002:a05:6214:310c:b0:924:83bd:911c with SMTP id 6a1803df08f44-9249fe47c97mr45735076d6.26.1797951489468;
        Tue, 22 Dec 2026 06:58:09 -0800 (PST)
Received: from holowork.tail3176d.ts.net ([71.104.86.121])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef4244asm83032346d6.41.2026.12.22.06.58.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:58:08 -0800 (PST)
From: Fabio Piparo <holofermes@gmail.com>
To: Javier Martinez Canillas <javierm@redhat.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Amit Barzilai <amit.barzilai22@gmail.com>,
	Mario Limonciello <mario.limonciello@amd.com>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Fabio Piparo <holofermes@gmail.com>
Subject: [PATCH v2 0/2] drm/ssd130x: Make the SSD1322 work
Date: Tue, 22 Dec 2026 09:54:58 -0500
Message-ID: <20261222145500.513462-1-holofermes@gmail.com>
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

The SSD1322 has been in the ssd130x match tables since the ssd132x
family was added, but that family was brought up on an SSD1327. The two
controllers share the 4-bit grayscale pixel format and many opcodes,
while the SSD1322 sends command parameters on the data path and differs
in several opcodes, column width, nibble order, and Write RAM handling.

This series keeps the SSD1322 in SSD132X_FAMILY: patch 1 moves .init
and .set_contrast onto struct ssd130x_deviceinfo and collapses the
per-family encoder enable and backlight update paths, and patch 2
parameterizes the shared ssd132x path and wires SSD1322_ID to its init
and contrast helpers.

Changes since v1 [1]:

  - Drop the DT binding patch and keep the SSD1322 clock defaults in
    device_info (per Krzysztof and Javier).
  - Keep SSD1322_ID in SSD132X_FAMILY instead of adding SSD1322_FAMILY,
    using the .init/.set_contrast prep patch, device_info fields, and
    the shared ssd132x plane disable and clear helpers (per Javier).
  - Drop Assisted-by trailers (per Javier).
  - Rebase onto current drm-misc-next (per Javier).

Testing:

  - ZJY 3.12" 256x64 SSD1322 module on 4-wire SPI (mode 3) at 10 MHz,
    Raspberry Pi 5, Raspberry Pi rpi-7.3.y kernel (7.3.0-v8-16k+) with
    the ssd130x modules built from these two patches on drm-misc-next
    commit 21803a577cc6 plus 3dcb0564c509.
  - Without the series, a modeset and a full white frame leave the
    panel dark. With it, the SPI wire trace matches the init sequence
    and default clock (0xb3 0x91), and the panel lights uniformly white.
  - A KMS client at 146 fps matches its rendered frames on the glass.
  - Backlight brightness 0, 64, 127, and 255 work as expected.
  - Not tested on SSD1325, SSD1327, or I2C hardware here; compile-tested
    on x86_64 allmodconfig and arm64.

[1] https://lists.freedesktop.org/archives/dri-devel/2026-October/609186.html

Thanks,
Fabio/

Fabio Piparo (2):
  drm/ssd130x: Move init and set_contrast callbacks to
    ssd130x_deviceinfo
  drm/ssd130x: Parameterize ssd132x family and fix SSD1322 support

 drivers/gpu/drm/solomon/ssd130x.c | 484 +++++++++++++++---------------
 drivers/gpu/drm/solomon/ssd130x.h |  14 +
 2 files changed, 261 insertions(+), 237 deletions(-)


base-commit: 69c77d089100a3016a24a3c58e3ec6accc5f5ba1
-- 
2.53.0

