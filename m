Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798033044;
	b=rmbH1ZpenzHVysAsNQ8TW2e4FVQBCyIRLKnnoFoiAwy5EY/SOm6VHmvlFG1Pj2ZZDmsf
	 w0VzRjPC/HQIR+Ol2vdom2yT3bFPAJU9QRe+Y73DKhl8iHE087GqtAaxDXDQTitmSBPA9
	 4CihgJGYxzyT0NkkXce3eH18EyKgadKIJS0lEgh1h9/kLdEsMV9loNbhO6opzOMPo4dWF
	 XGjqZdDUncmIGhohGSZO3agEHjFc1OZdt17I6Hr2zgu+lDR6LTwD0j6sJ4qJQcEymac+4
	 x7qWvOpR4t7Q6P1irAfWaCYi7CIBQl4bq7a0X9vvzwG2FkRAxM7OanoNxhfD0qw/vjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798033044;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=cBM3PaJvrim6h2ZvZ482DUPLiqPAHN+h0b1Tx8NPqx4=;
	b=Dhf/X9eScOferIlE9ljnGXNDoGUwBb1j/oxExluPneBUtpRmpP6KzmUnpSSTvfRThxZ3
	 ZAXeHu4VQ0dKIvtoaSbNBKNl83iHmJ/0nRLoktouCDnFishFn5j9KREAaKmYnCmY40HND
	 MXwQZeNFqrCqcfnm20UkZR8lUPJKf4oaQLRY3T72f4Qabq3wPtMTzVPLoHbsmOnYui48t
	 HtQOaPRPA2O8FPfYXiC71ygR5+wZgzCyyR8YFGhT9xmHYty6WGew75LnCg8jQ0EUWbQMZ
	 pYJ5NgHY8pQOWVhjENAN41yVbxI/pHeVUVg6jI5VLK0jElOPKOAcKybF8rNuX7KPFeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b="RYM/DA7L";
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3BE43606A333
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 13:37:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BE43606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=RYM/DA7L
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 0655C152B;
	Wed, 23 Dec 2026 05:37:21 -0800 (PST)
Received: from e132581.arm.com (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id D0C4F3F85F;
	Wed, 23 Dec 2026 05:37:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1798033043; bh=PaCRA8cqunDqeuSEp+bSiaAXqkvqcSfe1cUmK14OZ3k=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=RYM/DA7L3zgTOzvvQRuChYSguExoe8m+XItfssytiU0JtdQbyIiAcdO/ODMs1jlK+
	 DZh3TX/l6v559sLJu/qobJkEZa/e1naVTRyXyNCY9wCY7+6AKXOHjyJaeijtkFsy2J
	 IVB4cqQ/N3SuaqdJXMQuJSaDtLgZCcjEwftkZ8lQ=
From: Leo Yan <leo.yan@arm.com>
Date: Wed, 23 Dec 2026 13:36:53 +0000
Subject: [PATCH v4 09/20] coresight: trbe: Report truncated trace on buffer
 update errors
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
Message-Id: <20261223-trbe_enable_disable_irq_handle_refactor-v4-9-584bcc1bd974@arm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798033021; l=1727;
 i=leo.yan@arm.com; s=20250604; h=from:subject:message-id;
 bh=PaCRA8cqunDqeuSEp+bSiaAXqkvqcSfe1cUmK14OZ3k=;
 b=R6kpQ4ygSd565CjfZlFLhlIz0A/VOXG0Sy4Hn1ykBotAlrOcZIMi2wzjY+ffobct8TPPo/rQ+
 FscK1XiO9akB0vCpPVS/Smi5ZZo+d6G8N9tdSdDzSrHArd5KdA12p+i
X-Developer-Key: i=leo.yan@arm.com; a=ed25519;
 pk=k4BaDbvkCXzBFA7Nw184KHGP5thju8lKqJYIrOWxDhI=

When arm_trbe_update_buffer() handles a pending interrupt that is
not a wrap event, it discards the buffer by returning zero. The AUX
output is not marked as truncated, so userspace is not informed of
the lost trace.

Set PERF_AUX_FLAG_TRUNCATED before returning zero so perf reports
the trace loss when closing the AUX output.

Fixes: 3fbf7f011f24 ("coresight: sink: Add TRBE driver")
Reviewed-by: James Clark <james.clark@linaro.org>
Reviewed-by: Suzuki K Poulose <suzuki.poulose@arm.com>
Signed-off-by: Leo Yan <leo.yan@arm.com>
---
 drivers/hwtracing/coresight/coresight-trbe.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/hwtracing/coresight/coresight-trbe.c b/drivers/hwtracing/coresight/coresight-trbe.c
index 0dd76f2e8b14f99f2460c7f6ffbf11b7fc25dc44..66040c50515b10fdfcc96d175ff6e755bba40e75 100644
--- a/drivers/hwtracing/coresight/coresight-trbe.c
+++ b/drivers/hwtracing/coresight/coresight-trbe.c
@@ -295,8 +295,7 @@ static void trbe_report_wrap_event(struct perf_output_handle *handle)
 	 * Setting the TRUNCATED flag would move the event to STOPPED
 	 * state unnecessarily, even when there is space left in the
 	 * ring buffer. Using the COLLISION flag doesn't have this side
-	 * effect. We only set TRUNCATED flag when there is no space
-	 * left in the ring buffer.
+	 * effect.
 	 */
 	perf_aux_output_flag(handle, PERF_AUX_FLAG_COLLISION);
 }
@@ -881,6 +880,7 @@ static unsigned long arm_trbe_update_buffer(struct coresight_device *csdev,
 		 * errors and as such buffer is empty.
 		 */
 		if (act != TRBE_FAULT_ACT_WRAP) {
+			perf_aux_output_flag(handle, PERF_AUX_FLAG_TRUNCATED);
 			size = 0;
 			goto done;
 		}

-- 
2.34.1

