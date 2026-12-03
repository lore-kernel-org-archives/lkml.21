Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796317022;
	b=Fk8NJY/hLRT4y8zPiOHMdnJ0dwOPQfbW9zylIfr9T577WX7VJC8N6QzqbG26+a/tXoa7
	 bwb/8uEOtBzll+EOLtZNTS7cU9bttgeuinX6IQzRX3w/GOOQ8PHQItraqkuKTM637Py9c
	 AOPZn2Wsa2WQdPwgp4cpISdPIQ4ObawP+YPXeLdRpeEPvKv5M94at9PfwCJ8K2CEHYzcR
	 gMLfvNwL/tAvnBpg+mUrahNco/mpExypj0zBA9KMjNxfHZdDPD7xlzLDu94RAiEhFxnBG
	 YfwzEfBPYcPKtITnZwI08C0E1+hjwXfGCGpDAQ9WujmNY6dGlo/SgivNJUHvuIZcF5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796317022;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Rixv3Y5x6DEIItJ2NkL8kKJrTv4zraD+ZduXZ4/lWho=;
	b=KbTdWmQJWOHRSVIzlYobUvDJQW1lasbxY3Iy4dvrr+La/hzgD+1ZtKIVnD9f6ADoalkP
	 YHwEC94XCYYIAIZJdozENQhgAwogvnhGAbmkaaXTAmVGV1PA2x3rjOPjACH/R3l3PdeO3
	 Ol6kQv9Y3CvnpjU06Vus3jE0WZ6xE/S/eMm/bYIdLWFFd/f/yxMUGDEepBcLSA1vGqutW
	 Ev0vUzt/PRRNeoVg95i8/Zk2c878w4TrM758onTB7kplxaCSg0cQM4NKkaGoHK50EKY4S
	 vV9Rn6JPkuAApBXz/ufjOxy1iPvVhYQUFK4HAhfxwboy3xvt/T6kHs4qs9jojdQiHPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=teslabs.com;
	spf=fail smtp.mailfrom=teslabs.com;
	dkim=pass header.d=teslabs-com.20260707.gappssmtp.com header.i=@teslabs-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=qjYoqBaz;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB979606A6A0
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 16:57:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB979606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=teslabs.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=teslabs.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=teslabs-com.20260707.gappssmtp.com header.i=@teslabs-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=qjYoqBaz
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-48e20ed3b9dso60375f8f.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 08:57:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=teslabs-com.20260707.gappssmtp.com; s=20260707; t=1796317020; x=1796921820; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rixv3Y5x6DEIItJ2NkL8kKJrTv4zraD+ZduXZ4/lWho=;
        b=qjYoqBazVr/2rpJw6+GeBsV7Ytd2Ir/QSam0trRhWX7Lmqw4TjUX1adCaZuFBkbhkY
         jTJm1Lx4OhzviZifLknOL3pHtxm26OoAEjyTHmQSpMFm3mGRjbxAHK+jJYjkvUuLIsOP
         FWSagUwms6mDdri8iEcUShY5k0PwCt6Myv2f1aF/x6xq6Uj5AdZOlDDRTDVMQ2E2HsyF
         Ewi8BLeTqj3zitad0dcnCWJN4vo8N3BnjFpRIqOGgysP0xp2IxVHxfh75f5ZDqhpWQBr
         K0bhSRfZpVMq2Z9bSyKYI/CydKrzVLdqKcRlbOB5ITbtm4fRmzQGkRYnCZ2Y0N5MP5o8
         EDyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796317020; x=1796921820;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Rixv3Y5x6DEIItJ2NkL8kKJrTv4zraD+ZduXZ4/lWho=;
        b=nUDl95h5By1vgZ53tn5d1Y0koRezSVOrL+C6aXPHSUaxrKRK9U4q+OL1bUPmv7i8B/
         ZPaA+wWIIdm42tiwgDVuC8RDvUWhlUeENChKVm37ATLdE9TlvvJro6VCHrcCgvFQnd24
         G+RaGhsgHcnORJv0vFd992R8RGAnaBdK4IwECakZMhpliGtALT2aRe1JuMu7WjijVxMY
         OTtk1epJCbMvqAR+hh3pcfpW2NN77cvqKO00QnZ79vBg2NTmp95nqJ8HWMQwjqv+V9AE
         q7IjMhDh1MsDqH5N3KjVyofblsaiBXlmKcW133FPZMv8TlqAQK1manlJPj4REaE8zY+g
         5v5Q==
X-Forwarded-Encrypted: i=1; AL+hErGr7GHd8SbwUm5FvfzHDvokcfdG3X1LjvISgRSMqsg2HHzCt2965M3DDHy8TKUdaZ+1Dipk3vA0DG9UrRw=@vger.kernel.org
X-Gm-Message-State: APuU4Z86v4ws5MNfzBU4Rhwm/qpsjvTkb6O53NBGC5wF5txh4zdEty8O
	+Lvj4M+6F0hQH6tG2bBfrdCYmnUIQ6qgkuUrS6pl1G8QzOUExS3CaHx4C8o3qs0spNg=
X-Gm-Gg: AZFdTZc+aI2QF1O965yo4ZAYf0YTqBvoVNgFPb5zpJCSsfqregHOfO8WQqt5YOdGMIS
	QpfajF6a/rXOKxJqrVwyaTxpv9jrzMVmhep/4exSSdprsg1jUG8GLZMYcPQ/WmAPEtP+kyTN9ba
	EcvGo4gCQSpFGWVx/Dq5hjU4pqwiZXuQ/CZxiFjn7Z3Qn/rTOG/LOuiEsXBSPX6EyEdYFlg3cHc
	XbLylh8dK5kRjT3Tu3wxF3fU0Y90ZNJI51igtnKnXvBh10VdvKkurtcIny4XtIXRmY9KMKZ6fU0
	mBTRBvrRtMvUyE4EZkwF1UvUZjG+LkSjAVTGlBMjhN/nnjltieifza19XEymDxDpcE7cDO92yo+
	+fihmneYiPotJtkmsd7Pkwcl0RqlPiIDkj+jAC8EKNif3nab9Op6YLOO0LmLkZ1TYb490PqwV1H
	Ut7zV9mH+WQ+4Q/VYt3DprYqymltlQXXis1JlO6xcVRMses607fJkepIvZWJyv91lWdQ53X3HHr
	g2rkyWwqeftExcwwEoq0E6y4n3qdVlElyr23MJikrIwN+JyP5wttWVKToiduF6Q2oM1D8hBzMe4
	NDLhD/iTowdzGYzvTOKQonuEZAMej4mAujbMr3L9jz1CaHkSR9jLJoZa6u+GDmHs/U0KPT4NT/z
	lfhSg4Kp9Y8o=
X-Received: by 2002:a05:600c:1993:b0:4bb:8711:fcb9 with SMTP id 5b1f17b1804b1-4bb88941bcemr833612665e9.33.1796317020559;
        Thu, 03 Dec 2026 08:57:00 -0800 (PST)
Received: from localhost.localdomain ([139.47.121.129])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbdff50723sm135425405e9.0.2026.12.03.08.56.59
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 08:57:00 -0800 (PST)
From: Gerard Marull-Paretas <gerard@teslabs.com>
To: jic23@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	Frank.li@nxp.com,
	andriy.shevchenko@intel.com,
	linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v6 4/4] iio: magnetometer: mmc5633: Add mount matrix support
Date: Thu,  3 Dec 2026 17:56:54 +0100
Message-ID: <20261203165654.54866-5-gerard@teslabs.com>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <20261203165654.54866-1-gerard@teslabs.com>
References: <20261203165654.54866-1-gerard@teslabs.com>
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

Read the mount matrix from the firmware and expose it, so that user
space can account for how the sensor is oriented on the board.

Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
Signed-off-by: Gerard Marull-Paretas <gerard@teslabs.com>
---
 drivers/iio/magnetometer/mmc5633.c | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/drivers/iio/magnetometer/mmc5633.c b/drivers/iio/magnetometer/mmc5633.c
index 08bebc8eb5f6..26c99db1a13a 100644
--- a/drivers/iio/magnetometer/mmc5633.c
+++ b/drivers/iio/magnetometer/mmc5633.c
@@ -95,6 +95,7 @@ struct mmc5633_data {
 	struct regmap *regmap;
 	struct i3c_device *i3cdev;
 	struct mutex mutex; /* protect to finish one whole measurement */
+	struct iio_mount_matrix orientation;
 };
 
 static int mmc5633_samp_freq[][2] = {
@@ -104,6 +105,20 @@ static int mmc5633_samp_freq[][2] = {
 	{ 6, 600000 },
 };
 
+static const struct iio_mount_matrix *
+mmc5633_get_mount_matrix(const struct iio_dev *indio_dev,
+			 const struct iio_chan_spec *chan)
+{
+	struct mmc5633_data *data = iio_priv(indio_dev);
+
+	return &data->orientation;
+}
+
+static const struct iio_chan_spec_ext_info mmc5633_ext_info[] = {
+	IIO_MOUNT_MATRIX(IIO_SHARED_BY_DIR, mmc5633_get_mount_matrix),
+	{ }
+};
+
 #define MMC5633_CHANNEL(_axis) { \
 	.type = IIO_MAGN, \
 	.modified = 1, \
@@ -112,6 +127,7 @@ static int mmc5633_samp_freq[][2] = {
 	.info_mask_separate = BIT(IIO_CHAN_INFO_RAW), \
 	.info_mask_shared_by_type = BIT(IIO_CHAN_INFO_SAMP_FREQ) | \
 				    BIT(IIO_CHAN_INFO_SCALE), \
+	.ext_info = mmc5633_ext_info, \
 }
 
 static const struct iio_chan_spec mmc5633_channels[] = {
@@ -482,6 +498,10 @@ static int mmc5633_common_probe(struct regmap *regmap, char *name,
 	if (ret)
 		return ret;
 
+	ret = iio_read_mount_matrix(dev, &data->orientation);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to read mount matrix\n");
+
 	ret = devm_regulator_get_enable(dev, "vdd");
 	if (ret)
 		return dev_err_probe(dev, ret, "Failed to enable VDD regulator\n");
-- 
2.45.2

