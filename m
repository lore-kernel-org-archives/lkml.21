Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.145.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797609228;
	b=v01iHoxFpbp2uoOYs2SWf9KYIiko1Hrd9Te/lfLIvZOxK19Vnyippm4PYZtLmiVrwB0u
	 D04VSeeSSx+j9pUbI6SpavIMX9Pgt3SV37ZVLtwTXpyha/84esd7FB8jZ9ltZJ3GB/iZ6
	 PLm1+vQ3MMomjxwKdJ9WPswD7a78nRi53vwrBxeIgnq0nMiY3tZUZVIkAqOtHPUlxCCMe
	 HnUNsFKKJfuICIMQjSPx4gB3OF8JgmgKMb5mesbJK3RDnA88NLo7kaVjkc+AAnVKH9vBY
	 q1kGmD2LG9Lsf2yD5seIMvHinZwO8Yi8tu+/aHiU3m6ZOdsOudEKUCRmFshbtJZZWRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797609228;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version;
	bh=JN5ZJ4Y6gijfMPzHcdaTkQzQ+ZElUTa6qYlLhNHFMxU=;
	b=UN75BkdrJ8MdCXkSYILa9E4cbpBOuCAsoYoBE6MB1P7Kqdw/OHlfMTb/1PUxvpneyqyF
	 Yo7sTM9gUJztjlkn8tMy4qnlTvkqHGTC9+tiI5ZSTO0Iba+lNPAnKcSq0/ngEEwOL7W15
	 33AvjkddGL2fMiirUJDdBYrglsuRZ2GcCZVDCvbSfrDIaENXshY9zCw9E5b01oL3SpXCS
	 fCFbQLK8qECaxkYmAttFkQixo4GQdtrMkSon6itkS8Ghi2S5E1flHTHcCyRkP10brep8j
	 HASVvXp84mQEFJANMXoo5nrrT7psCDUuUAksK80/LIIecDMTyGlc0EtPe2h/+MLgS4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=GHpWZQvV;
	arc=none smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5300F606A32E;
	Fri, 18 Dec 2026 15:53:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5300F606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=GHpWZQvV
Received: from pps.filterd (m0044012.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIEcj6U3799488;
	Fri, 18 Dec 2026 07:53:15 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=JN5ZJ4Y6gijfMPzHcdaTkQzQ+ZElUTa6qYlLh
	NHFMxU=; b=GHpWZQvVP6hkf1KKqdSgss1VDpcocoOn3HCb17DI32wF9gofIfPoF
	KT+UJ5AdoMbn7OHf0UmknOXejco77QEMbfSU8vqJKjJB0R1w18HRju44XILcwRXa
	thtxjjVmb2f3engi35qPoJWhbnwhAtf6y+tvx9FZhTQPaP/8iCl2xrK1pHsGYypB
	qV7J9SB2l18u0JDUD8Cop11GoOrpz6vlh3B48eetG77/RPTiLCE7GLhOOXiI4IIc
	k/jCmaxCWnBw1Z9mVmnUZPPImnK6NstDuHH6FnYz0daLRRFLHcp35I8WkmXe5zMo
	EmmPB8e6V8Limbk5KWtZ9of13fOeDLP0A==
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jn69vgkuc-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT);
	Fri, 18 Dec 2026 07:53:14 -0800 (PST)
Received: from meta.com (2620:10d:c08b:7f::487c) by mail.thefacebook.com
 (2620:10d:c08b:78::2ac9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.58; Fri, 18 Dec
 2026 15:53:14 +0000
From: Rick Keilty <rkeilty@meta.com>
To: Krister Johansen <kjlx@templeofstupid.com>
CC: Vincent Guittot <vincent.guittot@linaro.org>,
        Cruz Zhao
	<CruzZhao@linux.alibaba.com>,
        Peng Wang <peng_wang@linux.alibaba.com>,
        Peter
 Zijlstra <peterz@infradead.org>, <mingo@kernel.org>,
        <tip-bot2@linutronix.de>, <x86@kernel.org>,
        <linux-kernel@vger.kernel.org>, <linux-tip-commits@vger.kernel.org>
Subject: Re: [tip:sched/urgent] sched/fair: Clear ->h_load_next when unregistering a cgroup
Date: Fri, 18 Dec 2026 07:53:07 -0800
Message-ID: <20261218155307.2243751-1-rkeilty@meta.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <aWilDYZ8S-yoZA9u@templeofstupid.com>
References: <aWilDYZ8S-yoZA9u@templeofstupid.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-Authority-Analysis: v=2.4 cv=RYoFmFtv c=1 sm=1 tr=0 ts=6b2556ea cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=PAz_-FQ8hEVmOPYdF0yf:22 a=3Fmrx36qADEh6YriFiQA:9
X-Proofpoint-ORIG-GUID: rbYIO_WOZFloKcH3YyEJ7nyWnu6VlS44
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2MiBTYWx0ZWRfX9e42eCqIFg4E
 +vD6OOyzWJVPXL+rmKAAtDPidiuT0eeB7mLUOcpn/24qClFOKOuKXcivkqC2Fi98TWgovFZ/vjf
 VXexJfJ1OPB6xIOq35HHTGEtKui9dt0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2MiBTYWx0ZWRfX/BJMsD71dzLy
 6XRhGCCCHi2m6B9D4R8j806nM7vNvTgWfT5NodIEuTY+I/7gOvnWb9M+qYFFAAGuJ1EUw+K9hBJ
 zzAsGH6yFqxfcsU7dzLLSGOdHFMBEmcewj6PeMgQ6hcb1HkOfbKidtDcEifRkbLDGzYz1TIt9UZ
 /cLKoCMCUbztSDCLGnggLX9H2PuYxZQ1YAhm5KZQlwd6/a6eHhOC0yyebZSjz1bpsKuV+0Z8HcW
 NgQvK+ItLpT17qMwE4L0x1gZrPH0O7wN6dHcu6Kh41r/IntK+ONH18BBQwiRfYTeif1y0ZJB8Dm
 veaQrU/K6Kv+TlUqg3Szd/aUE1ylsRs8Vui/wfPWtQa6Ib4pqJbmQeXcDozSKeWRUojDx08tOjS
 hMcsRrvrI1fRGAx2QDV6r6Ec75mGIBnQ6d/NxuYKEbvAX9CgLMem/xhWDzfzgz2wCNWLCf5ZWbl
 X5BfqTMt9b7LUt7/nrA==
X-Proofpoint-GUID: rbYIO_WOZFloKcH3YyEJ7nyWnu6VlS44
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-18_01,2025-10-01_01

Hi all,

We're hitting this in production at Meta on arm64 KVM hosts (Neoverse
V2), on 6.18 and more often on 7.3. It's the same signature Peng
reported: a NULL dereference in update_cfs_rq_h_load() from the wakeup
path, with p->pi_lock held and no NUMA balancing involved.

f85fd15b0da7 never reached Linus, and it no longer applies after
85570f10a4c6 ("sched/eevdf: Move to a single runqueue"), which removed
the sched_delayed block around it. Was it dropped because of the
questions below?

On Thu, Jan 15, 2026 at 12:27:57AM -0800, Krister Johansen wrote:
> I assumed that part of the reason why this patch worked was that it's
> implicitly depending on the write barrier in the rq_lock_irqsave that's
> in unregister_fair_sched_group.  On 5.10, where the author originally
> encountered this, the spin lock is taken unconditionally on each cpu in
> turn. In 6.19, this is only taken for the se->sched_delayed and
> cfs_rq->on_list cases.  I'm curious if the authors managed to reproduce
> the problem on 6.19 as part of validating the fix.

I don't think it depends on the rq lock. unregister_fair_sched_group()
runs from sched_unregister_group(), which frees the group only after a
further RCU grace period. A reader that starts after that grace period
sees the cleared pointer or a newer one, and a reader that started
before it still finds the memory intact. Nothing can store the dead
entity again, because only empty groups get unregistered.

On reproducing: three vmcores from our crashes each had 130 to 253
cfs_rqs whose ->h_load_next pointed at an entity no live task group
owned, left by cgroups freed minutes to hours earlier. In two of them a
concurrent wakeup had repointed the path the crashing CPU was walking,
which fits the A->B->C ordering in the changelog. On current mainline
in x86 VMs, creating and removing nested cpu cgroups under load leaves
the parent's ->h_load_next pointing at a freed entity on every CPU
without the patch, and on none with it.

Peng, Cruz: do you plan to resend? If not, I have a v4 ready: the same
code rebased onto mainline, with you as author and a changelog that
covers the above. I can send it in a couple of weeks unless you'd
rather do it yourselves.

Rick
