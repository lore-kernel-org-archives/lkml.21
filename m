Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796401362;
	b=dhGgLIGUgzl+pDOZeOgoRv6+jby9nZPcc7X/6B+K8S88VgUil7Q2yWWMsTwQOcZZIV4T
	 +BiUQhjiLXGcGuA5vpJlcCh5FaHXoQABdLxaxinA6gTPstzwppruz4X9DJye2dkgNt7EQ
	 ezMOj5sYatx99Lr2RlHiGJ/1//DwQo8SD4o0E/6515tp609ElEPqk+y6XcIW5LtaUCt+X
	 J7+W6HSHwaA61DeCClODPKRD3kfNcpm9xOKRNGuL6MxrmYX9hs9p9xPXjm+Ys4ZYZDWOs
	 Tcqn6hjKNLfteGDIvO/RmZbEs6PRKZx3r0goAIKQwL/PqVIcLwTgzRDHRNxpOPS7Y4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796401362;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AhETqAy2XUV624v2uYTcVSsHVdyYQ/4qrBgHkFl1HuY=;
	b=x9RI3xRsyJ/x2VvQ7IScqvHhwbb57CBxGKuddmgWdFM7tYRQC/mqoIct933Ap4OPogrg
	 dlmrduZuytehZjgNYm0OvjTR2dLO7GzGmzb7F+Tk2NLAOSFKGsS/Ew/wumy5kuAE1TZ3o
	 pYRHeLFw+poufRoUInRzc2LOfOkV9bj7jQs2ojqxAyl4eCjkJvM+7u9dKjYehBPS4zy1F
	 J7IQyRDjf3O+xb5xXt3x88Rh2dRSR+RXbqW5PVnq6jfQ9pG9lJMZDhG0caRtcsy4+qHwb
	 1TprNSMeok45ga+D9qLq0O6QYHhFIFR1ob6rmpFRENjrB/xCsa6ulqVOEynvNr+UHmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WfuD6iJb;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 231DD606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 16:22:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 231DD606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WfuD6iJb
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-387486ad5abso1647186eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 08:22:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796401361; x=1797006161; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AhETqAy2XUV624v2uYTcVSsHVdyYQ/4qrBgHkFl1HuY=;
        b=WfuD6iJbQKv45cEKEmRWEeCqufAeJ+nsgXED8fNtsYXZeSYWjKnG3Pva7FwkCZq3Xw
         y44cRD7vkscLXvlpP4/J1yxlnmw2+9DWGMGyqtEc3Nexz7AqLzlSCM0rEUeUpIfIwJsF
         Sjeov7jL0ej3syTsn3FilTOTwN2oC7cpyzvIwyngTTGvYNe8fCnt+uooPdsLyvrh0YNr
         Ovtu7flGH+t9UIKKzpIjS8uyE3QoE//9N5PXGyIzNNlnyAESMDaLDUZ/KDC2cQcr4EkR
         LIFYElqO//+1Bxk0ZvDVdv1jVDngAEPUOvdFdwCR1gXoeh/pb7AyCIt+oNp6EfG+CVYQ
         zysg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796401361; x=1797006161;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AhETqAy2XUV624v2uYTcVSsHVdyYQ/4qrBgHkFl1HuY=;
        b=gA/0wEs19A9cgWCmKTnbgwPkh6zCq0jhJpsYaoPLk5x7ulce7X8ABgsWlmnnoJGl9V
         K9uP+9qCBZ+Vo3n2h/dZcD+Hgk4goR9/pqWRjjuDFXwuY6P2S9eDrMT8NWiWJ9um6HQz
         9oNnQSQYfhgjzvPtdXNQfZ39z8gaaqv1USLnhQg+IupSn2SnWUlN4FHrKldmFcYMp6Yk
         sKlh7MvfQyh98myJJnNE9nMFVcqp8YG0o+sY+MbraUglM9PHsQfEXGxFmOjN6zQLRgys
         V40gcXalRnCMVMUXaDze9EzpyKp297/1CvGcMSdLwwfvQ6xJiNBhqqqufdsG0uH6LBBM
         Kd+A==
X-Forwarded-Encrypted: i=1; AL+hErFJNJM0r06B8WD+bTFSS5haVMJJGlqgdSdrLWj6zpB66JLOh8y/dFpc/NvzRLmFJ9Qy6qQkUMB0B0DyYUo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEwILf/SqMGAsR/dU2D6hM9Ng5RgSpFA3rZoThQInAVnfg5lAoW
	ji67B+caSykutnYurQZnjJnKiiCOzlrEjHXVwc6Q2sX0Hww9CpeUrgZi
X-Gm-Gg: AZFdTZc/X2BVbLsFdv+kBWjWg+xrkXewVgmnYMHsuOakQRPSUBitq/owuzk0MISAQFC
	YmpHK7n9HrOnMc9AwFpqvomDR/zxlWeFhMMD/rvxe9GqFY99atFV8liO3hAZsNiAyy2prmmGA6b
	TR8obWNeazlo6i6rr8LGrGbwNxEN8HJFQtqhdKjOdMErtblVa8Qt5X5AJFkRNgTSE4u1F854+eE
	7ePsdhcepDhniW8+mFW6C0K01sX7uBSmYOfpz9IOGSZ2ODSN3COITSQVRAG9NIzwuhWbOjzKjbl
	OLS36P+Ph80uClya5/r+6Y5Uq7SDgal8SVNoEO7W+e7LLnCP3mxfVrTrDEnYSwE2WH9ErPUZYYP
	JYjC+RWIjBmImn9r8gFEhTG8g3D2/6B6LzahjVhj2Q+58V5/F55jp8DM7T9IwUuldVfdxlEN+j1
	fkAYfXDf2r+mln8ZGdtld4/atbj4/RHHwxWXShx/1OAG4PvrZhbZd7SSn0lVX3HUAaCUuCl/2GN
	zDRIOhXqahZF/Ss/mmb8YWfu0JYcXyOkQp14LWzdDE4Z6m69rlZt4V6huujniKVwo2YBJLlrId5
	8AGZY9+ZMONO2Q0XWTL6xiZbHT3l8gvqfGq0Wrmoh9oCfOXgd95fQ4X2jRdUFrEPtPQJq1VVSWA
	aUjvajV3r2ExjCRAFexpGfuVtQ5haVd+5ldy7vKdnQJkbR71zXxRUzE/86TO1uC9hauPQYzSVdn
	qRBRSF2V4IywbvrEDNnMjBNRS+vkNY/DDtv73fjmoYJA==
X-Received: by 2002:a05:7300:f281:b0:385:4c54:3c8c with SMTP id 5a478bee46e88-38751fe26f1mr2092599eec.1.1796401361045;
        Fri, 04 Dec 2026 08:22:41 -0800 (PST)
Received: from kapoor.iiserb.ac.in ([203.18.51.239])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521c17a3sm11834807eec.11.2026.12.04.08.22.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 08:22:40 -0800 (PST)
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
Subject: [PATCH v4 2/6] iio: proximity: sx9324: fix proximity threshold writes
Date: Fri,  4 Dec 2026 21:52:15 +0530
Message-ID: <20261204162221.923093-3-kapoorarnav43@gmail.com>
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

sx9324_read_thresh() reports a PROX_THRESH register value r as r for
r <= 1 and as r * r / 2 otherwise, and the division rounds down for
odd r. sx9324_write_thresh() inverts that with int_sqrt(2 * val), which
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

Fixes: 4c18a890dff8 ("iio:proximity:sx9324: Add SX9324 support")
Signed-off-by: Arnav Kapoor <kapoorarnav43@gmail.com>
---
 drivers/iio/proximity/sx9324.c | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/drivers/iio/proximity/sx9324.c b/drivers/iio/proximity/sx9324.c
index 762c327063f9..3f2f15d237e9 100644
--- a/drivers/iio/proximity/sx9324.c
+++ b/drivers/iio/proximity/sx9324.c
@@ -622,16 +622,22 @@ static int sx9324_read_event_val(struct iio_dev *indio_dev,
 static int sx9324_write_thresh(struct sx_common_data *data,
 			       const struct iio_chan_spec *chan, int _val)
 {
-	unsigned int reg, val = _val;
+	unsigned int reg, val;
 
-	reg = SX9324_REG_PROX_CTRL6 + chan->channel / 2;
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
 
+	reg = SX9324_REG_PROX_CTRL6 + chan->channel / 2;
+
 	guard(mutex)(&data->mutex);
 
 	return regmap_write(data->regmap, reg, val);
-- 
2.53.0

