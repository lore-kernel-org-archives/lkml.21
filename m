Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161673;
	b=QIw0/GblCDUffsrCwQObl6PxnhJRHrrjlzlQhquearao0ILxuHEFm+8DcaftM5TuE405
	 vhuCmjdpnvyLoswpz0TsoU/CX26rc/lWSvBOfrGaRnmFD6mYxuXSPmup9F5k+fmKI/DQb
	 8bN5f5L9cF1XNVoVEQZqOfpGmKmiGFL+5cquBubzFexC5ulHsWZIPsZ9gr80zmr902Cf2
	 3V0wnYc1/ntYMqD7pLlErbLaboj5Gwc5uqOVFo7n4ju6n876GigVCvBlgPLvfUaQ3G+F6
	 wqG4xXnD4pAZaMw77z1j0YT6p6fNAAF/yrR07sqxZr46Vy27amHrbMzDhPPqvoxlYOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161673;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Sz4WKOFkkE4bJF2lK7/hVoXFVC1hLUdVjgzpoJphSJM=;
	b=lInSs1ZUKTpvINphjtn9hMb+RzLUgDEBoh6l4V6TfDvuCiIonQLgCNy4uFDQgpwpOF8q
	 YkhZ4bvKRxTrtr9Y9ipVUqM0daCZRs7b+n52c7iDnKPWthugax6KUNlH3SuBVpKJ5Vkif
	 yedCDjH9lUAxz4MB0LebB05L574ncXvtzrReGN76AFK2Q9RXpJnq7+Hd3pKUg1tvk+mVI
	 OZbRMjH0uVchPwD26vCv2xHmD0D1ft2HlSoGTbHgu5QV12NsYrgXun1HKE04Rq/nzhxXN
	 p0pNtFzlEYrHM/SizaXMF6C55cKo/lxekLr4nUnDmWWvOfBhx83ef4VBO/rLFJTIpkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g4k362P3;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4767360A2607
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 11:34:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4767360A2607
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g4k362P3
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c5273da69b9so441713566b.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 03:34:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797161672; x=1797766472; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Sz4WKOFkkE4bJF2lK7/hVoXFVC1hLUdVjgzpoJphSJM=;
        b=g4k362P3ATh4/rwIAERAVjpyOFWwUP9mUBYQ1hrJ4UsEomoTvHSmqwTr85QN0h2+I4
         g4pKm3mgTjMEIEiy3jop1G1Fdt6SaBvyi/E1RXIY6oh37KmHgg8FCDBeIMUK0KDseva9
         pgSeeg3YE406WkZaVk92NQTPVCzRa8WAjk/W37wgzPXxBIBXerG62grfFZmjvnoy/KMj
         j26jGevak0sjVGJpF5M4uF4nZJiHFdh6+nwya7IjsXlf3hxde314HpTBIj1sHVLwSN89
         /JAUjz90OjHblRRiW43JJi+q0f75s5/AKF5dfcnyI+KfOeKax3xAaw3SVNxI+MxFbDKe
         9xow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161672; x=1797766472;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Sz4WKOFkkE4bJF2lK7/hVoXFVC1hLUdVjgzpoJphSJM=;
        b=d1m/qw6OHpJDBlod+ZtwiyXfjouvK2IzTREd+wUsV8HQCB4nA7jGu4JxnOlvDqHKR6
         k7kaP0HrAJ8DDFE8m267iivjy1yTenBjAB8GjKj3xlPY3KS0tMzm6GWQPrSvXLOZJRxW
         QoFeJTl2EXu0n/SnJsuL6sWoxBBs/LHXUxwRrqEBsE6ozF8X6N4PXHpjh89yo0gBRThe
         U0FwYK3rcwgCICRCWdNYFUWxnjRtj+q6LcGUqXRWY93mOKA6wOsrjpMRcv2UaVTYinQR
         USF8bJTgolOU7OxfH6ZlJ2DQiW33AyhvWG6V9jhE9qUhCVZgLezF3HHQ0X8i4BBXJOms
         WpSw==
X-Forwarded-Encrypted: i=1; AL+hErGiw8qXO8Civ+4dZxs+XV08R/gzpA85GbmXaVuCnMH7XWQ5Hvi/rLvscuxmrfqgB1zBeU+m/PzGykUZhjQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGWWuJ5NDIVHzeIhMZJmcCCgP/3gmvZdUzGKFvNWG73/crBcJWM
	bEomEYCAjRJ5ptnuvndWpk4ggl/O+9dQhBS1vN5qxRSkpUr9f/ofYOCK
X-Gm-Gg: AZFdTZf7R8lrR/1aK8RQeANxkfUQ40lKs6pTbyrpRtMZTxUZP+4UJyac6eq4uedF5hw
	+/qhlMa/bjIFwSvXt38P/SZbh+DsqBWNCkGgEFg3aCwiXdBQyqLHJBAfsvjCTTjwKTjHeOyJAFy
	cjlXhJ06LnJQcb6Ym6kTb0sLF/Dk69h9cIlRT8nG7MLfwEBGmjIo5/FDksV6CuCjvkRqS8jxQrl
	Bn2f5x9RldJdbT1XQYxX7kaatuyIDLBZNoY+KGaFBDH5IOxAnkkbQbI3FAg08p3NN7VGP/WRcAk
	F9agU6rQxy334XSq/vqT2zeMbTOkMYl3ZeqXnU75cvHtP2cMxNvRRQrN/084cb28OJm/7BiI7ds
	v2GasbMyW3/XNIzN8QCGjJd75d8iXRxyvnWYA+U8moG+9gG/Xevbz6ptFBj/r4RgZfGvdIHx59K
	85JxRIvIeQ2V166LbWOAoJkYdqo9xGpwR75mw3QpJD8B2LbYzYKJNs51xlLBfuJzeY8eg+mcKV1
	xSt+2xKJAxRzOjgcxBhhzj6TtVXyBuk/hB4mqCK+NxWgllSEAA1vIvI5QtRs4iVBKKWASqzxaVq
	vmkqI2mBXfz8Sc0SAXGZ1555RZs=
X-Received: by 2002:a05:6402:3711:b0:6bb:d63d:e312 with SMTP id 4fb4d7f45d1cf-6c3c58f11aemr1532113a12.10.1797161671509;
        Sun, 13 Dec 2026 03:34:31 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40d5331cesm1036398a12.19.2026.12.13.03.34.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:34:30 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <zajec5@gmail.com>,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Ulf Hansson <ulfh@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	bcm-kernel-feedback-list@broadcom.com,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [RFC PATCH 08/25] bcma: scan: Fix core revisions of 128 and above
Date: Sun, 13 Dec 2026 12:33:43 +0100
Message-ID: <20261213113411.2139181-9-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213113411.2139181-1-wafgo01@gmail.com>
References: <20261213113411.2139181-1-wafgo01@gmail.com>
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

The EROM parser used the signed return value of bcma_erom_get_ci()
to detect errors. A CIB with a core revision of 0x80 or more has bit 31
set and looks like an error. The BCM47622 WLAN cores have revision 0x80
or higher, so the scan failed with -EILSEQ on the first core. Compare
with -ENOENT instead, which is the only error value.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 drivers/bcma/scan.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/bcma/scan.c b/drivers/bcma/scan.c
index a351c808f4d0..f764e7d1c573 100644
--- a/drivers/bcma/scan.c
+++ b/drivers/bcma/scan.c
@@ -318,14 +318,14 @@ static int bcma_get_next_core(struct bcma_bus *bus, u32 __iomem **eromptr,
 
 	/* get CIs */
 	cia = bcma_erom_get_ci(bus, eromptr);
-	if (cia < 0) {
+	if (cia == -ENOENT) {
 		bcma_erom_push_ent(eromptr);
 		if (bcma_erom_is_end(bus, eromptr))
 			return -ESPIPE;
 		return -EILSEQ;
 	}
 	cib = bcma_erom_get_ci(bus, eromptr);
-	if (cib < 0)
+	if (cib == -ENOENT)
 		return -EILSEQ;
 
 	/* parse CIs */
-- 
2.56.1

