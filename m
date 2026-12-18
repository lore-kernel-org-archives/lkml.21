Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797638340;
	b=Wffu+N05W649DZkoz3fxFfjkchzCFf7wWJZ1chEod1fIuXSoy5oqu0CQVmdsK1gp7pXn
	 utnfnWIwmNZrEJV30EtfUG2VEM1swc3ueVmhYOsndL2Bq//L9Ua5G9UD1W/MD9n8NFJf8
	 MoFZyVO33A6BCFDVPKLGi8xhGC7CrMDyGBw+gypVybfL5Jg3mpSL1iwzduEbWH37JsBy6
	 PuzLClF4SBNrPom0xA9iq5oTmWGAliSxRk2/YPura9nBWZqQy5EhwlBaaashkC690nsro
	 +NaMo/sAekJtHIVjwWQruRPwiGtzq6dUFSoCFzQZY2Td5JqZONTJBMf/PODl1ckFcag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797638340;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/jX3vxHMe9KN53RugfWHsvoM7OHYAF3nkYc3NmYY300=;
	b=tzk11XgKRKQ0j3tQ8OY4E2MHjUga2PEh1sr/DxIZ7ViqNoUlHmY8KaXeX68mCmixEkVS
	 gIdJbP6qekNjW9CeyOsW215RdE4YrDZsYXjxdNFhFmzEbQjajlrFzIjSh23EVPMDt5E8j
	 m/zfnXcyMNZchWcTHuI7129x+FhOBwGTvA6hv0YjLPc0g7IyVLcZZB6SVmRLXUzCS5JFW
	 CCFAX0AESLb0mySWn+8muTI321x49V6wwZD6rLLyW3dFg9/lYbaJG6nzaA2OynuNY/nNK
	 qqccqlVbSyZi7/+4q5f/P1D5UAwRfhV69VNLyeNjerxcunblbuOfH1U1veqfkhBkTPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="G/TYLKIg";
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15A75606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 23:58:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15A75606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G/TYLKIg
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4ebf0a48c3aso1447747f8f.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 15:58:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797638338; x=1798243138; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/jX3vxHMe9KN53RugfWHsvoM7OHYAF3nkYc3NmYY300=;
        b=G/TYLKIgRrgEwGheZhISL/rnWd9h/Y/juCi3oB0NJlqigAvhsqgsxqDOzaYB30B8W5
         ZusQsW57c58qkycftRHv+T9EnbnCHuvfDikMxbh51EMz70AxMTUv6Bf64P/GNZjM3RTt
         VZwtFmREyBesylAVEsyVP8O3JXv+YZ5EjVJR21r+tRCPDJRs8gWe3mANOTInyyH0qWpN
         b/fAAgcOXNNVaXT3J8NbKQDDvTqFR7Eqv/662vN3HJxfj5h7/M51o/qqnpI7uAcPGO1h
         7/llmIDCfrCm31Uw+dAGH+2oW9vP/hr3KaYakd7kHHM/ooct6uFa86MDu8RRAsUzLpKl
         z3eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797638338; x=1798243138;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/jX3vxHMe9KN53RugfWHsvoM7OHYAF3nkYc3NmYY300=;
        b=IVN/xmoHxZ08c/Tm8fq/aeH1giFyhiJ1sNp5AwCTl9mKJTkBdekpSlgFc6Be2VjVUs
         nuMlXFPc/afh3YTwExSBrxX2Y1Kelu/4DGsv0VjBuVeTFbu+h8JpyILlcWOKMgO9S68+
         JTxjGEn9pE7gILdd750hS4nbTTn51AbwXWHsIJAoD3TI1u2c7Wu0i/FnEgnXiXXxSZnk
         6/hQSMGOQlcIyT4KWeZUd+GNkRcdrAJYbWvSBD5K8hihcsYHFIuGjSJ9VeJfe77Ak+C1
         GrRwCrCJPDugPn7DBSts71601+u8pizR3n/neEihWoNW94iFC9P3JCRI7PWyH6724kQ/
         LZYg==
X-Forwarded-Encrypted: i=1; AL+hErHlJ6IjtjQv5ReMjArzG4Bi0E652KWSVraFQlPaAv1AAHKSmUi+oygoOjbbns1ZpiRrjiw2PLKjkAEOR+8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGTQro8Ju3a+676tKlMN8iYmKaJMfcdW844U7VkzJxTZWgeKH//
	Umwk0W5xq+ZFhUCmIb+nVvojCWZTE94xAXhmBchXcGLGOWyiH7EnVTGYkPg2KQ==
X-Gm-Gg: AZFdTZfPNqp1KdGvNpDBwWCS+aZO8231MqBQANzRsUrBqFdlg+ytu5yFMaFkh1cs1qD
	FcYNP9LpZsaoidxGGmC9LhPXmrTqzc2VSDUgoOzunidvX+pXEpqRsemFg03GXBKkyjG5WBGZiD2
	5amZSD0ogd07wJoMP5eHgGXqPGbtPnfxMaRP1yrFDd49Qe20Cn6CN2wt4YwLjRe70K7QG8E4ISf
	qmfaOlaKd3z/fCpyaT3c+wfsnmpB0Zd/XJMva9ZZln3CoymtbttHCxbFCJST3D4b3a9FbmEF8oH
	C16SA8SUlnLDXQLkZ+mFveQGvmbzZQdF2WudrLuGrPcxfSiD37ZuwE65/NA6i63iZHQZJWBHVq4
	k9dM0KHtu2m1N/cWRNNHbium8O1t3GybhQvY59cub9a2Hu3vviYP4yID5ZlQoYf7lYvg70XKKvW
	0prGtHrZAOvWLk7+iGsSenIWCKpbOODtGsNCYsLBTyUKsX4gceKrjpeIMOOPmIm6Fqh/3pg9JX5
	WAk6qLsZqMjsiXCBym1EWSPj2XfEaGmlIl7iT4tpxDXoyxQNSw+bfjSXtK8u0hG/UwJZVPDGfIq
	Z47K7Ii1hTadRaKEngxS3w5l6cewZLhy2lnOtxl3tF9JjLgM7n5v+Abqe1PFbttxhglWcPPxvW2
	WZiPamjH4jA==
X-Received: by 2002:a05:6000:18a6:b0:4ed:218d:1ed1 with SMTP id ffacd0b85a97d-4ed218d2119mr9329715f8f.11.1797638338384;
        Fri, 18 Dec 2026 15:58:58 -0800 (PST)
Received: from michalis-linux (adsl-75.176.58.251.tellas.gr. [176.58.251.75])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ecc78fd833sm10591836f8f.28.2026.12.18.15.58.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:58:57 -0800 (PST)
From: Michail Tatas <michail.tatas@gmail.com>
To: Amit Shah <amit@kernel.org>
Cc: Michail Tatas <michail.tatas@gmail.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiaming Fan <fan.jiaming@hotmail.com>,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] virtio_console: Put device on failure
Date: Sat, 19 Dec 2026 01:58:49 +0200
Message-ID: <20261218235850.598921-1-michail.tatas@gmail.com>
X-Mailer: git-send-email 2.43.0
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

If dma_alloc_coherent() fails, the buffer is freed but not the
reference which is acquired before calling dma_alloc_coherent().
Fix by calling put_device in the error path.

Fixes: 1b6370463e88 ("virtio_console: Add support for remoteproc serial")
Signed-off-by: Michail Tatas <michail.tatas@gmail.com>
---
Changes in v2:
- Add Fixes tag
- Cc Michael S. Tsirkin, as this may go through the virtio tree
- Rebase on next-20261218
- Link to v1: https://lore.kernel.org/all/awbGObIpMjR21JSC@michalis-linux/

 drivers/char/virtio_console.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/char/virtio_console.c b/drivers/char/virtio_console.c
index d81d18feaf7c..605fb9393928 100644
--- a/drivers/char/virtio_console.c
+++ b/drivers/char/virtio_console.c
@@ -451,18 +451,22 @@ static struct port_buffer *alloc_buf(struct virtio_device *vdev, size_t buf_size
 		/* Increase device refcnt to avoid freeing it */
 		get_device(buf->dev);
 		buf->buf = dma_alloc_coherent(buf->dev, buf_size, &buf->dma, gfp);
+		if (!buf->buf)
+			goto free_buf_and_put_dev;
 	} else {
 		buf->dev = NULL;
 		buf->buf = kmalloc(buf_size, gfp);
+		if (!buf->buf)
+			goto free_buf;
 	}
 
-	if (!buf->buf)
-		goto free_buf;
 	buf->len = 0;
 	buf->offset = 0;
 	buf->size = buf_size;
 	return buf;
 
+free_buf_and_put_dev:
+	put_device(buf->dev);
 free_buf:
 	kfree(buf);
 fail:

base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
-- 
2.43.0

