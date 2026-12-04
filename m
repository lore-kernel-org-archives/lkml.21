Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796401936;
	b=Qr6Dx20swoNj3ib7ny7TCK51WY0RxvweJfUfUfZComUWklDoyocHXhpAND39mAn4teN/
	 ay1OvAdvGoVey1nTAsn7ssfsCg8dM3KB4ACyO7GGYSoDmCo/UvNleSv2abcDRziF9vVrb
	 Bqb2NnhXS1XGEbL9ehVNU8X+UrUOdrQw1r38G4Egh4yqvNRKD1q95HEl4HGqqaEkyd7kL
	 w8doSclMTBpPCjFeemmCgls5l5l1ADLxxrVzsJAGyMUBTVu0DytGONuJhwshrj8UoXjTU
	 GJvTRenyG9cQ3ic4htqC3Gzg/1OWjaI2lcH0tdyRAVz78iqOkzlWtfmiqGLWo4s8QkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796401936;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jJ8C3df2JTfTNz7E1/FEr5UMLSathUvA/ErlCkBzOOA=;
	b=2WwspEi2qKC0a0m8aUCe9ml8iRYrpLKnPZxse8+lU+Ki/+s+PdmcqBNH0QBKQV/mAMh6
	 toWwP7zFylh6NOYIh92MhNhb1xKjtJqg1vHKvtzZfM3O+cFf2Syni3k0lDc7ew6oyS8K0
	 J3zCkFxIUSnxtMdGZNHSmARmEtIW1kdgFV3xhA/ebvQXjfR3ADnx2E99wUJ9V2kdszj4S
	 UISwqGQCKBz+sz84x27NsChZHrz+2nDinhsInJU1Ahzns8ztpCMilEcaXGh+Jmr4vcGnq
	 YPwZ4F2vxM/NFipq7MUiSqKh3aiwk/t1eqS6yt5/JA2ntAUX2YjYI/Ol9B5cKlfeu4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K5Qvak6e;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ACDA606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 16:32:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5ACDA606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K5Qvak6e
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-3866a784546so1619843eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 08:32:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796401936; x=1797006736; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jJ8C3df2JTfTNz7E1/FEr5UMLSathUvA/ErlCkBzOOA=;
        b=K5Qvak6eM93tDIeerUhmR7mWMOelaatV4Enhm3Xt4WMX7Q8mJSfVHJPs/0it0d96jD
         fBeLp/mW+R3Vz+cuEIRsPZFcTSAm/a0xUYgGva5j4bZOPX7ySGhjXSdyXKkBLMQonqqF
         DAT4M8kRQvUsvrcH4BEU4PVb6UzL1qZWeROl6pXUn2NuDSHFctQ0xWF2un/OyvxFdtw3
         qjaQPToUo5+LM6yCeJv7hCKuklYm+ba9JF7+g44NCI+J1LQNrRJKrBavlO0pLK0/wIux
         pIVywpIFRHEZwWUP4OCFMPnFsXnhNHJ8bHrifQaQGPPN4G0izeOlnkarr/sGtB+chMEO
         hyrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796401936; x=1797006736;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jJ8C3df2JTfTNz7E1/FEr5UMLSathUvA/ErlCkBzOOA=;
        b=DMDNWDZq7fkCtMOcA4adEHP8KWUhhleX5RmDahXcosMQoyGhKYY0czrz/4tBLt+A9d
         rlT7oOft1naf1GxMAaYgmZB4FIe+RAK1Aq3k4D8jvkvl8Vm3QgzPeMNrVAbJsxWIuc/M
         3Ig+mylQAsN2xw79S36FrG5gCtZP2cDTmwae9gfys47H/NZpXxFuXBXh9QqTYi+6U3kn
         fiEQyAnlxrzsXHGaHiP+BmED8PwJ18Sy9515yQsSIL+6EVNvmqtMTjx+2U9TYzw07ZTX
         jhHylpCmGzXLom44Frmfz5TWn7tCXDK5PtuBHpvH+kEtpN/fbFm9vrLIRza7+Btac8pd
         IOiw==
X-Forwarded-Encrypted: i=1; AL+hErEvff27yq/IhdzKoGPc2/HC4JeFWeOYuRUanNb+Tuo33jabuLyIDvm+Vgz+2He+ikxeA4R/hRG/lt4yZFY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHwQfmMXaub3ups2oYCeBQ3EZnQrxlEOR1FUWzwhlkHIpzM8pzc
	Th7lYxq9BvJHcMJW4C9Y8XNIcEyUonT6ZndVGCRGHzZzY+UJ42wHn+4l
X-Gm-Gg: AZFdTZcbKhehWX+53EJsxH1zGPC/y/vdBZYsXjtCzQvVm/U+g6QFZPOu91Ph8/dwxek
	zoHMqnzRzEYmvAAfX3882y6RgVDUfWyw2agrP2QTRWcnlPqckX8mQoRGN4PiXejT0OAajtECBEW
	9N5Wo48gLQn4z/EGS5Jrz3iuvtPm5McKkqcopNRuDvLe4adI25/D3mGr7BaFO2oFG53e/XvO4lN
	RtJJ0KWokBm/dSi9eZK/OJHUKRT+4v+ibdXbGqJ3aB1eJWXgiuwuu9121CRvEVZTL+EOKr4txqM
	Q8uD5n9HHyy1Fc6ZVAb2l+LqMHvfA4sb3680ytrncDX7itIuzmNuHpY074jWXM0558BidPLjk/L
	8zXmliACn6GeOYMppvUjCK++D3hNqSGQB+l+z1NzCfwJW/TJuLybV1HQhVuQmeEmyAHmg5mOtuI
	1Ln+VUg2G7rKI8vZ4uFXegIUwWP9xStutp+TV5N2RC2S/hOPKHfykAR8lQdroyLRFSMxnQFE/wM
	8PgOXAXP3PSVUIX6NKEH/uLJSMhYvJf5iI2lwLbQRViNPKpZ/s6Gi4xqm+dokH35WY5bHQ5IR47
	ZMm8lzFrC7ss9F3IA9avOu7rEGL23YvAxbP/pjglzIfIisl9nKNClUr9tlER302WHzEG3hERGMl
	enQB3UuEJSJzBQEYtwNK90ozBjvNl69iY4H4M5zSbinMK1ILhMYlJs+XK/zJJ+4ZfrQbLMm8OUs
	cpMT2VV9DHAcxEZIqjTYokzqzB1tSZdfRdAY58hd0uVA==
X-Received: by 2002:a05:693c:41c5:20b0:387:5159:e7c6 with SMTP id 5a478bee46e88-38751e5604emr2160921eec.0.1796401935399;
        Fri, 04 Dec 2026 08:32:15 -0800 (PST)
Received: from kapoor.iiserb.ac.in ([203.18.51.239])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5e7dsm10070507eec.19.2026.12.04.08.32.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 08:32:14 -0800 (PST)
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
Subject: [PATCH 1/3] iio: proximity: sx9310: reject fractional event values
Date: Fri,  4 Dec 2026 22:01:56 +0530
Message-ID: <20261204163201.924347-2-kapoorarnav43@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204163201.924347-1-kapoorarnav43@gmail.com>
References: <20261204163201.924347-1-kapoorarnav43@gmail.com>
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

sx9310_write_event_val() ignores val2. The threshold, period and hysteresis
are all integers and are read back as IIO_VAL_INT, but the core parses
writes as IIO_VAL_INT_PLUS_MICRO, so a write like 1.5 is silently stored
as 1 and -0.999999 is taken as 0.

Return -EINVAL when val2 is not zero.

Suggested-by: Jonathan Cameron <jic23@kernel.org>
Fixes: ad2b473e2ba3 ("iio: sx9310: Support setting proximity thresholds")
Signed-off-by: Arnav Kapoor <kapoorarnav43@gmail.com>
---
 drivers/iio/proximity/sx9310.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/iio/proximity/sx9310.c b/drivers/iio/proximity/sx9310.c
index 0f7e46ec40a5..57a764075eb6 100644
--- a/drivers/iio/proximity/sx9310.c
+++ b/drivers/iio/proximity/sx9310.c
@@ -621,6 +621,10 @@ static int sx9310_write_event_val(struct iio_dev *indio_dev,
 	if (chan->type != IIO_PROXIMITY)
 		return -EINVAL;
 
+	/* All event values are integers */
+	if (val2)
+		return -EINVAL;
+
 	switch (info) {
 	case IIO_EV_INFO_VALUE:
 		return sx9310_write_thresh(data, chan, val);
-- 
2.53.0

