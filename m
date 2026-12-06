Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796573911;
	b=PsAB2tH6F9rtnNTNoBsEANzZ/4QI6GzZBxA2xsPou68VQU2zw0gXpV1E6w/uNwSSVE5+
	 rMblWkz/qfYlg9xj8Ps6rCJQJgpz6CiQpRDuDI9O6zB7Dj/cKY/3wkp2lWRynJmGgLjvb
	 U4XmGO0dRj0ybrIf45ly8paXYQLSVlVyWy45OL9jRnMlACO47f29d4pNSO8Dor7IpUYfl
	 mTKjFKToY5bUlXNmeHU6D5z7PPsrj+QhPmYJ4mJ8lYzBoMPshryDaFYgqvwwyKJcSuNK1
	 atqDVsaR67Co0/8znUI6AbRuk8E9naihayLRf/dnhn5HcsXi/kuKRnsk2rSYZtpFNeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796573911;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/MCCvONs+jSpj1F+++UCQaFRSNxrfGNWCgm2e74grzM=;
	b=02R4b4T1YlUwKAAKaSc375dhR+ZS0aKXGaAF+uDlSDk0f1N8deZStbY947aAI/wph/2G
	 bBx/jg4uQIUYwBXnRVbS+mHi14Pp76UBngBAl9BJhQZXW66S6BSkazebeQZNvainQ/h2L
	 E88Bn3IKI3gZHRgrofM8AYtvUJk2eo6X7eSDE0Lk0rlQJuJw3/yz3XD5IfcDrdRm5HU9r
	 JQsuaM+AsK/5V4gjQVbq6kI3Uj3L1JUZpIOevbNjHIJkzKqt9nWbQGlaH2ofSYA1NGe2k
	 vhsvm9LeA/SJyyX01yAsqOgscV+6Wr09Q66gPKXLFbAcD0s3cglnEQhZTIKZBO0pRJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yhGpEDDg;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A2D7606A330
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 16:18:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A2D7606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yhGpEDDg
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-386c71feeeaso3262575eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 08:18:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796573910; x=1797178710; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/MCCvONs+jSpj1F+++UCQaFRSNxrfGNWCgm2e74grzM=;
        b=yhGpEDDgcYXzXfiXy7WBPt6XF+fX+ayBWMImjRpiDE6D/r3Ps2Gy2oebIkfeRDF5aU
         2qNZG2f/Zo3+DwKrUMa2lTmnyXvM49THBRJnykze9EcG/gChTum5Lvnh1fTxbzgxDDyF
         WDtofdoiNSgHAGdMBQewqkP9AcBDY4KPHgrMY8nN7Ui9TOwpKlIfYx9FWng/Vf3UWAXy
         wglt+Lqy9X8OX8CMh96fd908egSH0bil6QLbPAtZ8+vp8ZcfqtQS13Zi3KGVnVlK3up1
         cSix3YfXy3q+MHRx9PGJqIq4DeMRDkqNGJtM8jmYjAUG3VtsTQlk1UGTMFtSIOcx3u1y
         yr6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796573910; x=1797178710;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/MCCvONs+jSpj1F+++UCQaFRSNxrfGNWCgm2e74grzM=;
        b=lT7SlmTHxSQUzSPc0cFGBgU30LQn6IboAl2xcSmNWCcaxmKKZtD4Rknp1W5q4+kbXE
         F0j4XzeQ/2MxMxq4NZ8gT7HWgTmjsa+FAH0ETVWnSeixRi+OG2ZQRwneJOxdqVrUJkaU
         7YjARUyGQG7dtMzrUtLFy8HhjxhuagIf3q2QWuPkyWI3GHgWTskVv3uHpxaMUxxkHoEm
         iK/7PhGiPpms5YzlTF9n5howfEBjmR56yqsj1dMpOStagM9BZxQD3IQX4pF70v6hW5DY
         yAJwbNULZzxt+mlhJ9vsr3U/CGEDXpSjx+96y+fJaLvUMg+hSXuvvEUEiO3vtcSMvKCo
         1j9g==
X-Forwarded-Encrypted: i=1; AL+hErESqk65yeH2IPD0wYgQmnlE6JHZTYZ51E3pLukK+lmjc/RxrKjtkYEwFjenfCDlh+ZKO2FnaN65n1YT3jc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFxrTyGVaoMY0DDSOUn1dq3FOrGuOMHGbq1i2m/piC0+GWIasqm
	QjCtTg0xtvNu4IiLsvM4T3CPHvKwsMwieuLoM3EjRlV+qDFlQnemyv4w
X-Gm-Gg: AZFdTZecbb702tw6ggfg2K63BORdNCj2+FKWLl129vUyvREQQLsKJBGxpyuSoYd76jg
	VPKDR6cREaMmK5mIbCvUZX5YjZpNXXZbnBZaNIh2KeHJT3NXmFkhz9KrqD40IFHjAEd+zs2TyYm
	BAjxnjl0OIS1tBVkaJqbq6ntFl3uHmCzL3YrPmk6ubqTBmoJhgjE5Q4Of/c4eWgYVAYlNx5fHFe
	GJT5cIwYftaaqQ2ea/Da5viBjG9pYanHJYUp+ihqIrlSEvvn1Rue0dg5gQnLOXy0Q7lsJSadPhU
	c5nhRWGDpgo67htWm6gvR/2qmrwqDZF9Xt36+y9YQy0NLSY19c6gAgulpWdcOyR7IiKoceKMTcc
	3lI+G9qSokS5g5VlpSQkiF9U6nh6kMz/UAGusiLxmEpZsmuDJGg9YLLfKhylnaOdbo0eYJldnsQ
	HIhj6EeKciWuIz+OUw9lABJFs/aq+3FQSCBvdG0QIj6jS0TWKRyoVcI3CV3tHgR0AdUdpPxGvcn
	Y9wlGCwtcNOK9TkBlPztSUUyVORikjCeDAFk3ZCIbXwPV3WjaF6U1PcAu5yAbvOvtmtPyiP2zef
	SIpgXqaw9FjLKzMTbmn4N86yOsQb+E4sTdIAyl8mHGUvvq7vaktaSCrXxPypAv0+W41QHV1vybx
	6vjCz6YgvC5qCTWNnHErJVv4XcnS5GBeegqSYKf1Z8BD1nDwPEpiDQgEEbM9MnauWC+sp35qDMy
	ZadIl0oY6LKGqZ82rRr0qVn0T7rRf+zP9Wj298OljafLw=
X-Received: by 2002:a05:7300:1c1b:b0:381:1926:dba3 with SMTP id 5a478bee46e88-38751e4fc8fmr7779380eec.0.1796573910506;
        Sun, 06 Dec 2026 08:18:30 -0800 (PST)
Received: from kapoor.iiserb.ac.in ([203.18.51.239])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875207adecsm35902339eec.3.2026.12.06.08.18.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:18:30 -0800 (PST)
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
Date: Sun,  6 Dec 2026 21:47:48 +0530
Message-ID: <20261206161819.300987-2-kapoorarnav43@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206161819.300987-1-kapoorarnav43@gmail.com>
References: <20261206161819.300987-1-kapoorarnav43@gmail.com>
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

