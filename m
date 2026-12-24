Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798095125;
	b=yuCkNRe8lz2Dax81xcIvMMNOZ0O0cmfakwMAUlPIs5R/kHrTJI0XYRifQIhyquh0MOfG
	 5SrDuIlHSW7ru5F1ovwjZmIY2g/Bktcyz6dAcxXY1/HrigcaPMMT+dxrIPYAP3XgstHzj
	 yAvJF76kWvGXfZU4cPRs48/adOOYEbCHDZ+rjjQDlL0j67SpdnnPQvj+fd+DmXArrshC+
	 IPMLXfkjZNUxw/GgbZb7QALwJgXObmJPM82hPcSmApyFv3/Sf7gQVbdglSU9jSMkEXJJ7
	 4C3RpU73rVTigtSzoZM6JI1+eDLLbUfBy0uzQAIyiYDtWM2Qj4+0hG6Z+viZ8R7q8Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798095125;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=0hlcTTRVTiLjht+tkS1BYk9zgkbh6lqo//NzF04RLMU=;
	b=hjQDI4s0xvi8EWzVsB64aVrtm4nKrSMjJbz0uNZ357F23U6j7pV3q9uaju9Nhh/sQGps
	 Fh4aHd7OLS5rQwVJFSNOMrQesqRHVzdMIyMz5dDgf1XLjuiNNH5yQYP07rQx7fANG8Wns
	 +PvF6XmPyA2YbOPfY6CEUuBuD6V84wkj4SfbPixVfQHVsSbCnkKRegvK8k4ypJCGfDgit
	 MfOLaYNvidP0ltskCIVHUQScMJpLRjveHcMJ0ehWhFv9nLxXF2s9K9NUEOSMHVGbX/FM8
	 6o4vGWlZCDf8iqeiU+YA9Rf0LFuRAE++w/SGLxYkpTNQmvVeLnY//7S9hh74U5dSwlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Z4BNsHvE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NLSVh9uw;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 805E1606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 06:52:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 805E1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Z4BNsHvE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NLSVh9uw
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5Scho742530
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 06:52:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0hlcTTRVTiLjht+tkS1BYk9zgkbh6lqo//NzF04RLMU=; b=Z4BNsHvEjCpFkMnL
	i6UsqG04oEfZaPm6JtCVA3PXPqmuEXOBgR0ESuc8D0jXgQD5siZTPjelleKzqNqA
	XJDZwWY4x6omdf99pyIaHl4LfyjmKU1XPB0kwv+zoZrltAk9V0ypJbusl5Z4P12r
	289HPIuBXF5kuxKjMUXIPrXED19iZtqm2Bg9Io7RRDkBNqCt+kxuGWaQbydgte4x
	mInqnB9GkDqBi+5g7W17zHcXP54eXVAhZK202aUDNNGlj0yu0hdxxDCJddxhoiZS
	HaaFT4YBcTwBPIJEBPODLuitMsbb5D76PhSKqGQETIYfFn12Rmo4+GW7ZlfhGhE3
	9a8K1g==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrfxnjhq7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 06:52:04 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cd5ca3840c5so3041902a12.2
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 22:52:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798095124; x=1798699924; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0hlcTTRVTiLjht+tkS1BYk9zgkbh6lqo//NzF04RLMU=;
        b=NLSVh9uw4urYkBWaPCjMBcNFdaJI1iLEcR77nR4Bi7XqqLFDQ5hgh12pkRT4oMcbkg
         xdLdtvfk44lr8Qn6o9o/IJwjoRYUZSMKIOdtlUUFtlbhFLmamJV3RnGxW7fvdHYrIcXD
         H9bRMsoX2d/8FXRn9I9weqgYiWlZOBvZh4wzLGxLt3w7XLbV6miJk5ldGqJ/nruTiLZV
         ydsQeyV+kq5YvDYeNqAPri3FL0tQgy2Fqe7W/8mcQBNOG/2vmL2ETJDhfyf3TbcSa7oJ
         64u7OOUbyPS0OPb3td1C01gFvcIyZfNnRQex5dvbkyzfOXmFl1GziS7izKua81bmdiXr
         fvkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798095124; x=1798699924;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0hlcTTRVTiLjht+tkS1BYk9zgkbh6lqo//NzF04RLMU=;
        b=VR9kbpqK9hLdbuGJOOqB4OOaVb0G3yeRD4mhNZfoEcEJvYfE4NCSkXC2uDWd78PUkk
         gCXGmmJlUexp/6NT+frdt3XxhT83l9qL9AlwWNFPHu+7zcymX6N1/5wwG6MXdOjwsrkV
         Qky/ZSSPg/gyphE7cWBobg+1criYsOVbaJ647DNNpEYUsrwOia0JLXBTzkj8Lxtyulnz
         nyCEKAwJ21kbgfYaXhmtfAsOaldRJyvdy+euCNE3wqCmNWvXeF0rmQUYlSeEqX83/fKE
         p6iXHE54r5872CGLjXqWcszpBHl3Mu+788SciDSXdDcO+nZXexq2xMx6R2bk5osaVSRo
         8jvA==
X-Forwarded-Encrypted: i=1; AL+hErESB5U7ZjB4YF9MyVthe7+7LDZld3aG68P/jwkIXIZ9pbVKYL+xC8V+eD4ELVyppGU+kocRS+GIdnGF67g=@vger.kernel.org
X-Gm-Message-State: AB4q+uGLyfp0phGkk/LYYbrejdtZ869Sh5Tng46HRsz1HsOS2Y0I2T0X
	V5y/rlyBRPUNLxWz4BII6o3VI4M7iUb0M84r5crtFNl8hdDIZQbqzo8CLc1j/9ShdBBX8l2AH6u
	szjWWNwxnVzx5I29xebG6i6QbycEHLAzoeL438d39gFwnUmgHtz73Ts/b39ckUzUaKQ==
X-Gm-Gg: AZFdTZfJHxp+5wUauykYjNKno/i9UG8HT/mM+dLSzZkvV9ydblE6qC72ewIAPgD5tCm
	EwwsBHIizK5uVArMfn5Iwvf6YkjdlyyAAPvfcvZjmdDwJZCOht1CCfo4fMbyuhblb98+ZNl8HeU
	kjwXu/jWy1Jzicre0OZcBYlHbKJi1w5y1tGHM055XjX2qQfqTFlK/c/C/HcFWTBO0Ow3723D67K
	n7R4Qo0vii88isPS6Ogog08jlXJ8B0UhKOMhnfT7dr4tLC+qOq8fDLMFCZAJx+ChDxw7l+Hn1jG
	l9KacGIFiTYVbMTf6VTcfg7M50HZPvd0LXOLaR4OmBKme2+ybA9XKi/ESKpLEfc34CUZshfoEAC
	Z59l/efyDpGrvSGrQOfxyvwYMHAL8G5SG8LjvfF693YPdBO6FxUOC7SwZOL5qQGC0y8201fg2pN
	cY6RAxFs2tsRUJRbrJcg==
X-Received: by 2002:a05:6a20:258e:b0:426:56f3:924 with SMTP id adf61e73a8af0-430df0dc6bemr6840628637.16.1798095123599;
        Wed, 23 Dec 2026 22:52:03 -0800 (PST)
X-Received: by 2002:a05:6a20:258e:b0:426:56f3:924 with SMTP id adf61e73a8af0-430df0dc6bemr6840602637.16.1798095123055;
        Wed, 23 Dec 2026 22:52:03 -0800 (PST)
Received: from [192.168.1.86] ([206.83.119.138])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce457d9a571sm2769527a12.24.2026.12.23.22.52.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 22:52:02 -0800 (PST)
Message-ID: <09f650ef-31de-4e02-abeb-67216f6cfcae@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 17:51:58 +1100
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
Subject: Re: [PATCH RFC] tee: qcomtee: Allow shared memory above
 MAX_PAGE_ORDER
To: andreilucianbogza@gmail.com, Jens Wiklander <jenswi@kernel.org>,
        Sumit Garg <sumit.garg@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, op-tee@lists.trustedfirmware.org,
        linux-kernel@vger.kernel.org
References: <20261222-fix-qcomtee-contig-v1-1-9714b986324d@gmail.com>
Content-Language: en-US
From: Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>
In-Reply-To: <20261222-fix-qcomtee-contig-v1-1-9714b986324d@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: nsaUYwRfNeXTR38E7buTdAVoqgpihgyt
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyNyBTYWx0ZWRfX5OIizMwE9eXm
 xc8DpscqrCf2wsNirvs7gTcilqW+ui72UHNta33fB/2z9/0U9R48rgFFlS6SQR0njNqAWXYdInC
 Kr4kkwfDVq6b4UN+qpBRer74rVXh9JDFPk3RgVBbQUPe3lgzAzgafP7UXBA1Tju2Ket2M3kSnyQ
 lLCsHFI/Pe2ZiFjXFLpMEdB7Rese5QlbV+wudpM7n7gVk4tABkwEd+ukRPzwhk/8OkuEpk8avkQ
 OYPP+iwsJPhdm8mW+r8NO1fIJCVb4R2XXEr8Un8IIZHPDqArh6FLHZnWYaQveHzGJr6wpQEXh+Q
 hQrAlRC+IdTzR8QuKuOIF8LyGR8sQVjPpsM3yserUmV0sQV0ZnOM6rKmyXbfUDDR7Xak+09Tq7k
 1mzw0hOVhz7RqKJWKDq2t+6muJiSvwrLaalC5nfH6bQKQZonYvE27E719E7U+BOJ1Myn4YtGmGw
 14QnvTGtlF855B7Rhzg==
X-Proofpoint-ORIG-GUID: nsaUYwRfNeXTR38E7buTdAVoqgpihgyt
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyNyBTYWx0ZWRfX1xcV1000Tfih
 HOjtxdJ+HoJ2IyerQYf0w8luzMWLFRYzek9NYBkcYLVq1ZnCFYmaRzy5gXNI5kzNx8q9PgLT/ql
 Llc/Du2y+NnXfZNrKM0m+x53s8R9zAA=
X-Authority-Analysis: v=2.4 cv=J4U/fwnS c=1 sm=1 tr=0 ts=6b2cc114 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=NdTpQO5ApKOM4O3wbf9vZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=6zdrDzREYv1hsYIC3GUA:9
 a=QEXdDO2ut3YA:10 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 priorityscore=1501
 malwarescore=0 phishscore=0 suspectscore=0 spamscore=0 impostorscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240027

Hi Andrei-Lucian,

Thanks for the patch.

This is a known limitation of the current qcomtee shared memory allocation path.
Some trusted applications are considerably larger than what the buddy
allocator can accommodate.

On 12/23/2026 3:39 AM, Andrei-Lucian Bogza via B4 Relay wrote:
> From: Andrei-Lucian Bogza <andreilucianbogza@gmail.com>
> 
> QTEE takes a memory object as one physically contiguous range, which the
> driver registers as an SHM bridge. TEE_IOC_SHM_ALLOC buffers therefore
> come from tee_dyn_shm_alloc_helper() and alloc_pages_exact(), which
> cannot serve anything above MAX_PAGE_ORDER, 4 MiB with 4K pages.
> 
> The QSEECom compatible app loader takes the whole trusted application
> image in one memory object, so an application larger than that cannot be
> loaded: the allocation fails with -ENOMEM.
> 
> Take buffers above MAX_PAGE_ORDER from alloc_contig_pages(). Smaller
> buffers keep the page allocator path. Without CONFIG_CONTIG_ALLOC the
> large request still fails with -ENOMEM, as before.
> 
> Signed-off-by: Andrei-Lucian Bogza <andreilucianbogza@gmail.com>
> ---
> A trusted application larger than 4 MiB cannot be loaded through the
> qcomtee driver: the QSEECom compatible app loader wants the whole image
> in one memory object, and TEE_IOC_SHM_ALLOC cannot allocate more than
> MAX_PAGE_ORDER. The fingerprint application of the Motorola Edge 50 Pro
> (SM7550) is 15 MB.


I have a few concerns about using `alloc_contig_pages()` here.
This seems to be a ''fairly specialized API'', and looking at its existing
users in the kernel, I couldn't find another driver exposing it directly
to userspace through an ioctl which does not seem safe.

Since the allocation size is controlled by userspace through
TEE_IOC_SHM_ALLOC, we would be exposing potentially expensive memory
isolation and migration operations to any client with access to the TEE
device. I would be reluctant to expose such functionality without
appropriate safeguards.

I think we would need an upper bound on the allocation size to limit
the cost of individual requests. However, it is unclear to me how we
would determine a reasonable upper bound, given that TA image sizes can
vary across applications and platforms. Introducing an arbitrary limit
could simply move the problem you are trying to solve to a higher
threshold.

I am also concerned about allocation reliability. As physical memory
becomes fragmented, even a single unmovable page within a candidate range
can prevent that range from being allocated. Consequently, allocating a
sufficiently large contiguous buffer may become difficult despite having
plenty of free memory available. That said, the TA loader should be
prepared to handle -ENOMEM regardless of the allocation strategy we
choose.

Regarding memory accounting, I agree with your comment in the thread that
the existing allocation path is also unaccounted. However, looking at
`__alloc_contig_verify_gfp_mask()`, __GFP_ACCOUNT is currently unsupported by
`alloc_contig_pages()`, which makes addressing this more complicated.

> 
> This patch takes such buffers from alloc_contig_pages(). It works on the
> phone, but I am not sure it is the allocator you want, hence the RFC.
> The questions I have:
> 
> 1. alloc_contig_pages() can fail once memory is fragmented. For an
>    application loaded at boot that has not been a problem here, but it
>    is not a guarantee. Is that acceptable, or should large buffers come
>    from a reserved CMA region?
> 

I would be inclined to use a CMA-backed allocation for large buffers.
A dedicated CMA region would mitigate some of the fragmentation concerns
and provide an upper bound on the total amount of memory allocated through
this path, assuming there is no fallback to the general allocator.

Regarding the KASAN tagging issue raised in this thread, I noticed
that `alloc_contig_pages()` supports __GFP_SKIP_KASAN, which is also
used by KFENCE. However, this flag is only effective with
CONFIG_KASAN_HW_TAGS, so it would still leave the issue with
CONFIG_KASAN_SW_TAGS unresolved.

CMA already handles this internally as well. I am wondering
whether qcomtee should be responsible for handling KASAN tags itself,
or whether this is something that should be addressed at the
allocator level.

> 2. Should this be in tee_dyn_shm_alloc_helper() instead of the qcomtee
>    pool, so that other users of the helper get it too?
> 

I would defer to Jens and Sumit on this. However, I think we should first
establish whether `alloc_contig_pages()` is an appropriate API for this
use case before considering extending the generic helper.

> 3. Or should user space allocate the buffer from a CMA dma-heap and pass
>    it with TEE_IOC_SHM_REGISTER_FD? As far as I can see that does not
>    work for qcomtee today: a memory object needs shm->paddr, which
>    tee_shm_register_fd() only fills in for the TEE's own heaps.
> 

We have previously discussed this on the OP-TEE mailing list [1],
specifically in the context of qcomtee and the limitations of the current
shared memory allocator.

One option we considered was to allocate a DMA-BUF from a suitable DMA heap,
mmap() it into userspace and register the resulting virtual address through
TEE_IOC_SHM_REGISTER. However, there are limitations with this approach,
including the lifetime of the underlying DMA-BUF when QTEE retains a reference
beyond the invocation.

We also discussed extending `tee_shm_register_fd()` to support DMA-BUFs
allocated from regular DMA heaps. This would allow userspace to select the
appropriate heap and the TEE subsystem to retain a reference to the DMA-BUF
for the lifetime of the shared memory object. For qcomtee, we would also need
to ensure that the underlying memory is physically contiguous and suitable
for sharing with QTEE.

I think this is worth exploring further, although it would require additional
changes to the TEE subsystem.

[1] https://lore.kernel.org/op-tee/75d61a22-7c36-434a-a9f2-80533090e072@oss.qualcomm.com/

Thanks,
Amir

> For reference, this is what I found in the sources Motorola published
> for this phone (release U2UM34.27-38-5: kernel, device tree and the
> securemsm drivers). The device tree reserves two reusable CMA regions,
> 24 MiB and 32 MiB, and exposes them as the "qcom,qseecom" and
> "qcom,qseecom-ta" dma-heaps. The qseecom driver takes the application
> image as a dma-buf fd from user space. The in-kernel loader in smcinvoke
> takes its buffer from the SHM bridge pool, which is 4 MiB by default.
> That looks like option 3 with a reserved region, although I cannot see
> which heap the closed user space actually uses.
> 
> A request above MAX_PAGE_ORDER currently also triggers the page
> allocator warning; that is addressed separately in [1].
> 
> Tested on a Motorola Edge 50 Pro with v7.4-rc5 plus SM7550 support that
> is not upstream yet: the 15 MB application loads through
> TEE_IOC_SHM_ALLOC and the app loader, and fingerprint unlock works.
> Built with W=1, with and without CONFIG_CONTIG_ALLOC.
> 
> The patch and this text were written with the help of an AI coding
> assistant (Claude, from Anthropic). I reviewed and tested them.
> 
> [1] https://lore.kernel.org/r/20261026150345.284404-1-g.osokin@auroraos.dev
> ---
>  drivers/tee/qcomtee/shm.c | 59 ++++++++++++++++++++++++++++++++++++++++++++++-
>  1 file changed, 58 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/tee/qcomtee/shm.c b/drivers/tee/qcomtee/shm.c
> index b67909ef3f46..e0ba6e084da6 100644
> --- a/drivers/tee/qcomtee/shm.c
> +++ b/drivers/tee/qcomtee/shm.c
> @@ -114,15 +114,72 @@ static int qcomtee_shm_unregister(struct tee_context *ctx, struct tee_shm *shm)
>  	return 0;
>  }
>  
> +/*
> + * QTEE takes a memory object as one physically contiguous range. A buffer
> + * above MAX_PAGE_ORDER, e.g. a trusted application image passed to an app
> + * loader, cannot come from the page allocator, so take it from the
> + * contiguous memory allocator.
> + */
> +#ifdef CONFIG_CONTIG_ALLOC
> +static int qcomtee_shm_alloc_contig(struct tee_shm *shm, size_t size)
> +{
> +	unsigned long nr_pages = PFN_UP(size);
> +	struct page *page;
> +	int ret;
> +
> +	page = alloc_contig_pages(nr_pages, GFP_KERNEL | __GFP_NOWARN,
> +				  numa_node_id(), NULL);
> +	if (!page)
> +		return -ENOMEM;
> +
> +	shm->kaddr = page_address(page);
> +	shm->paddr = page_to_phys(page);
> +	shm->size = nr_pages * PAGE_SIZE;
> +	memset(shm->kaddr, 0, shm->size);
> +
> +	ret = qcomtee_shm_register(shm->ctx, shm, NULL, nr_pages,
> +				   (unsigned long)shm->kaddr);
> +	if (ret) {
> +		free_contig_range(page_to_pfn(page), nr_pages);
> +		shm->kaddr = NULL;
> +	}
> +
> +	return ret;
> +}
> +
> +static void qcomtee_shm_free_contig(struct tee_shm *shm)
> +{
> +	qcomtee_shm_unregister(shm->ctx, shm);
> +	free_contig_range(PHYS_PFN(shm->paddr), PFN_DOWN(shm->size));
> +	shm->kaddr = NULL;
> +}
> +#else
> +static int qcomtee_shm_alloc_contig(struct tee_shm *shm, size_t size)
> +{
> +	return -ENOMEM;
> +}
> +
> +static void qcomtee_shm_free_contig(struct tee_shm *shm)
> +{
> +}
> +#endif
> +
>  static int pool_op_alloc(struct tee_shm_pool *pool, struct tee_shm *shm,
>  			 size_t size, size_t align)
>  {
> +	if (get_order(size) > MAX_PAGE_ORDER)
> +		return qcomtee_shm_alloc_contig(shm, size);
> +
>  	return tee_dyn_shm_alloc_helper(shm, size, align, qcomtee_shm_register);
>  }
>  
>  static void pool_op_free(struct tee_shm_pool *pool, struct tee_shm *shm)
>  {
> -	tee_dyn_shm_free_helper(shm, qcomtee_shm_unregister);
> +	/* shm->size is the request rounded up to a page: the same order. */
> +	if (get_order(shm->size) > MAX_PAGE_ORDER)
> +		qcomtee_shm_free_contig(shm);
> +	else
> +		tee_dyn_shm_free_helper(shm, qcomtee_shm_unregister);
>  }
>  
>  static void pool_op_destroy_pool(struct tee_shm_pool *pool)
> 
> ---
> base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
> change-id: 20261220-fix-qcomtee-contig-72e8630449c1
> 
> Best regards,
> --  
> Andrei-Lucian Bogza <andreilucianbogza@gmail.com>
> 
> 

