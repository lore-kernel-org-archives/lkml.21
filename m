Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798722361;
	b=q9yph5M+t5GU5ceGNQvsVRQEZRpNWLj2NpNnvmN/rTUh1ZLO/KdhM+NPGkURrbRS70mL
	 avssEDRmy7xAzE1PJ5ocHOMyMDbJ8y093ifsiyJxVnm71nULyIwWkgnYeNWIDnIkWR8ii
	 GFv6lOIa50q4U6nqgC+Uh/int+u5AFx/OGq6EQg7sPDPxMrPtj0hD6xSdQ9YQbXtipBBU
	 qco/Vecz/XiRj7mzVSuAOVGcolV7HEcpjlOAIKCMYYE/xdGdRu7MDaZ1u/Z6OuPCIicfK
	 LZh2+gcJ44FoO2gqKC2Hg5xdp+KfvoAXUIreg1pMLxjSBjTc5MJEc3q2QmSw7b7iMCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798722361;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ywowfMwR0RbXKlkUOgsfTJKtNBz0pH/Jf3ZLEVR3a9E=;
	b=Beqwr0W7Vpbz4e0LqTqI99qJpg9Gmm9y4jpIeZ7vzTj0mjCzo1rOKCcAzEmYh9yE2ODq
	 CyWwwjeW77xLBW5PK3ODKnnGl5e7DkaUdX2CsPYimpjLoxEwVTaELZd0XR9/wyyCpgiIh
	 HHJfRYOEcU0fXPp09FES1XdESjYMUmnk4YsIRmEFzz+g/bYgsviXNlZFEGbHXwR9GeQFU
	 L8f7UOidIIQkQan8Fxzq4wUwV1f2JPHTDHQBGHLVF4KkmcJI9HbouDF1riQFmCaSLJu78
	 FnVxSonoi6rp0CQZPmJjCZjz13+pv0iFDEQg0gLSDf6rV/fNOSOsGj/Ba1pmbPlYbNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=W9z3t8vz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j6+G6uxN;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8887606A683
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 13:06:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8887606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=W9z3t8vz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j6+G6uxN
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BVCfug9689127
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 13:06:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ywowfMwR0RbXKlkUOgsfTJKtNBz0pH/Jf3ZLEVR3a9E=; b=W9z3t8vzjYz82hLG
	Fwj/iyOgjA7JItay3xwP5l2eaRJTyaHUnExZCYB2QVRaWTleLSZP5u8ZPvIPpLlE
	UXa+uh3/cKX22darMhrW1ry7LHXdUgQ6MWG+OnzOv5rFvIGv13RhZOzO/LOSAALZ
	hUVXRhELwIyks181gNNtbbTKodyXXjl0b4Y0swisT65TrThsD8iAwE3YzC5nlp+j
	vZB6ygE+J8IxGctRh1xS8KJ5StP2gV1r4PZLZCaz9HejwlN/qAJ+m3PNk0gQWkyE
	ogeiLLsPagaNbzAJrDTyo8A71H5QboWbmNnwXbTxTjJM4MT73wAMtKv6EyQQLcGy
	zU17pw==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwp3y06hp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 13:06:00 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8ea828e2415so4721134b3a.1
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 05:06:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798722359; x=1799327159; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ywowfMwR0RbXKlkUOgsfTJKtNBz0pH/Jf3ZLEVR3a9E=;
        b=j6+G6uxNuRrDE0T7eXnAq8uMM73a7O3kdYtCiSKqSkkSDgrGmveEPeaj5tnwQ5T4Pu
         VtoFYdDtbeVcAA1//srw583CnCZnWtMvmdigbY9qz6xcqzi5KsYD16GhcS6rv7XfDBlw
         GfsT8O6oyWWMmuVDWGCA2byuJ7meSHFlnsTicWKNKWSPZw292nBa816pHnacAGh+fITL
         v66UUJ/WypJMWpPrYGCkHjCa2UfVa4/CHBfRlfUSnPNJgqp3PfGocwh6W5yRSSMUHszr
         WLuJVTWv55I/rpjh5xdENOOSu8ofZ5SPMHJkRztR4uHVVOYbdlXO5oZ/EPmH3ZJAOQKb
         PQrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798722359; x=1799327159;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ywowfMwR0RbXKlkUOgsfTJKtNBz0pH/Jf3ZLEVR3a9E=;
        b=GnGzR/lDOgBDU6gIFF0YOeKbzj9nftrMX2ggd/m/XB+QbYiWsSpyDA2qmfNSO5Mkri
         HJGyDF03s/Kf3iwlXUVl2olU6DCEWSgeL6IgHlLAPsUfwf6FodxG5twC6buUSBUNnNsk
         jPAlyxmqC2zFaVGLwl3k3rILcRZ9iRViNYzenSJAMUGoE/0V1Y1pKV3Zz3AKifGXIkKJ
         ZKdDcrMzJl2COkrzX4rPdCoXyJgpErnLWHujSjXnSPZqAayRmewq+zklDI0E4f/0Cfeg
         EzWJ7r5plOX3jNWu/KrwNiwqaoS+zExXe88TjoFEmXKSb1fr4FovakBARHgsa6LdUO8m
         5tVw==
X-Forwarded-Encrypted: i=1; AL+hErG6MxKPk0j12U0QAuXXLdUgKS2bcS3EuZ9Va3pnlnEXKOuOUgC1y6CAYfZ2taJnI+isxyksl4VvJy+AgDU=@vger.kernel.org
X-Gm-Message-State: AB4q+uH4n1gXThooNcCmzUwFOoezvdgtVy28FP0nL/QY+2VDaK/6GdP+
	UFv/+7rvafqQ01C5SVX5c0guKXu14UtiamNkDvIgtAX8e6SiKYAXX3niXgPBZig3IbG3PZjiIHG
	SVk93VEOL4qia1vg8CHmptVuOoZd3wrxexgMJHusxNMikP1/nCYF0IEqNcifCbFSZCAQ=
X-Gm-Gg: AZFdTZfly8h5WWPXc8oB2Q/gR9bDLAkl6Lq0ONnuiq2dUghtLpoJoaD8CkL92CdNzpo
	qF5nGoIqoWHbM+TE7uTQ2V6067hEWnuDmEFhlN7FnBYi3CUVT+EsWdQbc+Hkd5fPRG+nWsnCu6s
	TN5TX9UJLFhy+VOvAltfTfIaYWK0u1CJk3nBkfbUXzv2fNNx0eri/+0i76MLE+fDDCVF4Yw1gvt
	Rlmvv1uPKq4jfjyDvHPLv25/w/KwRU6igpu8Wb6b5ECtaRHp7+BhG8fVwCcyG9lWhyD7DxvcbUr
	mDGuScIvWRNGH0cfzj0NVkyN0QxPM9rFa8a6iNgh/mMo/xVBnV3amEDJoE4HQ+bWbcFrg8WjMiQ
	dWzn7Hi5qyeFdOPFCfU9nYOjqFsYrsfxek5Q6cUGfYcIflyPZEsdSqSfJ3QW1NhrncQsq5lbVxF
	oB3jakN4IdbG4pLbN5CB+RA35nw6lHExrxVK0sIjxKo0fMznilHhu6px7PGWEwoSKc8qdmeQ==
X-Received: by 2002:a05:6a00:4c12:b0:8f2:3e79:758 with SMTP id d2e1a72fcca58-8f274da8e09mr22068652b3a.45.1798722359447;
        Thu, 31 Dec 2026 05:05:59 -0800 (PST)
X-Received: by 2002:a05:6a00:4c12:b0:8f2:3e79:758 with SMTP id d2e1a72fcca58-8f274da8e09mr22068632b3a.45.1798722358933;
        Thu, 31 Dec 2026 05:05:58 -0800 (PST)
Received: from [10.79.113.96] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246287a43sm27298289b3a.43.2026.12.31.05.05.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 31 Dec 2026 05:05:58 -0800 (PST)
Message-ID: <359ae927-5b74-41af-bdac-61a8fc1e489a@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 18:35:52 +0530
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
Subject: Re: [PATCH 4/8] arm64: dts: qcom: lemans: Extend TCSR register range
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: devicetree@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>,
        linux-arm-msm@vger.kernel.org, Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Jassi Brar <jassisinghbrar@gmail.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Ricardo Salveti <ricardo.salveti@oss.qualcomm.com>,
        Komal Bajaj <komal.bajaj@oss.qualcomm.com>, mfd@lists.linux.dev,
        linux-kernel@vger.kernel.org
References: <20261230165239.3626774-1-ram.sargar@oss.qualcomm.com>
 <20261230165239.3626774-5-ram.sargar@oss.qualcomm.com>
 <20261231-peridot-butterfly-of-advance-f317e2@quoll>
Content-Language: en-US
From: Ram Sargar <ram.sargar@oss.qualcomm.com>
In-Reply-To: <20261231-peridot-butterfly-of-advance-f317e2@quoll>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 1hK1UdhKPqnooNOm3E90k4OKH-SRtxMi
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA1MiBTYWx0ZWRfX7oWTRJSTkeQV
 iH+FHVuFmtVX9Xvr6GC6gJzWbkR4AY0AuPViqLHSzr9DCV9Obw/SXEc3bzH3fUwYHEt0SRAk7/v
 TPmy3nF5hurQDiQCSHGompAmAcgIw7Y=
X-Proofpoint-ORIG-GUID: 1hK1UdhKPqnooNOm3E90k4OKH-SRtxMi
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA1MiBTYWx0ZWRfX2nRE0OewzZaJ
 1ZdPpt9Qn/ck/yhcFlB/BZtcpPYvnv6X2dQfjFdNamyRmxFtXksgpnEWUqczUkIUOM+tVY2U1wJ
 IjHYiLQdc9jbxZPOY1rHAaitHBjSD5IJOKYdpok3JTHsv7MbzkJDKounjjSBV4GFpchfYLCAH9G
 M9He48nLZwk0BjwivyGWUW90K4/1OzCYbuIoUoA5eqmk2vm2AsktrpCLVzw6nulzFng0b7x8sUK
 a3UT/Ub5n589stfGePwS/5xTNHuV7M8coewMttIaSpXNKJo61y5g2MFV4qTkOKpopbxHzizLAkn
 /vQAEktV47LAkRUJ96puYdXHol12jNsDhVgNFA/mYdQOUIVfhRlkX8HLForS0MYSN5kHV2gqnt9
 bfSyd7gJ2jQNbV5aYmef+PhGRNL8jRs9uV7hGy7pNOuCPJXoR0qTpiXrO1aUXRGARYnnrh+3+MN
 fDDBmrHrhLKXIW1ofXA==
X-Authority-Analysis: v=2.4 cv=IZISymqa c=1 sm=1 tr=0 ts=6b365338 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=0_mLQttnLq-U1Ce7aO8A:9 a=QEXdDO2ut3YA:10 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_04,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 adultscore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 clxscore=1015 spamscore=0 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310052


On 12/31/2026 4:04 PM, Krzysztof Kozlowski wrote:
> lemans or Lemans? SoC? Please write consistent text.

Agreed, same issue as the other patch lowercase "lemans" is
correct, will keep it consistent.

> Additional or simply missing? Then fixes tag....

Missing, not additional. The TCSR range was undersized from the
start, not extended for new functionality. Traced it back to the
commit that originally added this node:

Fixes: 1a82fbfc87fd ("arm64: dts: qcom: sa8775p: Add TCSR halt
register space")

The same under-sizing exists on monaco (patch 7/8), originating
from the initial platform commit:

Fixes: 7be190e4bdd2 ("arm64: dts: qcom: add QCS8300 platform")

Thank you for review.

Best regards,
Ram

