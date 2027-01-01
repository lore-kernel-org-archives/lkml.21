Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798762528;
	b=FxM8Q6V3hggZx74sXrEbpWLZJFJ3qDcosF+Am0cxVlhygSzP9p29PDqF63Ih+vRRatrr
	 Ncs/cqWnV+0IQnxNXF+xyj0X4Fnm+7seLbcKT2kaAq8GuwadLQulzGhMQM3Z/C8DpVWUF
	 StOiTYanSxTJojzsDXboxPAJ26yaXXsEl6FcIzGK59TEj8/zITtAA0bgbFmEv1JZ4rv+H
	 ZEmi+mEsmX5bZXX0UZeF8yfaUI3KdYbcTy3ZLSmVjDHusyWwtSw+Fz/VoUpBCRR5fqHUR
	 A2tIHdd0R30P/47DyQwqJnHK9mKmao/0NK1hOvIBvEu+Ts+eZwQNqK9TI4RmSOrnl9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762528;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=IDg5+kWVqSfutGFO06g1IvpHDT4qTI6MG4NauS0st+A=;
	b=v3NoJ1ZuUihQEo7x2YiNRvZ9ek9Dvptd5s1tNqvlvAnDJH5YUHMg419BqgFOnBjrbgxd
	 QRjkzaFXRWOUc5lWmWs42jcDSvwsETcox8E2e+VzUQSgAn/hpCWYcxlxxbOgpnqn33amV
	 qS8Zse/IsVCULP2+F5TZUCFnzYL6m2JlUoTydVEV/vcQqYa+6L9VoPwQaAAxG/TK4GwGw
	 4dObPf9TF0gMn3ALQ6AdIhj3rGGnz09/mDg2oXnS4Mo/byJd9Naz5oJN6p0KySviWMcfS
	 xRPagFXiehSL5mNeWF1BQpB/PDqoVY0xz1zgGBZFYSYN43bN0Zw4UzS6tJkG5lNHagg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t7gr8zTC;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4C67606A683
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 00:15:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4C67606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t7gr8zTC
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bf4c2d96e1so2324955e9.3
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 16:15:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798762526; x=1799367326; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=IDg5+kWVqSfutGFO06g1IvpHDT4qTI6MG4NauS0st+A=;
        b=t7gr8zTCkZu1r6fu1Q4+31LMJ4CN6sYrbJcn7/TiIzbW+r2THvRHKpbt+v0EY3UWK4
         uAd67GG5fbl+vNtLomoz3EN+arz5qAOho5jXX6q1FuEicMAuT6gEbQfglJhgTfX49T+X
         h+aXwfXR4WKVZQYzfMMclxGWEQhUeuXJP1ivVZ2lFUqbg/KcDzXXPVKjxTm2HQZglJ74
         V9a0q6mVNtiKhMNf7WMqAYqfrTvKAFSAcqVc0fWIGqWUFXC553zHFdjjeX9ZJymbO5Q/
         F2Hhk3UC3VAfNY8P+57EzyIDetMF6CriZUaTAmaJoPBEupjicSdvqr2WFTTKa+2YU+B2
         d9uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762526; x=1799367326;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=IDg5+kWVqSfutGFO06g1IvpHDT4qTI6MG4NauS0st+A=;
        b=CBk8bB0+jhrBwEfoki/N5z0moa/Q31CGCybAqD3DkL5BrFBftsuqbdKB4NmrQzxhcx
         F9V4shM7OiSeWKaMnzMPW1Gx4eoeK99TA+yH2DhRPYC42E1CsBswXcaCUGNYRqMIrZ7W
         BmXaKNq08qoxQv/sWUZdfJrzToJyOV/JhbHiRzoJMNERgdv8zGtMlG0pMxqySIAo2t17
         DbkODUWFPb2eI0QMlc6h7hdem9wu8M2lM+RWvGKYawyCYfrNqFywFyp2fpeAl62w7zyX
         xTydGhUcTrYkiIp0rMtfS18l2jlGsQpI3Uk4iXIZ14h7jLpzyhWk7JSdyMEA/EigsiLd
         i/0g==
X-Forwarded-Encrypted: i=1; AL+hErEMiKFOs+n8x4+7CUA5s/AnIQnb30Eqh6iRYfd5JgMCDbuM5Re65PdJny0EE/uyPGi20alzEPQHXj7GiYI=@vger.kernel.org
X-Gm-Message-State: AB4q+uE58UTHHCIArBVRm0T7cJbjGKmCees/ipz4k6w9CdNDQdsovlBs
	oCYYf5MtxU1/s84S3g1H5kmJoCs5kxnzHMkW/DhMzf0gJJIvjMifPvvv
X-Gm-Gg: AZFdTZcO/0ylgUQvMVfiXj7oqAvNsrg+hBeSm/Q4ELEhHB87Ak9apn5kaumqEDm0X0I
	od0l+Rxuk5PzUMLM/j3dhrJ1VmrSRRXJnZLntE60GlMCCJ4e3awcJaO2daPlNHBDRKFONZO9wvt
	EQO4B4wSotoYhRMtqeOkOJN1hHc6C5+5I6JmoBlNDCFTFvW3pANvcL79TaicmZCNYr6ofZ+QOhk
	eOVVVmTOJr1wNZHrS0zvLALTBgLAYA0SC4I3DaA8toiq+yG3B2tO8aj9vJbq0HDewkjzuodJhY6
	SnG15pdu68buRQc6CKub8xRxUIQjgYrCVhsx+3u6bV6rUouCFX2lzJNjqHqQQpYbpYBi+zc50NG
	aQKYYLhEoMQ5Qezs99rLOHwnAoUc8Iz8bC02436xuweGxXRVrIGA2/tNr+AEvsMfZjycn9ht+Xp
	yoCc1t6ml2zFoTXqEMA/ObEk54ZnTT9mPeVXMqNGkSvS/sSK+yaNkvFcXatbfxIr2PtNvGj9Und
	IFy1igq5qEr9AV6mzp8nqnMtvWSOwuLfoXxbtwc0i/g9pN7TPBrpMmWln0cxbimM7wz/z77my81
	xxznwQyWXcdpZ8vtO3ZRxGY6qZk2M6rGNIfI8TyJVDVj5/nCy5zgQ9VCdw==
X-Received: by 2002:a05:600c:8287:b0:4bd:813f:5587 with SMTP id 5b1f17b1804b1-4bdcf8b5828mr496710525e9.21.1798762525859;
        Thu, 31 Dec 2026 16:15:25 -0800 (PST)
Received: from [192.168.0.13] ([24.133.120.15])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13ea99db3sm56732668f8f.45.2026.12.31.16.15.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 16:15:25 -0800 (PST)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Date: Fri, 01 Jan 2027 03:15:19 +0300
Subject: [PATCH] xen/gntdev: hold priv->lock when dropping the export
 reference on -ENOMEM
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
Content-Transfer-Encoding: 8bit
Message-Id: <20270101-xen-gntdev-dmabuf-lock-v1-1-79192d4b1a96@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqEMAxA0atI1ga0guBcRVy0TerE0SqtiiDe3
 Tou3+L/EyIH4Qif7ITAu0SZfUKZZ2C/2veMQsmgClWXqirwYI+9X4l3pEmbzeE42x9WVhtnGuU
 0EaR4Cezk+I/b7nXczMB2fW5wXTfZfKZtegAAAA==
X-Change-ID: 20261230-xen-gntdev-dmabuf-lock-3cabfb92fadd
To: Juergen Gross <jgross@suse.com>, 
 Stefano Stabellini <sstabellini@kernel.org>, 
 Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>
Cc: Wentao Liang <vulab@iscas.ac.cn>, xen-devel@lists.xenproject.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798762524; l=1553;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=6As5XC/QjBtZKkdMVn2rwlgBiF7ndTITVQK2agfcqHI=;
 b=Uv8ZMYh0GpYoKjE+QRG++fsDjmn3qT08mpVuCr/BKSQT3JQPA2N48dK5PAXNRZX67vK8D5wcL
 tOM36zAGmEPAbGvXNya3ir6OXBdz/KZYrTNpudtGhSQo7tSoQ7PGAue
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519;
 pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=

dmabuf_exp_release() removes the buffer from priv->exp_list and walks
priv->exp_wait_list, so it must run with priv->lock held. The error path
added to dmabuf_exp_wait_obj_new() drops the reference without the lock.
If the dma-buf was closed after the lookup, this is the last reference,
and the release then races with other users of both lists.

Take priv->lock around that kref_put(), as the other two callers do.

Fixes: 6f165abe2b40 ("xen/gntdev: Fix gntdev_dmabuf ref leak in dmabuf_exp_wait_released()")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Orkun Emin Sarı <sariorkunemin@gmail.com>
---
Needs a failed small allocation during a concurrent last close, so the
practical impact is low. No reproducer was run. Build-tested with
LLVM=1 W=1 and XEN_GNTDEV_DMABUF=y.
---
 drivers/xen/gntdev-dmabuf.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/xen/gntdev-dmabuf.c b/drivers/xen/gntdev-dmabuf.c
index df1883aca8..f3584a3830 100644
--- a/drivers/xen/gntdev-dmabuf.c
+++ b/drivers/xen/gntdev-dmabuf.c
@@ -97,7 +97,9 @@ dmabuf_exp_wait_obj_new(struct gntdev_dmabuf_priv *priv,
 
 	obj = kzalloc_obj(*obj);
 	if (!obj) {
+		mutex_lock(&priv->lock);
 		kref_put(&gntdev_dmabuf->u.exp.refcount, dmabuf_exp_release);
+		mutex_unlock(&priv->lock);
 		return ERR_PTR(-ENOMEM);
 	}
 

---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
change-id: 20261230-xen-gntdev-dmabuf-lock-3cabfb92fadd

Best regards,
--  
Orkun Emin Sarı <sariorkunemin@gmail.com>

