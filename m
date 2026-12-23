Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797993175;
	b=S8X4U1X1OMwIOhVIK5Svl7SLeHWYF0jIylVd4FwK4sChrn7QHH/zbqQJAP7vSkn1SbkR
	 /e3bKhvm0xFCWoavmHKYCcIzBdstNO3lFpaYtVrvLgkQO9oPV87N7YmLCLxyvyN9Q8noA
	 EONQFGWRZ1twSieO8DsI8DiOsd3gVSHGnLWNDGrvh5Liy1xgE/miplUeujMXHMuYiz575
	 t/DszAUoOu9m+SIG8BWA43qIhKhWnbT1904cn3f2mkbtAvVK6DH4qCt+jnhSIpiaCCuO+
	 neog0kOpv4iU1JlQy/TRWiAfjXF8CAp+/hqhOsnwNdz1+0u5z0ik/you4mIVRHI5uQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797993175;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=61UChv81Yb1Ch1q05XT4RWX9/pYpgf9LbqwKJWHttbQ=;
	b=l94XYR17l6ayLNF923eAMrYUHck8XrnncLW9bJ+J2k0hXf98HyhqUxG0iTdDU9VWwAgn
	 BVWeVJamhngYusrIgRP8NwtNE42hjJgx7GEjqMFNYEl3y7GCeZ2zNOnLZYT62yuvkJOlN
	 UeaxIjcvvG+saKt107Ipanp9eQnZy4gQddM/ywEwVxqSq4sWEeio3/Yf20b0HVfv5eVXh
	 6jBEiSVpSmCSs4T0JM6bbt0jbDplsTppnF1dekpFiGjnOm/Ghrd44tMmTR8bOzT+Wppa+
	 +gLjrDK1e9KS6qU3WjQeemi7Esvg6kRVmycQ8hMWdA+vI6pTFIpUwDrj7sK1BgtBA7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dCJ4iyT4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=blpXXyNm;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F548606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 02:32:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F548606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dCJ4iyT4;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=blpXXyNm
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN0l4j03162523
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 02:32:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	61UChv81Yb1Ch1q05XT4RWX9/pYpgf9LbqwKJWHttbQ=; b=dCJ4iyT47knX0VLC
	433p+NoLKSJIZVMebVBzqqEv1nLEcxZGA2uk55kWLXsMozCVrvr9wZHa9yuYPzJc
	hiJUIHFNhRJeTsCuBaQTmkWEbSPwd6Pdv1/OzAJ+ot90Sk4Twhh4W18/ywlJnSPp
	l6CZeZOxupYwe/8QxWRWw74NaVGJioHEQwqj1E2uHQ/wY+AFO703B3VQtEOvo1Iy
	nFJksatrIc4MY3hnD/M7Ge3hMCaAKh9W9io7+RXXJpXl82fyJOT0KKkPiAgS/Z84
	/GocXyOHK2ndeCvhd6JRdTXnXzaz5GchR2HbFYp6GH+uAGKbp7njAhWTNzkSKwtv
	eIVt4g==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqtmqtb40-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 02:32:47 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38ab6e9c69bso94054eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 18:32:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797993167; x=1798597967; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=61UChv81Yb1Ch1q05XT4RWX9/pYpgf9LbqwKJWHttbQ=;
        b=blpXXyNmXA72yyR66Q5WoNZabDoUMs1xuzXsi4bwzAXTvYAdwfl15S0FYsvxKw9bn2
         QWG8Sx/zmTHb0WDj2qeSTzxi8oRyXzJP90BZGoxXdHoe6fQAKF5r36NxudABytCQIbeO
         o7yNBj684tHTRK+ArmK6NZyRcGVf9rKFkTYlj+g71/VF2O3MMLRpOcJJPyk35ivt6Qnu
         yaAsPlFKVWpi6PdQayMk2fQ2uPxGxK3Q1Ul5/mdwt/oWeMVTx39I51dMIsvy7M97PCj0
         twmnTiZ3PBv7T4TjSz0vi1hPJXAnsWObiKvs9dxtkXcbFEl5oqDN0GUJ3LvHOROL5fho
         j5LA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797993167; x=1798597967;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=61UChv81Yb1Ch1q05XT4RWX9/pYpgf9LbqwKJWHttbQ=;
        b=J3crJww1cihn2J2MNUJs+6P9ttVhrzD/6zd6mfAT4UMmRrGdHF6O4xq0v77Gb2VRF1
         FmRM1yXs8UhJUMp2kT+kwqerPvP2uBlfLoouXNW7IOKP1lNI2URHQ2LL2rHD4vQL4vCl
         7VgrvOLFl1bgetO2a2pn4DK8y2Zd+5bTrbrZOGijo5LtjYs00xln9Cf1LClFhp1AfVE5
         n10cOMklgd9bE4nwFC0qr4XCqIKi4a1kXa/7srpP7BhbnyGND6/tEDccapZlA+G3Xr+I
         nBEsj8P6aoXvQ7AZXBWmBTolnih+f+Sx9mCvu2jovsFEEVc4sgGNnliSSZS/09AebZdS
         VyCA==
X-Forwarded-Encrypted: i=1; AL+hErGbeTsMClwuKJ2cY2qrpnq+/kuc9bGLd4efNXmzpHodC49BkppC0uiXr2TFRDuRKsxmbzeSvSESbqUcfMg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEfh+0ILVlu1BZPvLhxBkMeBkWfma+NCa0A3cm8n/o5w/mRGfli
	U4ZVBOCmS3x7f78jecQRTnW++ROLWh9aDeIADzFNxCXr3TCEFQzP8d8alJTS2hSw0B/YG/Rt0nC
	XJPBvWd62RLbpMnjsVXxy+bpLxaPWFHK4+rAA4qSymfcRFCvK3z5LcscYJSHNDawnOpw=
X-Gm-Gg: AZFdTZdvz6byiep8TBwBCu1yENB8AvCtbLBnVduYs+c5+HqeMy5eKXXrGwgJ3lKfsys
	DL/o0MlRsMelef59UyuQh4y9ZSr7LQGp7iQXxfRm1uX+ec5N62ULcwJwKkZuWklkS7QJkStkou+
	FJT7miJlmbdWyX2gZCM0ZUwKXQRjaWueypS5TDG4y6iz9Hs/Vehc8PqdGdpQvqgPXcWww1m5NQl
	3wb3ddNJX6OmuAlIwTzHnRFF/TNbXyYHk8EwdpiDBH4wwiPY+Dw2NhhdQMZGXRLZ2Po20GWFqwD
	uuOvRrgWG9OYrGRfahJ/d090Rg5jRnhC2/KIfI/oEYVsxz1UsSaP//2dQztKkAcBoKl2SHpXgMH
	gwGbOsrfMemMZlHtwHTfsVaSeei8wAWsTxkb2pyLGtlpcQrUKzoLfNRRdkd4dAfNTQJDlFxPKjj
	KzPhgGkmPmYjKQuFfoo1aFeZzqqR5bf9nZtPciFZTyXUBX8+RFz8i14RK2R5I6NBT3p6p4
X-Received: by 2002:a05:7300:114c:10b0:386:b08e:4b7b with SMTP id 5a478bee46e88-38b2785623dmr3916996eec.29.1797993166855;
        Tue, 22 Dec 2026 18:32:46 -0800 (PST)
X-Received: by 2002:a05:7300:114c:10b0:386:b08e:4b7b with SMTP id 5a478bee46e88-38b2785623dmr3916967eec.29.1797993166242;
        Tue, 22 Dec 2026 18:32:46 -0800 (PST)
Received: from [192.168.1.72] (108-202-119-98.lightspeed.frokca.sbcglobal.net. [108.202.119.98])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d0f373596sm705868eec.16.2026.12.22.18.32.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 18:32:45 -0800 (PST)
Message-ID: <36aa40f5-13c9-42dd-b820-c4c8d9dd66b0@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 18:32:44 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 5/6] sched/cache: Account hint faults to the footprint as
 they arrive
To: Chen Yu <yu.c.chen@intel.com>, Peter Zijlstra <peterz@infradead.org>,
        Ingo Molnar <mingo@redhat.com>
Cc: Vincent Guittot <vincent.guittot@linaro.org>,
        K Prateek Nayak <kprateek.nayak@amd.com>,
        Tim Chen <tim.c.chen@linux.intel.com>,
        Juri Lelli <juri.lelli@redhat.com>,
        Dietmar Eggemann <dietmar.eggemann@arm.com>,
        Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>,
        Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>,
        linux-kernel@vger.kernel.org,
        Hang Zhengyang <hang.zhengyang1010@gmail.com>,
        Jemmy Wong <jemmywong512@gmail.com>, Jirka Hladky <jhladky@redhat.com>,
        Phil Auld <pauld@redhat.com>, donet.tom@oss.qualcomm.com
References: <cover.1796981894.git.yu.c.chen@intel.com>
 <6206145bdb532fa2ead200a35f05a065c1b5fd5a.1796981894.git.yu.c.chen@intel.com>
Content-Language: en-US
From: Jithu Joseph <jithu.joseph@oss.qualcomm.com>
In-Reply-To: <6206145bdb532fa2ead200a35f05a065c1b5fd5a.1796981894.git.yu.c.chen@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: q1UJvtOHlJPC-8qQWj4rH4JX51NXu0xe
X-Authority-Analysis: v=2.4 cv=S+NMU4sP c=1 sm=1 tr=0 ts=6b2b32cf cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=HIR1veyihGOKDQ4ymPDRgQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=QyXUC8HyAAAA:8 a=20KFwNOVAAAA:8
 a=Lwe9V7tCTrzgkqsxFdEA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-ORIG-GUID: q1UJvtOHlJPC-8qQWj4rH4JX51NXu0xe
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAwNyBTYWx0ZWRfX0DNW1TsOCwzD
 BROxEmb45DbNFpDdsIOEduhDCyJn6lnNOAYy9Bu9alzJ1e4C64Wai9Uj2Ty0DKadL9z/yNc6Io+
 zUvK98gXLeePJ7SCkh+Hosmz2ySH6UM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAwNyBTYWx0ZWRfX2dOr8L+tDgTc
 lXsfpz8JwzBxTJWbqu8PGZ1JxIEhw5p1KY1WFXzVatp6RdYZpfdpcxQJbISzjFMkW7IvtTqWFhQ
 K2Gtd6hZ30r+OesRmyAPkc6lub4qzF/HmIp03Jp53/jdCiFixtg9DznnpIebe+eE3OvIqcs3FwV
 WLFuZcBLFG72Y6lAX+oSYE9BtRnePtQzDzsdFoW76zGBeqoTR15F2Ee2BzxbiSzl+ZDce/3dtin
 e2aDyAihp4CRo3NTNpdbUr9ssFH1dxY59sPn/ULBgYszJgojMbJMTR1dPG4NqfmtcbmHCGBZVhK
 FUDUf3sJ4LqgRhYiO5g4Zkv1MfLBKSr/DOwpu+U09vQhCP90T/ETvyvpBHNIXWmnQEkSU/mvAdb
 nuuh8w3SMy89Mz0d5u0mmQh3ujjicRmfebt8WsSiQSC9hrsLoAkrpJyyKnq2zD/+wV5YEW3k0Yc
 adhD6rzsdE6VEImzzLw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_01,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0
 suspectscore=0 phishscore=0 clxscore=1015 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230007

Hi Chen Yu,

On 12/11/2026 9:07 AM, Chen Yu wrote:
> From: Tim Chen <tim.c.chen@linux.intel.com>
> 
> Problem Statement:
> Jirka Hladky reported that NAS MG Class D (112 threads) ran 65%
> slower with Cache-Aware-Scheduling on a two-socket Sierra Forest
> system. Jirka has traced the issue to the Cache-Aware-Scheduling
> footprint calculation, which keeps reporting 0 during the test.
> Thus NAS MG is always saturated on one socket, which causes performance
> degradation. The footprint remains 0 because a full VMA list sweep
> takes 30 to 40 seconds for NAS MG, which is longer than the real duration
> of NAS MG. As the footprint of a cache group only changes after a full
> VMA list sweep in task_numa_placement(), the footprint remains 0 for
> NAS MG. In summary, Cache-Aware-Scheduling loses track of the footprint
> between VMA sweeps performed by NUMA balancing.
> 
> Proposal:
> Add a temporary per-task window that saves the NUMA page faults since
> the last VMA list sweep and accumulates all the faults into a matching
> group. task_numa_fault() adds the pages in batches of 512 pages (one THP)
> so as to reduce the frequency of writes to the group's shared footprint.
> After each VMA sweep completes, clear the task's window faults, and
> subtract the task's window from the group window sum.
> 
> The following shows where the footprint comes from, for one task p:
> 
>         task_numa_fault(pages)
>           |                  |
>           v                  v
>       p->batch          p->numa_faults[MEMBUF]
>           | >= 512           | placement
>           v                  v
>      p->contrib         p->total_numa_faults
>           |                  |
>           v                  v
>   grp->footprint_pending  grp->footprint
>          (window W)        (history H)
> 
> At task_numa_placement() p->contrib is taken out of
> footprint_pending, its pages are already in MEMBUF and so in the history.
> 
> What exceed_llc_capacity() uses:
> 
>   grp->footprint (H) ------------------>+
>                                         |--> max() --> footprint
>   H / 2 + grp->footprint_pending (W) -->+
> 
> exceed_llc_capacity() compares max(history, history / 2 + window): the
> history, or its value at the next boundary if no more faults arrive. The
> estimate is the growing window during the first sweep and a flat 2B once
> converged, for B pages touched per sweep. The sum of the two would count
> the current sweep twice and ramp from 2B to 3B within every sweep.
> 

Above you say that the estimate converges to a flat 2B for B pages touched per sweep. Since that value is compared with the LLC as is,
exceed_llc_capacity() starts returning true once the process's actual memory reaches about half of the LLC. 

This contradicts the comment in exceed_llc_capacity() (This comment is not captured in this patch's diff , but it appears where indicated below ):

<snip>
		 * Suppose the L3 size is 32MB. If the
		 * llc_aggr_tolerance is 1:
		 * When the footprint is larger than 32MB, the
		 * process is regarded as exceeding the LLC
		 * capacity ..
</snip>

I could see the 2× in practice on my emulation runs. A 4-thread process repeatedly writing a shared 8/16/24 MiB working set gives a converged grp->footprint of 16.5/35.4/53.2 MiB (2.06–2.22×), and a 48 MiB working set is rejected against a 64 MiB L3 config ("measured on v7.4-rc7 with a tracepoint exposing grp->footprint;)

Is the comment wrong, i.e. is tripping at about half the LLC intended? Or should the converged footprint be scaled down (for example, comparing H/2) so that everything is on the B scale ?

> Fixes: 808915f982c2 ("sched/cache: Avoid cache-aware scheduling for memory-heavy processes")
> Reported-by: Jirka Hladky <jhladky@redhat.com>
> Closes: https://lore.kernel.org/lkml/CAE4VaGAL5FPGUrG76pzf=9pJTaMWa60pbkLv-ZXCFjr5H2JpDg@mail.gmail.com/
> Link: https://lore.kernel.org/lkml/CAE4VaGAZavgRWDf=ukaj_EJvOO52hTpAYKPe1JEtUE3E2q0y0w@mail.gmail.com/
> Signed-off-by: Tim Chen <tim.c.chen@linux.intel.com>
> Co-developed-by: Chen Yu <yu.c.chen@intel.com>
> Signed-off-by: Chen Yu <yu.c.chen@intel.com>
> ---
>  include/linux/sched.h | 15 +++++++--
>  kernel/sched/fair.c   | 77 ++++++++++++++++++++++++++++++++++++++++++-
>  2 files changed, 89 insertions(+), 3 deletions(-)
> 
> diff --git a/include/linux/sched.h b/include/linux/sched.h
> index 9eb466c625f9..674dd7fe2424 100644
> --- a/include/linux/sched.h
> +++ b/include/linux/sched.h
> @@ -838,6 +838,15 @@ struct task_ipi_mask {
>  struct task_ipi_mask { };
>  #endif
>  
> +#ifdef CONFIG_SCHED_CACHE
> +
> +struct sched_cache_window {
> +	unsigned long batch;
> +	unsigned long contrib;
> +};
> +
> +#endif
> +
>  struct task_struct {
>  #ifdef CONFIG_THREAD_INFO_IN_TASK
>  	/*
> @@ -1449,6 +1458,7 @@ struct task_struct {
>  	int				preferred_llc;
>  	/* 1: task was enqueued to its preferred LLC, 0 otherwise */
>  	int				pref_llc_queued;
> +	struct sched_cache_window	footprint_window;
>  #endif
>  
>  	struct rseq_data		rseq;
> @@ -2395,11 +2405,12 @@ struct sched_cache_time {
>  struct sched_cache_group {
>  	struct sched_cache_time __percpu *pcpu_sched;
>  	raw_spinlock_t lock;
> +	int cpu;
>  	unsigned long epoch;
>  	u64 nr_running_avg;
>  	unsigned long next_scan;
> -	atomic_long_t footprint;
> -	int cpu;
> +	atomic_long_t footprint ____cacheline_aligned_in_smp;
> +	atomic_long_t footprint_pending;
>  	refcount_t refcnt;
>  	struct rcu_head rcu;
>  	cpumask_var_t visited_cpus;
> diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> index a62a372bca90..4428420ba608 100644
> --- a/kernel/sched/fair.c
> +++ b/kernel/sched/fair.c
> @@ -1452,12 +1452,41 @@ static bool exceed_llc_capacity(struct sched_cache_group *grp, int cpu)
>  		return true;
>  
>  	if (static_branch_likely(&sched_numa_balancing)) {
> +		/*
> +		 * Where the footprint comes from, for one task p:
> +		 *
> +		 *         task_numa_fault(pages)
> +		 *           |                  |
> +		 *           v                  v
> +		 *       p->batch          p->numa_faults[MEMBUF]
> +		 *           | >= 512           | placement
> +		 *           v                  v
> +		 *      p->contrib         p->total_numa_faults
> +		 *           |                  |
> +		 *           v                  v
> +		 *   grp->footprint_pending  grp->footprint
> +		 *          (window W)        (history H)
> +		 *
> +		 * At placement p->contrib is taken out of
> +		 * footprint_pending, its pages are already in MEMBUF and
> +		 * so in the history.
> +		 *
> +		 * What is compared to the LLC size:
> +		 *
> +		 *   grp->footprint (H) ------------------>+
> +		 *                                         |--> max() --> footprint
> +		 *   H / 2 + grp->footprint_pending (W) -->+
> +		 */
> +		footprint = atomic_long_read(&grp->footprint);
> +		footprint = max((footprint >> 1) +
> +				atomic_long_read(&grp->footprint_pending),
> +				footprint);
> +
>  		/*
>  		 * TBD: RDT exclusive LLC ways reserved should be
>  		 * excluded.
>  		 */
>  		llc = sd->llc_bytes;
> -		footprint = atomic_long_read(&grp->footprint);
>  
>  		/*
>  		 * Scale the LLC size by 256*llc_aggr_tolerance


---> The comment quoted above appears here

Thanks
Jithu


> @@ -1650,6 +1679,7 @@ int mm_init_sched(struct mm_struct *mm,
>  	grp->next_scan = jiffies;
>  	grp->nr_running_avg = 0;
>  	atomic_long_set(&grp->footprint, 0);
> +	atomic_long_set(&grp->footprint_pending, 0);
>  	refcount_set(&grp->refcnt, 1);
>  	/*
>  	 * The update to grp->pcpu_sched should not be reordered
> @@ -1712,6 +1742,10 @@ static void sched_cache_footprint_remove(struct sched_cache_group *grp,
>  		return;
>  
>  	atomic_long_sub(p->total_numa_faults, &grp->footprint);
> +	atomic_long_sub(p->footprint_window.contrib, &grp->footprint_pending);
> +
> +	p->footprint_window.contrib = 0;
> +	p->footprint_window.batch = 0;
>  }
>  #else
>  static void sched_cache_footprint_remove(struct sched_cache_group *grp,
> @@ -1978,6 +2012,36 @@ static void task_tick_cache(struct rq *rq, struct task_struct *p)
>  	}
>  }
>  
> +#define SCHED_CACHE_FOOTPRINT_BATCH	MB_TO_PAGES(2)
> +
> +/*
> + * Accumulate the task's local footprint and submit it to the group
> + * once it reaches the batch threshold.
> + */
> +static void __maybe_unused sched_cache_footprint_batch(struct task_struct *p,
> +						       int pages)
> +{
> +	struct sched_cache_group *grp;
> +
> +	p->footprint_window.batch += pages;
> +
> +	if (p->footprint_window.batch < SCHED_CACHE_FOOTPRINT_BATCH)
> +		return;
> +
> +	guard(rcu)();
> +	grp = rcu_dereference(p->sched_cache_grp);
> +
> +	if (!grp) {
> +		p->footprint_window.batch = 0;
> +		p->footprint_window.contrib = 0;
> +		return;
> +	}
> +
> +	atomic_long_add(p->footprint_window.batch, &grp->footprint_pending);
> +	p->footprint_window.contrib += p->footprint_window.batch;
> +	p->footprint_window.batch = 0;
> +}
> +
>  /*
>   * Update the group's footprint according to the task's contribution.
>   *
> @@ -2002,6 +2066,9 @@ static void __maybe_unused sched_cache_footprint_add(struct task_struct *p,
>  		return;
>  
>  	atomic_long_add(diff_pages, &grp->footprint);
> +	atomic_long_sub(p->footprint_window.contrib, &grp->footprint_pending);
> +	p->footprint_window.contrib = 0;
> +	p->footprint_window.batch = 0;
>  }
>  
>  static inline void update_avg_scale(u64 *avg, u64 sample)
> @@ -2182,6 +2249,7 @@ void init_sched_mm(struct task_struct *p)
>  	 */
>  	p->preferred_llc = -1;
>  	p->pref_llc_queued = 0;
> +	memset(&p->footprint_window, 0, sizeof(p->footprint_window));
>  }
>  
>  #else /* CONFIG_SCHED_CACHE */
> @@ -2207,6 +2275,11 @@ static void pref_llc_running_inc(struct rq *rq, struct task_struct *p) {}
>  
>  static void pref_llc_running_dec(struct rq *rq, struct task_struct *p) {}
>  
> +static void __maybe_unused sched_cache_footprint_batch(struct task_struct *p,
> +						       int pages)
> +{
> +}
> +
>  static void __maybe_unused sched_cache_footprint_add(struct task_struct *p,
>  						     long diff_pages)
>  {
> @@ -4268,6 +4341,8 @@ void task_numa_fault(int last_cpupid, int mem_node, int pages, int flags)
>  	p->numa_faults[task_faults_idx(NUMA_MEMBUF, mem_node, priv)] += pages;
>  	p->numa_faults[task_faults_idx(NUMA_CPUBUF, cpu_node, priv)] += pages;
>  	p->numa_faults_locality[local] += pages;
> +
> +	sched_cache_footprint_batch(p, pages);
>  }
>  
>  static void reset_ptenuma_scan(struct task_struct *p)

