Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517587;
	b=vVYxmlPZT0drydjT6ly63XwLJtHx9mhmbhRMak5JmhCL/SgbYMY5Z6p5O+hTX/FQlWvX
	 lPK+/1bmFiOKbNDnJV7a65R8aLPH0Vm8Utr4XB+lT5PJfwIDtGsXC026nNHS0yW/3Qbfc
	 xtvB2ayg5dcVh4f+jlL7CO1DnhzsiYu1yBpvWsQVKQjrhgP19eL+PGyEcToBnbIo2RaPM
	 shAxQQEE/qBPPidtSk43BN6jSZoFgpCEsK9E5dO73xK0/gcLBWljeOVnXNmz849duaqVR
	 uZ39u0UQBBsubkdKGAyOQ9l5AIasOgfleoGQ7coFk4sqYXYH2i9uKLhQP2pxHhJdTrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517587;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=miJwbbC1rqLr69ycWT7bhzEBB2DiVX10YQq8wO4fzZU=;
	b=pAwEwKRUIjVQF/MO8Y8Q0D1kGwQuY1+h3jc97ZSp4dFXqekWlj6E2fx7IyfUNeOatD15
	 Gox3YIxNpZW8ykmYswmF2IWOyB9X853pmIU4dcZpwR00sVZLbmTKHQv7SD/haT/MOgE08
	 ha0ewcLSUtwlCY+z/jQl+eMEpJg9pP52xzdkqZGnlaVoGnK8VEsWad5HtxHeMuWJRYzNO
	 EYmjUxGQBUaUjqQeJkFYAyfXQnFN7jFraHlje+st/tQxY1eq0GrBXTTK7sUSUFDPBeg/z
	 YYN/W4i9gjJRdTMNEuCdUc5Yzm+LLYh6h2Q+Hj8ngt6maSK4V++fR94rzdOnoWvFELQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SbgW57sR;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8F21606A332
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:26:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8F21606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SbgW57sR
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f04e3bf46dso5615455ad.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 06:26:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797517586; x=1798122386; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=miJwbbC1rqLr69ycWT7bhzEBB2DiVX10YQq8wO4fzZU=;
        b=SbgW57sRFYjLU0dGqEBY1EfZ9YzJadGyGDZxPLBoeD57UGY/oIg5W938rM/fxm6Dxi
         aGqQBxLTi9ORG/nbc9d/pbB8V1ODFzVbjn4FQRTD0IF0Ml3+1xi5eU7FOiVRjrxKZiaI
         ld76BrybsKoWeVnn5Z/tZ2vJbEYksZPthKzL5XNu4T/ZcR0HDrf+VirIk+LqIrjAbNLw
         7ONyZrE0o3drY+ZBE7P+w3qY+GVimWdHQefRCkTAwp5XjZd4bxJHaZc01v3lTxTzBG0h
         YWdJY9DEu+bAf7dlzmp0qNJ0UJ6hNtQxDNtg1ut9X+1bSkLyR6wlKTktzYh1I8OwDsWa
         A6PA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797517586; x=1798122386;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=miJwbbC1rqLr69ycWT7bhzEBB2DiVX10YQq8wO4fzZU=;
        b=Wmp/OUH0rcX6ceFn0+C15BWyn2DX13ZcS6S9Wt9Ae2o90ZynXxYjnJRBCrzfrkZEd9
         6unOj0y2Q8G6cRN78yYB/lqOC2Ch3XTGWpClOHo3uVZ3mhCI2QGeLxJ1A7C6s66//o6I
         yW/wPqTl8Qq/L9AqJKe6/WEb6SCvJpR0fGW0lCo/lYofflR0IpYl3cctaJMle76UU3C7
         YSbL46OhnqvPkcrDysR3TlX4+JuH0Pysncvm5ROsg/zzHL9Mll4HfOEhOUQAABTvg67b
         k/cfPI636cembaSKXkWzyAvJbp+yxr5+g31pdKWDF+zXZ+hzb20i70bF3zBR+QirSV0b
         ai3w==
X-Forwarded-Encrypted: i=1; AL+hErGf4zLVX44xtqmXnbsqtFYE0Cl8Z5n0Yws/Eu3MQ9O/oDGoXgYxlleBvawWb2h3uM0VNo0Hktaf1XmZXDc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHYwi2yfFRrjXVNEyzyTsuzVf4a/FSfzcXbt1cIAcPrR7wU3Fj8
	YnPn3OMPwgFvJuQxylvQwPCatUxpScwHjk5vBy5QmxWCMffjDNC9Ss/3OQlCB3+YngE=
X-Gm-Gg: AZFdTZeBxs7DfhGTgt7wn7t9EzLQVsYALVlSwT+x4BuuZW8Kh6gktVmTjrd1wOnxxcM
	dej5YpB704EUHb072ciSQ2cx2dtXGTxyAmT9JN/MHZFbiMTbberi0R+Z0n10X1fvlVHBWRi3Ilk
	OfFLn6stOsRvaS4L6JbtoR97GjGCgK+DnlKV5tZIprxmY9MMMRjXcsFLhSQgfpOMEVlm9qb6LaB
	wGJpuxmqSZZUh2KCsJapdx5dS+plxSVHEtfKssxEZBs4w06dAZPgGNuTDly7JhsQfpvWA4eAPrb
	Tq53p6VZ4wTFx4kJt5PLUkJjJvpsJtGBiIudUZzkJAz1uhJuVojtVgTQWKuyHGqX6heGeST9zN6
	bzd/8gwfM74TaXAsoVQuPFshaFrq6hz7b4gLb91WUp0LEUh85rcw1SA3PRSRRSporhJlQbdopF0
	1S3aghX6J7v2f2azgHxPSU00b812AD+v6TveYINqbL1mz/MW0RUJ0RLMQYrdpcdHycVEHUJCm8+
	t9FYf7atyZrcXhv1vtw9tqrh5EPL/LayD2JGt/+D11fSwr/GqQBUtBSN+AxGaeWe/NoVT6xh5uy
	Nzhc3c21EENWL3tQ95HWWW1Zy7WeP9ow0DCY4wEupGWHt7J3FNMKua1KxQ/q1xp6BzwQ6mzOOSG
	YSWuCYS4MZ0CrqUUG8nV/OnPucT6IKI1y0oLnB7rqMphPfuMS8XjWutvfAE3K0zsdOxvp
X-Received: by 2002:a17:90b:2ecd:b0:3b4:bef:9bc7 with SMTP id 98e67ed59e1d1-3b96fe68aecmr1719677a91.7.1797517585496;
        Thu, 17 Dec 2026 06:26:25 -0800 (PST)
Received: from lwq-server.tail118c18.ts.net ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934bbc2f8sm17398348a91.11.2026.12.17.06.26.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 06:26:24 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] hwmon: (xgene) fix teardown race in xgene_hwmon_remove()
Date: Thu, 17 Dec 2026 22:26:21 +0800
Message-Id: <20261217142621.2183503-1-shunsheng1218@gmail.com>
X-Mailer: git-send-email 2.34.1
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

Commit cb090e64cf25 ("hwmon: (xgene) Fix use after free bug in
xgene_hwmon_remove due to race condition") added cancel_work_sync() to
xgene_hwmon_remove(), but async_msg_fifo is still freed before the
mailbox channel. An RX callback (xgene_hwmon_rx_cb() or
xgene_hwmon_pcc_rx_cb()) firing before mbox_free_channel() or
pcc_mbox_free_channel() can push into the freed FIFO and queue
ctx->workq again right before devres frees ctx.

Moving cancel_work_sync() after freeing the channel is not enough on its
own, since in ACPI PCC mode xgene_hwmon_evt_work() reads
ctx->pcc_chan->shmem, which pcc_mbox_free_channel() unmaps.

Unregister the hwmon device first, use disable_work_sync() to drain
ctx->workq and block further queueing while the channel and PCC shared
memory are still valid, then free the mailbox channel, and free
async_msg_fifo last.

Fixes: 2ca492e22cb7 ("hwmon: (xgene) Fix crash when alarm occurs before driver probe")
Cc: stable@vger.kernel.org
Signed-off-by: Yaohan Li <shunsheng1218@gmail.com>
---
Tested in QEMU with KASAN using a virtual SLIMpro mailbox; the ACPI PCC
path was checked by code inspection only, as I don't have X-Gene
hardware. Used AI assistance while auditing the teardown path.

 drivers/hwmon/xgene-hwmon.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/hwmon/xgene-hwmon.c b/drivers/hwmon/xgene-hwmon.c
index 0823882189aa5..fe8629163fa3b 100644
--- a/drivers/hwmon/xgene-hwmon.c
+++ b/drivers/hwmon/xgene-hwmon.c
@@ -720,13 +720,13 @@ static void xgene_hwmon_remove(struct platform_device *pdev)
 {
 	struct xgene_hwmon_dev *ctx = platform_get_drvdata(pdev);
 
-	cancel_work_sync(&ctx->workq);
 	hwmon_device_unregister(ctx->hwmon_dev);
-	kfifo_free(&ctx->async_msg_fifo);
+	disable_work_sync(&ctx->workq);
 	if (acpi_disabled)
 		mbox_free_channel(ctx->mbox_chan);
 	else
 		pcc_mbox_free_channel(ctx->pcc_chan);
+	kfifo_free(&ctx->async_msg_fifo);
 }
 
 static const struct of_device_id xgene_hwmon_of_match[] = {
-- 
2.34.1

