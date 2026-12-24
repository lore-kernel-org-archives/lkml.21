Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798121256;
	b=AnGFvKv8U/TwiCnRE2RjFUcUGFvuyZuy97LfPb5GCsVMQCGfIz9z+kKne6pR91IDR91r
	 Q0Gx3Cxq4UYSpEL7WYK22plDAXcN8eZmOoY4XS9AGST4wj6NHTBoXeetxDUfv2Mir7cPP
	 2POMl/lR0nWTARTV906hHezEjKhR1EPKmtY6iFb/fdbV4VecHJGFKpwVf2C2RFMhkTMva
	 1KWfl1gtXOf8Wj0rxZ38cHHENTT4o8VjsjPNWz8KVp9+ev09aOXd6U86LdGewpbWWA2Tl
	 bS2rpIwWP8h2Le+YI1Q8DpHFVgS/ec5vA0Wmf/b29ofHptL/256wOqJfXV20//C6pPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798121256;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5bz2OL3mpN0BdRWldo/6ewVONb1CkhidO4BlDQGhvEA=;
	b=WNGDqS7s9R4rQWfWqG7ap5dbzp/gxA0P2e16FeaEVeaZrDuU0tYtlkZB5WCXNqRxbQVo
	 HzJA91GGhY7m6ylh0ELdBWUapyksb6FjiwkHmbzdgMwG4ws33HIfiD8ZbShzCaaUMtDrJ
	 rBFX9BulhacEssSg4BQlpsJzQyRiYZKbIf9WZfT6h4Q4w5v4+uVbiCStUMoyAd75hud1V
	 IJzv5iFlrEpDeaP+rhv10iuBiCQnkXsV23SKLNu73W+s1Jgne4SOh9M/YNx1vb/1y/swL
	 EzAaIP+Co2Lf6uP8CAaBlbIBNa7sE+N5tgBw54/MawIbf1zVmjonxgLqskK60WQPw7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BMPVbILK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cCLP45ma;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA20E606A320
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 14:07:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA20E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BMPVbILK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cCLP45ma
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BOD3Wp9182120
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 14:07:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=5bz2OL3mpN0BdRWldo/6ewVO
	Nb1CkhidO4BlDQGhvEA=; b=BMPVbILKjpmuhxKsKCx4yaazcNMJ3fFwdd8tkCxo
	HJh+2QrqS/5MbryFtrkcw8VtYc5QRU94danbnTbKorvayYKa83NqIm50b1ixDvo9
	l0vQIEkErX/GiRBlJDm1fCFyA/LTfHG7+CHapkzY29y6dXQ5KREGHWhFSNt+CLt/
	AR5JKXNnytMwNjMfNJnUpvkteEUHQDqbHQxL3GFnc56lteffbX/qsRNor4QciaP4
	sEdby/AkeGC/5DzH2owXVhhmn0lshw/cRkq8Xqvt4bRFRBz7WWlX77uBK7tLa0Dk
	LCmQcYjlkHOqj3cTdu9OOoun0i0RDpdJKinNghsmGw2Mjg==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrcc0vmye-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 14:07:35 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7dd8c45eaa5so360941137.3
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 06:07:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798121254; x=1798726054; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5bz2OL3mpN0BdRWldo/6ewVONb1CkhidO4BlDQGhvEA=;
        b=cCLP45maSTzJZxiqXyyNXE5GxzonpA9nnPltaKJcIETpHVTdgeIKJ4ReZS+ZJUd7x9
         HBQ5tgcLZiCii+mPkvcEEWbUfxVboUOSiNN49DdwfEny8IlRDCuoRz/P2EXVSYy3vICu
         4JkB1G+MGwz6tAms/WmGZf2UahQxBPNwW3dIA87krweaRaYMxPnU7PupRaS6NzAGYVLy
         4iALdKicOVcHs7DQRZ3zzOCWt9GKB3mCE5agFRB3uehP8usQxrkkHTVIpETlHzIdyp8X
         KGr7xYYQusHXz6J7WHcOXRAyZ9YgIroyBPLHCS3TRI5YIgck/3Sy3guryQs5hxm8juuC
         owUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798121254; x=1798726054;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5bz2OL3mpN0BdRWldo/6ewVONb1CkhidO4BlDQGhvEA=;
        b=c78sMhilmKmpNU1n2qcW6bZ1/+iBiP6Eac8UVRk8+i4vjxN6EYTjRJrHoBjy6vOx3y
         WDnlIDSvrLJI/AnrzlX3YbhoBA4G8n10piwa1VRWL2yoH0UDpWVOgIx4Pz952vkrGYDd
         JWhnjjoNUN2fvKIBqubx1D5RDBwbTTRLs2m9IjKixqiEer4You4ZyNfUtL9Gd0yVJcgN
         NhKLRnMnM1+nsyLGKGAGx5WD+8K++htY6ahqfuiUz8us/lt0/QO0SqUUjaLZjkrX8oy2
         GklBmxNGlOTWG4S9gUEN11xpFC1xX4/TwbMJPpLeYvJlY4fdSTytKVzd1MwahfR/cjQ/
         Sh+w==
X-Forwarded-Encrypted: i=1; AL+hErFGvmq/TyLLQ99gF9l00w0laFjgpja+lH6FdEuKTer4sz8W9MY20FxZMBuiG5fyJhYOAsg6vxS8gkU4M5E=@vger.kernel.org
X-Gm-Message-State: AB4q+uEfVkVeed36YGncTtkPp3eyOCEYY9XbcqGdZYld7riOI75+/4wI
	SHsWG2umWNQm5ObECimU6ka8HQB/Zq+fEHMGstLEtd70pOWIJps1ennNjm8zPrJRUzjMBhmVRSg
	lHFdHQh1xrrieyOwn5E3MRfaKHqMN+fBJ1gIw8KmUoojuOV9uiiHdE2INr3EOibdgEmU=
X-Gm-Gg: AZFdTZeWNH28XyX9klDDcQFmAxiSL1+kwX2v6rJeq9acmDtVGFUVGzyJ2bc0N1TxLmy
	suodXTB2bMHVIzQ8X/O75yCkn/gKrdQEhzhJPRk/zj7U3obKUItboPFqhmFaafdIBVD++jTeXvr
	kPg1Fi3E9KI4qX7nBJ1dN9kVSKnFwwE3Vn9RE+kN9+ADyZo8ANJ+LDyHW5t2mIZaZ3tDyl0QGTQ
	j7NQRCWQJBOaURXiMJ8vQBU8lXeSpWfUASBPGUCTyHHWgpBJGumvvuJHjS8Kwvm58ps0x7fXpdF
	5y66i1BBKiDslStBaYfapMuBfFroaMBzJ3qXosaKPMO8ONFplsBSKYUJyfvK5+alxUmA+rTiWXX
	pZxiUCqcroQCpG6N7BJty42VXmCdiAx9rARGFbiJO4JeNkw2tc+TpNKDVqw7cYvC9qe1ocXD/WB
	hd
X-Received: by 2002:a05:6102:2b87:b0:7db:2cf2:cf09 with SMTP id ada2fe7eead31-7ddbffe69a4mr3104455137.6.1798121253837;
        Thu, 24 Dec 2026 06:07:33 -0800 (PST)
X-Received: by 2002:a05:6102:2b87:b0:7db:2cf2:cf09 with SMTP id ada2fe7eead31-7ddbffe69a4mr3104415137.6.1798121253251;
        Thu, 24 Dec 2026 06:07:33 -0800 (PST)
Received: from oss.qualcomm.com ([86.121.162.247])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdd83888d2sm124583465e9.4.2026.12.24.06.07.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 06:07:32 -0800 (PST)
Date: Thu, 24 Dec 2026 16:07:30 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 9/9] arm64: dts: qcom: eliza-evk: Add native HDMI
Message-ID: <nggnv2ik3rxrcyengmrlltjhhkmfhqs6n2orgr2xz2buv3uo5r@jrbxzrjndzwu>
References: <20261221-drm-msm-hdmi-eliza-v3-0-cc003c7f5175@oss.qualcomm.com>
 <20261221-drm-msm-hdmi-eliza-v3-9-cc003c7f5175@oss.qualcomm.com>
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
In-Reply-To: <20261221-drm-msm-hdmi-eliza-v3-9-cc003c7f5175@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA1NiBTYWx0ZWRfX+oP654iLoBhi
 Rg4yR4n9Y6plKqEo6jRCb93cHwiQNfMDGk4aLAsugWwZu1cFLna82zppcnzxO1hv7DIYOODihR9
 0NAfjP8i2ypmoFlApZfv5CXakUyDx59nTOYGHp5r6cYWjnVflLlLC9NEMKiu4Ev1FVQfX/zJdQB
 q1zd2IbYGdEYVfbibsYIbRxslOQ1liWxn38RfqtsBY7BrwdLyrNH4QwxtjvK4FvsxsMppzdPrkl
 lTBWKaAyOPQ2D2M081P9JxQIeCzAc3b+HtlHZxmz37DXj/6jwxEixRLjTjlN7uk2Mk8x2+iR3S0
 H6HIcgssFkQjt+7oycU64Kjyub9fhecdYPTTM8DzdcnHtQb9VKtj/vl9kBlMi761JOzB+ywtL4Y
 M6/MDM7FXmQp8ybUqsiJDtfoPbOPepH2A0xrUbExtNZUQS6Vg9D4tPHyyvC9sujAYuvVoTK0Yq8
 17Yg+2vL9xBoRES0/Hw==
X-Proofpoint-ORIG-GUID: F4RSIZdxC6BGTNKbOWm0LNOf4eP2FUgL
X-Proofpoint-GUID: F4RSIZdxC6BGTNKbOWm0LNOf4eP2FUgL
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA1NiBTYWx0ZWRfXweo2ioWI8jGr
 C/X92OPVNHRC+3Kq6ix5svd/Qph61Ivmit5AH0p200F1vGOvCAtHiG5jlfanuthMYzIjS1R8lYg
 MOlMypR8ay3eyGDTAsQyKvupKN4wf+8=
X-Authority-Analysis: v=2.4 cv=B9QsQ+tM c=1 sm=1 tr=0 ts=6b2d2727 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=ZFNCnz8jk7iTrHZo+Seg/g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=dRVOcV5t_X_5DyVn8ScA:9 a=CjuIK1q_8ugA:10
 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 bulkscore=0 adultscore=0 malwarescore=0
 phishscore=0 lowpriorityscore=0 priorityscore=1501 clxscore=1015
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240056

On 26-12-21 15:03:34, Krzysztof Kozlowski wrote:
> Eliza EVK comes with two HDMI outputs: native eARC and via Lontium
> DSI2HDMI converter.  Add the first one, with the 5V power supply.
> 
> Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
