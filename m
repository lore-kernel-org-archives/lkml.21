Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798498078;
	b=W0d2cxp+xg9QceF0efnixkDrvd0CyyXtxA3tOUj4SbShEUKIwEBbzs4pw7/dd/bnM1vn
	 XHu+7BfpjRiwzNquRwKYVmQa06MHFWPJfegYtAFaPRCHDyTSs8ulFixoctCPKNQU77AsR
	 aG4lpcf0UYMoBb5ieylQ6AKROEG9Bn9+SzDm72WNPeWGwNYlOUhdu5dt+kQTnvA6zUfgL
	 T20Ix5bAsDHFAwVTzFKamRCcvYeVUImSh92+sGx5AhJqd3HNyxYO6kF64JMaXuVRfm/97
	 G7kCTDCYidiQlxvFLCPbe7853/zM78+7lShNkakF77IhRyzAwFUp7PZ2Pm2owJtZ/fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798498078;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=kTGhsPQqmukmVgqzgZjlLxBtil3QPF5AX/CmVq1C0GQ=;
	b=g3U/2fA5cItxrobNljjJE7XVD1EgFabQ4JiGfEM9T3Lf9Bbs3eOuNTIGXNT/347MdPeP
	 +ual71aZhkn/zim3Ekln7v3kEy99nvkOO4CuQDABc7z++E4ZZJMl+a0LGP+NxwohS2V3F
	 jJ/pXFw2qIz0y/oWk1NvMIzLDVSj0S0onsj/AFWpyUNhdFbP/GxFx9IuUeYzYZ8r/5ryj
	 sbFTSOfZBx2F2Ynm43YKbflSGs9yr0THn397Kxhg99z1zs5BtEqQuqm+3VIbrcwb9Ifas
	 c4RZZ2mykVpyW5fntLseHoWJ/vA46e7W0c4FTHZbxRmuO7jE/jkQzQybpx2qcnyNciQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=KAUMr9d1;
	arc=none smtp.remote-ip=209.85.216.99
Received: from mail-pj1-f99.google.com (mail-pj1-f99.google.com [209.85.216.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5829A606A684
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 22:47:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5829A606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=KAUMr9d1
Received: by mail-pj1-f99.google.com with SMTP id 98e67ed59e1d1-3bbdb234b1fso2250489a91.3
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 14:47:58 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798498078; x=1799102878;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kTGhsPQqmukmVgqzgZjlLxBtil3QPF5AX/CmVq1C0GQ=;
        b=gI/icGzCeK3QWsPhMUGD4xyER+onUw141ahwA8UaYRb1cNdby6tv9UD8vX6wBShwrO
         rRv756IxVPmyMD7nsZfaG2CA5+Ueuhm33oQGL3BPhsYFALL5Szl4+aIGtTuXAXwiiCor
         mxli2lXEgwTJ5m0l5vkDtf4otwpgFe2C1sdf1v1fKvJ9YajpcCFIAoRwKbP2bTzHwauv
         95JEERf7kF2/0vtVJ8gJYt7NZMGgJpdLLVxBNfYO/DXme/aLy6FLDjJs+SEyZjR6zL4R
         NBqYtdGwyjWY6fWblTw4V8rqBlL2WxZ8Q2UvVrXnkD06E9uy5HUYe6BxQjm3GTNmyHvP
         zsag==
X-Forwarded-Encrypted: i=1; AL+hErEeRslrr7vn/V4vo3Ud1jY94V4+SJsdhDjhoGa2b42MOPFRyXTVrccdQ+1puvGyWtEPXedaNKxlDoDY6U8=@vger.kernel.org
X-Gm-Message-State: AB4q+uE4/ZY4yCjk4Q+iYDCLdbLHHPyR/KDrlFfu+q2leGlk4NFJB8X2
	sRgSb3qvDc0UGmZK1L5rd4/Ee7uIJxHGRlmGrRqyTN1X4OOgO7tuOQJNKnO5NV3HV2ahH8B4vBh
	RH7oIf9qMEh/CrPLzeN1odIV4yDpOhTs8M25DJkwfd2EcH020cniBCXRHYTOAJMulA9J69s35hH
	tM8DYx6yO2/nEJYcy4tK5uFBZPHG/5cNxHTHD1/YpsfzGykznsjlAUQHKUkD+1XmzTsGYqvAJ5B
	9a77VQeJzD8e+/1
X-Gm-Gg: AZFdTZc8iozvvNFKNaIMokPe7Vfsdhg8/Ftn9NnkGxkBAd3oKgltQxj5TYnmATN3H+p
	xILLeyCaEdBake6hHdXMNbxlKnzWE8P2dW152P07+7tC71FcNmG/5gn87Jh4acth9urab6HC65r
	mOxWoW+XEJpIBEFgOukstLAJjG4z+LX5qpbpJqR12mHUp6EifVGIfMM2FiK+n5YmOfeicN2K859
	T2D67pI2t61RE5wNpE1iMQFMP80Thbr1yDHNEQ98rgg1KdCcjk1pyxY9x7NlNahapjdOu9cyvVc
	Q8FoTLHjTHcG6M0WPVqXH3drhn4KqdtByK0tWlGVjuCCkcVymdjUsI7W5iwkDEp2HVfwv07epVw
	riuRiMrb5uVxKpUL8iJUIz3GR+roBu9C6JkKxYilXWKZLv138wkxNCvM3899yKdLJSHHdyOQmTp
	Gqbh0sSzN3JZ3YjAzqMNxHgnM4m/KVRQYw3Xe/Go0L
X-Received: by 2002:a17:90b:48c1:b0:3b9:b5df:640d with SMTP id 98e67ed59e1d1-3bbbbbc6592mr14851397a91.58.1798498077517;
        Mon, 28 Dec 2026 14:47:57 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-0.dlp.protect.broadcom.com. [144.49.247.0])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3bc63fd78d8sm2429770a91.2.2026.12.28.14.47.57
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 28 Dec 2026 14:47:57 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-5604a2e01a6so56141591cf.2
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 14:47:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798498076; x=1799102876; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kTGhsPQqmukmVgqzgZjlLxBtil3QPF5AX/CmVq1C0GQ=;
        b=KAUMr9d1PnbBPkeOOwqSFBOzYMyZxV3R+bEN+9+VSDYdyNzgdzlSOXKp/BIxw0Ua3h
         XnmVM35hfmrkcktkhs3Ajb0IBxoNw8bq4Qz0UWr1Y6kJUoDAQ0EP8gtxeVTN2QSBGz/W
         R3t82YYnbUB2Xa5JzN9Od8t7/qBCL8u9FQqKI=
X-Forwarded-Encrypted: i=1; AL+hErGOt5Hk9xzNYc5FKkJLFaG4eP4IwohdbOOEekWmYdO1k/dRLT0RUJqmFn2DIkIyOJBI56c/rR7Gadmg350=@vger.kernel.org
X-Received: by 2002:ac8:6785:0:b0:560:56cf:4922 with SMTP id d75a77b69052e-5608f45da5dmr277021431cf.24.1798498076310;
        Mon, 28 Dec 2026 14:47:56 -0800 (PST)
X-Received: by 2002:ac8:6785:0:b0:560:56cf:4922 with SMTP id d75a77b69052e-5608f45da5dmr277021261cf.24.1798498075904;
        Mon, 28 Dec 2026 14:47:55 -0800 (PST)
Received: from vertex.localdomain (pool-173-49-113-140.phlapa.fios.verizon.net. [173.49.113.140])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5623f78a111sm23376981cf.14.2026.12.28.14.47.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 14:47:55 -0800 (PST)
From: Zack Rusin <zack.rusin@broadcom.com>
To: dri-devel@lists.freedesktop.org
Cc: bcm-kernel-feedback-list@broadcom.com,
	linux-kernel@vger.kernel.org,
	Martin Minkus <martin.minkus@gmail.com>,
	Zack Rusin <zack.rusin@broadcom.com>,
	Martin Minkus <martin.minkus@sonic.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/3] drm/vmwgfx: Reset the device on probe if it is still configured
Date: Mon, 28 Dec 2026 17:47:45 -0500
Message-ID: <20261228224747.1196706-2-zack.rusin@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261228224747.1196706-1-zack.rusin@broadcom.com>
References: <20261228224747.1196706-1-zack.rusin@broadcom.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

kexec doesn't reset the SVGA device, so the next kernel's vmwgfx finds
it still using the previous kernel's object tables, in memory that the
new kernel now owns. Setting up new object tables can make the device
write cached resources back through the old ones, and unhiding the
display while the old screen target table is still defined makes it
reset that table, which overwrites a page of the new kernel's memory.

If the device is still configured at probe, write 0 to
SVGA_REG_CONFIG_DONE first, which makes it drop its object tables and
guest-backed objects.

Fixes: 3530bdc35e99 ("drm/vmwgfx: Add MOB management")
Reported-by: Martin Minkus <martin.minkus@sonic.com>
Closes: https://lore.kernel.org/r/20261222222511.3490860-1-martin.minkus@gmail.com
Cc: stable@vger.kernel.org
Signed-off-by: Zack Rusin <zack.rusin@broadcom.com>
---
 drivers/gpu/drm/vmwgfx/vmwgfx_drv.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/gpu/drm/vmwgfx/vmwgfx_drv.c b/drivers/gpu/drm/vmwgfx/vmwgfx_drv.c
index 0f101aedb49a..78fa6a59a24d 100644
--- a/drivers/gpu/drm/vmwgfx/vmwgfx_drv.c
+++ b/drivers/gpu/drm/vmwgfx/vmwgfx_drv.c
@@ -995,6 +995,15 @@ static int vmw_driver_load(struct vmw_private *dev_priv, u32 pci_id)
 		goto out_err0;
 	}
 
+	/*
+	 * After a kexec the device can still use the previous kernel's object
+	 * tables, which are in memory that now belongs to this kernel. Clear
+	 * CONFIG_DONE before changing display visibility so the device drops
+	 * them.
+	 */
+	if (vmw_read(dev_priv, SVGA_REG_CONFIG_DONE))
+		vmw_write(dev_priv, SVGA_REG_CONFIG_DONE, 0);
+
 	dev_priv->tdev = ttm_object_device_init(&vmw_prime_dmabuf_ops);
 
 	if (unlikely(dev_priv->tdev == NULL)) {
-- 
2.53.0

