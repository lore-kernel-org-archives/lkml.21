Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796355930;
	b=hEGeX7NEh/4rZ6ObKA5EejPhHLwXB4eO1ZJnDXujvTmTRj2qFTEGniite82IDtMU3zxP
	 cRp1VzjdDE/9g6nggLtDpvgIQ81GA5DzSULT8NrdUv1w1568j0/nQzpWjCKiOouJYJUhN
	 A11dLqYAWNGLfO6hxZ8E0wnIRag5dQ3AWYGARRxtYUBlaqJW8mqS1qk0GayWgXUh6g8gu
	 hSkIdEQjbWIjv0vh1FNBG70GyYixxC1vFhVtlmuCAr1PcaxbLEMdc2at6BYCM512ycK2t
	 s1i0/Y53/947MQc83qLO4Ht7g3bBOv+nulXNFS7x4s6g5wTvk7RJuJXY6hoeovcRhtA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796355930;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=mDzC1I+m15JeaVxmsOuuT5n9n29Pu7NDIQngXeFTLNY=;
	b=f/eLz+XdsbbjecdvFyj6osU+nctkmZYKX0yBL3NlRtnIXoQlm1ExMpj7z2pjzlikFeZA
	 6g0ZCGfxAPGfSNXl5E2Ni7R6Qoakl+atan0K93tLnsaFry3iYYa4WWCfW53XXiQS1JU4Q
	 1aFFjMmu5gDCPIzxFXePCC2EI5DY+whvuNECLT7qrevA3JLeqs+WhS8tZn0YyPvM7qqRG
	 nsgYTep2KE/P9Z6G1Igx2g66NhFkhBHK8ufanYd0sLnyhnp6WAep4OfHi4aAMmBWNY8SJ
	 Qc8QjISbupnSZTB+/otBrCFD5wIh9sv2iVDH9oxfn5YBDOuHuw9QW28v7yGupfV7Cjw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mHkinndC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94E47606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 03:45:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94E47606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mHkinndC
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6a642495d81so433025a12.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 19:45:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796355929; cv=none;
        d=google.com; s=arc-20260327;
        b=d/DTyLeoxfXUWY6DlTUFXP+cDdD+Y1savc2MeN88OCFGioY+Sv6YksCrRZuPShCoIe
         yp58N2CVdJVw7KmAU5E/OyulOSzwmhF9j6G5FoKkjgDM//FAqqt7oHntx5x1hccT4N5+
         97OSJavKUiT+DxSqxkZnidbVgJf/yzluEWqFO07fsbTGLlCoCZVTJKETGYaEZ2NzdkeV
         49GNMel7i+VZrscClKBlz8QWk3IGar7iuakqjNvFenIjh1+IvdXuWFbgF2MgY5bD40pc
         A0Y340uB++vl8iV5oPngF3DNT9v3OsRSOD0v7IyfeYUQBUls+xddCetbX07GqGfG3j/v
         Ompw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=mDzC1I+m15JeaVxmsOuuT5n9n29Pu7NDIQngXeFTLNY=;
        fh=4FtUP4gI9w32ImrZZw3DqElX7j/h4JA30TX8lBawws8=;
        b=YuUqb3tss91C5Nz8Q0cy0tl+5CJlw9REKPOVeXTnuhR4YOkx1U2aGIf8KZ+vUK02rf
         Zyc+wh8MkaH5G+9xMRtHKEqE+Tfzs1yneoFRcphkdvRhhkNSGTF7cRrc0YUWS4Z92aDa
         rSxc2PO716nmgwTNtF60S15yZc6Ns8y31uSBkU0+eFGI1aseA8S1b1pjKKKR8qzUGfWs
         LUGg7Dbu6PCi4t0lvFb8nugg++XKxci2GOD4M0dDNXzf28uB/B54+RUyjA/kW/dDuYvx
         ockqjMyFmxEK4Sy+6XGqgyqEIj3i+UZiUyKC4x2ugpl3w0Q+891rgIZbM7Kj06ck/X4I
         IcHQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796355929; x=1796960729; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mDzC1I+m15JeaVxmsOuuT5n9n29Pu7NDIQngXeFTLNY=;
        b=mHkinndCZrcT9BIOXgvBsdaJ4rzrh7wB+25xIW0oF/YawNLFV7ECGHlk24LHQp1Wv9
         VTDcsLhJq+iLLGS0njdNtF35WN85Rb2vHrwzAtjoLxDbB5iEfFcjY33NToZsrapmROUe
         Z/a5GxV20iA9c9miiaEvm+NxPzMI/Tf2Ov5Nk0fJhA3F3ZbCBXtVdMVa3k/cv6cVfZpl
         qB8AqlzK9J2I8Cz7ieFUwV9bb8hT+PV7y06FYXlp08dTvx6mn1UJdnlWSkFSb1FifWJ3
         xOm13KWB9fjdxplyxlgSCl5JCPwXwDjnSnTUV3MEJajaJAyATXxBJYrFNSlxDl1jPTx2
         GrBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796355929; x=1796960729;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=mDzC1I+m15JeaVxmsOuuT5n9n29Pu7NDIQngXeFTLNY=;
        b=2IceAdJr9vX4NRB2B3m/6/PyDfYyrwuGx9wKJWK+jta4L7rJZQmfWNXzkFP/g3Zrm5
         mrOk9bQhmHdRNBiIaDRo5E93wfiRdtxWG9cpCCIKBQuEckTAopkk9MGUNbJ5sp411LPV
         Pujp8U8aFuxEWHZ20T3s6xNgdZXeXbvEwM+bgt/1tQhv4imQiVJgMWMwyehTgma3d8ol
         MhXpPkG2HP56YKPr+jwjb9nx9qXVPm8MBsYSLUbwqq5UGuKFwDSJja20rM6bgsINejVG
         Ug7ypcrv9pV974oLV7SOiwMdZ357024vfTmoMOBZtegHvFgsLyvNmXqcbulyH4WLDpVN
         PleQ==
X-Forwarded-Encrypted: i=1; AL+hErEhTq7ppkaGfKyVva7evLnJES+Knk6xxxznUjHSFtRlMr6KOfhYZlKWt1Q/Jf5hGOyDGpDEpSzMQ/ZpGGU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+5b43LSHXoq01Oiq05+ZE+gCzs7pBlAtqQkGYP3BzI25UJmVnG
	dgFbor0rw1f0V+uPuB/GQ46QzPZ5p1+EmubF8mHHUTvHZ/UIhjIsM8W4dF33vMRQ1SHBeCN0UZ1
	Y4l/2aQl6xnsBj1fcf7VeZ+cSkZLGeuU=
X-Gm-Gg: AZFdTZeocCe22xV/a5Ayamxzqs06Q4rEDhSIbyrUmiMcjMXjiiVmJNUVWTIyqqC8AlQ
	XoNZGYx5yUr9ZkmtGRvu7VX27JcoAC/KRfa41++OtjXhJ+SmWsSQFxP/Fcx43UsiWk4/3wzCHnI
	L12P0EXTUFIWqxY8lWNhsMs5UazCA3turUoqMsCxNjJ6zTbYL9Sf5cbZ3G8qa6BJEpKlrofqSnm
	n9KCtUI3zDkrtgloscP1ssp0VqfO2Y2AxtahAZV32hT+DAN1H7I2A9VCT7cHZ9+q6gkG7UDQk2u
	SR9eMsyTFT8fFXjfql/SEbKSjpXNqNzOsmoeAYRdba9q3hzC31OvekFWuPM1/luWMA7m58GtXkv
	Bvt7bm7ZoIkipAGP6IXgGG3eKoZp4VsKxIz8ZiehNgxQf4PdVpRik+dmnGz8n2vDmXdRTWbkgbW
	FVAczQkb64gF9qXei+sQg=
X-Received: by 2002:a05:6402:c9d2:b0:6bb:57ff:d5b0 with SMTP id
 4fb4d7f45d1cf-6bcc1d0ada4mr546199a12.26.1796355928961; Thu, 03 Dec 2026
 19:45:28 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Eric Westphal <bonanzaeric@gmail.com>
Date: Thu, 3 Dec 2026 21:45:17 -0600
X-Gm-Features: Aa3M54qYzpwdoU3-D5Mk0lqobZmw81Jx-ufcCh7VrDcNz8qzQCPMxs3xY5UumdY
Message-ID: <CAJP9nBe5HnVDvU0Uqb2=sonJLk=4JzY1r97nOQo+iaAcjT9m-Q@mail.gmail.com>
Subject: [PATCH] iio: pressure: bmp280: fix bmp580 buffer channel order
To: linux-iio@vger.kernel.org, "jic23@kernel.org" <jic23@kernel.org>
Cc: nuno.sa@analog.com, "dlechner@baylibre.com" <dlechner@baylibre.com>, andy@kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

MIME-Version: 1.0
Content-Type: text/plain; charset=3DUTF-8
Content-Transfer-Encoding: 8bit
bmp580_channels[] declares pressure at scan_index 0 and temperature at
scan_index 1, matching enum bmp280_scan. The original triggered-buffer
support filled data->sensor_data[] in that order: pressure at offset 0,
then temperature.
Commit 872c8014e05e replaced the array with a stack-local scan struct,
but declared the fields as temperature then pressure. The memcpy
targets stayed correct, so the pushed buffer has the samples swapped
relative to scan_index. Userspace therefore sees temperature counts in
the pressure slot and vice versa.
On a BMP581 this was observed as buffered values of about 26,800 Pa and
98 =C2=B0C while the sysfs in_*_input attributes correctly reported about
100,601 Pa and 26.2 =C2=B0C.
Reorder the struct fields to match the scan_index mapping, as the
bmp280, bme280, bmp380, and bmp180 trigger handlers already do.
Fixes: 872c8014e05e ("iio: pressure: bmp280: drop sensor_data array")
Cc: stable@vger.kernel.org
# Replace the placeholder Signed-off-by before sending (do not use
# Eric Westphal unless he is the submitter and agrees to the DCO):
Signed-off-by: [Your Name] <your.email@example.com>
---
 drivers/iio/pressure/bmp280-core.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
diff --git a/drivers/iio/pressure/bmp280-core.c
b/drivers/iio/pressure/bmp280-core.c
index 3940b8e..6f3c3a8 100644
--- a/drivers/iio/pressure/bmp280-core.c
+++ b/drivers/iio/pressure/bmp280-core.c
@@ -2625,8 +2625,8 @@ static irqreturn_t bmp580_trigger_handler(int
irq, void *p)
  struct iio_dev *indio_dev =3D pf->indio_dev;
  struct bmp280_data *data =3D iio_priv(indio_dev);
  struct {
- __le32 comp_temp;
  __le32 comp_press;
+ __le32 comp_temp;
  aligned_s64 timestamp;
  } buffer =3D { };
  int ret;
--=20
2.47.3
