Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797037710;
	b=xlvU4gHNu9A0Hpx7pgy23ICDk5hExBNM4okbj4aiihJTE56CIzNVRcObrEBOG1zERUp7
	 XjjTtJLbDMFKUbR5k74xoKS/VMa3qPwJ3Pu99YuL/8yHA5NHDg3Koaf71e+5SGSQ4MzUi
	 af+Io94q5wOYYhTO52ljP7UGUYDCIwNm9Fjk1QL5776Npq9Y6O50tcUyEnY7kb03cq4gb
	 PAdy7R13RFIlxcqg9PIc8uHouuCn+FNeQtDf4UBahMuRwfCFm6wUK4o6LDSPCuTJ3+kSL
	 Z7+I94rGAGI7oNPRwvn5G1czvVah/Wl4s6j4FB+hYwJ+eG5aWKhYd2DP3aQRM0htRug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797037710;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:In-Reply-To:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=LYaVjuZQIJXfEcbtjTKfVVKmI2hKD7G/VaNYaiYGorM=;
	b=oTEpH7JAxst3rKKw0O7tgK4lRnYFx0F5LJFK1axvnRnY9yrHl251RZ6IZChiniK39S5d
	 Ni8KcZUoj3dB6qw+q6wIricgnlewW3Mj6siApDHl/pbPPV75co4lNZPMwasvS1DURfs1v
	 xrrAFgF39ldgOjHuxeV+N/VdHPSHj6AwFi4+IJ5p5tjMuSs787eoIiYnrbaJ5e5zgd0kd
	 4OEP6U1n/wpyJonTMfHzulT0+ZoEcDTzw7sw5eMBxEmV1va7L6tT1U51xEOpUrrZFTX3K
	 54QYU9nIBIt4Myjn/kxcg+EC+fYNggG4favKRamBOOD2jCVZ9CW1I/vmIBLQzIqxNvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=PWmPYE0A;
	arc=none smtp.remote-ip=91.218.175.118
Received: from mta0.migadu.com (out-118.mta0.migadu.com [91.218.175.118])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B6AF606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 01:08:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B6AF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=PWmPYE0A
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=kzbeZWst0aAeYYPDC62rEaJMrYV4BZoaOBuD6z71JX4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797037707; v=1; x=1797642507;
 b=PWmPYE0AZt4UYlUcdFSCJxqpR06Q2ruPqoJc5bPAjhcz3UXqiI4rZ/J4otJBtVCB6Yq4EonZ
 f9uTRabVUg5Kq/hPrSDOy9Gjhm77eEfYtiyBDSW8Ys2GRv7S7bhg+IUlNNhJ5SNTec6DpB+uNQH
 mzczn0na/hPRajJtU77sOFeQ=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 1c0c2f8ea7258619;
	Sat, 12 Dec 2026 01:08:26 +0000
X-Mizu-Trace-ID: 1c0c2f8ea7258619
X-Migadu-Flow: FLOW_OUT
Date: Sat, 12 Dec 2026 01:08:26 +0000
From: Bradley Morgan <bradley.morgan@linux.dev>
To: thnkslprpt@gmail.com
CC: akpm@linux-foundation.org, dianders@chromium.org,
 linux-kernel@vger.kernel.org, liusong@linux.alibaba.com, mrungta@google.com,
 pmladek@suse.com, tglx@kernel.org, yaoma@linux.alibaba.com,
 yaozhenguo1@gmail.com
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH_v2=5D_watchdog/softlockup=3A_Fix_?=
 =?US-ASCII?Q?CPU_utilization_across_counter_wraparound?=
In-Reply-To: <20261206044337.93661-1-thnkslprpt@gmail.com>
Message-ID: <A4255036-E98B-41D5-A05C-31441C185175@linux.dev>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: 8bit

On 6 December 2026 04:43:37 GMT, Avi Weiss <thnkslprpt@gmail.com> wrote:
>update_cpustat() keeps the low 16 bits of each quantized CPU time
>counter. Subtracting two u16 values promotes them to int, so a counter
>that wraps gives a negative delta.
>
>For the sample that spans the wraparound, the softlockup report can
>show 100% utilization instead of 58%, for example when the counter
>advances from 65500 to 100 over the default four-second sample period.
>
>Store the difference in a u16 to recover the modular delta before
>scaling it. Keep the percentage in an unsigned int until after applying
>the 100% cap.
>
>Fixes: d7037381d002 ("watchdog/softlockup: Low-overhead detection of interrupt storm")
>Cc: <stable@vger.kernel.org> # v6.18+

could I be CCed in V2s I review?

Reviewed-by: Bradley Morgan <bradley.morgan@linux.dev>


>Signed-off-by: Avi Weiss <thnkslprpt@gmail.com>
>---
>v2:
>- add numerical example of the incorrect utilization reporting
>- add stable cc for v6.18+
>
>v1: https://lore.kernel.org/lkml/20261203065113.686608-1-thnkslprpt@gmail.com/
>
> kernel/watchdog.c | 8 +++++---
> 1 file changed, 5 insertions(+), 3 deletions(-)
>
>diff --git a/kernel/watchdog.c b/kernel/watchdog.c
>index 64da2e500144..b75564260562 100644
>--- a/kernel/watchdog.c
>+++ b/kernel/watchdog.c
>@@ -489,8 +489,8 @@ static u16 get_16bit_precision(u64 data_ns)
> static void update_cpustat(void)
> {
> 	int i;
>-	u8 util;
>-	u16 old_stat, new_stat;
>+	unsigned int util;
>+	u16 old_stat, new_stat, delta;
> 	struct kernel_cpustat kcpustat;
> 	u64 *cpustat = kcpustat.cpustat;
> 	u8 tail = __this_cpu_read(cpustat_tail);
>@@ -501,7 +501,9 @@ static void update_cpustat(void)
> 	for (i = 0; i < NUM_STATS_PER_GROUP; i++) {
> 		old_stat = __this_cpu_read(cpustat_old[i]);
> 		new_stat = get_16bit_precision(cpustat[tracked_stats[i]]);
>-		util = DIV_ROUND_UP(100 * (new_stat - old_stat), sample_period_16);
>+		/* Take the delta modulo 2^16 before scaling it. */
>+		delta = new_stat - old_stat;
>+		util = DIV_ROUND_UP(100U * delta, sample_period_16);
> 		/*
> 		 * Since we use 16-bit precision, the raw data will undergo
> 		 * integer division, which may sometimes result in data loss,
>
>base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
>

--- Thanks!
