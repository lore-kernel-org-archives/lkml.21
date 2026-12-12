Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797099163;
	b=1b3t653h4ry53XF77zVfy+J2nQlolNGm/hwhRh22C4LoYtQ/bP9vo8jbHz3ZAq3M9k8U
	 avPxuBdK/3VfvoE/00PVoaOP0ldDO5EKwRNQikiC3RcU6huIP61gq93V375g5nlIMcp+s
	 OoONyUubpZA+qixH8QpUqhVwQyul+diGwdPFM8TqdpLHi0+tl58aWC9mNi0CrfV4aI35N
	 NmeHHjh/xxmQS5OPWjfCX6AgbpSzuc0Vo40NJnndkDdwX9w25Vqj4MRT1Mmq/UV1VYqNu
	 09qq0MRe/JUr4c88M+z6bcuvAHsO02EL6pUL8pmpr6o2vTfcjAEUCiPWiBMMQeCT3bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797099163;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=lkiYfF4GMc3d1POj1KxBaWt6OMKGv5hGGIAY4YEY2Bg=;
	b=YOpgM2H49kGxujRXj2vstIX9OX9YEVW/Jc/En2hd/M0wQuC9kVGaRCP7iB69atPg+5PE
	 Jlwct1o/szhqOECKyHCT0UnlrYfPxQczAOsRjtdCscCM0P+zXKRifZ6FFXhLt6ollPv/x
	 Hu++hokK2jYvzFVgguNCJ+BDGYdeB7lckZtnGhZpII4GIf3uTAbWaIr0W81oa+gTIuc5g
	 m6+U07eYDCKrB60d62jVykQeUZ/N6oPC2auK6kva5wTYe/PPNf2TTW+HJD4Sn4Od0Lj6w
	 Zm2UxdI8tVSBuVSDYSEOdVsD81pfyQVcWSd/xICdWUxDAeBpfLsd6sAVscl5kEmB34g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iTr1dBRz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Fy8Gk6y2;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E34FA606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 18:12:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E34FA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iTr1dBRz;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Fy8Gk6y2
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BC58Wdf3027562
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 18:12:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lkiYfF4GMc3d1POj1KxBaWt6OMKGv5hGGIAY4YEY2Bg=; b=iTr1dBRzZOBRFWeg
	D6ZszMOBzta0QVw5jQFWwxIGgh82igwwkY8kFpBprFqvUnPH5mykbEGxuQr2CYWs
	zQG74yromET/mpdf8XCPNg7FtIBW7OqciAC8c6+Ji1PwAjVl105vN2+SrxW3Kzwg
	g+J9Drdc69UfiyOAsc5NlA6W7gISzpWz32OAYzizS0KA5gGkKRklSZUA3nUSgbKo
	FvbGT08YTujsuDGmhgbui6vZiw+XuWUZY2i9ktQwWa4jU6VZnGXf6vSy87iRnx2T
	jNjv+ZVL5Ln/rTvG0HMkqp2veFydwhYLo+HvNuEhquY6/bMFdF6S9YbLpFP3dKCZ
	kDTPfQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgykv979x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 18:12:42 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-544019b1831so40401381cf.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 10:12:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797099161; x=1797703961; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lkiYfF4GMc3d1POj1KxBaWt6OMKGv5hGGIAY4YEY2Bg=;
        b=Fy8Gk6y29mka/L+EvsYHUiZtzbmf1/K1+vhjlp5YYJFyk2yjTEO+xshTwh4unWb0LV
         6cUXXCojPQfyQ01aAf78aWR7ticuFuaR1NtVkoPAWVwwrhmoFGftR4igfMr+zAlzRjFi
         u25F42SMErNMciGilsw19Be+k6g5cHacAyVviRgcCaT3BfdSzJXjE51iGfsHJG5lC8Lh
         4a0GgMsicXLSGYyDxFDYB2JXLVR/qNwJ72F/bLrwVPVgLXkdmLG4u3nHgfzlbamygNsK
         tY+NfkN2oYdjsMvLLM+dvstzVdLpd7OYG5YBYCgx2fotK96Z8fmKDdkk9zwVZBR7/2Xw
         kf6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797099161; x=1797703961;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=lkiYfF4GMc3d1POj1KxBaWt6OMKGv5hGGIAY4YEY2Bg=;
        b=pxF5D+MGxvshjQWaQ/J8gCG11T/PW8fh4QoKuZxivdsWOrh4EUjPEbhRUyf4V/zMEp
         OwJuDpgTMoPVIJHfP2zhKxKR8jC180gFqskRg7nRlomFBOMescYK5m2L7wo4AKanqZBT
         ru3ARn/QWp0oKHXvKh1A1KxV/fOPR8M+hesFpkc6+kBMKeXGzwFV2zL7J+i6fJhA7/6W
         AqCkmcn/tIRsD+0rV7hvCCHsnqSQ5gl7ivxIxhasb8g1K5l8l+JSyP5X0jnU2jIFVHdC
         M64AWeFZZ6fiZVw/jpBPaFqISgvXToDJo+oYZuCBvinABGZv3eV+OFET8ZOJVfT+9EPn
         /Uxw==
X-Forwarded-Encrypted: i=1; AL+hErFkrE0/CRTSAU3PB9r1bpQ9f0sM85qpmAyc3K7aiQFy39iXK9OQ8/D/mgLph/6u4Gqdd2g3aTELam3mV8c=@vger.kernel.org
X-Gm-Message-State: APuU4Z8XMQxFQcYY1nzpHdhi/J4wiKlTgz8vbU032fpyfYjONiFDgZ1c
	uRUN8+R2BoKxDGydQDzCXkhjHajFRc/srbeADDTUQy/1c4i1AtHcVC9cO1DjX9gSy6Dcnwf0GmN
	G4ZMljuj958GGhxOUeAfFNYbegZncKmDxbuUzZjHLhka2CRA3UHkbJmTZ8PL6r4WOZFw=
X-Gm-Gg: AZFdTZcl2RwUc7Stfj9urqjP7HkJatMsZ3D4yH4GJRACb/Lm//hR8kZMfo77/u/Htma
	DeVxVkny3pReiptSdn7E3WF0saRMY4YjMv3j7Iux+5ZrrgY3OHQFSZhzCNiLh3rpQzAbuw5A4NB
	QZ2jQBDEkJPooRW1qhqQjzsoSXCuMpF9ksksdB+5flGms+J758HdJ2b2hB7FQs1WXLajs3qEnM6
	8/26SzHs3VlsWlAapMh/rLQb45UH0q1I5qjYOx7b7EHTAL5EfBk0hX+dcjgy1KIXvCY2ytiXkCs
	PGhX6+LnBEsLWT/MwwVIaWLNgvOpiAxe6dAubs8ku6uJRyha2rkH4Wi6kWu9hrq4XA6NHCR9sfD
	sRU1aHkgRBCn4ZyL6S/wEYEoAHDYLRDWvKqdd8TQqRZmHfnWyz8j3/Ak3K4y+Zs8fryJ51MGHLk
	mz/ooqVOT3gy6fTe9Lg5Cw3t+BoMbn291Aa0as6uE0WBlvybcAwRKU7VVT4P3Bjw==
X-Received: by 2002:ac8:5992:0:b0:535:2794:851c with SMTP id d75a77b69052e-55ea9d94f9amr32104841cf.39.1797099160912;
        Sat, 12 Dec 2026 10:12:40 -0800 (PST)
X-Received: by 2002:ac8:5992:0:b0:535:2794:851c with SMTP id d75a77b69052e-55ea9d94f9amr32104501cf.39.1797099160451;
        Sat, 12 Dec 2026 10:12:40 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51ae13c7esm235174e87.11.2026.12.12.10.12.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 10:12:39 -0800 (PST)
Date: Sat, 12 Dec 2026 20:12:37 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Nicolas Dufresne <nicolas@ndufresne.ca>
Cc: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil+cisco@kernel.org>, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/5] media: iris: sort out the 10-bit support on HFI Gen1
Message-ID: <irlapietufglwspmz3r4cgkgxoyuzwh5uomvvf4kdyyu7yhhog@ukcxbeibfbej>
References: <20261206-b4-iris-gen1-10bit-v1-0-a01a8b901ce1@oss.qualcomm.com>
 <55da4e709ffb199b2e3e661cc81459de0b7d1261.camel@ndufresne.ca>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <55da4e709ffb199b2e3e661cc81459de0b7d1261.camel@ndufresne.ca>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA3MiBTYWx0ZWRfX+YtOU44nfM6Y
 Ynn7c2VlAGVhdeoXuljnJ8oAOCT75iP8m5RrRpdeJaJtZ28IdjYCd2jwcF3ecCeRM6ah1tfeBRj
 uMHySwWNUpow2aAM8UchqVtPJOz4l9g=
X-Authority-Analysis: v=2.4 cv=c/8+0h9l c=1 sm=1 tr=0 ts=6b1d8e9a cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=8nJEP1OIZ-IA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=sG__LmZMd8-NzKpndacA:9 a=3ZKOabzyN94A:10 a=wPNLvfGTeEIA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: RPX0AtPVsmJjpgFNGHLiaBzn8IV6boV1
X-Proofpoint-GUID: RPX0AtPVsmJjpgFNGHLiaBzn8IV6boV1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA3MiBTYWx0ZWRfXzKQbSJoTK5H/
 zT7He6MI51f9E1//UF8J/iKbw1+0qPCfw2EK5QqpGOHvbPwLsGCR6eNVQQtDJZGc7dFROQe5KRX
 pZgPfgPyavEBAvQJGSGsK9vQlNwXeeLQVfAinVKMxOfy5bZCvG1XyV6F3LykgxgPdNDxYpBV5WY
 5fOH7rq3b7/G0Hh5MlRg1VC9Jwls2r4aBodriQnn+SbixntcRFK21rTriFc8UWHz0VQsTZXsuK4
 m8sp3m3NocnsBPhEai5aOEcMb8/uNg23BXMocxi4uwkXYmMy/voLFdgavDpiQiT8nxIaZVDnf+D
 F7+8uigoclMHoa1yXEanBdjy9Uv4UnqfaGmKk1uEOS7GYqkYq1RXUMZCIMcm0raWE9j1IDFRLtz
 KPmTLU/CECkXbEg69ARFH2uviYhlVpAQJ5NJAeb+OlOmUYZNxd2pU8NMkDqsrVKGfpWms68OAsd
 PvOoLahJ2oxnVmO2DXQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 lowpriorityscore=0 bulkscore=0 spamscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120072

On Mon, Dec 07, 2026 at 10:32:45AM -0500, Nicolas Dufresne wrote:
> Le dimanche 06 décembre 2026 à 01:09 +0200, Dmitry Baryshkov a écrit :
> > Implement missing bits and pieces to properly handle P010, QC010C
> > (P030+UBWC) and NV21 on HFI Gen1 platforms. 
> > 
> > Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> > ---
> > Dmitry Baryshkov (5):
> >       media: iris: give the gen1 encoder the visible frame size
> >       media: iris: decode 10-bit streams on HFI gen1 platforms
> >       media: iris: add NV21 encoder input
> >       media: iris: size the encoder buffers for 10-bit input
> >       media: iris: encode from P010 and QC10C
> > 
> >  drivers/media/platform/qcom/iris/iris_buffer.c     |  4 +
> >  .../platform/qcom/iris/iris_hfi_gen1_command.c     | 80 ++++++++++++++-----
> >  .../platform/qcom/iris/iris_hfi_gen1_defines.h     |  8 ++
> >  .../platform/qcom/iris/iris_hfi_gen1_response.c    | 34 +++++++-
> >  .../platform/qcom/iris/iris_hfi_gen2_command.c     | 38 ++++-----
> >  drivers/media/platform/qcom/iris/iris_venc.c       | 91 +++++++++++++++++-----
> >  drivers/media/platform/qcom/iris/iris_vpu_buffer.c | 36 +++++----
> >  7 files changed, 218 insertions(+), 73 deletions(-)
> > ---
> > base-commit: 3191063649dbf7c0d0b768e1f3655e4c5fc6edb5
> > change-id: 20261125-b4-iris-gen1-10bit-fdf18085c4e6
> > prerequisite-change-id: 20260708-iris-vp8-8130cdae989d:v2
> > prerequisite-patch-id: 626f96eadaad3cbdbb42fb21afbb1bf84deb3c78
> > prerequisite-patch-id: 4bf69def16b7dba300d296532d15e98e249d3a2e
> 
> [ . . . few hundred more ]
> 
> Seriously!? what is this based on?

I had an older branch tracked as the b4's base-commit.

-- 
With best wishes
Dmitry
