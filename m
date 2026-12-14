Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797251936;
	b=vMmyTtQI9DfF+N1T/EvOjs1NUVlfaMD/0hc1KfGH3cF5hVv0s2oY2vOG+k/mttUN4sbY
	 Vw+nxpgF+lIU9xtaBOFsRr1BytAoG252eKozBaOud7emdPIfqFt7j83TBXc2tygL97uWi
	 63gzfzyHoLWed10F6zGk5qevWjwQIIcT5iD9LLdN2zke41JrCT1Uo7KqNbPAGpbD0UUHs
	 IFl1WCEpF4v7qj7AA+IW4ifobS+ZGZRQAZ3Qyp0SsbSSzXbYVVumkcSFmmc63iU1o1kpm
	 WYQZa660+IU1n1hl4KDSsBmOivrzrrr4EqAw6XWTX+qjh6cxmcjyMzHatgoss9RKqQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251936;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=t8wGIgaWKV6Jt215fX2s0ksA5EnspYRl1CPCpJIu4dQ=;
	b=V3AhlJpSA+1LBTApt3qBGxnL/D9hyaGG/idpkoYieTUE+qDuxZmbDmb3g6cADpWKJcTX
	 ETtOzi7IdfKwrKBIqq78+desjP6J0NsLcriIikLepBkMTF1LfUNGsNjBbqnA/7bTSKKYr
	 kSm2XQDyOpvGVpfo00rYlMAqcK4qgDIldmv7gL+8cSaS9RcyVp4vZyZk++B0aFnKaxJ+2
	 KGhcGB1cfGTYTDS+8qhsnpp066D/cQwIaFYl5JdKow5tqXZKqckUjOhoLQbX0ah2kCJZ3
	 G6cqsodsg9mPyoA5enEYGxJdWGWZ4q+jEBII3Hvrj8s2d8nMjoc9vtkQXFVpCcE6cPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Xo+IXyv1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=buStbcT7;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 216FA606A329
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:38:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 216FA606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Xo+IXyv1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=buStbcT7
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHKm03927294
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:38:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=t8wGIgaWKV6Jt215fX2s0ksA
	5EnspYRl1CPCpJIu4dQ=; b=Xo+IXyv1CX4gWjrRjtXiPWn8mYbAnxVJxss7AwNV
	eaEOkfBhv1J1l827Jgee3Upl6zl6iPpJ7gSQXid76UUofBLpZDwUYH4eftB4bErL
	CdB4IL/FC9Fnb9rQlXSuGdh3ZmivowpAc+UQJkW0fzmNlx6H9XnuWHcTQ6u3GV3A
	O6omoOSq6TnC1Vk47ukPRpQ3pzMvjbc+wuBvJQ2pitjGOyl1euSErVmOUnZedhEU
	bRk1HSsZ/C85QAVsaZlx3ywSskssDp7FxQJMhVe4sONOgDpEPT5iinLNkqXjayYt
	qzjSnazu5cb2XQyVVodm212+yjxAkBhntRvtmfZJmQqyhw==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjegcgg3f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:38:55 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55dbf67a45dso40301601cf.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 04:38:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797251934; x=1797856734; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=t8wGIgaWKV6Jt215fX2s0ksA5EnspYRl1CPCpJIu4dQ=;
        b=buStbcT7zb1DgeMQ/yu7RYemzXnpdnJSlAH5svU2w7kYgG0qRggAECCzjP+JgRSw/M
         3LmVNU3u2/e7F6HNEORJawQOtHTQhTEuQH8JokDBcm0lodPrabGXPCiPiZMAvqfhWK0K
         wFcQS2RWWb2SqX7kP93y4EBlmhgHkJqauDj39FlAYAEDrw8fOUW9AarZBL70+OWJ/fTZ
         vc+dMUxJVQdcAwf5EPeqYcN7qpByh1roEFiFofCPvFvu7u9kFVRGaDvmFkTKafWPp1Sa
         n6l/Pn9DdagzLLcAWVScKOWhxwthEdkX/RH+r22+mAOK/SZTyVBqTjoZtGTauB7HR6H+
         9yOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797251934; x=1797856734;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=t8wGIgaWKV6Jt215fX2s0ksA5EnspYRl1CPCpJIu4dQ=;
        b=m2qiylOEioIf+8Cfl8AHvVGnWoKhYzhIV2fCLEMiw4jFJxwDqJR6zVknT3EQUuwD9e
         1OtUU5lpeLGa69Hj720VeR3jVLLDg/9Ryd1upMmz2HfOfH6YgGaZaeviqJCR4kVNTfZ1
         7dIXWdvmrcuaD2DPsAvduKbVyDr3glceTWAADIcxZTYWR3uJfRJ3E0ZyhagmKvOY9gGF
         /gDbP7QgusvQZSzWbLR32VzPlzHbmE3C4qiwzw5LpjFOy+SbotM2jStdEfUFbD2NfHwB
         5jNVit5eZvx1Ql+spHH20Ky+6MKcr0oQR+hcvDmyIsfMCXh4R2CPGybeGBb4V1VZvaL2
         Jvdg==
X-Forwarded-Encrypted: i=1; AL+hErGejYZa5vbGh2IlnboHv9c6UbVyJIDzixn2TtARIdtvvRuUS0lEjXG2gJAurYAZiAhXY1OGgqMR415NxMQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9hvIjDRkInUfDVPoi0L3GUh02nzh0JO8G5SJxuEzBL1SrBrOrw
	m250LoHc2gniOzPPNp/0HUjTIEVl4QhYMW5wj04jDBrjMIhy3xyIXpgs9xLxBGqs0kyT6nzTUYU
	1XAKDVP7Stqd2axQp0nJZruYBgot2zHPS+8ZIENkLKQT6swVgtXQ2cSkPmIUa7uDY9UY=
X-Gm-Gg: AZFdTZc1gG8qMwm3MU09p5KEejL57BF33SFTqudzoSP6mxqtjMMo8Oa8w6GuiBaDq+p
	OO7EZdErsKwGzjnU2CpWNzdKNTj0ewTLkzuuMzI6f2d7YCiCcU6hSiihRxncmNQU9UdmXDwxfII
	V/FBOsqVnrUSmhcrFRoulH7SATp7rn2SWADdylfRVp7UAbsQSpzq1xu2AfLcrSfwp1eYwIX6nOQ
	EjvS51XuoSWrJ6eUJXebCiO3+NsvTnaD4ssxr0m6ECglHeVtHY7cza+u15zc6zB0oYS79UW/1eI
	D+NGuWtEJsMJ0Oxp/XxTIzCFMgltexXwFUxLn4nDU3jskhirYLNVwYQVRF6ZSiBsSnPuuDDearC
	L0PKyrkbrj2dd9HI3JYLggqEZvMcBdTEyYZOYg/rz8//2+LG+dhdeclLH5wrb4WO1iy68AtbB
X-Received: by 2002:a05:622a:ea0e:20b0:560:2b9f:4b14 with SMTP id d75a77b69052e-5602b9f57acmr1595741cf.19.1797251934017;
        Mon, 14 Dec 2026 04:38:54 -0800 (PST)
X-Received: by 2002:a05:622a:ea0e:20b0:560:2b9f:4b14 with SMTP id d75a77b69052e-5602b9f57acmr1595531cf.19.1797251933381;
        Mon, 14 Dec 2026 04:38:53 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5601819f68sm169760066b.82.2026.12.14.04.38.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:38:52 -0800 (PST)
Date: Mon, 14 Dec 2026 14:38:50 +0200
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
Subject: Re: [PATCH 14/14] arm64: dts: qcom: monaco: Use hex for fastrpc
 compute-cb unit addresses
Message-ID: <ol4sg5w5fymtcpmajvmk4f3uac6xuvgiozsgp3hl6pzvq3k6lu@twm2eoysqlf5>
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
 <20261213075441.37369-15-shengchao.guo@oss.qualcomm.com>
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
In-Reply-To: <20261213075441.37369-15-shengchao.guo@oss.qualcomm.com>
X-Proofpoint-GUID: J9Lb236Olz2BShUMj94hBGX73PRWq-Z-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfXyIrPVUr4M4Gw
 iyvNVQ6HbrgKgQCE6bex0AvzFM1TZyilrXNZnQXpFdIlxi0+2Tb8oDQ0wewpz721mp/PFdZlK6o
 dm8gV7suIp/IxRDoeOThOUWzZ6yqBeZ6pOi2rv1ZPeV+4mCDNOy9KcktI8O4ZfzCbyFgyR30MrZ
 uzvxVyQTvQAP5EUB2/H3OoMsPLKeKAOxHHdgYPRWX+9GDvmJ4w5OHnSlcWjs1YfMzCo/F5xpCCo
 i/qVUN3bGTlvkHAG23KJNZKDIiRZtGELh0uqTFNAFFqT3tHOIDrLsOIcE+JT2908SkLdALzhTn9
 qOO9GVZyQPoWoGq8L37AV6xK9XJyPVjdUm6+LAT9h/fPPwNF/uSQu4aCLgM0QOaqM8y+Z3UefPm
 75jO01Khx8UoSyTfTazWzQkGOXh7zAoPXUgCxt+Y3ueRMdJeitzdLNo4cwuT8r7ez+abmkkVVGF
 mVY3XO62RAII87Hu0qA==
X-Authority-Analysis: v=2.4 cv=cssOAF4i c=1 sm=1 tr=0 ts=6b1fe35f cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=UnmyoNk_uxlNfbwS11sA:9 a=CjuIK1q_8ugA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: J9Lb236Olz2BShUMj94hBGX73PRWq-Z-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfX16wwpUqTkd8T
 JZ98G9egdrH8bmqOr0CO5yWVBf7sZUYSDqB+zSxzjp05a1H2T2HzxrqJeUOLjw1vGcadwDl5vBf
 saPe40NcnuF6BsTxfry+yQdodYpM5Qk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 adultscore=0 clxscore=1015 malwarescore=0
 priorityscore=1501 impostorscore=0 lowpriorityscore=0 bulkscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140050

On 26-12-13 15:54:41, Shawn Guo wrote:
> Devicetree unit addresses are hexadecimal, but the CDSP fastrpc node
> names context banks 0xb and 0xc compute-cb@11 and compute-cb@12, which
> doesn't match their reg values.
> 
> Use hex unit addresses for these nodes. The reg values are unchanged,
> so there is no functional change.
> 
> Fixes: af0d19ea5a31 ("arm64: dts: monaco: extend fastrpc compute cb")
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
