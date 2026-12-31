Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798678458;
	b=5R3jUizOFRRRW1yYiFGdO4BsgdBIkQKflKXa1GzOsMPD4cdzCwu2AnagWmDVeg3C+Eon
	 TJ3OtD7t3dBBrTMlznl6nubGoz/5GMgD39oOUgUjwJkfVLGkL3eHxBd3ejdGnbvlp4YwG
	 1fnwnhSWXnaI/HNp8N42pU2a/+enfzHq5NbUhU76LEknS2vhAwh++mDeyARLl/7XpX9wc
	 s/wKyWE//BOemIgj6hvcB3abD2OSXaSAJ8nzPDQhL3eQ27UmS0azZz8mcPFlfdFEKs/SQ
	 7ZsuSryA243ZlOkE7B/LOCyhAynorhlKliCA5sZ8R2w0OrL9E3IqvBR9SD5Hxg3IV5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798678458;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=LxUxdRPF0zidBACpq1hs8OIPfhXSVKWGvTa/78U8Vzo=;
	b=ULZZMJZBlQ6e4Fb0gtrv8h03s4qLLvb32I99gzIQia053Pqj4pAbW5MmNOKsZnnFCV9w
	 ZcQiyU2TaMDpwvvBku0rzID6jUIPzuT24rLwgDU8R1CnSCgFABpGkjWNZJQyL0akFWKvg
	 Dr06jHlaitka0nPc1PSsl42MFTRag8QDgUzCkaFTd7PvdokrKr6XkxZL0Z43Q3SdcnVwC
	 zSydojkOwWywc8MbErfGJ/y5c5DPYvDIKjmP6CqtQijvhPH1BJf5WAxltBq1J+NZNaAeI
	 ouAcBaz3FsOoGQo5RLWxuStZtk/9SxJP3yCo/rC+Rcc5ptJpOCvJgIzvKpflqydaJ1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iF9bDhSk;
	arc=none smtp.remote-ip=209.85.167.175
Received: from mail-oi1-f175.google.com (mail-oi1-f175.google.com [209.85.167.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5DE0606A695
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 00:54:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5DE0606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iF9bDhSk
Received: by mail-oi1-f175.google.com with SMTP id 5614622812f47-592fe9ed19bso2064155b6e.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 16:54:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798678457; x=1799283257; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LxUxdRPF0zidBACpq1hs8OIPfhXSVKWGvTa/78U8Vzo=;
        b=iF9bDhSkkUyMweiXy4jz4+SjLl0gdHhLtQHeSy3iI00dHNi/m6BULM//S42bcz9Bny
         AoAVBLUqQSAkDQM0p13Edn+cDUq6GtevqZoxFKGMJreiVbt5pWZNl7Zr64m/wsRCYfoq
         sU7o31Y4eDP2gVLnAXGJe+frPUppjrhcGhF7I8/Fwwy5imLfWYM9qOQT3+LGt3XfRa8/
         P9C8yDgckx2D+L4VQfVl/F7YuTyvrqLUgptH9FlOVnMf+zUZUa9C5IqkL2/HunoXl7aa
         ozbKua1AkNvAMpAHCSZtDVqllUp+vIMkd2co/RHP2cqTf3BoZXCMt1U9VJOMgEoBfqBg
         1Hrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798678457; x=1799283257;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LxUxdRPF0zidBACpq1hs8OIPfhXSVKWGvTa/78U8Vzo=;
        b=rNQoBQN5oSRk9gwhy36vAx0b4D0T4yULoZaQkFGYL3ner2wekvy6GJRfbFLUD+p8RP
         u6uiNl4VnRmvnqoOFxgHRvlOIjMxMFR4oTfLIhJHSjmPJ16Bsxl0HdnbzG6PMiR1w6PV
         Lwfg9p6JkTr7nHJ2o/ipJreRhXpDYrpRY45WpZrqPvqHryjOyC9HTTq9u7IFFGSEG1Sz
         2wxWBGXXNKOOUjXgkXJSDcVByxCnAwllL3Wi6TcFNfYh1XpReRuHKMxw/djFcHQIMNyS
         4JbSL9dE0Dz/rfccQ7IQwjiWCk6r+jn2ppy3odOZoKHKpvVnQRc24SrSPPbU5Ft2qwQk
         aqCQ==
X-Forwarded-Encrypted: i=1; AL+hErEeSQoUwbGFcpsx/AOQER6L6cP/wNTqjmD5fpUMAfBIvU7NQBVn+kQYe7mgjuCNtp/nlsWLY6QpbIpVqsw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGYh3b793jnB62jw7dl5gjYOm+bcvKzDcHxbjqSMaotvU8a5C76
	mVp1a3rsbYc9x3f8zHNgHVc4bYbCIz1lhAXPJGTaDlBwqpmqWYkNG5jC
X-Gm-Gg: AZFdTZc4HZfdwRk5S9A1qGI94F73MJFgn1nNTSliFu+D56qkYUcZcA7zFVhuZTMK2Ni
	c+6Jw5aXIQ6EEKsLmWV6F5o/FUMvQtsFVHJDzYDYeSHYL3SDFezIGYcbzlwfDYYVKd3sUYZ7Y1d
	7vrR4WmbWEbteodlWnQaYDQQrdPQySxXz8WFJf47td/G5KGVHTMxykjnYNrhd5XiHeTT9o7akSv
	tK9I7nSgq3NCQSshasmxubqhnWEe8SUcywmBQPDtidNSZQ3pPL+/z8GcrIiIPNGLUykU/ix8/re
	/QbVPtzoriYC/z3dR2PVe2QwZTVowGqGg2yBuhKYENiQypYoczWaGiLUp90owINryAt0kGHSLIO
	KaxWaCiQPxT4brZsQiuNRjWrXGrTRtNG6vmoc2wyN4TxN5gxZo/pNqVJUl/G2uzMIH06k/foAGJ
	VeszPCx8RoGJ2c/xxjaWZnQc9L3rm5/wUmBIx2eV4wsWcUJQIxiUuuoeWaTZTOI/tsMR+TnfH5r
	gj41WsO4aR/5KjmMyDwTwS8vfdj+Ywx0gkzJ3rRyPu7HYwcJu1r49hyiAQ6jmoa2wLXVxYMXniX
	B6+tzD8IW8wNVZbIQowVPBvRNMqHpxFVS4yr6oDWuseWjxk9g2nh69X/dt+rdnVv430abjScpBD
	8r+nEIs0FWsA971euSmcLTfmmnwiVWzRkTZGDRQVXyfCJcubRRu8jGc4nciqiMeR98lTJGB0FGv
	7pO6bwXy7ppxqzbVCsm7on2L1mS0GYCSw2lb4kwEaSrEsjkyXkHo00CapaTCzX3p0tyKj19OBTH
	pA=
X-Received: by 2002:a05:6809:34f:20b0:58d:17c6:59c4 with SMTP id 5614622812f47-58d17c65cc5mr10703317b6e.12.1798678456829;
        Wed, 30 Dec 2026 16:54:16 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-587d1da5a05sm22769339b6e.1.2026.12.30.16.54.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 16:54:16 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 30 Dec 2026 17:53:39 -0700
Subject: [PATCH v7 12/25] i2c: cadence: Check atomic transfer support
 before enabling the clock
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
Message-Id: <20261230-submit-clk-parent-abort-v1-v7-12-6d602ab83f8d@gmail.com>
References: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
In-Reply-To: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Manikanta Guntupalli <manikanta.guntupalli@amd.com>, 
 Michal Simek <michal.simek@amd.com>, Andi Shyti <andi.shyti@kernel.org>, 
 Wolfram Sang <wsa@kernel.org>, 
 Shubhrajyoti Datta <shubhrajyoti.datta@xilinx.com>, 
 linux-arm-kernel@lists.infradead.org, linux-i2c@vger.kernel.org
X-Mailer: b4 0.17-dev

On version 1.0 controllers, each rejected atomic transfer leaves an
extra enable on the controller clock. The atomic transfer path calls
cdns_i2c_runtime_resume() before checking the broken HOLD bit quirk
and returns without calling cdns_i2c_runtime_suspend().

Check the quirk before resuming the controller so the unsupported
path leaves the clock enable count unchanged.

Fixes: 7cfe1a45de8d ("i2c: cadence: Add atomic transfer support for controller version 1.4")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Cc: Manikanta Guntupalli <manikanta.guntupalli@amd.com>
Cc: Michal Simek <michal.simek@amd.com>
Cc: Andi Shyti <andi.shyti@kernel.org>
Cc: Wolfram Sang <wsa@kernel.org>
Cc: Shubhrajyoti Datta <shubhrajyoti.datta@xilinx.com>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-i2c@vger.kernel.org
---
 drivers/i2c/busses/i2c-cadence.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/i2c/busses/i2c-cadence.c b/drivers/i2c/busses/i2c-cadence.c
index 336e25ad2fed..eb690aa16d17 100644
--- a/drivers/i2c/busses/i2c-cadence.c
+++ b/drivers/i2c/busses/i2c-cadence.c
@@ -1146,16 +1146,16 @@ static int cdns_i2c_master_xfer_atomic(struct i2c_adapter *adap, struct i2c_msg
 	int ret;
 	struct cdns_i2c *id = adap->algo_data;
 
-	ret = cdns_i2c_runtime_resume(id->dev);
-	if (ret)
-		return ret;
-
 	if (id->quirks & CDNS_I2C_BROKEN_HOLD_BIT) {
 		dev_warn(id->adap.dev.parent,
 			 "Atomic xfer not supported for version 1.0\n");
 		return 0;
 	}
 
+	ret = cdns_i2c_runtime_resume(id->dev);
+	if (ret)
+		return ret;
+
 	id->atomic = true;
 	ret = cdns_i2c_master_common_xfer(adap, msgs, num);
 	if (!ret)

-- 
2.53.0

