Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797251756;
	b=vVZ8PB0WSFS+3h54tAofcDsZ/RLBpPRrIaqaHpPIdTM12xHWtmZuQFziwi3SO1GWcatl
	 XY36uiUX2l2kjQ/6IR1hQFy4tW3ht2dxjvGlYfJcqkvVBf8lOVm4U2jLaFx87NvIaOIRk
	 EgxkHX/+nb+IXxmq5lgORQr1X4Sk4QfTp+Nfuuuxrfw8KEO4v59S28b5eUQdOkD1WyaWr
	 rrq/l+Mqei9icsdsHZiFeTWN6uQmIABYAl1vzc4f2N8fl+gQlJuW2KBbFCuHEr9N2EGhD
	 EJDgxjsrCmI5uReLUzUB4SUHPhP4As5MQpKMOC+JkfMoUVty0sv4pdOpnuPALfbhKiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251756;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=gid/cR4oHElOW8PpN5OhwSXh5cZ5DxSyZ9QxCgdeL8s=;
	b=Yi0uyEhCXuSsudQCo4AuKMycyuEOAV5/z+EFBtDMl9cSGsb2jx+JvFMZT9nmR+bp1Uko
	 VrGkJA1eb7gkE0asQXAHPD9poAMlUvXRWIx7f0YkWnMKmw4/5wqJh91eXQKU/6s9CrfX3
	 kyO576YRJHFuu/HvZXcDrls1Cr86l5nMN1zQLXHvs5MHWeNujzYsl37vLKEoXspLqpkkJ
	 zJx9cuaco8IQfO/SYv1ad2711GmcAoJMU4eM828+PDt27dfMqdY/GtAgAH45NUPWhYhHF
	 tO5XWvKNuh5Ox91lZ5hgt6Rbp1SkZrXwZteYfPdthGHK31le/EOvFqfBVMujG5srCbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Bhq0Eb88;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cUBkX4SL;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85992606A32C
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:35:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85992606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Bhq0Eb88;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cUBkX4SL
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHK3Q3307659
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:35:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=gid/cR4oHElOW8PpN5OhwSXh
	5cZ5DxSyZ9QxCgdeL8s=; b=Bhq0Eb887Vk5SDNykt/Oxp0shsLi3BBEEwjMt+aw
	YOpONdsHs+MtM2NZG4wQ1ASBqSokh3D0MjAVul8VJmSHsC2xU5or0L+tjm3oeIWI
	jKVdGh11DllOkXsu4MqVjKwOCpriFfeIyG68HNqYGNFBWylIdfPJXMXgDL2Vs0Hc
	3+MF1mXuiB4ZOhr16SDfhq7u7Q7uMDhrRBMAr6oVlufXhBwZccUpRk71pLPUEV0e
	B4z0G2/nXyobxD46zNY34VYPjLUqJbGJUzyJKgFSXMhuFSJKivjvMMz/r26TtQvr
	GQUiKcsKrdbCyHibPhQrSGyp96FxIY+D4QlhL7O45Qdp+Q==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdd98sye-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:35:55 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55ea8213ca4so20305161cf.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 04:35:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797251755; x=1797856555; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gid/cR4oHElOW8PpN5OhwSXh5cZ5DxSyZ9QxCgdeL8s=;
        b=cUBkX4SLUn0BLVMl4KodrSef3AJZhZ5y0NCkPxRf3pLeNDRM+Tqt6LHtgg0qvAmWIw
         ISqbi6gVpVYpcqX0wUfy1nZGj6JBFpz2W/nXlneaa31GQHWDZYcL7fk7Y9IekBfHsR6e
         8Bv2gIuhg7CbNwV4sEAmx9H9faBr9zkZO+xSsTTd0xQoaPBIGtSHlgAHfDwIqecCNfgg
         fwkJC1D/2HKx81NSkKfpCvd+2jpswowDk0eDcWn5yKrmqolkIs5OfxZF1p/E6j2Y6CbU
         kk+m6/3G0l6ROP/VYu//jYFk71s6dntBt0vTNN/F0bwIkRRcLaDqDKICLoUsQB2kJHp0
         Lflg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797251755; x=1797856555;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gid/cR4oHElOW8PpN5OhwSXh5cZ5DxSyZ9QxCgdeL8s=;
        b=yGtqh414eoQ7KZoeulFPOA47fkllGfHC1pkvRSwKBwBoT5rc7i3eVvUEIbHW1aF8lP
         cmxC+JZxo2L0VEiBEAG7ZseUkeIxhknTKrsFZCHQf/ZrJu8QGwe9ONumjcCSEjeuTSTK
         Uso1MjVU/YNBrzUuh8J+SQIzpwLU5i7+fG0LZ1VaK3ltYwMjNAPERivo8iWv1CK8u04W
         ikgF/ej63/lRBKK6n5tLwtKl80fIR8CTPh19ih3bap6Bd0biorr9cbx273jO8tXF6okK
         3FZizhlyhzHxRUWxbNM2hxDS39d4YDsynCRr38qZNJauihYGUwz72b+dB5JOHPp7q8xh
         0C1Q==
X-Forwarded-Encrypted: i=1; AL+hErEmoW7Z2XLewuvYjvwUb7ZhOnI55Ooa1ovweiKYSksO0fLvumg7/R9CR20+1f+G8KWtE+cGOPZ2agMrl34=@vger.kernel.org
X-Gm-Message-State: APuU4Z8PtT3p3Tpje9o2jLcLiISce2JvcmSp+Zwv9eDq/Hjn5BCQGf1D
	mODu/uSIhkIsDUV0c69yrmAsrgQAv+Y3CvGCsm+mNSmCc9JMyLWkmw2StXP0elaqailzuDZD0Dc
	WsDJKlsKKpDZa4TAUcPcDR+teCpSpIuZ+XttLUTWgTYpfaJ0EaNMXE4ABTpBhBPsO09nDk9nWWf
	Q=
X-Gm-Gg: AZFdTZe5LDvgj/mh0YMmRePGJ8OHnHw3DD3Hye1WVUhIfTNC+NHRi7txfclu8A0aEqC
	mBqsUoJGzzYpmvVdDQ6OTqxNtOogw8D2PSLhK3OPrjYP8p5fpCz3f2Wo7wlARHzh8fMFqaGAf2R
	6LcW+Kyffg/x9y5Kf7UqwI1BccrFIOVkb0bQ57K/R4QLq8RD1Mt5ZdEMNnaBxiRnUC/0k7OxwG+
	HUnCJeED4PEfAgBQgI6o0yog8ydr21RPl1rbFVUZRN22jk9YjTQN+uD3SmCKje959thtKDrnwMU
	V4MLjpC+GiCro5MdC+Y9XJ38r+A7Q6c5Hu2QGjtsF/wviPp896M5plCdRS+V5bgoW5s1IolZv80
	kHeUfWDtufbree7lM4WP3Zw4qt+ccApv/thDM8+qYsGsm0Q8gFOsf5ZYac70XCM2LwCN/eCuq
X-Received: by 2002:a05:622a:1210:b0:535:a5fa:ee05 with SMTP id d75a77b69052e-55eab5e0de2mr118024681cf.69.1797251754643;
        Mon, 14 Dec 2026 04:35:54 -0800 (PST)
X-Received: by 2002:a05:622a:1210:b0:535:a5fa:ee05 with SMTP id d75a77b69052e-55eab5e0de2mr118024021cf.69.1797251753942;
        Mon, 14 Dec 2026 04:35:53 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c6d97cfsm10074571f8f.27.2026.12.14.04.35.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:35:53 -0800 (PST)
Date: Mon, 14 Dec 2026 14:35:51 +0200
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
Subject: Re: [PATCH 03/14] arm64: dts: qcom: eliza: Use hex for fastrpc
 compute-cb unit addresses
Message-ID: <dpwmixz6s6idkbi43xerwq3wgnzgt5fi3225gp3c6y4riwghs6@5tax3x74i2kw>
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
 <20261213075441.37369-4-shengchao.guo@oss.qualcomm.com>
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
In-Reply-To: <20261213075441.37369-4-shengchao.guo@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=ApN7T+9P c=1 sm=1 tr=0 ts=6b1fe2ab cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=RUU-80SgXfBhImk50fIA:9 a=CjuIK1q_8ugA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-GUID: OxrZ958ACT2J1BFtOYi66oYvYkBd0pls
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0OSBTYWx0ZWRfX1skp0zjp/toy
 KtJxhwD8YjOp3HXiQ5WJOdkwPAkUBqUzq0E8wNECJotG8g19kmcpZde8v7u6AV3LBfQBUdEIA3c
 hOj5ceDRZLWOVLbHpDyg8PwXa+fEyNtxsXyQDaLEUZGE7cNrxFPnXIC0r62UY7nYb9Pno5XDgmB
 hyodeuscW9ykiJ09KrKf1+jCQEYMbwDQF4pzH8tARypbH2a8AqOI0kxjJIuZ2PCuO1hHWz+v/ew
 w3443SAaOa1su/eVpZH7ewrlca1oH7jYQCZP0z0AxyespOi95qY6+qxQv0rlhTnz8I3HqdpQn64
 YdBzzz8SbOsZt1fodT6UwOKVFzgYx4ocDDyzjmQtlkE0p5DjinG61rFNKLrj1goIq5sBZPdyV95
 TVoNb5tE8Mv5taMjJp8nEN0eTYt0GETmhiZClNze2KIkqMIA6wmMhwcA/zLLlYNRtfF+4Wi3xOf
 p2iWHqNtCH00fhpxLYQ==
X-Proofpoint-ORIG-GUID: OxrZ958ACT2J1BFtOYi66oYvYkBd0pls
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0OSBTYWx0ZWRfXy/XJ6NgZWYdZ
 9FvineJxqCnAFc40iU4tWk3y2J5GHBHAD4EFgDnomJBnH3GyNQoIOJiqJQF17bxZy6/PLegFmtS
 LCfr/qC/Zo/CuX0B54nI4aeexu4KSdI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 phishscore=0 impostorscore=0
 lowpriorityscore=0 adultscore=0 suspectscore=0 bulkscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140049

On 26-12-13 15:54:30, Shawn Guo wrote:
> Devicetree unit addresses are hexadecimal, but the fastrpc compute-cb
> nodes for context banks 10 and above use decimal unit addresses, e.g.
> compute-cb@12 with reg = <12>, which doesn't match the reg value.
> 
> Use hex unit addresses and reg values for these nodes. The values are
> unchanged, so there is no functional change.
> 
> Fixes: 12d7f2067e9b ("arm64: dts: qcom: eliza: Add FastRPC support")
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
