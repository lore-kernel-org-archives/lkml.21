Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796314578;
	b=vng6hu+eq/xZVxRhtOYFPk7qmgdTqPa2Eiys/10vebWw0j1gC/cFzyUG1FuinC88uZ1T
	 /aIYm7elRQ42n5oj7wMIINIpgdsGXuYDP4cU3Sec5iwlkMGnAKg3Ichbx2PDJTRQPVU0c
	 6mYWb7ByI7sQ6JtZLOioYkd1xJQ08/DXbRUGqE7evPKT/FlZHgZdUWH0XGqTkW5znEzYr
	 zUUWnWwGCrVf1P/d8BMZ3hZXb7gu/k40rIRyezlDyHfUB2vvcgVA6yGJRvwzccW2G8GKS
	 kraPm1qpLPPCLZ+/ztaC/MCSdSRJfJhwo0m2MRmDT6p6rqzVzHSDAPbEMu6FgcmdTHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796314578;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GOs3/HnJDDwFk1xr83jxtzAcAMypeV+m5e99nySqUVY=;
	b=K9aOSZMvevWJIDpsGwPthzzNLGulJr2lc16iBKmGJYFkyLlNFgTh8pDQb2Zsy+2m1cEz
	 ICt3iohktI+CnSFVEpmUlOwhPvBezCfJ2CVyluI0FxsmYAzkn85/S3EL/BRSN0mHAi8RE
	 Oq1TJ6DjeixbGvqTp22anL1FzbZaXpq6/l8ciHvrUEbP8RuVTcHxjBoUtE13R945IlS74
	 Rpm1wONX3Kb6BnHvm9amH6nzvWSGf9IjfE6l9VqjckWy79MGwQe2J6dKN2ZByW753GrKt
	 N2fLq7LW5Ji3EM3r9B2qgaAV2WZMDY5C6dM72guhXQEdR/ykYTLgLtG9MIWnM1BMM+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KVzQR0nI;
	arc=none smtp.remote-ip=209.85.167.179
Received: from mail-oi1-f179.google.com (mail-oi1-f179.google.com [209.85.167.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AB49606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 16:16:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AB49606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KVzQR0nI
Received: by mail-oi1-f179.google.com with SMTP id 5614622812f47-57728d87699so5943501b6e.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 08:16:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796314577; x=1796919377; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GOs3/HnJDDwFk1xr83jxtzAcAMypeV+m5e99nySqUVY=;
        b=KVzQR0nI4IZ4UsGAk0uXINri5SqAHMqFd4usyNqTVk3Sc6aKn9tfGKPNctim25yUKf
         +BOHH145tJsgoOOXx9jOLDszr5mAWnUvMffItF+lVWyuftfLrEKiMgtUbgYEKmH2uFR1
         cFaggg4ojq1c+0UxLfO23PgCDfjNKHzNSZRhkNu3rJyyyBGm9K1+Bg2PDAxMmhgOukv9
         MV1LSM0vzUAR+IYb2L6ZEx5BS4nSaKtzRL6xqF5B49ss4xOnMbJEwWD2FLsIKRrGRm1r
         R7UUbpQJeWr+D154TVIMpMbVhZd/B3y5QgI2Tu7/FVCzbE09Y8b+7ZWxsDxkf2roo7dF
         Gl8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796314577; x=1796919377;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GOs3/HnJDDwFk1xr83jxtzAcAMypeV+m5e99nySqUVY=;
        b=aD76J8TmWTMb6/CAl3XELpvk0tPtobPvifiEtLcFCRGFfRzss+0f3vahdUx5fvBBbc
         nPRLOQdOaoVs+2KPvXjtZ8pAFHjTjyWvOhgvnzQNtNCt9U4w47U5bMB4tY10YoB7dO0k
         mYUyUNjA8xNZ0BIUjTFfePVOXSdz+QDaudy3HPqcn4DiByhth3G6Z+8QSGCm6ZSgLxzL
         1Ekt7XpKCG+6AMh77LF/I5lPSYKKeeZ7zV6XaccPWDYVNtW4ZljtAxcSBkDd71VLwPjV
         N0qhjBTRoyCDmEQ+1NkMv+VbG2fBpLSToSRcxBP+pERdf82cE+UzpYaCZj66+HhFyBAt
         Z8vw==
X-Forwarded-Encrypted: i=1; AL+hErGIEBMa+V6XAQKT16ob/4p5TpDquCTjiXdq5YBfz99p5qs/czKuGtHxmtAnoHS+9An9/xidds9sWdvjAx8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+XQiFiQj4KyZVg7N33dRsw5hDsAjQu8G5cC4BvTZQR4FHWM9s4
	ljcmwHRotpRhiBKXswTHSA7B/RV9xO4MZ8quzHvWoF8k5CNzUVU3WEmC
X-Gm-Gg: AZFdTZfxUuzhMZwbx2B14jVKI9P9BhhJQ7AiZ+Ggmvm3Fy9P/VjIISdCGvgs2v0AG+A
	0sjXm6PlyvHU7dYDp10NfnG1KLyBKYCTH4DQs8f87UMZI+Hw5WHUAromm0lZilDX3R01kSJ/sZN
	hpU0DAfaYk8D02xmp4KpczZ0xcV+jmaI8NP/ZFbww8WUdeH5FChFydwcoiy2m+gzqfkZoKUPy5D
	UycK7tRjGHLtMY9AR5Jr6woeEX7Ov0ocf3lyYGM8VN0tHxw2oltSvNYjLIARnJNVhQ7edFpsj/6
	6T6tzIChjR4x8WrafjBvh8vP+uFnGT4cy6xXm8J3xB0ObceDWrhtL/VMyVYLiOFVolvBGRlpzCd
	IeJlwTpm0O+gqmuCFBzCVpLx4c0UpEvPtec1vTPwOt3sN+q9DghnKkLCsFOPRdvNhAD6zG7Oger
	n6Wu0LV7CIaukQ92dDoOdwV1RKbxKEZSi0uRrtWucjgs4YTxy6GQDjgaRSq8IVPRhIoTLMViXgi
	59SXeDE1e8I+2qmAmiEo5/89MzenFzN6Gn8vYOIe+vR/U9Ay1ih1I/0LeRbA1QMEwm8Zy7+BRe3
	JQX+WWCNVEX+mr/4RnlD/MLcxvPwx/0Xr8XUqpU/HAvdfrtJ3/0xyTwHFgyLWVok+0zWWqiVEN7
	4zIqfsz+fFUvxfb3b9ecLVdxI/42P8f39mUg07SeTw9yL9Ko8xVbzMQ1CRWg0qVWiWf+DTcQnpJ
	MUpQrVaO7H1x7/
X-Received: by 2002:a05:6808:17a1:b0:571:7f0f:924f with SMTP id 5614622812f47-57a0c6b7286mr46101512b6e.63.1796314576821;
        Thu, 03 Dec 2026 08:16:16 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57a3485e3ecsm32127002b6e.9.2026.12.03.08.16.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:16:15 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Borislav Petkov <bp@alien8.de>,
	Tom Lendacky <thomas.lendacky@amd.com>
Cc: Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	Nikunj A Dadhania <nikunj@amd.com>,
	=?UTF-8?q?Carlos=20L=C3=B3pez?= <clopez@suse.de>,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH] x86/sev: Leak pages in unknown state in alloc_shared_pages()
Date: Thu,  3 Dec 2026 16:16:09 +0000
Message-ID: <20261203161611.1974881-2-oss.patchbox@gmail.com>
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

When set_memory_decrypted() fails, alloc_shared_pages() frees the page.
On SEV-SNP the page may already be shared in the RMP when the page table
update fails, so the allocator could hand out a page that is no longer
private. Leak it instead, as free_shared_pages() does on failure and as
commit fd948c3f96b1 ("virt: sev-guest: Explicitly leak pages in unknown
state") did for the certificate buffer.

Fixes: fce96cf04430 ("virt: Add SEV-SNP guest driver")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
An LLM helped me write this patch; I have no reproduction test for it.

Compile-tested only (W=1, x86_64 defconfig plus AMD_MEM_ENCRYPT and
SEV_GUEST) on tip x86/urgent a7505e93b280. The path needs an SEV-SNP
guest and a failure inside set_memory_decrypted(), such as -ENOMEM
while splitting the direct map, and I have no SNP host to run one.

 arch/x86/coco/sev/core.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/arch/x86/coco/sev/core.c b/arch/x86/coco/sev/core.c
index eb2e853e950a..be73b8c4cb55 100644
--- a/arch/x86/coco/sev/core.c
+++ b/arch/x86/coco/sev/core.c
@@ -1519,8 +1519,7 @@ static void *alloc_shared_pages(size_t sz)
 
 	ret = set_memory_decrypted((unsigned long)page_address(page), npages);
 	if (ret) {
-		pr_err("failed to mark page shared, ret=%d\n", ret);
-		__free_pages(page, get_order(sz));
+		pr_err("failed to mark page shared, ret=%d (leak it)\n", ret);
 		return NULL;
 	}
 

base-commit: a7505e93b280feef120376e17e0c7fd2839c2f42
-- 
2.56.1

