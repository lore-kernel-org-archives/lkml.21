Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797251920;
	b=XRohwEb8lIM0fHCtsHwwr8N45EXPqry8sqZBLQInoGd+z63ttNOnwVGd0p3H+zo9OO2O
	 0E+iBdKIPzL+5reGsa33plTATQFuobZx3Va+VF093/vkdFePOA7Ig0s4ujZ/h/KjZZGaf
	 Sej0tQhxhE+JPzHKuVGReq1P3Dt7NqmBz7+s9+zEONUjWtdSbrmNrELIzu4JDHsIuT/jy
	 yAeVyDzYwIfXiqz6qJPZ7OTzVr/zTZe53/jj+c8kwNdHnWoStWqOpRKVBjpzb7HVSikOI
	 r1PxDs/k/AWSfn9JZ3jSzEHyGqqESLbhKpqaaefpvP327u19EJA1Jbel72x+QfNjQ+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251920;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=qG4OhIjCcmC5/N5LG2QbredjVOJO+v8oDYG7FEV2p14=;
	b=FHMrNg+rTrD0Fwr/JEZGL3tR2l1vg10wbuabJV6OhFqSErdWkLgjdI8Dkj5OkhvS3HNY
	 fV2VH5eh4v6EFC2vyNv1qxGOkZn46W4TySndUova1DiZTdVxPx67vaFkxxzy9Q04C4OTc
	 TuOzYHnPnDaqpIGxSiK8nPcsrUflxZuc2Y5J3GfYYLcpsU/KCpmI8jdrgeDNmYDz3A7rl
	 d0EdJotI36kqjvGtowNfjlQtjZlS+cHB5ohP4mVPgus6CUKHp/3DE0bhG8JM8K541tiR+
	 yQ0JInIjlXkK3yuGV6hJJzY8TKXvoU4jKp+hUQ9D1fB8YX4kYZC/teLyMpCiPwJPyNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XOp5JdQd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bWTyd04Y;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE251606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:38:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE251606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XOp5JdQd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bWTyd04Y
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHGSA1994961
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:38:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=qG4OhIjCcmC5/N5LG2Qbredj
	VOJO+v8oDYG7FEV2p14=; b=XOp5JdQd3sQPOUuDtJI0WLWy8lF5G0F9gpvLNUP/
	BRezGCdGLZbZhk7ujoWS5jZkWbMAXAgRzvumtgFFglIfHZzOo2NLuqVbRJLTcpEq
	3ly+q3akJQgfUXEL/z1VePbdMscay5SuK84rqccozMvZs4Hf5T0KEP8eEHX0xHdt
	tiGHZJ45kncfVizrujNGczP6uewqFa+WMmAG4hKT5YMeqRS2bMvTfXkeT5gqdky3
	V+XniceLSMTm+LIp+zsgK9MHzViuMK7dQid5PN4R7OCdxiDYH2wC8eThFilGz4jC
	M1NJkVkK0bt5f1VPE3ZztIvw7qME5hTrArd5LVZ2TNm9Tw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcqw10n4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:38:38 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-560292e4c75so5714281cf.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 04:38:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797251918; x=1797856718; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qG4OhIjCcmC5/N5LG2QbredjVOJO+v8oDYG7FEV2p14=;
        b=bWTyd04YPc5FiNes6x7pRaqMN3mbey/eyaKILzIecVbCVK121wSo2j7I6EVKGV1vFv
         xnQ70r9dmwyR4mpXXq1NeMrPVwKwu1HgPiNrnxpFi1GrcCNQuALBJ4D7i/PYiXz9ru6Z
         rIlKAP+aTfsInRCJ6NRD8I/VKiGSAbF0DxBdo8/z+SMDoVbxvcl1zODfVqfS7g011wIy
         TmZnaGnURS/2ywymWN/+GBz40p16IvnxC3fY4Cp05+MVIs6HQgajPzdDRqg1GneeTI5T
         xhtD0z1eoYldRGgNvOQxabWDJ2uRRLbzifn8WW2eUiKYzJgawrQiPJjsaS9hb9OZ2g45
         d1sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797251918; x=1797856718;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qG4OhIjCcmC5/N5LG2QbredjVOJO+v8oDYG7FEV2p14=;
        b=bMiDH36yCCMGsUK3oEJEkiOARZVaco/cdKtGTWOQxUYs7zjYOU5/WWqEvVweSPhdm4
         4pWKp+tq0KA9lqNu+2igI8N0JSjZkpqI9VtWYZBX2qrRekR9Gq55VOmC7SDNBtt0j1GW
         MOgX/fJwwF2CXYA3SHHHUtg0WN5w/ezjMKTMiWTucNUx5l7EAJxxBavMCI/K5xjY4p8O
         jEr9jM95m6SLMV8y2lQPa7z/1RPzttedMm4BZUmuHTmkWc/vz1VaamvvIGsXAVlR0u2n
         +s9eJzJdZetCeTLNiTkyYmTrZEcZ+rNXvgEiC/lZ1y8CFZUbxaykdLzDL7ngzYFUNbF2
         braQ==
X-Forwarded-Encrypted: i=1; AL+hErENQt9waIuBlMbYXGCJg8eOGknvJoqbMpA8SrP0guQxkyUjPtgNOrf6Z9GEil5htMudhdoC0B8BUxI0Wf4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9za8GHv3wNk5snwHdMHz1Wk351r9oD7V4vB8n9YtVFce1NBVDo
	xK/mrNGpQiml6uNELnTkF+WjjfFdsbgYgLkyTDdmnVyz97VEVD8+/38nAKgOH/qO5mXwYL/myaI
	o5UjZrRC6DDi74N7qkYe8hNTqoJiBTUjhm7brUfnilM6Vs4eWOVwa0Lb5jcyi5epZWK4=
X-Gm-Gg: AZFdTZc5kV7WxxooHUbWJUnMgRw/Q3+HO9RVw9xyt+wLJJ4n2jTbS6mHnvTAS1j6RrA
	NxiT1ZRHc1rij/4XirnNBmb3nK6tQd9tSFicYcllzRSyvNsgGJNZfD1fIq6ncdFr21N39WUcpH3
	vBkKDd0TJnO3dOVoL7Qbyubld8mTNcPDN+T81ys+NrB8AJ8R9Mv76FE93a6kfh4ssqkurWLtggW
	rdC2Mfk0Oy1LDrZ0iCfSUZ4zTo8f3eTOcnKkD7hqesOd8K/adPvvXe2toAMz48eQw3uD1i257Vt
	Zhj13L3IC1e5ZeI4Pt5uzTVAUSyX1+dpiFtzSkn6EJlN07pvUsCBrj1d6nVlZwfu/msXadqofok
	rG4lmUH/A+TJMYV2j+ZorQbS9xJZgbcC1w2nRZ8P6OKUvwR4JmZ+Z06F+TRhFH6DfsyfkDaYI
X-Received: by 2002:ac8:5716:0:b0:560:1f7b:71d5 with SMTP id d75a77b69052e-5601f7b748emr63522201cf.57.1797251917795;
        Mon, 14 Dec 2026 04:38:37 -0800 (PST)
X-Received: by 2002:ac8:5716:0:b0:560:1f7b:71d5 with SMTP id d75a77b69052e-5601f7b748emr63521811cf.57.1797251917217;
        Mon, 14 Dec 2026 04:38:37 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017b8631sm169385066b.61.2026.12.14.04.38.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:38:36 -0800 (PST)
Date: Mon, 14 Dec 2026 14:38:34 +0200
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
Subject: Re: [PATCH 13/14] arm64: dts: qcom: sm8750: Use hex for fastrpc
 compute-cb unit addresses
Message-ID: <igwrabmk2np3wf6ev5cc5wiki43q725fpuz7xgoyrzvoy3s45c@tph5kcpolraa>
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
 <20261213075441.37369-14-shengchao.guo@oss.qualcomm.com>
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
In-Reply-To: <20261213075441.37369-14-shengchao.guo@oss.qualcomm.com>
X-Proofpoint-GUID: oVA3xb7zJAiI8KUoDQ7dI_9-j8iEU_gZ
X-Authority-Analysis: v=2.4 cv=LvoHWXdc c=1 sm=1 tr=0 ts=6b1fe34e cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=RUU-80SgXfBhImk50fIA:9 a=CjuIK1q_8ugA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: oVA3xb7zJAiI8KUoDQ7dI_9-j8iEU_gZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfX+AilCIDYeHwQ
 0xFIjVpgsON80N3gS7FSbyCWpypzNFKpk4krZmOELOpkXPK0enPfT3ACPNOnnDhBdq0AP+pnOW6
 CaRvWSJlqqqD+ZmzGoR/UaupfjrGK4lJzBUlBxHysI3Ayk2JDkpDE1WCleNWJKPPG78FK1Mp3ug
 cwqoWLioBNrxCvejcG+VoIZVC37w+nfb95jkbOM5izavGfhbRmw8gCxWCUrlIQNnamKTQ6N881W
 XZMad0wFtL2mpX98RnQDJImYTfsiP6jl0rdnf25/DdZ3lVfikZxNQU/GgMRJA2tVSl0QOIIAzm7
 sSdkCymAQPZfKNCM9Qv/fTjSvzmTcif+tgMtzX1rDebsA5tBYBBXbVHxzQg7XE6ixe9nkR8vyqx
 SQVHegojyhFNs8eqn2UssrwTOkzH2HV9DBU33clL45hyf270uV9rhskmjozX1Cne8/k/D/61Ruq
 BlJG2pfOBYGRvuHxCiw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfX8idLHBcDnskq
 MitMLQnWJjWgHsUGNintFtZJnpHHLBDQjzxSgSQzmuf+z5qJjNZwsRzopfbNshg1F2741PYBf6R
 AXEPhjfdUgGCFgV2wW+V+QvA2cE/IG4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 spamscore=0 lowpriorityscore=0
 impostorscore=0 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140050

On 26-12-13 15:54:40, Shawn Guo wrote:
> Devicetree unit addresses are hexadecimal, but the fastrpc compute-cb
> nodes for context banks 10 and above use decimal unit addresses, e.g.
> compute-cb@12 with reg = <12>, which doesn't match the reg value.
> 
> Use hex unit addresses and reg values for these nodes. The values are
> unchanged, so there is no functional change.
> 
> Fixes: 58471055ae76 ("arm64: dts: qcom: sm8750: Add CDSP")
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
