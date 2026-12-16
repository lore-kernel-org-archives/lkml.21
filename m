Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797420502;
	b=dHE+0m6WkaNVU0qAnUoooakwsghcsmhuLSXsO1oNdvwhRs0uMAAisDUxfEUTBiSyWuHH
	 QQE+t6HBrIWeQounf8dd4CC7eXBHe8GILlmvB832ZdyBmNmLv0aylcYuUH3kUHp3Jwkkb
	 ZxJI+O/6mkCpjZaPjvu7NtcOqkV7Yc8VJIUiuykoEHQ0tiHE0VjxxpFi9gJwwaPm8jBQ+
	 QWkm0Ki8Ag+Bv4RqIq1T6FIczrmzj/TmL3hDsndnRFjIqhbQFysTy6hWXz9jWYOdCbKMh
	 ewm09hFXDInlFlrgd4mRbzJThzLp8MHYObtkdzLTjGpIKTsbZvDOfFz4e9HSHqnCY5w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420502;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zUwYZNxvGPXe26r/iGW6gP7bYoCBQAzNSLJKSp2Mrgo=;
	b=NwVm0XrNd46/nmcmYJaTkcUDHuNxLEDZWrbMpyY5LdLDQdBAzg0+3dSiFip4f7d7bMbD
	 c18twwaFYnNXeKliFd/8kJhccqnFXq9u3MCC4bQwekG8VI3WLJ9o5aaG96jAEKGj83F44
	 79ND7lsq0r7+ZeoFbbYOvjqmw2vHjrfuKj6XT4UchYyKnr4SnCSlgJIjS547+Q7nifo/8
	 CtyMZH1Zl8WhlRVJ0Lr+4wzvHBCXhbUHxD65oqXC4nsY2IIZ4hbwts9RhY2FBMbfhXolx
	 mn2q5qx7Q/MrvAUeacbOiCAhtiafOxSJYF7tWO6VqHA7SmZN6fDe53Gb/ZMAImmDEmw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DWFRtfmx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WYaxC8Qk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97EE4606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 11:28:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97EE4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DWFRtfmx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WYaxC8Qk
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8BCRS1558816
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 11:28:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=zUwYZNxvGPXe26r/iGW6gP7b
	YoCBQAzNSLJKSp2Mrgo=; b=DWFRtfmxwznkdseic+3OCy9puvNFaX4WhtcBOgHC
	TxEigF2Ca/IC88HDt09uGRGFUr68LTGeY98Cnlx6mU1f8YAJMAWbvJPK8GttPNRI
	7McM4hAaHCI+HM9Z1q1umL/XBXXE4jwl7tPM2lCJ6y7c8rHJG65HlAUZJvuNO0iS
	23yyLC2JNrerxdG28lQ0x2L4srrzV4Aoq57YTio/GlOD7Efnn5bVd33RE3K5JRPW
	0Xya0EObs6ayG7UCcRI4dCqR7waKC154FD4XedDsdRGedQKDWVIf0Qa79fDdcAMs
	ihLALpYzjxu9YoYkVzdGQTOirYPgw0Je0qalF2QnyDOS1Q==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhhjj8fk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 11:28:20 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f51aeea895so15072865ad.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 03:28:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797420500; cv=none;
        d=google.com; s=arc-20260327;
        b=WkbbEID+TG++Wq4ZBfzXjZX81WsxufjPfwV+ymYJH1f3JSNmuMZRqXpcPoQmoI+bTp
         bk6IX+1rr1GdXNnfSJnt22KByT4VRf8VGQTP+hP6gFIMlJERysnBK/3y9R5VgisCxJR8
         uVWZp1rA6RrRsL15jdFeZFJBuf435VyGckvyprJO4vmczUfNBqHDpOS4Ty8axaAM5c8W
         TLcZtQ9luWgkbIC1XJs4Yxck2owsM5uzANnoq8xTQQk5rdiGEj4el/TTc8WBlZsnq1qp
         vYwxVAcGw1CAhN2Mmwh5folsdQoL8YEYLDG3WYNyehECjJcvEpiTrVlvPmaeUOsm6gZA
         xMUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=zUwYZNxvGPXe26r/iGW6gP7bYoCBQAzNSLJKSp2Mrgo=;
        fh=pHpMFE2g6GwRPqgrKEkV/sNs2dtpSuMStqfPC493SHM=;
        b=FgsaRS43IoFeG8NT2ecfhhW6kMw6o5htfAEbh4WWQA+xFIFywGCxYQDJjycXOkCs9W
         p7DrgaqI3eGSmA7yviQXi3/vS0y/SWX8H9KDWUXkPkb/26n9dyvyljgcszZOeZqpHWfG
         PcJ4aGUkflRiPveyDEMA2cJat59iLk7lzm9jOU2IKKgqLsVxT2cW01fB7xCXfWJ8Q4YA
         FLiDZrYb5oyME1MT3XbfnNW5XJsi9X5n9bXZrfwHl36Jn2emwQqt7SpqXU18dRczIIr9
         mCYAdeHiSj0VbFUwJoump7eHuNIh2VSO/h4SJ7HeWTstuEbBcu4KlHOp8pQWPVBcRezx
         YlhQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797420500; x=1798025300; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zUwYZNxvGPXe26r/iGW6gP7bYoCBQAzNSLJKSp2Mrgo=;
        b=WYaxC8Qkn6L8Pho7yBArcOVfyyPXqDeqNqY2rPjC9rHSZ/gy2p/PMLgafqEiG2oLXZ
         ENp8P6xy/zDuDYIN3IQMxFIU0LYgRnqeg0u6PJd0fKaeCqNBlzfhOCDzMeDJZj6yubup
         MA2qLV90ASWDsrzc9hGbLsbt9tcnJIV7AFgGlh5P3mvaOqdRWtQ5thTPuwqonm/9S5Iy
         CcwXBzVj3ORWeJjmdOsTKI0EC4LpMTTdXX/Lt+de+IRHbMM8ptCqeYK22kTBFC5pt+0c
         JUn0N5Ns1i6KfGJxQaNv1+IzWKDQ5K05wVZCGyJ5AXoFad4fEXvwmSfCDBsYbvvkuFIJ
         JysQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797420500; x=1798025300;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=zUwYZNxvGPXe26r/iGW6gP7bYoCBQAzNSLJKSp2Mrgo=;
        b=X+7t2qrAYdZkZoVHdY0/YgHj+/pEK5Ne6VEt9L/qBsgNxWsaC1UjwRpY12w2WsI1rY
         1GUB4TkQgrq32IDmWK02QOQjQry6WnRb+48eeVEiKAx8dbZNYmoXKBryJMtngaF73yjz
         kjD0M0cT6yZmdsJtSnC7SFPjWVBlKcgfbVpoZAgcMk14FeU9971V4pxK27Zse3r/xoxR
         +oAg72bmEDjRtTYCaATRsphNijXs8eFK6tokmYnRX/xOmYb3oYxWgEEOzzuz9TxYfgk6
         7k+Irb7Bnx80k/92fIpbc+YDTqeoJ1vIo/SD0R8vvhdb7Mji1kIC3mC+1QLPJt/SHWO8
         4UoA==
X-Forwarded-Encrypted: i=1; AL+hErFpb1Eyx2VsfjJFdvX+UX0MeoSHFGTnsn3imLvtm1ZQW3cv73SPCg02TXilMB6C/q02z7uXfwwxu4xPqEE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGDONyiAU5zuAhFjfWP2dgTFsfbltOh9xCMZpSnxxUkk/yPuGdP
	ybkFiL6a/4BHekUU0eCaOWztVwVAVK7Ns7AR3WaW3fBV9rKyOTOdHMPDLsYJDJK+WD4E1cANM/1
	j1THqa/109pJB/LxqM2LQGBpQjJtdL5RqekbL0kirSgUQRkVr1T/Tl5X5LW8/Bw9e2Cw1x4oD5Y
	HE1gRUMxY7lBNuoPOLPO5saQp1FG1Azmsiad2hkBTjTgiyZKxrjKoc
X-Gm-Gg: AZFdTZc0SRTIUppVARpLq1rmEMIXWtbTr7F3AVlJ71UIaKWQ1DtmeX4FauDh/YfGH5f
	5zfomFdhlUyFnBWPrf1j8tDzOEDBWyBhshi0QKpwWyWGkBzO7UT/iUjcDLoR9IO4duINWGeGYNC
	tX0W1QCTFzyhWtq2ml+U7fuedIOMzxMQYQOQdDdUnWr058Rae+4dMeit15gIg8MH58BlPR+eBi6
	eEekdDZsg==
X-Received: by 2002:a17:902:f545:b0:2e9:cb4:b345 with SMTP id d9443c01a7336-2f5212bd83bmr24269975ad.55.1797420500031;
        Wed, 16 Dec 2026 03:28:20 -0800 (PST)
X-Received: by 2002:a17:902:f545:b0:2e9:cb4:b345 with SMTP id
 d9443c01a7336-2f5212bd83bmr24269425ad.55.1797420499440; Wed, 16 Dec 2026
 03:28:19 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260809-msm8974-iommu-upstream-v1-0-87f5cd492560@oss.qualcomm.com>
 <20260809-msm8974-iommu-upstream-v1-6-87f5cd492560@oss.qualcomm.com>
 <08bc7c0c-4e15-4e76-8ed0-34dbee36a6ce@oss.qualcomm.com> <a2fy6smhao73nr4od6wo443622ym5exlj6qp4nb6wdfzgx7nkb@35a3nyftkhur>
 <zxkhd3uytuswubndlqs6racplzss42ri22schi43moeyhi5y74@mlgaoepn54sl> <38d22867-839e-4f51-969b-9a208d0dcc63@oss.qualcomm.com>
In-Reply-To: <38d22867-839e-4f51-969b-9a208d0dcc63@oss.qualcomm.com>
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 13:28:07 +0200
X-Gm-Features: Aa3M54ogYn3a35TRI-vE6F6Zsw7pjWwlj0g6YR82fJqWYnirTXD5IdzKk21lv6A
Message-ID: <CAO9ioeV9V1h=Lb0=C+5aHa2w8ZzuLvX8z66Qjg=-aJxS2N6qRQ@mail.gmail.com>
Subject: Re: [PATCH 06/12] iommu: qcom_iommu: support non-TZ-managed instances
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
Content-Type: text/plain; charset="UTF-8"
X-Proofpoint-GUID: 2f0yNQ_k6oxrtU27stBS6GEMSgsEwyei
X-Proofpoint-ORIG-GUID: 2f0yNQ_k6oxrtU27stBS6GEMSgsEwyei
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NSBTYWx0ZWRfXwaaLBhjUuBxa
 BIq1Jn9yJczSR9IbmcjEfNqXp/WNhD4pFCNm4AcNOt/c2SKCUCQdPeIPap2wzvZ0rzB1R8qvtEw
 3liqWC2nukVZIaXhIoiN7zuy3Nd74LA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NSBTYWx0ZWRfXwOpKthw+KX/Y
 XyT8SbubGhUzKOdbvjS4gRRVErLaL8HKyRoqjP7TpOmgL3w2a1h1suWLZiea8GNB9ulltQcrPYg
 wrpY7gE1EkCKWgcLRjavkMZF7nQV2nIv8DqDA73GPABsr/1N8phqqzEgqaMGmQur3jyfXJPb7KG
 QWLmkqbn8nHayDxJfEcCF3MQAhsDxl6PTC9diaE0S9lfsBBnA7OAKLfoPWmc5rfKgkTMxmrsGWU
 huYgdXWhVqPai1P0NT0gKTm/Mg3906ySkewT2ElARsGc1jl7KMxTbClQe8hoT88RYLtGJ3q4FtJ
 /uJlsLkU7S6czsb8wJoUJ6oMLMNe2nDyppoNRTxIj+jsvj/8Jgo7WEULBNu4EKhVJB0ZXD69tOd
 H6fz2cqwMnV8PJ6F148dCdb3Bo7Y34oVw9Y/PeQ6TRCQ0S0b05yk5MVeYySQ7A3Ja97Zz9AhMX2
 AllQ/dfaRd50PmbWyRg==
X-Authority-Analysis: v=2.4 cv=M/bYuCws c=1 sm=1 tr=0 ts=6b2275d4 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8 a=0zv2oiG6yNYiaeWpi80A:9
 a=QEXdDO2ut3YA:10 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 adultscore=0 malwarescore=0 spamscore=0
 suspectscore=0 impostorscore=0 bulkscore=0 phishscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160045

On Wed, 16 Dec 2026 at 13:26, Konrad Dybcio
<konrad.dybcio@oss.qualcomm.com> wrote:
>
> On 12/16/26 12:24 PM, Dmitry Baryshkov wrote:
> > On Tue, Sep 08, 2026 at 04:27:52PM +0300, Dmitry Baryshkov wrote:
> >> On Mon, Aug 17, 2026 at 01:40:43PM +0200, Konrad Dybcio wrote:
> >>> On 8/9/26 10:15 PM, Dmitry Baryshkov wrote:
> >>>> The GPU on MSM8974 has never been usable upstream because its IOMMU
> >>>> cannot be driven: unlike the MSM8916-style instances this driver
> >>>> supports, where the secure world owns the SMMU global register space
> >>>> and the OS programs just the context banks after a restore_sec_cfg SCM
> >>>> call, the MSM8974 GPU IOMMU is not managed by TZ at all. Nobody sets
> >>>> up its stream mapping, so attaching a domain leaves every transaction
> >>>> unmatched and the GPU faults on its first memory access. Verified on
> >>>> the APQ8074 dragonboard: restore_sec_cfg is only accepted for the
> >>>> secured instances, while the GPU instance exposes its ID registers to
> >>>> the OS (IDR0 0x78034404 / IDR1 0x10000003).
> >>>>
> >>>> Add a non-secure programming mode, derived from the downstream
> >>>> msm_iommu-v1.c driver. When qcom,iommu-secure-id is absent, reset and
> >>>> program the global space at runtime resume instead of calling into TZ:
> >>>> clear sACR/sCR2 and the global fault state, invalidate the TLB and all
> >>>> SMRs, install the per-instance stream mapping (SMR/S2CR/CBAR, with the
> >>>> downstream MEMATTR/NSCFG/VMID/IRPTNDX values) and enable the SMMU with
> >>>> fault reporting enabled and stalling disabled (sCR0.STALLD, matching
> >>>> the downstream terminate model). The stream ID map is per-instance
> >>>> configuration data since it is not discoverable from the hardware; the
> >>>> SMR index allocation keeps ASID == context bank index, which this
> >>>> hardware requires (downstream msm-3.10 commit 4d92ea10aac3 ("iommu:
> >>>> msm: Use CB index as ASID")). Also set CB_ACTLR to redirect cacheable
> >>>> requests to the L2 slave port, as the downstream driver does for every
> >>>> context on this IP generation - on MSM8916 TZ owns CB_ACTLR, so the
> >>>> driver never needed to touch it before.
> >>>
> >>> At this point, would it make more sense to retrofit this atop
> >>> arm-smmu-qcom.c given all of the differences vs 8916?
> >>
> >> I'll take a look.
> >
> > I gave it a try. The GPU SMMU works with the arm-smmu driver. The only
> > concern is the VFE IOMMU, which can be either OS-managed or TZ-managed
> > depending on the firmware. But, I guess, if we ever get to that point,
> > we can let the board select the "hardware" compat string.
>
> Can you share some more details on the "either" point? Does that
> depends on the SoC? Or maybe on revision?


+               if (qcom_scm_get_feat_version(QCOM_SCM_FEAT_SEC_CAMERA,
+                                             &version))
+                       version = 0;
+
+               /* Old TZ does not manage this instance despite the sec-id */
+               if (version < QCOM_IOMMU_SEC_CAMERA_MIN_VER)
+                       qcom_iommu->non_secure = true;


-- 
With best wishes
Dmitry
