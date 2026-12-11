Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797010914;
	b=W+15gmv22ykCdp8Bs4bQQcyhpu0GLOW4Yr0EH6rJN9PI7BmYTUXbz/MHBaUMtHJGVKqE
	 zHLOTvoD7lzMA0Rijv8MHhxhkQX0+DZ6XcVnav1T2jPZMBRMd33ifhuW5cFDVTzvGr1+G
	 0sHRXIM1uVg9e7nwAXWJZkyOjB3yv+GMeSquSlW7wbXwOkjCJV0B0JdTemYaXj++18Zjq
	 Y4vOVOvwDCjnQEalOEbBueaZ20rbsYfu1jfN1hfB6unBlueJ5UgHlUe46HUeYkVEgO9u/
	 mjgM5XyR2Ful891ZF5r4rzeoclHODPGsh/ge6VahYg3mq4xRNHP6LV48hPtkBb8knxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797010914;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Coui4G9zjZhhf36IXgw6HbFHREKbf895Af3XJBuQcsw=;
	b=I7gOcvXdOBv8VXhmfy4Iwo32GDhVgShj4+eIz18/LYt98mpnYuBBee5S1aCwOjRYiGXh
	 sl9objbHIqL3rXzAISvmGH7ExaM1qnB+EY1qwsPiCGyvgdyHGpyG0xrKjVwcBEjBiLtpA
	 RunxWCAunu3frFaKQ7YFlnbrhShwq0U4CfTRuyqR0wCLMhn3lQmDUM7drjTFknpTXUrvH
	 dX+mfy5Tbca6iY7aAjXB3TSMGMhELe08ALeDNqgUvgT0TB7z6ih/pdWz6MrJ4u5VaqOgv
	 A4OV1S17KDvYJ1K/lLqUlfYpzDYcCrIoVbhMVqaL3Jk4pjcOZ8D+7hBfGounkxdFWsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b="iFNhg/wE";
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9C00D606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 17:41:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C00D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=iFNhg/wE
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 1601E1476;
	Fri, 11 Dec 2026 09:41:50 -0800 (PST)
Received: from e142607 (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 048263F7B4;
	Fri, 11 Dec 2026 09:41:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797010912; bh=0zKPeDxm8ioy2EtjWxOKDcdm7llMr8R6viiyPqCAPBY=;
	h=From:To:Cc:Subject:Date:From;
	b=iFNhg/wECQ3VpgbcNdbbxm5M5shv0fjJTpTesdA5o0Ww1j5Nh7WcYKa5pjJvAQWdG
	 Z3lIzPKwO8IZq2Bh7N2jpZpqoxDDXeI/EnvdHrtKYmAUK5qoNDElywu+PZ1cm9RHbP
	 Dly2RlbO91SdQSx9iZNnpYmyaojSXZdZ77EAsVjE=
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
Subject: [PATCH] drm/panthor: Ignore FAULT_ADDRESS on SHAREABILITY and CACHEABILITY faults.
Date: Fri, 11 Dec 2026 17:41:44 +0000
Message-ID: <20261211174144.259762-1-liviu.dudau@arm.com>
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

On GPUs before v15 the FAULT_ADDRESS information reported when
a SHAREABILITY or CACHEABILITY fault occurs is corrupted and
should not be trusted. Zero the value before printing it.

Related to CVE-2025-14818.

Signed-off-by: Liviu Dudau <liviu.dudau@arm.com>
---
 drivers/gpu/drm/panthor/panthor_gpu.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/panthor/panthor_gpu.c b/drivers/gpu/drm/panthor/panthor_gpu.c
index d5666264c1fe6..7bc272c1b211e 100644
--- a/drivers/gpu/drm/panthor/panthor_gpu.c
+++ b/drivers/gpu/drm/panthor/panthor_gpu.c
@@ -104,9 +104,17 @@ static void panthor_gpu_irq_handler(struct panthor_irq *pirq, u32 status)
 	if (status & GPU_IRQ_FAULT) {
 		u32 fault_status = gpu_read(gpu->iomem, GPU_FAULT_STATUS);
 		u64 address = gpu_read64(gpu->iomem, GPU_FAULT_ADDR);
+		u32 exception_type = fault_status & 0xFF;
 
+		/*
+		 * For GPU_SHAREABILITY_FAULT and GPU_CACHEABILITY_FAULT
+		 * address data is corrupted and cannot be trusted
+		 */
+		if (exception_type == DRM_PANTHOR_EXCEPTION_GPU_SHAREABILITY_FAULT ||
+		    exception_type == DRM_PANTHOR_EXCEPTION_GPU_CACHEABILITY_FAULT)
+			address = 0;
 		drm_warn(&ptdev->base, "GPU Fault 0x%08x (%s) at 0x%016llx\n",
-			 fault_status, panthor_exception_name(ptdev, fault_status & 0xFF),
+			 fault_status, panthor_exception_name(ptdev, exception_type),
 			 address);
 	}
 	if (status & GPU_IRQ_PROTM_FAULT)
-- 
2.56.1

