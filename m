Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798405475;
	b=G1z9MZ0Oe4bbs6iXat/DYSIuAOj+bIHo32vIOyfe39XXW1LW8TmlGEig+tcPMnyHcBjs
	 EvD5L7s0sPCWOUTtKoQCeq3tK5S/pcgZ9osDMPW2Dpyh2asckrcgYAq4G6kAo8Bnb33fb
	 OozDUT/Fsj0KTBm1cEIwi92WkpToB3gBTTOhlJLdrntBIxUZuH8tIelSQWI7FwtvU6oqF
	 DH8ECw9Q3Ejiyi7bVJPvR2W2kFCVkQjB8eXVKidboUSGs5dDSYIpkmAeRNpqX1bBOOjPC
	 uatz2LmmUfdmjD/Kge5GtwicA8atUU66Ibgl1l/NDps9C5TywJig8CooKX/dKIlEdPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798405475;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ztLyjtT6SpHzxTA1/+v3R3Md07Foay4psMCfWWUQ4r4=;
	b=tWFxkrDsHwYcXh6k6/zE8jPui5B4CdM/0dDNXmoDq8+fmMpBKlVimQCKRP2VDBQB/47j
	 HkIITyTyZ+ez+wn0l4VagRc8BdDY2ssKtLpJo5Er9nWzbpUhw6zDgFbyOlYR7nryNa8pC
	 F3hBbayye2RW4sFv1QqKur4mQ2HhuvPG8GfrZ/kdPZYZhi/II3a/YQ2FrJhFOglA9h62R
	 43Yi3uO3HnBGUwRyxWbjIsNEwhpx3GRzrG/LJwPH95WmoXPAnlLEWSVF6b+iGBhMC76nh
	 Q2N1MazIf+LtM8vhITvpODK0q2i74jFfCmA6XYXHWIvdTAUdnamMMQZFcASrHnG4PhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m6q9Bl1Q;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XDdzYhIX;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AC47606A336
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 21:04:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AC47606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m6q9Bl1Q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XDdzYhIX
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BRK1HX31102421
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 21:04:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=ztLyjtT6SpHzxTA1/+v3R3Md
	07Foay4psMCfWWUQ4r4=; b=m6q9Bl1QX97DV1BlOFy/6fqS9LflJpoaLbIzTYJk
	zWy9H5QhjxYDaXMebKjyRgC45nurk8Vvco8m3APpyLUuIa6QcvSHyod1u3CoT7F1
	micw3XtByf8r5pG1ajNloynMfPUStkibros2COslxXQI9h+CJ8rwif+qsm4c1Fax
	2MEdlmVQIaxmDKgXY5C+glKlgRP+cIqM4Vp8e45jpDsjXfxs1s7vCI6kqlnLNnCR
	sOtiq9jDPItRM7IAWuE9YIBKe/lXk7PHIhOhhyDr2xspdOy9iFJce895nE/AagO8
	qCFm5x5cAkNRnNo4Un3MLcOK6Y9otArZPYKRxcrU+DBxCQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt5t0u3k0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 21:04:34 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9545d18b186so334184685a.2
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 13:04:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798405473; x=1799010273; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ztLyjtT6SpHzxTA1/+v3R3Md07Foay4psMCfWWUQ4r4=;
        b=XDdzYhIXtGg3m5wUVpYwo+PmgxWirUrHPhY7IQ+ktV9SPnGhesDuf5PVe7Vjsr6hOB
         2FKNy1Hz1Y9vQBoLrQvFMuJQ5fo0E3aVPlQEMj0SSCSpXIY0i3aLGnEE+tQaxQ6iGntx
         pQbxvCl+UbmNLwtoxfdfQ1X/HF3rsYVYpIWatYEdyUhjwB5ZCKm574XLVf2CqtXu5Zhm
         wpQ219/JXq3tc2wXQJ4nySmX4cug/nN0lwcLrALGqyTqFhwHeI1EYuSX2fENFExE337P
         UxaW6ZAZF8Jm4OoZUljSFQzqdBE2+ISGBIcupV6mCdaN3n1nZjWTc3waWyuEbZ1iJr/c
         DJ0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798405473; x=1799010273;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ztLyjtT6SpHzxTA1/+v3R3Md07Foay4psMCfWWUQ4r4=;
        b=Ua84j5jVguq5vP6BDhB7+1xofmEKnRH5AcZRi70xSlIry6sc9EpaJxKYOfv5ifmOzf
         dhwDSrlitFVXHY8aO8QqQu5X3RmyF97hhKdyJBiVYAlHpSB+GhyZdrXo5U8gt8/Idala
         VnQzGqNH7Oz+pyl8WTbZpN6T1zOPJgqzSKsPMfz74FV3EBmCJsxcjoGer56mrFk15eJp
         uWnNGp6Ulq8aSOGX1pft2UE23/ylLrskIr7LCgj5apFugDxsH7Uqv9YsowTiu8dWrdJ9
         crzPiS+hG7XmANYOYrbairJib9hIbEaaQrVxJp7lHVWwDeqaGVCFoX6nbA95heeLhNbk
         DFOg==
X-Forwarded-Encrypted: i=1; AL+hErGONUJlzrS4zf1nbj3pzP6UgJkwS1BC2l8Mf+WAvA3ptMaqk+Hsnl+2xvBHOQPO/Kkraiqhf8JPid+r7D8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHf24aWyuRmknHhuchpTpSPQL1NfkISIirfuIg4a8jJeanq0K7Y
	l/C8g8iYLORU+n1Dv+uymnn/jS+eVLenh7xANydwvgZxQEPnyTbQsmeUjp52nnYBp1uCGW5Ox1L
	C/4Iu86ns0IyBHjLz42QgHGgqqFYfILDKM47tM+rI7Y/X9yib83iIhtYj3uS8KgqJcb8=
X-Gm-Gg: AZFdTZfS0FTArD1dlnzaotG3+aqDxMOgcSEwU/DCzxdr8eHDmqzepAV3HvTu9t5ReYd
	ZA4/u5p+cv/Q4TLrAYLZYgTXtY3zuSffLNuBQYCUSpntkgeIYQXzxCVrSm72L7mYW+8/f4XbLEe
	C1bo7RwbSdLYCRbRJuWAWK7SN7WPMuZQAcw/z4XLhRVLvGfz4lNQEnUMyW37Z6cJ8Ts+LeP5X+f
	1yvlyI8zmwbpRVs8AkzH4WotjSzeHxbec8k2bCkkm5keVBb34Tl3jnwMkrvBhc9plErVrjaeDKB
	UlQkIvUfy5l9Oi+U3sKfs9zwzvqDjeYeKeaJXj0Ilmg8uidvM5COXgra6gpFC7seerjmTIjj92k
	b4DBCNA1h5FuEqMC/WVofQhkP6k1kS2uK+cN9Yi+Ua5TFwDSuqecjNoC0tGrbcyfW+v6avlh44K
	anQ/ND9v4fK9dlV7PvFfKT/6yJl3cCCrxRog4BvWo6rq12WSVPSnlOU8FQjmeEZ3HT4kL+rink
X-Received: by 2002:a05:620a:44c7:b0:951:ff81:1d8e with SMTP id af79cd13be357-95627a356ddmr2936060985a.2.1798405473400;
        Sun, 27 Dec 2026 13:04:33 -0800 (PST)
X-Received: by 2002:a05:620a:44c7:b0:951:ff81:1d8e with SMTP id af79cd13be357-95627a356ddmr2936056185a.2.1798405472924;
        Sun, 27 Dec 2026 13:04:32 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3bf6ea53ce8sm54280991fa.5.2026.12.27.13.04.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 13:04:30 -0800 (PST)
Date: Sun, 27 Dec 2026 23:04:28 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
        Valentine Burley <valentine.burley@collabora.com>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Stanimir Varbanov <stanimir.varbanov@linaro.org>,
        Heiko Stuebner <heiko@sntech.de>, Daniel Stone <daniels@collabora.com>,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-rockchip@lists.infradead.org
Subject: Re: [PATCH 0/8] media: add CI for V4L2 M2M decoders
Message-ID: <uwf3ct2fciitunzlejxwnbenocmtqnhpyvztux7sdziwukq2ie@4ingbfp4xzt5>
References: <20261218-media-ci-base-v1-0-61d2f4bc3964@oss.qualcomm.com>
 <4dff9af9-9066-4c49-8303-fbb9a7e5584b@oss.qualcomm.com>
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
In-Reply-To: <4dff9af9-9066-4c49-8303-fbb9a7e5584b@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=T/8Z3PKQ c=1 sm=1 tr=0 ts=6b317d62 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=e5mUnYsNAAAA:8
 a=QQeLAh7waIJTev7zmgYA:9 a=CjuIK1q_8ugA:10 a=IoWCM6iH3mJn3m4BftBB:22
 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDA4MyBTYWx0ZWRfX9WthnvMRBEIP
 5m2CWlaEN/1ZpHExdULOe+r2IM2RFpgw59iVtiCsUX7nhf9LyLG7WZSX1DbgUYfXzznHYLIFksb
 bie+hh8C39X3yN3eoOWgbc936OmjidZqR9as2KfcrDu+SFotwBdol9MSuwJ4x5a36hOaCn8u1RO
 IAmMCct7YoXQbX2qxKG5h7x46evqzmTloqNqsiXcfxtp0ARpBQm7j0CsCGp2jiKf4qDeQYdKZFz
 8RoV2irerCAA5a75bkjmUXnMPy2sns+ITgFM+/m5APkIsVNhf2qh876cGsNu7WGD+BdKYTFC4mF
 oWFFG42mDn9raYK2Xl5IbSo4bg8H9f1MXv9qUT7wmv7G2c9d0EblmgXYLBGpWjlRgG3b3tWumA7
 /JIpKOKk7srZ5PATyykuXlqqKuR5m53YVR30o/kuZW3BdArKas7JbjkhLzSHYd+BMqBBZyGpPza
 Vj2H6KlZYLkjJ6J6BlQ==
X-Proofpoint-GUID: kk8Sgk59XRjoo27WSdw6AWgalqeKAG3E
X-Proofpoint-ORIG-GUID: kk8Sgk59XRjoo27WSdw6AWgalqeKAG3E
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDA4MyBTYWx0ZWRfXwP2IqpdxtgvL
 6m5/z3LpA/EY5UCOmlYimEnLX2RxX79diQSvdRx+uRdIgJsKE5Tq6DUbFpP/zSVxgddkz8PMLte
 0b+qnnaf2RbiN+kYQt/kK8XewYYg5TQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 adultscore=0 priorityscore=1501 impostorscore=0
 clxscore=1015 malwarescore=0 phishscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270083

On Fri, Dec 18, 2026 at 03:08:52PM +0100, Konrad Dybcio wrote:
> On 12/18/26 3:04 PM, Dmitry Baryshkov wrote:
> > V4L2 M2M decoder drivers have no automated testing on real hardware, so
> > their regressions are found by hand, if at all. DRM has been running IGT
> > on boards in the freedesktop.org farms for a while through
> > drivers/gpu/drm/ci. This series does the same for the media decoders: it
> > adds drivers/media/ci, which builds the kernel, boots it on boards in the
> > Collabora, Qualcomm and CI-tron farms and runs the fluster conformance
> > suites through GStreamer and FFmpeg, with deqp-runner comparing the
> > results against expectations kept in the tree.
> > 
> > Each stateful decoder has two jobs, one for GStreamer and one for FFmpeg.
> > Both fail the pipeline on an unexpected result, a firmware crash or an
> > IOMMU fault, except for FFmpeg on db410c, db820c and sc7180: there the
> > firmware crashes at random or too many results still change from run to
> > run. Stateless decoders only run through GStreamer.
> 
> This is amazing, thanks for pursuing it!

Let's see if it gets any feedback from media maintainers.

-- 
With best wishes
Dmitry
