Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797970865;
	b=3BLQ13HkYHsC2sj1In96Y9AsKY68yqaNL5yH5Aby8EJ2kMZc8jEQeRzC79gFVBEkeNHd
	 O4qxgQbwUpNLQfF98vyz0fQR8f4xrdv5ybWxcF838rBlcMz5YbdR71fwpJny3dpzCO1BR
	 lm9/Tydc/SIOVVEKYjV4Bm5C1rg+qxnUMiazWprfg1zLg8fnSGf6C8v3jQeg8Ev00kn1S
	 c5ln+SsscD/PuScYbYVuxyQdciG4tYD4HTT4sp+4PotdL0csH6JIF1ooBhQZeDV2m3HvX
	 +5hTohvAeB/6QpBPu8T0wIPxtItkST4QRDZoylnAJWghgVSTMMDpgowzA44NEOci4bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797970865;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=E8hgjfykyY1a6hBybIYVmdAy7c7k97GzlPbgYohtGzA=;
	b=UfQyKHB3VXbyRNsJltDhF8XQC6T9uPLXO46wqHAyqFdwVD1TGMo+YAoWKeP9WWL5IkCc
	 ze6MPlU/p4yH0Ys9AuWqy3omHVpeScH72E/4yi/mQHNRmhX4WmEqnFMV0bghxeHAHfB6g
	 piTGPmHfnxGRAL4gyiT8rm0UEqlfDxreRnl/ZCPpYyvzSYOTkI5Rb6ibnvCD4HPMIVJvZ
	 nIUQGrOHF2SGV7VHhPX+6Rco2gm2Vd9NdWajzR8qhdXvxASlb3ACTK2bvjsinsq5puKIz
	 Aek4Mw9KMJ2rnLsWdPGzrSTO6gU+enbvUWI4g1GOfI7Nj1jAannRhjYaRnI+qpOJx7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HheogAX5;
	arc=none smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87E2D606A69F
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 20:21:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87E2D606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HheogAX5
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b8ed09eaa3so10803197b3.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:21:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797970864; x=1798575664; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E8hgjfykyY1a6hBybIYVmdAy7c7k97GzlPbgYohtGzA=;
        b=HheogAX5YFrbqjTgzLRgi9q9DWwX4tc8JlcfsksD0vMb360SLYJhSqzK24p2MbGQDe
         N0UmrYexrJ4gdu/6YHgihEqUI47/wfEIagQ8VStP8Q2vcK0DFCE/YqJ6k5L+pFHUf+Ur
         cRMArDSf3pp8C7jev2TChLD5+Lzmf0W5t4Cpu4DJ+tEOhAp5e/OTsY1dFtMdvXnuG1I8
         hnBtHW5oDbF0VHUoqBH4hyN7P2QzTdV167Rjti1DMhaDAvmOjJT55l/06oLydgdDTniK
         n1fpobnf/0I/O+dA3eH0gmyyzfJAShYPp20RN6R6EJibUV+v1LA1DOpLwlepm65Zy0C1
         bSlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797970864; x=1798575664;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E8hgjfykyY1a6hBybIYVmdAy7c7k97GzlPbgYohtGzA=;
        b=Xzga7rEuUPHCeoHQZLxYvSxIeDxmtyodd7ZgHtMfbIvUmUgihOA21Jt2cS6p0ZDKYu
         qE+U6UowH7cRz+7oPx2BYND0CVS3J7J89QR84d2d3N/b5QTm/O9y1DmO9Cuj6KZcG4Nm
         Gkp8hgK5ZxlAOWp/zaTjLexuRoR0dlKoA36qyiXm3chXneVRxbIBKFsJrrv9KtsTMkN1
         REmKkfjG5NFu99SEdcqUMnCmYIQPs7W2EShLOY2TgrJw38hZmVII+3BgmML3K5/ZGhpx
         opuhzjbcOHyaf9XCRJfEuS+s898yCFEabe/Wm5uyLtyHH852nLNZx4xfKVAtSe3asnym
         cmvA==
X-Forwarded-Encrypted: i=1; AL+hErH6bE/kdDMUpCUaoZ3hCBXpxhRQOmp+V0kyEubxsa0Y3kZ+h/TpxYJFpgoMH3AwE2yDA409b915kZ0te7E=@vger.kernel.org
X-Gm-Message-State: AB4q+uFNMCMxuIyEubd/e4cDrhEDBBh0CtDy/DRrUQ9k3MJGo3FyjEG5
	x2Iw/xnWsQVj48zE+Fx5o4/uALap17Keps/UufmkMpDp//vVdTrKH33S
X-Gm-Gg: AZFdTZdMK8vAKMjLq/Lurg9eQHDcyKjz95E8d0x75Ljzup2HegumWS9dr+bGHxbos+s
	zuFFN8G5As3DBg/2r95UzdAJQnrZJTq61acAp9FfaILtHdo3YtvcrmzfJHDRP8cmF7hhlHK3xs2
	kWxL8QZ9wT6bqMUr4tox2n4xmjFvxtU6SbM3SXMFnsJmOLTfdWm36QMrBD+wz88eRO/X3b8JvRT
	p5GrqFCPB3lOI/JZanTy8XrzFRLXHZBWSQMak39cePBPbDd6O6+i61eMjet+wWWQ3ge41RxdOJx
	yPiT45HbhR7ndmdvk/mcdaehr2Ibr0nehE6o0+I0IVVBd2z8SNwI5Py/VpDEmUil0vutAa9reb7
	cwpFCl8+flGJHVcUgLAVBHjcxgbnCAatv3Zb3LgXm9sLq9BTCQVKVT8Vs2/uDFtnbfItkF+3pOZ
	FAnNNvZZhOhpr3ph8sijFmMQsOpzVy9okxsX3HDYfo3emV1L95q6R384pOy3nH7NoYnf8BxQKmI
	pfqZjeOrpnaYsnuhQDERdTfh+v5YHHIJx6bCEwtOucZ1jnja4Ccsmv00tSXyj/Inh6Q57wI2qTf
	Jy/HV38D3U/pALNvlChYinT8B4uFknlpZKlUPjNct16nBtp/LTZjO0tgM7W8biU83t4WM94ZM5R
	KHp8E2BBzRQEoE9je34Nig2sIoZbAmSnL2eaRdURS7gjerbDWaXTykuHbQVcLXqsNGm2DsLCODl
	fLKlll/wdl
X-Received: by 2002:a05:690c:c390:b0:8b4:dc5f:a85a with SMTP id 00721157ae682-8b9194bafc2mr8472897b3.63.1797970864557;
        Tue, 22 Dec 2026 12:21:04 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2ecb6f3sm52932167b3.29.2026.12.22.12.21.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:21:03 -0800 (PST)
Received: from [10.0.0.45] (wg-ocga2026 [203.0.113.45])
	by framework [203.0.113.13] (msmtpd) with ESMTP;
	Tue, 22 Dec 2026 15:21:03 -0500
From: Matt Turner <mattst88@gmail.com>
Date: Tue, 22 Dec 2026 15:21:01 -0500
Subject: [PATCH RFC 1/2] drm/radeon: add a DMA fill hook for rv7xx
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
Message-Id: <20261222-b4-radeon-vramclear-v1-1-542c2476ef3a@gmail.com>
References: <20261222-b4-radeon-vramclear-v1-0-542c2476ef3a@gmail.com>
In-Reply-To: <20261222-b4-radeon-vramclear-v1-0-542c2476ef3a@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Matt Turner <mattst88@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=4461; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=bnQh0cP7QfTp1dA5Uc/hh77xCEYqgAZybqWP6BM7OY4=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLK1bq8VSXz2w8LIx6y3aqfPj3VP2m04NNX337Br3/ftj
 9HcS+XCHRNZGMS4GCzFFFni1iuyzGrbsdTntPQvmDmsTCBDpEUaGICAhYEvNzGv1EjHSM9U21DP
 EMjQMWLg4hSAqX7Nwciw5GQFg+X0FtesOVKhETcm+FevsnEvOzj50lwbLY7tjqfCGRm+/P3/LqL
 tXe937h6rf3WTFnBr2ZSs+JsZ/mSfmWLwv2QOAA==
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A

The next patch clears VRAM with the DMA engine's constant fill packet.
Add a fill hook to the asic copy functions and implement it for rv7xx,
whose packet layout is the one the r7xx CS checker accepts. Families
without a fill function leave the hook NULL.

Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 drivers/gpu/drm/radeon/radeon.h      |  5 ++++
 drivers/gpu/drm/radeon/radeon_asic.c |  1 +
 drivers/gpu/drm/radeon/radeon_asic.h |  3 +++
 drivers/gpu/drm/radeon/rv770_dma.c   | 50 ++++++++++++++++++++++++++++++++++++
 4 files changed, 59 insertions(+)

diff --git a/drivers/gpu/drm/radeon/radeon.h b/drivers/gpu/drm/radeon/radeon.h
index 527b9d19d730..1fe04b829ebc 100644
--- a/drivers/gpu/drm/radeon/radeon.h
+++ b/drivers/gpu/drm/radeon/radeon.h
@@ -1910,6 +1910,11 @@ struct radeon_asic {
 					    uint64_t dst_offset,
 					    unsigned num_gpu_pages,
 					    struct dma_resv *resv);
+		/* constant fill on dma_ring_index, NULL if not implemented */
+		struct radeon_fence *(*fill)(struct radeon_device *rdev,
+					     u64 dst_offset,
+					     unsigned int num_gpu_pages,
+					     u32 value);
 		u32 dma_ring_index;
 		/* method used for bo copy */
 		struct radeon_fence *(*copy)(struct radeon_device *rdev,
diff --git a/drivers/gpu/drm/radeon/radeon_asic.c b/drivers/gpu/drm/radeon/radeon_asic.c
index b5a0109b2e2c..31a4281dc29d 100644
--- a/drivers/gpu/drm/radeon/radeon_asic.c
+++ b/drivers/gpu/drm/radeon/radeon_asic.c
@@ -1250,6 +1250,7 @@ static struct radeon_asic rv770_asic = {
 		.blit = &r600_copy_cpdma,
 		.blit_ring_index = RADEON_RING_TYPE_GFX_INDEX,
 		.dma = &rv770_copy_dma,
+		.fill = &rv770_fill_dma,
 		.dma_ring_index = R600_RING_TYPE_DMA_INDEX,
 		.copy = &rv770_copy_dma,
 		.copy_ring_index = R600_RING_TYPE_DMA_INDEX,
diff --git a/drivers/gpu/drm/radeon/radeon_asic.h b/drivers/gpu/drm/radeon/radeon_asic.h
index 9e697f10f9ca..feb20f042b45 100644
--- a/drivers/gpu/drm/radeon/radeon_asic.h
+++ b/drivers/gpu/drm/radeon/radeon_asic.h
@@ -472,6 +472,9 @@ struct radeon_fence *rv770_copy_dma(struct radeon_device *rdev,
 				    uint64_t src_offset, uint64_t dst_offset,
 				    unsigned num_gpu_pages,
 				    struct dma_resv *resv);
+struct radeon_fence *rv770_fill_dma(struct radeon_device *rdev,
+				    u64 dst_offset, unsigned int num_gpu_pages,
+				    u32 value);
 u32 rv770_get_xclk(struct radeon_device *rdev);
 int rv770_set_uvd_clocks(struct radeon_device *rdev, u32 vclk, u32 dclk);
 int rv770_get_temp(struct radeon_device *rdev);
diff --git a/drivers/gpu/drm/radeon/rv770_dma.c b/drivers/gpu/drm/radeon/rv770_dma.c
index 4c91614b5e70..540ac6815fcf 100644
--- a/drivers/gpu/drm/radeon/rv770_dma.c
+++ b/drivers/gpu/drm/radeon/rv770_dma.c
@@ -92,3 +92,53 @@ struct radeon_fence *rv770_copy_dma(struct radeon_device *rdev,
 
 	return fence;
 }
+
+/**
+ * rv770_fill_dma - fill memory using the DMA engine
+ *
+ * @rdev: radeon_device pointer
+ * @dst_offset: dst GPU address
+ * @num_gpu_pages: number of GPU pages to fill
+ * @value: dword to write
+ *
+ * Fill GPU pages with a constant dword using the DMA engine (r7xx).
+ * The commands must fit in the DMA ring, which limits a fill to about 1 GB.
+ * Returns the fence of the fill or an ERR_PTR.
+ */
+struct radeon_fence *rv770_fill_dma(struct radeon_device *rdev,
+				    u64 dst_offset, unsigned int num_gpu_pages,
+				    u32 value)
+{
+	struct radeon_fence *fence;
+	struct radeon_ring *ring = &rdev->ring[R600_RING_TYPE_DMA_INDEX];
+	u32 size_in_dw, cur_size_in_dw;
+	int i, num_loops;
+	int r;
+
+	size_in_dw = (num_gpu_pages << RADEON_GPU_PAGE_SHIFT) / 4;
+	num_loops = DIV_ROUND_UP(size_in_dw, 0xFFFF);
+	r = radeon_ring_lock(rdev, ring, num_loops * 4 + 8);
+	if (r)
+		return ERR_PTR(r);
+
+	for (i = 0; i < num_loops; i++) {
+		cur_size_in_dw = min(size_in_dw, 0xFFFFu);
+		size_in_dw -= cur_size_in_dw;
+		radeon_ring_write(ring, DMA_PACKET(DMA_PACKET_CONSTANT_FILL,
+						   0, 0, cur_size_in_dw));
+		radeon_ring_write(ring, dst_offset & 0xfffffffc);
+		radeon_ring_write(ring, value);
+		radeon_ring_write(ring, (upper_32_bits(dst_offset) & 0xff) << 16);
+		dst_offset += cur_size_in_dw * 4;
+	}
+
+	r = radeon_fence_emit(rdev, &fence, ring->idx);
+	if (r) {
+		radeon_ring_unlock_undo(rdev, ring);
+		return ERR_PTR(r);
+	}
+
+	radeon_ring_unlock_commit(rdev, ring, false);
+
+	return fence;
+}

-- 
2.56.1

