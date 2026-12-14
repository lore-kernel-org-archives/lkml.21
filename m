Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797251808;
	b=09XMRG4FXLFL4x9/T4Z1QTP0+4GY+YdREFzi53bmVnWjl+8YHmK/pb8wZXdq1B9s5jxs
	 ugElOD7o03p2PjFFTzfEMv80BHBgSYaWBiHhx0RDEfzPJ8ZALQGZDVn/Wo7zwTwzyu83K
	 KiN+eXP/XcrkAIdRkkuKTFMMXp9wHeBbfthQhF/oFLAM2LCg6EPiGObhqU5P2SqvMCWm+
	 mXQpu/SXM4WV3f8hW1wUt0ShDldm0IrrjwD+exvuCHTq4MXhhq6TGgPfIRS7VOs8tRgPu
	 i4M+dQ6Sn4y2EmZBBvC/b93AwmEPCMHFmscbA57REa3213hJ8JaEFAyrk2/YFC3Fgug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251808;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fpVgEGmV+hQ1jXpagzienlHGbys8ohagNIpp0WRSdFs=;
	b=tnfjccKdxs6ilg0tWu2Q41/FvE3vSBAM8ozQaLG+IkqM/xWaEKew+h0hGo0+y2b++c+n
	 ZP91DJKh0qVPotMdqA/d1KTBDj1pWJJzW4xz96YgKLnvG23MBnMl+fGipHVf9g6tNjBrc
	 /A52eFSQemDZXQmdkqI+M+BkNfasHNWzJOGozlWA59VFLWSUKyLPtTbO8E07xC5Q7Jvpp
	 ic1Y4h+C5qCSYj+n/PsFXDHSE7s7+CZ8aMNPc8lbtQvHpyPenwHDUz8sM3Powasl18CVU
	 qODhshi+E3uBd+iiEMDgAc1go/s7MdcbOLlROR9HczWMWYGXzkZvd3pCXtuRUDpMpVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=amWY00JN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kEgLtyvJ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78CAF606A32D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:36:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78CAF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=amWY00JN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kEgLtyvJ
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHSev633730
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:36:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=fpVgEGmV+hQ1jXpagzienlHG
	bys8ohagNIpp0WRSdFs=; b=amWY00JN23+zWMZswYHYW42k6Mi8o7d8ZDP5c9zU
	yeZlu5vPJIGGGsMMc2plmUXocAdT0bVUwS807gH5R9cCJ+SP6tZeLxdGsEOAYPlj
	QSl2ijZ5D/UKa/9vQtcRds7ZwruGV3wUFpuhCJ2lgct0HvCbone7PyONcJ0q5Oj7
	P7Pw6hClJb51USOAS6VLHRqTbmIf/EEW6e8n2JvLCw2B4y0TolvWgG+3iyHp1J1E
	It1KSdzBBGV+3qFUXU4B1pXOiZlPz5trdxSMX/2ZCbYA3ADgwmnKBCfyFV4piVju
	n/LoYp6Ylm/KIm1YmXs18VTZWKrX7m05/MKaZPgK0IqCHg==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jj5vsj6nc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:36:46 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7cc48fbca26so410388137.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 04:36:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797251806; x=1797856606; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fpVgEGmV+hQ1jXpagzienlHGbys8ohagNIpp0WRSdFs=;
        b=kEgLtyvJFjlxME/7FyPUPWUEttyTRBTwXsAmyehlKWhBLOEwKfMADl/2mYFH8MhfsJ
         1p+6VhG5fse06xDvoVdihDA8kSRR/+p2REB9GZx9f7hPq8gLmQcVKSdYlfzxa/LTgaNr
         G4kcgoMBafZOXHfeJLItHsbVL/pwiCRrkOhUAAuu0H2U93dcpmZBiWstMCVdDhZtKRtS
         zIQOgxtIQsxsKX261T+ZI/RHWrBG16xMqkdfK3xlVZupeKIFiWFcHGEE/UteA5KI83zk
         KwHqKz/1/aevUAc+GigNE8nKktgpd+nzUcK7RT34Q7GVuvCC+Kv8XYJI8cdlCT8265Oe
         jYoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797251806; x=1797856606;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fpVgEGmV+hQ1jXpagzienlHGbys8ohagNIpp0WRSdFs=;
        b=FN5fP4k3Vou3ytURbxFulSIG1pjINwzvF/xioBsMo7R8LWoTzjBFXrUxkc9DTdKBmr
         BlUO9w119rAXLpI59bu8RkzHdvZlXfyjXH3hcawYYAFbSCiJ8SEMd3rXqzsFDrxXmaTw
         7aEKVUgbFWgmJtDcHUMdflqYxVp8S5LeHNv7OMBVIFawmKwGjbTOwDEUDkoLpPgA5ApI
         odf+EjPFgKXP3xrqtvCLzQ1Wwq27rFihYAESqr8YXvZXjNAII7dxdHK38grI6GvJs6Vh
         xIxaH69M9gG+8crXVKOr/WXJetAK7NxQ5lTSMaHcLi7x7ZlAnk4e7J8NuLpTwHJ/CrZy
         LuQg==
X-Forwarded-Encrypted: i=1; AL+hErE5XQRkrIyXMWg0qZsgofgYfID6g5z25b06vQd9gxXj2RU71o1O1W+1XliFiP6w/6c7B4ZqybvUyi4RZaw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEt+f0EobDZpqxrLsvuRd5x6hgYpDjUmpt99CgZ6x3A7pnc3P4Z
	O0fynFSX0agSLiW5ZltdAW1JkEZ9zlY+Ck1sOgqXcRIOihq2IvpNeen95Nf3npLvM2MrmC9YXHb
	CKCu1gjKjbYu+sqgyUrqwWdLnWHydfibq6RFrB/W/2VrOewlAraQU5ZEG+p26mUDZZHJvDN7EOr
	8=
X-Gm-Gg: AZFdTZfh37+AO4mpEO/9oNqR1ldDmILOW/J6ZLwE2F4DMv1e00Tb77rTcu75MZxM2MD
	OpCt73SOPiCw0tVGbn+TbjHCw9uiFdngApqyedFPBVp6FhoJvEGD6c3qKr2qbaHYOZbzz/nQtYG
	2x4yWwvA6ldCIRNNHh2opJEnBtOrU3WInK28aL9aEdO8UZkegphthu15upkA4mw3J/QyCxqU6Cb
	b2xZv/2vM8Ggw+RT0SE8k5IiqfRQmiAqoS6TB8yk91LK0vWm2ffOkAivn/y2G6WtkeWlGiU6Cym
	/BAq6wsEqOxMtKbhKcZAuGAU65CXyV67f+thj0rjJ1bcG/m25OwFezDrdrnkAezCq0BQJ5Armqw
	anHiMbxDNofricWi40WDmruQu7ePMCRlfd/fVLQGwiYn2NprYWwBFsZk9z+iy5HycberLrMuE
X-Received: by 2002:a05:6102:8091:b0:7c3:a6f0:99cb with SMTP id ada2fe7eead31-7db8e1e224amr2809156137.33.1797251805520;
        Mon, 14 Dec 2026 04:36:45 -0800 (PST)
X-Received: by 2002:a05:6102:8091:b0:7c3:a6f0:99cb with SMTP id ada2fe7eead31-7db8e1e224amr2809141137.33.1797251804808;
        Mon, 14 Dec 2026 04:36:44 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d263df2sm10198603f8f.53.2026.12.14.04.36.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:36:43 -0800 (PST)
Date: Mon, 14 Dec 2026 14:36:42 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH 06/14] arm64: dts: qcom: kodiak: Use hex for fastrpc
 compute-cb unit addresses
Message-ID: <pfrrc4lrikkfdhgsigpa3sm6m3c5dhgkwuqdl5thyw4wf2ob3w@pdwr46vh42z6>
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
 <20261213075441.37369-7-shengchao.guo@oss.qualcomm.com>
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
In-Reply-To: <20261213075441.37369-7-shengchao.guo@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfXzSsgAXk2s3Wj
 LyDJ/jvq0IFGL7P2C8yBJWovzHS/Rvqvr6ScTf/aMFylD38+3EzfdVTmU8629Wj6LFcLASQ6Uc8
 WI7L5xMbJ3OXpuT5ROuh87uvIQdD5e8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfX9bBfb/wr5YoQ
 8B4yGOzHOGQ3GTU2PbpE/PEg4ZvAvqYYHCbegcYe1oPVFvgo7eFz7WJc3qYYas5wqacefT+Bbs6
 7krFZkAFPUutzJeB6/goWGov0p8sQ9MN905se7McTR4pcS0XjYmb68dDKzHKFWMXEC4+soX0RpK
 DCZduG0UYntmcMz8gKU/4UItBjTeNsZTQ3TJhuRDcd9KUSXYNkLpnHaf414uo8OZTs0eHe2Kfwu
 /93dripQ59sWDtSOSfwvj8qxai6Yby7XZZTDfC3zfXgDd3jIIGAKWXf1j2Al+MTdosZYP2Go28p
 /ZXgaaxHGxuGJzpmkhNmQdDBeqLVMTKvzqgvZlmqcoALhiiK3e6Z7DS0NTTX0vdkepHR35wKRt3
 AN5E9fPPQwkYk1COujYAXNE43EQXpR363UKDCxAsdvrLxkq9+ilVy9eZ7yAmIzgrCz4FY1DCRTx
 9y4qWvT2D6opRvApavQ==
X-Authority-Analysis: v=2.4 cv=CI2/zhrD c=1 sm=1 tr=0 ts=6b1fe2de cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=RUU-80SgXfBhImk50fIA:9 a=CjuIK1q_8ugA:10
 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-ORIG-GUID: HuKUipkL2emwAgrYBFjToqpj2KkfJTZv
X-Proofpoint-GUID: HuKUipkL2emwAgrYBFjToqpj2KkfJTZv
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 spamscore=0 clxscore=1015 malwarescore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140050

On 26-12-13 15:54:33, Shawn Guo wrote:
> Devicetree unit addresses are hexadecimal, but the fastrpc compute-cb
> nodes for context banks 10 and above use decimal unit addresses, e.g.
> compute-cb@12 with reg = <12>, which doesn't match the reg value.
> 
> Use hex unit addresses and reg values for these nodes. The values are
> unchanged, so there is no functional change.
> 
> Fixes: df62402e5ff9 ("arm64: dts: qcom: sc7280: Add CDSP node")
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
