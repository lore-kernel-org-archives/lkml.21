Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797545760;
	b=Ozwk6H01Kk+mdEPlMwU2ju0xRGkJhRPb5ylwphJfXvfi0qrFy5exCd6UvpYb3L+ar0ly
	 TOJuC8WtlMYVWuWfl4oBjpHnMFhye6q+KPBbPoKe8mSrBVUBUhzVREMFZqz0yP6VyrzTX
	 +JvIUefB+a4zK5KxMjI7iNiPuWqE0FGEahyS1QgsFU+3OcuWPIoIxCgwLQctbNrP+IWhh
	 beKqf0SjQLWA/jDzMe5tHsSiyTcFMBWySk+OVrYKtqmAd6H8VWg9ALeEQIZ3JsWz3OGN/
	 XlOg897ilj32mLE1LRsJ8HMtsKY+sowPLotkshA81QDCAdP9LA3uVExWMF3IPSlAZbg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797545760;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Mailer:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:
	 Content-Type;
	bh=BLyypI+0ZJkxK2EotDm6Q75rEIc5RM1oBli3D4aEmKA=;
	b=1ieNuh8gOOEg2HknmBinQkZnKMxaVgroqLSCDu/1fyIuhYnp4GQ38cCglovPNAoeUeta
	 CcC8CZ2+mewobFB6CiQ+HBRddxgB4D7jzebNE05igC1bAgpZ/nqD+9QzDKTWx1gRWZ48G
	 lIf+pV8jB9CMo+UxD3iNE2h29wQb3CNeYiqIDgX3hSvwHJNIrZVTtQq9hR5wzBS1slAAT
	 nbWgk3AxJ/aU/CGbzR0Df5KRv5+Iss5ZJ7Cl+1sVobEuweEEoYPiCgsbsXEPZd+J+qjdS
	 vqlaN0EtIwlzq35juNYsGkP7xhtJVuHb9e6WP/T5HTS2q8MWvs9Tpsf3Fxt9TNMwHEg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PoL75i4x;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 306B2606A323
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 22:16:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 306B2606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PoL75i4x
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b58cdb9088so542656a91.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:16:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797545759; cv=none;
        d=google.com; s=arc-20260327;
        b=dHslcnEGA+THlX8vAOixByo3JwUTjQeKwK1SbbeyQl5HrF5ki8MGUA1k3s5aGr2QG7
         8kVcf4OsZYk5vmby2MyvrFHim9KK9iVpemY7Y8UcFK9eBflnXwZeKAoPe3U3z8eunBHZ
         7aLBco8FS39nE1clJLa6/naA2DsAHs3YlL6+WbvrZKed2zEC6I7BcF9o7mmbHYp+0R1n
         ljxK7OkURjV+U1zkTBmr5pw5QvdpvOfWY6l7hdi9WgzqvpwRlrSSJIzNp37j8PzXqCmH
         CD/zm7v27RoiYYZz0ztQ8YGRdbb+Rzp/exrelaU0t2pLz6QHr6/RdSlf4i0wuucvtKS+
         XV9g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=BLyypI+0ZJkxK2EotDm6Q75rEIc5RM1oBli3D4aEmKA=;
        fh=PCsDZ6iYGb9r2Tv3aeMzG1RGLyPA0wrCUoBs/felaS4=;
        b=p2QYZfZ1FlyOBWU3lIRbfrTBwn095jHO0jWYMyP6W2LS4/Ks9QfCXoYcwDuZNn51cb
         5HagTebVR3yQXv/FraC93dQJe/Lxu3Bdd7T+qcbt563snNBsv9kNwBpzOxYbPDjAQ/WF
         Ds7Eng4JWM9O8oRW6Y847YxF8cmYZ7Vks05AuyDcB/QSeKGlOBC7+SCq+g/uSgBtiz96
         xLdZs/gJJZEg4GxXrfXdQ3QITmdd98R8swGi6ekoLt3zH7T4lqtjQG6OdSFg6iU8tg+x
         H2w8dZfWgBzGjth98XsW7OW07RWfzFu33yiiFnUZw5Kh+VxpJvvcWEb5QFxJqRWf8C1H
         Scng==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797545759; x=1798150559; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:mime-version:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=BLyypI+0ZJkxK2EotDm6Q75rEIc5RM1oBli3D4aEmKA=;
        b=PoL75i4x6PmIyLCeEfd2vGmqj3AhvERdXZvVgw/1wU8E5rRsMH8dqPv8P3JIbyK+bq
         98bq/DmxdIHUD19JJu7X4zE4nS6CwQ8I7dUkNnP48j7HRLpHkHKGfcIB6UnE5dIq/zwH
         ccKQ3KnYgkwSDJ9dU3QTcZouMpiKE9XFAwPq/hXs/hJOiKIYGc3nqIY8/KHc8LEsj7yc
         0AjiHgC+ioT09pn8RvpB6ICQXeebBlbmNZktPcdttRWaVpaRQxH0Vb6ShMz0qc9oZg/U
         0R+NBKlbjB7fmg3Ikx79mdgwcZffJfwjlzCitzcyZRkontta/vC59RQj24KKX88zJ4je
         VfGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797545759; x=1798150559;
        h=content-type:to:subject:message-id:date:mime-version:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BLyypI+0ZJkxK2EotDm6Q75rEIc5RM1oBli3D4aEmKA=;
        b=AZ6yMlJPZ99XUuEg7v4Ky8lyfDrXorXX/RrHQVpgWPmg/THmHIMDBa/0bt5RsD3WvR
         t/5MYNZmez0+Z/YzJE9OA8gY1zUiM1LP6tiWBPQB9/ERLOa52GKbKK9/qsdwEIj+F++C
         HRSi0B3c9edpwHKpMKXL4MSRCoT9QvtSDyKXAtpu97DqhmREYdSw4agCGO0oIdCgd4Qi
         89WeMPKLgT7a3ecc+wOj7UKaV0e88LlvOW0Uq8e56pIas7+FOAKJ0lS8tO61/sBJTpYt
         5m39ONtudrBNzfXQjCgTeWEh9752S1gWsMQa5LgCmeQGlloUKkYBDTbjs3ivJiimlpEo
         gPnA==
X-Forwarded-Encrypted: i=1; AL+hErHpQxizaPXpxpkDlUKPUQuHd78LBCQLOqNksr27Ap6MizZCncUK4OW26qoV+sFRTba6c9KEbisWmkCX+HA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHCxSJY5GuOR0nf8EK1lluuphBjtbsaIWGhbM5QWb8A2snD0l9y
	8nwh3cQow+rw90P3GK8in/Y9KHkGamDO2rJgniqD1Z8RUeZRrb8dGOziZYvJJ5v9GGI06H9jylZ
	b2IpZzBW339vgkGjshBoNoSP6JsX+sY2ZSXgz
X-Gm-Gg: AZFdTZc1WUVdAV4cIJ+2MwNoQtprFymyy+eB9Kef9/j1C8UuqVWXrgaLR5RmIL6Rkkm
	Y4acfv0i5IkmlQMIiNovL1aGptRtvWk1BvIuCljZemSoKhfhiyq9Y/1ieFrOKMhr9SWkd54CB2n
	Gp68jHj0pWy8IMTZ7MTRMvEv7PtGFBKKwuXSrANIw3SYMUWF4yKhoZVBujDoKulls7wQI2rBwic
	/sn4W1lqfeq2NOtAy+T0Icz1GkHj/T2iMq4AkHVFGoc+nFOAUSx0PwD6IM18TsvN9HxEHjeYTYO
	+g5sYvGm5Rx/sFVW4/tsGw4cPQfBG8y7RWDLNFJkt6TCDc3PYmUyxstV3YLsZQUf1mL1oIFMW2e
	o3Tg8GV3J/XZ2GJ9CvI4Jmg3a2gnw5qneH1CGh+cfV9O610gCRc4Zn2889RvmjCacnw==
X-Received: by 2002:a17:90b:3988:b0:3b9:6027:7e52 with SMTP id
 98e67ed59e1d1-3b98f67974bmr64569a91.13.1797545759511; Thu, 17 Dec 2026
 14:15:59 -0800 (PST)
Received: from 697753085301 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 14:15:58 -0800
From: Jialin Yang <zeshimengxin71453@gmail.com>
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
Date: Thu, 17 Dec 2026 14:15:58 -0800
X-Gm-Features: Aa3M54rHo3wZ90BRtlVkcA40ivPExy481R98OY49Lf8JkkGRbyjBeyu1fspPjgY
Message-ID: <CAJ5MVFJB=-uNBm2gErKXbzoZgoEpFV14bJtzFVdc+F=o8RUSAA@mail.gmail.com>
Subject: [PATCH 0/2] media: i2c: ov13b10/ov8856: implement get_selection pad op
To: Sakari Ailus <sakari.ailus@linux.intel.com>, Arec Kao <arec.kao@intel.com>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, linux-media@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Both the OV13B10 and OV8856 sensor drivers lack the V4L2 subdev
get_selection pad operation.  libcamera consequently logs ENOTTY for
targets CROP_BOUNDS (2), CROP_DEFAULT (1) and CROP (0) and falls back
to guessed pixel array dimensions.

Patch 1 implements ov13b10_get_selection() and per-mode crop data for
OV13B10.  Patch 2 does the same for OV8856.  Each driver reports
V4L2_SEL_TGT_NATIVE_SIZE, V4L2_SEL_TGT_CROP_BOUNDS,
V4L2_SEL_TGT_CROP_DEFAULT and per-mode V4L2_SEL_TGT_CROP for active and
try states.  Crop rectangles are derived from the sensor window
registers (0x3800..0x3814) in native array coordinates, and try crop is
initialized on open and updated on V4L2_SUBDEV_FORMAT_TRY.

The patches were generated against torvalds/linux master and also
verified to apply on linux-next
(<4ec6bc80cce1534fe02ad10f031a47952b7affa7>) with the current ov13b10
and ov8856 files.

The corresponding downstream implementation was tested on Xiaomi Mi Pad 5
Pro (xiaomi-elish, SM8250, CSOT panel):
- libcamera 0.7.2 no longer logs "Unable to get rectangle 2/1/0 ...
  Inappropriate ioctl for device" for either sensor and no longer falls
  back to uncalibrated.yaml.
- cam -c1 -p reports OV13B10 PixelArrayActiveAreas=(16,16)/4208x3120;
  cam -c2 -p reports OV8856 active area (8,8)/3280x2464.
- Camera enumeration and PipeWire video capture paths were exercised on
  the device.

Signed-off-by: Jialin Yang <zeshimengxin71453@gmail.com>

Jialin Yang (2):
  media: i2c: ov13b10: implement get_selection pad op
  media: i2c: ov8856: implement get_selection pad op

 drivers/media/i2c/ov13b10.c | 91 ++++++++++++++++++++++++++++++++++++-
 drivers/media/i2c/ov8856.c  | 88 ++++++++++++++++++++++++++++++++++-
 2 files changed, 177 insertions(+), 2 deletions(-)

base-commit: 426c963dc35117b206c5e74993efa201c8e8db85
-- 
2.56.1
