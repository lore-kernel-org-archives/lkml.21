Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797715830;
	b=gcelVv+mEAM2Cz0pGLsUHjXn2LBFwCEXGIxaj9CzMizHFG6AMPIRkY7P8dwcDjDYOx2P
	 zpa2YpChCuqGw0WhYWOaZNEoukc1onqLsDaQ8G8Ux6+tqyS29xmaU0dEDf1l0b0TTO3M7
	 Z0nXmvfeXAqIRFNjvNO19cUxnji4mV6qvPYRWuN6Ch2inc2RIXrnVmmC5SQd801L50cVa
	 +zPjdzupnOtBsr/d6KC5bcafckhH77cJAJidcWDLc+KDJKOG4tuNtBgO21G+Jy7bRsHuJ
	 I8nMwquJMldi0np05TVQWjw+6hy2528mZjxaDGIwOOW2nFZtU0fLZfBaVQ40Coxq8zA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797715830;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pnI5OdDza2cJqDsw3ZH563h40+GJJ2Z+7t6cZu1v05k=;
	b=tavFwFd3zdq7kaNliDtFMkmlRZnuF3rjRBrzgRSl2uyXo1UN0jG10W6tOu2SJ7gRkPuM
	 V4OiXQ9pqZUuDSvlbHfrWJn8LHcwfshku29bdhWbtpBEGepuFNKPjLAbCV0XILcklnTfu
	 J0+LDYjPi0TYkjHPGEKQK0l7bU71/abXNsMm8AB7pN7MXtV+Ncgu7O3gv8U1Dp3m45B7b
	 M/BXew7Ais+dq0IBcLNErWpHgmaJeDECoGJfVSreU3ghEjjx1UCfzVGN68wRwKPFfkyZw
	 HvdXdRtK2w//CPvABq2zlDcZx50uvbtn0IGPYO4W49CgEfqt8vkQhy1iO+LetePtvPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pI6PZbQj;
	arc=none smtp.remote-ip=209.85.222.50
Received: from mail-ua1-f50.google.com (mail-ua1-f50.google.com [209.85.222.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0BC5606A332
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 21:30:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0BC5606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pI6PZbQj
Received: by mail-ua1-f50.google.com with SMTP id a1e0cc1a2514c-9a103509210so518479241.0
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 13:30:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797715829; x=1798320629; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pnI5OdDza2cJqDsw3ZH563h40+GJJ2Z+7t6cZu1v05k=;
        b=pI6PZbQjPLPUfhkVZ+t5NBh75Uxn4+JAS0YyzNzRFO2ZNMEKz0FJ59pzfHMHGOeGje
         aLMwL5MkNpgpdCGIEypnBdPeuGiWAXnzmpXbhLVvLfSP9XtK9/aEfEM/Oix1/qPHDf3D
         spJg6MporaCSzkI/Ffzxt7B+g7Zh3YeAx+zVMunS68e4mECX+G5nZKeA7iQr3ldhW43w
         Guv1/xh8+DqW8h2+S+ev52lXehqS/SmvaDMccMlLo8/H3EBBJM0GgMUgoCHU2FC9Vky6
         862ghSeuqQDljErg+/5jrqX5vtaBm3ZxO3H2d4PRYpO4y+QzXuuiChr3kS0qfluSy/YF
         h4Yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797715829; x=1798320629;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pnI5OdDza2cJqDsw3ZH563h40+GJJ2Z+7t6cZu1v05k=;
        b=OIFYv1DzOt3J4dj+mMpMoNNsaHFi6zjWdD9Ia6kTtseTCJ/c+8PPdbh3KZBQEQpZCX
         ZxXTe/8nnA3SW9y+LWlKLf8N/bhPClJu2HbTHiLvcFHHg5qwky1gbaHr8yr4yy49ZCsR
         +yzZLNulsDDyhsL/5F1SsuV/ggX5CKTtMN+HhGQkwLitpQANEWxLS2cFwFJU9X3Qt+mH
         JKPxBm9nkVuCykr4nclLfMq3TYC7VDFpptrCskbHZl+sh2vsTvo3PBL55KMFI8j1dfg4
         NkKZ40y/CR/3g838Cm2gXYeMLk3YS89Kzpe/i+294c6/DPQF61N/CXwuAE8b88sGqZS0
         hzXw==
X-Forwarded-Encrypted: i=1; AL+hErE/kqvlqeri/K8HAjR8ma90bBQNkif9jm4GzZFjex9Vpeltn+v92aRsfLl+rilSaDhr5hUv+HAfxbO/WYk=@vger.kernel.org
X-Gm-Message-State: AB4q+uElBgA4WEYduXk1oQaw6fFT4MU93FtkTnRBfxRyUCjIY40pwQhI
	x+c1hGhw68isqNBDbOvbMG7lYxdiY5VjhLpQiR/XSE0DQxFK+PGPM41f
X-Gm-Gg: AZFdTZdZTfeLGAtElLMx2tke900mWStmixv11BnsRZO77MFLcidWWfTvMKoOCsD+8iy
	k6TSyDfLQkIt2Fz5i6IYTUhCOx/PnDoxfj4vAPXMOSMo1cRyygCHFl9zgDswKrmVL6+kAf0KA6e
	Hku6zmS5bIBMIoVF7Isa47OeSIoMqVldyjx4avT9Uf/FyHrQ5M+r1Rs0FWBiwRGP0kddQXR8JPA
	+5s9Ro0RlfxUJpYf9VxPMXTRBX6gSUD6xLK8+q2DC29SUJLaeb7+23Ic5hIMzDUyq6f2hbUyzRu
	F631LsALu/viXXNEsO/6f4PKWcMTZ2L/irs/+JjU3Onq/ruyDfDN2I6FP0/qt+NDQtUbYeDSEPU
	m+BNwbBKzcqSSovLCqVMa640mx/GYVb5phfbZjP9dA5yNvs1aXnCCF8tc4Je+rW4aXRiiHaHiTy
	HmOKM07dgIhLAcBqyJifvUevcbvxU/6eb6d/+e8ZZIcKeRk1ivOpSF/PuQcGFb9s+IFStyTCGkw
	zO1VSU/VKr5Pr+l6HChbFYOKDFyGquJNTiXNQkt/Y/lB0Gqw+j6y+C2MnfdU9yZ4D32VA77dwZm
	cmFx0yayw9hhGC+no9sauWoMPeT2LL03+KlO78VOKNpY5BqHMxkTW7biidejRXQ1P+JjrahVo81
	7D4/X5w/2arKFGEYsg8hIzT7BA3kSZz1g/Wz7XO3Iv46DpLP4wrYAH8zVu5UYKCtq0vL2Fl9RI+
	AYlCP7RjHQJXTqoUg0ZaIfMao=
X-Received: by 2002:a05:6102:5804:b0:7d8:edcb:5f57 with SMTP id ada2fe7eead31-7dd9302be68mr541066137.9.1797715828688;
        Sat, 19 Dec 2026 13:30:28 -0800 (PST)
Received: from instance-20261219-201330.us-east1-c.c.kerneles-bugger.internal (12.7.24.34.bc.googleusercontent.com. [34.24.7.12])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dd9092c4besm769343137.11.2026.12.19.13.30.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 13:30:28 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: Mathias Nyman <mathias.nyman@intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Subject: [PATCH] usb: xhci: sideband: fix OOB write and unchecked dma_get_sgtable()
Date: Sat, 19 Dec 2026 21:30:03 +0000
Message-ID: <20261219213003.21882-1-davemadmaxxx@gmail.com>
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

In xhci_ring_to_sgtable(), the pages array is sized to
PAGE_ALIGN(ring->num_segs * TRB_SEGMENT_SIZE) >> PAGE_SHIFT entries,
where TRB_SEGMENT_SIZE is 4096 bytes. On kernels configured with a
larger PAGE_SIZE (e.g., 16K or 64K) and rings with multiple segments,
n_pages is smaller than ring->num_segs, so the loop writing
pages[i] = sg_page(sgt->sgl) overflows the allocated pages array.

In addition, the return value of dma_get_sgtable() is ignored. If it
fails, sgt->sgl may be NULL and sg_page(sgt->sgl) will dereference it.

Ensure n_pages is at least ring->num_segs when allocating the pages
array, and check both the return value of dma_get_sgtable() and
sgt->sgl before dereferencing it.

Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
 drivers/usb/host/xhci-sideband.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/host/xhci-sideband.c b/drivers/usb/host/xhci-sideband.c
index 6f7712f..a7df686 100644
--- a/drivers/usb/host/xhci-sideband.c
+++ b/drivers/usb/host/xhci-sideband.c
@@ -28,6 +28,9 @@ xhci_ring_to_sgtable(struct xhci_sideband *sb, struct xhci_ring *ring)
 	dev = xhci_to_hcd(sb->xhci)->self.sysdev;
 	sz = ring->num_segs * TRB_SEGMENT_SIZE;
 	n_pages = PAGE_ALIGN(sz) >> PAGE_SHIFT;
+	/* Ensure one page entry per segment even when PAGE_SIZE > TRB_SEGMENT_SIZE */
+	if (n_pages < ring->num_segs)
+		n_pages = ring->num_segs;
 	pages = kvmalloc_objs(struct page *, n_pages);
 	if (!pages)
 		return NULL;
@@ -48,8 +51,12 @@ xhci_ring_to_sgtable(struct xhci_sideband *sb, struct xhci_ring *ring)
 	 * that page links are created.
 	 */
 	for (i = 0; i < ring->num_segs; i++) {
-		dma_get_sgtable(dev, sgt, seg->trbs, seg->dma,
-				TRB_SEGMENT_SIZE);
+		int ret;
+
+		ret = dma_get_sgtable(dev, sgt, seg->trbs, seg->dma,
+				      TRB_SEGMENT_SIZE);
+		if (ret || !sgt->sgl)
+			goto err;
 		pages[i] = sg_page(sgt->sgl);
 		sg_free_table(sgt);
 		seg = seg->next;
-- 
2.39.5
