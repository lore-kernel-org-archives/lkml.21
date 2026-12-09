Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796834057;
	b=zzqbXifgF9c3XYDiifCv2vABUK7NjXkNOGg0j85v4alwsyNNTgo+n/EB9NZeuI8mtL0g
	 sS8wXsqqVZZ4W17M6MHJRa84uRRrt4pqge//5P2QukD/zK/1dQ73fjPAg0vnTwrHXBBuP
	 V2FvXAFFigesoqqAReO3ICosZOAYdMcfvdfB3iz2X1kZxpHo9HT68bK7fxfiSm4bK8Il4
	 WwVyLltdcserMUYtZkT871OqmU1r2at96yo1av2yZdxN05Klc0VcbyVvIom1xL1qOUPlr
	 BxHWeg/kossUC/FasjvDet24agoDpsmeLr3uHQlH5sABIpG1RqI9ocFZLb1HwtZS6zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834057;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lv0B0kzWojVShZklQ0ixHTmJqDC8x3jyMFKHbPV10Tw=;
	b=5dBva4Trv9DJBmvnYmjZdL/tkiTyQ0G1L2svV2DFGk2lZljWVBG4pLBxjuGY3/lK0Q2h
	 anHwf+ZXotf9eGGyGej/DiUqaJ4YZRTan/R6p37HnJRhSUdPY5yHMYadV7K4EciEYjAPz
	 Us0yqL04ZIBQyQmeqLg8rgJouvJPj2c0ji5uhfMe/5fnp57Uq2rpLH+LW0Sj0hh6QFacZ
	 D62tSvDlZiSYKghoEMaBMcetfc/zcdmGheJKUSaej4VJH79nSjQJB4LiQ5GNZnQ7nD0jU
	 Fz+1hWQkYqPw3ImYWg6bx8YzN9WvrO1dnlNs68apoCMpyJWNcyGXORbinLG+NntwUYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=CrPCClo5;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6B74606A334
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 16:34:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6B74606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=CrPCClo5
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4a3517554f7so9953225e9.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 08:34:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796834055; x=1797438855; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lv0B0kzWojVShZklQ0ixHTmJqDC8x3jyMFKHbPV10Tw=;
        b=CrPCClo55ODSVJTw7mdrj8yYpmk6v3HUNUyQZMLp+5Nrun2kxlpDJ15pf8kJaL3kBr
         jDfl5PBwmFqOQz2VaghII22zyaJq8Cdm5B+93RDPT9QheOm7VDgyNT2zfziltNpE2y6k
         AP3WTqrK13Ans35AEHQJqgqu5847ndq83Dw+fQWGbFcu8bRrlZ3A0qNKM2GRaltjhb+r
         QIU8Yeq7WOrWFPGaNOZJcQ2TmebEpHadNhe8sV3zGo6JgJBVfKxS4oWEjMCiId++SOmP
         JVDvZH/lPJ2XrKgPBx2aoNVkbzNJ4kEA3f5AA1lZf08tJ6Z52rre7UqUc9oiRgjwD3f4
         /F9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796834055; x=1797438855;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lv0B0kzWojVShZklQ0ixHTmJqDC8x3jyMFKHbPV10Tw=;
        b=prLqqGylv3dLDZ7H+fPLNMJfnVavs1qamU8SF86VIrx8mULJ+TlXGrFukQ1Hc+1PkT
         bOB/IpShnR6BWcnUv/go8rHLx/omWTD2pPtW1m1Lo6HxANio8xXWPKRtWwxiWsSmcJfV
         HQ6QFs0/whn6kKV9m7Ptrzn6OwNbhynZOWheetpcs54cfezBxEWzjkEe6NP/u7Yp3lFv
         8Ch5ZurAzVi/FkOP68VJ6qx2M+MW4vQ6S7hSGlQD1yFAFquvYiiMrR3Uy63+phoqEzID
         1thMnHWRagErop6PCRxFjdlMjXlmj2tLTpjmhLd4p5j1IjXPljh/M34Z6PxrjYN54G5t
         QeJQ==
X-Forwarded-Encrypted: i=1; AL+hErFuBsTrbsw6GSzcQqE67AQSyMcnohaj5HNf0MLdsGzO6etfI7I++gEsfD+iCJy+hI0p2TO1iO3gMK/B1Bs=@vger.kernel.org
X-Gm-Message-State: APuU4Z9e89e2jYQF6nS9LBw6666q1MsTKZNxOIZjndPPTdhGSRB8LvB0
	FF8ARAtSD9bPa79qwkcW797lExgMlBKRLt7hGeydy2QUUYyfK4CDbasyzJ7GtgggkoY=
X-Gm-Gg: AZFdTZd+mO8WjgrMadJNLaQRvJdLg0RXJml0I5wt7R2h7YjbAuvn94q+8cpKkgsUSRR
	w1vEykt7RIxxFxPKoz8UV1Ag5HzfPpN7wxqTBaZRTQ0Bm4Gg9TWdpfwmum2VvHOby6Phr/oU2pG
	hTzdSfffEitchlbQWUuOpFPq4+nz14903MWJOe+yUogJoTBvzMmzXMLeMQ//cmmFJcBteI20Pzp
	2OjcvTrKoVo11W08kwHJnZnUGLGHSurF1zORIjaGsNWvFV/cxXr7FXS+RA78WRFjFeyC4GYJqZk
	5xQ7EZXBVMoOUPHXGrFhvT5QzUfFx71odS9bn7Ux2TTtE3xHxw5PtSYK86RHq8eW9Z6IxYCVfZI
	fpsW178h/dKaQWgQ5pvHhXfLT9ggScnvYRaAaWmI8N3IzTEWCTAs+ZLQ2nwGq0rxJ8ePepfu58W
	1gphQc9f6tO5fugyn4VZBZOggvac5Cw3bEx+G64ucXlv01VQm7LNppFOYfEryuhsea+7DUJIWbp
	+nQnPCekjq9HDlCx8/2T/Musu+UZ23P5g0vXqxsoRzHDQ60OVc//tVN71qjt354/gype9bvzS4U
	vVYiQUwrTbfzRRL28xsU0227MafI9aXt277v+/cTwqSNr2Y=
X-Received: by 2002:a05:600c:4e55:b0:4b8:4af2:88b3 with SMTP id 5b1f17b1804b1-4bc0ed3d200mr64819195e9.22.1796834054876;
        Wed, 09 Dec 2026 08:34:14 -0800 (PST)
Received: from localhost.localdomain ([2a01:e0a:1264:e140:4d18:9bd3:e16:ab6f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029c80c54sm7866027f8f.46.2026.12.09.08.34.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 08:34:14 -0800 (PST)
From: Jean-Michel Hautbois <jmhautbois@baylibre.com>
To: Gonglei <arei.gonglei@huawei.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>
Cc: Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	lei he <helei.sig11@bytedance.com>,
	zhenwei pi <pizhenwei@bytedance.com>,
	virtualization@lists.linux.dev,
	linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jean-Michel Hautbois <jmhautbois@baylibre.com>,
	stable@vger.kernel.org
Subject: [PATCH] crypto: virtio - restore the IV of a request the virtqueue refused
Date: Wed,  9 Dec 2026 17:34:00 +0100
Message-ID: <20261209163359.601162-2-jmhautbois@baylibre.com>
X-Mailer: git-send-email 2.47.3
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

__virtio_crypto_skcipher_do_req() replaces req->iv with the output IV of
a decryption, its last ciphertext block, before queueing the request.
When the virtqueue is full, crypto_engine retries the request (-ENOSPC),
and the retry decrypts the first block with that wrong IV.

Restore the input IV when the request is not queued. Updating req->iv
only once queued would race with the device on an in-place request.

With a virtio-crypto device throttled by QEMU, 4432 to 6522 of 8192
concurrent cbc(aes) decryptions came out wrong, none with this patch.

Fixes: 4e0d352af04c ("virtio-crypto: enable retry for virtio-crypto-dev")
Cc: stable@vger.kernel.org
Signed-off-by: Jean-Michel Hautbois <jmhautbois@baylibre.com>
---
 drivers/crypto/virtio/virtio_crypto_skcipher_algs.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/crypto/virtio/virtio_crypto_skcipher_algs.c b/drivers/crypto/virtio/virtio_crypto_skcipher_algs.c
index 3ca441ae2759..53995b400834 100644
--- a/drivers/crypto/virtio/virtio_crypto_skcipher_algs.c
+++ b/drivers/crypto/virtio/virtio_crypto_skcipher_algs.c
@@ -455,6 +455,8 @@ __virtio_crypto_skcipher_do_req(struct virtio_crypto_sym_request *vc_sym_req,
 	return 0;
 
 free_iv:
+	/* Not queued: undo the req->iv update above, the engine may retry */
+	memcpy(req->iv, iv, ivsize);
 	kfree_sensitive(iv);
 free:
 	kfree_sensitive(req_data);

base-commit: e1ec0b1e859b0f2261d64b3db95991c2da627af4
-- 
2.47.3

