Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796401942;
	b=vrEga+dwWx0expzlGi5lyjDzdC1czxlTsHY8veaCEJDbCY/T0ipmNSHpOEtX6r4zxCNf
	 1mreMCecO7zvZlvRk99U+82uB7Rzl5vBygC07rBWkQKcmztjSrKViHdBFeUffQ1JXAyYT
	 B7VU2hhZONrhMtNRGzc8gsV4jIPMyHfYpOHjEafv0K1rJoV8Ju1M55khPI/bsTbG7XE5S
	 +VW0r170Jwwcm4KB65KrzeAiDiX5SoP1mrpf8st2LR0KqC/w2L2vFbjm+5O1ijI4DCZSd
	 ZQRpVFzG3hoNPlw9tXbY3wmmniXAvrW1F1sCuEMWE/LKL2M3qaYrt2bE4gxAreXluow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796401942;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yZh/EnIUIo5OIDqTPxppPDuNrMPQrM4K5JG3fnIBT5M=;
	b=pKC7ljo1zhMsDrcTWaM9EjkKKeAeZ8/P/PERi3+La+hXb/oBTFyQo4UebQoPGvVPVKNy
	 o/wImRPN8BA9b8I5f8HtsVKax5i8cP2aeAbQqXDK4yW1eE4I4OKvPBhjDGUSxztGD/0K+
	 dIYOWrusYwGpxNMhrn2P8OP95Ih/F2csOD/ayM0/aQoyGriY5+jy/0/IvTF3lFga3E72w
	 PcvUt29dNTtGr2X1Wz63FY7MZMWzXf/qgGumZ0QOkf0XWNp3BQyBBm2eEKoUHCYuExcbT
	 kTNpbaqc2gz7fxtpKVBIVyoFoUa8InMeDybOrL4ayR8RdXupqI/q1pePKprelZl1ISg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nMps6r84;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C48C8606A330
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 16:32:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C48C8606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nMps6r84
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-386c71feeeaso1418562eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 08:32:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796401941; x=1797006741; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yZh/EnIUIo5OIDqTPxppPDuNrMPQrM4K5JG3fnIBT5M=;
        b=nMps6r84GopVCItq2mGV/rLG1zv9N1Z/RChwGy1mD/2TcENdbdMJULUdmPt0N6Lm47
         wRPpLsuKSHcgSGzrz52rfKEWmsTTwcMAQsTtINqIIvVFF2jGHEAZOZkjaUanim5yd9I7
         abVQiuDNMhHCPbifwHKJuk4c/rZydK7nHga8d6aB8Ij9TB7GbU+o6vv4zYmunwNsZY3T
         kPeHC9t4qnwS6IPbrbns+tDJw6+JJ189D+DBT4vMwVCtXKusplIQO22SPuwIIwNZblI7
         8KZvtFnCNHd0VvLkXdBeXUOlW03oMVawxPCmgbzRt8I8+/QUbUHuzL4KZLbNfKgV55v6
         EH3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796401941; x=1797006741;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yZh/EnIUIo5OIDqTPxppPDuNrMPQrM4K5JG3fnIBT5M=;
        b=WV+1cIGTchxbMhfmMECMxvG9/ATT1upPta3Xa7+qhm8YseIyjY4GZ3Zt6NuQJ7IYFU
         sRQYVSWyqxDWCd8SmsMxHefZFL9ctlGHihQK13ZVWJb+FLFxFglME2yQsvaf9AlOiOCo
         V13uixLlt91R+58JWF46OVF9MCyJ1op6jgHx7awHrZGgm1ajaV9UVCaxKkrEyWzvS6Ta
         yau3KiYAgUK3QNzxEh+pCwn1rpPBlfrHnZeT+kRtz4Po1lFvuzP31aZeG7kJK2CmM5Fb
         qZezA0ywCrDfXSs3jxuXkGeJi2BZuZp1qOiKs8RpKqVZXmIvOUraMgTTH7WgJpvKDbUm
         PW1g==
X-Forwarded-Encrypted: i=1; AL+hErFJRKSIeICfndBV2gILei2zNjNVbCihVO1PMzCe4gZ+fuHZsrUSeAWsf7ww82rSH2GIx1uRYwfXX27XfNM=@vger.kernel.org
X-Gm-Message-State: AB4q+uF5cqZk7s4XRLnrZL1yi1Tcmi7N+WTeS38pK7m+su44gHWKBmll
	yb6H5xmGtc4o2w2uAKLPshpjNPQ6gj5tpJt04yte+27mkdGjCTe44+Dt
X-Gm-Gg: AZFdTZewBd7YoJLZVH0rPYiljOxs7enEbxcX1zxcY6Khk2AEcD9DnqXoYuCGgsl4RVx
	wNpHvyvfQ4KszqfxKRyJTLxCiXf8ZJ9WRjzvPDxT3hEpct/dIaY7OnclqeMtGCitcA5EqI29IOU
	6j/AOD0SwPtGlaavO4KH+fKJa7RnIfzErCltxPBBFljwa5+wVQ+1UkVz9bDOD+Dp1+QXMN7nwcy
	pUvRwH15ofpN0FIo851SXnyWrAQcjOVTMaHcC+/W+xfZIe+Ht+E2T0ngfVfMEnlbWf9/9R6vo11
	ZyIwLI9EOxC4nXL4Rty5Fd+0KN/2yA21OO6rWudgadGt/a5QwZcyBdD1HsCC1kUsU4ookT2UImF
	m4MnyWkcUqOCuFCnHJr37GRO9PuekS3g77lVXHizEt/IiwDncg3j3n0CmD6F5GvyLJ5AD1kk0Zp
	OozQ6p/yWrY21hFvfT5mM01sso9yrl33b+NliduEsTyUrP/bT+ov+4dwn+fDbwl5qTxUOxMH5hW
	RA4zSgQlNF5cUZz+Gkn/ce8qnBYJuajRD2S+OBUklWbQhqJJ333gxrS6fyoB+TuzVq9qdfmW8e7
	jRagNe2zv5JvTet9UPMbAGb34dE/08zNge6hhIJNASkG/07Y3/ezLinvdW4ud6pG3xWtuimPA39
	OG35PVECMjxjS0KdQEygbs0nCC3aE4wPv3GEq7gc57wAtL9l95YISibgT5ZqKqxZJxeSWO9jT5+
	uvtbPY34HYhdIvIdFYm+n4GMQhwTIcv5x8j9OXluFETA==
X-Received: by 2002:a05:7301:3f0a:b0:387:4f69:3c1a with SMTP id 5a478bee46e88-38752018ef9mr3343490eec.1.1796401940871;
        Fri, 04 Dec 2026 08:32:20 -0800 (PST)
Received: from kapoor.iiserb.ac.in ([203.18.51.239])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5e7dsm10070507eec.19.2026.12.04.08.32.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 08:32:20 -0800 (PST)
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
Subject: [PATCH 2/3] iio: proximity: sx9324: reject fractional event values
Date: Fri,  4 Dec 2026 22:01:57 +0530
Message-ID: <20261204163201.924347-3-kapoorarnav43@gmail.com>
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

sx9324_write_event_val() ignores val2. The threshold, period and hysteresis
are all integers and are read back as IIO_VAL_INT, but the core parses
writes as IIO_VAL_INT_PLUS_MICRO, so a write like 1.5 is silently stored
as 1 and -0.999999 is taken as 0.

Return -EINVAL when val2 is not zero.

Suggested-by: Jonathan Cameron <jic23@kernel.org>
Fixes: 4c18a890dff8 ("iio:proximity:sx9324: Add SX9324 support")
Signed-off-by: Arnav Kapoor <kapoorarnav43@gmail.com>
---
 drivers/iio/proximity/sx9324.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/iio/proximity/sx9324.c b/drivers/iio/proximity/sx9324.c
index 762c327063f9..b97fe1abde53 100644
--- a/drivers/iio/proximity/sx9324.c
+++ b/drivers/iio/proximity/sx9324.c
@@ -712,6 +712,10 @@ static int sx9324_write_event_val(struct iio_dev *indio_dev,
 	if (chan->type != IIO_PROXIMITY)
 		return -EINVAL;
 
+	/* All event values are integers */
+	if (val2)
+		return -EINVAL;
+
 	switch (info) {
 	case IIO_EV_INFO_VALUE:
 		return sx9324_write_thresh(data, chan, val);
-- 
2.53.0

