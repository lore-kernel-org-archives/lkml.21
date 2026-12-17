Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797523388;
	b=judL4Pme2SJv45+ix8P/08vvluEsaHd1KF72YkOQm6kzS45DRq97Dyhh8tFTJqysAJKJ
	 LucopIdyQBxoztoukLFKIu2FH1FN9Goh+EMDXOQqHsFLLorgNvpP1jAKtS53RRFrMnZg+
	 ThJfijhttjibW7wPvKlq8BmIiIZAp/rvythzt9FGnJ6LdxVn3MUZxW4MmiBzzyYrorHRY
	 9XcOdorproGKt0tqxIe73sFhbsWje8G+Uqi4HG8CsbP6HlNz1rpSSqbgVgsmU2f4Albjn
	 WGzgx/oEoC8JA8jW9hY6fpSltcFtAf2A4wUldOjOpPQXUONMTQR8dZWY3dPak0tTlwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797523388;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=dOR2gqgtD60kSFYuS0LHCIK3UnRWGaHi9vCQfBMXKeg=;
	b=HvbQpfPfWvKYDIC6mcCUe/fU/H6A64vYVATRetKROooUazGHZBwJ5M+95457oAvQ8d7Y
	 ulJePvmNDlwJ/4u09ZXXuemz61ztMbD+xcqZPMiy+vqs6YkbWH+fq3ePk0q5n0E0un8F5
	 e5c9QLB5ASDZLf5B1fTpjYGvuZU5TG1u15spD2VwwoG3Z3oWRP81YM+uCZoz39rqlWFZQ
	 fVMcN3UownhISIX4+EnfSxDSBe1aD/DlYFNjx887Pv1ADfsKklAX68ZPUPWsBK1Mv/KTs
	 +0OMqzmcApo+3B91JzlNJBZS/kH43/IfSGLf7K9274Ax4/PYdumwEGwLFdQQRTbjJSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=kgTwrE0y;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8B02060A2633
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 16:03:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B02060A2633
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=kgTwrE0y
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 40B3D1476;
	Thu, 17 Dec 2026 08:03:04 -0800 (PST)
Received: from e132581.arm.com (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 1C9203F632;
	Thu, 17 Dec 2026 08:03:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797523386; bh=iVXAHLD6XhhE4fj73WaH4bDUtb7NLjw/qdSsEC+HzDI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=kgTwrE0yXt3NVKxP9pRRPbrvSwEs2HPi94qPmAbBZexZb71IZC7IoPVTjYS3RrLKp
	 D5er59pKJ5ppH4wy1DwrbcnYFVxMY0cmD+THfvLjnoEbKSKgj6HDFsaksYWdxizj0Y
	 MkwvvmpUYbALUF3IkiMEUoNvd9co9idlC1ntc7+I=
From: Leo Yan <leo.yan@arm.com>
Date: Thu, 17 Dec 2026 16:02:45 +0000
Subject: [PATCH v3 06/20] coresight: trbe: Check the buffer association
 before IRQ validation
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
Message-Id: <20261217-trbe_enable_disable_irq_handle_refactor-v3-6-5dd125dcbc15@arm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797523371; l=1699;
 i=leo.yan@arm.com; s=20250604; h=from:subject:message-id;
 bh=iVXAHLD6XhhE4fj73WaH4bDUtb7NLjw/qdSsEC+HzDI=;
 b=jjnJqPSjRsfII7/DiQYeSR1v4DhMJFOn+vQFpVFCXSHuyHDAL7RanOHLcqbC66ja4ziO67aS4
 Cnp7e3T8hVLDctXj9TbDNGnitAjWogk4EFbb6bm4cS+ce0htVPyTFBJ
X-Developer-Key: i=leo.yan@arm.com; a=ed25519;
 pk=k4BaDbvkCXzBFA7Nw184KHGP5thju8lKqJYIrOWxDhI=

is_perf_trbe() obtains the sink buffer from the output handle and
dereferences buf->cpudata before validating either pointer. A live AUX
transaction does not guarantee that the selected buffer has a CPU
association.

Reject a missing buffer or CPU association before reading CPU driver
data or checking the hardware buffer addresses. Treat these configurations
as an invalid perf TRBE session.

Fixes: 3fbf7f011f24 ("coresight: sink: Add TRBE driver")
Reviewed-by: Suzuki K Poulose <suzuki.poulose@arm.com>
Reviewed-by: James Clark <james.clark@linaro.org>
Signed-off-by: Leo Yan <leo.yan@arm.com>
---
 drivers/hwtracing/coresight/coresight-trbe.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/hwtracing/coresight/coresight-trbe.c b/drivers/hwtracing/coresight/coresight-trbe.c
index 14e79a47815daaeea256af6b98846321bd3d56da..797a080292c3055993b4aa14563427a8e9d5c202 100644
--- a/drivers/hwtracing/coresight/coresight-trbe.c
+++ b/drivers/hwtracing/coresight/coresight-trbe.c
@@ -1132,10 +1132,16 @@ static int trbe_handle_overflow(struct perf_output_handle *handle)
 static bool is_perf_trbe(struct perf_output_handle *handle)
 {
 	struct trbe_buf *buf = etm_perf_sink_config(handle);
-	struct trbe_cpudata *cpudata = buf->cpudata;
-	struct trbe_drvdata *drvdata = cpudata->drvdata;
+	struct trbe_cpudata *cpudata;
+	struct trbe_drvdata *drvdata;
 	int cpu = smp_processor_id();
 
+	if (!buf || !buf->cpudata)
+		return false;
+
+	cpudata = buf->cpudata;
+	drvdata = cpudata->drvdata;
+
 	WARN_ON(buf->trbe_hw_base != get_trbe_base_pointer());
 	WARN_ON(buf->trbe_limit != get_trbe_limit_pointer());
 

-- 
2.34.1

