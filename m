Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798033059;
	b=DsM67IBN2bHtvSTU81TOInupBJ/ETSZgoBoy/ATiXsxizLD52xnvQYvUYLYL04/ETVcJ
	 qgHtsX1dp5NYDkHH38ojKcJGS5y2cVWT+Wh36csx9WMp6txNo8CE9z0FbSkR78/92RwhE
	 y7EX+9h43wPN/Nbl3I5BSdCaTyQGBvzPiD7cpNfgvk7lVevrevACodbTLgRnXtfk34tjQ
	 GzdEiqWIfVfFkwhFnao7xUq1NGd5qnjbnDO0qwqZhSSSazq8b+qjBVcXb7/SP9qgBdjTZ
	 cgIanAbn0MLiOFKOoWHmpcVLedOeck8PMEU0pkL3KSLCj7hB+vFqyEYqTEjYdhIYicw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798033059;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=nSUDGW8KmOaC0hONVUDYe8XQDwoGcQl++rUDGYASG74=;
	b=TFym0sZ1pScRoRMjqOmMSWQSbmQU4Ml+w8r1SWoDDrEhIKnnMG7x2pGb3rgaRMqF6J7/
	 Tw9YCir5qxwZBMZ5BkiDQZkhrRQJ+xlJ+gKd0o/MMUHVzeGK+J0LNZebdMXCnd9574Z65
	 wd38oofZgOf1x4CeyBxiBwIStiuHjX4wxH/E1A4jKiJ0qHKnEpa0jqb6P1CKtYHGDqI9y
	 /23r4ktE+IZ3Jfe0eq8DUcpx31H9D1ZymdtkeJSoZ9TqWoBSZXNbOeSqsCtj9CF2mNTmm
	 0JH9Ou3UjIMX1+RMfxn6Apq1coH8LF05xW0zrkU8an5MMDnZ+8Igz1YDbS2FE3drIjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=MSz3E8uf;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6F04A606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 13:37:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F04A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=MSz3E8uf
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 36AEF152B;
	Wed, 23 Dec 2026 05:37:36 -0800 (PST)
Received: from e132581.arm.com (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 0D6B23F85F;
	Wed, 23 Dec 2026 05:37:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1798033058; bh=s5fjdeODMORTNVTNkrhVfrUvp0vpp0h+0AdTIXwhb7U=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=MSz3E8ufDUv5kiVHTDpfSNVAiodkOQkPloEWo8h8zkb8EUjvLuFi+Tyr8njY1gdlw
	 bhmpMt6Li2E/CENUSBDFh9g0Wpw4HnVVHryZDbnVKwtAFl4S7LyzqTEkT8GHleF/ve
	 p2Nw5bfTYCgtFOj0O1k0KuwswqLo11ofeOGHW0ac=
From: Leo Yan <leo.yan@arm.com>
Date: Wed, 23 Dec 2026 13:37:00 +0000
Subject: [PATCH v4 16/20] coresight: trbe: Treat access not allowed stops
 as fatal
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
Message-Id: <20261223-trbe_enable_disable_irq_handle_refactor-v4-16-584bcc1bd974@arm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798033021; l=2215;
 i=leo.yan@arm.com; s=20250604; h=from:subject:message-id;
 bh=s5fjdeODMORTNVTNkrhVfrUvp0vpp0h+0AdTIXwhb7U=;
 b=TAlEZQhLeI0Be1P+KxwXdMhtpUNjuTeLA4P7i9/DNXIqwTpNhNg9d0mDwrvkU1L1sx/lsLUw0
 mNxW1/gmAuDBjXTM7pQBGU1kh7dBRm+ZJgHhjQQ/B9bKALu4Y3a/ddF
X-Developer-Key: i=leo.yan@arm.com; a=ed25519;
 pk=k4BaDbvkCXzBFA7Nw184KHGP5thju8lKqJYIrOWxDhI=

Arm ARM (ARM DDI 0487 M.b), the rule R_RRCNN in "D6.11 UNPREDICTABLE
behavior" permits a buffer management event when the effective SCR_EL3
security state does not match the owning Security state. This can stop
collection with IRQ=1, S=1, EC=0 and BSC=0 while leaving the other
status fields unchanged.

With EA and WRAP clear, trbe_get_fault_act() currently returns SPURIOUS
for this status. The spurious handler re-enables TRBE without clearing
S, so collection can remain stopped. A retained WRAP indication can
instead cause the status to be treated as a normal buffer wrap.

Recognize this architecturally permitted stopped status as an access
not allowed error and return FATAL so the fatal handling reports
truncated trace. Check the syndrome before WRAP and do not exclude
TRG, since both fields are left unchanged by this stop. Check the saved
IRQ bit to preserve updates without a pending interrupt.

Reviewed-by: James Clark <james.clark@linaro.org>
Signed-off-by: Leo Yan <leo.yan@arm.com>
---
 drivers/hwtracing/coresight/coresight-trbe.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/drivers/hwtracing/coresight/coresight-trbe.c b/drivers/hwtracing/coresight/coresight-trbe.c
index 712c24737859e11c8c184ae5a30896e0e5c0f4a3..e76daa01068bdb2c35853d1906a040e23508f12e 100644
--- a/drivers/hwtracing/coresight/coresight-trbe.c
+++ b/drivers/hwtracing/coresight/coresight-trbe.c
@@ -718,6 +718,21 @@ static enum trbe_fault_action trbe_get_fault_act(u64 trbsr)
 		goto out_fatal;
 	}
 
+	/*
+	 * If the Security state selected by the effective value of
+	 * SCR_EL3.{NSE, NS} differs from the owning Security state,
+	 * TRBE may stop trace collection with IRQ=1, S=1, EC=0 and
+	 * BSC=0 (Arm ARM DDI 0487 M.b, D6.11, rule R_RRCNN).
+	 *
+	 * In this case, BSC_NOT_STOPPED indicates "access not allowed".
+	 * Check this condition before handling a wrap.
+	 */
+	if (is_trbe_irq(trbsr) && !is_trbe_running(trbsr) &&
+	    ec == TRBSR_EL1_EC_OTHER && bsc == TRBSR_EL1_BSC_NOT_STOPPED) {
+		err_str = "Trace buffer access not allowed";
+		goto out_fatal;
+	}
+
 	if (is_trbe_wrap(trbsr))
 		return TRBE_FAULT_ACT_WRAP;
 

-- 
2.34.1

