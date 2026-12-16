Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420303;
	b=E3vq3YQQzpE+ShrA3aHmS5uFln4rMD1pOALE+8Cy3WH89HAWjRes4Yv99lDU1BQLVq/q
	 Lf/zHpVWvI/6ueb8s+thgOQSjbR/jtaLiRlw9Yk0FcrLhIf1ORo1jcxKt4nJNw4+3/T+5
	 DvdEy3RDZUEl2nNpejGVpZB8qZwYf4Ntz5Zk7x+fUZk+KBkWs1H7COBML1yVpmKBLFazB
	 Jy/ys3LEVTH4TXXNft8BuZG4Q31vLP22j1mfDoWS4lS+Ed3YUlPLHPnvEcohGywxLwKBj
	 oELE/XdzADkoTPYbhAiC1PYojAUo99UsPnziYUoZQKuXg8+40vu+OiBZz0d3JjNMTMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420303;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kVGUMxom/N9IxGhADeqve2D3qiOQthY/s6br+cqwGW0=;
	b=T/klwKPVS0FHZbTKOOprOOGjT7DnYt3+K6TYBx2lHKPHFKxiEIKWNRtZiaRPjo14ICG8
	 pjWL4ORqvJdFd/tJIgRDm+i5dhOP9thjAYJxAGtF9HnIld+iC0Yngn+0svvoYs1eFKr8m
	 ajlT1wjTNS606f1/rmeSbIv3fs5BPv81tqywER/bnNCPqSn4ae6zUZCgDG29fqr70hTfp
	 6FKMINfHqu8mlyNzhzYJ+pBo7N0a7Epx2gmOGST/rJZUAxd/UHh9eO49fIefzIvocBAHR
	 EJret8OSXdONm3y2E4rbULpxJrr92eBAA3vqcvpblm/77WWkp9Pz0hSVqk+b4QyjprQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="fR0RSi/R";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MeuWM3gs;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D99CE606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 11:25:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D99CE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fR0RSi/R;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MeuWM3gs
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG9XJYU2646131
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 11:25:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=kVGUMxom/N9IxGhADeqve2D3
	qiOQthY/s6br+cqwGW0=; b=fR0RSi/RUIB+omktOQkRUxNRU5Q8e81lBJsXt06J
	JuxRMXkhvSnl1q57A5+SWFNy3AS/KuP8+8rjePnvnwQEwP/dmI90qtcDQHcf6RXz
	775BEZq2wViSjEL7LtwnfV4k/PTVHI5uPjmKh4b1uaQHswfmrV/CfacRfviwAMAK
	wDH1KgQP2DatM7BFPm9UDzzRFgZAWebGy0rUHkoMTIyV7ESW4fCbmIDZQWRP1Apz
	rk+kph8PjnEsYgZdkcshqQYwaa8b6GF9Fio362C9MASmKkLzaNdMZaYBxBxu/5rc
	yeq/USdP1tP+jpZ8LnnZgZf5J/XkFgIGLJFWeKEbJOxqTA==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkr46gky1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 11:25:01 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-536720195ebso3938921cf.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 03:25:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797420301; x=1798025101; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kVGUMxom/N9IxGhADeqve2D3qiOQthY/s6br+cqwGW0=;
        b=MeuWM3gsG7FM769D43W5kQpiKRhWRnjFpV7+3kMQ/k+HKY2+B7/Z+Mm8uSR+eebMYe
         9sxjVfoHYN4f3uNu+iZOQ9URZEWThO0DHnhwEyZ82usclto9xt96Aws3O1KE0IEBz11J
         SVKueMEkiHw0QPauyzE/G9Jn+8uJg3Qip7WnKipKk14k8zohBXOINaE0iezym+zzwLSL
         LjYrf7XjvNpQas/Q0rBtyzxyZ/AAh0bzHVyBlnhDUO8omi4BTb8CuQTzI8hRlbI3Wdt3
         fyR6Reg9jy/LSVhopL0cazGY55ecB1zyzv0CmGuBdiNSrOk406IfVpi3LY3fg9Yi6XZJ
         XFqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797420301; x=1798025101;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kVGUMxom/N9IxGhADeqve2D3qiOQthY/s6br+cqwGW0=;
        b=mwIyh64rkU26VeF4fjTmBS7tT8iAr23pwgEo/tGVw4hXJrZfBHvqi4vMHkJR5FSDRu
         LPyQmdIJNJ/34Q0GQUTELXrsWYMdwATA+HTN2/sekZtNdX4ZdGnMF+76k4LaBz9xFJFG
         0W7D3lrbSKlJnpAdxlRzV0pfRmSIc34lseWlvYJzT5302Uc94V5y6o1yzL760oT7godE
         PETSql7Jhn+Ssem95SfbxQ4Lb5eewOojdht8Skd4g6UO2LBzMKHwDGp/RjgxK7PqjQhu
         gY6konAL0xQkDytocCqYgUVpKMOzX7kv7XUjPoKPLZpOh67DaVhk8YsW1ZSpHznqXOFi
         SWOQ==
X-Forwarded-Encrypted: i=1; AL+hErHmDd9ZNnV9VJW+zqcuM1mI8E2teAQI2mO2h4+iLg6UBQ0lxgM9i8OGYNy08zaYm7HOCHn/NELziWy6ZKo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHgAR8317erYBBb64+XFaeiW0xFmeNn+CA3CQ+J4KUWXJi35gmf
	KEW+DBxIgP9YqoQi4dFZZSRj1RUcN9qQNba0Ribgo7RPtwRdv6+8jAFVIX8sR8CLBkmFjWkWB2W
	+CDKiFPwrgpdfOCYKjBalM0KPloFnjFycsgYy6lSaNhTJheVZ+UYY0ixoN2K2ZNMwzxU=
X-Gm-Gg: AZFdTZeFoScKPIgc6jP8F9OsO+tcVvnMp6quHKD7W6nTgYNaxOlKfh/GFFPHXgSbkID
	eEWSSjJHCumhWOIDxGBdGvJkwm5v2tLMpvXNQ3T1tO8275vDq45aRg54XUgw27SkWHKjT81puQB
	brSLon4N0w0KDQY71AyCPFgQxEYAw3HQQpeY0na3yuk58B//0hn3ueQf52SUfGCJEzyjxPOXUkE
	VADQByqV5ZtxlupVjcZPOIBnvnbfSrStB9Q/3LWhvMtq46NQZlnbC6vPVWbijNxImUgD4Ae1aH0
	y+t8NE3UGo+vGCVVR1r13AgwY+qCUDSJcy4SO/VqdxkLKoJtlJpa6QtiLgrrZa5KcAwhAWHiWEj
	zFK5Aj2rZVzzi5hAVJBwIrEc4L2p1WSIghz4Zt4Ejg9zXIKzrLVDp0Yq8HEoAKcsZdfDSiepCVT
	ILm0mA4wWDei93qpoh9NKdouGkPDQkr/ty7dKZwNkReer11rlLGPP0vL2a+tQwuDpVPk0Iz5ZS
X-Received: by 2002:a05:622a:17cb:b0:535:70b4:3f83 with SMTP id d75a77b69052e-5603dd1d417mr35828951cf.73.1797420300622;
        Wed, 16 Dec 2026 03:25:00 -0800 (PST)
X-Received: by 2002:a05:622a:17cb:b0:535:70b4:3f83 with SMTP id d75a77b69052e-5603dd1d417mr35828511cf.73.1797420299936;
        Wed, 16 Dec 2026 03:24:59 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9df374c7esm5795991fa.38.2026.12.16.03.24.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:24:58 -0800 (PST)
Date: Wed, 16 Dec 2026 13:24:55 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Luca Weiss <luca.weiss@fairphone.com>, linux-arm-msm@vger.kernel.org,
        iommu@lists.linux.dev, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH 06/12] iommu: qcom_iommu: support non-TZ-managed instances
Message-ID: <zxkhd3uytuswubndlqs6racplzss42ri22schi43moeyhi5y74@mlgaoepn54sl>
References: <20260809-msm8974-iommu-upstream-v1-0-87f5cd492560@oss.qualcomm.com>
 <20260809-msm8974-iommu-upstream-v1-6-87f5cd492560@oss.qualcomm.com>
 <08bc7c0c-4e15-4e76-8ed0-34dbee36a6ce@oss.qualcomm.com>
 <a2fy6smhao73nr4od6wo443622ym5exlj6qp4nb6wdfzgx7nkb@35a3nyftkhur>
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
In-Reply-To: <a2fy6smhao73nr4od6wo443622ym5exlj6qp4nb6wdfzgx7nkb@35a3nyftkhur>
X-Authority-Analysis: v=2.4 cv=V4roQuni c=1 sm=1 tr=0 ts=6b22750d cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=WnQ_bxl267RmYzO9YWkA:9
 a=CjuIK1q_8ugA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-GUID: j0MEwu1603JBfzUk7SDBldxhnSwZb_Jr
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NSBTYWx0ZWRfXwjAMv3cCcuZx
 cmA7gTsug5GEO+rvGTC4ObQm4HTrP1yXo91UcdJOLyWagVk2EE8S8Pl0wqG9VlC6aqe3OOQh2/I
 LgvFanvyaCIIVnGFrFl05lg4Bos2vmc=
X-Proofpoint-ORIG-GUID: j0MEwu1603JBfzUk7SDBldxhnSwZb_Jr
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NSBTYWx0ZWRfXzpGK7D3Zc+xW
 CtXc/ARw8dYocj3P6AsyTxHtmWBcoJqTw2WhUEjS4ygPYHoMPMW9lW/Xf4fVMX0joH3zmMtoAD3
 plSnj6uo6UD3bn25x6jxUSYequ9GtrR6fc10v9IqriAUN+oKVQzMcfjNckN0YA/A6c/awtV6CSr
 1iYlbi8cO4R5o9IBWGA+GP9X9kiteyNmLMLvYOSU6dfiosn3ntPiyvl+C6jw1FQvXjeaSZQ+1R6
 V6TFYMYwOnTAeQgU++thydcA0u8HX1zORwPxQMkA6PGO0nS6lDw//TVDz26fH5vSrzPvgTHNlf2
 XyB0wcfSkzABPtCjh+4PQSuTYy25EiDCYP5IVtzj5ZGs6p1IMNV0g9wS7QNyNXJ5qJ6Axmlynpz
 YXtnWQYmVU8lqY0vtxT2wAoWzZWxGDN/gh/OMbmtj/R0RI/Q/smVzlg9QWkpe0SEkg0V0XBeEV8
 dA5zZ+b7nenMTj4msag==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 phishscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160045

On Tue, Sep 08, 2026 at 04:27:52PM +0300, Dmitry Baryshkov wrote:
> On Mon, Aug 17, 2026 at 01:40:43PM +0200, Konrad Dybcio wrote:
> > On 8/9/26 10:15 PM, Dmitry Baryshkov wrote:
> > > The GPU on MSM8974 has never been usable upstream because its IOMMU
> > > cannot be driven: unlike the MSM8916-style instances this driver
> > > supports, where the secure world owns the SMMU global register space
> > > and the OS programs just the context banks after a restore_sec_cfg SCM
> > > call, the MSM8974 GPU IOMMU is not managed by TZ at all. Nobody sets
> > > up its stream mapping, so attaching a domain leaves every transaction
> > > unmatched and the GPU faults on its first memory access. Verified on
> > > the APQ8074 dragonboard: restore_sec_cfg is only accepted for the
> > > secured instances, while the GPU instance exposes its ID registers to
> > > the OS (IDR0 0x78034404 / IDR1 0x10000003).
> > > 
> > > Add a non-secure programming mode, derived from the downstream
> > > msm_iommu-v1.c driver. When qcom,iommu-secure-id is absent, reset and
> > > program the global space at runtime resume instead of calling into TZ:
> > > clear sACR/sCR2 and the global fault state, invalidate the TLB and all
> > > SMRs, install the per-instance stream mapping (SMR/S2CR/CBAR, with the
> > > downstream MEMATTR/NSCFG/VMID/IRPTNDX values) and enable the SMMU with
> > > fault reporting enabled and stalling disabled (sCR0.STALLD, matching
> > > the downstream terminate model). The stream ID map is per-instance
> > > configuration data since it is not discoverable from the hardware; the
> > > SMR index allocation keeps ASID == context bank index, which this
> > > hardware requires (downstream msm-3.10 commit 4d92ea10aac3 ("iommu:
> > > msm: Use CB index as ASID")). Also set CB_ACTLR to redirect cacheable
> > > requests to the L2 slave port, as the downstream driver does for every
> > > context on this IP generation - on MSM8916 TZ owns CB_ACTLR, so the
> > > driver never needed to touch it before.
> > 
> > At this point, would it make more sense to retrofit this atop
> > arm-smmu-qcom.c given all of the differences vs 8916?
> 
> I'll take a look.

I gave it a try. The GPU SMMU works with the arm-smmu driver. The only
concern is the VFE IOMMU, which can be either OS-managed or TZ-managed
depending on the firmware. But, I guess, if we ever get to that point,
we can let the board select the "hardware" compat string.

-- 
With best wishes
Dmitry
