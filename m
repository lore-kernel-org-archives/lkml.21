Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797426659;
	b=aKuwyuw4H6nyAxJObzHvwisnedBnb31k5MmD7/W/j3yEBjcxIg/EnBy/VcUPOJxyr0NU
	 YZtxSrYcPXMzSiyeB8Nv3VR2kEJLUG0j25GjS9kA0dLXrmUrTTAhIMFdNQvieZBH3EJmq
	 Z4VVSA4JoknZQ25ceaFz7mVRNZxEt1B6V5ddgFeH5SyE3YprApwbEnR69IVWJ55Ob6wDS
	 V8Dt0t2QeXIAFolkMAix/6cPpp5LZ0QyIHFbPI2rfA4XkajQtshUDnjUoZGzi8NkK3W11
	 6/zbLqrpPY8enu0dz9M4yX/SB7D0eVsrXbnHwkM7+fLXjzmfdfATtNzeyPyRxVpTfaA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797426659;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:Reply-To:From:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=eBKZeFwBXuHLiEaOOmjJrhE1WTa4hvSO96NW4jHZCOI=;
	b=GP8ks36cN0Y6etPZjpzz+q3uGryo7Nc6k2pIDslf+o6pqrx64U8SQcjILg0kwtXQ7XZL
	 x/HWMut+y99nN5KeyY9+I7bXFQFSH9T19S3u+po5P1rmsjkGurw4lr9+iRv9zMxwuRY+d
	 f7MvfY2n8MTEYvuFGWtq5G5WsFlQH8ZzpJF+emVLJO/ZtcKzE1msWrATbxQ8+Qq+65vjC
	 vvzGCTAGYb3ZzqS52h/cLDFha8x6W7tioOnL07jdoJZwoHHIr6XZihrtbRcc1TZ2O5Pyv
	 sFTWzS3OXraDADtBn3oUGUenCZHO9uQ/Sk8teNomj4almHdvYPjUD2sTPBo7RrvznjA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YG499ABx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iCV1BpRL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 368AA606A321
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:10:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 368AA606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YG499ABx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iCV1BpRL
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbeq0259670
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:10:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:reply-to:subject:to; s=
	qcppdkim1; bh=eBKZeFwBXuHLiEaOOmjJrhE1WTa4hvSO96NW4jHZCOI=; b=YG
	499ABxMIgaMacCrve+L2yse1shr0Oz8k8lBNSSyj+EfP0fstyZr6fCR8t6r6qe8w
	dchm+j4vvBNNXTJs9V/85kZ8HhM/jmkiXMl4TKYAUgZAE+sxbiQuJGTYvG5sy8Oi
	r8NcR8wOTb3v5FWVy7zgQeZfguoIrPoRP1NmaODFyvWnpquTBPcXyFMs5x8pq3B8
	9na1uN68WsyUNsBCDZQeG1DAzkDuX1IcPbRe3o2wf9huTPuSVaKRWSpRjDomFh6/
	lnlhLxtfPIaRBY09bzJSpp1ZsAfoMOT3uuOxSZIBFzkRdESgyGxNar19THe3b6Ls
	0DZLZxEVm6j9V5++JoyA==
Received: from mail-oa1-f72.google.com (mail-oa1-f72.google.com [209.85.160.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkrd0gvay-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:10:57 +0000 (GMT)
Received: by mail-oa1-f72.google.com with SMTP id 586e51a60fabf-45eb9967696so1991842fac.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:10:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797426657; cv=none;
        d=google.com; s=arc-20260327;
        b=mORdraw9MjSx5RI0lhQI3ov/HbNmmAz33sakICZUwPIaBOZbLjilAOvrHiseE7hLXP
         Mh7mpNdj3zjyKF2xee3uH8YBk17vBX3MX55kzK6ncBzGvcwLeRRRnlHPbJEGYUThIM1L
         TdqjDuOtONlsyjwfvYUwxqdeat/MC5CZmarHhepRW6Yq/ivJ2UsCu6mp9PfW7wuZZJC0
         hp1zpQodtlZHN6oeocfGAKtKL7u58N1UIh+CqDXHvK8LPnkUSzFU+PkXqUla/L9t18wE
         IZBZoGdMQuN3fW3vgw0xhzKxxah/yt23fnjzpH1QIF0lYSJgApTdJeYJt99yKefFtqY+
         APZA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :reply-to:in-reply-to:references:mime-version:dkim-signature;
        bh=eBKZeFwBXuHLiEaOOmjJrhE1WTa4hvSO96NW4jHZCOI=;
        fh=MJBVGHvYzA1nHdO/XLmZJy9AKpgxkAaZeA4cv7am2gc=;
        b=MwTcqPf91wNvNzUhXX1Ck7zKA6UA10STzTP/mNUd9vqTyft/QSGo1FVw0kJxa9r/O7
         JAbbzLjqG+2fFKqUnXvHiW87cKMsqZMBlMgNMwIVS0AjJ2UjQASzJCdv3jgwC87QChKH
         8TFFYXkqUouelORwr5ggNeuAGIXtJ4RBwsBMq2paegVubtp5b7wNULEYITIL+Id+gStL
         DpRExoul2dkmNeW8uvIOPcc3Wgb5RSfKC175az4VyUBxnO88ZLQJQg/H1R+fMF6z1tIS
         x5TarmLGPX/gTXt/DzzLCKAVTsm1OVqMrE/eLdFEt0nyfCLMyRdtZ5gTVC8o4Vn3NgXH
         mu4w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797426657; x=1798031457; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=eBKZeFwBXuHLiEaOOmjJrhE1WTa4hvSO96NW4jHZCOI=;
        b=iCV1BpRLeBhmRVHVbyIoOQfscn6hHmLW0UYKz2B5mxyf3r7gvUC/Qzn5wJQ7+T/wWL
         Kyogz2fvXHS62204uxeJciwUcCqNw2MhjwK5syKd4VUGApIj7BL6Gw+2OCJMiBVbtpZe
         lhuA23NVpyVdHAzJSZjVcdmNLi3dwyLJZmxHAZz+AmggReulxPpIcERKkVFQC4hfeCa5
         0Gin+zE979P9yN8D4a4TwjKMiTpW70jfHS18JIEBCPci3wYyUSr6V6in60E9Zv7O9I74
         K02Qltx55qzEbseavBCQFlglccHnPoY8OsgIZbFdXQZdCGFjvWLJ3O3a6u3IYkqnwB5f
         GjKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797426657; x=1798031457;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eBKZeFwBXuHLiEaOOmjJrhE1WTa4hvSO96NW4jHZCOI=;
        b=yUz296MRgmtyu3idQQSPBi/9RMgu8WV0184+apvXYydaEo39LCVmgx+78JO+tAo4lK
         o3jzLsekNMKiLH6tqIHy9meZcy2fIckYk0rjimh3KFmqcnIavj9PNpwvzt8zzPqavL3R
         MYa8lb5oQP1Z5HmGt3E0QZdsKg2UVnJYbx4geog6FCTVMg4yr69E9pThwaRPF4270fU7
         GdSfrLG02orRsfqIcjwcqIDTNA3QoYElOJAYD1amuQyIVF3JobmQa1mS/nh9p5NPaRoo
         T9nCZ47YvkNzYiFIk9QQn39qRDoTpcy+1L4CpBcOgxaK/ZMrea2EKnLi5a72UtnWHzOn
         zkrw==
X-Forwarded-Encrypted: i=1; AL+hErFlTTR+2Oh5MsojILXmPUCHygjrHUieUnTXktlnOvUKeIjC6264ggDflAE9yVvxKyBlfh49q6rbep2Jvdo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGt6KQTjc7NboJ37j1WUFp051sIPCIkXEKZURxGAdnZ6jrU3Xtl
	qrFEGrqw7VcCbDJtMLkO4CUxLKDu1U0fIMcE7Xe/ihn7uvUxMlrIfBZwIXJKJmzZ/pCRROmUm7Q
	R40IgEXqmcYnmjLHPGgh8a5t9o1C/dHCS9hlrdKtoXcU651eGIH7Kun6cJm6dsbhL1V0FgCbAuO
	MKCAiWeysAfp7AV7xuOoVQ88PbXPJI7uqTvU0Mcgfu6w==
X-Gm-Gg: AZFdTZcydWEVxvURR/ZR2/b14opA9a1CLaR79TfNJkDHumXLcSu48npWdMYip8nV4MP
	JFGqt8qd74gjd7l7vxqbMMShtK6ZXFM3OF2HT6XN0qG/HFz/uBAZqkeZWCLCrUofSK9VRDL7GSR
	M/52qjIMR07PgCXGLtbnqb8j/5NvthLaGLio3djdhC6qW8DRXKGxgYeqYhM0eNpcDxaI0ui9Ya6
	nUWcLBwVvKWjThahViZqcMDlYtJKKL9
X-Received: by 2002:a05:6871:341b:b0:4ad:5c5e:5e79 with SMTP id 586e51a60fabf-5092234f80bmr1580611fac.17.1797426657292;
        Wed, 16 Dec 2026 05:10:57 -0800 (PST)
X-Received: by 2002:a05:6871:341b:b0:4ad:5c5e:5e79 with SMTP id
 586e51a60fabf-5092234f80bmr1580591fac.17.1797426656836; Wed, 16 Dec 2026
 05:10:56 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215223743.233144-1-robin.clark@oss.qualcomm.com>
 <20261215223743.233144-2-robin.clark@oss.qualcomm.com> <8e6efc73-9f17-455c-9323-df8823199e2f@amd.com>
In-Reply-To: <8e6efc73-9f17-455c-9323-df8823199e2f@amd.com>
Reply-To: rob.clark@oss.qualcomm.com
From: Rob Clark <rob.clark@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 05:10:45 -0800
X-Gm-Features: Aa3M54pWl1-QjMu3o_GlV4nwWIbMkr4RZOVY6HMCnWqGVEBijVYq1x2XsVrogS0
Message-ID: <CACSVV00fhY5S0xgk4cp++FcRP4L6X9aa1cLeewh-yMfcb1mgyw@mail.gmail.com>
Subject: Re: [PATCH 1/7] dma-buf/dma-fence: Add cleanup helper
To: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
Cc: dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
        freedreno@lists.freedesktop.org, Jiwoo Kim <arpe1618@gmail.com>,
        Connor Abbott <cwabbott0@gmail.com>,
        Sumit Semwal <sumit.semwal@linaro.org>,
        Philipp Stanner <phasta@kernel.org>,
        "open list:DMA BUFFER SHARING FRAMEWORK" <linux-media@vger.kernel.org>,
        "moderated list:DMA BUFFER SHARING FRAMEWORK" <linaro-mm-sig@lists.linaro.org>,
        open list <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: eZuayur_ZJ4NU-WUHpeHYG1CkRoqvN7q
X-Proofpoint-GUID: eZuayur_ZJ4NU-WUHpeHYG1CkRoqvN7q
X-Authority-Analysis: v=2.4 cv=DaWCOftW c=1 sm=1 tr=0 ts=6b228de2 cx=c_pps
 a=Z3eh007fzM5o9awBa1HkYQ==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=zd2uoN0lAAAA:8 a=EUspDBNiAAAA:8
 a=KYGn5dTgTlxWiKzkOHAA:9 a=QEXdDO2ut3YA:10 a=eBU8X_Hb5SQ8N-bgNfv4:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1MiBTYWx0ZWRfXzyZOEUaGhbR+
 mzLZQ5soTlCWwWnmPXwRxvTusfqMnuGLTa4h9IXtuJQH+BTDR9c+cPUfPjDnQwQY78YLFHOzGqF
 5VMPWnOgM9DXc5dO7mxTSn1Asz+9Vus=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1MiBTYWx0ZWRfX2g95tRjWUtSz
 P44yG8q3Kf3EA1YpuYfNmcDQUKU2W2N7MymU27/eiTZy7MkVDxdCSO5Fctz8pcQzteAiQ7vcxm8
 SMESUV2gkAnJzbx1l4RTgzsinm4hg6t1CeqRLhvjAoufLVuX7n0RKd2Zhsq51tLTyJ3y5XmyN+x
 wTlPhxFxj3vu0Vjb2uapzeWAGJCRe4yGN2ROla5r1YcOSHrlLDLTpL7i4TeG1+FonfH0V9Gxd/B
 tBSPtANrci++ZOLlgSfo4Qbq6pxqyWii1bE+dJWkoKjTs0RrMGbi0TjzTXZiZ2WCeU4IuEd5xTI
 +NBEifzATZ9yVFRA9BChXZsXnsYRIbKqeQ2QdHdad/aVw192uLMP4nAFOT+BO6oYI+R8zflRwth
 5ermj8e8W3VF3r6jr/y4x4N7cqD7ay3tvoPnCM8xwnEKWdS41dLR8/GWX2p+iDZ6bPOfzyh5nBb
 Q1hrS8n4uB6PQDeDnrQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160052

On Wed, Dec 16, 2026 at 1:57=E2=80=AFAM Christian K=C3=B6nig
<christian.koenig@amd.com> wrote:
>
> On 12/15/26 23:37, Rob Clark wrote:
> > Make error handling vs refcnting paths easier by allowing a dma_fence t=
o
> > be annotated with __free(dma_fence).
> >
> > Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
>
> Reviewed-by: Christian K=C3=B6nig <christian.koenig@amd.com>
>
> Feel free to merge through drm-misc-next.

Thanks, I'd kinda like to land it via msm-next/fixes because of the
patches that depend on it

BR,
-R

> Thanks,
> Christian.
>
> > ---
> >  include/linux/dma-fence.h | 2 ++
> >  1 file changed, 2 insertions(+)
> >
> > diff --git a/include/linux/dma-fence.h b/include/linux/dma-fence.h
> > index dd07d128adc3..93c04555495c 100644
> > --- a/include/linux/dma-fence.h
> > +++ b/include/linux/dma-fence.h
> > @@ -311,6 +311,8 @@ static inline void dma_fence_put(struct dma_fence *=
fence)
> >               kref_put(&fence->refcount, dma_fence_release);
> >  }
> >
> > +DEFINE_FREE(dma_fence, struct dma_fence *, if (!IS_ERR_OR_NULL(_T)) dm=
a_fence_put(_T))
> > +
> >  /**
> >   * dma_fence_get - increases refcount of the fence
> >   * @fence: fence to increase refcount of
>
