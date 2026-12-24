Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798121064;
	b=4Qp6Kg3bYg4941nJsPZHh+YBLSLnze0Tk562N+6JrX6tzGJvs+7TYfXYDOn5cIjsHopW
	 ytSOml/2TY2WxJ5RKuvlEtZNoA4nq20ZNm9zjYqitv1eMfebNe2yHZsj3tu01Q3CXvxPb
	 fnbIUx2RkgC1giph7VNTCY28H2HX1J1u384CU+vY/D8PxfklpE0pA7v+7i9oZRq+XpSgM
	 GWjTG4Ck/on1/n1TLAkRESEYva+CAt8YSyomX/xlWGL5S/h/vx+byrwTGXix6EoryWLxr
	 j7uQoN2iHAYlut7q/XxCd+iF6K00AvLD5xZ5RC6IA+LVztkjYTwoxG6XabLgWMV+TJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798121064;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=meCVLg4idNIIrhfF7VJ2zwuFwsDILSHgXnrHuNLW2X8=;
	b=KsmlsUQDjjigFKM/h+mebhxS/0hsFEvjN2ulplgCtQkM5kCTpt6pzmn7AFcR/iEXU2ej
	 ZVT9kNtO1MLooAjSUJwmpwiz7J5SATZopuKLFpKhlkYFJn3V4rWaWbMNvZ931jThSE+GC
	 6zI78uu41wEQ6dIieEkwilz/qpzkJ9XdRaT+SceGj5zWnU6cEZURgct/tmDJCMRTR+pTr
	 16/nR2Am1B9N8DRGgqo0DE84cOX8URUCigEgBPhgqmx4g4V2R8PN7rSIqpQAcK17ynMq9
	 /1vUBrHvmY6UaPUOartffCM5LVaT2Ba/DQIIoQrjWi0VgOHwu8TmPMAexT/S5/NAFng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f+uzo4v6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hcUMRUp0;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 133AC606A320
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 14:04:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 133AC606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f+uzo4v6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hcUMRUp0
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BOD3Sa22481132
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 14:04:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=meCVLg4idNIIrhfF7VJ2zwuF
	wsDILSHgXnrHuNLW2X8=; b=f+uzo4v6+l1yy0NwIjv+OA/6iCvn4H7R87/F43EF
	nntw9ebUgcZY2JFaY+dAhMv8J0P7cEQHyK9YtTepNLlE5MGZCX1XjtHmXVycShal
	PnvYPUaH+h1IkkhbR48OhxSCVMHwzIxMv8+sAs+rNJ7v4Y81+lFrRCpoosgM+EL6
	yHHlsRqI0+tOUFuCapYZffZThBSEVigegOIaHvaBiPHjsHy+X2a0Di2dWIt7WVfI
	9Hy5jE3w843S/BMs9/sCG6JixoqPPdUr8bFCJ61O9QmzfesajUOMNmWZdy2iZnSD
	pZJYr3AlY6/IzAEgVSUyhWFsIwL4b7CHkO2Cye6Z/LyeiA==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrrpdaa4f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 14:04:23 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7dd8eebeaacso437185137.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 06:04:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798121062; x=1798725862; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=meCVLg4idNIIrhfF7VJ2zwuFwsDILSHgXnrHuNLW2X8=;
        b=hcUMRUp0domYF8bpx2E4EWLf14ZHKPFWI+LCbXyiqbpBDtQuOKtlGE56fM2SnT1p7V
         hGrDlFU8HSVcWmwPTb+TIO49UDZpufMeFV4AdvRZ/kSt93Ra+osL2IA7f3PSVkrO4J1H
         BtKe2XdQfU1O7rDwW+SJ+K6/U/6yyMws81HXsIhVm2C8IMLZ7dpQDdqsJ7i4T2IprD3Q
         9wkbUyll4ooqVCzOvC2FrkZuoxrLLYbUHwruDYeMyJUF6ZQCtBfLLMICCaWojo4XUPFF
         tjK6n4TVKyOiHX1kHeTyToX6dhdgWQnKfC/CCnkIlbDc0k25e4nSHp8AuWqMrGL+Hx+A
         /VoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798121062; x=1798725862;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=meCVLg4idNIIrhfF7VJ2zwuFwsDILSHgXnrHuNLW2X8=;
        b=Gom6BD7+s/7b8ARO2E1ltnKpGJbC6cfPQcsIhbtYuwHigXr61v5D6VCvG+bnLMN8iN
         b1osJFuPBNqLD5GDgxgRn3TvE73vC7cYW4Ca93ogJm2+f20LH6XGXvyj2U6enqUd4lbU
         zq6P3aJ7/GgcbnoCkB2daojhcldiv7RPAURc6el4xvrYDqBr2LvNkDhZYJ90S1ki8MLX
         9KsMgsIdFZhxzeFTZSZqm2AcSmqqba3SXWrcRsd2n/ix75DIpAkWU5XSE8SqiniuXNeW
         mfI0FJ4k0aZrp26qvYABKRhn4lN6IY8veJHUh6FXFqQqL7p/VEAb5S5x0f5Fc6b7S7NE
         h7iQ==
X-Forwarded-Encrypted: i=1; AL+hErH/KzHlRWhmWiG9kJ2ChT8SWOPubqrcszr78pU7XJ4wfP06l50LVFgX4WvkxXNWN5QIq/kwJoPCyGeb64U=@vger.kernel.org
X-Gm-Message-State: AB4q+uEhZT6OmnUEyCnqRnUhDYN2rlCRU/bF7AYevg8fEEzweUNlMvBv
	Jp5WACXepSR71J3C6g2OOcYUf2xSMZKChH8QU0Ud03S4cWszVXlgkSwzrgzbtj+pssBcchje+yw
	4I9+I0791pBJyVYro0gYogWYn4rCauYyf93puSBR6gcYdUdZ/EN33QHPyN1/L3jttWmw=
X-Gm-Gg: AZFdTZeBAyWK07wufV1A6tx6tUyA39xo8Ro7bJBmcSsxkpACwieZLDR+ewd+dSyaFSH
	UN62h4XiCOuKbTuzzax0CZJ9NoKRNnsr39Q+CzcwFSkOgxa7aBYnqDRi8HCw9HxTqj5VLcXHhDr
	KqsHzuGsMjcTN07Gq+O+An+/XgUvjuXyspkssTjEcE7xgkQDhGURCR9WbdNV2rdMTtnq/Zc7dNk
	p6VpcUDhCspzz0+da9rEAWCEaEG2gWp4sp04AdtArfsIwLjrh9gSvnBGxNwAVpjzpTQdRxD/o4b
	7jPouI887kswpEbGTZXgcjoeOVLdCyMeo2/vp2HluwWPh7Fx8BW4aF/oqkVdWyZLtwDFklHvc7j
	xDKD/wq4zwVuBwpqY200Z8Obf4V0LNUwUkT0b8k1ad1Pt8FsYKiszKM6BEKxGOOdvIHR9G/hXEQ
	kl
X-Received: by 2002:a05:6102:5091:b0:7d8:f6f7:2052 with SMTP id ada2fe7eead31-7ddbffe76camr2579447137.25.1798121061991;
        Thu, 24 Dec 2026 06:04:21 -0800 (PST)
X-Received: by 2002:a05:6102:5091:b0:7d8:f6f7:2052 with SMTP id ada2fe7eead31-7ddbffe76camr2579371137.25.1798121061308;
        Thu, 24 Dec 2026 06:04:21 -0800 (PST)
Received: from oss.qualcomm.com ([86.121.162.247])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf2bab3baesm616855e9.9.2026.12.24.06.04.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 06:04:20 -0800 (PST)
Date: Thu, 24 Dec 2026 16:04:18 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Tyler Baker <tyler.baker@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: eliza: fix apps SMMU interrupts
Message-ID: <g7fczjfv4leii2hgjxowzcwomq7mr36r66wsu2xdcqhrz5xsr2@tsm6hnloh6sc>
References: <20261222-eliza-smmu-irq-v1-1-6c1617480de7@oss.qualcomm.com>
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
In-Reply-To: <20261222-eliza-smmu-irq-v1-1-6c1617480de7@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: 3CO93eBs6aqAvZb1YBEHf7oaRCRfv_sV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA1NSBTYWx0ZWRfX4q5/8lHhWDG0
 Q4TsdOJPWQ3SQX8pkTXKhfoSU06YPxoux44frUF+WRvRYNA+K9qJQDBbfUJKt50M+rlsLS6bDiw
 g9KXkJ9aA5yQpyadQNBpB34oxDrobYoejMT2xpozw6Dp8Tn6yaUkAjbN+bTHZoKp+BZGwjgB5O5
 esRB9N8tUG8S9uUWlHTcnjjlnVQZ+xz6Tj/h2KC2a0P/ZNBM9W55HzzkxXaJcpLhp8aACbuGPDE
 nZE1XdILjgJiHHjDDf6BlL05jx+1FYsqAwU/0Y8b6WCmhpvaJ6maBuQIE/zAVvMLlpV4p3fWG6m
 ysdU6OXvVVI5m60tAD92zOan+/Dz8kPsjsorPtXjagHg9cuxXDFber4vODLngq4PpevSygm8Lrc
 gxpFLL0armT2PnBUo38Df9AO5FvXlFknY/bJpoPlnUlUvFr03cU5o3b46SmTRT7rCqr6IPYdgTy
 0nKqI/dykjMA5ODPTfw==
X-Authority-Analysis: v=2.4 cv=ALtcAUhV c=1 sm=1 tr=0 ts=6b2d2667 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=ZFNCnz8jk7iTrHZo+Seg/g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=G-l6lAKQWVnVqYAMZEUA:9 a=CjuIK1q_8ugA:10
 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA1NSBTYWx0ZWRfX/jUrzFpVlzne
 ddktF59ynBIPijpNjoUb0tcAcO1LsZcw4iJJbxp/4UxAmY8pt4+s8ZW5/fEwzPbG7r8dL9PBs4B
 W5smIht31xvqpReOsk2mbg/8vz4tA34=
X-Proofpoint-GUID: 3CO93eBs6aqAvZb1YBEHf7oaRCRfv_sV
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 malwarescore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240055

On 26-12-22 13:02:33, Tyler Baker wrote:
> Context banks 84 and 88 to 95 list the interrupt one above the one they
> raise, so a fault in any of them is never reported. Linux hands out the
> banks from the bottom and rarely gets that far, which hid it.
> 
> Use the right ones, the same as on SM8550 and SM8650.
> 
> Fixes: af20af39fc09 ("arm64: dts: qcom: Introduce Eliza Soc base dtsi")
> Signed-off-by: Tyler Baker <tyler.baker@oss.qualcomm.com>

Thanks for fixing this.

LGTM, so:

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
