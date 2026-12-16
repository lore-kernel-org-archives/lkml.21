Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797411913;
	b=QHijpPFCwCVoO00tL7U89gHjDoDbvvwY7EtGCRl3nLV9eFp5UqlXDOIrUxXqbcluTcCG
	 PsWL0xzDklg4dbUm99JobNd+q4luI0wkMFrRxpzSsBbqZaZoB1zx3FamlZpnQ/9r+8+BK
	 8H/DdpiU1AhbZM6KqoUK8d4IBcE3Te8+1KDCrj8NhVRPwSqpXatY7V05MiE1Pc4G5vuJK
	 yQo+vWKpZP8/018GzvgkJknUTMx/z3sqWHI0SZfFdONrbhzJmXhYm8aLLd7s7ijEkV60Q
	 hbUh0TN8UMtOfH1xSTszq3wIG0WNBnx+5MVM9GfVmd4SoLWvlPMdNDaZ/8ZKFol/PIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797411913;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=pxZNN5AVRH8w0OkfYuWfDMYQcTSMSjFO8vamsVcE+eQ=;
	b=VuCMW4DHf5GVa5wlb8kZWbh10XXmB7M6FlfMP/smb7AturxmJGcUa4VdlrX2SOcIXTVW
	 l8kLJzLP0RasnPU/1Z9n9wkSy1HJRPWnSnt6j8NK5jstddRS4uGBoq4ZU+Wftu5hzm1Xj
	 GiIMCkddnMqPKdbm0zSJLUsOlHTAocF+3g53XyCRXm85JOgCJw2a6NYRNPUDRVUK6Hrhw
	 BDhpXG7g49fs4V7CXrn6LO1xky8HvC3MdFsebrZINE/0r6xy7W2e/hw6X9Cn4HNToMoYI
	 MUF0N9PAwk4aUNor2NJaU2rEwyQBotuI0cI4iCTVvdON9pjVl/MohF43JKU0fIOWmyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xURXK6wy;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53A7F606A68C
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:05:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53A7F606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xURXK6wy
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-492690dd5daso1326804f8f.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:05:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797411912; x=1798016712; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pxZNN5AVRH8w0OkfYuWfDMYQcTSMSjFO8vamsVcE+eQ=;
        b=xURXK6wyvv/jqxHoTu+KObPVhR0G6raBt/pQDrO/Y5BKDLccMA3MOuepVstVAb1MwY
         I45ubPb6S7wLF/SWvkfPe1gb/mjOf1TX9RmOMRKLv4ww1BSbqM0aiVpMVv/cKpjSlOaj
         NyCfNZzrTnot30Hw/CGM3eOg28JHGg0/oJnQ9DNv4vzavUtccYdsH7qZ+Bu2rBv1zYdE
         yMH4tAcUxJ8pWKL2p13gT/QMGx7ndGRmrre5emULX1LWdtNCAjTGQI+eHZ2SqdirpKfE
         iSyZVHBryhiC9Fgoo0TRrewp2vsUdJOgfbHYVAYst1eivGUKF8IA0mbFZ//tmsDMkUPw
         +myQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797411912; x=1798016712;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pxZNN5AVRH8w0OkfYuWfDMYQcTSMSjFO8vamsVcE+eQ=;
        b=xF9U3dizbiRmIMPaVOfU2WDnhzRx06tPeKKSwXvnl48UGhdAGQsWvh/SPGOZ9IKqex
         /8yMe8AYw5kJAa/3cnyH3Jupjb9XNr3ktfApPcMXicKYb3ZWzeAHkSqFbnWUvj//WLyT
         nAdJzFUSsCD5cM/954AWKs5GnkQTJr2EGfKUTBx2KJX1HePjoZER7wwYk/zSfA8iZH31
         WEMbN8Ig8t+6dyQjHlAqZvsJiu3KTZUHjcDE7k1DIyXyKTZxKtdN21r5a00mKDOCej/C
         zJocj/72QJ0VosAAqnOumFmWayt8+QdafJ1jjASbIWbi8pOwx3MwqIEDRO+KIPIbQBoy
         e+VA==
X-Forwarded-Encrypted: i=1; AL+hErEXQPjTceeMDZVGtHYTPzWrKFDzkrsBhqyBEaZCgy3tEPclpDyAk7kvHxFwQaUSczdvOGY14YuF8ozUaAg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHX2r6R3izK70/tug2z9sJNLHRv7020LeCoeuyh9ioLjf8HsVJN
	Pe+GWFP21fco2T6ZO7YIz5bSut3o85hKQqWuNwEJDr9ew15wdi4kN+qk
X-Gm-Gg: AZFdTZeJpGSSuTZ0RXcRcz1ieDEzYnqz6ExYWq3vfXq8Ea2YFqK1FAXScqsPTEtGhVT
	fmrCVnxizM5UOGjJuqoECHwzfUKRzgae9dTeZIYPu1WxoDQ2W+gLDJr09uUd8O/X1LGBI/6q2qe
	YdhLvRZRtolo2f9RKBvnlolzjyeQsR3kocr+kYAF4hYAUvxFRaVMfvMGHZRYMsvPP44JjPxTzOE
	aJeO8/LTakSHPxahI2DvyJr7xHf+j2bHp9Hc9CF6sOz1yPvI0DK0R+XYNfP2LVz/0lcC2RfPF8r
	9sVBQ2xfNDE436KQm8D/5VhoGnz3x06M3cIKb00PCl4wK20Yf+YKpCQnwcr8IqM1c1lajyXW59k
	lVjkeqN0Wty7+QaS+W/jTpAUX7QtyhVfiwnHHs84OqbtsUDt8anSiQ6hHucTQGHqIacHJBlk0yJ
	abBek6ckS7Lt2Fp4Rvin06Uxt/O1XlxVq4+BTlKU1SkU/y0zAnRpUrgR1pCnXA3przusXD2xM6N
	Rhe+3Ari3bJZWTJJ5Qbopaqymzsae7mwysHy1BiNGMnpqB9EFVsZ/nWZurJKigfOQmfwJwJ8fJg
	Iqfh2t8zb1YhN0+CqVcxm2Z9nuWJlygOZ0JdlEXMVRl2UYi8vqNU1v9CbSe+kVxo541v6004JYQ
	=
X-Received: by 2002:adf:e00f:0:10b0:4ce:d427:e217 with SMTP id ffacd0b85a97d-4ea7f856b28mr1977569f8f.54.1797411911395;
        Wed, 16 Dec 2026 01:05:11 -0800 (PST)
Received: from angelo-Precision-7550 ([45.139.101.255])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c7f27bbsm4013218f8f.48.2026.12.16.01.05.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:05:11 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Mark Brown <broonie@kernel.org>
Cc: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	Daniel Palmer <daniel@thingy.jp>,
	Romain Perier <romain.perier@gmail.com>,
	linux-spi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH 4/4] spi: msc313-qspi: Drop the include of mod_devicetable.h
Date: Wed, 16 Dec 2026 10:05:03 +0100
Message-ID: <20261216090503.1033030-5-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216090503.1033030-1-angelo.compagnucci@gmail.com>
References: <20261216090503.1033030-1-angelo.compagnucci@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

<linux/platform_device.h> already provides struct of_device_id, so the
driver does not need <linux/mod_devicetable.h>.

Suggested-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 drivers/spi/spi-msc313-qspi.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/spi/spi-msc313-qspi.c b/drivers/spi/spi-msc313-qspi.c
index 0c435f0a9dae2..097a56988d154 100644
--- a/drivers/spi/spi-msc313-qspi.c
+++ b/drivers/spi/spi-msc313-qspi.c
@@ -22,7 +22,6 @@
 #include <linux/io.h>
 #include <linux/iopoll.h>
 #include <linux/minmax.h>
-#include <linux/mod_devicetable.h>
 #include <linux/module.h>
 #include <linux/platform_device.h>
 #include <linux/spi/spi.h>
-- 
2.53.0

