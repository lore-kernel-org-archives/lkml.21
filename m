Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798537968;
	b=WrQyINUjbyw/RmJZkq9SAV9OM4E2chTZZIxCWuCe4aZT/7OkNoECGoa4WTfm8LO8HITI
	 0Dt5OneRI/8jqDB+oyuxzh1g8XWIlFXu4Pb5VfnXj5mE3OrxLFC59sV7d6MIF9Hl3jBhF
	 U7eLvMFbCVvyTvYBTgdtZky8oOtnV7OgfqoVaq8LdGhxCSh6gtF/ja9qnxuktXY0kZLEm
	 vgLqNFlunno0aRIMhVYL6k1BELRSEBF+jLpmjLkPY0APv/QDcJwvU5zp7+NXv4KxJciP7
	 DDGa2o4VDCiHWDtspkmrzKHkb3i9tKgKZdrA9Gecl1WIL1sqRTBydpM7H0rLOHsgQPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798537968;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9lwehdvlljCwhHQkysRSdfYbZjwx58+pj37ePNG+loA=;
	b=spMsT0v7H/d9Wcxziaf98pL6GZXiAux535YtF9H7a1YVSTE5lF1whh0JiIaHOYrxwFqY
	 yofyxVBrmINdTRjNv6Tm0ALDStZ4ggKgdlxIbS4nSydYC5k7zkRx/rdLHm7avMKwE7Oq7
	 F+ofKCSrHDFYyUGLUJp743QMvk3paBHMQBt9VPF8F0iGDUD6yuom/4pZkIIH0VWqgAZZB
	 Ibmn7cDxaswQY05lZxOotAxhjyVzML6JUqcck/F3x18APgNbFp2A24TWDzL6G7/mnSEAp
	 1Wf4lEmi8hZSX/ywOipdfKkrBlJpYswPup+NnPsuC/Mbg+X5fckCJXLb8WCdjJK8Bbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=j0U4wtbE;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDE31606A686
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 09:52:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDE31606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=j0U4wtbE
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bdd1aca78bso39343525e9.3
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 01:52:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798537966; x=1799142766; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9lwehdvlljCwhHQkysRSdfYbZjwx58+pj37ePNG+loA=;
        b=j0U4wtbE9yNv/Z0s6hxgsDL73hN4esGwHJfDU054s4wyKGgbFbnBxbrhb+CqNeDqMy
         y02oHhEm0QWxKS4Rmwo1zbQ/3qZPpNWHYuxbqsKofhOQy6fZyPlRaB9BbjaWi7vpuUU8
         TggjUMRvthQc/95T1Bbo8DZrj/QePmWrPy+9hkvbar6bzy7J3Xu5FVPxZCIadc7nYxMx
         avpWK6BnwkFQY4HVv+9IamGELTohrcITOFU9ktrfDut5dwr4uMSGfm7hTSHupwz5Uhk/
         blg2dScQxWFJ7SlkxM4eK2T0dUs0GB8Q/wynmuy+byTbuZwOVe2ZvGklCjVdr7NKJNIC
         wKYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798537966; x=1799142766;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9lwehdvlljCwhHQkysRSdfYbZjwx58+pj37ePNG+loA=;
        b=Apy7IKRRmkf3mOXKGuNfmKSs6meDbJzIOe9oOy/1/LWuX554vlxHGOwjeR2Yqkic8T
         +K0qnfnQABq48a4w0aiW+C82L/QLc+hKbDb7trQlInxSBGN6bW2BnZDMevovJ6jvy0Re
         Kx3kJipcXprOGmGcwP+j0FRfFzFlJ/r6mDJfAtdceyvD/UKCU9wmK8gQthdoL2Gr/GYA
         nzEZ5gi+H2sBfHJTJW3K8Iz0HpmxnmjthvMK2WXDTiEam8IB1fgarpl51UgcqvS8wDHu
         6l94eRTJmORupU8vjL8f5uHydgj7JCPUlPox8FYSDQdBk1OVI2wnKrPfE3v82/lTVRVh
         cZBA==
X-Forwarded-Encrypted: i=1; AL+hErEF7UhQDaX5jq6twIO6a7Vhq6h3LIXrKsmQ/a6nEI1GN/sBbAKRhqM5uaNuJzF3FH/v1qn01mEGPCyX+pU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFTj/euDC5bPfjeTj63pISCmX1Ya9gJzFDSCYQF1+mmDZPbADQI
	aGX/CE+p301jnKBstGArtL39NqH0dTKNKn1s0euXVh7CAoykMHplXgG73rwKcw7LRxU=
X-Gm-Gg: AZFdTZcitvgPkQ8FjM/tE/N7nfwCsWHyaBL7DMiJP5RLJWx3lRs1y03M7oi6armFH4O
	13v/CMSQzqIwyDsh+a+TUNUTUP2YuyzpXh4ycDnToyJSConUe4Cvvmds/jNHyS232galSQMqlTP
	Eh5FDIkhIc9fi5NEq0QrGkteg5whx7g3ijHeB1U2FIPoYeT+yspepWeVMSeHwK525V4nDEl7RNx
	f/QEWbFayTjx9Zt5/VhArhuFejLTWzekj8TqwUg+047utTLWqNEhRRV33Vid0SS6vjOWR6QyIK7
	Nm66idgD4zIZmEf4QLglRuz6qyB5dqLXoWT82+6NqBy4lnpzrcem+4DGJPl7USxKIxRR3QRFunX
	lKfNn/vJjIvc8s0drdszek4iZPYgo/NgPwhrNqz8IiACfIUpk+6uQA/HXwZK2+ucxvak1SsOhQP
	syOyCc38HiL79BBZ7iF3hiSxkFhZ6VjeXAc/vgWxdg8VH1nu3wKLqOEM0Kba9eAhAAmg8Dw/PRQ
	WuxxYIycCJTBmL0ZBeK1jm5we7i0J3VHo3o5o9UJQCiG0xLkFk1tf3+8db5bVUL9BbPJNjUMBcN
	nWxYP/O4HwEOCgFnDJCYx5yBItlGCBnPKiDAH28ToFNglqxlE7EdWdqogol6/xLmf9PM
X-Received: by 2002:a05:600c:3b8c:b0:4bd:90cb:d5b6 with SMTP id 5b1f17b1804b1-4bdcf8dd21dmr344728745e9.26.1798537966329;
        Tue, 29 Dec 2026 01:52:46 -0800 (PST)
Received: from localhost.localdomain ([2a01:e0a:1264:e140:4d18:9bd3:e16:ab6f])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc3a3fc58sm560255425e9.13.2026.12.29.01.52.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 01:52:46 -0800 (PST)
From: Jean-Michel Hautbois <jmhautbois@baylibre.com>
To: Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S. Miller" <davem@davemloft.net>,
	linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jean-Michel Hautbois <jmhautbois@baylibre.com>,
	stable@vger.kernel.org
Subject: [PATCH 2/2] crypto: omap-aes - start the engine before listing the device
Date: Tue, 29 Dec 2026 10:52:47 +0100
Message-ID: <20261229095244.299598-6-jmhautbois@baylibre.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261229095244.299598-4-jmhautbois@baylibre.com>
References: <20261229095244.299598-4-jmhautbois@baylibre.com>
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

When a SoC has two AES instances, a request can use the second one as
soon as it is in dev_list. Its engine is not allocated yet, and
crypto_transfer_request() oopses.

Add the device to the list once the engine is started. Remove it when
the probe fails after that, as it was freed but still in the list.

Reproduced on a BeagleBoard-X15 when loading the module. With the fix,
40 loads in a row pass.

Fixes: 0529900a01cb ("crypto: omap-aes - Support crypto engine framework")
Cc: stable@vger.kernel.org
Signed-off-by: Jean-Michel Hautbois <jmhautbois@baylibre.com>
---
 drivers/crypto/omap-aes.c | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/drivers/crypto/omap-aes.c b/drivers/crypto/omap-aes.c
index 36047bd6b0c6..da8ddecaf449 100644
--- a/drivers/crypto/omap-aes.c
+++ b/drivers/crypto/omap-aes.c
@@ -1118,11 +1118,6 @@ static int omap_aes_probe(struct platform_device *pdev)
 
 	spin_lock_init(&dd->lock);
 
-	INIT_LIST_HEAD(&dd->list);
-	spin_lock_bh(&list_lock);
-	list_add_tail(&dd->list, &dev_list);
-	spin_unlock_bh(&list_lock);
-
 	/* Initialize crypto engine */
 	dd->engine = crypto_engine_alloc_init(dev, 1);
 	if (!dd->engine) {
@@ -1134,6 +1129,11 @@ static int omap_aes_probe(struct platform_device *pdev)
 	if (err)
 		goto err_engine;
 
+	INIT_LIST_HEAD(&dd->list);
+	spin_lock_bh(&list_lock);
+	list_add_tail(&dd->list, &dev_list);
+	spin_unlock_bh(&list_lock);
+
 	for (i = 0; i < dd->pdata->algs_info_size; i++) {
 		if (!dd->pdata->algs_info[i].registered) {
 			for (j = 0; j < dd->pdata->algs_info[i].size; j++) {
@@ -1173,6 +1173,9 @@ static int omap_aes_probe(struct platform_device *pdev)
 err_algs:
 	omap_aes_unregister_algs(dd->pdata);
 
+	spin_lock_bh(&list_lock);
+	list_del(&dd->list);
+	spin_unlock_bh(&list_lock);
 err_engine:
 	if (dd->engine)
 		crypto_engine_exit(dd->engine);
-- 
2.47.3

