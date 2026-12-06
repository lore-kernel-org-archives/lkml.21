Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796573250;
	b=ILFZ430oGfsIE5Ex3+L96GeNh12BSriv16pSxonwRHqhC6Kih91MNwH9lIgVPr8xxpXi
	 L+KU3j/6A53TjoCUrYeG3gz1m+laCstEas7w77fRQG1SMB9uCU9o0F+lB6mMJGlCOAZtO
	 3dDDDKo6ndxSUB/Oka7EPWdcYIyH313fB5H/xc82JldEpZm0Toln5dNOJcPdGPppNgd7D
	 MhWqXHOSipywG7H4sqipUHTPwF5oB4bXjWbvwParsMnjDniKPeQzqy7l0bdCqcO9BBLyf
	 4kMOfpJiB6bjDbL9g65sQInHNwT9Z1myjJxATu0eeLS9rcjFoTm4NYQlzQKPtRSYn0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796573250;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/MCCvONs+jSpj1F+++UCQaFRSNxrfGNWCgm2e74grzM=;
	b=CZ8Q4FMUfhWhcHarkpspbltiWpK6bTt6mQlcoV7TYJc2P6kArLztO1g1zsfiQ2ldT1cr
	 J7v3kuEvwHs0V1TWxAkVShxGMVPuD4Fcr/ls4yfHcPz+TKImrP32c/JGlnCKaELzBsQX1
	 W7LXsfs++yTmhjJycayo7PSWY181KNjBHNZypoxeoC9Z/1tUpT/QdYmtk5xqJzrEXzFmQ
	 8E7txkqVfuE0whP64+qBXBu2VxSmkH/RroNi6EHLuSAf80Bip/agggKhxVBDXeZd9mzUQ
	 FgJqkbeVj/y9e3gAu2Q3v3ZMfXr/i+C9suNumESpINuthcKlLyyFtzgeVx4gnAU19kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LtIak7dW;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68B3F606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 16:07:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68B3F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LtIak7dW
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b5adf7eacdso1578571c88.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 08:07:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796573249; x=1797178049; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/MCCvONs+jSpj1F+++UCQaFRSNxrfGNWCgm2e74grzM=;
        b=LtIak7dW6EOH9XwqTi+OxDe770OWByjKZWsEv5yhf3Gv5pUFWpz50rdwTlQHbo8XQj
         chaRvIuiHfNbj1+mcdlUcAnm5Jfv0WK0DZzOXhU/zOika3S47El+nUm1IcWcunKPub8G
         aijAa/zsj6VFaCHWfFWY+ljI0ZGYnHbz+nVoTraGZUgYV+a3lcfzf1JE4YniJRSBC4LT
         luC1SLf2hM6ULktB+kLvhck05LjZQBWH2ozuisc73y4SlJD2vp4OrviXSE/kCNULTe7F
         SzKlSByKAXkKIzKxJ3nufPcjvkNYcMFCYMKRzZeu4GgSf0oWmqtJbCt9NobRRUeN5MXU
         nldQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796573249; x=1797178049;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/MCCvONs+jSpj1F+++UCQaFRSNxrfGNWCgm2e74grzM=;
        b=F59PLRX1vfMLCuWFG5YpQpjKiRQY2UiJREwiX+Lx1LDgFvTmwihkRC09NhBGOC5GXx
         MYkXZZH1Y9gAO3ALf+S1/88Pp6ptf6euFBdn2/R7NEUPgYT2KKMn8CIqzE1IysxBRCjJ
         XQsTViHLX7y4I7S14iKR7QsdmENiNY5nb9bR8ZoPNtpb46dscbHXZthjdyCnlFuT1NYY
         rM5wjvS2eoYOybth65pVed+osav8mW5HtFpGCu41L1bqV/8R+d67yG+8uXabjfILWki7
         gpXybMleACmrq+ku8VIUJwbEMP5L5q0ER53R6gncbahJ+FBUWv/TVrVag3WFNJ8uPBmT
         JfcQ==
X-Forwarded-Encrypted: i=1; AL+hErHA/oGV0tkDcKHr0dO67cI3dyaWJ9ykLsBVU3wChXqlHgVuakQsAHgr2sA4pV7j/BHGmTRW4BMt49SEev0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/PZiZI0p6vu56Y+pLfsFkehMNbgJx3OHiBtt9ra82xJexxmvIR
	qzjfN/eTg7nA9VSlm5xPsVAa8eGVxuADb6uZtV9HJvdHBdbX+8PD5gtY
X-Gm-Gg: AZFdTZeTZd6Rt6tyrtjMAGvhUv48j/VLaauO/yIC4n2PjkUB6nUZDsDzC8ppgiwB7Ug
	xpBJR8xA1RBqPvrvXnbxOKww+dU78pbnQQDcJmXxa7YR7ID77poPdOCaQiHQJo0TBb0sBj5FfEC
	qT16IIlMNuc5S2lQFbJxGqZukzbX3xNWUIdvc4wDapDgM5rLkO8rJXKhBT3cJWJ/RZHFTbeqDcy
	RozS5Wkb/azVj37Z+jlyDTicboQtJJahonm/vU2CBmAgpmb1e2U8gGQpAmayUsrSr17EXsVUz1m
	2nkVohycGSjqbFQ8x8KwE1ApzSFy5epn/yNMoqsfBH6fi2txx95SbwIIE+Rbl97KuYOCmyski23
	zn+d1mGSgxXVcchapMxf/1zZVTYaA8G4KHxQ8nhiVvwz3vKAfHb2TTzDWUGO/rK/VSNqMZYsJVT
	Yqbxi8BM/6hEmQuQM7HFlvkqvaVAaXWCWlDYHac/exFXklTgPReDpj7Mx7TcNu+aGq46nUXhGsu
	g8jLTuciY6FXxpk4oYEIkAY85HjzaSNQ49hWsdzvinnCfLAdzLcFJcpSZ1p13gyDVy6Wi+ZKjVu
	FAR2hm1UvPRJRJv+PQcoelFY/TiCaj3n5ZJ4D2YJrArfVXKbejw+4MurbnoveUoZdEGC62i6TXr
	4gPfbjF5oechyn5mSFpGigxQ4cvBdihyRtPAy2aBpe4L2/lqypFrZTDpHzM57c9ozYWD9xPTtio
	5qgfb5QiZL/HjaJrJRE9HIy9zuu4py26u8jH3nYvI6tA==
X-Received: by 2002:a05:7022:281:10b0:1b5:888a:a1a7 with SMTP id a92af1059eb24-1b5d7104e7bmr7699553c88.19.1796573248947;
        Sun, 06 Dec 2026 08:07:28 -0800 (PST)
Received: from kapoor.iiserb.ac.in ([203.18.51.239])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d644109esm30491798c88.8.2026.12.06.08.07.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:07:28 -0800 (PST)
From: Arnav Kapoor <kapoorarnav43@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Gwendal Grignou <gwendal@chromium.org>,
	Stephen Boyd <swboyd@chromium.org>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/3] iio: proximity: sx9310: reject fractional event values
Date: Sun,  6 Dec 2026 21:37:16 +0530
Message-ID: <20261206160718.219937-2-kapoorarnav43@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206160718.219937-1-kapoorarnav43@gmail.com>
References: <20261206160718.219937-1-kapoorarnav43@gmail.com>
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

Return -ERANGE when val2 is not zero.

Suggested-by: Jonathan Cameron <jic23@kernel.org>
Fixes: ad2b473e2ba3 ("iio: sx9310: Support setting proximity thresholds")
Signed-off-by: Arnav Kapoor <kapoorarnav43@gmail.com>
---
 drivers/iio/proximity/sx9310.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/iio/proximity/sx9310.c b/drivers/iio/proximity/sx9310.c
index 0f7e46ec40a5..ac02cd261328 100644
--- a/drivers/iio/proximity/sx9310.c
+++ b/drivers/iio/proximity/sx9310.c
@@ -621,6 +621,10 @@ static int sx9310_write_event_val(struct iio_dev *indio_dev,
 	if (chan->type != IIO_PROXIMITY)
 		return -EINVAL;
 
+	/* All event values are integers */
+	if (val2 != 0)
+		return -ERANGE;
+
 	switch (info) {
 	case IIO_EV_INFO_VALUE:
 		return sx9310_write_thresh(data, chan, val);
-- 
2.53.0

