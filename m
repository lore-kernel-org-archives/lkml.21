Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796735509;
	b=ivy041i0K7+u9jxzvl7Ltija27Zwj+3haZ2F6r5Skz9YlzpymLX1G5V6rSeSn+c/IoyG
	 uXpIQ6PMlXM4MIUAOC104FaMZ3AMV9jvM2MAL+ZYnT4NVimv3jzSqFrECj14WZTgiyUWS
	 yLRCUlIViNDwE+QXX8wfCsJf+fn7NO36tWxz/FtTLNkRsoRKY66iGqwEuqKZEXiIyClwH
	 xyKDYJ9DgC2SiwzkyFzRaFDu1rZ2B5BYUnQ8/dFVRaJnsMVFPGy6Aj5gsIqQY0fI1i6ZK
	 0DJn8sEO6xEn+u+BngxlpeuhwcCTz31ZP/hpPizgUAQmnQM4UzW4bnhJaP1I+NyDwlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796735509;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=nxV7G+Ns12aMa9kpfclH43pPrHV4pEpu9Xhj8gYEWAk=;
	b=1sxk+3mpw5eNvAnZISY9a+FLfCu4d5pwXX10XcADcx+28/DivTTUINAGZfCQlgAFKrvj
	 ZOTEhW+BEUjTUIPPBLXQjf2ypqPUR05zynVgofc33ZTKJL0pUvHLXiwnl1ojEtDt1bI1o
	 stKfJ7d7afrX3FYn9TeYfS6wLqSJljyjmLR4I6PeF2Qwpp9naEXCb0pIKdkcBPCKU5fmd
	 TNKnOUdmbPNjzE4ukqFnpSjzSJmfP2F6sxW77hr54Uzb99LPh9CCHJuIezp6XML0uEjTm
	 GcgTuciQ78tmghJ4Xnmf6D9kz5xykC6/651tDD1FKYutbP7Wq/ArYd2Das10sSxbz0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=erMjUFnk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UCKylPYf;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A617606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 13:11:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A617606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=erMjUFnk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UCKylPYf
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8DBHDF3560064
	for <linux-kernel@vger.kernel.org>; Tue, 8 Dec 2026 13:11:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=nxV7G+Ns12aMa9kpfclH43pP
	rHV4pEpu9Xhj8gYEWAk=; b=erMjUFnktK5AVFKV/Qd3AIxeBS+vGS2VMKx9rs9v
	SaJWIcv5e+X8NqL/X6d7DgyofgHJ4VIM7H2bo46P+zZbEuqasrLiDtIomeRiHVCV
	rniRZzfjm8m9rBwqcLWodbNO+Mb+Gd1iBclU+2jSYmONe/giDn4FWJM7GIbR23I8
	RAPGUIZTyGm3zLqkz3lA5J5IaU+dwX6ZbRYxLLtVpoRVo9XK/jvv7M8jxiWE5Tx6
	BL8MCVGSVOs6uYd2HMHqzn2p3mIHJBNhREwVn9THNeNrfIMSEePn2216o/+fzHlP
	GX2/ZUqKI43VHnCaWUtcIAoVVZVxvtRYl1my1J5WEgK3Aw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee3n91kk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 13:11:46 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-944138ed63fso648456185a.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 05:11:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796735506; x=1797340306; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nxV7G+Ns12aMa9kpfclH43pPrHV4pEpu9Xhj8gYEWAk=;
        b=UCKylPYf0B43yy2LpA01t6by7xr/HuYv73nMmrBKNIggNRNLQigo9qtsw26dg1xIdM
         2MEagTodtqgUMJQiBirUBlCmV3v4VZ8ajgaL1fGvFLHBJLwbrdpKNUiGEdHslkwKJkPg
         6ozX5I5Mfinq8dbfaVoKksWTuOmfDyQxwegnjLYK4CPrR+zTz65z8gjTH4CzcxPlgWJc
         eVTK3ENhKX07ge6LIBM6ZPMVkX9L1chFIXUHE+9Gx2F0/2n6581giyVohHVsNZ4jU1K8
         3Frs0uSbrsUf7Kkf6UfPAt8t4gm1B8engNr1K/Kc3shhzQX/MbN8IoHghCi9YKzleDNW
         v06w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796735506; x=1797340306;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nxV7G+Ns12aMa9kpfclH43pPrHV4pEpu9Xhj8gYEWAk=;
        b=US3jPczpn9kRJ89hwtgu6D43Di8mksVXkEbppZn2WRkYCnF0LEAosBVsgNQG85czKw
         84icjDnf+qifMWTMq1Ml5W3HqeVDvmHVAxF8D+4XcR90y9Riz8hpVvvrebyl5Qil3vx+
         Bk0nGWCBofTau9r1g0HU6t7nAubNM6l9FNvsNwOy6merrgvedSnZGhpeoMuNvEOpu/2s
         qN2anoNLWKqgcgkYp69jmWCOMjLBh9wMjdc9hRX/xs0P6+9O1xTVjPrfAlcGmNNVVz1q
         /feU1zEiM4+3kP5cgHYx5j+v1l6Xv0DQWeoRF3DB2FZ0eJszyIcTm57nKobjjKMlkAN6
         9HVw==
X-Forwarded-Encrypted: i=1; AL+hErE57ZjpZMsyKkSqeP/wkTU90V8OxaTc8FWBLqXifVLXTQYGp5qKGX5T7guJ6FigrFsN3NYYRXwHpnaYMi8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/qZTXL8/28MtWbZSmHSNIpzcMfwjfQhCRjnWXOIEcRcnnK/B1N
	ZnDohnTqoa/SplBvXqQ+x1kGSKmYJhE3CiMhdrHhDuL8hfPpzUqTd+i/kdETBBeeaK4gfUBa+qY
	IiyLeX3jjBH2rA4YKCHD2+5gkiH4CRbsoHbmGKYJtpzH3kw1TJSR6sTf7iiMiqteetZw=
X-Gm-Gg: AZFdTZfHR9PpTtiXqpoOjyybZ2TZqBjalLqu0hGGc45lP4YZ5dxM2n9ZDVwzVnPGpTF
	D5a8rojH4Momz8R5UckyuK5RMTXWCs73tRv+KWgsVL+FVzHFx1TWjgI4H2kLSwkkFcDWP8Js0/I
	uvdWH1rUarQQDUw6HDPD3FMuaM6SVjhNQnO03fIqapkPlrpSlh2rui/sn1/rkyERYDEs85+SSLD
	OxUazJVb8o/oLzEh3Wl8GdFPDMBFUc1ghuVnMnRboM8iOgSNLGpixGC/jFuagijH0WMiBGmh/er
	SDD1Pe8n9WE61TlZamUWWkOdsej5nT+/aFhqIy1sBAElwoY2Q5ljmCecNSUBEwV4YY8F4q20LKo
	xxAwvdXCSbxecSHdyRvaU3/16XLJkHPNJR5GA7hLeUu0uQ3NW6ijRKqucBsYX
X-Received: by 2002:a05:620a:410e:b0:93f:1d5:9973 with SMTP id af79cd13be357-94a82f44f0bmr2011675485a.73.1796735505898;
        Tue, 08 Dec 2026 05:11:45 -0800 (PST)
X-Received: by 2002:a05:620a:410e:b0:93f:1d5:9973 with SMTP id af79cd13be357-94a82f44f0bmr2011665185a.73.1796735505021;
        Tue, 08 Dec 2026 05:11:45 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c556503e62asm165454066b.28.2026.12.08.05.11.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:11:44 -0800 (PST)
Date: Tue, 8 Dec 2026 15:11:42 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
        Radu Rendec <radu@rendec.net>, Kees Cook <kees@kernel.org>,
        Tony Luck <tony.luck@intel.com>,
        "Guilherme G. Piccoli" <gpiccoli@igalia.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v5 02/11] soc: qcom: socinfo: Add SM8845 SoC ID
Message-ID: <gtqdrhz3zbggfaalyjzz6gnc4uwapjfrxo744y4sktx3ia6q6k@i5flxafshanj>
References: <20261128-molokai-soc-v5-0-144801dfad7f@yahoo.com>
 <20261128-molokai-soc-v5-2-144801dfad7f@yahoo.com>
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
In-Reply-To: <20261128-molokai-soc-v5-2-144801dfad7f@yahoo.com>
X-Proofpoint-ORIG-GUID: FgC4NXv5F2yA-GCP49CkuGQhXUo9BZgv
X-Authority-Analysis: v=2.4 cv=WZ+Z+EhX c=1 sm=1 tr=0 ts=6b180212 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=CjxXgO3LAAAA:8 a=EUspDBNiAAAA:8 a=SZTqETPh-NpWm6PcUCMA:9 a=CjuIK1q_8ugA:10
 a=jFuz_R-ZVVgA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA0NSBTYWx0ZWRfX4jp6KdC/au6/
 3XEjh0qY/F2ES8hFvMXH15F11nREJLJI7i70uFPlES8LWIfySWNkogsjcjwCCiC2AHNsQ7kt2zu
 yYhDX8YGxVAPjlNBKoyJAtr5rvIWlqI=
X-Proofpoint-GUID: FgC4NXv5F2yA-GCP49CkuGQhXUo9BZgv
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA0NSBTYWx0ZWRfXyo7BHzk0EMeS
 adiHrQW+4B34QOaXQcPGPCqU6CIWililmRyf+F4H6fHPBlZNeNZv8w+Xt6G/FecCz5Qy1O8Luyn
 ou29SIphKLNF+DmhQ3WpJN4vGTNpqN1Y45GH6LDN1fdrCs4CAFYG20bH9cUZ/pMHDMv2jwmgS2X
 zU/leVnZEoFeBeXsS487u5CUc0ad5YamiY0+nteOn2EuQBS4FvKxPW6ycWafKT3bshFnCqc8/EN
 trDc7DzrtHNyFRjN+ZpWBGvbFWyKNSAc2hCoGweaY64m3AMTAnNtMasJPGFmzuT4wuh5jY4rOKR
 ivYa7x1gnSCAoRlYcEUv9JJynwOOcc8RG6y1dDoFxru1aNV2lVKlspoYUvppLG5hemKE81JhE/D
 5NoPDq/EYfFOuPLb25sJyNt2Pl4xDGJ7P6kj3ZVBdTJWyC4yEO9ncSa2URgld06DqqEvo1FTd7W
 jUypfAem9BFVBTTCFTQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 lowpriorityscore=0 clxscore=1015 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080045

On 26-11-28 00:09:22, Venkat Yadlapati wrote:
> Add the SoC ID for SM8845, a variant of SM8850 (Kaanapali).
> 
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
