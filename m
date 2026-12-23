Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798064481;
	b=jUB0lY8KoJgH9ARlRvVLQmwTSzuVWfqxhcJAWHZGs7FNuOFNnjaEB9NgnKDEG0lVSgh5
	 fn+L7LOTxFdxMapWCa90C1M2IWdKrxdOR17yUfP1iKx4orTwX00mFpEXiJaP81IKd5tkv
	 dILnWifFz8nlQznqEPDBzC7GyFckO7tVD1p1tiRdE0SfcOf9q8VQym8EgNUUMzvDMvkfx
	 zwWNmuzP52R6caX51UrNZddnJ/UWWxYKV1Euvc/0SNBnyQdWVzER+XU+qHvm5SEV36VZd
	 lVeDzdQS4DEh+HqKY4+ErDTBgvTGJ/YErH972WACJjw6VhOHWGoHbWeLmO7aFilD1Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798064481;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=FbHn7AE8hKDgN7HvAdM+pacEG5EhJllH/lWFZXuHy40=;
	b=Q5gidphLJSny87XWcAcSRHTQBm64RcC3uip4o+B/eRPWP9+u7dgYMMLDYL0RsFc/o7Kl
	 phNkDGSx8cH8bX9yM8RgmSWIDuP6Q4yvgi2odW+SiaewuG0s3DXTg4ITPQQH4HXiPphJT
	 Oit9ltao/XJNskh6yYklCsfU5Ai8AdnSZ/X0FPQXW104N2Jv3WUcxteLESphQdqL1PNRS
	 UpU20KF6Eu+Vxgt0xB/Td/mFdSHrzqUQpYBjJ0FzH+XXnakfZAwNlf5ZA1LhteCZhqZI7
	 nnvx/MHNygN99FD8MQRI4exlGuq+9NQdrXSf9G07PdUj+Pf5wr/EfyhsXnRJ2hybEAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MdHm5hCH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c5FqGjZD;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9342C606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 22:21:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9342C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MdHm5hCH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c5FqGjZD
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNJLOsg2355459
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 22:21:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	FbHn7AE8hKDgN7HvAdM+pacEG5EhJllH/lWFZXuHy40=; b=MdHm5hCHDkh1RRNR
	TPN6ex8iTHjBu0Oqvs80ZZo59NTW2qBj7LBjY1Y9kSm55LS/qh+tCC+pNy/jqNbJ
	LDS5aSMrHQaTTC7F90+6ydl2bHLjbmaQ5YbO175p9eaSieU1QtIEANFUad8mVZXK
	BIA3CtYLvnvemWt8c7e790DAxhDY3O1yIsmQrpuhKcaabhpl1DfMbA2muPMIS0bo
	HSG6Ttjq63/TDpBg5Q+ihMxuVwccX+GmNyv381cvcXIdhQdBfJp/1R0Clevvq/K4
	L3Sj0quEN1IKWijXYJGbJCj+yNrdMiekrIPDvYkYWGqj9bi77v8mJOhw9/wTaMU3
	eP4Izw==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrbcejbvn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 22:21:19 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38d06971444so1692950eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 14:21:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798064478; x=1798669278; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FbHn7AE8hKDgN7HvAdM+pacEG5EhJllH/lWFZXuHy40=;
        b=c5FqGjZDMXtYjeXz2SSnCls9+sMZiO/3/FGHS3QE00m2/a5KxPl5neaTAnzHeXb9ip
         lBwu6anqg5Iq1y0ONwRmZsAjO14E78PqSWEZCFTZGTBJR64Ine+XGf2p/1V6c19NKt17
         qhAAMtBTHg5gEajqjAnHfhN+F1qRwgNFaaDHhV/eplviTCxncRTtxhnHhnlW9lsr/oqB
         1KObsq5/027uZhvXu/z4ZPV2j03JtGhaem1y1VJ7XqR7r70EMxgF+ncBRqovbXo8AEja
         Sdp56NVAJqdz+v2qoL8BmDmS2A7E3HMKpCP7kjpgPqSR29q0H4q3r58UbUw40VJgw0xt
         +a1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798064478; x=1798669278;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FbHn7AE8hKDgN7HvAdM+pacEG5EhJllH/lWFZXuHy40=;
        b=jp/AjoNH4P5qoaNk1Hr1s/eZxSuty4YOVkitN1oSbjv07W+yTuOMYifPcBAs+z+Dj8
         Xf2xtlGtDHd51kov8W+IF6M+8ovNOYGpdZzjAuahljniJ/Oop254D2xGLcbbMNrV5tre
         OjJY5xbzhBZP7z0kL7Viv5mnG4agn5TSkC2nBHQw1eEtKLZ0hUMEBVVGY6m/mYlYfhjo
         gaEwqQ3QFLICO+R7Xg3XkoD49fuVStXh3V+i2DM0ORqVz9o5A/XPS6oBlzqkcSCMGoMA
         8NbhRSxHgkO9Tw8dAMGdY2XqTjO8Hrjo8GorI8/Gfi8ZflLDmiTdTID+kelnAp+ylh2h
         P2IQ==
X-Forwarded-Encrypted: i=1; AL+hErHf6CI/LErPlzhxFXYAul8xMUqJWZdzcTC91oyWgEGIaZkS/UDYQIxHgBT7xI1CDzz/Yz158tOCA79zBxg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFMKhXxmN/8kGoYRPfBHQDdYymRqPRdCnhu9AFHzPTH0aexgFjF
	FsIv2cbsjn+c+rnHdr5ulFEG1+af1mUHYZFeUD3mEGGdBprxN3xLxrcGhN0JCGVo5hH2xUzX582
	ILw8ZeMY+rx8p6gt3aSMIwAo8clFpn35djdCgZqv44lOashzt8wHn0gDDc4wBLySD77A=
X-Gm-Gg: AZFdTZfgfMeeS9bkcKra6GEbsdcCdD3sWMmLifT3hkF4WseJnZBEY/2hiasBYfwOd2i
	7Tlta+SMAPFhta3I/klmPSGE6EM0l71KMrSEeQ84CK+BJmrTjpHxV0LrolGLVd27cXLvU8bWnDA
	5Fl/wAaWqqf8o6t2Om7jsojgRy026Lp/VTQZHY+eJOxaRcnZqNWyS78esfV2/aLV51i2cXi1t88
	P6KCLNhhLEVc0NJWMoz4sjSzaA3v6Lg+cu6E64GDmOcUPcap8Idvtt7PnJUhAWqty2C2iyWEuvj
	nbmTnft70fet+B1ebMRjkeRs8jwm4lK79S7v+hX1WdgmRDy46Mx7apPdskTB6ugn1yVIpUrwea6
	wRBBBhgo+aq5kag0PxpidgMEUe+wD1uniOP9aYEuKEILHYhyldvlU9CWjtzheaGalPa69Qd7k4o
	wkH4m22U7aJgDmMBGRCiHDTkwy98ygVzObkSkwYA10Abdn+MpEoVzPW1xh6pWozeIZRRxI
X-Received: by 2002:a05:7300:72c3:b0:38a:b324:3aa8 with SMTP id 5a478bee46e88-38b27839c19mr9041945eec.11.1798064477777;
        Wed, 23 Dec 2026 14:21:17 -0800 (PST)
X-Received: by 2002:a05:7300:72c3:b0:38a:b324:3aa8 with SMTP id 5a478bee46e88-38b27839c19mr9041913eec.11.1798064477166;
        Wed, 23 Dec 2026 14:21:17 -0800 (PST)
Received: from [192.168.1.72] (108-202-119-98.lightspeed.frokca.sbcglobal.net. [108.202.119.98])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d047cd103sm14841874eec.0.2026.12.23.14.21.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 14:21:16 -0800 (PST)
Message-ID: <dbb5d2a4-280a-4c77-9dfc-317537e3cada@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 14:21:15 -0800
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
To: Chen Yu <yu.c.chen@intel.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
        Vincent Guittot <vincent.guittot@linaro.org>,
        K Prateek Nayak <kprateek.nayak@amd.com>,
        Tim Chen <tim.c.chen@linux.intel.com>,
        Juri Lelli <juri.lelli@redhat.com>,
        Dietmar Eggemann <dietmar.eggemann@arm.com>,
        Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>,
        Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>,
        linux-kernel@vger.kernel.org,
        Hang Zhengyang <hang.zhengyang1010@gmail.com>,
        Jemmy Wong <jemmywong512@gmail.com>, Jirka Hladky <jhladky@redhat.com>,
        Phil Auld <pauld@redhat.com>, donet.tom@oss.qualcomm.com,
        punita@qti.qualcomm.com, Jithu Joseph <jithu.joseph@oss.qualcomm.com>
References: <cover.1796981894.git.yu.c.chen@intel.com>
 <6206145bdb532fa2ead200a35f05a065c1b5fd5a.1796981894.git.yu.c.chen@intel.com>
 <36aa40f5-13c9-42dd-b820-c4c8d9dd66b0@oss.qualcomm.com>
 <ayuNjMwvL1Ycn4en@chenyu-dev>
Content-Language: en-US
From: Jithu Joseph <jithu.joseph@oss.qualcomm.com>
In-Reply-To: <ayuNjMwvL1Ycn4en@chenyu-dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=Jb0pPkKV c=1 sm=1 tr=0 ts=6b2c495f cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=HIR1veyihGOKDQ4ymPDRgQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=QyXUC8HyAAAA:8 a=sl_ob29NH_Zqb8HqQn4A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-ORIG-GUID: 3dTUJ7V0cjLtT1uCiS0mV6lH5AMtuYGI
X-Proofpoint-GUID: 3dTUJ7V0cjLtT1uCiS0mV6lH5AMtuYGI
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA4NyBTYWx0ZWRfX9bCB5uY8suLZ
 Kq5TIhzt9/BFRLLaEHxp89mYK2DNajQSw/eOQikR4ysW3DC8mUu75Leo76vfE4ADbywnTBr0twY
 Faby7Bs79nhbB45JogJtOF0qKszZL/U=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA4NyBTYWx0ZWRfXxFlL9wI2RRKg
 CLeq/k3uwVAt2coYnQddrO9xlsLtotAvK7xQPdsyPSO2N/E4KhNF1m591oCFphRLmFf18one75b
 oI3V4LzGxYnyXYRNwc6cqKXibvwjnwMuwFaKLRBlh23s4a/EWsM7L7RaIPMDVfsVaNJtwYnV3nc
 4skSwaDsb+8H8cHDFNS1K1AiDx2KoQ/yHiAxOkb0y9HtqZJs0fWxv7Zr6ZouEeXMPl47xYskoT7
 akPK80Pu/Rge9tYSfYBRtKKsWlwrFlyjc6i3LI5CkN+M5PIwGL0gK9ThRF2fEVdfG953ddB6oBO
 DHwx0Re9w2AE+OU8NDw5j46nqFOrwzmVLpUu1lzTB+xZQoaNJt8gbLsTvrOAh8rsFH17S8wl9kP
 S/q6cUra5ymqAp8hhgBGbWa2f5niguX5/tYS8BzA4vL23U4d/EIpnQsz+oadQD2Wbrp2TR7KGMi
 ZEVKcGKlgkvPB0VKioQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_06,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 phishscore=0 spamscore=0 priorityscore=1501
 suspectscore=0 bulkscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230087

Hi Chen Yu,

On 12/23/2026 12:59 AM, Chen Yu wrote:
> Hi Jithu,
> 
> On Tue, Dec 22, 2026 at 06:32:44PM -0800, Jithu Joseph wrote:
>> Hi Chen Yu,
>>
>> On 12/11/2026 9:07 AM, Chen Yu wrote:
>>> From: Tim Chen <tim.c.chen@linux.intel.com>
>>>
>>> Problem Statement:
>>> Jirka Hladky reported that NAS MG Class D (112 threads) ran 65%
>>> slower with Cache-Aware-Scheduling on a two-socket Sierra Forest
>>> system. Jirka has traced the issue to the Cache-Aware-Scheduling
>>> footprint calculation, which keeps reporting 0 during the test.
>>> Thus NAS MG is always saturated on one socket, which causes performance
>>> degradation. The footprint remains 0 because a full VMA list sweep
>>> takes 30 to 40 seconds for NAS MG, which is longer than the real duration
>>> of NAS MG. As the footprint of a cache group only changes after a full
>>> VMA list sweep in task_numa_placement(), the footprint remains 0 for
>>> NAS MG. In summary, Cache-Aware-Scheduling loses track of the footprint
>>> between VMA sweeps performed by NUMA balancing.
>>>
>>> Proposal:
>>> Add a temporary per-task window that saves the NUMA page faults since
>>> the last VMA list sweep and accumulates all the faults into a matching
>>> group. task_numa_fault() adds the pages in batches of 512 pages (one THP)
>>> so as to reduce the frequency of writes to the group's shared footprint.
>>> After each VMA sweep completes, clear the task's window faults, and
>>> subtract the task's window from the group window sum.
>>>
>>> The following shows where the footprint comes from, for one task p:
>>>
>>>         task_numa_fault(pages)
>>>           |                  |
>>>           v                  v
>>>       p->batch          p->numa_faults[MEMBUF]
>>>           | >= 512           | placement
>>>           v                  v
>>>      p->contrib         p->total_numa_faults
>>>           |                  |
>>>           v                  v
>>>   grp->footprint_pending  grp->footprint
>>>          (window W)        (history H)
>>>
>>> At task_numa_placement() p->contrib is taken out of
>>> footprint_pending, its pages are already in MEMBUF and so in the history.
>>>
>>> What exceed_llc_capacity() uses:
>>>
>>>   grp->footprint (H) ------------------>+
>>>                                         |--> max() --> footprint
>>>   H / 2 + grp->footprint_pending (W) -->+
>>>
>>> exceed_llc_capacity() compares max(history, history / 2 + window): the
>>> history, or its value at the next boundary if no more faults arrive. The
>>> estimate is the growing window during the first sweep and a flat 2B once
>>> converged, for B pages touched per sweep. The sum of the two would count
>>> the current sweep twice and ramp from 2B to 3B within every sweep.
>>>
>>
>> Above you say that the estimate converges to a flat 2B for B pages touched per sweep. Since that value is compared with the LLC as is,
>> exceed_llc_capacity() starts returning true once the process's actual memory reaches about half of the LLC. 
>>
>> This contradicts the comment in exceed_llc_capacity() (This comment is not captured in this patch's diff , but it appears where indicated below ):
>>
>> <snip>
>> 		 * Suppose the L3 size is 32MB. If the
>> 		 * llc_aggr_tolerance is 1:
>> 		 * When the footprint is larger than 32MB, the
>> 		 * process is regarded as exceeding the LLC
>> 		 * capacity ..
>> </snip>
>>
>> I could see the 2× in practice on my emulation runs. A 4-thread process repeatedly
>> writing a shared 8/16/24 MiB working set gives a converged grp->footprint of
>> 16.5/35.4/53.2 MiB (2.06–2.22×), and a 48 MiB working set is rejected against a
>> 64 MiB L3 config ("measured on v7.4-rc7 with a tracepoint exposing grp->footprint;)
>>
>> Is the comment wrong, i.e. is tripping at about half the LLC intended? Or should the
>> converged footprint be scaled down (for example, comparing H/2) so that everything is
>> on the B scale ?
>>
> 
> Thanks very much for taking a look and for the test. This 2x factor was to align
> with/monitor the NUMA balancing's p->total_numa_faults calculation. It is not a
> standard EWMA:
> 
> diff = p->numa_faults[membuf_idx] - p->numa_faults[mem_idx] / 2;
> p->total_numa_faults += diff;
> 
> which is:
> 
> new = old/2 + buf
> 
> So the converged value is 2 times the real faults. For NUMA balancing, that is not
> a problem, because the values are compared with each other using faults. For
> cache-aware scheduling, this might overestimate the footprint, as you said. Either
> we can adjust it via:
> 
> return ((llc * 2 * (u64)scale) < (footprint * PAGE_SIZE))
> 

Thanks for sharing your thoughts and improving CAS 

I think not tripping the footprint gate till it reaches LLC is the more sane approach

I gave this some thought and looked at numbers I captured earlier while studying the benefit of packing a process's threads into one cluster on a multi-LLC Qcom system
(Snapdragon X2 Elite, single node; for this test two 6-core clusters with a 16 MiB L2 each as the LLC, the third, lower-capacity cluster offline). 4 threads of one process pointer-chase one shared buffer, either all pinned to one cluster
("packed") or split 2 + 2 across the clusters by the default scheduler ("split"), mean of multiple runs:

buffer     buffer/LLC    throughput, packed vs split
2-8 MiB    <= 1/2        no consistent gain
12 MiB     3/4           +34%
16 MiB     1x            +59%
24 MiB     1.5x          +11%
(This measures placement by pinning, not CAS's decision; the footprint gate is not active on this single-node system.)

So a footprint gate that trips at about half the LLC rejects exactly the range where aggregation pays off most. (granted this is a toy benchmark , but the benefits might be more generally applicable)

So I'd go along the lines of this first option. One detail: the first-sweep window and the RSS floor (5/6, 6/6) are already on the B scale, so I'd apply the factor to the history only rather
than doubling the LLC for all three. Otherwise a young process could reach 2x the LLC before being rejected. For example something like:

footprint = max3(atomic_long_read(&grp->footprint) / 2,
                  atomic_long_read(&grp->footprint_pending),
                  READ_ONCE(grp->rss));

return ((llc * (u64)scale) < (footprint * PAGE_SIZE));
where grp->rss is 6/6's early floor and drops to 0 after the second sweep. That gives about B at any age: the window and RSS early on, the halved history once converged.


> or we can adjust the comment to keep the conservative aggregation and let the scale

every value above the default (tol >= 2) puts the footprint limit at 257x the LLC or more, which effectively disables it. So I think keeping the default sane is very important. Sizing it to LLC  also seems to have been the intention, given the comment in
exceed_llc_capacity() and the "footprint limit = LLC size" row in Tim's documentation patch.

> take effect - I would prefer the latter, considering the risk of overaggregation for
> memory-intensive workloads. Please let me know if it is OK for me to add a patch
> with your authorship for this comment fix.
> 
> thanks,
> Chenyu

(side note -  I would be away till end of year, so my responses would be delayed)

Thanks
Jithu
