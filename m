Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868317;
	b=TvjEvjbOPtqQDG33w6g2agzL5MEuAvT5vZDleNc9b3jrzijOhBFbowjASByAuXXE6VpO
	 tFDX2KGKGYUJnflT6nbk1KYzzHfepEW+0RbBAmZOeVCxVblXsl8hRkRLjMzMw/UAQHa4F
	 xcmBEqyknzcRS43OcNqXaaRS8c53X9VCQzEjHEdaGEGuDh0Mfk52uXAZEh+id1GJRL7k8
	 2jLdPkDuw7a3t9o0spRtPUJg0kKPseqD0yKP8uPHNCa97MIWI5/DOl92kzvoFPpkxfG/r
	 6HIMzKAqB2WNTUT/uHV1QPVpCOtnf2PrWjAddUjcvGN4BjxXcihWpxGZZvbXe1IqxIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868317;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hTpgfV9NSbOdxglUF/rYwHk0N2Yy0854L7yCJOQ6DUc=;
	b=uleQajuh2XLSJLbLCzDUKP/ovtKwt1ePTeWK4CUK7/qVpjDph/POy4FDVzwLFrfc3j+l
	 thIn5stg9gDrLoSGop4rlB6lDfl2W+aSt6eW86vgQ+ux18QnHLx/7KovzHx659FrASs5/
	 cPpcMay6rrxn+IpLJE/ipo7Eg39pHfPKJJ7NTyRhq8Jem3AC70UprngDQUvOAc7A7BeR4
	 YM8ez0OXoF18vFQJ+72NNzqb0wY1Z9XrT0A4/8RuLoEfgQ5JasrcUW/Wp2nMrMeppxs9S
	 5D0KDqtL7FVO2XepLa5OPV0MZSaHRD9UfYbd8jSUjrMQ32B0zASN3HEysj7KBPFTLWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rjt4+tQU;
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 674AF606A684
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 15:51:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 674AF606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rjt4+tQU
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-8643d4fae53so1647408a34.2
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:51:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797868316; x=1798473116; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hTpgfV9NSbOdxglUF/rYwHk0N2Yy0854L7yCJOQ6DUc=;
        b=rjt4+tQUABaFAZIu4EMGR4foyIlvDH2/Xk4uAz3v8X6lv1tvIMqn8vNod47CJhD3+m
         UYpk0/OCDDHHYFkfBpUoHPa1iqlXhqeFfukTQtzswq9sNFIJI6HscVp8ksz4Rkhon+gj
         16RRa7vHRTqN3+K2wYy6bCVQYjK0MpVnmvL0nygq4ni7wqMgAIzMYJP/1emz4unNjbmG
         jeqBPSq0uNTl618bPYQejHxCrFt0doh36JrypZNQDMmMVH15IJoLopClpTXOaR8KjMKe
         JVd2l3lTRFH20UV+MlTr6LlyxUI9RG+bTWstF1ycxaSZPIJy0FJvIYcSGhgyWQhjhMLp
         bNVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797868316; x=1798473116;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hTpgfV9NSbOdxglUF/rYwHk0N2Yy0854L7yCJOQ6DUc=;
        b=k+PKhxV+Im0tOFBdWEqfU9ABt5gWmg0whDgu06WFFgK0gImINX+riCB6xQqdnWSoh8
         pyOsAUB587XBlhijKv3BPxIY2Lk9QymumO0btYAKK0sUWSiGskLr3ysgL+fBt1/DZrXt
         /aLvtJH5UtYh24YuIPL9wxZ1Vx16uhxqk+AiORgv3k97PFfZYxcAEftvviPUVJFO/P9k
         7B+rREGtWZ3nIRWjUAQ86ZAOvJGrQMN0wsbvJFf6hkajs/wnvrHuJQ/q0aYZXYZNWk6d
         5HYp/0zhwSS3+Ng3YkMvnTITHBtNpc3hfro6zuteRJwta4BLIwT1K9DklQlj62GRZR8r
         QhRw==
X-Forwarded-Encrypted: i=1; AL+hErFnfpddnySSWtTWe/w8YdDfuL2g9NZJA10n6RLLfAiCn+2vOLvFbsyBOtqAv7Y2NO43vV1N+PjMQCQKxwE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFmBFQ4rbPsYsgwFeXbBayWdR91MasNk9W4lsZIwMNK4w8lIGfM
	9GTnPlIGUKR2VNjFM9y4uS24N7VHDrdLv0s28vJ9c3uV3C+56hw0ypiu
X-Gm-Gg: AZFdTZcj8QJRamZtoU8YmDComSH2EJ3d+9vt0CdUVjOXKUYjCNyOSJn/L1IO/srrKd/
	4vOeTrkmpUEB8mVG8mBcnxS8bnZzpc0Z1OXRSymislM5yMj4KWw452Y/3/NATUWCCDjQKNAZMai
	d3Ivh/DFtiY1LRDLsj9JD3hcio3AeVjjjQcqXzjLNxilvEAszH0IvvrfEIpXb1mo07NsRO+QxPV
	MEki4OVxl2jjDCiDqhZlJgCzNqtvNcKAC21SWYhRjhQdpxBx5QlwDu0KMVV86FZBJ8wBEsxFENl
	GjavHa5VMfWc2IE0k19E0A3ySpzzu72xGRlQtqmFrlKPElCAMPlxCTfUfVBJBLqRRiR5aK6gMLZ
	moFYBZMpcOpvcJdXSjd5d7ktzLB+huEV8kTAqW6MTQRQQw3SMn4hhIOjOkwlJC7jZUyFVYmaPYc
	dFz1yhfIn3EXLiyme0A/f9kZML0g1qihWpJcPw3lDhSyQk2Yqong7EkeadrPkM5R1Z6R4C6d0KA
	MaSb8mAfhNDRBZnm9kq5e+/kSP0J5jvCdHODDncNnpQybbhTqlgcEK2CvcBrcHZEWiJ7ebrLw0c
	WaTPbu1bJM+Evc/D1YdO85j91CJQzgmrsTweGgBL8wWp0JzuMlArP8Y2aU8m4rQEmb6MPukQXoS
	5yVPsACEBICc7EUqLg9+QRCzrngDr5CvRhj7KpLfeX1pUPIFwpBk1UP5D045KRFhZO1ZPM5mdmA
	z/zltYfcFFV9zWNPEzLWSoZ80h3c/x/n3dnQ==
X-Received: by 2002:a05:6830:3495:b0:821:94d2:83cd with SMTP id 46e09a7af769-8664e5a31cemr6318705a34.9.1797868316398;
        Mon, 21 Dec 2026 07:51:56 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866537172e9sm7129126a34.2.2026.12.21.07.51.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:51:56 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Gonglei <arei.gonglei@huawei.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	Herbert Xu <herbert@gondor.apana.org.au>
Cc: =?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	"David S. Miller" <davem@davemloft.net>,
	wangyangxin <wangyangxin1@huawei.com>,
	virtualization@lists.linux.dev,
	linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH 2/2] crypto: virtio - Disable the data queue done work on freeze
Date: Mon, 21 Dec 2026 15:48:43 +0000
Message-ID: <20261221155142.705582-6-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155142.705582-4-oss.patchbox@gmail.com>
References: <20261221155142.705582-4-oss.patchbox@gmail.com>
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

virtcrypto_freeze() resets the device and frees the data queues, but
never stops their done_work. A data queue interrupt that comes in
before the reset can leave the work queued, and it then runs on the
freed queues.

Disable the done works before the reset, as remove() does. restore()
allocates the data queues again, so their works start out enabled.

Fixes: fed93fb62e05 ("crypto: virtio - Handle dataq logic with tasklet")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
Tested as described in the cover letter. Before this patch, hibernation
with pm_test=devices gives, 3 of 3 times:

  BUG: KASAN: slab-use-after-free in virtcrypto_done_work+0x1ba/0x1c0
  Read of size 8 at addr ffff8880050e4a80 by task swapper/1/0
  Freed by task 170:
   kfree+0x129/0x3c0
   virtcrypto_freeze+0x226/0x370
   virtio_device_freeze+0x12f/0x1a0
   virtio_pci_freeze+0x30/0x70
   pci_pm_freeze+0x116/0x300

With it, the callback no longer queues the work, 6 of 6 runs are clean,
and the device is bound again after the thaw.

 drivers/crypto/virtio/virtio_crypto_core.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/crypto/virtio/virtio_crypto_core.c b/drivers/crypto/virtio/virtio_crypto_core.c
index 65a941eef956..915b2b44ba55 100644
--- a/drivers/crypto/virtio/virtio_crypto_core.c
+++ b/drivers/crypto/virtio/virtio_crypto_core.c
@@ -520,8 +520,11 @@ static void virtcrypto_config_changed(struct virtio_device *vdev)
 static int virtcrypto_freeze(struct virtio_device *vdev)
 {
 	struct virtio_crypto *vcrypto = vdev->priv;
+	int i;
 
 	flush_work(&vcrypto->config_work);
+	for (i = 0; i < vcrypto->max_data_queues; i++)
+		disable_work_sync(&vcrypto->data_vq[i].done_work);
 	virtio_reset_device(vdev);
 	virtcrypto_free_unused_reqs(vcrypto);
 	if (virtcrypto_dev_started(vcrypto))
-- 
2.56.1

