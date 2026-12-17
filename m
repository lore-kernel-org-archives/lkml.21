Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797523398;
	b=A9dubER4Kf5VRUVfwTdQkRnQrbQc9ZOubV22ezOeaDhci+47KnoU2ad4I9qdHGgN1O67
	 +GWDp+IuEg4d8AFqfOurC45w/qgokodc2QxYitT+rVlzbl8lPIdW1fDRAPdL8P3mbiMK4
	 jYyd0Oi7cD1eBJ2H4iq4/nax1BJ46p7GS+Ptwo9DovnWps54DaYFla5A1vPZwarZb8PWh
	 1ZJj53+JRY5+2Ja2KYQUxVYsJB7zfomkU7NHSzATkUg+G1KD2bJ1NVC+6OWP0AvuNYP5t
	 txXRo27H6YBVdsyZ/gaT3dJGiZ/zquBQ0Z09LbpzTrcWyYJv3UO4bHZE6i+MyzzPNPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797523398;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=ybOCfYjRcDOJkzDpLaeBCgc6vn+86iE8qrPiw+68VQM=;
	b=3S/QalWxcAUtuDPLdLTKwitOr+2JJpvMai+q+N6jr9PXHJE4bveF9FRYTV1zlSG8sLwZ
	 Pe+0I1hcyx4JG2N2IWdT83FuNJ1zUhyEpXfA3/nLWqDyHg+b/V5P7fkpY7ONumdVc3IIy
	 pEvWW7cmsrMLa74455A9eumOTvmPnW3nzg2ZSwFO5EGEFa4xElbNt2XohhREovyQsbMvL
	 usLXqn/5NQ/TEB11LF7wkWRNM2UlMX7oTJRgARSKRFbttbgvGkf6YHCe4jNhhd2UTkS5Y
	 w2Hrk59tR9ZpVq63iqKWoS7i/nX6Q6JatevK/yQtTD6IMlzK0Axh+FWunEsRiT0fwKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=RVg4juCu;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7034860A3833
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 16:03:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7034860A3833
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=RVg4juCu
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 18BCD143D;
	Thu, 17 Dec 2026 08:03:15 -0800 (PST)
Received: from e132581.arm.com (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id E9C143F628;
	Thu, 17 Dec 2026 08:03:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797523397; bh=HfoQXsQuv31vqT8jTCzwZ3Littxl7QWngWyTHb9zTjI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=RVg4juCuuwouAhjjx0d76Lw0h5Kk8PEmoVpfWwljZQ6PoAtsB79eaDTAOT4l5Cy6k
	 OTGlg5VzwWuDlcw4FhrFDHYUIalzfTvSCOd6amw/CYCZag8OhMI/INRr6z0h96LWDx
	 hhQbKJqSyp6sEJmLSjOqOj5j5byciI0ndwAXvb8g=
From: Leo Yan <leo.yan@arm.com>
Date: Thu, 17 Dec 2026 16:02:50 +0000
Subject: [PATCH v3 11/20] coresight: trbe: Drop redundant disables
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
Message-Id: <20261217-trbe_enable_disable_irq_handle_refactor-v3-11-5dd125dcbc15@arm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797523371; l=2789;
 i=leo.yan@arm.com; s=20250604; h=from:subject:message-id;
 bh=HfoQXsQuv31vqT8jTCzwZ3Littxl7QWngWyTHb9zTjI=;
 b=qmxrEJ6aoZHje1cdZCEVg/VqsvuvxnLYT3pZp54agmq8iIf7Kc7cylYCu5wE//CVhOhJeP99K
 /CL5/vlQYtRDI86f7SNhgIoc8xlKAqMbr4JihSm5JpsPYEB9wJurFh+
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
index 80923a2355b432444965e28b7f1b2a4a9aaa2a7e..a679810539f0d398381fe25d443af2af098cf142 100644
--- a/drivers/hwtracing/coresight/coresight-trbe.c
+++ b/drivers/hwtracing/coresight/coresight-trbe.c
@@ -301,18 +301,10 @@ static void trbe_report_wrap_event(struct perf_output_handle *handle)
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
 
@@ -1129,7 +1121,6 @@ static int trbe_handle_overflow(struct perf_output_handle *handle)
 		 * is able to detect this with a disconnected handle
 		 * (handle->event = NULL).
 		 */
-		trbe_drain_and_disable_local(buf->cpudata);
 		*this_cpu_ptr(buf->cpudata->drvdata->handle) = NULL;
 		return -EINVAL;
 	}
@@ -1220,7 +1211,7 @@ static irqreturn_t arm_trbe_irq_handler(int irq, void *dev)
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

