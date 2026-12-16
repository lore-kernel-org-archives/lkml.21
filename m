Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797428583;
	b=1sGeyDZv1JSSwE1RNsQIea5opbnSAdfJZkDUqjhhU8KUJ3Wz8lqPpxnV3CDH0azpLDpV
	 DB7cZsBhdmUB24bnwJeKP+cproPL9A+fBGCBDQUwbsAUW2y3pETedjHDwlDnE2T9TFzgB
	 JqtSmmv7m1r9d1Xyu3EHpC/vYms+TavpFPkHsl0mxXelLDHPcgKB5qPqTuu/6hhr2qt3y
	 tY++sz/02zh0YcZIafXes6FtaSVMZrjo3G9vViRKxGAoh3zq+tKvuUa2S4DPnS7xAsBSA
	 kMg1/gUJ3k0j9jWhYkNto5YXh1I+SDW0aK+11bbZdwXM81YgP+uRsFWUNAcu7LkA2Vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428583;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=DqqClMsPKgVNz2ull0JqOnMffPiwBwVUK5jG2z7/9Ws=;
	b=jsVsK5kBy6KW5Z0VhB7nV3d9UZbUEWk4zRXHJofCDqTsFBBPFE51kOjC/L38eq425j1o
	 RjJt4A1OPo8vS1MM0zEtiuqJJpC8kjYQInKMwkFUtnSwQXXtCYe2gRQBDktsLfQ1wg1S6
	 tN1cxmBLHok8kmCY/Nk5r4Vu7H8Htm8osewQgYEV81MJjO2UZ0IyghncZQc3ZhUzPsRRp
	 74yNz+x6VPEXFr3AKtTiOf8yUl88uWhSLbH3FtfltwdPdJjxSQgVMOMwv+MzZw979fmAy
	 FsOFP7aFz8+qWBnp68B0YwQFbj3Vidf7CLXREXH4WnLokO0h39WlPSrdI+ZTgV0Jg4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QKfdg7HM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ifj6F5KJ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 095F5606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:43:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 095F5606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QKfdg7HM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ifj6F5KJ
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbgnR900176
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:43:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	DqqClMsPKgVNz2ull0JqOnMffPiwBwVUK5jG2z7/9Ws=; b=QKfdg7HM/cez4IFD
	6svLIS8VVOXor1bPij1cBrwYZdNsFh82/tXaoWwbVdeOdbFa0VQwUzDX7LEZm3oR
	itImNaj51qHMrSB+Rt5tGz9ghwP6ThgJHoeoiQjj7tIV3vcaUX7tsM3hfdLW9QIb
	z+zo2FV+s3KUKOHsCwk0o6AFUWWiggDRk3DPHrA6+SQROX3grEecYIINXoYMt4vq
	p8oAK/8FQGVzFls/xqB+J0ieh7syQ32KuSbJEuksp4geIls5E0WGQpymItNnjmfY
	wetGxUWGGr69ckEYyFd9+c7BhLsnBwMQ9K6LbBI/4L2vv/X5fc2xoKRxbxij5LLm
	yHDVGA==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkmw1t2p7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:43:01 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f52aefa82eso589135ad.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:43:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797428581; x=1798033381; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DqqClMsPKgVNz2ull0JqOnMffPiwBwVUK5jG2z7/9Ws=;
        b=Ifj6F5KJOGynUqkr5lVPMLPnnV4iUTmKaRhXbpU6+yZMK1TnRGcO6ruXve3rV2invm
         hSw3t8x/gPx6ubElrQ+I19LEazP1odIbbtZqc/+pHOtamSYf7JBtocO9GNmoruPND9Pg
         rJNg+SNAQi/VONbR51GRevETdIWhDctX7DnSvusIyCL8I+fBOVqICzAZTBJjx17qbfJb
         qKL+zrjAAfESrXFoef/2g+kJfcGvRDxyEwKStUz7yWUZexGAuU4kidOHfgiqujx4awXy
         sTU7YqYIT3ZAkySmmyrkFzIYOUpbv+qQp4i2pGbNw5z8c0uVZiAEe88dzQCZxL4+OqBs
         sOQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797428581; x=1798033381;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DqqClMsPKgVNz2ull0JqOnMffPiwBwVUK5jG2z7/9Ws=;
        b=DIynldSTyuc0lYc5WmM+hKncrwQKf4CQGpRZcOSDxvfxI5v+ZCOz6N3M+t5WNZ05nq
         /rI4wmUKTQiWlXTLQ9qFmcqovWFPZUeVPOukctIUOA1+4PCT3fnIvHiwN4HmoDDd/Rgi
         rWVBxOBHmI/HJS9dtmdjTQwCnBBpujCQdInKCO84l8YU1KmbBcmtYY5zEA03kmphinCu
         SrdDVmqKxloZDSNb49N6yKAvpgFsPJbTe1GOhFXP9zkKQS1NsNjOEn7e4HKAFTPG4x7f
         DZ7mM6reKlk43V8z55VNZrscRNaeYrj073P5ZpMvyWFbvx7IO9ZnEJr87KLD22pM+CsH
         Nptg==
X-Forwarded-Encrypted: i=1; AL+hErEQLSBpiBBu0Mkf5Do0HSfOFaIbCEKbe46+5XYADfnJK0wiPp42cceIJ3uOpfB2bwmO4m2Tx2UssBxa+z8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFgYrKvkzTHu6WVa+3vdYeF/iTVuFmO0TPLDZoVeipIPg9bic+L
	smu37f4V44qKEHbczPVxVQCisYYLfW+5OOWJuj7nLT7D1NBOCGO4fAPhHxnUJPjp3mvyeQejP8p
	u1IriVe4v9U280PBlv5xz/wiS1peLviZyc63a/MtjfHh9c/gTr9Qk0+1YZIxU0D07ZUiqX1hBEZ
	4=
X-Gm-Gg: AZFdTZf4zJATe8H0//z7ASHmBFG6/0fDUiXV+kRf1A9g+IICJdtDWGHK7HYdO7gtZIS
	a5y6cpMke+pa2N6AqPFnE3hcv8WB/Rcapt8eZ6wt+1v0JTkxRmICkzSjBs/P3jgSMpca6BHT+dw
	hxqVG35sIRv74BDydZ+e7zOcDjk4NcPFhg7VqDFXLwMupvG4cOI6MyrwgRpv8Pws3r1sjgeLoUJ
	cAf4sh8QmF1B/zAGzjYNRVCsHt0uWOW4J9+/Cc4Vj6YlRIyEq/+MesAJAycQ5qZC5hwWAhfXrIB
	Me7Bquw2mEkg1BxHKm5OvXZPb82n+e+bRkUHPL4NW0AwehQRTstp7pdhl2pg/JZKzP7h4isEpnr
	5/cfYc5/1fxthfggetdmzw9XVl02aCCraWbc3mmKkn3Of53rCRnbQ/sDb51Wnb6ayhrqBN70s5y
	84gY9LEFAbOmNRRZKd+UyBA/XiJIDnC2akOuYB8ktdlnC/2RLNWzx4wblUMBWTJe9mOuttQumiv
	Xo=
X-Received: by 2002:a17:902:d2ce:b0:2ed:4b23:c41b with SMTP id d9443c01a7336-2f51f437bbemr43753215ad.3.1797428580762;
        Wed, 16 Dec 2026 05:43:00 -0800 (PST)
X-Received: by 2002:a17:902:d2ce:b0:2ed:4b23:c41b with SMTP id d9443c01a7336-2f51f437bbemr43752705ad.3.1797428580210;
        Wed, 16 Dec 2026 05:43:00 -0800 (PST)
Received: from [10.149.117.242] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509b9adbdsm47158555ad.49.2026.12.16.05.42.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 05:42:59 -0800 (PST)
Message-ID: <5f05e8c0-b78c-4bd2-9a72-0c2669ad6106@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 19:12:55 +0530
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
Subject: Re: [PATCH 2/7] dt-bindings: arm: qcom: Add SA7255P Ride board
To: Krzysztof Kozlowski <krzk@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Yadu M G <yadu.mg@oss.qualcomm.com>
References: <20261216-monaco-gearvm-dts-v1-0-39a5230075c0@oss.qualcomm.com>
 <20261216-monaco-gearvm-dts-v1-2-39a5230075c0@oss.qualcomm.com>
 <67f13006-ab1c-4ae7-8be9-2c17236970be@kernel.org>
Content-Language: en-US
From: Ninad Naik <ninad.naik@oss.qualcomm.com>
In-Reply-To: <67f13006-ab1c-4ae7-8be9-2c17236970be@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1NCBTYWx0ZWRfX7IJRICJ4lAp9
 X6w+xruxBjtwX7bFQM2QjFJzDpMSr5N7gDnj5iZD4bzFVsR11neTK5yIqAmznb4dBT6LJ2Yfrmw
 Ap+32V1fNNmvJQVKBBuH9svcpZwjOmkTFgf23N0F+VKQXz7/YkbjpZb67ewlfMoH5CkX+Z0SRMk
 mkM4G3SWd6qOiA8AELyweGPalugpRMYVdByhD30ITvUs78nF6wJCdRKcBXwvTzttROm5yK6MLto
 BDZB1bVdQIErvbNEJXbnYdDgV4hOdJqlXB3zPvHBQ6KCHVcGjRplldZnAh5tA44iwhXaoIOtQwM
 rLNRC2ku3NsM9t0ZzMvMzXhCQtz+EN4YnAMUFDdlk7BLJMKkfhfHdr+8vbpu8rjZwzClvO4t9j0
 10zbE4XKVD+/uOaxGNtrai+gpO35PL3F3c+ACB4a+HrqeI3ZmScbhfnPu7y8nb0cwN9/N9EMNqD
 ryogRXfd7OHC1PYpm+g==
X-Proofpoint-ORIG-GUID: yNKuXHC5xKVs4wnAGQJpZL2zTkq1wcTV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1NCBTYWx0ZWRfXxlrY8QDiH6zK
 9lU1Fd+86VRf2tIFI9lfmlL1ZBGHP6Cdc3Buu/wZgYrooY3JXbKNueNfvjGTGefzcWx5UANmtjL
 lsk4ZbpdHP0/8be3PVT7mkDkA2ErNec=
X-Proofpoint-GUID: yNKuXHC5xKVs4wnAGQJpZL2zTkq1wcTV
X-Authority-Analysis: v=2.4 cv=LpcHWXdc c=1 sm=1 tr=0 ts=6b229566 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=uVNn14UB8zRmxHCGjBQA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 impostorscore=0 adultscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160054



On 12/16/2026 1:29 PM, Krzysztof Kozlowski wrote:
> On 16/12/2026 08:49, Ninad Naik wrote:
>> From: Yadu M G <yadu.mg@oss.qualcomm.com>
>>
>> Document the SA7255P Ride board. Like the other Monaco boards, it uses
> 
> You need to slow down. Send one patch, to get the naming right and
> proper acks. Only then send the rest (20 more patches).
> 
> 
> Again, we do not use the name monaco at all. It does not exist as a
> compatible. There is such file but as you can easily check it was
> renamed. Keep original naming, so describe all your patches respective
> to current naming of the product.
> 
Understood. monaco.dtsi is only the renamed qcs8300.dtsi
(e50e601ef5b9), and the SoC is still named QCS8300 in the compatibles
and bindings. In v2 the commit messages will describe the hardware as
QCS8300 and SA7255P, and use monaco only to refer to the monaco* DT
files.

I will try to first send v2 with only of the binding, like UFS alone,
and the rest once you are fine with the naming there.

Thanks,
Ninad
> git grep -i Monaco -- Documentation/
> Zero
> 
> git grep -i QCS8300 -- Documentation/
> A lot
> 
> 
> Best regards,
> Krzysztof

