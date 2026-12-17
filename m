Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797545737;
	b=wyWmm1iBKxVw5JlNNZRnmz0oZr4ILpNOQNX6MV5hENfyVELWASBEcNb6/l4/8eHuN+jY
	 10EBwUCB5UPCBAd1FrbCph5g7zh7aTAF2OzIMf0meFH+IYivpZWWsq0z1yeXmAkIjdL/Y
	 BN1WIoWMNY+pRBl9hgotdyUQW5HCB9tipqv45+BVrk0W1S5DAdBK+dNASSMrMaSW85wkB
	 BqYBpHVNZ9TGyJSwqVybxsehc45rWxVC96ebvGP/y9q0ghdVEawWTKkwZiOZKnB64zj4g
	 8U8xqLNLblCrgzYfY+9YdnbS7nCZqeNQ/Zm5Xr75XEDV4abDRzdC5LsMfDwCzzn0D3Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797545737;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Mailer:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=8jyYwdmW/pdyrqxEYHJ5AUki9z9JF+ng0u8tEBjfHDg=;
	b=zMn5Kd/RzJd9KVEbY0de59Kk0EZ8ZvEjILx3M3Pyq/GtlS8XTvNK/p6ngTfkvpSMby4c
	 JYVk3rtr28pqYhclFP0RJNXI/towgscrv1PXwGqiAnBM35GC4Hk1vxBPEZRn5n4TFqzc0
	 Xsqq/3h/X0BqN3+vgk8oZuvbY0NtuwFqF4Qi1AHT/FKCsMgb4Y/nz1cBjcuXyQSsAiOWq
	 /m/EgPxxUS/H4kZG7GqJxCy8K96LQnsUvAavYGGu8f0EI4Xer8QwxexrjeOlBuKpLjPXY
	 r9ShslcWtEVZ5ytEUdUQV5fTrqxy/meSxvmL0ULO8T+ZlepCNHl55Vv1dquUsT62iuQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pqq4CS2Y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE3FA606A331
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 22:15:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE3FA606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pqq4CS2Y
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b931543721so799185a91.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:15:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797545736; cv=none;
        d=google.com; s=arc-20260327;
        b=XWZ31hzHuyqVmoPWcvKyzfrDCNywAUDNY2T2g0EY8iawjqfeDBGupxGrIhBD8RttAw
         PFqxamAWcFKNtWNcDSAR0KYq4efeVtzZkneEHXENRFn2V6t+GiwgXMZl+eTWQ37JD8rW
         +16wg8HSRbj/od6ZGNTtR94edZI5lV3jD6Ham0uMnepAdPAyBxCv+D530Ic004zMroXL
         XuAPJaKtrXRYXJQ+IhTr0G/6/uxBrOQqnGTD/PDnClDDDCLxK00GGaGkKXKKuN7ELG32
         m7Y1beWAG2Roa7YsNp6OdlUasPkWRDAUIiuoC5teWXqyYpN46rDNNffSMOWNz+ZSgD7/
         BciQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=8jyYwdmW/pdyrqxEYHJ5AUki9z9JF+ng0u8tEBjfHDg=;
        fh=bq8VlJLSSv8cy8VZlAWAuCWdR5lxqhgLqFYqpUcEs1E=;
        b=VQlD+oUuZ0mTKQN3pflvg+3bCxcedJ29HpxgmwrhyNpgFf3m9dLMmLkCNjZ3BwzESS
         qiw7YRkhp4wKIPUP3iMEo0pTWS+1YC1gfnjDfeOBkkVSsa9BC9aI8ai824xIJ/Fm6Vr8
         30oKqY/TCxTyI9ySSpZdXuKpF0B8fjYE//ERfqLTDK8HQPa0Q3YPIM0/ZXtLUfqhWpK2
         fL9r71YoiVGhSi6KH7SHzjwfDDVep2XNf4q5jZmttYra9qgT1vJLj+bl5+QoU/IFu8KT
         7mROk97aLoQghYD37vonaV7kgWhCx15vPlZMner6KMJklJvzDrjuvLVzhZC2CaQ3dICH
         20dw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797545736; x=1798150536; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8jyYwdmW/pdyrqxEYHJ5AUki9z9JF+ng0u8tEBjfHDg=;
        b=Pqq4CS2YyHc2voiqHnIqa8NidtuhdwgIaFUIBTRxL1BPWL1dH1ZddCCCfxLaxqzZUQ
         5Zpx0Zq93i6BhVrUDnXpDUQrTl9h+VxxOZijUA6CHwhh1XhB6TSenK90TwjwiX+5wAP6
         qxDOvN+sscTXFkqo5A3VhlK/WLjnCP0QCyFN3xTuqVl0u8FH6vbzH7luRe2t5TumNoKI
         wX5mWVPQpf+9Hl/9Br1Bo1L2STGYcZzos+6Qk8Fr+tIjffYbbwnb1id25oKBMewPbQoX
         aaH5AAQWOGWAkQIk3B7YOHFklo1dMbUq4D6//ThsZ2CzC6wpc2r/AMf/Q+Htyg90/XzB
         ll9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797545736; x=1798150536;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8jyYwdmW/pdyrqxEYHJ5AUki9z9JF+ng0u8tEBjfHDg=;
        b=pooHGAuPZbfP1gmiWytFCwavY1q/PB1PzclwfbNK2M6DXyJNMyyp/zPfFw7BHxj3yh
         Np5uJWxCMjzui585FPqx0xDNf0CpqauhyRve0iYB7buw8iECYHOG4lDYB81Yfv0ENC3J
         uv8SBxI6t9VlaAQW+iPUzrOwL6WY+xfxbPma53TJs6WclUUZvbF7Py6ioE0ZyA1f1zzB
         mmDPH5ulyP5TNBTW0xd7bKdut7pXMJ4LtPKoRvB75VEyA8g0xp9pbzqyj2te4WqflXui
         n0RnxU8bo8IvKuChrVy3NFIuMFo0KH2dgCyl3Y5rWBSAvY2NQSTJ4j1TF874+oTUa5E1
         WvhQ==
X-Forwarded-Encrypted: i=1; AL+hErGWG7EyvQ/QbG3lOzmzJnBjlQLxl3e931vaT1fVT4bfkvB4jrJbdulPnoT6Lcae5yKGhsH1xvl1t3gPOCg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHS+BwotuCE3a4uNwKaMU2241ppl/Kj6yFJiEoo7H6PwjihdGu5
	rqcUfsY9seWgtOWJFzVJnjbXHsuvaYkt1zlL6V9Wx9FcO5pk8t51b8S7ajlLcmjCcv+6tF1KOjA
	AQHAp92m0tPRvZqxr9cKBjUcCa4eLCkQ=
X-Gm-Gg: AZFdTZfwPzNQlNO1+tmTXYhFQ4BhRv2owHO8CKdDE/4kUMAu5X2ULFlSyD9v+9uT6rY
	aFB1Mvs91hU+wUXXedmxazqsAlSfeDpIUzNl8I9LAS4ZWM4n4b/LCwzDrWggG9zhrwKHJSXUhD6
	M82oEqQq/GtaAyabr1iHmNpdN+j+GpkpmbhwIgTSPGYR+b/FfFjCtxIutWGjZpxrBQUDFQ+oXqY
	Xgic16SFULvqU4eMl+gRHo1+yDKOU8ONHnkgO2Jp7kYXDxiDa/qPdnQ5XuNFUIzNhSeMW+I77Al
	/FFkg8ypR+6LZwD5IuJnk44HdV9AclgvRRVeQZr9QY/MGetcmFlRUuJPdHckYQuHxZIO3CSs7Y3
	/DNnkryLjNJVtpxRLmEcwq61BpWvuxjRY7VsQ7CKlcDeFPID9LkbR/1F45i6l/MS/1sm9BSlSuD
	yTKwTp
X-Received: by 2002:a17:90b:2f0b:b0:3b5:776f:b4e8 with SMTP id
 98e67ed59e1d1-3b98f6decd2mr71315a91.65.1797545736284; Thu, 17 Dec 2026
 14:15:36 -0800 (PST)
Received: from 697753085301 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 14:15:35 -0800
From: Jialin Yang <zeshimengxin71453@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CAJ5MVFLC4jO_y3jLg2GEfLiUfBrrajr1hdxc_zKnzdx+v8UNPA@mail.gmail.com>
References: <CAJ5MVFLC4jO_y3jLg2GEfLiUfBrrajr1hdxc_zKnzdx+v8UNPA@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 14:15:35 -0800
X-Gm-Features: Aa3M54qOCMbuAQfjCO2-MAYnsdCukMwjPE2KBxrVVaRbFYQZfN9K9YloChz2dwE
Message-ID: <CAJ5MVFKLGvT-001BqJPoSZM7cScd2mNL0PTMvj3LJCubhV8Onw@mail.gmail.com>
Subject: [PATCH 2/2] misc: fastrpc: release unused remote heap on reboot
To: Srinivas Kandagatla <srini@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org
Cc: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, Arnd Bergmann <arnd@arndb.de>, 
	Jianping Li <jianping.li@oss.qualcomm.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

fastrpc_init_reserved_mem() assigns the Audio PD reserved-memory region
to the DSP during rpmsg probe, but driver remove does not run on reboot.
If the Audio PD never received the heap address (audio_init_mem is
false), a warm reset leaves the XPU assignment in place, so the next
boot can hang when the HLOS accesses pages still owned by the DSP.

Register a reboot notifier that returns the region to the HLOS and
frees the DMA pool allocation when the Audio PD was never initialized.
If audio_init_mem is true, leave the region assigned because the DSP
may still be using it.

Detach the cached region under cctx->lock while checking
audio_init_mem, and recheck the region under the same lock in
fastrpc_init_create_static_process(), so userspace cannot start handing
the heap to the DSP while it is being returned and freed.  Unregister
the reboot notifier at the start of fastrpc_rpmsg_remove(); the blocking
reboot notifier chain serializes unregister against an in-flight
callback before teardown clears cctx->rpdev.  Register the notifier only
when remote_heap_size is non-zero, so channels without a cached remote
heap do not register an unnecessary global notifier, and unregister it
conditionally when notifier_call is set.

Fixes: 9e47ad9c562e ("misc: fastrpc: Allocate entire reserved memory
for Audio PD in probe")
Cc: stable@vger.kernel.org
Signed-off-by: Jialin Yang <zeshimengxin71453@gmail.com>
---
 drivers/misc/fastrpc.c | 56 +++++++++++++++++++++++++++++++++++++++---
 1 file changed, 52 insertions(+), 4 deletions(-)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index a0249f101..a95c5429d 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -16,6 +16,7 @@
 #include <linux/platform_device.h>
 #include <linux/sort.h>
 #include <linux/of_platform.h>
+#include <linux/reboot.h>
 #include <linux/rpmsg.h>
 #include <linux/scatterlist.h>
 #include <linux/slab.h>
@@ -326,6 +327,7 @@ struct fastrpc_channel_ctx {
 	u64 remote_heap_size;
 	void *remote_heap_cookie;
 	bool remote_heap_assigned;
+	struct notifier_block reboot_nb;
 	u32 dsp_attributes[FASTRPC_MAX_DSP_ATTRIBUTES];
 	struct fastrpc_device *secure_fdevice;
 	struct fastrpc_device *fdevice;
@@ -1624,6 +1626,11 @@ static int
fastrpc_init_create_static_process(struct fastrpc_user *fl,
 	 * initialized memory pool.
 	 */
 	spin_lock_irqsave(&cctx->lock, flags);
+	if (!cctx->remote_heap_addr || !cctx->remote_heap_size) {
+		spin_unlock_irqrestore(&cctx->lock, flags);
+		err = -ENOMEM;
+		goto err_invoke;
+	}
 	if (!cctx->audio_init_mem) {
 		pages[0].addr = cctx->remote_heap_addr;
 		pages[0].size = cctx->remote_heap_size;
@@ -2641,7 +2648,8 @@ static bool fastrpc_has_dma_pool(struct device *dev)
 }

 static void fastrpc_release_reserved_mem(struct fastrpc_channel_ctx *cctx,
-					 struct device *rdev)
+					 struct device *rdev,
+					 bool skip_if_used)
 {
 	unsigned long flags;
 	void *cookie;
@@ -2650,6 +2658,10 @@ static void fastrpc_release_reserved_mem(struct
fastrpc_channel_ctx *cctx,
 	bool assigned;

 	spin_lock_irqsave(&cctx->lock, flags);
+	if (skip_if_used && cctx->audio_init_mem) {
+		spin_unlock_irqrestore(&cctx->lock, flags);
+		return;
+	}
 	addr = cctx->remote_heap_addr;
 	size = cctx->remote_heap_size;
 	cookie = cctx->remote_heap_cookie;
@@ -2693,6 +2705,29 @@ static void fastrpc_release_reserved_mem(struct
fastrpc_channel_ctx *cctx,
 			       DMA_ATTR_NO_KERNEL_MAPPING);
 }

+static int fastrpc_reboot_notify(struct notifier_block *nb,
+				 unsigned long action, void *data)
+{
+	struct fastrpc_channel_ctx *cctx = container_of(nb,
+			struct fastrpc_channel_ctx, reboot_nb);
+	struct device *rdev;
+	unsigned long flags;
+
+	spin_lock_irqsave(&cctx->lock, flags);
+	rdev = cctx->rpdev ? &cctx->rpdev->dev : NULL;
+	spin_unlock_irqrestore(&cctx->lock, flags);
+
+	/*
+	 * Driver remove does not run on reboot. When the Audio PD never
+	 * received the remote heap address, return the region to the HLOS
+	 * so a warm reset does not leave XPU-protected pages behind.
+	 */
+	if (rdev)
+		fastrpc_release_reserved_mem(cctx, rdev, true);
+
+	return NOTIFY_DONE;
+}
+
 static int fastrpc_init_reserved_mem(struct fastrpc_channel_ctx *cctx,
 				     struct device *rdev, u32 domain_id)
 {
@@ -2893,6 +2928,16 @@ static int fastrpc_rpmsg_probe(struct
rpmsg_device *rpdev)
 		goto err_depopulate;
 	}

+	if (data->remote_heap_size) {
+		data->reboot_nb.notifier_call = fastrpc_reboot_notify;
+		err = register_reboot_notifier(&data->reboot_nb);
+		if (err) {
+			dev_err(rdev,
+				"failed to register reboot notifier: %d\n", err);
+			goto err_deregister_fdev;
+		}
+	}
+
 	return 0;

 err_deregister_fdev:
@@ -2914,13 +2959,13 @@ err_depopulate:
 	spin_unlock_irqrestore(&data->lock, flags);

 	of_platform_depopulate(rdev);
-	fastrpc_release_reserved_mem(data, rdev);
+	fastrpc_release_reserved_mem(data, rdev, false);
 	rdev->dma_mask = NULL;
 	fastrpc_channel_ctx_put(data);
 	return err;

 err_free_data:
-	fastrpc_release_reserved_mem(data, rdev);
+	fastrpc_release_reserved_mem(data, rdev, false);
 	rdev->dma_mask = NULL;
 	dev_set_drvdata(&rpdev->dev, NULL);
 	kfree(data);
@@ -2933,6 +2978,9 @@ static void fastrpc_rpmsg_remove(struct
rpmsg_device *rpdev)
 	struct fastrpc_user *user;
 	unsigned long flags;

+	if (cctx->reboot_nb.notifier_call)
+		unregister_reboot_notifier(&cctx->reboot_nb);
+
 	if (cctx->fdevice)
 		misc_deregister(&cctx->fdevice->miscdev);

@@ -2946,7 +2994,7 @@ static void fastrpc_rpmsg_remove(struct
rpmsg_device *rpdev)
 		fastrpc_notify_users(user);
 	spin_unlock_irqrestore(&cctx->lock, flags);

-	fastrpc_release_reserved_mem(cctx, &rpdev->dev);
+	fastrpc_release_reserved_mem(cctx, &rpdev->dev, false);

 	of_platform_depopulate(&rpdev->dev);

-- 
2.56.1
