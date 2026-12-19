Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797693373;
	b=5ZpmtcOUWR7HaommmU0sXPN5wl7v+DCdX7+AQB0JI8P16dxsMkBFCin+By15lNO4ME1W
	 FBSUM3V2y+DE9VHaq3dbIgOpK6K+E13jD1/MH2bM/oyKFyX/NLL6bSe2fZnX3iZKg7e1v
	 EdPpQ/1FAWb5nVg0A5jUHJZp/h8JxKvoRJm2smJoSMCGRmQNQcOYZ6NyuoaPZsm4HPxyv
	 Ak2InNB5R2rKwIKn9IQegGClodGCq8Ia9UKJyi5uZ+q1jMkeSKdKE3lIuJ4G8X1T1YZtC
	 2GeHbJEmxkiFAWiadwUIZmpoCl8+bLx1QRiocmrKo5/RZsZEuvIO4E5Aop7rSF3JIoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797693373;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=Z4LkK2I+OwjkOqE1npu1Pt1QIpCjT6JLY5kjhx1ayAU=;
	b=L2x+QeH5wvTjW/zG40z4hKX3jzSn1/dA4Qz54m4OLEZBriGK7m3s6h9j6fMFLPzTT7ms
	 6EToTeyitmRK7HfFd9wH2g3BOOBzWTBqdGOfd8eE7aKqkEOMTha4IPyW99RsccRbqgoe0
	 321Gms4ysnx/c+vBuIXTezVr2j3Jsb65Y6d1TALQIYpQWDaq27IRlqWTd9iSClLj+F7aU
	 iqeHCTDtEGIlx1o+vwpnLi765scGSqFlCNqw0xC14qoxdTv4oExslUhTGtpDzdC3LGXwn
	 KTeW38pAOESTZhznDdZMmWqxx4/C6tccp4kmaVd2HJsa5wFa5aehKOsFHuy+3CDkZ/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="KqW/IOdw";
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80C2B606A6B9
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 15:16:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80C2B606A6B9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KqW/IOdw
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4ed62c3bb67so1101890f8f.3
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 07:16:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797693371; x=1798298171; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z4LkK2I+OwjkOqE1npu1Pt1QIpCjT6JLY5kjhx1ayAU=;
        b=KqW/IOdwzKWZ9Ht/+qpl9J6ZD1l1XNSBD5ujB7ag2Y8Lst0wVKm/ltyUWwkDdHBtUe
         eRIFUnryrk0Z+gHHKfXJvoOVcruNHi88SnDCocqzUL45HhtgwVBhJhCBuxYfHmQqJDyR
         fDRDFr/IuZg4YyaCGiaO8/w9J7qgR3UespO2NUVw91KuvX2CLmPCe6tXpGHyISMmk3Cm
         RrveRiCwU1ln3Lf1LY3q1eyfULSw5N4E5sJ8Nm/CkGe2d/FwAaRYjbpVuYlNdbyO7XTV
         avodGGCTjwaiYiEdK8KsCxX/Srt3fptCSuPSKTj9/yOZOOEaHNoD9r6eilkT4oRAD0qJ
         qt2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797693371; x=1798298171;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z4LkK2I+OwjkOqE1npu1Pt1QIpCjT6JLY5kjhx1ayAU=;
        b=LtwnV+0rTrOV3N5VZmBqvQlVMYlpi3TzXo9i13xemdUx49TPyWSiLjqI44cq9W2ckL
         LXUP1s1qmabaxC2BB+UlRyj0gwhSSQgEXcXM/toIWe7bwgdicVIBGiL4uJJHV+wujzl5
         nkWOYW7RiDxCZudTdTp6VOPBT3kyYChckGYh46lZ3OT2yZZSX6ss8pqhLh5H8K+KQG8L
         33I2IJlbGhHBcqvXNDyMhdeoczX35Cnc3B4tHEO86lbtdLKpTcRsN3hnzhFCeYayDAj6
         irj47XG5AXmORQJfjA/27rbz+1Jmz6wJCPYGvqEiQ0RMxncaGRZNcWhMyP1KS2y/luEM
         7vBA==
X-Forwarded-Encrypted: i=1; AL+hErEiQvGWJQ9f05qjcU9l565gg3PL/Xm/6TDkLX1m+OipMzxA3rPmh4qbmOAXnl7Piiu1zbS3fxZma9jOtUM=@vger.kernel.org
X-Gm-Message-State: AB4q+uH2Csv0/SLWcQsI4ncpHioCw4yl89lc5H25hzfCwcakqZYDbIp+
	2KEHsGJBphYW+lqu81/oV8ZuyKfgcI9ZxKi7YzBFVJAwa+/9dNh1kPMnoGClKDsI
X-Gm-Gg: AZFdTZfK/hKw3AuH39Q7zgoAXGfA43afTQZ+mKilOfBxD0xjhJNm8+JBtIetkb9u6he
	MaVZbcOevMjpyPjrKg37YEFL1oLRehElEuYFbg/F6BvN+eHTjUG6hdgWErVLwevK5Of1My6mVEw
	/y//spjqDSJmB5dWy/6cFnoQQfGMamaGlMVRongLyt9nCJYGZWOOQs88AlpCndl5hn/mcxXhoeH
	QAGLZiTfmZJLqTPG2NueC1/y6fjK6CFO1vSfqZ5QdS2//hGydtY9Re3KUgXirvhTutXcngyZAe+
	BbQyU56rjMgfc5B06XZpmJI8uVZkLimC3fP7iXW25reelwsWYDHl3OCIohtsG+gUeHEsFrla86g
	YbOvmw7uTyFFygQCaMoy+lJi3RurOVGwQPzUz0Kf//fxk8PukDLTe5gEYI6OvnqhbpFV5MX6cZX
	t6ctTICkzIRi1w+ZH1MoNYSijXoE+BtZUcB2HRnDZB2fGD3T0SJuw/SBKBslKTwa0AZPG9GCROl
	1JVQzxZdqos8qbllZXdgtYahO/RojttkYn/zAmlRaitPQEUo3Rdk3Hz6KWghIi6pa7BJD351acL
	hzUEYfcsfHwskvcdiTApRHa/K9bnwdnkG9tYJMjZ0OHKttMZGsxyWhiZQ8GWhRdgW205Ygvf9oH
	qotcqFZSOw5N27Nhf5U2zuXwlvwhx+iRKp/yWEyih4qYf1Guzqv3Zj5XgDI0+Tda2XV3Ru3Y=
X-Received: by 2002:a05:6000:2008:b0:4ef:575d:e0c4 with SMTP id ffacd0b85a97d-4ef575de26cmr1687793f8f.12.1797693370739;
        Sat, 19 Dec 2026 07:16:10 -0800 (PST)
Received: from PC-Marco.local ([151.59.115.190])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1419c68sm5131759f8f.25.2026.12.19.07.16.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 07:16:10 -0800 (PST)
From: Marco Ziliani <rylos78@gmail.com>
Date: Sat, 19 Dec 2026 16:15:58 +0100
Subject: [PATCH v4 4/5] media: i2c: ov5693: Keep the Bayer order when
 flipping at full resolution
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
Message-Id: <20261219-ov5693-fixes-v4-4-3cca570bb90b@gmail.com>
References: <20261219-ov5693-fixes-v4-0-3cca570bb90b@gmail.com>
In-Reply-To: <20261219-ov5693-fixes-v4-0-3cca570bb90b@gmail.com>
To: Daniel Scally <dan.scally@ideasonboard.com>, 
 Sakari Ailus <sakari.ailus@linux.intel.com>, 
 Hans de Goede <johannes.goede@oss.qualcomm.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, Chris Simpson <chris@nilk.net>, 
 Tony Garcia <tony@loafecho.com>, Simon Kruse <simon0x+git@proton.me>, 
 "D. Manresa" <dmanresa@gmail.com>, linux-kernel@vger.kernel.org, 
 Marco Ziliani <rylos78@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797693363; l=5292;
 i=rylos78@gmail.com; s=20261027; h=from:subject:message-id;
 bh=MLKLB1R7uN0gAYOeqfRtqhNHvRZrx2TAvWIP6rF7nPI=;
 b=wzDZyeuZM6Cd5L+8ws2JOTdmR22EW/W8JwJd4sG7TQD2Fc/dJgV1Kd4z3XZphn2Yw/J5o5uZX
 v+23hi1h8yNAqD7an+VfzZRNZTICLv4/wl8y6GgPOku++G9q0Id4bX7
X-Developer-Key: i=rylos78@gmail.com; a=ed25519;
 pk=nXCfiK5yExPZCMp+lfKif3gdXkfjkUK2qk7bDW+ixMo=

In the full (unbinned) readout each of the horizontal and vertical
flips moves the Bayer phase by one column. With exactly one flip
enabled the CSI-2 receiver gets GBRG instead of the SBGGR10 the driver
reports, which gives a magenta and green image; with both enabled the
two shifts cancel out.

The crop start is only honoured in steps of two pixels, so compensate
by shifting the output window by one column when hflip XOR vflip, and
widen the crop by two columns, within the pixel array, so that the
window still fits. When the crop already reaches the right edge of the
array, move its start two columns to the left instead. Reprogram the
window when either flip changes. The binned readout is left unchanged.

Checked on a Surface Pro 5 (IPU3) with the front camera facing a screen
filled with pure red, then pure blue, comparing the means of the four
2x2 sub-planes of raw 2592x1944 frames. Without this change, one flip
gives red at (1,0) and blue at (0,1), i.e. GBRG, so the vertical flip
also moves the column phase rather than the row phase; with this
change, red is at (1,1) and blue at (0,0), i.e. BGGR, at all four
hflip/vflip settings. The same change in the linux-surface tree kept
the green pairs on the BGGR diagonal at all four settings on a Surface
Pro 7 (IPU4P) and a Surface Pro 9 (IPU6).

Fixes: 89aef879cb53 ("media: i2c: Add support for ov5693 sensor")
Link: https://github.com/linux-surface/kernel/pull/181
Tested-by: Chris Simpson <chris@nilk.net>
Tested-by: Tony Garcia <tony@loafecho.com>
Signed-off-by: Marco Ziliani <rylos78@gmail.com>
---
 drivers/media/i2c/ov5693.c | 74 ++++++++++++++++++++++++++++++++++++++--------
 1 file changed, 62 insertions(+), 12 deletions(-)

diff --git a/drivers/media/i2c/ov5693.c b/drivers/media/i2c/ov5693.c
index cf5acbe5e..0124bb20e 100644
--- a/drivers/media/i2c/ov5693.c
+++ b/drivers/media/i2c/ov5693.c
@@ -364,6 +364,60 @@ static const u8 ov5693_test_pattern_bits[] = {
 
 /* V4L2 Controls Functions */
 
+/*
+ * In the full (unbinned) readout each flip moves the Bayer phase by one
+ * column, so with exactly one of them enabled the CSI-2 receiver gets GBRG
+ * instead of the SBGGR10 the driver reports; with both enabled the two shifts
+ * cancel out. The crop start is only honoured in steps of two pixels, so
+ * compensate by shifting the output window by one column instead, and widen
+ * the crop so that the window still fits.
+ */
+static bool ov5693_bayer_shift(struct ov5693_device *ov5693)
+{
+	const struct ov5693_mode *mode = &ov5693->mode;
+	bool hflip, vflip;
+
+	if (mode->binning_x || mode->binning_y)
+		return false;
+
+	hflip = ov5693->ctrls.hflip && ov5693->ctrls.hflip->val;
+	vflip = ov5693->ctrls.vflip && ov5693->ctrls.vflip->val;
+
+	return hflip ^ vflip;
+}
+
+static int ov5693_window_x_configure(struct ov5693_device *ov5693)
+{
+	const struct ov5693_mode *mode = &ov5693->mode;
+	bool shift = ov5693_bayer_shift(ov5693);
+	u32 crop_start = mode->crop.left;
+	u32 crop_end = mode->crop.left + mode->crop.width;
+	int ret = 0;
+
+	/*
+	 * The shifted window needs one more column. Take it on the right if
+	 * the pixel array has room there, otherwise move the crop start two
+	 * columns to the left, which keeps the Bayer phase of the crop.
+	 */
+	if (shift) {
+		if (crop_end < OV5693_NATIVE_WIDTH - 1)
+			crop_end = min(crop_end + 2, OV5693_NATIVE_WIDTH - 1);
+		else if (crop_start >= 2)
+			crop_start -= 2;
+	}
+
+	/* Crop Start X */
+	cci_write(ov5693->regmap, OV5693_CROP_START_X_REG, crop_start, &ret);
+
+	/* Offset X */
+	cci_write(ov5693->regmap, OV5693_OFFSET_START_X_REG, shift, &ret);
+
+	/* Crop End X */
+	cci_write(ov5693->regmap, OV5693_CROP_END_X_REG, crop_end, &ret);
+
+	return ret;
+}
+
 static int ov5693_flip_vert_configure(struct ov5693_device *ov5693,
 				      bool enable)
 {
@@ -375,7 +429,7 @@ static int ov5693_flip_vert_configure(struct ov5693_device *ov5693,
 	if (ret)
 		return ret;
 
-	return 0;
+	return ov5693_window_x_configure(ov5693);
 }
 
 static int ov5693_flip_horz_configure(struct ov5693_device *ov5693,
@@ -389,7 +443,7 @@ static int ov5693_flip_horz_configure(struct ov5693_device *ov5693,
 	if (ret)
 		return ret;
 
-	return 0;
+	return ov5693_window_x_configure(ov5693);
 }
 
 static int ov5693_get_exposure(struct ov5693_device *ov5693, s32 *value)
@@ -563,20 +617,16 @@ static int ov5693_mode_configure(struct ov5693_device *ov5693)
 	const struct ov5693_mode *mode = &ov5693->mode;
 	int ret = 0;
 
-	/* Crop Start X */
-	cci_write(ov5693->regmap, OV5693_CROP_START_X_REG, mode->crop.left,
-		  &ret);
-
-	/* Offset X */
-	cci_write(ov5693->regmap, OV5693_OFFSET_START_X_REG, 0, &ret);
-
 	/* Output Size X */
 	cci_write(ov5693->regmap, OV5693_OUTPUT_SIZE_X_REG, mode->format.width,
 		  &ret);
 
-	/* Crop End X */
-	cci_write(ov5693->regmap, OV5693_CROP_END_X_REG,
-		  mode->crop.left + mode->crop.width, &ret);
+	/*
+	 * Crop Start X, Offset X and Crop End X follow the flips, see
+	 * ov5693_bayer_shift()
+	 */
+	if (!ret)
+		ret = ov5693_window_x_configure(ov5693);
 
 	/* Horizontal Total Size */
 	cci_write(ov5693->regmap, OV5693_TIMING_HTS_REG, OV5693_FIXED_PPL,

-- 
2.56.1

