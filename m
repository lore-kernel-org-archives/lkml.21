Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797143645;
	b=jDnzmSKv8VmNpql2InnjXiBkoigVZyu9XKLUGpe37qALde9mxHQK7uYWh0FJLNi/3R+g
	 AWT8+gTWbN206AsodzLaGfIClZgXJ/5UDfB7u3MzNjg4SAqa/r1QcFGW/liMaLrAz5VRR
	 OYVO8iNXu6lid8OOkFehpNPIwHfUItH1ybDmj3xUmkNj+iT1qq6Sg5md5F68I6FS1jHvn
	 7iPp5EdpqYP7TniZBdLL10xfdCkZngIoB3DhcShJllwIOVRGHyRNYQk+DNl2l6io7buYF
	 +E+6FnC3+bh190ap1SORJjiam+KS1aSvJ/KrJ7v+XQ7l313HKOfTIBhgjtwS2MKf61A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797143645;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=P/McvzuFcEYs1XmfKS4JQhnU70br6YbCQXMbWSIdVng=;
	b=wXG3cpzG1YC7ThqNgEBMCcq9DfmA28cs/CadoLDNtz0f4MHycPkB7d+cSYrJlljUeCAX
	 BN47R5TMQ5Hk9S3lP98d0zzuKxfzTYWiyjYpRFhlgvhuttlQu0S7N+RlN2M5iB4thRUSy
	 aQrDY3dk+8ARKGP2IlK/hT3+2N9jbZlOcn/oTxEAhjGavKen7DtEbzJaSpN+VpQpXCzod
	 Y1mMIdDcSyOLOceKjQ4MEVlPCwijECKsuuxTUA7M7eynnifukigwjdHvhLsbfH3Ka0GS7
	 lIaHSBk8dVyoR0wAIzOAri5VgDMrkUyqCaYizp3lEPN6DFOtVh7/o7TFKYdUTja17WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nsRCcPx7;
	arc=none smtp.remote-ip=209.85.161.47
Received: from mail-oo1-f47.google.com (mail-oo1-f47.google.com [209.85.161.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9144606A327
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 06:34:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9144606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nsRCcPx7
Received: by mail-oo1-f47.google.com with SMTP id 006d021491bc7-716c0217635so3045444eaf.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 22:34:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797143644; x=1797748444; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=P/McvzuFcEYs1XmfKS4JQhnU70br6YbCQXMbWSIdVng=;
        b=nsRCcPx7YYSXpwQC09vMPYgkWU2+XLKbfSlPXWYa0jgNk/ECVcL3KWqTK5OHYnh7tf
         qcecUB4Kj7mrjziMjTD5e/L7gTgvOV6OYsw2KAsWYvMmO/KqwfeWHvGK5I3yf5uTB5un
         JCsBEGXSJToIU1aWSqkRMi8joTZpYrffn+petQOhW/Zs+OMLDlDm4pgd+2b4RlR0kh6h
         01tB7xSK92GxnzzFxj9MAlF1hd483vtoRTUB4J7f1BtzXEVby5tcsUuWEFuZU6ayveSt
         t341BFFENrtCiTe0HK562uX7edSmlvn5mWDgMZz36wf2SxuiRLkuWJ5K75nbF4WqMXYH
         zRdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797143644; x=1797748444;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P/McvzuFcEYs1XmfKS4JQhnU70br6YbCQXMbWSIdVng=;
        b=mhW1kNmiZmViudr9KQMpVYth/goTD6DeA8cI6xrplXuuo5vIaXQDylnHsqgbmVhipi
         BVjc31Qf6/KkwGsqMaoMYbLhRnx5KDVqe3sDwpVRz2Xtuq5UGgKIwEP5JM1zeiyUOMyg
         rkypUtuIvmM4ucgeLSckAnEZlasl3j/uMuuRLHeOJx6bE19wPeyrSsbOvbGWHYQMhuEU
         u0mJXyg+1ZXiNa7H4ypUmfKtzLaNYGQPG3Gh7qfNWYTR/R3qSQD4kqrqMrCiyd/wLaD/
         JDOU0wFq2oOmJZ/DRXgbNTWD9DzVIg+laot6brVNPF86/crSdGZ0tYsw7yzY6z7xqC0B
         yDkg==
X-Forwarded-Encrypted: i=1; AL+hErEsdJ4ojaa8ejDPWzssCqQ8dFt+/a6g0gq+SV5tQqIWNkzyGiUDV4xketCUUPpG26X4q054qO/3+8dO98I=@vger.kernel.org
X-Gm-Message-State: APuU4Z/i43EL89JWkk00N15pUIlJ63EJuOwwOU5aOH0ch7urKx51V7OW
	FdXPlivrAgBVjdd3pkeN+N+uN3Mv5x9CyFS8nAs64kZokWxwok/UgVW0
X-Gm-Gg: AZFdTZeFk3U5e/4UvRYHznwyX2YMJfwhD2TiDpmSNkdB1yC5kI+hp8ZDQY+rXdebJHM
	rpy0HIAXRTnCFKrApnhqGgEYOq0AkKZygp1EGJX2iitEuvIBQVfl1FUNT2H+zFy7Tnkz6d6hYmN
	AncQMiAyjZp5IOXDpf/A70jOj89g8M5Gi+gGVihXNj/XXIjUrx7PbTFxqFFc0fv3KLbMdE+BoY0
	pMpVTe1GYGrVS1dvRGG01JdUuc1JhqCFCg2E2DH0JAFqAM68ZPmq+/iIt9KdMGXC2SnBtbI5HOn
	zGzsGwAuQwzmLGHu5dve44gMG3z6QUjg70d0cuMCR0n6LPWvuEHdl1F84RzXSH9yZA99AFf2oUH
	xfc6cwqRAsgLliZBWIkMmm/qGtDOlX/k/xcuTdLCYJcSIEejSJrUZnGNoByu0WaCObc6GTTKpbs
	vC69PEjDREuZppZW33+J/NVUy3dN5Jy4dOForR86JlsidBtp2GWhQOs7hk5pt5y8sQxsg3hCMOd
	v30IEMgiqihi4vIJPaOmHTespYRaV1HcqUq0hysEnFIbwXgxIQFiRvJjbgw3YaYbd0omhpGZd30
	0ZV7vCh2CJabo4v9/YvS2i89IYSZlxPlw2RlgZdxaQ1HBVP7iFmy4PTreIwPDHd6pWtH2NlWV+C
	5jL4oq0ckLbl5p7d7E9vj8YJni618WwnkenH33GSKxqJFhqcuSX+wqvhxd00mXlU71dI=
X-Received: by 2002:a05:6820:2d04:b0:716:b936:7cf6 with SMTP id 006d021491bc7-71c5b7d6fe0mr3125423eaf.4.1797143643747;
        Sat, 12 Dec 2026 22:34:03 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5fc6dccfsm3367703eaf.11.2026.12.12.22.34.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 22:34:03 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Olivia Mackall <olivia@selenic.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Laurent Vivier <lvivier@redhat.com>
Cc: virtualization@lists.linux.dev,
	linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH] hwrng: virtio - use the virtqueue passed to random_recv_done()
Date: Sun, 13 Dec 2026 06:33:56 +0000
Message-ID: <20261213063400.1522688-2-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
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

random_recv_done() takes the virtqueue from vi->vq, which probe_common()
sets only when virtio_find_single_vq() returns.  The virtqueue is live
before that, so a device that sends a used notification that early (the
spec forbids it before DRIVER_OK) makes the callback pass NULL to
virtqueue_get_buf() and crash the guest.

Use the virtqueue the callback is given, as most virtio drivers do.

Fixes: 08e53fbdb85c ("virtio-rng: support multiple virtio-rng devices")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
An LLM helped me write and run this reproduction test.

Tested on 09a36f3815fa (v7.4-rc6) with KASAN, in a QEMU/KVM guest with one
vCPU and virtio-rng-pci. A test-only QEMU change posts a used entry and
raises the queue interrupt as soon as the driver enables the queue.
Without this patch the guest crashes in probe (3/3):

  KASAN: null-ptr-deref in range [0x0000000000000048-0x000000000000004f]
  RIP: 0010:virtqueue_get_buf_ctx+0x2d/0x2360
  Call Trace:
   <IRQ>
   random_recv_done+0xd0/0x180
   vring_interrupt+0x204/0x560
   ...
   vp_modern_find_vqs+0x7f/0xd0
   probe_common+0x31a/0x6f0

With it, the driver logs "input:id 0 is not a head!" and the guest keeps
running (3/3). Without the QEMU change, both kernels boot normally.

 drivers/char/hw_random/virtio-rng.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/char/hw_random/virtio-rng.c b/drivers/char/hw_random/virtio-rng.c
index 45d87c0614a5..24b661fcb088 100644
--- a/drivers/char/hw_random/virtio-rng.c
+++ b/drivers/char/hw_random/virtio-rng.c
@@ -45,7 +45,7 @@ static void random_recv_done(struct virtqueue *vq)
 	unsigned int len;
 
 	/* We can get spurious callbacks, e.g. shared IRQs + virtio_pci. */
-	if (!virtqueue_get_buf(vi->vq, &len))
+	if (!virtqueue_get_buf(vq, &len))
 		return;
 
 	smp_store_release(&vi->data_avail, len);

base-commit: 09a36f3815fa2b8b490d085bd52abe1817fe9b25
prerequisite-patch-id: 640a8ecb80e9f0b97e932e872245fe9c16bbfc40
-- 
2.56.1

