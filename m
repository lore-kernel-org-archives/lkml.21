Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797025144;
	b=iF6Kc5ChKsMCSbcfqE8CEKt1W6YzaBJs2rr6i9Q+6O+1faEptDvxvPJso20TA44fJO+l
	 JpWQ9/dAqGBTJPFCOdF9Da5NvZXlQQrZTkhqHLB3dydZ+/OudzgAhE96Kxp3Q/T1WqSqn
	 jfKWNdKu3XdufZ9npXtbLqpj9rqU6pySMWxpmjgEoLvUTch5vgrQFuAxlULcxh7hVKnwb
	 t76pzThEORl0r2AwzN6ruRqH4MInCEeeDbnNn4FNlYazDSSHdIuOcmRqOnaPaxi6UNkCL
	 k3kjbok6cuJcMTCZHomXZtUo6mM8jZ7VHvg8kQzb0XdCSOv1E4W3njHg6hk75DexVgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797025144;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=we7V0sUvj+LvQfBg78+D1s8kl1DRA2XzjNUwaf+OqQQ=;
	b=SpNmb8PoE5cLHsXWlqtp2fRc7vKc2vWaTvvGqToqcBjXN/CXck33nNtg0+MrA5qBUEre
	 TEBHxv1SokswD6ugYwDvFVeq1Ulp/VSN2xICz24IC8pB6y65mFJvavvxdQfuUVkwbu6pc
	 b7h+cLblv+h+OYirkK1O872loHh9L8GygRq1CGA576N4d+8yNo8cZqDtrEB0+qkwz1bST
	 YBoaacjNBAAsTEGvGgsO+yBnFNqZyroiW5Aab3KSGhBDor/D/GWWtpNwzZXTcrDxSGULV
	 leO6ndxYzWK1u+pbXUVidETIJM533p8di22zDBGrUfGb9AQrR83UWs8AMm9s20w8CJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OiGX0U6s;
	arc=none smtp.remote-ip=209.85.161.42
Received: from mail-oo1-f42.google.com (mail-oo1-f42.google.com [209.85.161.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 828B2606A682
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 21:39:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 828B2606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OiGX0U6s
Received: by mail-oo1-f42.google.com with SMTP id 006d021491bc7-71ac9e15640so1668122eaf.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:39:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797025143; x=1797629943; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=we7V0sUvj+LvQfBg78+D1s8kl1DRA2XzjNUwaf+OqQQ=;
        b=OiGX0U6sHX0EWtmCA320SisvUtqazc/FUbv2emzHStlXNEGq/xOYG3deYrzhGrRASY
         Tx9GZAALW/REWmCCpIrBdp9Pr6ZAtVMFH59KKcO1K+KTFf0gE0IWQFNHoKO6H42rCtuS
         ej8FiSUEyf3dzeC9fQhYyw5wwPmal8Ueg68QpA5JbLAc3RrYFwiQk/0k6cxDA5yvumPU
         pSGXwbrj6HlR3710NUUrfKO6DYsoIL6FBqzxLxJuIDqKUarBRm5jFVabfKnmE5Nbdrpf
         zjq541pa6mz6nl+8aeJ0JdS0vCZqdnKlcHZVZyExLg6cePTyXlB9JnUyZ3o1+LYsiiJe
         ik0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797025143; x=1797629943;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=we7V0sUvj+LvQfBg78+D1s8kl1DRA2XzjNUwaf+OqQQ=;
        b=zlUg0XT/1mZPeuE/sBYZU1sofAfx55fePTrmQpfEGAV5YOmYSZlU/MKypYmKulfrCg
         9rGrn3Xl22zXl9mZYJKyAi3FgZDmYR1quLd7o2ctAK5JtJ5Usz+yiPnmrE8+PtQIPKD4
         NrZSfhyHAtjF2wGr8tMt7nOiGQJ210BPR/NzYrjXfUDOTAmXjwXhZVqIoucXtAkv4DZl
         hrp5PLCqc8h2cSe8rTjdz92AambEIcEFHsMbdOjNCHXyCSaT2Jilbzr22ajshS21bJaU
         YdlNZyehad39H8FV8P0J0cdbOFY3K9D3fKL+XT4fPCLEqGv94jBIb07+UaBvptiz2hkg
         o4iA==
X-Forwarded-Encrypted: i=1; AL+hErHKgjmneFUsAjTLFP+p23G1UJVOtqYYYRbuGVCEx8kSuZa4nprS8jJxdSLWjmjZYkpNUNDBSB53CZd5vX8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/mWeDnlcYBLWIWwnx/qixORsS9Hh5lbyKpwpevgnWTKUTUNNLa
	OJ4b7VcDjdfAo3YyHue/3rTEnf3IoUgIOQ78igHRgAu24/jyc2F+IwGC
X-Gm-Gg: AZFdTZe+mDx1dDH+Om/5oRy92YxKmnvNCQ7eoAWguRqLC3EqS1o+jmEs/EKX7Q2LIVo
	CfA1YnuICgcWxDyVtRpAYEdtKLcFOOZCfr5bh72gDi9ZRF+rBXUC6vJKSl0VEnUIdCKElCRHiYr
	Pqh3iNAnRTR28HuwVlCU+snSQoHjroX6ePi75SiX8NSedovIr0U3DJdJp7mRePPyWUiS1yVAzpX
	gl63jkZ1X3ntcq5DxG/D9YbOU8dfU9CgVUBI+8WMCKZ/pG2ZP8vcVqkateNYWXlTsKCZsEehtj1
	9lLyGxbS7pVSz4naFnSIqifTcC7ci+k08QT/WofwksOFd2zSrtONM7mbUROrx7cCmxIf/wQfcQP
	Bmru4IbTQVMeUA8Gh1uG5uPc3TB5Suyj7aSDaGsT1qbDb9xtXZJq/4JtvrNLaqg5Pgk66wyGS4f
	0zEJF16LARJnmzT9KEJiXIjbkR3qHG5DsLXit9/VgELKDqbDdjQFIClTA6GhSMHQnmK8g4s+g8V
	6fKOxyl7LA/vTlVF4hdUN4IQ9mR6Uy6HWyfVBPMLo6OB56DX+Lijv1r3RnsnfWLnmo3WxDgkg94
	r5+vMBdStC47GIw8xX3LIAyKDymEs4E9mC5aSHBip2Gp6mbi3rEMrnpyK3Mc4kaLT02lc6R48kh
	EFWKeY5XXOhgp0V+FF2D0lbBDQeW8vrP9mO104aFMtMAYIDqM/wK3EaN7UPFZKeZQ7AjV
X-Received: by 2002:a05:6820:221c:b0:71b:b200:2532 with SMTP id 006d021491bc7-71c4cfbf051mr3361342eaf.81.1797025143541;
        Fri, 11 Dec 2026 13:39:03 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5aae08d3sm517988eaf.4.2026.12.11.13.39.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 13:39:03 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Juergen Gross <jgross@suse.com>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>,
	Jan Beulich <jbeulich@suse.com>,
	xen-devel@lists.xenproject.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH net 2/2] xen-netfront: keep the TX slot until its grant has been ended
Date: Fri, 11 Dec 2026 21:38:32 +0000
Message-ID: <20261211213852.642577-6-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211213852.642577-4-oss.patchbox@gmail.com>
References: <20261211213852.642577-4-oss.patchbox@gmail.com>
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

xennet_tx_buf_gc() clears the slot's skb and link before it ends the
grant. If the backend still uses the grant, the device is disabled, but
the slot no longer points at its skb: xennet_release_tx_bufs() skips it
on disconnect, and the skb, its pages and the grant are leaked even if
the backend has let go of the grant by then. Clear the slot only once
the grant has been ended, so that xennet_release_tx_bufs() can end it
later and free the skb, or leak it if the grant is still in use.

Fixes: a884daa61a7d ("xen/netfront: don't trust the backend response data blindly")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/net/xen-netfront.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/net/xen-netfront.c b/drivers/net/xen-netfront.c
index 18e71ffc4193..14fd228b442f 100644
--- a/drivers/net/xen-netfront.c
+++ b/drivers/net/xen-netfront.c
@@ -429,15 +429,15 @@ static bool xennet_tx_buf_gc(struct netfront_queue *queue)
 				goto err;
 			}
 
-			queue->tx_link[id] = TX_LINK_NONE;
-			skb = queue->tx_skbs[id];
-			queue->tx_skbs[id] = NULL;
 			if (unlikely(!gnttab_end_foreign_access_ref(
 				queue->grant_tx_ref[id]))) {
 				dev_alert(dev,
 					  "Grant still in use by backend domain\n");
 				goto err;
 			}
+			queue->tx_link[id] = TX_LINK_NONE;
+			skb = queue->tx_skbs[id];
+			queue->tx_skbs[id] = NULL;
 			gnttab_release_grant_reference(
 				&queue->gref_tx_head, queue->grant_tx_ref[id]);
 			queue->grant_tx_ref[id] = INVALID_GRANT_REF;
-- 
2.56.1

