Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797595111;
	b=SEw5R3xXPQvOSpSFtkQvliojzA9chU/gRTlSAyoyd422ry7m8sBEW2xVsspX6V4SU1b4
	 u9BE3h7yWeqfprbgJTv4zJ4WsWWNnokwIVDlnHa7qfoiijG4oQ6aER8u4/J9PFtpB00Pa
	 Z8+xoFyAKFDY8j8Xya7VTc1ZM+/Un5DvtGzdIslD85WFdfH48MtR7TKZWrCdODPrQcCX/
	 4c4sTsbQcOtFn0g0OBFDBziR4i2tIHG8X/UoOU2gS/eOsw7rgEW2MERJk4RF5sdpBuMvy
	 +Rfd38hhoA67IYx+IeeLQ++zuE1wHj9uGZq35aBv4gY/CsuOKBDjEUvfpXmJIRkQ5xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797595111;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=LC8XQOjbC3HUw2y/Sw5R1F6lDoUVcy+OQ0qiQe/SKC0=;
	b=D8+UzEyD6ahDZcDlF17faxihH4qj1IQeo62/XICM10VJBhdz4EwQWAyUpNApPKJMAptx
	 sraxNKqc5rd0GgmM/HS/WF+1yUv0yLs4QOMbtZtHwb+wkdlvLGAJNt6Vq3hV009hW8wUq
	 1wutiI2f4CX7eN38LNwnBLcwRlfdORPd/Ocgb4m+GRSu4E8k3hGfwWGlOiWitkaLPk4Q/
	 g2lcJ7vjMsV4vnNjHKsqnz9rr/qC8ecr1SU/izswBWk4ozu3VRs5UGYaPATWOOil8RPCA
	 e+/d4kldPIrzQMzj936tq1WjZ4bkvcD0IyVK0Kd4/IZSfxUUEqoDhB8vkWa2Ii1vVZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DNi07IoE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DlEGswar;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 925EB606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:58:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 925EB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DNi07IoE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DlEGswar
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfs772436753
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:58:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=LC8XQOjbC3HUw2y/Sw5R1F6l
	DoUVcy+OQ0qiQe/SKC0=; b=DNi07IoEhi7L7r+G2/rMQxb7ZWMMn0tu5gD6BMPx
	KFJtuWLXjvdA4uknsRPfPiQFYA22X93yIX7t2bjJdPAjwHaCoSTjLDC3S9IAMy9P
	MjXZkEC7KXQe0FAn7uxh6tqNcyHdxC0V0ho6KTzaUqgUfCk0aiTkMpeLYB041O0A
	yzWm3EuGIlV/XF3Re3SiNGh7Zc2l0puodwBQN7ViI8/3zAxRtlOwO9YQXALJTEr0
	9hDKntSP9UYhJrHY2arJSyNAuFW3RPg0g8ducrwfl3WJ93MpiZnL3RKSwKGWN0Uv
	NZjjgYsbnf3EMaI1FzJrybd1FjFRGZVVmTvIcfNh51bTcg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmt4a2fuj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:58:29 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-946038e22f5so455347585a.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:58:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797595109; x=1798199909; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LC8XQOjbC3HUw2y/Sw5R1F6lDoUVcy+OQ0qiQe/SKC0=;
        b=DlEGswarupTD573T0WQRUzB2sRvxkXWBtn8tV0pd/TD+AH2m7LPkWB7Ckl84jaigK1
         EdDrhN+YbOzwNLI4MwAZk6JricgmdW5cdtORuamCwh93LEAm50miE8TZwwnuvTdzOo35
         4rMxOwBryld4dXzd+36z6CzOD09BL/BlYRN8Ifr74Eofmmvck4FRSIO6q+0DyPHSbQez
         /ynKvZ79HQzdKYJj3zmvwwVXf/Bk4TjtgcSFPOmHrqtx/QEauozYvKb9hSLEiZbjSW0N
         xiRj316pQhrBnlL6hDLj/w/EeZX1SvrAq0iRUjInlx6cOxUuChKtL5sLKr3UUChHsRb/
         bSxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797595109; x=1798199909;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LC8XQOjbC3HUw2y/Sw5R1F6lDoUVcy+OQ0qiQe/SKC0=;
        b=WFVl5av/l51DThfCatUrs41JVYqsGUQ62Pz4Q/W7K0pMGxcCejboeOWSM57bbo+LeL
         lLhCyrgqZ+aVa0W33ST8fDcBtKWW11NvmTq/tITTzfZ2PgupcIf+rKElZAENaKx17Bey
         PjLNXVGoeKHV9j3eKCxJXkCFu6+/ZUExDNLrVwMAHVXkkJKfxdzeJrV7c4fDMEMMnRIN
         mZVp9ZzKt5kDcYO3nMXqN8K2WwFyHUPxeCj5rCHrOYtwrFLyuVekDrXT+l+AjofyUXI8
         OX16tgHvY94VYdl+oFvC2FmMcOkH9/MKlHtRoPOSxis8uUdEQtwavbH1BI61VduvPryW
         OG/A==
X-Forwarded-Encrypted: i=1; AL+hErHtWfGiCtEFwrjzYoGB9cJUTGon2fKynC1lyLumUq1oJkFZxmXomsyab/lhzB68hJctWAPpxpXRuya1yv0=@vger.kernel.org
X-Gm-Message-State: AB4q+uF3eKJFj41eni5CFeDKStkh/5GUTVXYyQo0Zf8TCwOVM5vIGG3q
	AalCt0jRGJd14Iccc+hNgryextdbJlrhsBtE5vgYx+7y8fxAn/aTXnmQgaFVHhL3NObKT8ghPf8
	VG5eN+mtl80tcSs4UKpyn6KJfD/mDP17/CPsZo3jhwY8kt+rm5nCxsJ6CorYhupkdOhU=
X-Gm-Gg: AZFdTZe20/N4gJz8zIiMvVftO0gQrWUUdiZpU8lGkbI6pwagC3frxoaKs5pe5n4peFK
	TFEYdLrcOFkbHutiZDCpf1nwQKhVwSTAqSCFyG630WiPh+3Bqk0KpiIrcmGXvoPiOcVN2yFAOBT
	Dt1omtXxsAHWuq7IGNa+knffZnfqX8djdy2RHgRLJq+mXL/qR8ufPhFRod5D6Np/cw6oit8WDBc
	JTX6AT6+JRBWvg2SscDnZqta+YD4svpvMwccx6raZyXUdhg894lzi6UHTmUfs6YMUUzCsdFY9xM
	7nBod+MR7kOCgzfnPlC4M+oC/9S/rx9FTbNGCuUaj9f1G233vlrsbclnVpRFI/zoYoOJwfJFwuz
	aTjOtspaq7scKEDEunsF8WmC8lbmsfeMtjbLSWw5z5vombAu6Lt7ND4uMOy6I9MWY2eHKnRS6EF
	nnRAKddAeFKEtQJSHvgbqCuvsHCxeY9vGRWNXPw0+GxbPEsxnLklgsDfSsaoM8etddaVmsOC/K
X-Received: by 2002:a05:620a:c42:b0:944:2e2e:69cc with SMTP id af79cd13be357-94f12b9fbb8mr932609885a.49.1797595108929;
        Fri, 18 Dec 2026 03:58:28 -0800 (PST)
X-Received: by 2002:a05:620a:c42:b0:944:2e2e:69cc with SMTP id af79cd13be357-94f12b9fbb8mr932607385a.49.1797595108529;
        Fri, 18 Dec 2026 03:58:28 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3bb95f581e7sm10464501fa.9.2026.12.18.03.58.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:58:27 -0800 (PST)
Date: Fri, 18 Dec 2026 13:58:25 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>,
        Robert Ijtsma <robertijtsma@gmail.com>, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 08/11] media: iris: boot the firmware without TrustZone
Message-ID: <7w7bsfi7hkghrnfjksjk5rx6eas2l2xjzt3dehdlagrxpqacfu@niarv5bbdxrh>
References: <20261218-iris-sc7180-v1-0-2600d5dd35b2@oss.qualcomm.com>
 <20261218-iris-sc7180-v1-8-2600d5dd35b2@oss.qualcomm.com>
 <b1a6ab31-2cbd-4edf-828e-648c63741e92@oss.qualcomm.com>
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
In-Reply-To: <b1a6ab31-2cbd-4edf-828e-648c63741e92@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=Kf9HIgYD c=1 sm=1 tr=0 ts=6b251fe5 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=7xvfk6xIyVwDMuB2cygA:9
 a=CjuIK1q_8ugA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfXzR5TYfUVsPWx
 U9VcMSWjh7P7e8+2xD8IbO749sfkhiPYaJXsHBtJEau8LP9yaN8bPI2if6CGFvcDXqICsaZnood
 0yJbP9Jeg0wkF13a0hn4DCBZTslJQC16971CcT2NDnMLjhmQg3rYf9jrHEl94yVWooMy2U4qCnd
 BgFvf0zlim4riOqMuB63mngUIdIFKLDao+HrOHF2fAYA7RJ6Ln7Q1gl7vYcfaPGj8VS+xe8vwDI
 +MgYWEiMRwCzNkEEwiUTTjCc06RgDcxJQZZInHPbtQpJ+8EAOFM//kDcPGlS5GvV/Q0TjedEgDY
 6hHK02m0nupxllKFzpbAVzeOADLB1FJXv0axqfbBDRdOQq6y8fbCbBHEChwGMz7orMRAzB86sJi
 +TAZMYt0PSkABBLqBDg2X4zDHuD93fa1/hDjS1rFU7eLr+0YY0j4/+UiL2q8PUAGagRhyLjJQqO
 yYwPMludkKH8KtBW8Kw==
X-Proofpoint-ORIG-GUID: 5JiBMefKMZ3G4-fkr22xZW1n79mqOQc4
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfXx6QpAqJ259P2
 vtgg3j/D62BrG6irqZ2mP9hGrXoiabYmLVC1i9J1/pR/S12UD3M0E6ApkIpJeumODbCpd8CJBW5
 hRJjaaNBVkZthRxIddX5w29Vc08RHkQ=
X-Proofpoint-GUID: 5JiBMefKMZ3G4-fkr22xZW1n79mqOQc4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 adultscore=0 lowpriorityscore=0 phishscore=0 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180047

On Fri, Dec 18, 2026 at 12:35:11PM +0100, Konrad Dybcio wrote:
> On 12/18/26 12:26 PM, Dmitry Baryshkov wrote:
> > On Chromebooks (the SC7180 trogdor boards among them) TrustZone does not
> > authenticate and start the video firmware: there is no PAS service for
> > it, and the DT describes the firmware's own IOMMU stream in a
> > "video-firmware" child node instead. Iris always loads the firmware
> > through PAS, so on these boards the firmware never starts. The Venus
> > driver handles them by loading the image itself, mapping it into an
> > IOMMU domain of its own and releasing the firmware CPU from reset.
> 
> subject: without trustzone involvement, perhaps.. or without PAS
> more generically speaking
> 
> Also, this one should be placed before p7 which changes the default
> driver

Indeed. I'll reorder the patches for the next revision.

-- 
With best wishes
Dmitry
