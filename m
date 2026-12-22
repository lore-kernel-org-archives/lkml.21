Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797970832;
	b=Kt0d7LhTlvwF1QxmMuLFC0xtzuOLGwFDUM6HYec2XtgL/MvX6jx5jeOzA5rLrbJ2khKo
	 BpXe3ETyxT+tJjNoQvr+pkvTNyxwvc/3scWqPpOTCSaFK2bhoUsOWqd9PVaBQfn0gJc26
	 0y6CEpsTTBXq2JMZaWhJ1pVVXV/us3ZQS/+iGpW2caoJV7yNub4QA9LE3IdJ0b4VokMFN
	 bEfab4qDYEYj+tS7en4KASh3V8MBRImaXv7+Gjh5XBIdqydA8bTgRaAsNjiMpfnWCwye5
	 IHsfo7l+Ry9xJQPYkttEJov1I1HK7MsKm6VQCyVNE/GpiBWYUwSd7i5CExJvlwGKSKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797970832;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=QLlLgUeT4IKII4MWL9PCe6kQK8T5N/PKScALqDkozxk=;
	b=Pd81utltSsn5wEkCD874g7AbuxtHXAYY5XXBjcqbk64hdNISwoFNi1Ld488EAANAh8+P
	 MwjcmmC9fwdKFd1sDN1KT/XmEv2ocac7v2z4DUvZoYwJMO9cKqgoe0qr0O0JCqMrpyzNk
	 gBKZEi5tOlh7K5HM05lxnR9Z87Gh6XLygCXcjEZDmpn5OTS9nldtcLEzR/fbvrEbEuEYt
	 Bg8O4UPG8GvTGUQ/YAMaHTjGkiNpNvULaQwbucj2iAdcNZrzJboJ27dq5W6qUHPN6EoIE
	 /+YQRUA/hRIns9dn+lTvDtOJnMxC7X2vpAX5ss5LxTXvN6DVOIYI/sBt2iAXyBpBqJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zfqwfVy9;
	arc=none smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69FC5606A680
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 20:20:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69FC5606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zfqwfVy9
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b9149a795dso11687227b3.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:20:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797970831; x=1798575631; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QLlLgUeT4IKII4MWL9PCe6kQK8T5N/PKScALqDkozxk=;
        b=zfqwfVy9wCuosUTAsvdAZq3qe/dXxkgqf8+odm53LoHjNmhWuEPG7REorLFNooI899
         Zux2ERdweqAqUOgZ/ZdNHVy+fMk8tw0M0szVQg0b50UaviNs7o5W7h4jx71/G24/tEIN
         BtOPez6440XVQHY9xfHhNMjJWZMMYQDXdAji2tb7Ii3WV3nxUj3FdzLI7M+GdVSM+7fk
         HuUbv4b2ThvQXt0kHlc3TIXEO24XxkXGRlW9Ak6jVMutROThklKUCl5CWuwHebSmRCzr
         KFMNekKV7fjoC1TzmjNydjT8QfAt0U1gtRAxgXov3bmpY4pDBR0334FT/iF7jSCSoowk
         HabA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797970831; x=1798575631;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QLlLgUeT4IKII4MWL9PCe6kQK8T5N/PKScALqDkozxk=;
        b=MC50Px+yMvlNNS1v35MlZgd1BNPD06YXKQQ13Pqw3fn1Tays621pYJNwMjaiNVG88B
         5y7OsYYqHtUywM2Xyf+OJeoYJfznptf3daFGWBQNmql0ODkJefnbydU9c1y1VN0CK1/N
         qadJ7oYxAbSbTNm6J/7d4FbfhCaO3kDlmCaNJZ+eC/FalLaSCs3MW8LMx4kH1ESQoDWQ
         BqE8B9ypg2NwVXpj/9TYYATLn0zvoJmj+fvUJIz4ZcCRwjwo0CEdOEr7p9U+za7LrA2W
         F5PsbQFUzoYcni88TOcs0PktZUFEiz+ZoYywhNKXANr2tCEFQn67fjteR9sJCE3ppFzl
         u36Q==
X-Forwarded-Encrypted: i=1; AL+hErFZUtPkwYfS0P/PtWVwpW/hONnxE/Fqy0qXSvH5piShpMwmdYWfBvJkPvNdTEK6gZL3PPRI1rPidu3puWI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGIsNEo/LwhPY63e2qROVHi8UQEBwJYpGVBMRDw/KnrcENuCL7t
	R0e/EB+7xXVgiV3AhaWTRTVtywHRhzD9MdosQSSOFfkht4kTulcHR5LE
X-Gm-Gg: AZFdTZfpve3kV+qAfp7H4P/lgEn6o83lOFc16DbJmOyps4K/aAtU1oU16mgJMfn/sYM
	rOS0qIavwj/1aRru+DcvtQv9iPBLz4cKa5C3gy0rtJHGOF52aA/Vd37jbMzYhm2snslqQk9Kc+T
	yU/6fzAzY4+/8GtFT8dzrkkGmzSno3AGAVf02KwGslrKnRH0PXb0pVbkAwJCPMhLVXt1hCZ3AZ9
	C67zcZkY9jl6x15JEbnS0THUjqCsUZv/NS0Bz47+jX2fVmgjwkFEt5WoyESmpvKMpMqRg9jTkB6
	SHF0rVEpxmJNSxYoYp11MhpNxKWSyHT5XqXcnnJUFajBUB7O7E4cxjfvbb1ThudFL7ZeCctMtx4
	6/yHyFwlY1CPVawk/BvqHWXXqfzP8Q2wRpbcZs+Ozw8Y5mtaQ3xIrVOjXhqJz7zv5ML7xT2SkoP
	iKpENlZz6hN3rjvzGv5tGs++2cNlzlYKFCW03wCW4/1Wka3jIOOloKgGwCDll7ep/qWLJyoaY3m
	4yXwd2I2NVf1sMuTKexAebxSw75kfGL/R+Jzy7Ra9o/nDhMVUKBpKa5U1YCvCOEbI7BurBtJ0Ok
	rKAEqOpMZVzARjis/uR+M46UM/wmpR6hSi1gCwP01NsaVJ2SI8ENvgQ5nqZ3GFWN6kEnXPBDSZB
	hCCF7hHfIuntPNL/OtgXYPNf4NxznlMTr/WuQTve7ZsLXT/hNUYTpzaynyyUl0MQ=
X-Received: by 2002:a05:690c:698a:b0:8b4:fd7b:be17 with SMTP id 00721157ae682-8b9269422e3mr2287257b3.27.1797970831546;
        Tue, 22 Dec 2026 12:20:31 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8ffb5841bsm32975587b3.17.2026.12.22.12.20.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:20:30 -0800 (PST)
Received: from [10.0.0.45] (wg-ocga2026 [203.0.113.45])
	by framework [203.0.113.13] (msmtpd) with ESMTP;
	Tue, 22 Dec 2026 15:20:29 -0500
From: Matt Turner <mattst88@gmail.com>
Date: Tue, 22 Dec 2026 15:20:27 -0500
Subject: [PATCH RFC 1/5] drm: disable write-combined GTT memory on parisc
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
Message-Id: <20261222-b4-parisc-radeon-coherency-v1-1-116577b78bd9@gmail.com>
References: <20261222-b4-parisc-radeon-coherency-v1-0-116577b78bd9@gmail.com>
In-Reply-To: <20261222-b4-parisc-radeon-coherency-v1-0-116577b78bd9@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 Helge Deller <deller@gmx.de>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-parisc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Matt Turner <mattst88@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1834; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=h7h0FrpvFOXsPlu3LR/bnovLrWSiabgN7k8Wx6t1DGQ=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLK1bnfVPWU96XXynqturKnpZROXrhe2txQr6ma2GMw7b
 bt9doJBx0QWBjEuBksxRZa49Yoss9p2LPU5Lf0LZg4rE8gQaZEGBiBgYeDLTcwrNdIx0jPVNtQz
 BDJ0jBi4OAVgqo+WMPwVO322ziqL/aOKsk2+i7v0SvVfE1ku7dr69VP+on8T/5mnMfzhku98n/e
 14Z6n5PJ3s0udqo+tPZaq8KLYyijvatBR4wo2AA==
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A

On an HP C8000 with an RV730 (Radeon HD 4650 AGP), the first draw from
Mesa hangs the GPU: GRBM_STATUS shows VGT, PA, SPI and SH busy, and
SRBM_STATUS shows the memory controller busy forever. A soft reset
then fails with "Wait for MC idle timedout" and the ring test fails.

radeon uses its own PCIE GART on this card (agpmode=-1), not the AGP
GART. Mesa allocates its upload buffers with RADEON_GEM_GTT_WC, so
radeon maps them through unsnooped GART entries. The kernel's own GTT
buffers (ring, IBs, writeback) are cached and snooped, which is why the
ring, IB and copy tests pass. With all of Mesa's buffers in VRAM, or
with R600_DEBUG=nowc, the same piglit test passes, so the GPU's reads
through unsnooped GART entries appear to be what never completes.

PA-RISC has no write-combining anyway: pgprot_writecombine() falls
back to pgprot_noncached(). Return false from drm_arch_can_wc_memory()
so radeon and amdgpu keep GTT memory cached and snooped.

Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 include/drm/drm_cache.h | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/include/drm/drm_cache.h b/include/drm/drm_cache.h
index 08e0e3ffad13..e38d5c735a89 100644
--- a/include/drm/drm_cache.h
+++ b/include/drm/drm_cache.h
@@ -67,6 +67,14 @@ static inline bool drm_arch_can_wc_memory(void)
 	 * optimization entirely for ARM and arm64.
 	 */
 	return false;
+#elif defined(CONFIG_PARISC)
+	/*
+	 * PA-RISC has no write-combining: pgprot_writecombine() is
+	 * pgprot_noncached(). On at least the HP C8000, GPU reads through
+	 * unsnooped GART entries appear never to complete, so keep GTT
+	 * memory cached and snooped.
+	 */
+	return false;
 #elif defined(CONFIG_LOONGARCH)
 	/*
 	 * LoongArch maintains cache coherency in hardware, but its WUC attribute

-- 
2.56.1

