Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798033051;
	b=mJ3CCC3wifjw+n1nkEJyLykQrPxcK1/tbNEF28AipwkpgvyLC99wkY51Y7eQKlv0cqvb
	 j3xYzbWW2gYDgj/fm8PPlnhV+7QIvzkxDXuWo+pLyil8YzZ7xwZLQsuOoBhD1QR6esLk5
	 iygsTQBDkwVNC8Ngn3bX5ZeyA2nfpyodboNmnDxbuUdYy84iXRHUsZFqC7uEQJUmM0gP4
	 ZN4OOCtmxRQzaW9TaNTpi+6DBQy0rufhKpthva8LfyAQFpiCd4XueysgHjpWDRqya/a3k
	 FyLEbTbFDT03K8cavFwKcyeuw/D5DaW7PC/oY+zUEFkgM3oyrqDktKfSlZhOq68b1AQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798033051;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=W/qIsUMOD1lX4S/ROSsb/mf2gKZ+/cAeS0U2B4H6+xg=;
	b=k5eKQ8HgRgm00U6VpGDoqvxYn2m9fm5EVor7qx0MWSBt73Ku2on9wiWbPLTvQagpJ8DA
	 BwJRxH6ckB7wF8Xgk51MetdMNL/AYqkVNTuzsO34c04u1d5URPvpfTwkCCF7T/APN28aN
	 quurfXUi0xn8vgvk0eJTf2U+HxwCIU16TB9Vqj3CQZooUnBbsdSVB5yu/bjHIpc326UA8
	 JHMoEubjHrRnHSBos6kL0RAIiBjv+HTlPhEhQIHi/RGNLUqsUx5ykvgQ0mnPCEgOA8F7u
	 Osl4sZjscqVRXJRrnclahSmP96+ASZBUS9y5rtxWsp+CWGjTsnz3MLd4cQ9FWlnTsmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=r4FTnhf5;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0D591606A681
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 13:37:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D591606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=r4FTnhf5
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 81327152B;
	Wed, 23 Dec 2026 05:37:27 -0800 (PST)
Received: from e132581.arm.com (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 59B8C3F85F;
	Wed, 23 Dec 2026 05:37:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1798033050; bh=17+4dTmPL20dkP1Q3PxlUnf0w5V7o753CVkdsiwIncU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=r4FTnhf5G6b6aZcy9UHHXwosQjLcOhrmSn6qhRadi2Z3cb0oMTmSOGtWkncmUIbM9
	 67cVICC1mKr76pA2wS3raWfiHhlE4mXGosezQgPET9JNgTYC2ju5arcxwMtEJiKhTf
	 BGFqykBVnyg9z4BdEyJyX4cIhy2nSanGpqZwlgwU=
From: Leo Yan <leo.yan@arm.com>
Date: Wed, 23 Dec 2026 13:36:56 +0000
Subject: [PATCH v4 12/20] coresight: trbe: Drop redundant disables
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
Message-Id: <20261223-trbe_enable_disable_irq_handle_refactor-v4-12-584bcc1bd974@arm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798033021; l=2789;
 i=leo.yan@arm.com; s=20250604; h=from:subject:message-id;
 bh=17+4dTmPL20dkP1Q3PxlUnf0w5V7o753CVkdsiwIncU=;
 b=x5zF663N7l/6UHVIdz3KTrE5L1Kr7MijEBlGnxeAbupN3YJ7MHanmsGEa5E+XG97L6L6dlwPg
 E4rMZq7ufiSACKv1wUAHZX+9tzcn1eX8sftjl/DVnR86H6AXzvjTspm
X-Developer-Key: i=leo.yan@arm.com; a=ed25519;
 pk=k4BaDbvkCXzBFA7Nw184KHGP5thju8lKqJYIrOWxDhI=

The IRQ handler has a common point that disables TRBE before dispatching
the fault action. Once execution reaches the overflow handling or
truncate path, the trace buffer has already been stopped.

The __arm_trbe_enable() error path does not need a disable there either,
as TRBE is already in disabled state.

Remove TRBE disable from the truncate helper and from the overflow
failure path. The truncate helper only needs to mark and end the AUX
output, so rename it to trbe_truncate_event() to reflect its remaining
purpose.

Reviewed-by: James Clark <james.clark@linaro.org>
Reviewed-by: Suzuki K Poulose <suzuki.poulose@arm.com>
Signed-off-by: Leo Yan <leo.yan@arm.com>
---
 drivers/hwtracing/coresight/coresight-trbe.c | 15 +++------------
 1 file changed, 3 insertions(+), 12 deletions(-)

diff --git a/drivers/hwtracing/coresight/coresight-trbe.c b/drivers/hwtracing/coresight/coresight-trbe.c
index 4b073ba4ac14f8a2118e6f3d8ccd147e8ac9b227..20b1f74821b4b98eec890bbccc50fbfbb15d0e51 100644
--- a/drivers/hwtracing/coresight/coresight-trbe.c
+++ b/drivers/hwtracing/coresight/coresight-trbe.c
@@ -300,18 +300,10 @@ static void trbe_report_wrap_event(struct perf_output_handle *handle)
 	perf_aux_output_flag(handle, PERF_AUX_FLAG_COLLISION);
 }
 
-static void trbe_stop_and_truncate_event(struct perf_output_handle *handle)
+static void trbe_truncate_event(struct perf_output_handle *handle)
 {
 	struct trbe_buf *buf = etm_perf_sink_config(handle);
 
-	/*
-	 * We cannot proceed with the buffer collection and we
-	 * do not have any data for the current session. The
-	 * etm_perf driver expects to close out the aux_buffer
-	 * at event_stop(). So disable the TRBE here and leave
-	 * the update_buffer() to return a 0 size.
-	 */
-	trbe_drain_and_disable_local(buf->cpudata);
 	perf_aux_output_flag(handle, PERF_AUX_FLAG_TRUNCATED);
 	perf_aux_output_end(handle, 0);
 	*this_cpu_ptr(buf->cpudata->drvdata->handle) = NULL;
@@ -1036,7 +1028,7 @@ static int __arm_trbe_enable(struct trbe_buf *buf,
 	trbe_enable_hw(buf);
 	return 0;
 err:
-	trbe_stop_and_truncate_event(handle);
+	trbe_truncate_event(handle);
 	return ret;
 }
 
@@ -1131,7 +1123,6 @@ static int trbe_handle_overflow(struct perf_output_handle *handle)
 		 * is able to detect this with a disconnected handle
 		 * (handle->event = NULL).
 		 */
-		trbe_drain_and_disable_local(buf->cpudata);
 		*this_cpu_ptr(buf->cpudata->drvdata->handle) = NULL;
 		return -EINVAL;
 	}
@@ -1222,7 +1213,7 @@ static irqreturn_t arm_trbe_irq_handler(int irq, void *dev)
 		trbe_handle_spurious(handle);
 		break;
 	case TRBE_FAULT_ACT_FATAL:
-		trbe_stop_and_truncate_event(handle);
+		trbe_truncate_event(handle);
 		truncated = true;
 		break;
 	}

-- 
2.34.1

