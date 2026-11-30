Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796051144;
	b=VIPXSE2ZbRjkZ/o6m0+0V95KnBSQ4DicLADAzbM5Y8znqo4dNFtAwwBYmKljuSF9S988
	 VRKaStPxf6GGXxsdkp1vS/6r7UEM7e3z40hfzxvL+hghw+i8HT5HA2FQCF1SsPjxlmk6+
	 cd0y5lL8fdjUlubmifVlQVI1pYXXdP6+4ujWjtENBcX4VE5+kMzGkqA5Zi72nL5TKpL4P
	 A+Rt9CER3cYY3WPhr+r2IyzwSg5kltI3wFuKwglAS2ZN51xbannv5bQoUiN+ZekTMpxQR
	 c38nVqzC/qjuMsXhiGLYq/1CxMGqY+EnHdBNmLq9j4HUduvIrybfZwq415o2elGjrTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796051144;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=dkqwFFCoBtSwckDjDpQi01g/0Rr9+IJYckUwWavyLrk=;
	b=lmiTJuCJHGg23phMnO59DUSFwHSFI4KeHFuTsz+LUKE4suYvRkHErrvce14DLmp3nPqs
	 sYUFSpEBaMODeuIH1CfEoPCElZBcp0v4uaeEAX4kt+3g/GFZmcw5wZqkNEsSdOvL4IJag
	 G2mVMvoNEORaCvRQ1g2edYz0P1AbKYrvkM73X7H1rIO/7qrnQ3buUKegvdkxd74axvBP+
	 xe97EgNsY50ENlOBUXKPYVy4GoPhpilaoRR/wPYnpoppiMkkHPDW7c4ic26KPSLZLeogw
	 wSTXyvVH7DEUBlKizRquGiqx+A45fxjV21devRPb0KVpFxyCw8HC+vFJ6h9AhQKEG7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Dn9j8268;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AV4rjORV;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CCD2606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 15:05:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CCD2606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Dn9j8268;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AV4rjORV
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD8RNp2206117
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 15:05:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	dkqwFFCoBtSwckDjDpQi01g/0Rr9+IJYckUwWavyLrk=; b=Dn9j82682asBGXMh
	PTSRqNBJcEkvi+Fxa+3vxPKUDrFpiJGjMEA6TgZSidIFUXpxE0NpdRQ2RPaAECH/
	6g7K2W9pJNZY/hhCGE/SuLpU6JS8PfItxkAlR2rFx/sbnrpgyadGUIFJEaVZurDD
	TXtC+fTL3Wcue/LylY1Hejt1fPfAHBdrv5mlQBRWaqOH+PIH9l2YUqBLd8iiFE5d
	Zj8ZliyYHqa12qTxaNXig07pT89bBUgkH88BUyz5nUttmax2aHaay3IJCHm8LrL2
	SNg2Woj20DaToDlnFTUdIZ6l8u8a+zvAw77rhJYsikwd1yyoHftE+PS8a39K/Hd5
	m72qhw==
Received: from mail-oa1-f70.google.com (mail-oa1-f70.google.com [209.85.160.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94wfst21-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 15:05:42 +0000 (GMT)
Received: by mail-oa1-f70.google.com with SMTP id 586e51a60fabf-4a835287b8dso226094fac.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 07:05:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796051141; x=1796655941; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dkqwFFCoBtSwckDjDpQi01g/0Rr9+IJYckUwWavyLrk=;
        b=AV4rjORVEGOIcF4RvhMOF7r+fdJ8iTgygBVZ/8H5/LScTrmr8wM373gJhDyduuhVAr
         uRICO2MPDJKC4+SIXnZ0cZz953aI/5jHx6w3Mj7k0gj9FZkbQGB74f+lB7siWGkRNTC+
         ez6f/cM8Jje4Dt9apEN9HcJaCm3owO38TtXyOZHkif1yS1+yP1dMEiJhygxud6ADlI9w
         XSnWQEapNHeSYqU7ZeWdrxPaYzRQlvDBbwzZvwbLmDG2gVFUEjkYUZnxoFgIizGrvuHQ
         d+XX9Xis0QnkNBzrDzxs2puL9AwZ0LxUpFSAAyBCjks+HeRWxcQoV8bcOUa0EstCnYsl
         SMTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796051141; x=1796655941;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dkqwFFCoBtSwckDjDpQi01g/0Rr9+IJYckUwWavyLrk=;
        b=q7Pg2lwv6IZWU423T98uXvOoCzO9VUheKrxqnIYsSdU3cjd6XFWkV5oHl1mlp6z+j1
         xWNuuqH3b8i35K3GoVQ2Nqdy0+Mqx90G5PW/jHj1zF2iPiCGlQL3RWzMoe00u7hTwhP/
         JgCNj/lxsJ/E+DaDKJXA1eqlapgdxn9MrAvy3UT8uNeMTt5oUX4ftdYs+ukGBRfMW3dl
         U2Ny8JDz9X424qWKHiCePxJE3sSUHfhSfASjVmH0IyEVeOcRIJCli1arsoqGuOiou7Ej
         EpVqTNPsWw5pJPnxFDqyCDXGa9FWPu3SsmbDNOPbrAEaSNsqYd4kzc3MJBywGNzBLkBc
         kxpA==
X-Forwarded-Encrypted: i=1; AL+hErE4hRzF/aO/oeOTSNWyYboboH7JsnLVKIABZW9UXO1sUfqNwAmpErgstsBGvFQ9SCrUNZxnJn73FDEeKEw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9L/mzzIdqjCHmcU2QlL9xdb4KnXsFukNRS+CH1XYJP6+TKiE3d
	rb2k9FKpazcNOjBmODvzRavlIVdsz3sTmVfNmuWx9kCmkQcs6Pr/gfHbS9WT7leGBbw+cmlBZ2r
	SMEH0K03N2bsbI5XsLvncgVQM4gimxva4gpQka3GrrtDtaIdS0hm7045ZTigMcANYqFc=
X-Gm-Gg: AZFdTZcvMzIDNWNMkPBOwAnyafXosP025jBFGfnSfufjnxa5dBDs6ZGDXCWIGSCOsqh
	09Nxb+Sq93UiW/HyTeq5ek88oQBite/GYbZsNUoTNEhR5FjicEr2Bh3IOu2wHW4OAmV9mz3AgEw
	GVWq7fxvBmoOgvO2zzLyHVBrF4r0Grbc+l6rpvgUofOBpkqnglNH9ivIWXOGjgzXk7wkOVdmD2e
	qw+ct/TNk2sEJaF5AXVc/u5rMJbOFwE/9s2XFOfcMitUEZk1RYxJHZz4/A/8Nq7Np1uy0LtFi60
	cq7lIOt1M/kPWaOAiqh/8cizTMXC73rgNuliv8SHRvKk5GccX5PqIeKLJrg7/yUjNms0APdL0qP
	zY5Ksu44937CPtf4Ux2/3vOjUMU4BTXM6zkmPqkWoNMUqKtLRaBdbIUmrSoF4L0l8y7/8UB4=
X-Received: by 2002:a05:6808:4fcf:b0:4ea:fd9:6979 with SMTP id 5614622812f47-57a09212573mr50424531b6e.3.1796051141447;
        Mon, 30 Nov 2026 07:05:41 -0800 (PST)
X-Received: by 2002:a05:6808:4fcf:b0:4ea:fd9:6979 with SMTP id 5614622812f47-57a09212573mr50424473b6e.3.1796051140988;
        Mon, 30 Nov 2026 07:05:40 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba36e362bdsm14694610a12.5.2026.11.30.07.05.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 07:05:40 -0800 (PST)
Message-ID: <09801366-ebb3-4f95-9b43-7b710724a030@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 16:05:32 +0100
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
Subject: Re: [PATCH 1/2] drm/msm: Use designated initializers for the map_ops
 tables
To: Sasha Levin <sashal@kernel.org>, Rob Clark <robin.clark@oss.qualcomm.com>
Cc: Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261130141501.1793800-1-sashal@kernel.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130141501.1793800-1-sashal@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1OSBTYWx0ZWRfX69Ky8y1FhruS
 GlDbS21Jjc/rLLH1LJi4IUJ+Eboth3vGrXFhpJxksgAUHMliqO7MQB6I5VRf7fSJW2DlQdTa3fl
 GjROr+xX+2V1g9b33QKiTAjRbKpJt0I=
X-Authority-Analysis: v=2.4 cv=BZ1NQbt2 c=1 sm=1 tr=0 ts=6b0d90c6 cx=c_pps
 a=nSjmGuzVYOmhOUYzIAhsAg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=QyXUC8HyAAAA:8 a=EUspDBNiAAAA:8 a=1pQmoNPzxExxY7rTXPAA:9
 a=QEXdDO2ut3YA:10 a=1zu1i0D7hVQfj8NKfPKu:22
X-Proofpoint-ORIG-GUID: cu_6NoTt4hWTJI0MlBEyIDVLd6mUTb3i
X-Proofpoint-GUID: cu_6NoTt4hWTJI0MlBEyIDVLd6mUTb3i
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1OSBTYWx0ZWRfX6OqR9TxQ4ydd
 zYKfWdZDGA9ouE2I+boBsvuXyfU0T61LK9r6PIx+tjIS0ImAUfkvX4YqZkNpbsSFA/lem91I+NG
 aHJgE1P3mZBbEcmSq2T67J/7Fq2ghC29cuJKCI/xEwljmHaSGOi7Wo70g2X4XMJZaaT49tkayc+
 vSGCzpZ5hbXkCc1YS7YBgqw1KOfXvnLV+YCVvP6b+pIER82RUEPMfjrhjraiSEdOqDi9xLuK0Z9
 +v0EH4TIJGsv0XLsCvzfibcVe1ARqat0tOuylkz+UGJvGqbWx3x4BA+nZsPaKQOn0+QMv9mjfaX
 pZgVByCW3ocJGy245XXuIcXqbpycSaCEq4c01pigw8ulTI6yXCWijfbIbQhw4Cm77Hl7rwDtdV8
 8VqPnWm/el8eAPZIc0PTuOlXUwEZYIICzwNpWZq0NF0ZTxsaRHxBxerllaZdIKP9jVavVGiw5CX
 JE5y2QO9ucYYawGAktQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 impostorscore=0 clxscore=1015 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300059

On 11/30/26 3:15 PM, Sasha Levin wrote:
> struct map_ops has only function pointers, so CONFIG_RANDSTRUCT
> randomizes its layout and it can't be initialized positionally. Builds
> with RANDSTRUCT fail on both tables:
> 
>   drivers/gpu/drm/msm/msm_iommu.c:228:2: error: a randomized struct can only be initialized with a designated initializer
>   drivers/gpu/drm/msm/msm_iommu.c:762:2: error: a randomized struct can only be initialized with a designated initializer
> 
> allmodconfig selects RANDSTRUCT_FULL when the compiler supports it and
> no Rust toolchain is available, so KernelCI's allmodconfig builds
> fail too.
> 
> Use designated initializers.
> 
> Fixes: aa20cf2a2960 ("drm/msm: Extract out map/unmap helpers")
> Fixes: 1600c10eeda0 ("drm/msm: Convert iommu map/unmap to helpers")
> Reported-by: kernel test robot <lkp@intel.com>
> Closes: https://lore.kernel.org/oe-kbuild-all/20261130033851.XvzzLGV5-lkp@intel.com/
> Signed-off-by: Sasha Levin <sashal@kernel.org>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
