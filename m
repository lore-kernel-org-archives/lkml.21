Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798013012;
	b=4qUArAcNTR9H+yBlIzbmzEvCqt37Egrh3BcUk7D8dWVqasJjKqxaG9VGlk8rb1PCkH+e
	 O3miK0YBRuH4esGaUSGasrfy0QLz9oNu2HpqFUbX484CKOzFzk98l40bT0mwgq6gJMTu+
	 3iaFVvHOYC8L1x4czYsdxX0UbIZ4BEYeteMMcyp5U4F/s28GbIke83WKFcjXvwIhkXU6T
	 GYtuv42t9BWNjt1OkaLSo6Txo5Y34N58j1t6NzTzRgT7JHA0wlv3xyt8KOzvaW963Y5w/
	 bOm+Z0lB4BiZd8eDWQ42JSqctUllpmQ0obOLyhtGlUAYVFD5bT+t7U3qQLj0nr/+KuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798013012;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=59lqXngxX3rknA6J7eyiyHtVmaUVYZ20q4nIijtUEto=;
	b=1ei7Qq4FOWrlcbLkTIHdeuZghd1QqxBSVR4j0XtT4lCDe/o6k1bM7xlgN49zZb4FXcsB
	 TanFM9l0m7ORsWNfwrW4f+udJXstv/G9aXiQgHejA59ig6T1QKcwEP58FYbAFraVWgQ8V
	 MOwUQYQX3yY1La+rRazDbkEjAS/xjn+cVWa1hngzVLlrxoJOmbMi0JwPxRDCQNc3KCPXf
	 TkLvkT8WrezVytB3XAbtl411TUUdyjgP2p1nnBz8sTRkgcntfgaP+zUwPpWTYlvTHCzxn
	 YVhElJbm6hzyklp3zfsO2W9PN00QZ2QqHyT0aVlErY0SxHo319kk/7iP+EfJTNSUyvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fIZOjCKJ;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC8F5606A338
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 08:03:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC8F5606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fIZOjCKJ
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b567ae3d54so833460a91.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 00:03:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798013011; x=1798617811; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=59lqXngxX3rknA6J7eyiyHtVmaUVYZ20q4nIijtUEto=;
        b=fIZOjCKJIYX8yqhrISV8pMN1NOkNyBDICvQijGGyMkMHnskg1htszqwNAcx1FC38VT
         esUBGj+xtMz7myFJ+KpEXZbxXPyzU3W4Ku5Ng5HS1J9ig6bkSYcPQdIjixlU31MNe3R9
         yFG9tBHz12T3K5RzZBM8jDZksyKLL1e84L0Alq5aUuWkG8nAIbQMXDrNpjx/cENAh9JY
         b8j3jzzUd1SVTHaKLk2zqdMIIzRghEzu4wZJPb1I43/tzzMMBET8U3hFpu6vhKAm/7vv
         ema4BaF7F9u9leZPXDUu1aS/oMuUJ6DvzB2AJ1+HtEKNcvP/B31o1kgAUD3UWrOFIWkv
         j+OA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798013011; x=1798617811;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=59lqXngxX3rknA6J7eyiyHtVmaUVYZ20q4nIijtUEto=;
        b=w0zqtO8IP91EsVR1BGSMnN5jQsHuzcThHdWUMp5bybVVOSw5DD/xSabgH+H2aSDenl
         oAs5PVbW3BykRsIAJbMJm6VCgfdbjNzihQqh7K/g8PzRCDUzAefgeqx5S2Hdnurxv+ha
         p4A3JFzDZkBtPokSb1AfRNhuyTQVVHg77J/alYIV4LCSPq/yq0jgEFYcoJi6eSCvGK4P
         ktaDvMqV9V4RaHvknImbMn53/3aA9tCl4rOUN28zETgoTo6hWaHzld7OQKsksbx0VwDY
         +b/0zQzE2VK8VkFnO9z0olNVF0JM9CDKJKicnbY/+vb5WNIJ769TPxLRixBReZ3N2qAu
         Jsaw==
X-Forwarded-Encrypted: i=1; AL+hErHiFqWsLgcReP7AIaq0wOUeKvgYt2BVR9I+7T/2cRXylZhvR4YZzBGnbZsnuHstY2875lSPxQ5rz24a8IU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEax4cQYJ2Fk1+w9vVq1YFkeqUde2jeB5TPQVm5OHsk/DR3BJfT
	BEaYRXhZ0U6okEqmtHF9p6n72TD7uuJPoSm/tigYTGshBgM/x4mQrs9Y
X-Gm-Gg: AZFdTZdUwQMrEEF3Gj2a3sC6bDya1mwTe59vQBDKnTt0Y1nBH9V68KA9TGoQOrhQ2jt
	BoNdi8qNDGg8Irh9aqbM0ZZqBHdndwlmwi814q6oK9RVaTj53Fjp1A4CilLMcgL/Xw8WCqBvnCv
	ex9/EAuIKZ5zmlABoje/w7YtDCJrvcG+j8nd2Nhbxypwd3I2ONN8TdQeysF2TKSX3TZLa3I3CPW
	RUkgJ5HdqquH2tInwFebNEjS6wvieJoDmhNwHHPfG+wxajz7QdwxKq3S5u4vkTYAL3zet0eUb8T
	eL3laUGa+wCSRjRTY7iX/YoKKgceGLOE2vBjZ6w/0SuDEtUVS6ymPpvvdoLzI5iK028BA2Rp63E
	exJTpNsJqQujFzsjNbQw2jX9qgl/rJSh2h6dLflgH9e5nPBo3rxemx4EX+OY/2wz/lheCxQtm2K
	nHcoYPOuxgidmmOwon5cmKqHE+zPT1OGqDghCFXjZL8Y0iQnKY1JGs4iLJv4BD2ztStfFCmuUwF
	rFOIKgN0BJJVkcUR+2BM7LuyiOatoZ5dK+9y57eTFEfL9CSyEKDxNEc8WbtRLX7qZWaYQLPSkgV
	mesB5inBCDRLlf5PWlBl8tGA98466YM9B3L/cyi1aoY9PGpOTtoeypW1ptBo1qDNz7TeOg==
X-Received: by 2002:a17:90b:3bcb:b0:3b5:4f49:b828 with SMTP id 98e67ed59e1d1-3bbbb7d1171mr4240534a91.67.1798013010922;
        Wed, 23 Dec 2026 00:03:30 -0800 (PST)
Received: from embedsky001.tail6d6b2f.ts.net ([183.34.142.35])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb830e7970sm14711391a91.15.2026.12.23.00.03.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:03:30 -0800 (PST)
From: Yonghao Zhang <hyz3367@gmail.com>
To: mathieu.poirier@linaro.org,
	andersson@kernel.org
Cc: arnaud.pouliquen@foss.st.com,
	linux-remoteproc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yonghao Zhang <hyz3367@gmail.com>
Subject: [PATCH v3 1/3] remoteproc: core: Guard against a missing stop() in __rproc_attach()
Date: Wed, 23 Dec 2026 16:03:17 +0800
Message-Id: <20261223080319.1633948-2-hyz3367@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261223080319.1633948-1-hyz3367@gmail.com>
References: <20261223080319.1633948-1-hyz3367@gmail.com>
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

When rproc_attach_device() succeeds but rproc_start_subdevices() fails,
->stop() is called directly to shut down the remoteproc. But an
attach-only implementation (such as k3-r5 IPC-only mode) has no
->stop(), which causes a NULL pointer dereference.

Check if ->stop() exists before calling it, and jump to
unprepare_subdevices directly if it is NULL.

Signed-off-by: Yonghao Zhang <hyz3367@gmail.com>
---
 drivers/remoteproc/remoteproc_core.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/remoteproc/remoteproc_core.c b/drivers/remoteproc/remoteproc_core.c
index 34214ad12c11..dc09a1ee79bc 100644
--- a/drivers/remoteproc/remoteproc_core.c
+++ b/drivers/remoteproc/remoteproc_core.c
@@ -1374,7 +1374,9 @@ static int __rproc_attach(struct rproc *rproc)
 	if (ret) {
 		dev_err(dev, "failed to probe subdevices for %s: %d\n",
 			rproc->name, ret);
-		goto stop_rproc;
+		if (rproc->ops->stop)
+			goto stop_rproc;
+		goto unprepare_subdevices;
 	}
 
 	rproc->state = RPROC_ATTACHED;
-- 
2.34.1

