Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797458076;
	b=xVdcWhRnM5uSCOSIfdz+2qkB6OEDGzuqBw8Xtk1MO+7Zgr9jVYnpKSMBM1H6uQ4Bxawj
	 Moy7BJhcCnZCRt30jg6N4C2ZKh/+kyn0kiv+bwgzw0UxXvp4HP+/pncg2b42KfzSNdSFW
	 IIhICKFved9UttX+ItcoE7DXRKnj3PUtdBB3TspyNVA3EaFbPrrp+ajAIOM8RIpIycgRH
	 Et0YUzsySQEbEZ8JDMgXQ42QqeO4IXblUah7xE1LtwIoinvCoQG0iOsQYIhrGoSeM/MgH
	 XDTb7kWiuED1KAAQKcz1419mZB8qaTqTh4T01hKe5izRJw60XclxZ9FN718LBI+fa/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797458076;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=UOy/1/V6cH8VfzCAm7UEqCQEM9pz68Unu+b8BlOGP2U=;
	b=VxC2ZOrlQwUsxbExTjhStKZDnHya2heN/4WIkkKks2J13CUi3T93inZy6T1aPg/taDPU
	 GsflQ4stoFTV+z5BDMUnY0ZESu6rr4C6vYWwgwXDBIe/3W+RmRzXRJkKCodLjN0vuyEZM
	 fUvXFtJ/t/AHKbRd8/DgxDsJLOsP/IMAzNn6/D3YqtlekJ/Y480f/jPFf+xXw95BdolYQ
	 hr0YupTg/Kdg9NRF7P1FHwM7NHu8wh6Sb/ySC6XtzSIYmg7E2rp/WXdjsTGnBHVo7lyOs
	 ftC803O04Z3aORnMw267IA8NuUuQOlo2J74DMcWNSjn4KdDyG0RbPaZ6qaPMP7Kw0LQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=POosl+cu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bjfwqgC5;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE8D7606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 21:54:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE8D7606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=POosl+cu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bjfwqgC5
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6lvY2597002
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 21:54:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UOy/1/V6cH8VfzCAm7UEqCQEM9pz68Unu+b8BlOGP2U=; b=POosl+curLsuSwGn
	FDAXc3gJ8dP0udq51gOGNtWa4qT4UkJq/4WjMS3cL1TcbU7592PMSXCNGLmv30+2
	8rPGNsIMfVdQZD4ubHXNeirhU/T7lD3Ro9JQdPkexcHWzJGDbtncdlDX6SJ/krPv
	EA37pvYwTggzSdLUIvaHdYc5gzC954VjwJSd7FqH3rqoYkO7geBSydSc3fAkpUAP
	jq4CxwUlRMiM2eIUlQZtczJz0cGHkTszdLx0V2Fg2DqNBFPJUbeBtq9sZCg0hpqq
	iDnApJFoIhfQGIbjRSMdtJX2yDRLf4xRJzOLl0ZQPOlXN2vj4RyrfXcsArLI8JIv
	nsG4cg==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkse72nge-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 21:54:34 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-923d5f78210so49081476d6.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:54:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797458074; x=1798062874; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UOy/1/V6cH8VfzCAm7UEqCQEM9pz68Unu+b8BlOGP2U=;
        b=bjfwqgC5k6P7B2+2+QddP+rb6z+PutAbmU9NwHHwhEfVY26GHkqRzFhOFP8CZxOwxJ
         Q8P6YkFgc+Tni55k0drPxNNVuNJwNcX+jA+Jz6BNoMLCk/2BFFhKR8vjraa9D6YK7due
         TPz68ZqaT7aw/P7kIdQ72UAtST23QSatG2d3SmmUSkcbHR1vMGbnNyPjmkG7y3Ne7Cyf
         BQ4vVCKsmrNQulwFUPwKQ0l5H54FvsVyki02csBOUrDST1Pi18t3vTE+T20lkyKkqqUY
         L6QuPRBgyhZ76JhpCWvUtsLM52faNCCuUZHONvghkYa0VU7mbE/R5monKgj1QeCU/ksy
         dreg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797458074; x=1798062874;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=UOy/1/V6cH8VfzCAm7UEqCQEM9pz68Unu+b8BlOGP2U=;
        b=f3a7Mia5OjJ7C7a6jOQBW9sLLMyOLJ43vnA+357jGKT3dB7MijJ4hvnMKL6BF5k6sA
         8Iax48uTDsTCFULaOKIoP9vjPqnXaiqFkRTDuYe64GWaVNH1qume7vYN7wli0yl5xYiZ
         NeBLaf2jd6EHwAaQSJPZMkpkUUgHRj/P1KeuQTcanOra2mw2JCbC+5QppUQ04t7u7/6S
         2LeI8fNr3TsFp7IIFJ2fKpqGxA/hYu+Zht0FJXD8zHsU+abrpUddzQBprt9pJnR7iUHZ
         xgexwUa34Gq2Ge+kI+qJR7KSUa6G+PsxtN719kYN16p05P+6sEvk42rA2UMHGfpXFXJA
         k8vA==
X-Forwarded-Encrypted: i=1; AL+hErGAToBmlZFnaZPURGBh9av80h3yo/8VP90F+MK++7y/y3Im2NMVlNkK7kx8N2N8SW9WkDqxf5xxOXmslZI=@vger.kernel.org
X-Gm-Message-State: AB4q+uG75e18nCdX2Tpln/txTbefkxIR2PXPPHop3zlVEIDQEhuHOi9n
	TGGjbaywAnmu/i0ZrL9QGTW8Nh00RX4pzssaSZp32xscLFFH6Wc7rHx06Eqxrir29ky3Z1dV/35
	GO0eP0DY1ggbXbBO6GGCFWII9JKiHEGR61ydgE4111Vg/rb0MGzXbLkxfmtbiIT8dGgc=
X-Gm-Gg: AZFdTZfGebhHCjFLPdaTl3nJ63jCkzJMvpNVH59HrajuKs/nlVKVf07UQiDLYhZxU8G
	mH/QULz82b4/s9CWRodDebxK7tLo+rnmgYrvJS3E8PVtirFZS8PvcNRt0ddL1Hi6WnY1bD/rpKN
	DiTIa5mTqOKKJ062Xqn1SwR35mmldaoKvvkrbbjw+pfC/7rgMuRzD54Z8VFLnrPSxqsBgzn0uoF
	d//4B/vVs1EgNFIJM+8eCWbZPexW0HS6+x6xqNpK7eF7tdIt+tTRkf07lPypEWVcxtiltCt1rZq
	ZOyFFOWn5F4237WYQXqyzAErAHqmz56Y7JHG+Lt83mts0M8sxDpCXXHUbserq8KKWJzfdh1losf
	Ud7CxCfn5JB2ascHPt+mO/7X90Yhc7/3/DBQSqGEEYONxUMISQa3cHyCTqS6ssE16eWLuE0oih0
	iw1tXkq5t8eEjRr04+Vs7Ce3coydz1o6mZqV5MFayopIIZfd2hj3wSXNZSdsy94aYoQemL0vAQ5
	C9sCa8=
X-Received: by 2002:a05:622a:346:b0:560:2734:70ba with SMTP id d75a77b69052e-5603fe3a1e1mr60240921cf.24.1797458073414;
        Wed, 16 Dec 2026 13:54:33 -0800 (PST)
X-Received: by 2002:a05:622a:346:b0:560:2734:70ba with SMTP id d75a77b69052e-5603fe3a1e1mr60240581cf.24.1797458072912;
        Wed, 16 Dec 2026 13:54:32 -0800 (PST)
Received: from tern (2a01cb0807de0d00b3e43f06996e032e.ipv6.abo.wanadoo.fr. [2a01:cb08:7de:d00:b3e4:3f06:996e:32e])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8977c8d4sm225150895e9.4.2026.12.16.13.54.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 13:54:32 -0800 (PST)
Date: Wed, 16 Dec 2026 22:54:30 +0100
From: =?utf-8?B?TG/Dr2M=?= Minier <loic.minier@oss.qualcomm.com>
To: Pierre Fur <piero.fur@gmail.com>
Cc: srini@kernel.org, ekansh.gupta@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-kernel@vger.kernel.org, regressions@lists.linux.dev
Subject: Re: [BUG] misc: fastrpc: use-after-free of compute-cb struct device
 in dma_buf attachments and buffers across fastrpc_rpmsg_remove()
Message-ID: <ayMIlmrIwHJdMIxK@tern>
References: <CAEKsbxKYQzZNjzYvpCptTtgz7=+hxA0sQJU5tU06=ivTCLTo+g@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAEKsbxKYQzZNjzYvpCptTtgz7=+hxA0sQJU5tU06=ivTCLTo+g@mail.gmail.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4NyBTYWx0ZWRfXyLfYwSq6ZJAz
 lfSR+g+5yZRcn9fw8N8NzyU4RXH+nmMHrV8N06WldU7hRH+RIuZt9ACx+mWjXEWNO37TnHLp/wU
 J16Ws6bbo/IcGkU9bgwHI5LozpQRADE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4NyBTYWx0ZWRfXxvNYCAYWlstX
 y3Mz82uv4SZqDLWleEpTTc4lL98QWsTlfR1OKbd5eqHzsfw8fmDo1HSrX8jx9udTzbDHCf+6nCe
 iwTy9sVE9WmxxGbQFiLWFlb4bRKi4ScAOeVuIgHatYwPr1u3x3kacVQebxREDzxTEDootTH9wAf
 NjzwM+Ev8UHzl+whpc4u1YjZpae1bWRyGnJZtpIj4FMhh2nUffq78HENRghIUdfJZZ2bSXiI6Jw
 B8yCGRPKDKeW7TUaXyF6m8MqzlouFIbkVeHQ8PZqjlMGNhk3NH55E4qD4hfenPqwrHlhVs5Qrid
 HHEDJuSBiSDxkMr/zEgQ9qbd9RMCIYT7zbGQuPNBKR9/GX62PuDz1pfWpI+xKwOuEQjCVZiyJhf
 cPnBUthLtoVPA0QyOiytrbIyy8xIfIv4bUSu/mjVY/pCihIRWmhvw8I6bLyGNc+O6b9ePXaY2WS
 9E1pxT+EIEUPoWPOarQ==
X-Authority-Analysis: v=2.4 cv=aognmiZV c=1 sm=1 tr=0 ts=6b23089a cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=cDO-VHO7k4PpLMbyTd0A:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-ORIG-GUID: Rh2-KSzgjclZFWiWwyuFjiy0Dt6yMO8F
X-Proofpoint-GUID: Rh2-KSzgjclZFWiWwyuFjiy0Dt6yMO8F
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 phishscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 impostorscore=0 malwarescore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160087

Hi Pierre,

On Tue, Dec 15, 2026 at 06:28:15PM -0600, Pierre Fur wrote:
> Hi Srinivas, Ekansh, Loïc,
> 1. STILL UNFIXED in mainline (torvalds/linux HEAD d2aa638ce218) and
>    linux-next: fastrpc_rpmsg_remove() destroys all compute-cb platform
>    devices via of_platform_depopulate(&rpdev->dev) (or
>    fastrpc_cb_devices_destroy() -> of_platform_device_destroy() in
>    linux-next) while surviving struct fastrpc_user instances, their
>    dma_buf attachments (fl->maps), coherent allocations (fl->init_mem,
>    fl->mmaps, ctx->buf), pending ctx->put_work workers, and exported
>    dma_bufs (FASTRPC_IOCTL_ALLOC_DMA_BUFF) still hold unreferenced raw
>    pointers to &pdev->dev (sess->dev).

Thanks for the detailed report. Shawn's "misc: fastrpc: Keep compute-cb
devices across channel removal" fixes this: the compute-cb devices are
now kept for as long as the module is loaded, so buffers and
attachments released after a restart still have their device and IOMMU
domain:

  https://lore.kernel.org/all/20261213144138.99522-1-shengchao.guo@oss.qualcomm.com/

It needs c3902eece111 and d344069044e1 from linux-next.

>    Note: This may also relate directly to the active v7.4-rc7 regression
>    tracked against 5cb8f2410bee [...]

It does: that's the other half of it. Even with the compute-cb devices
kept, the channel is removed before the remote processor is powered
off, so the buffers of the invocations in flight were freed and
unmapped while the DSP could still access them. On a Glymur CRD this
made ADSP recovery fail with SMMU faults and a NoC error. I just posted
a series that releases them, and the Audio PD remote heap, only once
the remote processor is down:

  https://lore.kernel.org/all/20261216-b4-fastrpc-ssr-defer-v1-0-f8c02fdbc0e1@oss.qualcomm.com/

> 2. FIXED in mainline v7.4-rc7 (not yet in linux-7.3.y): [...]
>    leak ctx -> fl -> fl->maps permanently.

Note that 5cb8f2410bee and 28b1f55cba43, which fix that leak, are
tagged for stable; without the two fixes above, they turn the leak into
the use-after-free you describe (and into the failed recoveries I saw),
so a 7.3.y backport needs all of them.

I tested on the ADSP of a Glymur CRD only. If you can, it would be very
helpful to test the CDSP stop/start scenario from your report on your
OmniBook, with Shawn's v2 and my series on top of next-20261215 (which
also has e1fc47d7e665, "iommu/arm-smmu: Work around Qualcomm SMMU-500
TLBIVAL granule issue", which I needed for FastRPC to work at all on
recent trees). A Tested-by on either series would help get them
merged.

Thanks,
- Loïc
