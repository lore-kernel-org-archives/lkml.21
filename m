Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796916005;
	b=V/Duc07Srpdm2la+V/qytcQjNDgj7W7+TC620+vCiE3A7z6Pbcu+nsQbbKy0bQ3RAL4N
	 ZwJ9K/d6QkFV7/6wrXWmAZJeYI3qB3z0aOQNNEKin13sg1d+Cee1oidW3jWGA4NgE/fX5
	 HH6SKzWnCbRT4ABrU4OPhg9r1olEOtCckkQrW6SCH7nAYl3ZykqdCr/XNsjoctVXXB8t1
	 KpXBI1Tov47yrosfKC2YzN9k/RoXhvkt+KhirY0ddD1s/mL5MiAvcX9fj2rm48FZ4+Fm7
	 lRSU9z8DvNBkHcYDQ17hP/Gy4TBvd6ge6hZAuoZZ6b193HrvXidVM2K1KVmD18lUMzA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916005;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Qugcn3NAh2roM/8gcwfklqchh124yzNQFottKM/w/gM=;
	b=OE4C9Jzh5FmPPinRLTPgHqoigXdNaX9gwaZc2iggVxtuslMdEdMEzbXfRV2OqVurowJJ
	 I9RlW+2OExCeZTUg0WuRkouaY5rGBQRl5LnhM36gMgHnfPV4pJyi2M4bVZ3gRlBDfva17
	 AJMdDDiqIFys5mwCWn6zVnYzvysKWXTpK74Vp/SH7YJcyxv4iA7bqL3ggHbmpMyVzP+pl
	 gUSv/AU31ctxoMmDjayqOQtOfVGP4LrxYsnAYowL7NcRCnIEpepV9ZAudF79XamTrzMDZ
	 pCKU/KV2nHrDJrbW9ELiTHPTMpCbcqXQBvKmJVpSRIMYbc1DI6iDZABkvQ4i9zlZ+dg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lEA6Zy6n;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dRSk7d3S;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFF34606A325
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:20:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFF34606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lEA6Zy6n;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dRSk7d3S
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BADrxk61715471
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:20:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Qugcn3NAh2roM/8gcwfklqchh124yzNQFottKM/w/gM=; b=lEA6Zy6nW5e6gfjJ
	cvv3lUsqo7sccOPnoKWGNB8fyklF2uwdOuTdpVKCLoEQ677xQ6JrkLje/Q8kyK4Y
	gRHvTEUBlY3R+/2DQl0VQE3ND5hsoRpFW/KoW4ivyXzmBeA6rX/QWdOKVlMQQMrU
	g5yCBZS/Ok3dsXjweCJdjiajdYy2ShtV9Mqkgu4wANKbXsyiSC0U/daAb3C7Wott
	S5+X21zmxXHHHd3n20xNdvCXaQeI/WQKtbjnA6JaP/kWWdZijhU/o8Pdnp0BFzrn
	Uk04kyPkJ68yAp0BhdmoeQdlqDBtC/yXhNUGQtUE5UQdIiquIpLlehVBGMxyOQrj
	GhcixA==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfwcd8db4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:20:03 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-923d5f78210so15025026d6.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 07:20:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796916003; cv=none;
        d=google.com; s=arc-20260327;
        b=LV1ogeFaCHtASGgEwxflgbJS2XmyFqQtGT6rzUVwHdFq85IrdNTNp7523Mzl3+hCI6
         +c2qmNadQK9r6TWsQZQOWFhBn40Y4/80wBdIF9iOnmxdTBE2lgeyY+2x6hK1PhSvnzEa
         lMjFZRhwfoxB8UIX96wA/AzoMZYQNPTCc6hLLhtx29eBpklg5eN16mnFBwV10KHsSesK
         IAewz3ZmummOD20dm74fCps/yjku6jlqbX16m7vR52zEF2DQP3OwpsUOWEfmo5hhV6jw
         /4IvB/eKEEffHuTusy3RxU+8QcsGf7sAOjDDxBs+YIbXM76AuEiOEDzD24EVczcXCt4S
         0+1g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Qugcn3NAh2roM/8gcwfklqchh124yzNQFottKM/w/gM=;
        fh=ssq7BcU5UCJ3s6pMW4USh8Y+8AXYHuoOtCGrYFBkZnk=;
        b=aXxNYq6am4SGpWIThEVuK1YTi6/p9sVkFxeFCT1HADDMkj0cv/j7fR8kKE1YpZTGl0
         dU+El0V0ljY0++PfOwFVSx5ch3yC8QOS70A6VqeDpPRzTH/f4ZRvCrIjIemGgJtw+k66
         HUWSblQvdu8hwsKCf67ZPTeOSaKdh6a4KhnoFWYLSVOFvuX8u0bQ4adlE+KXcTNojdKX
         LLg3OWltT0djtcKbTPqSCvoy/seoZIyvAyUo8X4G8ddAMPjW+TUUgyP79TEmR0bzNzAQ
         GR1a66aL4rMFYAgakoB5m852y1YBG4I64Vp8nks/cAL7EIjbY5hO+Her2906ZopK3xjK
         T8rQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796916003; x=1797520803; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Qugcn3NAh2roM/8gcwfklqchh124yzNQFottKM/w/gM=;
        b=dRSk7d3SIMySiYxr19iphZfs+6KWzfEWIBmRCxCpgNrRF1Qx8h6BDv6UVPf/3NvsXq
         zZv/1ML16U0ANG4NHBHnbJ34BW/UrnHvNQNCm57kJ6nE2PTJI15c03Hyy2FafBD3ApHX
         aoFS8laX295JuKWZvNt1ruG64wXc96Swq2gYpC6nEZLV5vWeox0JAOs5HU6Oi9z0ERz3
         PsUkbWwDd6aOc382Z4Awncrt21VQ3+2YJE2daKVjSxE1Z5qHvQdxdwQv1PktD7/eP2EH
         /ueXrFQQ9ridd/gWowv9M1gf/B/tTDqzFD1gdbfyBkNBvSQCJPyJHxv+3+e/j+E115Dp
         aZpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916003; x=1797520803;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qugcn3NAh2roM/8gcwfklqchh124yzNQFottKM/w/gM=;
        b=XRfgAlJjTXwjTTzv5pYG2S/hsvMH5+LsVBUpKPuPDbCfrdOu2HJnQIP+Nthi3ftdeZ
         iltTatJqzI4uPIyOCyoesuQ1K7wiza/NcvluaKvbkpxwtEhO6GWZc2Hpa/l1P9D8iKUG
         IyULzn5JNsGiVSEpUNKxtkImZiNw5wue0PlmYuxCf1lKk2UnL9j1MFk0kUE9qkshoAlg
         cs7UWhB6wfce9ar/wCG6RaZaWDUUdkD4UCaFzM1BV1GlPd6fWvsXA5ngtcNdjmsZ9sqL
         ATZXK3PowpZfYE3IjUqWoLHPGEtJCiz6sKiDjVLUNjqU73JpIOGbUtoviKU4Poy6bEb0
         JGDw==
X-Forwarded-Encrypted: i=1; AL+hErGxXD+t3ZQlQJwU4QofedE/Cv5ekohyGSZUdSE8OE1vVD0cQyEMGhOIcolMquhq4k+a7I7QSSo2oNDCQfM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEh2NNdl6uv3HQzFCzk5/tGpLWQJVdIGIL/ilM0HBYVaiilglkk
	X6Yl8I32kutO9EqzwhgMoKYzaf70RdzKKI3UFkj6irj+aoobR//UcjoKQM1fQ5yFh2iHF27D8uM
	408TZXW/V63H3vhVu4dktu/08tn5xq4t4i+GW0rJLVzV0FsVpZIJlSWXCu8uINMdBiZt4ChTBAP
	Mc4HBumPBjWN9+t7xgD4yLzFRVTKCUd+uW0r5q/DIVCg==
X-Gm-Gg: AZFdTZfSwWQIW8Z4p8y/WYTOnfphD9r8zVSnv5nAHw4LnJdraT2llrmo5oB1F7jMcYy
	epBKShAd18YoNNgtZJi486jJUUVOklE7cbqX+wWDQ5E+pFjoFPv4WsMq/zhZ+6H6yBwUMcker+3
	ynnahRKlLpzBpGwyFt0n6QJK/sQQh8r6Kxz0s7fk5N2QzeYl6UJ/0E5NlzirFpxA3wTQsn1bveU
	r6VilwPHunqm4PQFN+485ujeRC4E9BHsUgt00pJPr7N7MKrdp+SCS8YhNKqKD52pGIOY0Nk7HC0
	/j9ghC3kcnB2QyfSBFNOjvhEWxR9
X-Received: by 2002:a05:6214:29ee:b0:921:e1d5:9e53 with SMTP id 6a1803df08f44-923c3709a1bmr99232636d6.40.1796916002444;
        Thu, 10 Dec 2026 07:20:02 -0800 (PST)
X-Received: by 2002:a05:6214:29ee:b0:921:e1d5:9e53 with SMTP id
 6a1803df08f44-923c3709a1bmr99231906d6.40.1796916001878; Thu, 10 Dec 2026
 07:20:01 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261027-fastrpc-fix-v1-1-4610a10a2901@oss.qualcomm.com>
 <20261209215855.4142856-1-gabin278@gmail.com> <axrAwK9TbMRbkbQb@QCOM-aGQu4IUr3Y>
In-Reply-To: <axrAwK9TbMRbkbQb@QCOM-aGQu4IUr3Y>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 16:19:50 +0100
X-Gm-Features: Aa3M54pnq1pS7X3zm5hA6cc-KaudbOv8egBXUJGTEy80az61yZf8OJayc2-uiW8
Message-ID: <CAFEp6-116rrC-kOGPQANXzdRQhGcr8HaxxPvCbcsoYLZSEF2BQ@mail.gmail.com>
Subject: Re: [PATCH] misc: fastrpc: fix use-after-free of fastrpc_user in
 dma_buf release
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Andrey Derkach <gabin278@gmail.com>,
        Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Arnd Bergmann <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Sumit Semwal <sumit.semwal@linaro.org>,
        =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
        Philipp Stanner <phasta@kernel.org>,
        Vamsi Krishna Gattupalli <quic_vgattupa@quicinc.com>,
        Gray David <3059305632@qq.com>, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: U0TcVBG5UiOjHlx-bPkejkydkh-eQFuh
X-Authority-Analysis: v=2.4 cv=EvpHPicA c=1 sm=1 tr=0 ts=6b1ac323 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_glEPmIy2e8OvE2BGh3C:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=ep4P4OGwIJwnF_A5NEgA:9 a=QEXdDO2ut3YA:10 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MCBTYWx0ZWRfX08u1dT5Bi7RO
 wsH6xXK3PgV8fotcO7uip2sbDFA1qe/oH/P356uTa24X6f3JMYoJMhh4ZU0t+nsP0157Jvlf2Kv
 CjJXz9vLQP66Nd/cV38MRYEEot/t2aI=
X-Proofpoint-ORIG-GUID: U0TcVBG5UiOjHlx-bPkejkydkh-eQFuh
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MCBTYWx0ZWRfX0KFeReH5OA69
 H6veSBqYjRX/l892XEeDxCJGoBYRANf4nCJGeBLAV/vYs3CnJL9N5Q4m2xb+6pqQ2VAJTpXe+sr
 13JVk+BdrdOuYzVDqLy2l6F4w/AFSjQgLYS1NLBc04d/x/VtFRxoWi5cE4Y9X5NA3u/F19JMkUv
 SVpbxE2qcw11G1ed8nA529fLnDSJGOmVMK+TKIo/7Ap56a/MadXtpq1WyYA4/6SrH+TvVrNA7Cq
 m8KJVcKgrUggUhgjvaLgoSKSFOEsQkeLsBfmNglysG1DNLfIU59CAR+ffarBXBIhLlMX8swqK8Z
 mjaB63v6C4TELwp4ttjgXvW8OJTOycJ64D7SvB++WMiZVsKxmMj5TAcdDNYit3HHZoMb7nD00Mg
 VVwQ+JSN2Kvl9Q03JFb4ofxRBMnlmFPpPf2bMzCQ1Wf1nIMYACTYj/Jl/TApYxSZD3cxfKn/DWD
 xBeKkMEexGsM0bEZmlg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 spamscore=0 priorityscore=1501 phishscore=0
 impostorscore=0 clxscore=1015 adultscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100060

Hi Shawn,

On Thu, Dec 10, 2026 at 4:10=E2=80=AFPM Shawn Guo
<shengchao.guo@oss.qualcomm.com> wrote:
>
> Hi Andrey,
>
> On Wed, Dec 09, 2026 at 11:58:55PM +0200, Andrey Derkach wrote:
> > On Tue, Oct 27, 2026 at 02:42:13PM +0100, Loic Poulain wrote:
> > > However, any dma_buf exported via fastrpc_dmabuf_alloc() stores a raw
> > > buf->fl pointer without holding a reference on fl. If the dma_buf
> > > outlives the device fd (e.g. passed to another process, or simply
> > > released later via delayed_fput), the dma_buf .release callback fires
> > > after fl is already freed.
> >
> > I hit this on an SDM712 phone (Xiaomi Mi 9 SE), on 7.3.7 with Srini's
> > "misc: fastrpc: fixes for v7.4" and Shawn's "misc: fastrpc: Keep
> > compute-cb devices across channel removal" backported. Stopping the
> > ADSP while a FastCV client waits in an invoke with exported dma-bufs:
> >
> >   Unable to handle kernel NULL pointer dereference at virtual address 0=
000000000000000
> >   Internal error: Oops: 0000000096000004 [#1]  SMP
> >   CPU: 2 UID: 0 PID: 6785 Comm: kworker/2:7 Tainted: G           O     =
   7.3.7-sdm670-gb65b5a2fdccf #9 PREEMPT
> >   Hardware name: Xiaomi Mi 9 SE (DT)
> >   Workqueue: events delayed_fput
> >   pc : fastrpc_release+0x30/0x6c [fastrpc]
> >   lr : dma_buf_release+0x40/0x9c
> >   Call trace:
> >    fastrpc_release+0x30/0x6c [fastrpc] (P)
> >    dma_buf_release+0x40/0x9c
> >    dentry_kill+0x118/0x278
> >    finish_dput+0x14/0xa8
> >    dput+0x38/0x3c
> >    __fput+0x18c/0x2dc
> >    delayed_fput+0x44/0x58
> >    process_scheduled_works+0x1a0/0x308
> >    worker_thread+0x29c/0x3c8
> >    kthread+0x10c/0x12c
> >    ret_from_fork+0x10/0x20
> >
> > The faulting load is buf->fl->cctx->soc_data in the inlined
> > fastrpc_buf_free(): by then both the fastrpc_user and the removed
> > channel are gone. In this test the stock 7.3.7 driver leaks the
> > in-flight context and the user with it, which hides the bug; it shows
> > up once the v7.4 fixes free them.
> >
> > Your patch fixes the oops, but the reference cycle that sashiko-bot
> > pointed out is real. hexagonrpcd loads the PD shell into a buffer from
> > FASTRPC_IOCTL_ALLOC_DMA_BUFF and passes it as init.filefd, so
> > fastrpc_init_create_process() keeps that dma-buf on fl->maps until the
> > user is freed, and with the patch the dma-buf keeps the user. Every
> > user PD leaks again, about 30 MB each here(MemAvailable -36, -68, -98
> > and -128 MB after four CDSP runs; flat without your patch). Gray
> > David's "misc: fastrpc: hold fastrpc_user reference for exported
> > dma_buf" takes the same reference, so it should leak the same way.
> >
> > The direction sashiko-bot suggested works here. buf->fl is only used to
> > reach the channel (fastrpc_buf_free(), fastrpc_dma_buf_attach() and
> > fastrpc_mmap()), and with a fastrpc_buf that holds a channel reference
> > from allocation to free instead, two ADSP restarts with invokes in
> > flight pass without an oops and the leak test stays flat (0, +3, +1
> > and +2 MB).
>
> I hit the same crash on Nord when stopping the ADSP, and posted a fix [1]
> that goes one step further and needs no reference at all. The channel is
> only needed for soc_data->sid_pos, to strip the SID bits off
> buf->dma_addr. My patch keeps the handle returned by dma_alloc_coherent()
> in the buffer and passes it to the DMA API directly, so the dma-buf ops
> touch neither the fastrpc_user nor the channel.
>
> Could you test it in place of your local fix, together with the compute-c=
b
> patch [2]?
>
> >
> > Could you do a v2 along those lines? I'll test it.
>
> Loic,
>
> Sorry for the overlap! I didn't notice your patch when sending [1].
> Would you be fine with going with my version instead of a v2 of yours,
> if Andrey tests it good?

Yes, perfectly fine, thanks!

>
> Shawn
>
> [1] https://lore.kernel.org/all/20261130045227.4150363-1-shengchao.guo@os=
s.qualcomm.com/
> [2] https://lore.kernel.org/all/20261201084430.398721-1-shengchao.guo@oss=
.qualcomm.com/
