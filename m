Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797320824;
	b=5F3zt82F+ubHvLlvHVEHsj1oPsI60rfE7pohCbxhPk621yH0vSgRBm8lJnLx1clJRqoN
	 bDGFciZBwSwwgwTJhVAdkL9rWr/pzhefHy8QU5zG40+3k0zGFby1CrKsYJVSbd3Efc3T6
	 zJAOxTNcv0zRmHgewqfqIZJpmUq+QEOYaybdTzBJN0dzLgNkj2xDDgQWF4Fp9XbTzN/tm
	 9Vq1wJj8/0/w9WKqeKlzWFvRbg3UvH310Y/Zbfhkjb6A2uxS266xwC7OLWwbSwFmr8UYC
	 OLru3XpphX929WM1tCJtnF3hUIt1XT0pU8hA9EGTIFjbpld1Ucnn/n7f4cMrRVgVwSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797320824;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Nsd2b2NpETyS0Mb6kC6yPmxecw6Z5ygoaZ9ZJXAPm18=;
	b=RIPCKmCicIN6jEBnozYCE/w4hDMNkGaMew6LqOd/tGbWZrf2pzP3olHHachvbRggbI5C
	 1CLlOGK9VM2ZaJneL1HwxxBhCipI4axpuUSun6xXdbgnOF4DqUZJlkdiKLow4a61KuKH8
	 hB0UTGEQ2iAbeWdUUaxmxYa4y1sy+U4GmDlcY3XpZRs4tvdFB7znyAGTa+KeOgydTkb2Z
	 8wmknJDpkDzPBDec55C63AkezxZVV/Gs1j42Ds6L3xdIaBtx/3oosfbb0nZFXvPh+5eB6
	 ZYp3PWZls0cMePI2fMCxiCipAiVPGhqyymicXP4xmDJkFJnnWd8ZxvmLHT5mn6IF+rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OQh1pXfZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="EEzX5/RU";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DC78606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:47:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DC78606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OQh1pXfZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EEzX5/RU
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF5XtFe4029511
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:47:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Nsd2b2NpETyS0Mb6kC6yPmxecw6Z5ygoaZ9ZJXAPm18=; b=OQh1pXfZewBQXI0d
	fPR9YcyDUvxR4y4w316e4em6BJFDy63pKNVSX0ICn8l9i4OarJ+jyHx+Z181OdFm
	sWGrQiX++J/jdaefl9xbQSd/hiJkYh+9GqqCqDj2teWo7vCcX9v1jkU9pZ3b3Viw
	deYvq4QdS+BHsF3nkljg12bacLd0U/zz5bM1hZRtkcDmPZYIbx72G4RVKNdWm7jV
	UjbFyMGF+2BOYguFEKpXmiglniQ7P6XCUwCaUsw17rq1PyNJ/G94BVnTSwfziozq
	cCHO7tGR0NTVbOxEnQgZKue/ysIcp5Qyu3IE8aBKzam71lcd8lwoDb5Ziq4Qvb+j
	DYoOXQ==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh08f7t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:47:03 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e386028a0bso575416b3a.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 23:47:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797320823; x=1797925623; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Nsd2b2NpETyS0Mb6kC6yPmxecw6Z5ygoaZ9ZJXAPm18=;
        b=EEzX5/RUui3JcnU/syOBc9PUcRhzX2bSlD9Ed/Ipykw8iXncN1kInln0PUQQIFdnsZ
         hZZvds9MgqiEPkhb0UwJlwlWz9UAEp0KNUgEFJcHTigP4flDhaXcS5nF8+6CdCcZoNjY
         cP5jbhB60jJT2WVXuPyMk3Ab7NcKXEraIV6HB87IZZ+HwX4qsa2yr/iyXof2JnpdUWAM
         fqlEIp42LBYYezsFm3Jf3PU4KHQa68VQxLnxaugLCSgpQTUqyRDFhTPOgFBOQyJl+b2c
         1ZZ9U7dBGGL+ee0HWvfBGoE4faDo3lEmqs0RaShFEzhpKQBM0D1bky3rHJMdiaM12zbj
         tW/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797320823; x=1797925623;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nsd2b2NpETyS0Mb6kC6yPmxecw6Z5ygoaZ9ZJXAPm18=;
        b=RNjAc8HfXrhg3T9jyfIRIRTcyla/2gSyeVD7ePF6zOi0Bx9r4HBrQjhdPEtKr5LOkR
         aB39PRhYeRntJBiNHQn64urLukOEG8rmL7ertj9HJ2kdUrYUsn6fJcSbK9bHZ9YBHxW+
         3SSIqT0Xq4ak7hPQM4y51XaEjHwbVmqxzSbSoUyDVwIPa2OxH8csf6pf8igCa+X0uJHF
         npSud+8AKtBj+XhibuTmPEPyddq6nK/jsf8RVLBC4zOJWHYv+PwSYksbBoWo1TNMB1Zz
         TFfrgauQ0qQnCtTPbQ2gJIDHwHilub35lc3dBM8w8ctfIeDkOhfrQS7dPR/UQ2YzWFl6
         jDJg==
X-Forwarded-Encrypted: i=1; AL+hErGcWtq5D4aAyryggrZnD/1nld9u2tUANYhJ4Z2AN7ebJV6ovnl1tl5rKY81SWuu+iecn5ibyTocdtJCLGg=@vger.kernel.org
X-Gm-Message-State: AB4q+uG+Kw6uDlCYrJcnX8IC2DN925DNTXsMOsgbl5N8pPksjEkLvV7U
	hJGx+dxImUhaOp3l0v1aPmiOnRXKhp4teJ3apGefThGUrg7ifw2rV+YhvR1K4KAQ+m+cEL95Fxe
	6nbtPXe5s4L4UuNptEQvozh2oTZTLIXetLlQHpgVr4a1T2PmwdxSdzXo55XLvgNRp6JE=
X-Gm-Gg: AZFdTZeygHMMm/UiAjt4QQFSIevfFEOYjSqilbl4I228QSeVuKahKFTOFA2OJoEOSNr
	cz2Ha3JjXVNaw0F4o430Yq3ZaFkhZN6LNPoiHuTGekiJznn7EV/vfm9cVdsIqEw60rF27nsJKfH
	4AMGRfl+ar2pRsDvh4EAvw1+82DwuKaCaixBYuj8kc21NpDNmMFbyVZihb8aAepyxYLnH8yC0aP
	FIvM/rritjBNGCztQAUkDwTwnJcUvAtYoxqNsatWTI8nlQ6g+1tvCAlzi4r5zgnpShmK6eq2qB+
	FG2Rh4LGV53ZD0j2Pg+W/yFuPslsfDR3ki5kDj62/B5ubENjW4rkuDf03FbCJPq0EyGTYGs7QgL
	HEGQ3GazP1KdWaB1YODcZ4+/J9tUquThBve0bNZebfHyNZtmKmMOqJemZyODzz4ERiE2NXvDhI+
	7j5KverdHjmc68
X-Received: by 2002:a17:90b:398f:b0:3b4:f260:72d8 with SMTP id 98e67ed59e1d1-3b8ea028d45mr7600130a91.58.1797320822763;
        Mon, 14 Dec 2026 23:47:02 -0800 (PST)
X-Received: by 2002:a17:90b:398f:b0:3b4:f260:72d8 with SMTP id 98e67ed59e1d1-3b8ea028d45mr7600115a91.58.1797320822304;
        Mon, 14 Dec 2026 23:47:02 -0800 (PST)
Received: from [10.219.56.59] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1b0a8bsm1103317b3a.39.2026.12.14.23.46.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 23:47:01 -0800 (PST)
Message-ID: <66c513df-afa3-439a-9d99-531f363cf660@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 13:16:57 +0530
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
Subject: Re: [PATCH 09/14] arm64: dts: qcom: milos: Use hex for fastrpc
 compute-cb unit addresses
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
 <20261213075441.37369-10-shengchao.guo@oss.qualcomm.com>
Content-Language: en-US
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
In-Reply-To: <20261213075441.37369-10-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzMCBTYWx0ZWRfX8cp2f1buzDhe
 zbSBYkpTorpFvG9EVZw9Cf6iNneizkZBtuWXGWGqAkaNQh3cyIpG9MOsGJ72fHPrjoHArwFyu05
 /26YvIVP3Iebp40SHbO4yt17MW/W74nGPdvtvdaatEj3Jlw7tSZjDBwhiv1hW9D/DjjX4a/iK8y
 TrN7eP+n48cNIkLzJEhgtOaDWK5+f6Fm/J5EpV89+j6VyDg8MHKlUCtPiKdLLue6BfigwdP/Lgs
 nea21ElR8mE2gQBlN0ah8f1iX59H8yaMlrh+X9O3OHd6wFKpWV4BaNOOwcCzwKzLCTHLl8L3WxH
 PbhoBNpcXSnmTHFkJ7GiCJQfNjCZbqkg4XV/5jGnSXI0DTOvgU6nT0AeDxGqU9v0Jwa8B6jM+ET
 mOJq48UqJAGMRsrSJXU2xUzmQGlHTnrdFoPk+CRGsacSU9zxULY1HsjOPIabmEfj+RhoQn9yDrk
 ephxDkd8SDGIMNGpb5A==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b20f077 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=RUU-80SgXfBhImk50fIA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzMCBTYWx0ZWRfX1jlVuf2+wxz6
 77qIhPteR89pM0ysvEuIaNZDWJHu0fIyuxsuONGta1ab0xwzH9klOURQRQpOkS9BGy9VJhMl7A5
 sFMwqW55XjVvoNlikUi2TQ0V4VRaKcw=
X-Proofpoint-ORIG-GUID: kmv0hy6px9xZJwxHHVExemC3kbyb9FSw
X-Proofpoint-GUID: kmv0hy6px9xZJwxHHVExemC3kbyb9FSw
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150030

On 13-12-2026 13:24, Shawn Guo wrote:
> Devicetree unit addresses are hexadecimal, but the fastrpc compute-cb
> nodes for context banks 10 and above use decimal unit addresses, e.g.
> compute-cb@12 with reg = <12>, which doesn't match the reg value.
> 
> Use hex unit addresses and reg values for these nodes. The values are
> unchanged, so there is no functional change.
> 
> Fixes: a6a2c01db720 ("arm64: dts: qcom: milos: Add fastrpc nodes")
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> ---

Reviewed-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
