Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796650694;
	b=5nHltTEa08AhK4bQR5a4GHyFJhEtqeWHtCplQkA3L0XtqCyW5fEbdxq0hFyOasvrC1oo
	 Wf8xwr1Z0CTOZTXv8L3KIHDTOBIyxBoBjm4Acrkgyy5MkYOYhm9+LGBc3oaVd57EBrN0O
	 hbR5V4wloSBYX3LR43Vnq9dphCEtd1+392E4ULgw5GxKh7Uu9s0RI+UWPdVc2+r3dFJRs
	 mPXfJaWY2eFK+Dpv7ufE85wVhxQjyFy1YWbzsjpix+usOAEhWki95YE/FoQ7Bmr0oP0WT
	 pHBOvnRRsKiiYDzgkp0SdYMtJjQMxHQnZao8UDJPzaZ0Y7V517V8GZt4nKHZcqZuExQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650694;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kkY2GNiiDeEVC9Tqszs3s3sEMkdxRzo/Lpes8GdTcyY=;
	b=IFHC4DF3ghDOC1RoZMayZVhwuWtuIGLv/sz/3mjptw8LJSNv+BNLnWt7b9rBmyAbQMxo
	 QbDDTLB81hrTwenaz22yxcWqc/hSgBrHz3rxYOGwBVnlFODYbvKjqWAprMu0fDp2lzxAA
	 ObZw61YutGQmKgFTqSkgV6DOFUxxaMRwdIAzMdfUa88qmaYf6VZJ81rSS4DGIcafiKbwD
	 IHg/dFUUEaW8tzOGKSKAuUA/g1/RMKNMuODGU5Fycs760/OwTnDV98EeedUA2/DCJa+ut
	 9YMCkT0u4suwFcj+CdQfDdxKNvXPqEcGhGso6w57WdJtbQ1Xrc3mmLSnR36rKtc++Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=readmodwrite.com;
	spf=none smtp.mailfrom=readmodwrite.com;
	dkim=pass header.d=readmodwrite-com.20260707.gappssmtp.com header.i=@readmodwrite-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=hUsVYZHc;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F201606A681
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 13:38:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F201606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=readmodwrite.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=readmodwrite.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=readmodwrite-com.20260707.gappssmtp.com header.i=@readmodwrite-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=hUsVYZHc
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb72b44a97so24873855e9.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 05:38:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=readmodwrite-com.20260707.gappssmtp.com; s=20260707; t=1796650693; x=1797255493; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kkY2GNiiDeEVC9Tqszs3s3sEMkdxRzo/Lpes8GdTcyY=;
        b=hUsVYZHck+qzFI+vocjdmeiCWKzjVHD+8hYsarETbiCOIvDdpgt6zWzRmN/3wlI6Qe
         /0KZW1aoYDrzuyfEGPECKQblCLvcFe9YljNgmIWwFiU+2UsoI3NIpHsW2vW4Sg/r6+aB
         OBDRv1EjWKADMkzTJf9HrKJ0J+Rg1uKKpkWH/g6fXytIH4F+2n73y+JRpE+DIbZHRSGZ
         B1KESJjqgHW9cfJHbsDFnSyvgLfsFyRq7oocjCz7Xrlqrg76Sr8YtuCcXcPKBRCd+KTJ
         JXA64hf1uhASCs0dMDqv9Q2Ff7y+PZTUUre8pL7f2bfAG8Z5XyoEeMX+skh4IAsqoh+A
         U3yQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796650693; x=1797255493;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kkY2GNiiDeEVC9Tqszs3s3sEMkdxRzo/Lpes8GdTcyY=;
        b=oUNkdqTuHEhglLXoRvzpsk+FCEQFTk3JcWJPvGiYHl67ZMGdb1AG+ItPpTCTuKuMJs
         rZTp2OcoJz23Hb6k6yeleEzfp4Q2hiGQrj3Rd/yLcucEtTKDozk47NhJzUY41958bIJt
         g53E8kDwvFLwiaDY8oiVAaiwq0X79UD6sfHRREjOe4SlVQW7/nru6n5tNLxe7auFSDAC
         dISHD8GExMpC2cZOT91Gx2THVlg7qKDlW7QxTd1oGZMW19tZkD52fUaeAexTRmygXu9Q
         ufCfmLtfI5Y5inzgtbeYWBj3Eh5+rcD1n19zT8IWZfingG0yXUcVC+f6yZlNKLP1Sphs
         +GmQ==
X-Forwarded-Encrypted: i=1; AL+hErHOkteAmWHsPTX5/VFwBUltVV5tw9RNCDqUfftDALWHj36H0zs9/EWCymohlLrnXUzIHGttBl7Yx7wQj3o=@vger.kernel.org
X-Gm-Message-State: APuU4Z/BHTaIf7yxBdmi922lxnVxpwcK7TeFtjIHBlR0lLU17wLzWuLX
	rXFt1pnS6jOUNyRZI/W1v+ea7JTtPdd1V5kRnB7ivU//eHHbx82LxUqZbSGDv9rwO2o=
X-Gm-Gg: AZFdTZfnUvsDAksiovLC+jS8yZnMJQisO4QIEepoD/COjXIV92OPBLxqmF4QAW+rbI0
	PkyM/s0a0cwtjTZyVSLi4O7/KCAWeBuUVjsUkgxDFhChOrNGzkXJY1gTqc/Nnv3KUm2m5FkJMrI
	4AIMEH+7MhbISyE/kb+s8eXZN0RjKJ/bvRlueyYgtRPFbmlGpJ9wa1oVTVspZifv5Z1T8NxKn1o
	0/FIkx9EUrFD/WUAvBj4DmrJAh0BpTRAIDbirduYefwbOZPM7+O3sil8m8ye4a2QIWM16REPi4A
	s+/QYkJpwgO3lXxhOzlnjD/1ZR+SFgJNX6tB57NU0M5XL6gV02Q5rIxZBFz0libV1hLTIXY07Xl
	Wj4F2XlN8paQVtFxQMuweOYMlzpyanIMaaMGWYFAghSmQIa8xMduHsgj5Z8UcZeUSSbb0MRIPIz
	b5zqWAY9Juu4H3+FrD9rfRNYt3OhaY1yO+XSIcp+oYRpi0GsfQEWwIS952jQh8KqAORkNlJs3S+
	3bKAQd79Jx3Azol8k4uwSt32ixknfWST/txQ+5b3tEHPBct/1K2AQcTka50nu87JqvcLq1HtuR8
	/J/mPopV/EfI/xWr2diAUaJJkGitC/A=
X-Received: by 2002:a05:600c:4e56:b0:4bb:fb13:9ba7 with SMTP id 5b1f17b1804b1-4bbfb139c57mr78263075e9.7.1796650692565;
        Mon, 07 Dec 2026 05:38:12 -0800 (PST)
Received: from matt-Precision-5490.. ([2a09:bac6:37a8:294b::41d:3e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad151sm23850474f8f.15.2026.12.07.05.38.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 05:38:11 -0800 (PST)
From: Matt Fleming <matt@readmodwrite.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Marco Elver <elver@google.com>
Cc: Alexander Potapenko <glider@google.com>,
	Andrey Konovalov <andreyknvl@gmail.com>,
	Dmitry Vyukov <dvyukov@google.com>,
	Oscar Salvador <osalvador@suse.de>,
	Vlastimil Babka <vbabka@kernel.org>,
	Harry Yoo <harry@kernel.org>,
	Hao Li <hao.li@linux.dev>,
	Christoph Lameter <cl@gentwo.org>,
	David Rientjes <rientjes@google.com>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Jani Nikula <jani.nikula@intel.com>,
	Jan Kiszka <jan.kiszka@siemens.com>,
	Kieran Bingham <kbingham@kernel.org>,
	Omar Sandoval <osandov@osandov.com>,
	Caleb Kan <calebkan1106@gmail.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	kasan-dev@googlegroups.com,
	dri-devel@lists.freedesktop.org,
	kernel-team@cloudflare.com
Subject: [PATCH v5 01/10] drm/locking: Zero the contended lock backtrace buffer
Date: Mon,  7 Dec 2026 13:37:58 +0000
Message-ID: <20261207133807.3175503-2-matt@readmodwrite.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207133807.3175503-1-matt@readmodwrite.com>
References: <20261207133807.3175503-1-matt@readmodwrite.com>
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

From: Matt Fleming <mfleming@cloudflare.com>

__drm_stack_depot_print() prints its buffer with %s. If the GFP_NOWAIT
stack depot save failed, the handle is 0, nothing is written to the
buffer and drm_printf() prints uninitialized memory.

Allocate the buffer with kzalloc() so a missing trace prints as an
empty string.

Fixes: cd06ab2fd48f ("drm/locking: add backtrace for locking contended locks without backoff")
Reported-by: Andrew Morton <akpm@linux-foundation.org>
Signed-off-by: Matt Fleming <mfleming@cloudflare.com>
---
 drivers/gpu/drm/drm_modeset_lock.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/drm_modeset_lock.c b/drivers/gpu/drm/drm_modeset_lock.c
index e14814c30d8c..c8efa89c69da 100644
--- a/drivers/gpu/drm/drm_modeset_lock.c
+++ b/drivers/gpu/drm/drm_modeset_lock.c
@@ -98,7 +98,7 @@ static void __drm_stack_depot_print(depot_stack_handle_t stack_depot)
 	unsigned int nr_entries;
 	char *buf;
 
-	buf = kmalloc(PAGE_SIZE, GFP_NOWAIT | __GFP_NOWARN);
+	buf = kzalloc(PAGE_SIZE, GFP_NOWAIT | __GFP_NOWARN);
 	if (!buf)
 		return;
 
-- 
2.43.0

