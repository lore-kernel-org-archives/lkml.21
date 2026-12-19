Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797693366;
	b=vRWY9Ye42SJ8sl/OKJawUOHJ8ugYlLeNBu7VCQfRZmHY3Z3IbpegYPoo7Z/KP5LPhzHo
	 8W7mKu4flsvYTu4SgZ8JsKNl3l2wRrFEgwpV1T+GBl6GkDCB5sJzgQy8eQ2cabILWzI1e
	 dxiPSb4CaLfdGuK0HVtikueO9srFoAE9SJE4ITNDwkm+2tYXu57ChTfBoy8MZrAaQKn0P
	 55GEP0T7247Y14ffEC4w1Bx00BPwf3sH2K2YJlhg8mVbjRijmMINVNJsJqs03miXJHtZa
	 JaYUvysrVb4+iwBKC7/cbfsuzYe2LnR/vjYk2fqvYxrM6/fuhNppD6vbSz3MLl1o28w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797693366;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=OsKSSoMt/et7J/bSIaBTNvXZNaJhX0MrnKGprf30pEw=;
	b=LCXOBpCrHLnr04oI3CRi2zKatIyUAQNLGHiQA0/NWBi8AqKqfe6NOM2xUSlqNDuPNY4a
	 dJIAHqaRWM75l6n1sVRsRquST0jXyUFMXArjLIv8EWWON4VdxizfQAp+YC8s3n1yI1P8i
	 dkWApGsIE9ZZEBQHFrrFD4jkE5sjrT9nqmDStDBxP9yU1C8YN6boE/Bjc2q/S8m0ohHpz
	 iJ3v/O16JdRXTCd15idn/ZHfwHWBYdY9FgnE+Gxekd1j6pwluZ9LiL4FwnpH+EMRWrXtW
	 noMz6pdYSPATphpjvSzXdsI9yMTApIFvc2d7wsQvF5xWeC//ztPCRMnM/L4MW/U5UCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="vr/Ridgt";
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8255F606A33F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 15:16:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8255F606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vr/Ridgt
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ec69f21c42so1935300f8f.2
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 07:16:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797693365; x=1798298165; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=OsKSSoMt/et7J/bSIaBTNvXZNaJhX0MrnKGprf30pEw=;
        b=vr/RidgtqXT95FyIozQYTkttaJ1sxU4ACqok3Qrm8UbvhftTge4QYK638OtzKcVr1M
         Yb5AQ6HnS+KPNN/1rZy5/n9eVu8edNHFsBSRnGaWD9NlmCmHKR5/qC4LdJLG7qs8trVD
         kIVLIjYJbLqJOGBq9JWedim5civGmEWuX7U9/YWYV3WSkqJHSuGwoFOhyVJPtmRAnmP3
         dp6wszBZTgEZ9QDk+UT9b3DEDItHdIUnK4xdyj70omw4vqxXS9M2Dq3e65yuMlE/HUsq
         lX5DQFoDS6F7p3t7E8iRUNxHIIf9St5Y6+/Vagoy40O0O5yg3ZUt303wa6mIHwzvay7d
         X+6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797693365; x=1798298165;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OsKSSoMt/et7J/bSIaBTNvXZNaJhX0MrnKGprf30pEw=;
        b=IS3WHKCuBUfbPlizhb0+hmlyT742VNee1kq/fngcSuiPI3upz+KjkFjrxT+x2J+i7+
         3Vr2Ssud96zOx4ph6PDUpxYmPWEB5dkZpsIYepgtREhmoaYesd8pxZdXG++UMkqIhg3g
         JZJ3iP/NTCG1p7DM5NAEGyZ4pbya9YcRemE9BqSnykZzycF131ex4BlqwRQmJCw8hUDa
         a1XMuuj3CzsZwhUegL3Yk5h+ur5VuHoe74ZUDeGJteelovKU6bR8ubokef2PRB/zQSpj
         nnJY6kE08KLh3OPtUPHW5gmTunGoIZ/uW3ww7dFv8a6HloFkQUADGDwlAh0D38rPHaHU
         NKPg==
X-Forwarded-Encrypted: i=1; AL+hErGROPXb1kEpMl7ziCWB+hcIKcmLN07sXXd3xv6k81CFOxmUKkBZSGan9mOkCpYaOupdT39x96RbHJFMwNQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGcB+MjSHvV7lc8AELElokcJ4a4Wkb+UQL7OCOSVz+yAumgo7nw
	me0xATEgboKX0oUMXNbiAoWMLFlY18zAGkrPyKnC6T0YHLYvW967WvX+
X-Gm-Gg: AZFdTZckpl+D9xzO/yda0gYeP1rs6KnexdaudOAwnPOxaRk4WqjdY6dem/vFhVBRnCB
	viRD3vduYl9e4lyUprMOw4p5fSMd2xYXsdPo+gPzxiWYC6caQy2BZjUM1sFR/UVwnjH/DPCwhVg
	4qa5XdhZrUznxZrzm2n2RV71okPmmBBuFOsgyMeuepvkRnGXGTiPcaT5ES+k+lquqkxWbkHccn1
	SzuyKPn/xP19rtdgufwmzE2esu8Il4O5b87zjYrLBTwaeqOz840710F1GNZ21QLZ4NyiWiwquZN
	+4HcYdCGK+xqw3uR0sdkKy+Y6fHRl4u4h20ubl1S5QGWHEtO+RPsixQHYcBq2MD4zwwM1s2NNzL
	lSt6w8H7TCFoQTBQSjJoIBhhp4pq3POOLkFAgwaVbeqDUUnBz2IoMMcPY84ZNFWOZ3AQ5wPD6dq
	7ZBfV/eKS+q1bV4qPwzpZJv1OKV8TLIJz7bLclT36LehV13LSQOwy2oeo+55sCMEKKdpljjb+wE
	kKywXKvMb+a8PyxnwZpxrcE4xYfRdnZ+rT4LawmN5IRS6EPtQsoDtvsEghWu11TjGPec7umRA4R
	UsGIHOnpNgGT12ZO/2qVbvcDwnaxirvixNsWel04UO05yqUJhj1VqgTFtbNHRt6ZEHc7Zc0yKXH
	enyJidhb+CQsTjCsQs0gUH9yTulhN+JmCeOMnI0l2tFf02JFhTsj2awjQ9omjQENY6sB3Fd4=
X-Received: by 2002:a5d:64c8:0:b0:4ef:797e:e15e with SMTP id ffacd0b85a97d-4ef797ee1admr1132484f8f.51.1797693364767;
        Sat, 19 Dec 2026 07:16:04 -0800 (PST)
Received: from PC-Marco.local ([151.59.115.190])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1419c68sm5131759f8f.25.2026.12.19.07.16.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 07:16:04 -0800 (PST)
From: Marco Ziliani <rylos78@gmail.com>
Subject: [PATCH v4 0/5] media: i2c: ov5693: Fix mode changes, flips and
 autosuspend
Date: Sat, 19 Dec 2026 16:15:54 +0100
Message-Id: <20261219-ov5693-fixes-v4-0-3cca570bb90b@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3XNTQ7CIBAF4Ks0rMXAYCm48h7GBT+jxWgxRYmm6
 d2ldaFp4vJl3vdmIAn7gIlsq4H0mEMKsSths6qIa013Qhp8yQQYSM6goTHXUgt6DE9MVKED3dS
 gtDCkkFuP86GI/eGT08Oe0d2njanRhnSP/Wv+l/nU+zOdOWVUOGUsN8jZxu9OVxMuaxevZJrO8
 Iv1AkPBUIP0jeWCCbbE4os5qAUWBVvnPZda18rKXzyO4xsy9kHgNAEAAA==
X-Change-ID: 20261027-ov5693-fixes-8ec29752893a
To: Daniel Scally <dan.scally@ideasonboard.com>, 
 Sakari Ailus <sakari.ailus@linux.intel.com>, 
 Hans de Goede <johannes.goede@oss.qualcomm.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, Chris Simpson <chris@nilk.net>, 
 Tony Garcia <tony@loafecho.com>, Simon Kruse <simon0x+git@proton.me>, 
 "D. Manresa" <dmanresa@gmail.com>, linux-kernel@vger.kernel.org, 
 Marco Ziliani <rylos78@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797693363; l=5460;
 i=rylos78@gmail.com; s=20261027; h=from:subject:message-id;
 bh=1fFB6nsBr5DewzU06mP2h5qRFWgJ+fyzozDhyrXCw6g=;
 b=z1kJX/qF+87iHhCcuX22c1dYHKSTMlA9kLwAAUp5ocaV7K4Gbn0DWJ1kxQpqWkhxqu9b1MgGE
 Q/y71ZtiP8TD9j/f2fLPYEkd6JlpUTsOOSdxB+MPvrjsqILfRane0LV
X-Developer-Key: i=rylos78@gmail.com; a=ed25519;
 pk=nXCfiK5yExPZCMp+lfKif3gdXkfjkUK2qk7bDW+ixMo=

Fixes for the ov5693, found while getting the front camera of the
Microsoft Surface Pro 5 (IPU3) to work, and since tested on IPU6 and
IPU4P Surfaces as well.

Patch 1 initialises the try state: without an init_state operation the
try crop rectangle is 0x0, and set_fmt() on the try state divides by
zero (reported by Tony Garcia).

Patch 2 drops the registers that the driver programs itself from the
global register list, as Sakari asked in the v2 review: the low byte of
the analogue gain and the FORMAT1/FORMAT2 registers. The driver now
writes the non-flip bits of FORMAT1/FORMAT2 in full.

Patch 3 moves the software reset, the global registers and the mode
from runtime resume to stream start, as Hans suggested, so that a
format change reaches a sensor that stays powered between streams
(autosuspend delay, runtime PM disabled).

Patch 4 keeps the reported SBGGR10 order when a single flip is enabled
at full resolution: each flip moves the Bayer phase by one column, so
the output window is shifted by one column when hflip XOR vflip.

Patch 5 drops the usage count at stream stop with
pm_runtime_put_autosuspend(), so that the autosuspend delay counts from
stream stop rather than from the last resume.

The patches come from the linux-surface tree [1]. This version was
tested on a Surface Pro 5 (IPU3), with the media next driver plus this
series built for the running kernel: red and blue land on the BGGR
positions with all four flip combinations (checked against a screen
filled with pure red, then pure blue), 16 changes between 2592x1944 and
a 1920x1080 crop with the sensor kept powered all stream the new
format, a format set during the autosuspend delay is streamed, set_fmt()
on the try state no longer oopses, a full-width crop at the right edge
of the array streams with a single flip, the sensor suspends about
1.09 s after stream stop with the default 1 s delay, and libcamera's
cam streams both cameras.

I used an AI coding assistant to draft these patches and the changelogs;
I reviewed them and can answer for them.

[1] https://github.com/linux-surface/kernel/pull/181

Signed-off-by: Marco Ziliani <rylos78@gmail.com>
---
Changes in v4:
- New patch 1: initialise the try state, fixing a divide error in
  set_fmt() on the try state (Tony)
- Patch 3 (was 2): reworked as Hans suggested: ov5693_sensor_init() is
  gone, runtime resume only powers the sensor up, and s_stream(1) does
  the software reset and writes the global registers and the mode under
  the lock before the control handler setup. The -EBUSY checks and the
  set_fmt()/set_selection() writes of v3 are dropped. Tested-by tags
  dropped, since the code changed
- Patch 4 (was 3): when the crop already reaches the right edge of the
  pixel array, move its start two columns to the left for the shifted
  window instead of widening it past the array, which broke the stream
  (found by irishchug on the linux-surface tree). Crops away from the
  edge are unchanged, so the Tested-by tags are kept. Changelog now
  describes the red/blue test, which shows that the vertical flip moves
  the column phase, not the row phase (Hans)
- Patch 5 (was 4): dropped the last paragraph and reworded the sentence
  about format changes for the new patch 3 (Hans)
- Collected Hans' Reviewed-by on patches 2 and 5, and Tony's Tested-by
  for v3
- Link to v3: https://patch.msgid.link/20261128-ov5693-fixes-v3-0-bcdd169958b6@gmail.com

Changes in v3:
- New patch 1: keep the registers the driver programs out of the global
  register list (Sakari)
- Patch 2 (was 1): write the mode registers on power-on as before and
  from set_fmt()/set_selection() when the sensor is powered, instead of
  on every stream start; return -EBUSY for active format and crop
  changes while streaming (Sakari). Tested-by tags dropped, since the
  code changed
- Patch 3 (was 2): unchanged; the window offset vs
  V4L2_CTRL_FLAG_MODIFY_LAYOUT question from v1 is still open (Dan)
- Patch 4 (was 3): changelog updated for the new patch 2
- Link to v2: https://patch.msgid.link/20261029-ov5693-fixes-v2-0-2526d7b13030@gmail.com

Changes in v2:
- Patch 1: move ov5693_mode_configure() from ov5693_sensor_init() to
  ov5693_s_stream() rather than calling it in both, and shorten the
  commit message (Dan)
- Patch 1: Tested-by tags not carried over, since the code changed
- Patch 2: unchanged; whether to shift the window or to use
  V4L2_CTRL_FLAG_MODIFY_LAYOUT is still being discussed on v1, happy
  to switch if that is preferred (Dan)
- Patches 2 and 3: collected Reviewed-by and Tested-by tags
- Retested the series on the Surface Pro 5 (IPU3)
- Link to v1: https://patch.msgid.link/20261027-ov5693-fixes-v1-0-3c8ab1ae104d@gmail.com

---
Marco Ziliani (5):
      media: i2c: ov5693: Initialise the try state
      media: i2c: ov5693: Keep driver-managed registers out of the global list
      media: i2c: ov5693: Program the sensor at stream start
      media: i2c: ov5693: Keep the Bayer order when flipping at full resolution
      media: i2c: ov5693: Use autosuspend when stopping the stream

 drivers/media/i2c/ov5693.c | 190 +++++++++++++++++++++++++++------------------
 1 file changed, 116 insertions(+), 74 deletions(-)
---
base-commit: d7e7bca7169873b46e857c025c10f3336c1258d8
change-id: 20261027-ov5693-fixes-8ec29752893a

Best regards,
--  
Marco Ziliani <rylos78@gmail.com>

