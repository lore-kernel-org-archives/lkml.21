Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798033047;
	b=z3Q88zuqtLr7+kRlFtwoOSDZ1wUdPnWCPwpj96grReeALcpAxaPWmALcmOjGoXCQ2+BC
	 iDacHt5ySmH2mh4vhvojiZBa+GcbOVf1+DwhH8UjyLnOuav4lPViKceph+cXC2FK3U90s
	 uj+gS7c7kc1TY/2jWvkwtLCew+SX+Me7z+Ia0mi3bA5i5Ps0lPIRxocQqYyE7+QdxsDTF
	 mZghUIy9eRNyooAyGIPRMT40ZWkgEBmpfRymjCzRzsoXLl7AYAgmPY+WTGd/Jx2Use4KO
	 gtdttVsCEuE7QLPNx6S7BXahnLP2xMrl5aYruo1tR4CGgB6tEy7FI39hm5SD3WHNtjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798033047;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=cs0csW9vl/E1QBOwFgxKq7ZTLtMpH0opWpiSZQ8Bf08=;
	b=RS+/K4lHyEqbQf58OWO2NKZo5fAEDfFVwqhlw7MJuuywvadVB2v67MRhdzPU/DqYFrt9
	 f1ztEoj32yOIxTsgfJtWdjadWwu8M3AerIsRKMK67oCX6blRD4lwVx7Mqw1SBJVwrYOvJ
	 2AsLgChUiHVqK80QMexG5KTutwL0W8kJ5xxp+c9VmkARUSM59mgr7xIrDgsACsWbilZDi
	 urJyO8XVGZkOIfIMbH1EKSuYK9VfyQhlpRuy2lTXISdHIPdYreM65kmlyhMazHoE8OcV2
	 GzCJIu9ayF/IDrmrk/9mFnivvJN7z1aq1t/an5Bk9ukEzWh9HXV2jBvGCRswgPnUMwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=uNl5hCQ5;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 77314606A338
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 13:37:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77314606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=uNl5hCQ5
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 2F8FD1477;
	Wed, 23 Dec 2026 05:37:23 -0800 (PST)
Received: from e132581.arm.com (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 05A7E3F85F;
	Wed, 23 Dec 2026 05:37:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1798033045; bh=mP0/tRxNYFymUoiFYp5CmPPqJQlt1fX8o5/5rVVoO9o=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=uNl5hCQ5QYwNdmryl5hvUHjWgqrhdHKyC+b8RPaN7JoO1DHJ/LXpRX473OymSbqWD
	 Gxzfox7b1wzbD59Z9YDoaq9bjwyvsousQsdHbi584JREVXF4nZquQhNHlNd0WTEcby
	 0tOe9BbXSwbGhnCPAFh6oSAadghUqMnS9MfU4HWE=
From: Leo Yan <leo.yan@arm.com>
Date: Wed, 23 Dec 2026 13:36:54 +0000
Subject: [PATCH v4 10/20] coresight: trbe: Use helpers for checking errata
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
Message-Id: <20261223-trbe_enable_disable_irq_handle_refactor-v4-10-584bcc1bd974@arm.com>
References: <20261223-trbe_enable_disable_irq_handle_refactor-v4-0-584bcc1bd974@arm.com>
In-Reply-To: <20261223-trbe_enable_disable_irq_handle_refactor-v4-0-584bcc1bd974@arm.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Mike Leach <mike.leach@arm.com>, James Clark <james.clark@linaro.org>, 
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
 Anshuman Khandual <anshuman.khandual@arm.com>, 
 Tamas Petz <tamas.petz@arm.com>, Tamas Zsoldos <tamas.zsoldos@arm.com>, 
 Suyash Mahar <smahar@meta.com>, Amir Ayupov <aaupov@fb.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 coresight@lists.linaro.org, Leo Yan <leo.yan@arm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798033021; l=2137;
 i=leo.yan@arm.com; s=20250604; h=from:subject:message-id;
 bh=mP0/tRxNYFymUoiFYp5CmPPqJQlt1fX8o5/5rVVoO9o=;
 b=8Kp+L5FmT9wnyhGNfm4sUy2n71vx4wBgFYtU29YhjTYfYEMVoBnQB/QxR/jLZDV4GnoY9+FfE
 6opALBbY/M8BpgYQlNSDXd665QMWXC5XBx8ZPAwV5bduxKt25p1IU7P
X-Developer-Key: i=leo.yan@arm.com; a=ed25519;
 pk=k4BaDbvkCXzBFA7Nw184KHGP5thju8lKqJYIrOWxDhI=

Use the existing helpers for checking errata instead of open coded
equivalent.

Reviewed-by: Anshuman Khandual <anshuman.khandual@arm.com>
Reviewed-by: James Clark <james.clark@linaro.org>
Reviewed-by: Suzuki K Poulose <suzuki.poulose@arm.com>
Signed-off-by: Leo Yan <leo.yan@arm.com>
---
 drivers/hwtracing/coresight/coresight-trbe.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/hwtracing/coresight/coresight-trbe.c b/drivers/hwtracing/coresight/coresight-trbe.c
index 66040c50515b10fdfcc96d175ff6e755bba40e75..d6abb5e9fa509ced86f0d0069b5b703090e58134 100644
--- a/drivers/hwtracing/coresight/coresight-trbe.c
+++ b/drivers/hwtracing/coresight/coresight-trbe.c
@@ -751,7 +751,7 @@ static unsigned long trbe_get_trace_size(struct perf_output_handle *handle,
 	 * the space we skipped with IGNORE packets. And we are always
 	 * guaranteed to have at least a PAGE_SIZE space in the buffer.
 	 */
-	if (trbe_has_erratum(buf->cpudata, TRBE_WORKAROUND_OVERWRITE_FILL_MODE) &&
+	if (trbe_may_overwrite_in_fill_mode(buf->cpudata) &&
 	    !WARN_ON(size < overwrite_skip))
 		__trbe_pad_buf(buf, start_off, overwrite_skip);
 
@@ -975,7 +975,7 @@ static int trbe_apply_work_around_before_enable(struct trbe_buf *buf)
 	 *  - At trace collection:
 	 *     - Pad the 256bytes skipped above again with IGNORE packets.
 	 */
-	if (trbe_has_erratum(buf->cpudata, TRBE_WORKAROUND_OVERWRITE_FILL_MODE)) {
+	if (trbe_may_overwrite_in_fill_mode(buf->cpudata)) {
 		if (WARN_ON(!IS_ALIGNED(buf->trbe_write, PAGE_SIZE)))
 			return -EINVAL;
 		buf->trbe_hw_base = buf->trbe_write;
@@ -999,7 +999,7 @@ static int trbe_apply_work_around_before_enable(struct trbe_buf *buf)
 	 *     - Adjust the TRBLIMITR.LIMIT to leave the extra PAGE outside
 	 *       the TRBE's range (i.e [TRBBASER, TRBLIMITR.LIMI] ).
 	 */
-	if (trbe_has_erratum(buf->cpudata, TRBE_WORKAROUND_WRITE_OUT_OF_RANGE)) {
+	if (trbe_may_write_out_of_range(buf->cpudata)) {
 		s64 space = buf->trbe_limit - buf->trbe_write;
 		/*
 		 * We must have more than a PAGE_SIZE worth space in the proposed

-- 
2.34.1

