Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.31
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524376;
	b=qFMO+TNLQUFnZO3uZbsKSz7HO5CIKvCOyWeoXKzhmV5gGj2hFlZGIJIeNwCMlAjkQMh4
	 3dTwLgpzd2Q7lKsa739/hK2GMBpljE/vwlE0i9HVj3YonkR5j1MeNZSm5Te7myQjDtI9u
	 kbrQyjUiOlUXz2gGs5DrNhao3DG1h0ddpmnRFzMtUkRvg4Z2SxY8fVUD1WSXBPWb2RIyx
	 butIaw2h04FrfiYDjMkysrE+Do+5Mh+pNw7w7Dt7jW+tQuHwyautaz5aHk2rts1kS+S3n
	 rp9KgEqMjidLCCVq18LP5BUvPdfue+/2qaHJb8ZenpkPUd6ySK/6Cw6jmKp3YQthDtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524376;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:In-Reply-To:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=kxrFKtLMo3Ym1UZ/MerzFA6CVD3tpGpClBSE83IW4DU=;
	b=nHIOrYdMoBsPA9jcmLgfair8Nor2EIV2Ul4J7UADOOh7rYi41QN303Osn6EMYzw1om36
	 9y7lg1hMe4Y9Do8hzp29/+azphYr1Xsva4ZOz33Ij8nbaEY5sDqiH4JfUFkwwrq1kdWjg
	 sYs9dkLzzdkPaUfYG2up2KlJYE0ebJe1kDPzClGxJwUBGmYSs9HHBTl9v769gBA30UZd7
	 QjbmgYoM3rZcYekf7/uhgOGWqAuPx7gmE3JdfJJkJ3rcw2o00QegTMtxzHHgNust/riNf
	 4uwCuETiDFWZ2AMwztCvTR26vSPp7jdWh2iyXa0zCdNzG2rwXEOOrmTcC1Da5UIFz8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=J5WdB0aB;
	arc=none smtp.remote-ip=95.215.58.31
Received: from mta1.migadu.com (out-31.mta1.migadu.com [95.215.58.31])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 670E8606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 16:19:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 670E8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=J5WdB0aB
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=bnUHccmzUBQA1Ke7k5YMvTwZXpo5SaqVqNYHsEy5UqY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797524373; v=1; x=1798129173;
 b=J5WdB0aB4WkumIub2SQj1Gqf9KnmkT4TzE2g3FyZCFb2QMaoOpuVtlNngYjp9I5YHZZJtrjt
 iTLck0//jvZRGApnQrW0uH7KsftZsV+P4LmooURepT3MPjtiip+2nTW0ay3GAMFF4/5qoGnceIS
 KYIVyBuHv49u+gyi1ay6gyPY=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id cbe998559d0b0396;
	Thu, 17 Dec 2026 16:19:33 +0000
X-Mizu-Trace-ID: cbe998559d0b0396
X-Migadu-Flow: FLOW_OUT
Date: Thu, 17 Dec 2026 16:19:34 +0000
From: Bradley Morgan <bradley.morgan@linux.dev>
To: sshegde@linux.ibm.com
CC: linux-kernel@vger.kernel.org, mpe@ellerman.id.au, nysal@linux.ibm.com,
 peterz@infradead.org, tglx@kernel.org
Subject: Re: [PATCH 2/3] cpu/hotplug: Extend CPU maps locking in SMT control
In-Reply-To: <20261217151832.648950-3-sshegde@linux.ibm.com>
Message-ID: <467A0178-2508-4981-AB20-28778CA95B61@linux.dev>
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

On 17 December 2026 15:18:31 GMT, Shrikanth Hegde <sshegde@linux.ibm.com>
wrote:
>Hoist the CPUs maps aquistion up and use the newly introduced
>internal helpers.
>
>No functional change intended.
>
>Signed-off-by: Shrikanth Hegde <sshegde@linux.ibm.com>
>---
> kernel/cpu.c | 7 +++++--
> 1 file changed, 5 insertions(+), 2 deletions(-)
>
>diff --git a/kernel/cpu.c b/kernel/cpu.c
>index e7c8ced62ebb..c55718fa48d7 100644
>--- a/kernel/cpu.c
>+++ b/kernel/cpu.c
>@@ -2946,16 +2946,19 @@ __store_smt_control(struct device *dev, struct device_attribute *attr,
> 	if (ret)
> 		return ret;
> 
>+	cpu_maps_update_begin();
>+
> 	orig_threads = cpu_smt_num_threads;
> 	cpu_smt_num_threads = num_threads;
> 
> 	force_off = ctrlval != cpu_smt_control && ctrlval == CPU_SMT_FORCE_DISABLED;
> 
> 	if (num_threads > orig_threads)
>-		ret = cpuhp_smt_enable();
>+		ret = __cpuhp_smt_enable();
> 	else if (num_threads < orig_threads || force_off)
>-		ret = cpuhp_smt_disable(ctrlval);
>+		ret = __cpuhp_smt_disable(ctrlval);
> 
>+	cpu_maps_update_done();

One teeny tiny ask, cpu_smt_num_threads is assigned before the work
runs and never restored if it fails. So a cpu_up failing
part way leaves num_threads claiming a level that was
never applied, and a retry write of the same number sees
num_threads == orig_threads and skips. Same stuck state
patch 3 fixes for EBUSY, just a different errno.

Restore it on ret here, or in patch 3:

	if (ret)
		cpu_smt_num_threads = orig_threads;

before cpu_maps_update_done(). Partial enable may have
onlined some siblings already, but num_threads shouldnt
lie and a retry should at least try again.


> 	unlock_device_hotplug();
> 	return ret ? ret : count;
> }
>

--- Thanks!
