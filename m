Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798490082;
	b=QGAWUW9mRRHSgs0yWUoZLMQwrgatvJZ2+t6NzJ1S8rv7FGx1QC4xq7sgSYmW7K+nNM7h
	 ifh6pnosPO4ZHXLYWHfMvjAMhMc28Gff4XI7YKVWmGtfh3fTlY+8rYH7EpuhsDrrqD/e5
	 xaja2YqqKTUgfOfnDVUKx15mtjUSn6L0bmjtZe/8Dkh1BEItlwSRVf8mOyKDEYhBEWgiK
	 63OvNRZ40lN8cTXCPhE4+eSlKAVz1AMjYWAjqHF5T/QWcCblZUwgpwIUIWwXgILXkVbz0
	 wY9QsvGnJJHotQwsD8Ah46y13cylfCHhaHdz9ep7mHUKoj1um9PF1V5yRR1NErVSJYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798490082;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=r83ryBRU8M4N5zX87DHfyj5HigvclWLaBa6znsiiTAg=;
	b=OWmyNndPA3vZ8LewDZU5IrTJwqv4x6WrsiTB7vAPDDKgLKYrXGOiOJbcLxPtM5mYeCxF
	 2XX348CHCVQQNt4gkv4UMx0rVJ4wkwMCNsTnI8VoMPliERIskQmDm2K01nOjCRIEDcMJZ
	 OEcTparzB4ObxkHZczWBfAZNcWHqjLwoh421dReoKkzGUkBhfQypLfZ52pFkECkelQDgv
	 GexbGUHXiM8raO/ZAxcyqhhljFXIQdlSfyZe+pbqXciZx0jF1sgZAeH1JzaW3dYQikA4y
	 RJDjr4jIg1PGJ4pAd3nDkdEMwND/fdQwh7RX6H0bB8YV+cV1g/8dct3QXiInKiEQGiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=hnvCXQBE;
	arc=none smtp.remote-ip=91.218.175.92
Received: from out-92.mta0.migadu.com (out-92.mta0.migadu.com [91.218.175.92])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB62C606A683
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 20:34:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB62C606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=hnvCXQBE
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=GoFmX/ygSIYZ0k9fRTVBdhky7BIaD3rVxFEUQkrc48k=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798490079; v=1; x=1799094879;
 b=hnvCXQBEUP2AjX/bl28ucoFK5oI6fQR661HKiF1GYVQwvVlQeLflbppaUoz6BZHDPqtyKjxo
 AFjQUjJrCLJzQMwckdvDdFcFa8QMl17DgdmIz2SG1iYzEmDPv62k2zpcYVGRL704cSXp7/+4Nyy
 SmMiE/uwrjm77FaqCAib9HMU=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id 697eba88f818306e;
	Mon, 28 Dec 2026 20:34:39 +0000
X-Mizu-Trace-ID: 697eba88f818306e
X-Migadu-Flow: FLOW_OUT
From: Atish Patra <atish.patra@linux.dev>
Date: Mon, 28 Dec 2026 12:34:21 -0800
Subject: [PATCH v2 6/8] drivers/perf: riscv: Reprogram delegated counters
 after suspend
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
Message-Id: <20261228-riscv-pmu-cdeleg-fixes-v2-6-b89216655b07@meta.com>
References: <20261228-riscv-pmu-cdeleg-fixes-v2-0-b89216655b07@meta.com>
In-Reply-To: <20261228-riscv-pmu-cdeleg-fixes-v2-0-b89216655b07@meta.com>
To: Atish Patra <atish.patra@linux.dev>, Anup Patel <anup@brainfault.org>, 
 Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
 Charlie Jenkins <thecharlesjenkins@gmail.com>
Cc: linux-riscv@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Atish Patra <atishp@meta.com>, Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.13.0

On resume from non-retentive suspend, delegated counter CSR state is
lost. Firmware may clear scountinhibit (leaving unused counters running)
along with delegated mhpmevent selectors and privilege filters.

Re-inhibit all delegated counters and reprogram each active delegated
event before restarting it on CPU_PM_EXIT and CPU_PM_ENTER_FAILED.

Fixes: 5d0ace07b6ab ("RISC-V: perf: Implement supervisor counter delegation support")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://lore.kernel.org/r/sashiko-outbox-263201@kernel.org
Signed-off-by: Atish Patra <atish.patra@linux.dev>
---
 drivers/perf/riscv_pmu_sbi.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/perf/riscv_pmu_sbi.c b/drivers/perf/riscv_pmu_sbi.c
index f66fe9af69620..f3c3ea73e0c03 100644
--- a/drivers/perf/riscv_pmu_sbi.c
+++ b/drivers/perf/riscv_pmu_sbi.c
@@ -2032,6 +2032,15 @@ static int riscv_pm_pmu_notify(struct notifier_block *b, unsigned long cmd,
 	struct perf_event *event;
 	int idx;
 
+	/*
+	 * A non-retentive suspend may clear scountinhibit and leave unused
+	 * delegated counters running. Inhibit them all together before
+	 * restoring active events.
+	 */
+	if (riscv_pmu_cdeleg_available() &&
+	    (cmd == CPU_PM_EXIT || cmd == CPU_PM_ENTER_FAILED))
+		rvpmu_deleg_ctr_stop_mask(cmask[0]);
+
 	if (!enabled)
 		return NOTIFY_OK;
 
@@ -2052,6 +2061,9 @@ static int riscv_pm_pmu_notify(struct notifier_block *b, unsigned long cmd,
 			/*
 			 * Restore and enable the counter.
 			 */
+			if (rvpmu_is_deleg_event(event))
+				write_deleg_hpmevent(idx, event->hw.config,
+						     get_deleg_priv_filter_bits(event));
 			riscv_pmu_start(event, PERF_EF_RELOAD);
 			break;
 		default:

-- 
2.53.1-Meta

