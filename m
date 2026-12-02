Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796251003;
	b=ss+c3lgwhuOAoX30kFwuQMOlPyWuX4zy9G1srbS4vbDUDgL/uNc2TaF0U+f8cO2S4RZw
	 ZwqAXmyLDTB9V29gMd/rpc4eqBrzIZfoAg1ld+ZrG++qna2EEA2Y3FOtDYRR5YFB9HMBs
	 w8BudVGYVJpMgJIkPKU7G5o34YHaOBrYH5S7lvnlcLAoaBRUM1+6viSuVpVriVNgAOdqt
	 emLcxsTSL1vUIqjuu0xRtaLINlZshLc1cpcLYjfhl0J/Ah50tDFWESLT0WmOID76azpPd
	 ieMhKBbbkKse1VYVge1mjmoWm71CafeoyMFyAV6yOhjAwhEU42kAopXhl615R9y9+pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796251003;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=OLJBKuV5vRF3OD/91yN5yI4zwNBrUm/STbY3Y3zQDn8=;
	b=cQCwkbkZ4XBvxvYjt7TD4fn+7wSxyUK1VJ/fcSbKeGvKa/mICwqYTlKeT35UrxcVCI/T
	 RzjCnqcWwIpE4xu8eeoRcn6Tlf1rQEkSFzugmGUFbeNrUwXCoue53GDLTGj8WrgUwYWjw
	 1wrN3Q0g36Yzv6ks+bcBevXNn5mys8R5WZem5zKOfoGVhaFsRFcj1/crHT9NzJoAY0yr9
	 Zvy366bJyYMgF3pSqm1LCRHOfAGnNGwsT0w4U7y7c57utDZ5UOHCGQmsXXnP/fmin4b9g
	 fXq+dKvrglY32coUTb170Ok7afqOcPMXvTumtkug+4GMe9c57+74dI8RdZB9040dp1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nhg+Co+W;
	arc=none smtp.remote-ip=74.125.224.42
Received: from mail-yx1-f42.google.com (mail-yx1-f42.google.com [74.125.224.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5F75606A69C
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 22:36:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5F75606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nhg+Co+W
Received: by mail-yx1-f42.google.com with SMTP id 956f58d0204a3-67583c777abso424998d50.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 14:36:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796251002; x=1796855802; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OLJBKuV5vRF3OD/91yN5yI4zwNBrUm/STbY3Y3zQDn8=;
        b=nhg+Co+WjuusCtnd3uDxS37iLMdjdl6RLGlOrm1pnnGjoyjp30zDhkEf72WKbGOwPe
         bzoWJC9iUyd2+beaBrZCfR5tqA1L/KYkGmMwBSrrJo+cRultGto14sk0LATOubLyffVq
         OCon9Y1cVXAPjfwhyeALaMktTTESgUVYAsOKDJAS60Qx1E1RB7qz+yOGJjv8xvQt4FP/
         b1GE9czd6Ogv8j4XAGJrWskSW9vyZCrNZDBoboEl3WeEdcJ35ZMY/imRwvWIIYkHdfY7
         Y170ffKpmGJgJXaME8jtM7yneDPGCk4rb2SOeyH3H6f4scAOp7UW3iDDJF/HJKCU15nO
         PUkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796251002; x=1796855802;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OLJBKuV5vRF3OD/91yN5yI4zwNBrUm/STbY3Y3zQDn8=;
        b=YWPZe5+mlMvYvxIuxFF14pI1mmyR933D7Aot+HNsfUZ/IiIRWJpqOaY3n3I22BKHLX
         jzwlVinVcF+8vvtVLh7UKbxs2uh5hxpgrKqYsgMm1AENJg9x9quXi9fYVY7aIkMK3pW9
         0kMyEMBGbqHH1m9tymIqL9XkthC0ERSkDSaK7C53lgCwLE021nloMZAzoR9PjqSuPwjz
         lgVyXQcbZfFlc/D5yEJO3JsDtcuoNGk7mokI36tLwm8JTP4eAIbBUwRa4aIZLbmjZ8lX
         kbRw8gw36ve7pFPEmXU0M6kXMq9GJJQiaQ1nG3VG5ZHxsG7PajpWx8KUdVxWr5q7vLlu
         sfwQ==
X-Forwarded-Encrypted: i=1; AL+hErH4fJFjAh+hHs8BV35dzuvi6Wpf1yv6hiwOBHtVvddAoG/+39dKsEAZ936BrF8y+l7wxRUua8WxKiz2aks=@vger.kernel.org
X-Gm-Message-State: APuU4Z8MdBPq0MIrpkPOPSELnPpxFvWDoWvHK0Ipi9ROj86AZF4fuEeX
	cq09YRQZDA4HvB6ZZxyQyzfm9cBVOk0zrttzDH25sFCDeH7s1UDKXrSU
X-Gm-Gg: AZFdTZe/lL9cZWTcgzKHrkBdu+H7vj9ZJzBB6Ou+STTY1Q/flpDI8UVPHzp1vSSMvSL
	cKrAtkiSRBDqSkMKGHRTTdrsrvJGzZ4Txa+BrZW8tY6jrA8kFkQxVCrvU5gtfXp96J3dt/2sS6h
	SVeZ0EfyCWrcV9OAOEuCzGfQatUENktaep05lRlxV8OPokeSH/kyjy6qB6UELXGIgH5sS9rUE/4
	Y3ngpoDEISwJnRO4Z6TInCMn5bgGfKKWAzwJrceUbuaHwJ4Dy/GwKv44uddisPRf9fdbUs813cs
	0urMu/nkof4lXU5u0pOYtZKLdPqE05CNvKLyrhkbmsYb33B7kGry9xvI+kzrKUnESB5P10YfGd2
	1v+Qi5YXPwGBKvFdkkYP4C+CttrftTunqlrHcWkv6X71SFZQl1rrr85t9ZnHNAJe8rST0jAsUfp
	1nMAPcVavnjGdWcSpHL/VGUiRZREXxc7NQLUrUgLmyyT7ECLl+TNKNIXYZwBZCk0o4rtUOYN5M1
	eOVJaVDsKY+GrGyxzMdllH0XRXBD1SZ2ZvKl41wAHYUJFQyPsP0EAvHUG2AvnFWF9kcomS03V1T
	oPIHe2UgcMMo+U3JCBrTsRHqw70xSN3bENG+6FAyk5LnDKL4QNZSqhm7AUL1MNK4zz7/7LdVvB/
	cgAztHyXmezDvJVqnrPic/3qrKN3ytcJSMJy1eGGZeNjaX8Kx2qG/F+ilWqvSTHP+/4TMmMPahI
	BBaKWLQ9QdC6eAuLO/HQ==
X-Received: by 2002:a05:690e:1c1e:b0:67b:ea3a:1543 with SMTP id 956f58d0204a3-67ecdf78636mr136270d50.14.1796251001647;
        Wed, 02 Dec 2026 14:36:41 -0800 (PST)
Received: from localhost (107-220-129-194.lightspeed.chrlnc.sbcglobal.net. [107.220.129.194])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df3354415sm19117979d50.11.2026.12.02.14.36.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 14:36:40 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Date: Wed, 02 Dec 2026 17:36:20 -0500
Subject: [PATCH 14/14] drm/amdgpu: bump the devcoredump version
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-amdgpu-devcoredump-v1-14-3dfa0e033b97@gmail.com>
References: <20261202-amdgpu-devcoredump-v1-0-3dfa0e033b97@gmail.com>
In-Reply-To: <20261202-amdgpu-devcoredump-v1-0-3dfa0e033b97@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Sunil Khatri <sunil.khatri@amd.com>, Trigger Huang <Trigger.Huang@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Matt Turner <mattst88@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1099; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=ehDssQHRnz7bqFGRnrD7h+CedWqq7tnvV6Vt1i3wb5s=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLIF5kZ+POzXrtV1T0j5zeqkJpkt0h/OMj158+CNwpfE3
 QflK5887fjIwiDGxTBTTJElbr0iy6y2HUt9Tkv/gpnDygQyRFqkgQEIWBj4chPzSo10jPRMtQ31
 DIEMHaN4iJweg0ZmcXFpapFuWkGRQ15+SWJJZn5esV5+QWpeQXqBXlpmWklGRn5RcSrQCL281BJ
 TV0c3I0MDE0tHCzMnC0dTE2dnJ0MnN0dHZ1cnI0tzEwNnS0cTV0tzBi5OAZhrPukz/C9pf7dO/u
 V7JnHTHxm1K99aBccEGcQ2hepP+9oicKEux5/hn8VTfe+t7LJK8pPljbOUTxne2HrRZsoh57kl6
 Rt7rq2vYwYA
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A

The devcoredump now has the thread that submitted the hung job, the
unsignaled fences of each ring, the number of dropped dumps, the VM
mappings and the flagged BOs, the last printed as ascii85 rather than
as the hex dwords used for the IBs, and says why the IP state or IB
contents are missing. Bump AMDGPU_COREDUMP_VERSION, which commit
de009982c6aa ("drm/amdgpu: Create version number for coredumps") says
is to be incremented when the format or content changes, so that a
parser can tell the formats apart.
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h
index 00982cf80809..8f2d32745a84 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h
@@ -29,7 +29,7 @@
 
 #ifdef CONFIG_DEV_COREDUMP
 
-#define AMDGPU_COREDUMP_VERSION "1"
+#define AMDGPU_COREDUMP_VERSION "2"
 
 struct amdgpu_coredump_fence {
 	u64				context;

-- 
2.56.1

