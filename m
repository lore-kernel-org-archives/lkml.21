Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797058254;
	b=ie2XfVbmKR43jKHUDQ9Mjzvu9QrSo/6RZ77p03hN8yGRuybZGbGazzosLeRGStEoF4Hj
	 0gtaOf82XAXEWOuyY2/2htHXPHYdraHy6Txkcn8L2/vrmvASPrc74pA+BM/k1JUQkSyLN
	 UlKW0jc/tjefmuvjn/G2gRUEGrwY1BgZwBkXoWYQ6kJOi8NOuuLSal9r/ZOOfUyqIoGaK
	 NmQOwsQ301wBfA1hf4oL3CcYI1cErM2xrZzL4of5UkiP0nLBmyArbMFBsi+3zQ9ZzCdJE
	 OUwpjLgLLLlPBhTj1eQUToyNxhKEoVOwXyRm4yONW9s4e32gggHQlikZiakh+bppk/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797058254;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dylFjc8vrd+FDZmGgukifMfSMyPxTCS03N3zJ9AmtP4=;
	b=3xj/ulkCxLiDSN2jncCn7eKZPBKuuwvM4T1FCUCpclLALkss3uKzG6N6dhHHB6UJ10Ph
	 lPaDL2DQ0F+rOKWNTV7qCSZ2a+JN9K86OZNdltYkXKmZAgJpANNAXfET916QLa7ocksDY
	 BbLf5Hwd4aj52MeL1cbfRnQtOug0691cNTjNSeGESNMF7cZhSfeLy6J57x0dUYpJh9RSB
	 Lr2zdsTvoNIpPD/g9mvCNsec40xJ+kWVeCRvVgcftdF0lCzUxfbyaXz+9+YV97ry5h90y
	 W1HqGgvkWEw1HhyKXI7WPOlSQuzTJC7DLf5Y9oTctv1V8pgd9eL9e5RQd003NZxHlHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TbsYZPrB;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D123A606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 06:50:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D123A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TbsYZPrB
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b8b77ce866so100830a91.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 22:50:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797058253; x=1797663053; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dylFjc8vrd+FDZmGgukifMfSMyPxTCS03N3zJ9AmtP4=;
        b=TbsYZPrBvJyxlFDndTTKGftACLvEuGNDsoOAzGM85K3L5E15eAfXCNQ67RPSdZOSOv
         akRJnLs7OswJIUtrWH5840buDIpgydsLByWpsExcq7nhjRwu6W+VH5RnAIl85TUXhOKw
         EQ4F8IRuJSb5dpco9jgVgV0l21qkqEZvQKW29V2dvxG9Wy27FYc5p0r4OsFqmz2JHFWY
         qeK7UeUuOBZhS6FfmaZpjiLQRDrhaaeepaMPom/AIuScCU1CaphvlbbCXSpe1sKryqxv
         WkZzQdFulvTXMLIvVV5ZkAEI5C5ylfJoRbUlwYnsw6OG9iPHGcvdGZuVsNmDYJXnn1fN
         etkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797058253; x=1797663053;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dylFjc8vrd+FDZmGgukifMfSMyPxTCS03N3zJ9AmtP4=;
        b=0W3rZcRIZX+Sek/kGhksZfERXKI/LCCY6SLcBOCJX0yhs+gza+cW5cFEbQ+1sxP4DR
         8HeIzfjU0J6Osn1xATBwQVHSchIbfuR6BhjoW4Bkx3ZAKkesV/YRBjsWl8eekngRTZ+O
         k7A2zCmfWrmqYHq6piFxGXYBQsdSxd65pffDkvz7cuhbsQ8MqePEj2OBEPyN2J5COxu7
         viUfr8pFfequ+5W++Mf12t12jiyDP0xEWxtFeGUPJ0TN8RzMDRvR3DThgR/zCIzaNWFM
         7Tu4ZX4mINHvIa3qMbXnf5Dkw56Z7W+BeD1ne6IJSMCB0b0PO0pKMLNlfAHXzP1De60f
         7VKQ==
X-Forwarded-Encrypted: i=1; AL+hErEIHNuSsJkIGTkhQgfgu9KO8/pwZvYWZ+JcWbqlKCCMfDJVG3LUNzheTq0SyJHv7FNj2HW/HCoiQo6D7b8=@vger.kernel.org
X-Gm-Message-State: AB4q+uH6OsjHMuqmQKtZ51yCHtAUpwkJJpt5mnbcKdFphUwOcFtVqp9A
	0lVWZ5yo5H54ChNV2zsfMMXxJe2I21RUWilM9dv18i3kfsKP05S7wxz6
X-Gm-Gg: AZFdTZcZ4qG48f8tKSrcIA2MHptCZruCypdQaFH8TuDrzjLNefExH8uzpyuHjC+SR6T
	kohoyG1gDcBGsrTc2wrzuBHhEfBZsm8PU7Za66hKCilG+aNX5/BXnnoTnF3e6cLC8wUEM8V0LHk
	MRD8h6jWpZPM0GA1AIipu/I9fCsdXnSTB0kVTSUQgTQT5Vsh9SDQwkWVi02wykY1AstOV6clVzh
	zqUzx1Yfzs2bqvQUmFDDAZks1AFR8+TpQgWdCUN2bC3/Go3NSCSno1z4J9pJ4TwHJztlThIieVA
	U3xdA75yXe5LyR0xOuZj+lKWfcRmUxXO4K7nJt5Kgl2PdkvO840Oq0t7sklzI8Cl/2r+Koh3GeV
	JYcmZhlClVPnuciDYmhHoL7GF1B8DyRrNDiC7FM5HmELc8BBC53WEAEjf0nJIfhn8HTHoNTvxjW
	Dws8qO8+PMOcXcHpPdcBs+ydR4/0H4Ajptez9S5HfM6LqnX0613aulMnY+7C4wVK29SEqIWYD9f
	1lQRFmK598V5TJcfqF0wXK27bCwbkWpKkiKrFE68tDW2XUHgkGZtfscSOXnpSyDSqECnkfyJ172
	oRaLgM+PhTVcArYfwVC2JjNeBA==
X-Received: by 2002:a17:90b:1fcf:b0:3ac:73c7:9c07 with SMTP id 98e67ed59e1d1-3b8dccc7cc6mr1795603a91.0.1797058253078;
        Fri, 11 Dec 2026 22:50:53 -0800 (PST)
Received: from WirsDesktop ([159.226.94.124])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf500fccsm6918363a91.12.2026.12.11.22.50.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 22:50:52 -0800 (PST)
From: Li Sheng <wirsbf@gmail.com>
To: Min Ma <mamin506@gmail.com>,
	Lizhi Hou <lizhi.hou@amd.com>
Cc: Oded Gabbay <ogabbay@kernel.org>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Li Sheng <wirsbf@gmail.com>
Subject: [PATCH] accel/amdxdna: validate element_size in amdxdna_drm_get_bo_usage()
Date: Sat, 12 Dec 2026 14:50:48 +0800
Message-ID: <20261212065048.366739-1-wirsbf@gmail.com>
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

amdxdna_drm_get_bo_usage() copies min(args->element_size, sizeof(tmp))
bytes from userspace into an uninitialized stack variable tmp and then
reads tmp.pid. Because amdxdna_drm_get_array_ioctl() only rejects
args->element_size == 0, passing an element_size smaller than
sizeof(tmp.pid) (1 to 7 bytes) leaves the remaining bytes of tmp.pid
uninitialized, causing an uninitialized stack read (and allowing
if (!tmp.pid) to leak whether those bytes are non-zero).

Zero-initialize tmp and reject args->element_size < sizeof(tmp.pid) with
-EINVAL.

Fixes: 1f513a3ec3a9 ("accel/amdxdna: Add per-process BO memory usage query support")
Cc: stable@vger.kernel.org
Signed-off-by: Li Sheng <wirsbf@gmail.com>
---
Compile-tested only with W=1 (CONFIG_DRM_ACCEL_AMDXDNA=m).

 drivers/accel/amdxdna/amdxdna_gem.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/accel/amdxdna/amdxdna_gem.c b/drivers/accel/amdxdna/amdxdna_gem.c
index f14484bc3..954c8a8b7 100644
--- a/drivers/accel/amdxdna/amdxdna_gem.c
+++ b/drivers/accel/amdxdna/amdxdna_gem.c
@@ -1531,11 +1531,11 @@ int amdxdna_drm_get_bo_usage(struct drm_device *dev, struct amdxdna_drm_get_arra
 	char __user *buf = u64_to_user_ptr(args->buffer);
 	struct amdxdna_dev *xdna = to_xdna_dev(dev);
 	struct amdxdna_client *tmp_client;
-	struct amdxdna_drm_bo_usage tmp;
+	struct amdxdna_drm_bo_usage tmp = {};
 
 	drm_WARN_ON(dev, !mutex_is_locked(&xdna->dev_lock));
 
-	if (args->num_element != 1)
+	if (args->num_element != 1 || args->element_size < sizeof(tmp.pid))
 		return -EINVAL;
 
 	if (copy_from_user(&tmp, buf, min_sz))
-- 
2.56.1

