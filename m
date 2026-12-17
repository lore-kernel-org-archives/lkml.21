Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797523407;
	b=Pnbs6MiokBgxBnOHykZBWG3j15YwLjeema049pMAiUjXCRx0c3QI8L5BsY7A1+SW9u9M
	 oo2NQ7vurXjgZKu6eObF3RyE7eVBVLCF10lbyb+xJewZwQwZSdBRRXuneS5Bf+legdm4g
	 SOfSRS3o4uTHAE2bLwlNXSOIVYOjiitU+txoIM3w78m12Iw1/nQHCfXoz67bBRfSdiKep
	 EhRxl8TGGc/b5UADNMeMH8xekRuCdWGXGI3HMldKiiOM1RvQ59GTY+J9bMGbHwVSbNwMd
	 Tpae/70FsgfgBBiNosgsUPXxpY/Xct6wVXz+am71Fza6YMex6v8ZZFa4GRFWXXK2gCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797523407;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=u9DXGXPt7OUtuqU4ElkciLqgtaauf1hNvXdm58szPqE=;
	b=y+olzD2Gt3y5hfbkg0ThIomfEE6UGRcJKKY5LXaq70Pq6fNJdD1x6jqQGMxH6o3L7qfA
	 +SMM1/xBoTW/KeQH2nl+SrFeYp3cJEY7/eoZDFQv0LFWPpAft3Pbp+2Mo8yqOc0F+k3VX
	 KVo6PE7sOWbPp/cz8RGMpvbyQn66JtFEx5feRWA774Oos8WguSUNrUb29vGv5BnJFgW+m
	 3vCeDs0p1saWXs54E/q/yPCYBrXOiEBMz1yPGw4M9nnPGXMFZsoyU0Ewpie/htq3p6Bpl
	 VZJTn0MFXYEM48cst5sMabKrr9cmIRSSYYt7gtqowijTLSBfwPwp9nT9DcQa1e6nyuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=tVj4eY1J;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 33CCB60A5BDD
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 16:03:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33CCB60A5BDD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=tVj4eY1J
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id C01C3143D;
	Thu, 17 Dec 2026 08:03:23 -0800 (PST)
Received: from e132581.arm.com (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 99A3E3F632;
	Thu, 17 Dec 2026 08:03:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797523406; bh=v5nVVbvcG09JHMtMIsaEUTaxbS7ZgIJxtfx9TF9cDqw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=tVj4eY1Jrj8GXz17VgKy97PI8J3QuwoXAKN2nEmM8OTTXP2xhsiUqEhQwSbMTK6yd
	 IQ0blllqQLefmLvxxFGT4pGaACmdhIQHShMhwbQ4rYn1auXfAXNmD5TE4Vy5bMjfXs
	 LoKnBAXQWAWDgRZhQW7WenbvFB+4on+LpIuDfZ6I=
From: Leo Yan <leo.yan@arm.com>
Date: Thu, 17 Dec 2026 16:02:54 +0000
Subject: [PATCH v3 15/20] coresight: trbe: Treat access not allowed stops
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
Message-Id: <20261217-trbe_enable_disable_irq_handle_refactor-v3-15-5dd125dcbc15@arm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797523371; l=2215;
 i=leo.yan@arm.com; s=20250604; h=from:subject:message-id;
 bh=v5nVVbvcG09JHMtMIsaEUTaxbS7ZgIJxtfx9TF9cDqw=;
 b=ewY4VHiv0LBgeORME0yac0SdKjSWdNAeJfjhMUeFSnwZxmVXfGsoiQm4On4+u3gwfbsjDGRVL
 fCVK3jr4wUSCbSH2+69dkUc/kFp+86Hy+Q0DDnodKrhDEr6Ph9j0I+p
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
index 0563bf0d5fa924ecca3af4b3f38711f5ad64ead1..ad6e8dcb4bb7e7c7a15af8b77cb94cb2a55ba6de 100644
--- a/drivers/hwtracing/coresight/coresight-trbe.c
+++ b/drivers/hwtracing/coresight/coresight-trbe.c
@@ -719,6 +719,21 @@ static enum trbe_fault_action trbe_get_fault_act(u64 trbsr)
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

