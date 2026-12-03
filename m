Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796318200;
	b=3cfO7j5W7shVkV6p6tPXat1jEc46NgxL4d2DPYY39rUed+YsgXa/mVM0Mjhf5oi84DK5
	 ZjxrF0t31q0lNvw6e/N5i1MFZZy4X5urzP1/0FdtxrMiIHajwHmzTvuCjroQpDBahZSFG
	 B0EFlfwQHNxWqp1ORmagdxmixV3nH6/nksIvMfSO1JIh1jMXb1gPznZAdTZ9cKJHF1OnH
	 RMuKtwe+D0aZmIDrf4YYTQtwczrPIvxV1sqxx0QUaiXuhDMLx0s4dnHRkaXRfnklO7em1
	 UniE2hNvF2+HJCQ6makr3jkRTf5BCEAoOjqWpBLHI79izuxtG7Hl+6hw34Ub/CAO26Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796318200;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Iexy0xjTfcf+IxHbDoI9KqL5krGNGWE0GWHjcBrciDw=;
	b=krE9fnZ49wUNO+efYOaJC5x7ZzrA0kTjmC1SVE7nED9xf+C2ACjJLV7Hk2eN/fNWJmkz
	 4h6xCJ0NunRqZkmfE3yAQ07ZV2BpY1Ll7RA6qm5gUHH6IXYwG2c8XT9H5WnrB2wrj61qH
	 xfAUhstEH2py4OrKtoMAcVOiiqYOkAgGV+aF9wPmQn/baJCyZ/Qo05B3w5lhuM6I43oHM
	 Y3C5JSUXfmqooUNxYoDrai//UIuu3oZ25+Z2oFZ7yt9SiNwgmVfomRPsNxumpB6JQS87K
	 04yWhO2Rc0WMQHgT3UOty9SMnVm9jqTGZSAC5087oHVMwGlMk+8NWQ1AQvSpOWPyLbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Z8xO8Xul;
	arc=none smtp.remote-ip=74.125.82.69
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4B5C606A695
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 17:16:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4B5C606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Z8xO8Xul
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b59be340dbso6244278c88.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 09:16:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796318199; x=1796922999; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Iexy0xjTfcf+IxHbDoI9KqL5krGNGWE0GWHjcBrciDw=;
        b=Z8xO8Xul1ZAIl+QJsxifzDPDLQqGEo2uYQde7hQb4+DxXRK3EwktD9Qj8gLqrrevl3
         AsnzQb4tM6zdYrXG4Fl2Cnsw/DPA5HNBGwBNX+8dXiteC40SWd6wHLNxPdLfbimqWsyU
         QERzgtZXxQe+GDXoOcLyueviAB9xcGamaM3FfMPsowzZVF4ob9ih3C44ayPwIbTl0eFH
         +Wm2mDWQKsuhmVta8Bh9AGt9ApXq6q0gtUozB2DNvmAktHpdHynXPODrIJVC5gA22nyQ
         3nNhwebDCExqW+kYyW0gDXCl/XOHfzZi5NruvGai0UOFhWRBMllrFuPnWWLTNkfOmRv1
         s3aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796318199; x=1796922999;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Iexy0xjTfcf+IxHbDoI9KqL5krGNGWE0GWHjcBrciDw=;
        b=sMgtOQlup5GyBofqsCSB+DM3pP0zDbyTjP/y7dVSE7Sraab6XGfi3Fpqp5qzqHEp3I
         D3MvVWNvznMZVeGo8FaT4Pi9b0HWcpuAOq7CVZcrhq0pTzboNhoQQvshhcHdsYPclUsB
         IN4h1RXzn+Ip9FpegFk5Xxlz+JridHk05EXlYRtaXuTGuutHj4irgOSIg9q5+x74LdMH
         oZwVc6om0dQJo6eRlO8Pj81bk1i8iD6+A1UPlNfgzuEExuurTJN78Z75JlOrPLfM5XI8
         OqkmCzIBixjCChjR7EDK3CFGtxCFXf6v7NpP7Eh2WodW6mV0v1EmKVkcFmjYs1Yvgyzv
         I+Qw==
X-Forwarded-Encrypted: i=1; AL+hErFq+EbElYRXLCdQKlXb/MRcv465JYLQYHpYfBZrcr5JCAlqlRzEeX+mK4RtdqbF8OyHd980qJaKxr42+VY=@vger.kernel.org
X-Gm-Message-State: APuU4Z93l+2fcO7hy2LldJdoX7321TqxUsjYN4YrW9uJeCnPPJUZcItm
	s9G25BqqjfeMHfcuGGNK05tE4bqGrBrDsMmxbEg9MKapcsBgiSt6OGEQgim7lQiZ0GNkik6tlhh
	hVCuXuWeyFA==
X-Received: from dlbqd2.prod.google.com ([2002:a05:7023:b02:b0:1b5:25e:958b])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7022:c84:b0:15d:fb47:4268
 with SMTP id a92af1059eb24-1b5568c9b56mr40983056c88.21.1796318198534; Thu, 03
 Dec 2026 09:16:38 -0800 (PST)
Date: Thu,  3 Dec 2026 09:15:46 -0800
In-Reply-To: <20261203171549.438355-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261203171549.438355-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261203171549.438355-5-irogers@google.com>
Subject: [PATCH 4/5] staging: media: ipu3: Set .owner = THIS_MODULE in v4l2_file_operations
From: Ian Rogers <irogers@google.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>, Hans Verkuil <hverkuil@kernel.org>, 
	Sakari Ailus <sakari.ailus@linux.intel.com>, 
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Cc: Nathan Chancellor <nathan@kernel.org>, linux-media@vger.kernel.org, llvm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Yong Zhi <yong.zhi@intel.com>, 
	linux-staging@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

video_register_device() passes vdev->fops->owner to
__video_register_device(), which sets vdev->cdev->owner = owner so
chrdev_open() pins the V4L2 driver module while the device node is open.
When .owner is omitted in a const struct v4l2_file_operations,
vdev->cdev->owner is NULL and the driver module is not reference counted
on open().

Set .owner = THIS_MODULE in imgu_v4l2_fops, found with Clang's
require_explicit_initialization attribute.

Fixes: a0ca1627b450 ("media: staging/intel-ipu3: Add v4l2 driver based on media framework")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 drivers/staging/media/ipu3/ipu3-v4l2.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/staging/media/ipu3/ipu3-v4l2.c b/drivers/staging/media/ipu3/ipu3-v4l2.c
index 61fdefe78c3d..12b808c2bf7e 100644
--- a/drivers/staging/media/ipu3/ipu3-v4l2.c
+++ b/drivers/staging/media/ipu3/ipu3-v4l2.c
@@ -951,6 +951,7 @@ static const struct v4l2_file_operations imgu_v4l2_fops = {
 	.release = vb2_fop_release,
 	.poll = vb2_fop_poll,
 	.mmap = vb2_fop_mmap,
+	.owner = THIS_MODULE,
 };
 
 /******************** v4l2_ioctl_ops ********************/
-- 
2.56.1.839.g22a8290db9-goog

