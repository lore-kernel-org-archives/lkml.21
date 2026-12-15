Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348829;
	b=thqJ8WcmvWPsw+HWICg6pWBRt2u+rfqWIk4P1vjW28eJn6Xk0m9sFuWrkKnUDRv0pJyj
	 X4tGQ2KwSUs8yd1g3EE2B9mc3xJuYTmQl0UPhu4YgjHJBILoYmbsRwgtEueePXkzA0YJP
	 wIrA8FzCyPwNdDzd6CbVpgCVPxXfee+9Kw+xm9yimpk53NM50mNo+BvMU8oOuMVaIOpK6
	 3YfIgFCGrWbNHlU+fO4g3uq2/jAt9uwtjSrHMJQ43j22r9ThWSexghz7vW7BkU+HIm2g4
	 khR/hEZHKqAHEvFuypXIL5xwM0/MFo4ETvD2CRmQWSczINgO4pvXWYJ2knkQcYuQjxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348829;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=/bQCn1ffzmoQ/Qa8/HwHdp7ZCvIIvdCwNQ+9D46I9vs=;
	b=AoI/+nJt6xobg/udd3qdcKUZi/GLiLrLCkrlISai0GukutC1RLg9fi4HxlNaElP4DHQ2
	 TcPbKjTzsuDJ8cLQS4Vshp2gwdZ8JAorDJbdLx7xhCiahhDVWz/7SWHN9GIYRNk6X5YC3
	 6dqBEeqx7BgDa9GlSFRvnCtpkmwYlbYkMmK7EhypsDokrgfAdyN7MfZeAhWyymX11YYR1
	 gIkme7snsLLjc9Uz1OlHZNXMpXZ0MhMqUQRuhT+C6OgKDEUzu9stqm+MAJWpjrwwlim0S
	 PYK1rwXa+B44Flnc/FjULtSCvP+KBBTB8kZnFhxhWjKBt/suLQfIEPyry8UHzUtxrFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=X4tDJVfi;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D39D1606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:33:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D39D1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=X4tDJVfi
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 2EE5F143D;
	Tue, 15 Dec 2026 07:33:45 -0800 (PST)
Received: from e142607 (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 5FDF73F632;
	Tue, 15 Dec 2026 07:33:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797348827; bh=SOtffnv9yeu6ENvfkUgkw3tgRurqFH/8MVWT7KzI3jg=;
	h=From:To:Cc:Subject:Date:From;
	b=X4tDJVfiWU9Q6PZgbD2JiY7sGqeeHnrZeKfjSbJSO+Y8epi+WBzY5EPfx7bl/xchQ
	 MhewDPRD8qaP9ViFLOC9n/6QJFEZ8Qs4vmhf+kSCxbDClfM40k8G6IVYkctIb+rUsR
	 ra04EpXqud+Ou0hEWtR2Hca5RgflNogeFWt+d20Q=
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
Subject: [PATCH v3] drm/panthor: Don't disclose the fault physical address.
Date: Tue, 15 Dec 2026 15:33:39 +0000
Message-ID: <20261215153339.509670-1-liviu.dudau@arm.com>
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

Fixes: 5cd894e258c4 ("drm/panthor: Add the GPU logical block")
Signed-off-by: Liviu Dudau <liviu.dudau@arm.com>
---
Changes in v3:
- Use a switch instead of bit mask, as pointed out by sashiko.
- Link to v2: https://lore.kernel.org/dri-devel/20261215141602.489845-1-liviu.dudau@arm.com

Changes in v2:
- Don't read the address at all, printing it is a security issue anyway
- Add a mask with the expected types of faults, print a warning if
  we see other types.
- Link to v1: https://lore.kernel.org/dri-devel/20261211174144.259762-1-liviu.dudau@arm.com

---
 drivers/gpu/drm/panthor/panthor_gpu.c | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/panthor/panthor_gpu.c b/drivers/gpu/drm/panthor/panthor_gpu.c
index 2e1b00e86cdea..ea9cb9b53e1e7 100644
--- a/drivers/gpu/drm/panthor/panthor_gpu.c
+++ b/drivers/gpu/drm/panthor/panthor_gpu.c
@@ -102,11 +102,20 @@ static void panthor_gpu_irq_handler(struct panthor_irq *pirq, u32 status)
 
 	if (status & GPU_IRQ_FAULT) {
 		u32 fault_status = gpu_read(gpu->iomem, GPU_FAULT_STATUS);
-		u64 address = gpu_read64(gpu->iomem, GPU_FAULT_ADDR);
-
-		drm_warn(&ptdev->base, "GPU Fault 0x%08x (%s) at 0x%016llx\n",
-			 fault_status, panthor_exception_name(ptdev, fault_status & 0xFF),
-			 address);
+		u32 exception_type = fault_status & 0xFF;
+
+		switch (exception_type) {
+		case DRM_PANTHOR_EXCEPTION_GPU_BUS_FAULT:
+		case DRM_PANTHOR_EXCEPTION_GPU_CACHEABILITY_FAULT:
+		case DRM_PANTHOR_EXCEPTION_GPU_SHAREABILITY_FAULT:
+		case DRM_PANTHOR_EXCEPTION_SYS_SHAREABILITY_FAULT:
+			drm_warn(&ptdev->base, "GPU Fault 0x%08x (%s)\n",
+				 fault_status, panthor_exception_name(ptdev, exception_type));
+			break;
+		default:
+			drm_warn(&ptdev->base, "Unexpected GPU Fault 0x%08x (%s)\n",
+				 fault_status, panthor_exception_name(ptdev, exception_type));
+		}
 	}
 	if (status & GPU_IRQ_PROTM_FAULT)
 		drm_warn(&ptdev->base, "GPU Fault in protected mode\n");
-- 
2.56.1

