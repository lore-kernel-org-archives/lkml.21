Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517712;
	b=5a572ei3m5NI4H+DKvRcu8KDB3Av3mFOIOt1lxNoY8YjnHHBNRdwH2pMY/weJMWP45J4
	 +Phxp6vWxz81hWWDi4dC/SP+GsAkGdTMt46fyTGWj9rJCbc77HO2Ke+OF1TLbxdFJE10a
	 VexjyC0N5Bv0vstl6fHtx4C2W2WaM8ceLVPyBYpvExRIlXrRGJ9e05AwuqaP8zIFPUhdf
	 j2e0kjIWDIgAQfedFz8rE0G9skCVJZJc+NwnH4DasMUvo9I3Yva+UHgfiwvJ/Ep5sbk8z
	 3V6JIyZXSt/JS7VXihx66Qg/MJvjA34wxGW31MeQBiJsXHG4K4KRF+mPUTZKNsK2QFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517712;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=ghqc8vE+TOk/rUrDqT8gjOmapee7IwfZ2cy5fqw9zPw=;
	b=if5C0oERSagvSDa9lF9P3vkqgkOJHItIgSOFPeJutHtCl1Lkw+GRG64Ov7r7r+oj9RhS
	 3rRY5Cm6PCSeH/JV4HYqFbCA7F2ZTP6iEI2SNvKhWOqMxPGTlUkrBQ/bWdLCOETEo9+80
	 L+oHaiQE5jsLXQsuPar/202/V+jVexhvURQSrSEP3zG4D4uUjGsjCjcWjaWaHF1/1IvH8
	 GjqjTbcMOWFkmSCgYVU1yZtEg5KZxjcdvb5WzXNQr7v8fzSIpb40YjiubbwMoVT2nK8m+
	 xW8EOfXDsxYxoHWMQ38Ts7oBXpIoWs6rdlPrNQL5YDeViemT5nrN2uJtcqlcdZhbdkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b="vGYi/3hE";
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0B09A606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:28:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B09A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=vGYi/3hE
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 8D1F6143D;
	Thu, 17 Dec 2026 06:28:28 -0800 (PST)
Received: from e132581.arm.com (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 032073F628;
	Thu, 17 Dec 2026 06:28:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797517711; bh=X6YapNmfbyzRoaO/inPcgkTEzLk8rOnPUsRl6LAKVLM=;
	h=From:Date:Subject:To:Cc:From;
	b=vGYi/3hEJ7mR4kS3Ou8Tm+oKKHauyAs2uA2TSUvLQ1P1vJp0ULQtVX4kkDrnDCOFj
	 +62fD6e147qaTBzydBlTAbaa1YLtw6M78DE7hMQHcIbloWoS7iXNBBDBj99Urmvxqb
	 MIDQFLmxnOXK+QU6ehn/DjXr5WpnnB8snV2br58g=
From: Leo Yan <leo.yan@arm.com>
Date: Thu, 17 Dec 2026 14:28:22 +0000
Subject: [PATCH] coresight: trbe: Enable runtime PM before registering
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
Message-Id: <20261217-coresight_fix_pm_runtime_regression-v1-1-f5a6347b5bf6@arm.com>
X-B4-Tracking: v=1; b=H4sIAIbxI2sC/x2NSwqEMBBEryK9nkAS0flcZRhCiJ3YC6N0dBCCd
 7d1+ah6VRUKMmGBT1OB8U+F5ixgHg2E0eeEigZhsNr2xpqnCjNjoTSuLtLulsnxllea0DEmSS5
 fdW1vfOvfWscXyNLCKOX75fs7jhN7LOVGdQAAAA==
X-Change-ID: 20261217-coresight_fix_pm_runtime_regression-5361a3a900f8
To: Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Mike Leach <mike.leach@arm.com>, James Clark <james.clark@linaro.org>, 
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
 Ulf Hansson <ulfh@kernel.org>, 
 Yuanfang Zhang <yuanfang.zhang@oss.qualcomm.com>
Cc: coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Leo Yan <leo.yan@arm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797517709; l=1738;
 i=leo.yan@arm.com; s=20250604; h=from:subject:message-id;
 bh=X6YapNmfbyzRoaO/inPcgkTEzLk8rOnPUsRl6LAKVLM=;
 b=B6ByW/6D3ZtVixk6PKSMIQNR7FCXq5o8pXUCHxAX8d3zrr6y+5HBacurhqYbT4UIaeE5FWgJU
 UVGIPcvR4xrBKvFlwtdmIGxYj+EApe2c0S8GyZ5TFh6sG9hzL3tTElb
X-Developer-Key: i=leo.yan@arm.com; a=ed25519;
 pk=k4BaDbvkCXzBFA7Nw184KHGP5thju8lKqJYIrOWxDhI=

The TRBE driver registers with runtime PM disabled. When builds a trace
path, coresight_get_ref() calls pm_runtime_resume_and_get() on that
device. The call can return error, causing path setup to fail.

Mark the TRBE platform device active and enable runtime PM before
registering the sinks so acquire its runtime PM reference.

The devm helper automatically disables runtime PM and marks the device
suspended on probe failure or driver removal.

Fixes: 8e3ac058be1b ("coresight: handle runtime PM resume failures")
Signed-off-by: Leo Yan <leo.yan@arm.com>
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

