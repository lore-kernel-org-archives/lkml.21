Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798033038;
	b=MbofwfaZuTOszGBpqlPm71bSkjMOpYHpxNz3PLkOgwr73GLWmK89x3cStYJ5owzgzWMf
	 iFd/p4blfXKfHImasJWocYVVZSntabb9qsD/bKeYj6/CO/wax5kA9diJbncQXcNdsrAMV
	 GZ/bDzSmzH9ShdppRgoHt0//tzFZru0MZTxsYb/rLzkac6JG7KU3ujKDrq1xk7cuEJi6G
	 GUsZO3NlXzZtJ6IXnaVuTdyTvXO1QiOMirpmG4xYS59aBwkMj7zNuo8wrKKMhMf5+Ixiz
	 +1OGY0n5YJd5RgomffKO2Jwd3uzh/61tVB0WoD9XEzNWGQ+O/Woie3PG/V4M4OkH4Qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798033038;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=/DnN2sotwE2GyUtPY/naKAEYl2+LIADzJPWZugnVi6w=;
	b=KsSRnMzoOTTBIVBjKg28Z8fJ7ZaHMmCVwVcoIwVVwa8oy8WVI4UMqssGjW1FPqPpWUhf
	 WX5X4/hEpW/W8JKO60FXyC+9q4sMUbTRztat3sMrLnKXJiDqYDZNxRPyJ3QqyRU9RKFGk
	 b5ZVqGJKW4UsUdo3TDwVeZyBmRcR+PV56bVWvXjnn+XeDU6h9YTXVPOcO7CHYck1sGFjQ
	 OVGB6an2Ge9chNG6lshBvoU42R46ZHJlXkIIVyaWlqWMcmNaZAkt89OOKZgQGa90cTkxQ
	 O6RnDeIx23H60aAo31A7i2y/SUbmOamkAUH8qyyykfq8WlFdnYd+zrmQR85U6cyiOdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=UNhVKOb2;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AAE54606A33B
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 13:37:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAE54606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=UNhVKOb2
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 7E2FC152B;
	Wed, 23 Dec 2026 05:37:14 -0800 (PST)
Received: from e132581.arm.com (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 53C3B3F85F;
	Wed, 23 Dec 2026 05:37:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1798033037; bh=HHDVLDDJbPn4pJQI8eIPd4hTAC7a4E+DM6YQaPxxe4U=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=UNhVKOb2mUkl51DU+VFCWu9CcgbdmuWbyNoPlCzOiAIUnRPBhiuHTT0Rv2d3gmzkH
	 KkzDGyIcKPL/zy5T1R9fQoWFcUYIJWY/BYzpfxgMqrRpYrzG+Z9ZlYdClP+NuhFa1U
	 MRo30q61OEj6Dv+P/091GJATKOOWlUBoncioX2TE=
From: Leo Yan <leo.yan@arm.com>
Date: Wed, 23 Dec 2026 13:36:50 +0000
Subject: [PATCH v4 06/20] coresight: trbe: Check the buffer association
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
Message-Id: <20261223-trbe_enable_disable_irq_handle_refactor-v4-6-584bcc1bd974@arm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798033021; l=1699;
 i=leo.yan@arm.com; s=20250604; h=from:subject:message-id;
 bh=HHDVLDDJbPn4pJQI8eIPd4hTAC7a4E+DM6YQaPxxe4U=;
 b=fD1+mP9fzRIQki55OppQ0uEmrOicqwgnT9e+15sB+TYx99CTKVmLgXPaOAeUYwlTG6XPHcdy3
 69vTF47+D9tAF6nweGsbiKGagdBAe3m6ZSs8SL6QiOAkJ4QkLBL4T8a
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
index 7491ebadbb4ef69461d3457d2f75c7ac9ce2a4e7..1eb5a35a1f058b8fbd7fd83d5800acb8ffc50e77 100644
--- a/drivers/hwtracing/coresight/coresight-trbe.c
+++ b/drivers/hwtracing/coresight/coresight-trbe.c
@@ -1133,10 +1133,16 @@ static int trbe_handle_overflow(struct perf_output_handle *handle)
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

