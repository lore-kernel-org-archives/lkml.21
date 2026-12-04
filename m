Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796401379;
	b=oFUKeEiw1QcyyVAkW0n9lmGlSD1u3kLeDT2E3xw/Z7czHHjjvujGWZx0+ZnCFPAy4ptZ
	 sk1KYBUJiVcRBDcg3bDbem57CogK5OxeGEoO1ttLT0NOJSK7AQGtEv90BLb3BADk1nUpj
	 Wd7UMCuEnLTfT13ktycA7tLtYBpEDzBac301Ks/RrihpV56s+pWfu6vkIio7c1pAFcGu/
	 cXl9p+U7KDL/cCHoCQAaioMaFRl9HoslKXV8xYZhVKjsJWQ5zwWkEvxmvXI6M6cHLz9LK
	 7+OdhqdFRDOXcJFs6ESZFlP5AYjQ+D9OCtH9eVPyvHHJvWaoH28SuzskTWn0Qx9OVrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796401379;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MTSmontHoMEDf+rFCxiuooSmXMOM+no8XU4QhkTCPMc=;
	b=dYirhRe5pgxV5j9aIZrlfZH5WFjar2fTj7jX9K0AMsX9uCXIfXFfmAftSUhU4uybJvDF
	 YvnaAnNX8KLOLXtseOgZQtbAKXJbCO+kN5rE3SxNpf3ze/26F30KWaGW+O1Fq6gn10YKW
	 ElxKhlgSDoiejm1OKuUmB7Z5k73uPJPbLwXb4HWRoE+W3ZT7Rtx9rXI1mV9//2wCK/ncX
	 ebj2qG7+CP1yiE/I+DjgMyzj6u0jSr6EjqRS78/n078brIG+zSes6aDikn0Bz+Y5OMIyB
	 crc1oSNnDXaqYpkTXvOIQmbwXWTlI/JxQq8ANL9GMugxpTN/hd99GUFESyfyu5AcxzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VgjIwjcK;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C156606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 16:22:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C156606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VgjIwjcK
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5d60183f9so1289139c88.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 08:22:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796401377; x=1797006177; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MTSmontHoMEDf+rFCxiuooSmXMOM+no8XU4QhkTCPMc=;
        b=VgjIwjcKJc+tNXfh9lFgPm06di/96+V4RjXvQKQWX35J/o1YevN3PlX5nLrZU1yDqx
         HUuGKvgcGieCcksgSeD3Eprl7cdkXI5mcYjMeOXW8hnKLR60VRvrrLhmoBCWq7sOP+Nt
         XfdggKExsl4DTSThY2Q03QyNfTz1tIb8e0Hl54W6tCdXyx1D5IvwqTJ1+22PIvcHuIk6
         70P2FlRltZcVF3AVd0Z8KQfWLxSfQ7OCMag/EeMfqjsXUy2yzAi1pTzrJu66Xr+1a3w+
         pRHeoIolVz7RGs2PVW31zM91zAHHI79xRriWyGFcDACZFUvX5UGSDUpPf2LzmyujaOzq
         wI/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796401377; x=1797006177;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MTSmontHoMEDf+rFCxiuooSmXMOM+no8XU4QhkTCPMc=;
        b=Csh5kF2j4spbmWk6Q2mnqw3lb4w5bApQZg+mqTtWX2MNTgvxWByCAtxHoU9bhLX+lZ
         frQSwE/WNGBMTxfw5TT7ta9y+qVpz76ZqpHllWhc4KAUgx1TpxcAJDWrXGP1lQAvoiwQ
         TrCrkwFHkhze5pmBRAwsSGB9xLyjHM3gvPkjvSzIBkF0reyTOpUpa/gHDcWdr8Insv9L
         KjLSJwpFoZZWBB1CxuPkLtCL1hwwxlaGd5FCGopszL+arOpbbm5DhrP4Frv3H4mFLD8S
         FrHAgR4EOeH7LPWIyLSm6P6KQiqZGJodAeojO/gONI5brXQCJc+96o80QB420oo3CRDj
         87zg==
X-Forwarded-Encrypted: i=1; AL+hErFJQJ8xxuPjEh0DTs2O5ezdCqanCd38JMzSLqXGZw/lcWi9MQYOb/8KaBH1lFczulZhY5s15wbH36UySD4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEk+EgyO2U+NGtBAPV+hHAy96C+PcWTYSQdOSWKNmjNidWo1ZuF
	NqZ14/EKvNVIkR4OcTnBzPiJq4jykgMT9q2qjnzSXT2H6H/MsZ1s78xv
X-Gm-Gg: AZFdTZeIpAlsVW7o3c9b2hUA6MG+6BN1Ncnk+Wn+PaSwIy/gGfqerAcIljGEnlwB2z1
	jvoJmurndQYNBm5Fj1HHDZyzg7oGdKor35PE2KNzly5RoXuPJLUrR5hsSEkihbarvtRa2cTBrd1
	HOLT25dYulRWvgBtjim1aAgsZxPYeEUiMPQvEQKw1nldQvPVMRpfICPM1CE7kQHhhVhj7DCskaS
	wmD8B7HF145pTVCOOWY880qi1ahc4it20y2nSXzobNwE6fO1NsAS/LbX54cevCiAXToeu5YjEQA
	FOwocWvIacdUvcetb2VXlOnuJn3gkQbgVHfOJkb6l23hga5M0cQkvc36RbPsebVjZ+zr2xYX8RF
	qDJAMV6aycppFs+EjtX6Xab3Ebn3fp7FFx45JHfv6hbyKsUW+/0MaXwCtOtbpTbIEB9KuLVYI5p
	7LapfqhhTmgW2lVyTL2cVi0KCAfdYBSjIPKJ/2pm2nRZUfGBUy3S06ywpth6aKtQ9eUTWuT4/2F
	y4rdkycQrc7pf0SlYy+gyY7r9qByRGVgi3oU6LBW1SkvMoMNV3bhmnMxIaYBm8kRxJBHv8u+MS3
	KdrDD9MY67q0LurWKxQ+ixg2p3JEuamKo8O0Tf+um1vacFz5DcMHyCF8na5VLqEQsrfO9mmnS8g
	nz6gBfZb0jFZDd2c/OSS+EORjyoo/qScS8IF3E9IE/EooG5IckO1Fl+LktYolToo1vIPK5xRdJv
	72hyfdeUP1tmbN8yI+0VgGy7VmkoCcll5HQQxiFdmA4Q==
X-Received: by 2002:a05:693c:41c5:20b0:387:5159:e7c6 with SMTP id 5a478bee46e88-38751e5604emr2143175eec.0.1796401377193;
        Fri, 04 Dec 2026 08:22:57 -0800 (PST)
Received: from kapoor.iiserb.ac.in ([203.18.51.239])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521c17a3sm11834807eec.11.2026.12.04.08.22.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 08:22:56 -0800 (PST)
From: Arnav Kapoor <kapoorarnav43@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Gwendal Grignou <gwendal@chromium.org>,
	Stephen Boyd <swboyd@chromium.org>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Arnav Kapoor <kapoorarnav43@gmail.com>
Subject: [PATCH v4 5/6] iio: proximity: sx9360: fix proximity threshold writes
Date: Fri,  4 Dec 2026 21:52:18 +0530
Message-ID: <20261204162221.923093-6-kapoorarnav43@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204162221.923093-1-kapoorarnav43@gmail.com>
References: <20261204162221.923093-1-kapoorarnav43@gmail.com>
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

sx9360_read_thresh() reports a PROX_THRESH register value r as r for
r <= 1 and as r * r / 2 otherwise, and the division rounds down for
odd r. sx9360_write_thresh() inverts that with int_sqrt(2 * val), which
is one register value too low when 2 * val == r * r - 1, so writing
back the threshold read from an odd register value lowers it by one:
setting the threshold to the value it already has changes it, for 127
of the 256 register values (3, 5, 7, ...).

Use int_sqrt(2 * val + 1), which gives the largest register value whose
threshold does not exceed val: for r > 1, in integer arithmetic,
r * r / 2 <= val is the same as r * r <= 2 * val + 1. The result only
differs from int_sqrt(2 * val) on those edges. Checked for every val
from 0 to 65535.

Also reject negative values. They are converted to unsigned int, and
2 * val wraps at 32 bits on both 32-bit and 64-bit architectures, so
e.g. INT_MIN is written as 0 and values just above INT_MIN as small
thresholds instead of being rejected.

Fixes: 1cdb4c47f7f5 ("iio:proximity:sx9360: Add sx9360 support")
Signed-off-by: Arnav Kapoor <kapoorarnav43@gmail.com>
---
 drivers/iio/proximity/sx9360.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/drivers/iio/proximity/sx9360.c b/drivers/iio/proximity/sx9360.c
index 1fe34b52896a..9c2dfe5fec0f 100644
--- a/drivers/iio/proximity/sx9360.c
+++ b/drivers/iio/proximity/sx9360.c
@@ -522,10 +522,16 @@ static int sx9360_read_event_val(struct iio_dev *indio_dev,
 
 static int sx9360_write_thresh(struct sx_common_data *data, int _val)
 {
-	unsigned int val = _val;
+	unsigned int val;
+
+	if (_val < 0)
+		return -EINVAL;
+
+	val = _val;
 
-	if (val >= 1)
-		val = int_sqrt(2 * val);
+	/* Inverse of read_thresh(), so that writing back a read value is a no-op */
+	if (val > 1)
+		val = int_sqrt(2 * val + 1);
 
 	if (val > 0xff)
 		return -EINVAL;
-- 
2.53.0

