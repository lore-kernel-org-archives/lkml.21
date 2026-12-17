Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797529802;
	b=nJmSOPaEnYXQuKG+KWhkfy203n5mz9HivfCWWCOqmcIlTUnAKGaTWNG4JXMAjOQC5KGa
	 VYw7mPImaMLIk9VNdClJGVf9hcP1BO596otNKHtzR/+O1Gr+4b/+aSCaxGDxxMx/wwmlP
	 MvBrrmuZoCKwq+TOh2rD/epZHshrx1IsYPNXkISdLJ0RR8oIjaKk68rje1txfdDF3Jqgt
	 bZH0F2ioWJALRD6WjUwD265uvT0+GR7rUV9ivTFloPql9xU6xzVQszf9hPHHxkrU9gneY
	 FoYAIE1vWFq7iyBRIuRkRSINwi7ivWZcdtu+InDmeNqRFBotQ6y5YponiqfFbdug+1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529802;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=dDZCqcc8xgJiUGsuT/PhU8y4jp6OTGPezxJ+GC4JgIg=;
	b=KXwAUi1y0FAXhPnnTKzA6Yd+rXPnopHqis5nbCjySuTW5Q1rh5JAcTMJP3GA2EIqcX5R
	 kZIV1cSqPj99lkjjS8nYxfXUr0ZCKydwn8/9SyWfC39YQ4d+r46qksP1yTeJC17PF2xY0
	 CcFdfE5MP7b+KQ77KNjGIf9ZGetpPhSC9uHX2/2vU3LCZ+n3pXka+7gUir1N4ih9wvDmO
	 SxP6+mjbWf6Ax+jIOXwiPwmyF9lth7r2COLWSHuEIgF+dkt6mTZTquudw7EbGfp0jj0jH
	 JUtbSBLz2G9j+gfS+uTSTJWOKWjr80HihNR0+Aew+p1Fc57agOQVt3eWG+Ru27n4iBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=IEVQD4X9;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 41A45606A32F
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:50:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41A45606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=IEVQD4X9
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id C3248143D;
	Thu, 17 Dec 2026 09:49:58 -0800 (PST)
Received: from e132581.arm.com (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 0B37A3F628;
	Thu, 17 Dec 2026 09:49:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797529801; bh=kmTiZMNs38WVfqwaO80pZ4WABMPlWDx8F0tQsXKIdqU=;
	h=From:Date:Subject:To:Cc:From;
	b=IEVQD4X9TiHnEZ4qtREVmNHL7/4oi1P4MwQBhwMaQhB52/Gn9l74FV7a1sp0QzTMD
	 9oVi+AkfhfOhffGEZfkTwFRSiFlLf1X3WovSkkfVDZip2Acxi94SxLDVH4zElC7hlj
	 rXgwg2RGz4yqmj1M0bozpg5lvvHD+oBzcFN0tqyA=
From: Leo Yan <leo.yan@arm.com>
Date: Thu, 17 Dec 2026 17:49:53 +0000
Subject: [PATCH v2] coresight: trbe: Enable runtime PM before registering
 sinks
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
Message-Id: <20261217-coresight_fix_pm_runtime_regression-v2-1-6369dab60f2d@arm.com>
X-B4-Tracking: v=1; b=H4sIAMAgJGsC/5WNSw6CMBCGr0JmbQ0tUtSV9zCkKTiFWZSSKRIN6
 d0t3MDl9z83iMiEEe7FBowrRQpTBnUqoB/tNKCgV2ZQpdJSyUb0gTHSMC7G0cfM3vB7WsijYRy
 ys/dFXWlpK3srS3eFvDQz5vDx8mwzjxSXwN/jdJW7+t/+KoUUrra6ujRd3Tn9sOzPffDQppR+0
 ROYA9QAAAA=
X-Change-ID: 20261217-coresight_fix_pm_runtime_regression-5361a3a900f8
To: Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Mike Leach <mike.leach@arm.com>, James Clark <james.clark@linaro.org>, 
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
 Ulf Hansson <ulfh@kernel.org>, 
 Yuanfang Zhang <yuanfang.zhang@oss.qualcomm.com>
Cc: coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Leo Yan <leo.yan@arm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797529799; l=1959;
 i=leo.yan@arm.com; s=20250604; h=from:subject:message-id;
 bh=kmTiZMNs38WVfqwaO80pZ4WABMPlWDx8F0tQsXKIdqU=;
 b=JVmylX4Dsm1pkriKoy/Gi2tzUJWILyqtVfMWSfwEl91/pJfQCTxnvuj/pFv+ebesELiCQo0Mx
 bnxRmGCbMz/DzLE2fT4/N/iorVvXft4f7/hV1+v5GjuHkNAPvyEJfy5
X-Developer-Key: i=leo.yan@arm.com; a=ed25519;
 pk=k4BaDbvkCXzBFA7Nw184KHGP5thju8lKqJYIrOWxDhI=

The TRBE driver registers with runtime PM disabled. When builds a trace
path, coresight_get_ref() calls pm_runtime_resume_and_get() on that
device. The call can return error, causing path setup to fail.

Mark the TRBE platform device active and enable runtime PM before
registering the sinks to acquire its runtime PM reference.

The devm helper automatically disables runtime PM and marks the device
suspended on probe failure or driver removal.

Fixes: 8e3ac058be1b ("coresight: handle runtime PM resume failures")
Reviewed-by: James Clark <james.clark@linaro.org>
Signed-off-by: Leo Yan <leo.yan@arm.com>
---
Changes in v2:
- s/so acquire/to acquire/ (James).
- Link to v1: https://lore.kernel.org/r/20261217-coresight_fix_pm_runtime_regression-v1-1-f5a6347b5bf6@arm.com
---
 drivers/hwtracing/coresight/coresight-trbe.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/hwtracing/coresight/coresight-trbe.c b/drivers/hwtracing/coresight/coresight-trbe.c
index eca8e13a97447b46a4b383049aacb3fa7ad3c329..46ff526181c9f96e02c73b6771988029aaa9f9e1 100644
--- a/drivers/hwtracing/coresight/coresight-trbe.c
+++ b/drivers/hwtracing/coresight/coresight-trbe.c
@@ -18,6 +18,7 @@
 #include <asm/barrier.h>
 #include <asm/cpufeature.h>
 #include <linux/kvm_host.h>
+#include <linux/pm_runtime.h>
 #include <linux/vmalloc.h>
 
 #include "coresight-self-hosted-trace.h"
@@ -1593,6 +1594,12 @@ static int arm_trbe_device_probe(struct platform_device *pdev)
 
 	dev_set_drvdata(dev, drvdata);
 	drvdata->pdev = pdev;
+
+	/* Enable runtime PM as required by coresight_get_ref() */
+	ret = devm_pm_runtime_set_active_enabled(dev);
+	if (ret)
+		return ret;
+
 	ret = arm_trbe_probe_irq(pdev, drvdata);
 	if (ret)
 		return ret;

---
base-commit: c6ce787f576b493595a65dfd80e74955fbb0d118
change-id: 20261217-coresight_fix_pm_runtime_regression-5361a3a900f8

Best regards,
-- 
Leo Yan <leo.yan@arm.com>

