Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797344173;
	b=zuGRAX9S0L+wKC3xLiAltMwKWKRBSiqPcm8srxkXoZiiclVmZfwwDfoo8BV0q3/xNKuf
	 XTBF6LoKXfNLBywjM1F7ULKDvorxSB+PZnfxWXAb8YarhFEC17LBhjkmWLFiTNxNa6Rsc
	 JQcBTk3/FCWmsX7YkQ/CMxKRggnaeFZ19wKizS4bkog8M/dq0pYLZtPd60v0KYlPZopzG
	 LkvetQ7xTV4Nd4w/D4RQEZQjAK0dQOkgzqZXXoGOCwxBsqOnAuW7i5Q+Cp9u3LhV1wNZG
	 ko5+oNPa7hQXUhFdqM4FE/c0kQjEDYShFNGvogE5VS8GIFh6lDKVA/D6FHeWdnh+sKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344173;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=XxZAvuwR4wP9eRLjvlooGUxqnkaqnn2+3HZSL8mPRm8=;
	b=hR8UEKSSwyTZORMG5kDQGk90R/vYugpe7G0C03CYNa9pwrssoD45egp/y9OT/peHHVD9
	 Zvz0wF0z6ga0lOhQX+0ATJXf3jemq20hezXUdkrqiyICd6wX9tHwSbJpISRKECdBN2kai
	 RIk2dJsoUScqEc+vTH+anB8FIll/7fgVnBBO61IKRaBDy09Ms0x4eVsKAWIrGeElFGn62
	 8ROQcMY5mtZGXyEaezi1Dpw+kTWLTACBzdXoOkPbHH6GqIcka4S1unplXGZU7SL9Hjffd
	 Z7/VROV6A9liwdwh3EjY9VluQ4e+oUNPpXZYadCXZ/e4yUOgE1D2B5rKjmx0dWbEoqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=qfsU3iln;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9FDBE606A321
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:16:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FDBE606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=qfsU3iln
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 499EA497;
	Tue, 15 Dec 2026 06:16:09 -0800 (PST)
Received: from e142607 (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 43F353F628;
	Tue, 15 Dec 2026 06:16:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797344172; bh=vv2mur7DCHG2OEkT0WZ9AN0uVCJpP12atFzYVmXWG2Q=;
	h=From:To:Cc:Subject:Date:From;
	b=qfsU3ilnJ8jMjSO/ciQviIM+3WmCXivCsjNfA9uJr5DcWcDKDnxNpOZtv533Aj6w+
	 r7EIwoWuuHa/nSDuOjWOZpUEetfi4QRF49e0Gwe5KN1EStd7Mz5sWSR5lUY4N3Q3ig
	 8tc/P+lh7vQ3pNUnAijv+3+uhrgx/DZnBHcLK4pQ=
From: Liviu Dudau <liviu.dudau@arm.com>
To: Boris Brezillon <boris.brezillon@collabora.com>
Cc: Steven Price <steven.price@arm.com>,
	Akash Goel <akash.goel@arm.com>,
	Karunika Choo <karunika.choo@arm.com>,
	Lukas Zapolskas <lukas.zapolskas@arm.com>,
	Chris Diamand <chris.diamand@arm.com>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Alice Ryhl <aliceryhl@google.com>,
	Laura Nao <laura.nao@collabora.com>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] drm/panthor: Don't disclose the fault physical address.
Date: Tue, 15 Dec 2026 14:16:02 +0000
Message-ID: <20261215141602.489845-1-liviu.dudau@arm.com>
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

GPU_FAULTADDRESS register contains the physical address of
the instruction that caused a global fault. Printing that
in the kernel log is a security issue.

In addition, on GPUs before v15 the information reported when
a SHAREABILITY or CACHEABILITY fault occurs is corrupted and
should not be trusted.

Fix for CVE-2025-14818.

Changes in v2:
- Don't read the address at all, printing it is a security issue anyway
- Add a mask with the expected types of faults, print a warning if
  we see other types.
- Link to v1: https://lore.kernel.org/dri-devel/20261211174144.259762-1-liviu.dudau@arm.com

Fixes: 5cd894e258c4 ("drm/panthor: Add the GPU logical block")
Signed-off-by: Liviu Dudau <liviu.dudau@arm.com>
---
 drivers/gpu/drm/panthor/panthor_gpu.c | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/panthor/panthor_gpu.c b/drivers/gpu/drm/panthor/panthor_gpu.c
index 2e1b00e86cdea..8165b18bbe9a0 100644
--- a/drivers/gpu/drm/panthor/panthor_gpu.c
+++ b/drivers/gpu/drm/panthor/panthor_gpu.c
@@ -102,11 +102,18 @@ static void panthor_gpu_irq_handler(struct panthor_irq *pirq, u32 status)
 
 	if (status & GPU_IRQ_FAULT) {
 		u32 fault_status = gpu_read(gpu->iomem, GPU_FAULT_STATUS);
-		u64 address = gpu_read64(gpu->iomem, GPU_FAULT_ADDR);
-
-		drm_warn(&ptdev->base, "GPU Fault 0x%08x (%s) at 0x%016llx\n",
-			 fault_status, panthor_exception_name(ptdev, fault_status & 0xFF),
-			 address);
+		u32 exception_mask = DRM_PANTHOR_EXCEPTION_GPU_BUS_FAULT |
+			DRM_PANTHOR_EXCEPTION_GPU_CACHEABILITY_FAULT |
+			DRM_PANTHOR_EXCEPTION_GPU_SHAREABILITY_FAULT |
+			DRM_PANTHOR_EXCEPTION_SYS_SHAREABILITY_FAULT;
+		u32 exception_type = fault_status & 0xFF;
+
+		if (exception_type & exception_mask)
+			drm_warn(&ptdev->base, "GPU Fault 0x%08x (%s)\n",
+				 fault_status, panthor_exception_name(ptdev, exception_type));
+		else
+			drm_warn(&ptdev->base, "Unexpected GPU Fault 0x%08x (%s)\n",
+				 fault_status, panthor_exception_name(ptdev, exception_type));
 	}
 	if (status & GPU_IRQ_PROTM_FAULT)
 		drm_warn(&ptdev->base, "GPU Fault in protected mode\n");
-- 
2.56.1

