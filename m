Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797305727;
	b=oRJp5+naUyiEslQCYVCVRw0VArVX26GTTuxrP5KJexANBVSWq5PqTYVdhR4zoG6CGsl8
	 kaf4mzBrPQl59VbqIeWz4qDyKD/ueVTcXHZbo/lZjjJjDd5iqtQ+z/ZRMSztBhUQcOblD
	 t5UYUyqDgu1XxHOHdxwQFoiHcCUAWess7HVe5Ccz79+wuCrHuqcRC+nebEbPCQ0h1dbtz
	 4U3HzeMkF2PE0E/B+LrZ4Yuh8m+/i36WFRJvS9Rn9JS2AVAIkfMCt3we8m03foi8Ivk+G
	 GmYyMIBHOIwkofWFlC/rIt5Xn4aX0Klh/wCgATBHtwou+V7AqlkgRGOLUToSRAqH6Fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797305727;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=VMZ0ipFdVfPn8/irddawTV7uTVdNIk6fXAlUVFcmynY=;
	b=yvpqKpZ3fJAA4blIWLCR4KJS6wR2ln6AL0m/l6KKUoekl+EDxMbjJfZ9eFyWMojpavY+
	 RWQoefMgRPgkpISK2g/qi6D8xifAPH7zUrnfkDLnzZWALEujkQ1JcqFRcXfBk4cS+JgA7
	 YhQy8VlkGjKOsDjFISFS6OAyM281N+ymvqyzrDJPvFKrkysltArUerxMT9xqanlX7oQTe
	 gdKEXLCeSgeyX1Mct0pxuArocT1XZUsT9IfD1VEIf1+8Rv6n0lGv0oefueBaIV50sSVY7
	 ssU9viIeaVVNEn0f/qVsampIphzbBtL0QX4ZuvSwI3pZT/QQAYebBzAm4CdRJu9xRsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="b/h0K3oK";
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8FF9606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 03:35:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8FF9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b/h0K3oK
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38a43c0b706so187100eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 19:35:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797305726; x=1797910526; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VMZ0ipFdVfPn8/irddawTV7uTVdNIk6fXAlUVFcmynY=;
        b=b/h0K3oKUB342J0hNPdc3m0tHiaygoQr/EKBbzNVqzuDaYQf5flcicNRJBRgrU51t2
         rhEUf8pLakMw9SJK7ufTbwe+5sGaawvbk7fOStSoGFdlzkCoCWYnGY0gy6lAohbYw6xd
         1/Uo/qAam+gCySSMiQLw5qrIBwdwRprVDtyH0IpIeaQusumhWjiy4xQtB01Iz3SEoF+t
         kU2bQ9JAMSXnZEYQr9Dc4xSkvG/6HqehNMarjSM6tZz4mVc/JSTZrXGeJ1QApgZD8kh5
         LIdGZyooNsvsknADzuFx7xkvsl6990iZE06mXwpzo5MCvrWHoIbigsngU/ku4913WVya
         PEDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797305726; x=1797910526;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VMZ0ipFdVfPn8/irddawTV7uTVdNIk6fXAlUVFcmynY=;
        b=YQ1Muig2yHYQ2vKOsPy6/OTRY1Zic2+b8pNHkf1R6qsPHft+MqhYRFm9yQNNnf6ng+
         Yn4j1DthUImAJhzgSDK2QoZ2jpyTWV5sECNi24mxpTI/BHxo5wG4ftdeLQKPI8qHEKvP
         nMxro40D0z9JzAd/Pm4lkmgGsOo+PII6/BBxe0ifpPk5EsR8XRw02h4GXyUBTQn7cPQ3
         ka1AeAq6x3JUZbCLQTkSO2HlU8DD/9J5Y5j7lQLWRV4l5bbAreHFXgjnj4bMCnKyT2lh
         oVkV+Xz0W5y8BpfNBZyogptg6O4bXVUsI4+oWtmFoWMyGF4AwC1JiGXeoVgFCU73PcFb
         yhRQ==
X-Gm-Message-State: AB4q+uHbUpScJX+I4z9mQWTR0p8kRTJf/3cQFCtqgJnCAT5X1skIxbF6
	6ecfEW5uKcEHgvURiVwOmaAi1B8t0Ae88nzMlObNRcEhnhIoRl/Aqv7sLarlVQ==
X-Gm-Gg: AZFdTZdorvHNp88K7eT3PWgNp3pk4LqztBVfgAE8hLlKgGRPMPnOwMaZxy38zfcWVNQ
	UkK0IcHKRRP5kj4h8PXvTqTNuRPiFr5nJpUf3qEsu979zjAR7+iC8TAWE+8gGsYgQ9w7RUxmv4N
	ctqh/DFlxtJHEJdMlAVQdnLVpIPaQvdEkvxEQt7CGreNtzzc+23Ho/FcsCmgL1JxYhk9iA5bsQy
	t4dC1wRvYLCB4RcbIq4Stjnnl/T/5pMPtc7pfz0Hpq3PFT0/xgNizeMJ+ncw5X9BMHCJc8I6GEO
	3dKHpapbDpwVfQJIcAQU4NyxbiLJLiDTD0pkLCeEEebUpGXhugqWm4KDtQjcNgdKGH1dTriRVnE
	RtiYVnODyXecTN9B7vjoDZ53qjmP6w/y/eyLCauqZssQnKw87N4gATbvMfzWfeKejRbVz/3kGFk
	ReIg2U7jMUOC/MR0+9+plZnE3Vvx2wSHJ1oMwWtrp68RohwsXmFvDa4DpE3kL2bCOs5dqTgUcfu
	mtED01YCHuhtPuEVcN0qz3l057pMD7GRAprncvrBp6oCDxnUoK/NYnugboR1dpARStAn0eMfeQg
	FrqJ3ptxnr0O4ScKoW6MjW6aca/Ie7BaYK97ZUpQZChJFYcLI33bmStv6nWOgGqWfawUA757p9n
	UiVwpFWWn1IgI
X-Received: by 2002:a05:7300:1485:b0:381:6b5:56e6 with SMTP id 5a478bee46e88-389fc93a7admr8721541eec.16.1797305725905;
        Mon, 14 Dec 2026 19:35:25 -0800 (PST)
Received: from pop-os.tail4adac7.ts.net ([2601:647:4080:d44b:6a5f:662a:7c7d:1692])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cdbf8sm1471461eec.6.2026.12.14.19.35.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 19:35:25 -0800 (PST)
From: Cong Wang <xiyou.wangcong@gmail.com>
To: linux-kernel@vger.kernel.org,
	David Airlie <airlied@redhat.com>,
	Gerd Hoffmann <kraxel@redhat.com>,
	Dmitry Osipenko <dmitry.osipenko@collabora.com>
Cc: Gurchetan Singh <gurchetansingh@chromium.org>,
	Chia-I Wu <olvaffe@gmail.com>,
	dri-devel@lists.freedesktop.org,
	virtualization@lists.linux.dev,
	Cong Wang <cwang@multikernel.io>
Subject: [PATCH] drm/virtio: Report blob_mem 0 for objects that are not blobs
Date: Mon, 14 Dec 2026 19:35:23 -0800
Message-ID: <20261215033523.583131-1-xiyou.wangcong@gmail.com>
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

From: Cong Wang <cwang@multikernel.io>

blob_mem is an output of DRM_IOCTL_VIRTGPU_RESOURCE_INFO, but the ioctl
only writes it for blob objects. For any other object it is left
untouched, so the caller gets back whatever it passed in instead of a
value from the kernel.

This breaks minigbm, which allocates Android's graphics buffers. Its
variant of the structure overlays an input field and the first plane's
stride on blob_mem, and it takes a stride of 0 to mean that the kernel
has none to offer. With its input value 1 handed back, Android's DRM
composer creates its framebuffers with a pitch of 1 and the kernel
rejects them:

  [drm:drm_internal_framebuffer_create] bad pitch 1 for plane 0

Objects are allocated zeroed and only the creation of a blob sets
their blob_mem, so report it for every object. An object that is not
a blob then reports 0, which no VIRTGPU_BLOB_MEM_* value uses.

Fixes: 4429b5de01ad ("drm/virtio: implement blob resources: report blob mem to userspace")
Signed-off-by: Cong Wang <cwang@multikernel.io>
---
 drivers/gpu/drm/virtio/virtgpu_ioctl.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/virtio/virtgpu_ioctl.c b/drivers/gpu/drm/virtio/virtgpu_ioctl.c
index 81e70a12b356..0d8e3e5ffaae 100644
--- a/drivers/gpu/drm/virtio/virtgpu_ioctl.c
+++ b/drivers/gpu/drm/virtio/virtgpu_ioctl.c
@@ -218,8 +218,7 @@ static int virtio_gpu_resource_info_ioctl(struct drm_device *dev, void *data,
 
 	ri->size = qobj->base.base.size;
 	ri->res_handle = qobj->hw_res_handle;
-	if (qobj->host3d_blob || qobj->guest_blob)
-		ri->blob_mem = qobj->blob_mem;
+	ri->blob_mem = qobj->blob_mem;
 
 	drm_gem_object_put(gobj);
 	return 0;
-- 
2.43.0

