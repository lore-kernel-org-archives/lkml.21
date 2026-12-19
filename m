Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797648235;
	b=vB2oTR7Gvb+Bi4runm5M/tqppjXTWv06jWjmDL8YkwE31KN/Mdk4j1vhUc2LB0519SZ6
	 E58XPsv07bY3HEtfDaFZTijFW55FZsOorQltWI2oHcFadDTsRAuUraX1ePXktRieuVQW/
	 lM8Cbnh6cwcB0StjyFpvQSNGSMkcQFdnZlW6eKFITusA0TGwsGfOnEWrltEKrFsULgrwD
	 q3UlJfuGnh80GHG+yCCYgw9BsR+lheUifLwljAw58iAQdy6uzwkUqzwISsk2Roi9nvFse
	 hB4+o+9Rk+a39Hv2aMuqh8lfYZDbhVeTQpZCEnAlgdmbcWkyaygEP5lX4F1iw6u0esg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797648235;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=X+Su7ZRoOlOiZa+xL5ryHSvbrBLNl7ZzRqsh86J2atI=;
	b=Jm8okpMy/bxom8RZ8yPFXEP+e7beT5azrL5Ogt7RcsaZ/B5v1F350JJ769dZsHWMVfUM
	 UkHecOW60z3Oa1c4oGbwojc5SXVc9FTtJsSv2SrKYN5Ye7aVL7IJiQj+rEYeA2rqokvGX
	 m+TYk+fuLezMC4hj2exuG4Z6bjkyUkDaVoSVPx+4LlNGz9Frk6oJAofz+mfQQgh0QAeQi
	 ufFvaXneNWis70x7eFYEi/opSubs9q2hxlNMzaj6WfJm6xNlt2UIsN1BR9WxD4voF9NW+
	 iX3sqZi/GMFr/RiBFnCTEBIW+7mppm1/xxc8O7/0bD5PEXArfaDH9ApBCYlsYv49jpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mvgFW+0d;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B91AE606A331
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 02:43:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B91AE606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mvgFW+0d
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b567ae3d54so1400914a91.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 18:43:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797648234; x=1798253034; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X+Su7ZRoOlOiZa+xL5ryHSvbrBLNl7ZzRqsh86J2atI=;
        b=mvgFW+0dbEvGDlwMtKMFdInVvFptj+Vy5Ev0+7+svN2JurnaGu9Uw6VsZApMLMKzK3
         sQb9qpcbJGHBLFYmFTaN13DusBIstzEj5IhVKYS7lg7JB4rQNRKshPbbcQ29fjRfQsm0
         F9hXCh5CbId7+XOcg7PF48W6QXusLbU2/9fnIK17213Hx9RmmFiFC+0SjZxy9Ll0KRUb
         rPuwJZDjVLvCYeNB+4Bju9ikdiI+PtBZ5FSgCGtwx0R9/vwFOdBJK/n3KwfAcv5orWui
         fCr9vfG/qHg8kfVGBEN/Cap4lL/8RzJwMPe+Zq7jOFZZnQf7ejLtQa+B8hreoQfhmxJu
         VFrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797648234; x=1798253034;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=X+Su7ZRoOlOiZa+xL5ryHSvbrBLNl7ZzRqsh86J2atI=;
        b=YFR3X69HcSatns/6msczVeAuWQvdnEa5MGgPFiVXEBj6K8CvwExw54Q+gWpRrTMBEO
         vcsY79iI1fAmTX98wpJr5pY35REnU1/B1Tpb2YQuZiSrRw/qfRw9VAeLR8wfSs62jKu3
         rJyrMOi2EjXYut07PSn7ep4ksHBDa0m37YjquwVTeXRGoF5SSiznhUTBfqNiAsNUDZo1
         M074zAtdxaJBS+JyW/R6ft2TUiVMmneg3Phy4UD5ao96J3F4CmNnolgMzGdZ/T68JEmM
         xKejHhQxqrPsZiBW249tROzS9C4nB46wqFrmObDmAd76GTwYXsFWwQGrxvr/79q5+byU
         3zuA==
X-Forwarded-Encrypted: i=1; AL+hErGCvTUABjamXGZvu7lRJTcPU4SQs858tOLN5JdmzYnrGg+9HgL+m0Qmed9wbmyFxuWA5H5CoBcWfpMe4Ho=@vger.kernel.org
X-Gm-Message-State: AB4q+uF3CIK/G6+vUujxfit3GDUPUw71ixn86g0ibzFtQlSJ/PNXOdXV
	nfphxj6bn/+O4WDYjU0pJy+Tb3qIclZphpy5tRR6slz+PLYkc8Fpzt1FUFn8mMCbIvo=
X-Gm-Gg: AZFdTZdPuwssBOC5AQFQDGJbDMcwYVwON8HWglQPkL4wB2riFk/W1w2Pgl0Rvg6alKA
	f5xVLxzErc/m6/wIK0QVByyrSs/vgekZaPXVEUcfYA5rHM5j3PP0VljvK0VIiwIO936FOrpRDxU
	GdHMcy0WIwwXBjRadw9T8BHX+IL93s5s/WznoTxSErD14HuTnnc95MTR+oG/61wkrMocWxru96F
	ZbpvpNh3tFaUWKcyaLAR0WKEnYD1AEzs/q3YVqBR4NGIXDzVk0EnwBGy7/+Red7pbXiZzrZrfAD
	UvwB8PPV6HKnodAeZ5BH9sdkJ48oUswAfjugwHiKTggTAdM9aWhBSTUynmYBjg78nLfALb8quaK
	zeeovi7sH7trv0mcQv3Zm1TUdYewz9qONGsFnI5Y4uXHLslLCNA+UEBIqZTdUi5iZGLlW5L0agA
	+lUaOdnFuYkK3/hE37GMVi3yaAf+ZXTRgeqxG+4ZykalvRnOe8/yBrNyUjvcJMk/DF0lf7Pj9wT
	4FVDRVT3hBhZhXGALJjpb/pHZir+rH2icQG4jEIgn74hBjPdlB9pXE4JdDflLkqXDogzDgi/ioa
	RxmyrLu1O+3U2QN+Isg05u4g+04VzxLIurfyKdtZIMqw6/qtlOWy+PyKNk3bg2erd3ERMH7vjff
	bWayOT0DzPTM0LA==
X-Received: by 2002:a17:90b:3c88:b0:3b9:4abb:b3de with SMTP id 98e67ed59e1d1-3b9b696208amr277263a91.42.1797648234030;
        Fri, 18 Dec 2026 18:43:54 -0800 (PST)
Received: from dell.vpn.host.chaitin.net (n058152046078.netvigator.com. [58.152.46.78])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98c4f5ffdsm3667419a91.3.2026.12.18.18.43.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 18:43:53 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Raspberry Pi Kernel Maintenance <kernel-list@raspberrypi.com>,
	Dave Stevenson <dave.stevenson@raspberrypi.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Ray Jui <rjui@broadcom.com>,
	Scott Branden <sbranden@broadcom.com>
Cc: Dawei Feng <dawei.feng@seu.edu.cn>,
	bcm-kernel-feedback-list@broadcom.com,
	linux-media@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 2/2] media: bcm2835-unicam: Clear dummy_buf_cpu_addr after dma_free_coherent()
Date: Sat, 19 Dec 2026 10:43:40 +0800
Message-ID: <20261219024340.2243100-2-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219024340.2243100-1-0xbeac@gmail.com>
References: <20261219024340.2243100-1-0xbeac@gmail.com>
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

On the err_dma_free path in unicam_register_node(), dma_free_coherent()
frees node->dummy_buf_cpu_addr without clearing it to NULL. When
unicam_unregister_nodes() subsequently runs during unwind or
unicam_remove(), it sees a non-NULL dummy_buf_cpu_addr and calls
dma_free_coherent() a second time on the same buffer:

  DMA-API: device driver tries to free DMA memory it has not allocated
  Call Trace:
   check_unmap
   debug_dma_free_coherent
   unicam_unregister_nodes
   unicam_async_complete

Fixes: 392cd78d495f ("media: bcm2835-unicam: Add support for CCP2/CSI2 camera interface")
Cc: stable@vger.kernel.org
Cc: Dawei Feng <dawei.feng@seu.edu.cn>
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Changes in v2:
- Split out into a separate patch, drop the redundant change summary, and
  move the note about the earlier unmerged patch below ---, per Dave
  Stevenson's review.
- Note: an earlier unmerged patch addressing this same dummy_buf_cpu_addr
  double-free was posted at
  https://lore.kernel.org/all/20260515152529.1007540-1-dawei.feng@seu.edu.cn/
  (Dawei Feng is CC'd).
- v1: https://lore.kernel.org/linux-media/20261214171834.68328-1-0xbeac@gmail.com/
 drivers/media/platform/broadcom/bcm2835-unicam.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/broadcom/bcm2835-unicam.c b/drivers/media/platform/broadcom/bcm2835-unicam.c
index 6cb284b..2832fce 100644
--- a/drivers/media/platform/broadcom/bcm2835-unicam.c
+++ b/drivers/media/platform/broadcom/bcm2835-unicam.c
@@ -2362,6 +2362,7 @@ err_dma_free:
 	dma_free_coherent(unicam->dev, node->dummy_buf.size,
 			  node->dummy_buf_cpu_addr,
 			  node->dummy_buf.dma_addr);
+	node->dummy_buf_cpu_addr = NULL;
 err_entity_cleanup:
 	media_entity_cleanup(&vdev->entity);
 err_unicam_put:
@@ -2381,10 +2382,12 @@ static void unicam_unregister_nodes(struct unicam_device *unicam)
 			node->registered = false;
 		}
 
-		if (node->dummy_buf_cpu_addr)
+		if (node->dummy_buf_cpu_addr) {
 			dma_free_coherent(unicam->dev, node->dummy_buf.size,
 					  node->dummy_buf_cpu_addr,
 					  node->dummy_buf.dma_addr);
+			node->dummy_buf_cpu_addr = NULL;
+		}
 	}
 }
 
-- 
2.53.0

