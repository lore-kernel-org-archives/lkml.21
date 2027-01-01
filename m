Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798762498;
	b=q+4/Dxxsvh8fxW9eWg+uNzE1vMxvAy0CKdCSCuRnnEhUvYAWwRn2Z/e8VpPrFoXiZ5yO
	 +F4O8VQ38FoE5FAda9blFQFI6i610hYL39CBrNIy3KuoJEXj+E06SFMUDYIEOKDeZQxg4
	 IH4vvee85AN+Oc8MvZI1k20wY8O3RdLxAjso+f43pnI2hZT0GCu5/CKoBFq6TDh9a36ck
	 m9mUBuZzvwipN3EMhjNzCCxtTHNFZtNihPOYmyV9ssflceJ2fSEVmp3opB6Y5aL1502BO
	 8fm9BiAESB0tKh5QhpmF7ua6LXENTNteRNBN5PSGhXLr+0NROvxYJasP0qe7ap1z7JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762498;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=NaBJhlhALBZ3ZJ5UYh5CsCKHmX4/LKDN2KMNdXMPDek=;
	b=h7JJI8zr5+xjTfGbzSdhSsClKLcEgx1uaVzIEpz00nk4iXLsaSKgjflo+Y89v4mblqMN
	 26j8P+COdJSCl08QqzMBgnep9WdnyATIxRhlMyeCAvm7/TcdKOMkttiVFOi1glCiio9pH
	 994Hh5xr7zlfz0W6C/XXDJwsX9zhJjDTgXokwWo6VlLupIzSXN6CM95ofskRoewzfn9PR
	 0sWv+RErmC79beHVI77IKw0uXwZaRbqGKz00ArFEYWvZKTGROHCOVCbf6YTMb5aDLiPUs
	 lr6yO1YKA+i3nGcWDSshopmEWeEgVtSdtQiRCxS6VdRtDU9La7Jt46xjeE0j23Fz78w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pWvlZt3i;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBF86606A31F
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 00:14:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBF86606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pWvlZt3i
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ef523ef9aeso7437711f8f.1
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 16:14:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798762496; x=1799367296; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=NaBJhlhALBZ3ZJ5UYh5CsCKHmX4/LKDN2KMNdXMPDek=;
        b=pWvlZt3i4rXIU0TaG2rEJWjoxhxj1EDD87XM5UZE1oyVtdb985Rp2nILMu/+4eXdZF
         tYUjV9R5n2Tl7HmXKZMLZVfJ3aPO81yjJck2yGYUe6bJquNdl5WBXv7Sp0J7P2cCUJFm
         s+q76zpoN+B6SkV09nwRvBaivrvLx2o58PyQFDZVp980hcsHRSGpL1MXkIoJ/uOT+r0w
         fjtlP5NNOVf+jHOux5x5nQBjBn3wDMg3kk1H/8vAF6ZRYaOojJ/7TOIzzx9w+NyG0s1T
         iRsxQtBtPnfNmyR3/eHy0Q9CfnlFdJVF0BgnSML0GJX4k32ISVuXb+CevzXhQi4LA02N
         v9pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762496; x=1799367296;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=NaBJhlhALBZ3ZJ5UYh5CsCKHmX4/LKDN2KMNdXMPDek=;
        b=JRvVrAZ6B0LuT054e+ATsmlbnyg7M8g9Sm7OD/i2osGNjbHcq667jKBt0JMKaXVXXI
         0aOF9zsf/myG4T5BZzYKgZp7ot4+4sXV50PLyn7mVrRKNOtu2i1epDI6GVeh7I1loU7I
         cAefj8F7NvGsckD0QhD0xoORFM/VHyHbbApu2y+GCWrSzmWaol5oIx0m0d1jDMt6cEwZ
         ei4nqN27MoNXAg41bvJM1zd7TusY02pv6rbzsfahWqG0YI8P9o8smLARuqBCXd32jpRj
         rrLXMmW1GsqBSvyv/jH70QlIcUcs2Cn4JQsXHySvv3/rg9n7lhePwV/tTpEdiL/Ov93h
         pA3Q==
X-Forwarded-Encrypted: i=1; AL+hErGxvQxaMr73PNb+ZMVe8a8Hu64ej021o8C1z8CuMakXI2R0S6IDKiL9tr0a9q4jhW16zXwR3QkXNSLfKz0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFsW8Oa8dyvSOgDhXulAb+fVW8m/CRik/p4tI5jUNR1Kh1G6eVy
	4L6IbDYdwpsA5jhinnRg60RjhnfScWE1RVpuPkxU4qDb3hiGHn32YHAw
X-Gm-Gg: AZFdTZfQTXQKf52LungmXRrCKdohLfOliWXOQl8E94TH60vzsavHZVw3M1m+EssJwrB
	5DUqGkQ8jhhs4vhE0FpaRovb/wVD65UYtPFoxdvylZGy5MIvdEyV3zk329QTJaZZ0XkFqhCB5/Z
	amaAiC/7lnLvvaSOxqLCOCBGSYFdL6lsaKhj/3fKQaGWhKjp78ixXXKhPCLNJTni54rV79/FlUF
	9K0l+F+zxfW8NcsYUUH/jdZCste+EX7SyW++vzHX9txUGZi9fkIVxzWaaQBLP9VGmtEvVqWVUVk
	N7z5OJmpnWiT+Wikv4MF2/Mh7RsWBTL+gWo3JN80kJxVapk6cuzN1wJRkmBw+gURKI9eczqGOKn
	zIx2CUJm83JHcAf7FEUT1z5E5tvLusf+UqRi9nIGJtZaMPEbB48zUHT+okgYFqQIDzYXMLX9vsU
	q6XScuzW7AoTqzq0ea6qoYENEgheLJHvGRH0DorEIxUDsAzsRUkvInFjllnZBuvv7BTa79uB+oI
	bomtCy/GCVxi4mEILkKQeB9jdyXXS5Z7IM3an0ZgvTnsdxFyME4VEzeYgNpaU6OEFJu0hF8IerG
	0T4LGJ7R3jgs3JiEHPUk+IGLgEMQXuYZQIYOaYp4V9iX1EKAqkiodVoY9g==
X-Received: by 2002:a05:6000:41d1:b0:492:9630:6a7f with SMTP id ffacd0b85a97d-4f00e1d850fmr46436694f8f.55.1798762496260;
        Thu, 31 Dec 2026 16:14:56 -0800 (PST)
Received: from [192.168.0.13] ([24.133.120.15])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efd74898d5sm72194126f8f.25.2026.12.31.16.14.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 16:14:55 -0800 (PST)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Date: Fri, 01 Jan 2027 03:14:49 +0300
Subject: [PATCH] drm/amdgpu: drop the runtime PM reference on fault reserve
 errors
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20270101-amdgpu-fault-pm-leak-v1-1-806137e13113@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQ6CMBBA4auQWTsJVCzRqxgX0zLgIGDTH0JCu
 DtFl9/ivQ0Ce+EAj2IDz4sE+c4Z1aUA+6a5Z5Q2G1SpdKWuJdLU9i5hR2mM6CYcmT6ojTX61tT
 3WhHk1HnuZP1tn6+/QzID23i+YN8PuzqUpngAAAA=
X-Change-ID: 20261230-amdgpu-fault-pm-leak-6bcb6574942a
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
Cc: Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>, 
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798762495; l=1506;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=RmtPlrqo0WW1U4jOpv+fScdcgL1R14qytamysMZJR2g=;
 b=yIUvsUI5wMOSr4pz9lqctxWWyIFrRmQoN1BGUVgmw0gPuvQx2fiJ95VJ/QeKz3naVTfYyQMuX
 YZRylRUAvXJA0znZ+KF/i74CIrOJPIAFJHWV4h8HHNFE/TKJ/Jqs/1Q
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519;
 pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=

amdgpu_gem_fault() takes a runtime PM usage reference before calling
amdgpu_bo_fault_reserve_notify(), but returns without dropping it when
that call fails. The call returns VM_FAULT_NOPAGE when moving the BO to
CPU visible memory is interrupted or busy, and VM_FAULT_SIGBUS for a
pinned BO in invisible VRAM. A NOPAGE fault is retried, so every retry
leaks another reference and the GPU can no longer runtime suspend.

Drop the reference on that path too.

Fixes: 0bef0a6c2cb3 ("drm/amdgpu: prevent suspend in fault handler")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Orkun Emin Sarı <sariorkunemin@gmail.com>
---
No reproducer was run. Build-tested with LLVM=1 W=1 and DRM_AMDGPU=m.
The code is unchanged in mainline and amd-staging-drm-next (15.12).
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c
index 3962b9f08d..b3c607a58a 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c
@@ -133,6 +133,7 @@ static vm_fault_t amdgpu_gem_fault(struct vm_fault *vmf)
 
 		ret = amdgpu_bo_fault_reserve_notify(bo);
 		if (ret) {
+			pm_runtime_put_noidle(ddev->dev);
 			drm_dev_exit(idx);
 			goto unlock;
 		}

---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
change-id: 20261230-amdgpu-fault-pm-leak-6bcb6574942a

Best regards,
--  
Orkun Emin Sarı <sariorkunemin@gmail.com>

