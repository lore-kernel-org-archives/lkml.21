Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797762100;
	b=DtDi1Tlo+Cz3+Uj/Of5ljUr122aJAcdGHdylFGTwSS2luSOj1sClRbsaJl1k34hPwbxA
	 5eZOdVVRyuR4aGhJdQ8Ok5V7pmVYtUxkglHG5md+0MFK4ap3ukUKjq0jUaKH2wAPh+zsl
	 zg9veH6Ff6hSy/ytrBkKNaa3nq3wQBAxtAV6n1ZgQtIWnwoVJJCWILMeD+VZJEKaSnyDy
	 1AMv9HqA7WuFMy7zRFYFTkXzy24xiVvPx+yRpDrYbRAOtA3kuyROEnyyCXC4aiMY564gb
	 C/X01u1lu0SvuBIAQSg1toIy5fk7PvEem5a4ybqrAJHuTUr+1NJAq6sfFGa045TFSEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797762100;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hFHEG23qLUWcMs4nR6j7LCuX+CODgTwt5nV/9J3C5Ts=;
	b=H25ny4j4It7IFV6y0QluW7PwQYJyMsgPQoabf7wTeyfRkO+cXthS1O3R8uA8/6N0qNfO
	 Wm5jX8bL8rBK7w3sQUFzYSLISCjR5+JpYq/onN3MbHzTnrzDJHCcR/gir5dfhREcIvIBU
	 eGyQuxjc/R0Oa84VKNXv7PmrKg6WEDfksrcOUZPugwtPZyHTjvrk8/t9ezDvSiz04K7MT
	 BPtTC/RW/tY1zrhMM+TnlcLiI9rfqZEF+bXF1k2Gw4rF7ZSW1VGRGLdeJRY6/oC2Quix8
	 fpdrYSxuzZ9pioYB/eOFr9cO6Rb2s42t1ZrUuAJZwmiloGg328LL53GeX8M2mY3kHFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v1++naS2;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67416606A687
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 10:21:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67416606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v1++naS2
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f02ec4e3c1so2643315ad.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 02:21:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797762100; x=1798366900; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hFHEG23qLUWcMs4nR6j7LCuX+CODgTwt5nV/9J3C5Ts=;
        b=v1++naS29xA1b0/TkmhgJBUrSTWjfC+N0ABvKa3T+fU7faIpXmUy1c0FQ9124SHvnu
         fw8CtqW4K71kF8FEyQ1URmmVPWevgteH/XmKNBui0nGzPKyPgtUFb/G52J7FHDR4N9qa
         6lqohlZ4dJiw4keA15pZY2fdyhV+SR+2dTaDYNlLfGYN5R63G/+xheeM/UEh94YIve5m
         rpZmEskrM56pRtlafyhGOPkGiLtyLOVFzUhXVZettjzqHG6M+CnpRtb9zoVsK4l8ZbEr
         SErKmvR1uJnH9Dh3cK/55lfRUVPioOCWJGy/xt/bt2ZD7dMDco1W85B567fSSmswrgA0
         vSfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797762100; x=1798366900;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hFHEG23qLUWcMs4nR6j7LCuX+CODgTwt5nV/9J3C5Ts=;
        b=t19Odx2j6d7YukP/FMZecAFpHSbgXUzRJ9Gq/1w4Qy7JR7hcHBhTaGvaBSnFEUaqwf
         IBPW/wVxI/Sf4kK/cCYaPIEBBas/sgMVN/tV+U8GJOjVYvsl9JrWiMenZt0LBXcfA2Sx
         aj02ZvV+tZBtIhe9RvQFmqazvp9SDI0gJqseiojpXRczLG23ZNZjeGfFH+iPO3fFCfrl
         pFGk19BNxt6h2EA9p7SlUVQFHbkvqqqWgh/CD6EAeW2USME7YWTFvf+wW+pkXHE3Bh9n
         9Rowv4iz/eTmPBFTvZyW1cyvBTN/SszN+Yf5H7EbXt+WPd67TW7/UtbUiyXBX2yec3Me
         3Ppg==
X-Forwarded-Encrypted: i=1; AL+hErEGtL6y6MPcZY1VPTVD/4vpXXwLCWen846CoJ+oce0eLqLqMoNQHJ058p1sD2vA8UC9yAeU59kPu9CsVSc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFDhU7nQ6vBi+y9OS2iQF7V7qfz05NFs1NVRuwEUsoejebtSw9G
	/4O8+bZ8pvT80HM1IJ1KFRTCcR3Y9Cz5+AOLs4qU4Il3SLTChKORNsEH
X-Gm-Gg: AZFdTZc20Z8uiUWf1MX4xIVU0a7663XkId6A414Esnsq7lMcGKZtj62/8UDJMnqZ4MQ
	/mwXRsiYVU0mGi1ZJzJaBxCmM8ph/SuSUFuhsF6Rk6R9e8+L8qkm9GuBYXwRIBnfUlzuPvKso3X
	raIfkr6BgyemamGXbr9V6FboLqXiFSoAJO7UhV01BBY34rdnhqaQtoIvdVECAt4GpOJSKwjBaDF
	/jQ/s33e/9jgnoWz1k4Bx+ipZlk8yJPA4btW8DZvb55Lnd6tHIa9496PaUnuQF+lOAlDM26P7ZP
	kiBOzeQ5cUGAxosLTActVcl199gpgAIHEvHwhCHdNh9wRMh0Q/PvgGfl2qi6fW/pH2y35ypLWtu
	0CDNNgoCoWZnp5cto6g0Psv8Gi1XBpRTHW5nRZZ9DuULeCIsoV6IMEw2i1NqhiDASICjlONJ4Kp
	Uz5FNfQ07TGLac2W0DINT6cCQIjpZkV1ryJpHdnafDs4JYNOpNRvSwYDfMwNmtAvknxOkj6m/4H
	JH6R7Sa+Nn7S5Oe6mnEIDentqkAG8mkfRhL2QvOty4qfQeb6AZfTj0EvZQ8XdP2Zf9iFfCUyPsT
	SwOAiLQ2e7bAuHolrGH0A0eVKLhAeJbKuTI6WFh7XpgiNUpNIyvqIp2E5ttZjE9ejGbn
X-Received: by 2002:a17:90b:1c0a:b0:3b9:836b:c850 with SMTP id 98e67ed59e1d1-3b9b405b4e8mr5284652a91.3.1797762099768;
        Sun, 20 Dec 2026 02:21:39 -0800 (PST)
Received: from WirsDesktop ([159.226.94.124])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9ae221f3esm6485706a91.0.2026.12.20.02.21.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 02:21:39 -0800 (PST)
From: Li Sheng <wirsbf@gmail.com>
To: Qiang Yu <yuq825@gmail.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	dri-devel@lists.freedesktop.org,
	lima@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 2/2] drm/lima: fix integer overflow in error task dump
Date: Sun, 20 Dec 2026 18:21:28 +0800
Message-ID: <20261220102128.1492541-3-wirsbf@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261220102128.1492541-1-wirsbf@gmail.com>
References: <20261220102128.1492541-1-wirsbf@gmail.com>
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

lima_sched_build_error_task_list() sums the size of all task BOs in a
u32, which can wrap with large BOs. kvmalloc() then returns an
undersized buffer that the following memcpy() calls overflow.

Compute the size in a u64 and skip the dump if the accumulated dump
size would exceed INT_MAX, the kvmalloc() limit. This also keeps the
u32 dev->dump.size from wrapping.

Fixes: b78edd46f6a9 ("drm/lima: save task info dump when task fail")
Cc: stable@vger.kernel.org
Signed-off-by: Li Sheng <wirsbf@gmail.com>
---
 drivers/gpu/drm/lima/lima_sched.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/lima/lima_sched.c b/drivers/gpu/drm/lima/lima_sched.c
index 5e418ed39..2850f75bb 100644
--- a/drivers/gpu/drm/lima/lima_sched.c
+++ b/drivers/gpu/drm/lima/lima_sched.c
@@ -281,7 +281,8 @@ static void lima_sched_build_error_task_list(struct lima_sched_task *task)
 	struct lima_dump_chunk *chunk;
 	struct lima_dump_chunk_pid *pid_chunk;
 	struct lima_dump_chunk_buffer *buffer_chunk;
-	u32 size, task_size, mem_size;
+	u64 size;
+	u32 task_size, mem_size;
 	int i;
 	struct iosys_map map;
 	int ret;
@@ -308,6 +309,10 @@ static void lima_sched_build_error_task_list(struct lima_sched_task *task)
 		size += bo->heap_size ? bo->heap_size : lima_bo_size(bo);
 	}
 
+	if (dev->dump.size + size + sizeof(struct lima_dump_task) +
+	    sizeof(*et) > INT_MAX)
+		goto out;
+
 	task_size = size + sizeof(struct lima_dump_task);
 	mem_size = task_size + sizeof(*et);
 	et = kvmalloc(mem_size, GFP_KERNEL);
-- 
2.56.1

