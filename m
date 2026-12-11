Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797014269;
	b=0J4Dthy2SaLHD8HJj2OkQL2VzSAVQxpMnmaa4SP7cOLG/OFuijlQon+H5ii+aofuS+R/
	 ucibdAWENRSeI9CTRpjlNfucNBnkHCo5TuCFJKGpz8jJC7oNHoYeMRWfcnts3ITNpsYkl
	 wtvVI/BQZg8bXZ0KNaE01wHIj5IOt7gEl/j7qChT3DTlgvtuox8oYKRAuQmcacWVyanqz
	 UsQl4hYVZ/PPdUh2I9icnZMTtBuXDyQ4gJ6jfNAYbhUCGrK8O5f6REvl0X+QU1q+De0bp
	 lgDQ+9Wz7Ua0v4+zXX36GoGKDRCFeCAZCQdaSaRhkUAeS2G4tQTAC8dDbvoF+/NLdxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014269;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=He9v0ddyuTxrmnMR5oNf7DDwOnjmUnGMuh8Kd+n5sNI=;
	b=NLvUcNMLXsm1wq0a+cBvf2fIR8bP+t+u4gso3S3hgFnU9uNBTnYeMDWszugfTihQFNJj
	 NVdh0S0dtkzEhMNGP22YtARqVJ9k4/5c7Ye8jQGVgKA1G7nqNC7lbFtkpB5pUYQPDc3wF
	 admS8yI2/L8LZFByJOimxLp66O1JvxKaC0pzoQNKX19vUWoqgO4EtOAEGHmzrQ8rufc4L
	 Zx9fQI9dpfotJTV7uVPzklEmiS4e5hVbxTeD67DRH1OCr2b7pMas98zcUg/bp6cDEYLL2
	 fe7QBblOJGgkYrNGRdoR1Hvuwy27asWKDPpGtLCHuSEF3pRQ5fKm1gZuBvQxzFk9EQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KfKn66Uh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MyyeI3Mk;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31B0A606A32F
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 18:37:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31B0A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KfKn66Uh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MyyeI3Mk
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBHsn8p3591906
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 18:37:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	He9v0ddyuTxrmnMR5oNf7DDwOnjmUnGMuh8Kd+n5sNI=; b=KfKn66Uh1SbGpoAQ
	hr7LaqhWPdUEe+jpaG0KNr/kXEo1SqRB4oJa7QSsVrUUDYk88utnvtBU2k6XJBXh
	52Xy06mq3Dvjh0gP8RKunV9atwv8Zpz4lCwmcgD7B7DamRbwrhp+y6dIu7YhBA34
	Pfuyo0M9L4CfTh8oLtY9w50F39/AiyuB7QHxWvooULo87SaMCg7IbcQ5U3bo354W
	9Mmuo0jY32KMUWF8PZGHggyxtDFegi8NBV9VT5oM/rwnKla/kr8dQLlALG2PpxoT
	pccvXL8lmc9IqTvkMhQxPmgkSk9HN8f0nxSh+1YwggV4Afl129NU95O8IgaCLret
	MyHsCA==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgp0985e4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 18:37:48 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55e411381aeso19187621cf.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:37:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797014266; x=1797619066; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=He9v0ddyuTxrmnMR5oNf7DDwOnjmUnGMuh8Kd+n5sNI=;
        b=MyyeI3Mky4zkinQXGDF9jtdgXt/dYqogZjj6yNOZ2T1CGhAWoUtbqvaX6RTLOVn5OA
         p+vvEcSlzTd4XoTXr0uR6ZbpaiPkXP6dI7FsLsZ/EYjnWVMDbGK79/jU3W+35zBjTh/B
         WeSP6fkcVLA7Qc39SWMXjV/QcF/GFXRr/C1iCY76xoHyaGZR7h99fSRXIqV6KKvRfTK0
         GFwAhZ1ohCKVzH1hBvvGFN1mb2Urv+pqsrymkjUtcRVFBVKA4JiVt6j3QREl7sqW+Nxy
         6E5QlMmtnswH9zCTtqnNpZLEqSNaHPmzH7Ux+tPjwrqGFPpgSsdmGhqSRSADAiU63ql9
         02HA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797014266; x=1797619066;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=He9v0ddyuTxrmnMR5oNf7DDwOnjmUnGMuh8Kd+n5sNI=;
        b=greZYVHbAHEwzjkEbSe2v/bybFCJvm1XhVgUaDkfAat7ytcV0KLtEiyrX7yxU1P7AQ
         yIeaWlIVYjeDjrkIfNKIBeaPrVu78+ZLCMxsSZ1YoZ9dRjezPYpB/K0qwPNddoUO7Ymu
         k3CF+ufHtMbCjO600+SunSncZDUIw0LRkZECVHyOKAni5KW/PQyzzgM9rtlawrlpZR4E
         h1a+yxOf22HwvKLiJ69gJa4Zys3ckd2QD0m3Nrr8d31gVJcNWVd/OVEPCB1VALa9zGcn
         2vjzFqOQquAl29VdRX5HM8vYTnDKJ5lo03AEMtr1gOjpROQBOelAYLtoHAJEmKiD0D2r
         bazg==
X-Forwarded-Encrypted: i=1; AL+hErG9393AXUN0LB0tCOXrxXIi6UshmKobEngY7VCZhiLbohpNSBThCucd8rjzt20KZlD1FX4r3IbPHfFcofo=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Wv7y7vja68T/FHH0slcvmQK9KC1mrgi8D+sco8ACayKf8c0rS
	4+RT3BlwqWy8siZILnjPXtnCnup8dR66wH1/byVFnjUFkvb8bHesqscHMPszMZIg8egifWnrzBg
	n74pIfnUouGBa38Itc10SzlMo521d5rBoadORtG76fXCVpbywbAMlBEk/GBEpq4FnvCM=
X-Gm-Gg: AZFdTZdpxo+D3Dx8TnyphZz0O8IPLyTlKWrxArNrJNZCtZnerc6dk4Qodj6T1pAZC0d
	jQKFHWFMrxZXLfqmMW2qZqYjEH2ZwXuij6ZjOQwYJYPDU9JoXqA6aaCtmr9RDnPtcQPupBNb+9/
	b9qWO/bb054qgks8YqSyRdCl4vDbkig+zypTHXBj8PDDdXfniAeuKLYwLvAAdLvmHdWmxbdSYaX
	VGHj3iSpOtNVwNYLKJMTmaqebnoqjIepACvzJ7ECNCT3yAhunofDebON0vue4SRNTAH8XloCJrC
	04cctJDflbSty1MdmfWoLR2K9AUjdm3MMtV93/lgRP8kVpAHyu1NvxwqaYXY5FgEHPx1WgSyInI
	WbaXN0Clq1d/LUKQHAGvsVNDHiVwV5QrpoPezaqBmWaGv0MROnH8DAHlV40R5cVVl0S26Osae0J
	c6mU3l6uGZ3XsvTkNyoHcLFWl5Fts5A9Qt7cf/fyDgbKVB1zEbkU/ztsesX/8N1Q==
X-Received: by 2002:a05:622a:34b:b0:55a:5056:d3b9 with SMTP id d75a77b69052e-55e990ee911mr63622751cf.19.1797014266534;
        Fri, 11 Dec 2026 10:37:46 -0800 (PST)
X-Received: by 2002:a05:622a:34b:b0:55a:5056:d3b9 with SMTP id d75a77b69052e-55e990ee911mr63622261cf.19.1797014265897;
        Fri, 11 Dec 2026 10:37:45 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c504a67e41sm671539e87.83.2026.12.11.10.37.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 10:37:43 -0800 (PST)
Date: Fri, 11 Dec 2026 20:37:41 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Rob Clark <rob.clark@oss.qualcomm.com>
Cc: Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        Bryan O'Donoghue <bod@kernel.org>, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        linux-kernel@vger.kernel.org, Jordan Crouse <jordan@cosmicpenguin.net>,
        linux-media@vger.kernel.org,
        Nicolas Dufresne <nicolas.dufresne@collabora.com>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Robert Mader <robert.mader@collabora.com>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Tupili Krishna Gowtham Reddy <tupilikr@qti.qualcomm.com>
Subject: Re: [PATCH v2 5/8] drm/fourcc: describe the Qualcomm UBWC layout
Message-ID: <rs5t437t347kz4adrmcy5wiogldszqyc2gmj75gevwtlpwoks7@37oetntws7dp>
References: <20261106-ubwc-format-docs-v2-0-82949f88f030@oss.qualcomm.com>
 <20261106-ubwc-format-docs-v2-5-82949f88f030@oss.qualcomm.com>
 <CACSVV032apuRvawudR1ZhPPhHYH9Pkur0JHruN3rVcRBD9A_qw@mail.gmail.com>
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
In-Reply-To: <CACSVV032apuRvawudR1ZhPPhHYH9Pkur0JHruN3rVcRBD9A_qw@mail.gmail.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA3NCBTYWx0ZWRfX7+RW5qoPVqcK
 kVE0Q1/zdNn50P5Oc99oHDqYajZ0X2rj03KqjRhTmgGBqpKAUWvyAHgnlHD/r0EJCfJmLuLaIfy
 wuYAvFMUJ0w+Qf1+B8dRxyIfRQXr5mzq8acf0rZRodAG7O3lPk+4M8fXSXTFrCYSF0tj4zyzTPf
 k8ZK7IYcQeVxhSyopgliZOqZuSDvrEdE+A3c1nO2hyWTpO9vTS+7Sz9o++cRXNsKCTMNYKHMbco
 +JeSdXQaCe2E7uBW/4vY72jnnByMJ/8sVEDr7XRfwfosVvl4R3mvPEXCB0vLVekIaBx+oKt3irm
 EcG1Ejw8XbRBSGm1HlBvpcNdrGi+PawFmTxncFsJfCRxHYsBGipc7ILWqkY+6i79U/y9SHmNtj3
 DmnpaEwvlc1P3NeTbMyxH9nUmc7Ggw==
X-Proofpoint-ORIG-GUID: VKs0OkVaSAXNdUFHl_-HNseCGuzMBd14
X-Authority-Analysis: v=2.4 cv=bsrZl0ai c=1 sm=1 tr=0 ts=6b1c42fc cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=nrNJsVwv3dqPWtM2-JcA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-GUID: VKs0OkVaSAXNdUFHl_-HNseCGuzMBd14
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA3NCBTYWx0ZWRfX764xpp9Z+Uc8
 ill/GOD/a8qEfR4CWnb9EB77WsXbLgVjFF0cd6iEcnKvTF5w/YW9JksTHGkCc4OsAT/LATqZ41y
 mSHMaPwEoMWqTykHCP3e6/5a8IFRcCU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 phishscore=0 suspectscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 classifier=typeunknown authscore=0 authtc=
 authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612110074

On Fri, Dec 11, 2026 at 10:05:18AM -0800, Rob Clark wrote:
> On Fri, Nov 6, 2026 at 5:44 AM Dmitry Baryshkov
> <dmitry.baryshkov@oss.qualcomm.com> wrote:
> >
> > The DRM_FORMAT_MOD_QCOM_COMPRESSED description talks about macrotiles
> > but does not say where the metadata is, what the pitch refers to or how
> > large the planes are. The msm driver derives all of that from the width
> > and the height, and the GPU drivers and video decoders allocate buffers
> > to match, so the layout is uAPI whether it is written down or not.
> >
> > Document it for the formats the display controller supports: the
> > metadata before the data in each plane, the tile sizes and alignments,
> > and the CbCr plane following the Y plane in the first buffer. The
> > display controller has always fetched it from there, ignoring
> > offsets[1] and pitches[1], and existing userspace depends on it: turnip
> > reports offset 0 for both planes. V4L2_PIX_FMT_QC08C and
> > V4L2_PIX_FMT_QC10C are the same layouts for NV12 and P030.
> >
> > The layout is stricter than the display controller or the camera need,
> > as they can address the metadata and the data of each plane separately,
> > but other users depend on it. The video firmware takes a single address
> > per frame and places all four sections itself, and the Adreno texture
> > descriptor for multi-planar YUV has only one address per plane, finding
> > the data after the metadata. Buffers shared with these devices have
> > to follow it.
> >
> > Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> > ---
> >  include/uapi/drm/drm_fourcc.h | 64 ++++++++++++++++++++++++++++++++++++++-----
> >  1 file changed, 57 insertions(+), 7 deletions(-)
> >
> > diff --git a/include/uapi/drm/drm_fourcc.h b/include/uapi/drm/drm_fourcc.h
> > index 0bb049f91524..2c9f56df64c0 100644
> > --- a/include/uapi/drm/drm_fourcc.h
> > +++ b/include/uapi/drm/drm_fourcc.h
> > @@ -820,13 +820,63 @@ extern "C" {
> >  /*
> >   * Qualcomm Compressed Format
> >   *
> > - * Refers to a compressed variant of the base format that is compressed.
> > - * Implementation may be platform and base-format specific.
> > - *
> > - * Each macrotile consists of m x n (mostly 4 x 4) tiles.
> > - * Pixel data pitch/stride is aligned with macrotile width.
> > - * Pixel data height is aligned with macrotile height.
> > - * Entire pixel data buffer is aligned with 4k(bytes).
> > + * Universal Bandwidth Compression (UBWC), a lossless compression used by the
> > + * GPU, display controller, video accelerators and camera. The compressed
> > + * contents depend on the UBWC version and memory configuration of the
> > + * platform and are only meant to be accessed by the hardware. The layout of
> > + * the buffer depends only on the format and the size.
> > + *
> > + * Each plane consists of a metadata section followed by a data section, and
> > + * the planes follow each other, all in the buffer referenced by handles[0],
> > + * starting at offsets[0]. Each section starts on a 4096-byte boundary and its
> > + * size is rounded up to a multiple of 4096 bytes. The metadata holds one byte
> > + * for each tile of the data. pitches[0] is the stride of the first plane's
> > + * data and must match the value below; all other strides and offsets are
> > + * computed from the width and height of the framebuffer.
> > + *
> > + * For a width x height framebuffer, with subsampled planes being
> > + * DIV_ROUND_UP(width, 2) x DIV_ROUND_UP(height, 2) samples:
> > + *
> > + * RGB formats with 2 or 4 bytes per pixel (cpp), one plane:
> > + *   data: pitch ALIGN(width * cpp, 256), ALIGN(height, 16) lines
> > + *   metadata: 16x4 pixel tiles, stride ALIGN(DIV_ROUND_UP(width, 16), 64),
> > + *   ALIGN(DIV_ROUND_UP(height, 4), 16) lines
> > + *
> > + * DRM_FORMAT_NV12, two planes, Y then CbCr (V4L2_PIX_FMT_QC08C):
> > + *   Y data: pitch ALIGN(width, 128), ALIGN(height, 32) lines
> > + *   Y metadata: 32x8 pixel tiles, stride ALIGN(DIV_ROUND_UP(width, 32), 64),
> > + *   ALIGN(DIV_ROUND_UP(height, 8), 16) lines
> > + *   CbCr data: pitch ALIGN(width, 128),
> > + *   ALIGN(DIV_ROUND_UP(height, 2), 32) lines
> > + *   CbCr metadata: 16x8 sample tiles,
> > + *   stride ALIGN(DIV_ROUND_UP(DIV_ROUND_UP(width, 2), 16), 64),
> > + *   ALIGN(DIV_ROUND_UP(DIV_ROUND_UP(height, 2), 8), 16) lines
> > + *
> > + * DRM_FORMAT_P010, two planes, Y then CbCr, 16 bits per sample:
> > + *   Y data: pitch ALIGN(width * 2, 256), ALIGN(height, 16) lines
> > + *   Y metadata: 32x4 pixel tiles, stride ALIGN(DIV_ROUND_UP(width, 32), 64),
> > + *   ALIGN(DIV_ROUND_UP(height, 4), 16) lines
> > + *   CbCr data: pitch ALIGN(width * 2, 256),
> > + *   ALIGN(DIV_ROUND_UP(height, 2), 16) lines
> > + *   CbCr metadata: 16x4 sample tiles,
> > + *   stride ALIGN(DIV_ROUND_UP(DIV_ROUND_UP(width, 2), 16), 64),
> > + *   ALIGN(DIV_ROUND_UP(DIV_ROUND_UP(height, 2), 4), 16) lines
> > + *
> > + * DRM_FORMAT_P030, two planes, Y then CbCr (V4L2_PIX_FMT_QC10C):
> > + *   Y data: pitch DIV_ROUND_UP(width, 192) * 256, ALIGN(height, 16) lines
> > + *   Y metadata: 48x4 pixel tiles, stride ALIGN(DIV_ROUND_UP(width, 48), 64),
> > + *   ALIGN(DIV_ROUND_UP(height, 4), 16) lines
> > + *   CbCr data: pitch DIV_ROUND_UP(width, 192) * 256,
> > + *   ALIGN(DIV_ROUND_UP(height, 2), 16) lines
> > + *   CbCr metadata: 24x4 sample tiles,
> > + *   stride ALIGN(DIV_ROUND_UP(DIV_ROUND_UP(width, 2), 24), 64),
> > + *   ALIGN(DIV_ROUND_UP(DIV_ROUND_UP(height, 2), 4), 16) lines
> > + *
> > + * Two-plane images are allocated as a single buffer holding both planes,
> > + * with the CbCr metadata following the Y data, so the CbCr plane starts at
> > + * offsets[0] + Y metadata size + Y data size. handles[1] must refer to the
> > + * same buffer as handles[0]; offsets[1] and pitches[1] are ignored, userspace
> > + * should set them to the CbCr plane offset and the CbCr data stride.
> 
> On the GPU side we have one pointer per plane (so two pointers for
> semi-planar, three for planar), but each pointer points to UBWC meta
> data, followed by color data at an offset as described above.  So
> maybe for the last para, wording like:
> 
> "For example, semi-planar images are allocated as a single buffer per
> logical plane, with each buffer containing both metadata and pixel
> data for that plane.

As I wrote, this would break Venus/Iris. There the firmware expects a
single address for the whole image.

> The pitches[n] is the pitch of the pixel data
> for that plane, with the size and pitch of the metadata derived from
> that.  For fully-planar (3 plane) images, the Cb and Cr planes must
> have the same pitch."

The patch doesn't document 3-plane formats, but I can add it.

> 
> BR,
> -R
> 
> >   */
> >  #define DRM_FORMAT_MOD_QCOM_COMPRESSED fourcc_mod_code(QCOM, 1)
> >
> >
> > --
> > 2.47.3
> >

-- 
With best wishes
Dmitry
