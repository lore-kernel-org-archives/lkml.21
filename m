Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797523392;
	b=sUpQRO7FX2nGk64Jl91jXyGAw4ZTr1Ua/FcWJGYVsfVxupkwsZ01pbVykMw0xH2hoDhX
	 T1p356PLFfZuRabPbEl6iyVB+LpyUkA1lp5PTqPd7dgmOJpLmq2n4EK1B3VAEiSEUo1lB
	 qpZ5OMFu49fgz+RFZ0LiWL78RJotp/mClqP2DR6GOV52DQwdAmyb9lDW/c1JJ96ZDx76R
	 S4np+IDLkH6O8eJFhTJjKAaAVQii4NswW3SY58QMRLWNCGXL1BjgB1MNAsCKSR+fLW/B5
	 iZI1XTLLuZ2N5kkpAdEJGF0owkeIfhgwW1fvWdgd2+3qIpLxuyUbpQNTDb76Rrfxu9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797523392;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=k8SQHB8Z/pa6JuHQffC6SJkZTj1EkU1I1F4MrFDQtoA=;
	b=th9tqOkLVpl2/XaHHvdkgUYNR0EyJIwLGdZKQHpfYuaPthwKQw/g3d6OBQKU0TCmhmQQ
	 97Z8oA4xU4u9DpgtmzLQ2++SWCGaz/J12AOR4E+s3jWqGbp7fvnzc9m4HriVSXOEl+jAp
	 naTA43UnkznyDdp3J7C8bU9Yf9wPfTbz/Ebmkb0i40BvpA1oSISkK3afQvhtUAMlM/eZV
	 UC3AuegGY8dXqZmg5jK/jFeO2s7W8vc4ptEQOfgBdfDih1Lx59/llfuAxSeYn74OmR8gi
	 H4xmk/ig88n/VDwd186wa/ePAuaMsOfiRW3NsaGLXMAq02ObD3mYv3WD0i2tiEr3Dhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=k8BpofD7;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BA37960A3813
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 16:03:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA37960A3813
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=k8BpofD7
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 99C4716F3;
	Thu, 17 Dec 2026 08:03:08 -0800 (PST)
Received: from e132581.arm.com (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 6EBD43F628;
	Thu, 17 Dec 2026 08:03:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797523391; bh=JCuswTY2oadCSvf7TpsGh667wWiaUe9ba+JOC30qFTM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=k8BpofD7AYGpSK9ykoYg5xH5K5S8kxG1ZyiXK4dwlkpxW7q+y2lWUl6wGaY6kQHE2
	 YJCL+Zy4Fa+5SsjErvXpzD0FHpL5MgFIss8DwHeVqs3xwartRGSSU988WiXqmT0ZzK
	 tpXFebQzKQxDG4KXWEs2Pal7XSxmV1mJp3FiQu5I=
From: Leo Yan <leo.yan@arm.com>
Date: Thu, 17 Dec 2026 16:02:47 +0000
Subject: [PATCH v3 08/20] coresight: trbe: Use helpers for checking errata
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
Message-Id: <20261217-trbe_enable_disable_irq_handle_refactor-v3-8-5dd125dcbc15@arm.com>
References: <20261217-trbe_enable_disable_irq_handle_refactor-v3-0-5dd125dcbc15@arm.com>
In-Reply-To: <20261217-trbe_enable_disable_irq_handle_refactor-v3-0-5dd125dcbc15@arm.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Mike Leach <mike.leach@arm.com>, James Clark <james.clark@linaro.org>, 
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
 Anshuman Khandual <anshuman.khandual@arm.com>, 
 Tamas Petz <tamas.petz@arm.com>, Tamas Zsoldos <tamas.zsoldos@arm.com>, 
 Suyash Mahar <smahar@meta.com>, Amir Ayupov <aaupov@fb.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 coresight@lists.linaro.org, Leo Yan <leo.yan@arm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797523371; l=2137;
 i=leo.yan@arm.com; s=20250604; h=from:subject:message-id;
 bh=JCuswTY2oadCSvf7TpsGh667wWiaUe9ba+JOC30qFTM=;
 b=hzZ6TIB6u0Nmcp9RLhXyXhuea7/kfpGu/cp5OvBSybxRd6EQ7uy48lRsaOR1PErNURE40sdxo
 Sl6kaGDZJYDD32GuRO9JEtcpVqjqYyJQGE+m82UIDZmI1U2eWnJH+ug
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
index be3f6dbdd15d1b59f5b5a88c32b96fa1ab1c7b9d..afc780c4c507e1c53344aceb732635fbdaee459f 100644
--- a/drivers/hwtracing/coresight/coresight-trbe.c
+++ b/drivers/hwtracing/coresight/coresight-trbe.c
@@ -750,7 +750,7 @@ static unsigned long trbe_get_trace_size(struct perf_output_handle *handle,
 	 * the space we skipped with IGNORE packets. And we are always
 	 * guaranteed to have at least a PAGE_SIZE space in the buffer.
 	 */
-	if (trbe_has_erratum(buf->cpudata, TRBE_WORKAROUND_OVERWRITE_FILL_MODE) &&
+	if (trbe_may_overwrite_in_fill_mode(buf->cpudata) &&
 	    !WARN_ON(size < overwrite_skip))
 		__trbe_pad_buf(buf, start_off, overwrite_skip);
 
@@ -973,7 +973,7 @@ static int trbe_apply_work_around_before_enable(struct trbe_buf *buf)
 	 *  - At trace collection:
 	 *     - Pad the 256bytes skipped above again with IGNORE packets.
 	 */
-	if (trbe_has_erratum(buf->cpudata, TRBE_WORKAROUND_OVERWRITE_FILL_MODE)) {
+	if (trbe_may_overwrite_in_fill_mode(buf->cpudata)) {
 		if (WARN_ON(!IS_ALIGNED(buf->trbe_write, PAGE_SIZE)))
 			return -EINVAL;
 		buf->trbe_hw_base = buf->trbe_write;
@@ -997,7 +997,7 @@ static int trbe_apply_work_around_before_enable(struct trbe_buf *buf)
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

