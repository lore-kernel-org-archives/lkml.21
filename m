Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915402;
	b=2wTJeLEZ6OKUKjPxcVp1fRbbf0ToKSw0ASIZkRISjNaVdm/h5BGFxKal79jIUPuwoHQm
	 zVCAKxKogluVjj9Ka9CglFkkXB0DDL8Sy0FxFo++y8K596tQrjX7QnCJN3/unlQm7evqB
	 0pjj5zxdcnKvzWQQfITHEYnKAXneLAJsxlyhrF2KLVZ0VMMvq6dh5C1bKBvWIQmDyN2eH
	 0DjSAzgcSpnnV7NOII/yQJKpClxm9UmW2dP1bACqjGDHttOE6KBp5GZjsLsXGnZfBYbwJ
	 iNzKR3VpVipV/OBWAy6ufNFuuywJfYvCNeAp86qjMW9ujDmCVz/nhOru26cqA+RwPBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915402;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+bCD13TyNpgibQHRdmzGWVX1ZQw10jMLiGojGKdu2lg=;
	b=JsPp9aq83QpHNz7XBVW/7AvOfK+l0pLr45RukLv48vaYSjyfvfZ7+mJeW5F8AOGy4AL6
	 ArsgPNf/MfQhJF1guo94B9zJn74VxrV6B1tIk7nF3V1SPO72BhLrH3r92KsGwmGr2Ru3A
	 WzO85MRpNJVKlpq6idxWA6s1T/4Nnu9VayvGzliH4ep757wjI3/YfZdLmjgpohCtCdiZM
	 8O9X+2Ixb++MkMYmN5InDVfURXsJEPDxm07keEJ9meM8Zfkk6WJ7DDkevIKerCUY8HbuS
	 VDnNnPKTtiMeT7UOZEqVAQOfCWyTRwZriOULNWjD4un5b3Fdk4Xj4WEFS9CxJBJJM+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i6nadyMB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NHwXd9cn;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6253E606A329
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:10:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6253E606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i6nadyMB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NHwXd9cn
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAEvK4V1930537
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:10:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=+bCD13TyNpgibQHRdmzGWVX1
	ZQw10jMLiGojGKdu2lg=; b=i6nadyMB4F+Pmzzz8nZQRtFnnMj27lTykjmMn1UQ
	fmox/I4kMyNqLgd5y+wPo3E/+dTMTkXn6Bgft3kAIUIs0yJxqpO/PCdkgPoew40j
	4yPD39KifdN6HlolitEHizw1hhMFlYEh4V+uVY3cVaxsNVb78sH8UFq2bryh8IHW
	uzLr5poJJL81Em1apAQDSqhrsTRXmQ1Tr8gNMwK0sQqePkhWm7co02oFoFGI2DSg
	TGz9iHHVtt1RTfeox8QZmhCdkYbQmB7BeXh9JxTWwPyJC52+xfoByQKUjG2+EqDH
	9MOhJUoyEoFlRBXti4SignJNWEt4KhlrcFPepfkjP5cTCg==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfxa3823q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:10:00 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-383ec96a7deso3817494eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 07:10:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796915400; x=1797520200; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+bCD13TyNpgibQHRdmzGWVX1ZQw10jMLiGojGKdu2lg=;
        b=NHwXd9cnqIsPGAnFjwQ15CgE6jkt1LVqJcoWt1UqI8kJ21EKUT/ahdTw/Z86krN5NG
         1puRg+2JhiXbJX37SL1J6Jvs6O8R/tsHBkor+22yHExqeLh0Ite694ouXvtA+c9mefRf
         7bMOFv2k/XwCI6tbVsZ7Kir0+tURfLMjf5v1Rsknz+1CjUxuGS89tvFW1EWI7Dq+4ACu
         SLEF2jCwWgs0CK2hY8bV6OBBfrm0hxCMKdqC4dx5JeKYisOjpX7/D9dgPR1PQQ9qslNT
         rrW3hH8dcMUNcR0NapHmaqUnlfiJr8pvAIjqPJzFS2w08HUOcCd20b2H0H6P8/RpKhqK
         sDIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796915400; x=1797520200;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+bCD13TyNpgibQHRdmzGWVX1ZQw10jMLiGojGKdu2lg=;
        b=REPUhqG0l/6nAOG4qt+149zeaN3YHJJZy4ZtMJggjg3BjYwRpMB5Fteos9BqhxwOoG
         +1fPTCFq2fC4eL+/Yufx0lo6UFo63BlmP5gVW3KFMkS6QY+9bLfrIUgbk7tgwlhb4bNm
         J7ZyilpVvVDOPdoGZJFdhOs1kmDQSAY4bKY1vqzGXpOUsrogI8ATRA6xZspA2mXhgLmo
         ZbSzMhewcWSp4/CldJeC9+xj/Xtz/1KoswThvxIv5vK9GOCn4jjEB56VUqfkbl6i9r78
         VDKyeA1D+fX+z0hFagnqE6+48NUrqMGEEHPj7WmXdlfX2ZByMzXXxB/dZGneDCkxhpV3
         nrlw==
X-Forwarded-Encrypted: i=1; AL+hErEEpNm08ZeVnuJ4tB2sTR8wDto+2m1spUuyZEvTIkFHIsjpBsNeXEq1AUlpTEAoNw5z0ynpGOxoPd3b5YA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/LBe5SydFaT2pmBcQZdi38gnHXrINWYqxY7jjjnKoA6Pqc9G4V
	E3nPLmRYTQymXBCGYb/McIez8lmHYQTmQzKF9joan/ZWQN9kXYGUvgLyGBzPMFxunoiOiYU0PkV
	dXI0S4SFm11nLELvaW9tiXOKQp3MJhnwQxlCbKzdtu8N9OfSMg8r+kLGJ0jPLIrwzpxA=
X-Gm-Gg: AZFdTZfw8jlpz3S7WptU1wbCnZryESiNM/i0X+l42OAeMQ3ZoPw2aSJijPPYEhmOsgM
	qZFUUsbwBWc/nzdk81K4aeNB26HPvKn3zOndRzLdZGlsjHCXaB0n02aOxx7WNLq/sxRf0ZobiwW
	F5729cRsePNRppKhRMV7o3qvOBjf5gZ2QFA4M273ppenbLSfiq/KS8RBxBNaKXTV3kLpFIP7AYs
	4yq3GG4Gkc7kjQL/PXdneL2uCpendirfdBzK8KIfoz53/zC50jGPhoAthHsWENbOtG+I0MDbw1x
	goM2/hVsZfVGKYtKtTHmo8uJ4trJojZKhHZYCPdJjv0FbDuX0bOQdHt/Lwt+/DrUVKkEO9h16ql
	ARQ6nEfcgiUUlsoWYbJd2tO86b5PC66YYbT1LuQVyELSKUw/oI2BzyXHBQ6J+5yApslnsOfetzP
	vYqS5M3Rc67tc5Veg=
X-Received: by 2002:a05:701b:42cf:20b0:1a8:4997:65f6 with SMTP id a92af1059eb24-1b5fe890c48mr5394937c88.20.1796915399888;
        Thu, 10 Dec 2026 07:09:59 -0800 (PST)
X-Received: by 2002:a05:701b:42cf:20b0:1a8:4997:65f6 with SMTP id a92af1059eb24-1b5fe890c48mr5394917c88.20.1796915399377;
        Thu, 10 Dec 2026 07:09:59 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b614b11af1sm25433c88.1.2026.12.10.07.09.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:09:59 -0800 (PST)
Date: Thu, 10 Dec 2026 23:09:52 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Andrey Derkach <gabin278@gmail.com>
Cc: Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Arnd Bergmann <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Sumit Semwal <sumit.semwal@linaro.org>,
        Christian =?iso-8859-1?Q?K=F6nig?= <christian.koenig@amd.com>,
        Philipp Stanner <phasta@kernel.org>,
        Vamsi Krishna Gattupalli <quic_vgattupa@quicinc.com>,
        Gray David <3059305632@qq.com>, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org
Subject: Re: [PATCH] misc: fastrpc: fix use-after-free of fastrpc_user in
 dma_buf release
Message-ID: <axrAwK9TbMRbkbQb@QCOM-aGQu4IUr3Y>
References: <20261027-fastrpc-fix-v1-1-4610a10a2901@oss.qualcomm.com>
 <20261209215855.4142856-1-gabin278@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209215855.4142856-1-gabin278@gmail.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MCBTYWx0ZWRfX/VGg5yz2xT+u
 JYYFD9z7kUUisWc5THXLU7DzkZALtlQ5x8trbFxTCxV+T0QrWO7FKuLKt1x/tPxKecPalZ+ViK5
 lHdTYlkLS1td5azBQSGuni1/XhJBWHdCyMEkZ7Z1PCguIUp3dBSPvi8EI6AV0RVv9ZH7o+R5T3d
 dUDSdQsdRUzLIECUZHy8YHtWORoyYh2sXjUT501EjO1bxA976r+r4JvOAVPOPm2cRl9ESSAQ67N
 Kgyrw0n6WkMX3qid6aF9IHc/CspwwQlloM33cStU0TKRSB8+Q0R/hKSk/GIzpJXVvgpBa6wmXoU
 17URmLLlJ8hxY+8Ri+PPQGdvQQhhZHm5N369OS3ZYhuzDWNtrKZsie60cLgllBM10ASj2WydSKa
 36dtiWoQS1MA1Q8sbWrxKUUSAybuYLzR7iYJSdq2DnQ2QyuJK29ogjmr4znccaTVQJ/fsEF4ZQf
 Yqmud3YlD/TiKSHMLOQ==
X-Proofpoint-ORIG-GUID: 79KVLkZuCQVW1vHP81sLKR_zyYpC5PY-
X-Proofpoint-GUID: 79KVLkZuCQVW1vHP81sLKR_zyYpC5PY-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MCBTYWx0ZWRfX0mSy19TJGptx
 W5MUtFPIqCHMDB8rppb5b9fGXU4/Z1TFsJSO5SNPKiu9KJ0AB+uKTz2NE1b+kQj82C1xlzM91K9
 oUGR8mv/wPcq1YNo2HBpZvQJSbilbIY=
X-Authority-Analysis: v=2.4 cv=XZUcX455 c=1 sm=1 tr=0 ts=6b1ac0c8 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=FsV0zD2-Yl0jNc7E0ZAA:9 a=CjuIK1q_8ugA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 impostorscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 phishscore=0 clxscore=1015 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100060

Hi Andrey,

On Wed, Dec 09, 2026 at 11:58:55PM +0200, Andrey Derkach wrote:
> On Tue, Oct 27, 2026 at 02:42:13PM +0100, Loic Poulain wrote:
> > However, any dma_buf exported via fastrpc_dmabuf_alloc() stores a raw
> > buf->fl pointer without holding a reference on fl. If the dma_buf
> > outlives the device fd (e.g. passed to another process, or simply
> > released later via delayed_fput), the dma_buf .release callback fires
> > after fl is already freed.
> 
> I hit this on an SDM712 phone (Xiaomi Mi 9 SE), on 7.3.7 with Srini's
> "misc: fastrpc: fixes for v7.4" and Shawn's "misc: fastrpc: Keep
> compute-cb devices across channel removal" backported. Stopping the
> ADSP while a FastCV client waits in an invoke with exported dma-bufs:
> 
>   Unable to handle kernel NULL pointer dereference at virtual address 0000000000000000
>   Internal error: Oops: 0000000096000004 [#1]  SMP
>   CPU: 2 UID: 0 PID: 6785 Comm: kworker/2:7 Tainted: G           O        7.3.7-sdm670-gb65b5a2fdccf #9 PREEMPT
>   Hardware name: Xiaomi Mi 9 SE (DT)
>   Workqueue: events delayed_fput
>   pc : fastrpc_release+0x30/0x6c [fastrpc]
>   lr : dma_buf_release+0x40/0x9c
>   Call trace:
>    fastrpc_release+0x30/0x6c [fastrpc] (P)
>    dma_buf_release+0x40/0x9c
>    dentry_kill+0x118/0x278
>    finish_dput+0x14/0xa8
>    dput+0x38/0x3c
>    __fput+0x18c/0x2dc
>    delayed_fput+0x44/0x58
>    process_scheduled_works+0x1a0/0x308
>    worker_thread+0x29c/0x3c8
>    kthread+0x10c/0x12c
>    ret_from_fork+0x10/0x20
> 
> The faulting load is buf->fl->cctx->soc_data in the inlined
> fastrpc_buf_free(): by then both the fastrpc_user and the removed
> channel are gone. In this test the stock 7.3.7 driver leaks the
> in-flight context and the user with it, which hides the bug; it shows
> up once the v7.4 fixes free them.
> 
> Your patch fixes the oops, but the reference cycle that sashiko-bot
> pointed out is real. hexagonrpcd loads the PD shell into a buffer from
> FASTRPC_IOCTL_ALLOC_DMA_BUFF and passes it as init.filefd, so
> fastrpc_init_create_process() keeps that dma-buf on fl->maps until the
> user is freed, and with the patch the dma-buf keeps the user. Every
> user PD leaks again, about 30 MB each here(MemAvailable -36, -68, -98
> and -128 MB after four CDSP runs; flat without your patch). Gray
> David's "misc: fastrpc: hold fastrpc_user reference for exported
> dma_buf" takes the same reference, so it should leak the same way.
> 
> The direction sashiko-bot suggested works here. buf->fl is only used to
> reach the channel (fastrpc_buf_free(), fastrpc_dma_buf_attach() and
> fastrpc_mmap()), and with a fastrpc_buf that holds a channel reference
> from allocation to free instead, two ADSP restarts with invokes in
> flight pass without an oops and the leak test stays flat (0, +3, +1
> and +2 MB).

I hit the same crash on Nord when stopping the ADSP, and posted a fix [1]
that goes one step further and needs no reference at all. The channel is
only needed for soc_data->sid_pos, to strip the SID bits off
buf->dma_addr. My patch keeps the handle returned by dma_alloc_coherent()
in the buffer and passes it to the DMA API directly, so the dma-buf ops
touch neither the fastrpc_user nor the channel.

Could you test it in place of your local fix, together with the compute-cb
patch [2]?

> 
> Could you do a v2 along those lines? I'll test it.

Loic,

Sorry for the overlap! I didn't notice your patch when sending [1].
Would you be fine with going with my version instead of a v2 of yours,
if Andrey tests it good?

Shawn

[1] https://lore.kernel.org/all/20261130045227.4150363-1-shengchao.guo@oss.qualcomm.com/
[2] https://lore.kernel.org/all/20261201084430.398721-1-shengchao.guo@oss.qualcomm.com/
