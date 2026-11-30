Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796040926;
	b=wST16HD9WubUfKJc08kHiVI+AcrbkVt1hzN42dJ3GEokqGHPgqXgOyXU4YogBvZ43+dP
	 Pe3Rusj9iT3WvBScebt70VivWh6V84dghl8H2hGTAqlRMhseEDRm30zh6uOSna81AQv+u
	 QO65qxRvlngU/PMCrwCTnDdkOWHsEV9mD/n6lnD9KGvX1fLkpeJmUcfaqVebbRtQzxVGa
	 CFPxlO1Hha9Hx9lEn8AQtH6sAWGY9b1m7YOIgkHpr1kNz32amPBwwkavgBbtW2uED/60x
	 Xvtd4mNOsN9G2wRLOFtGse+XtPyTzPZpDRmQvdjAspMt3wiSb+5H+B7pxYvQquX6fLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796040926;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=E1tWCrUdC6cK8DkX0llTMWAudV8CcL+AMxcq1u+8FLw=;
	b=oPzNJlfUCXUrbvLZbQXZakKL041i9N5BXykN/kTItUq6//yTgqojhLGen3gwImiygSFH
	 MOKYzcfU3yRDodBg1ZjGScbaXJiH+V7NhIfFD3ANJQXuXFqJy1t1KTfCyH1i8C5t/2X55
	 bPmGibf9E5pp+e7vU6B0eoUyRHVNfJU9iDjaCEiYABZZQ1PMecmbwQOhI1AXZBTL0jt4q
	 kGsbSBx1sDmsGjlk69qbJpaD4eizeZ+G5XqI336/GwGjLUWOuoW3+IdkweYQ5FH9gmXU+
	 gO1Za60jEAmnsobeBcJ3nqKxTpwuD4a/48fDN6kfDtFl6AvVfFDy9jwEyMJD3S91EWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pcB9oJ05;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VA7rT3NK;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D1EC606A331
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 12:15:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D1EC606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pcB9oJ05;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VA7rT3NK
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUAI4DV1970462
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 12:15:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	E1tWCrUdC6cK8DkX0llTMWAudV8CcL+AMxcq1u+8FLw=; b=pcB9oJ05HPOKjSsz
	VQBNzJOrqgw6lQmjnDx9mLXbcmz1UHXFtiwaLNhTA18EKVFN8XYDv7iF9PDLZ+/e
	t3xzEGxt+VnxqrVxANPAFE/HzPFhxa8De14MO/5ApbI/xVquXWQM0oZ15yReo+/v
	l4vgmT89NMohhb00kCe29q37nW1m/D64j43TBPKh4Ppl6Tl2NQp18AgAr0fFo828
	pMxiLxXWbzMNaiQ2H+CugskWUyjF+P+qf1/spdyfnEgxSqCRq2+yhBFy8VKZO6hH
	sPfxXNBK55HhA3B/+39PN1dU+7QiryppTZC2uKSHyD8pRxExMm6B4qwlmJjYwyD9
	9ZUiHw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9793geug-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 12:15:25 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-530cd3dff25so25167401cf.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 04:15:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796040924; x=1796645724; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E1tWCrUdC6cK8DkX0llTMWAudV8CcL+AMxcq1u+8FLw=;
        b=VA7rT3NKL4qC4uVQSrNtqVWSDq+o4aoF21wNJyn+XMSuigMeru4udinc/Ysh5cMAo1
         wptG3hj2vLELYxwppQiEunB4ST2rNs2U/oTZ/7XUIqMzqbIpnY4jz+AHLfTLm1h37xO1
         ko+5tZ/yOO802gyM0HALNV5rbkPgR2fvGc5CwrNu/QZwg19KRabaAi8KJBofVyOJmQ38
         nhR3oLE7slNtscm5+rRAME9sgW7ksdWwwkzcxLGuvopB/R/XK7KcKUoSKmG4r0OmevZX
         oyHt5Wm7EfR/D8ZXTHcu9FEFC8mchxPlJKMOyDHaq4iVZQMVvudD9DP6NDxv9kj7zP2I
         kZkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796040924; x=1796645724;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E1tWCrUdC6cK8DkX0llTMWAudV8CcL+AMxcq1u+8FLw=;
        b=2fP6x5Gbvyws2qPBCqqozC6A3XwwLOxn8MsMmoBRX80RhoFJT+gneyegZmwPBlk2D/
         faoh40JWCrYTI3wR3kYFK5M3Plc7KZsKyRpPgmG/Cq4f2mDsX30q/juroiJ2xn93o0e7
         D7sS9eVFL3hoWQh4yjPSnk6zuelweCq99GSufGVmQ7zzSYBavxN6BUvmG3ElQ975/REc
         3KTsOLJot+GEvptdRoqK+mfnU9xjUQO0CPBkQ3W6YYJdNg2y0sQQN87xGEEQ49Ik6wv2
         tW+N+r5qCeTUg6GcPxRJ2xnny+lyHk+M0D2lrXQReUqv9/Sk/aptHEoh5LWNzyX5fkhE
         GxrQ==
X-Forwarded-Encrypted: i=1; AL+hErHdYNB2lsDlZ/Z5k/BwYlPzv93wQX8EjfJw+j2X8otiLZjvwFiC6f0XNrkgYtfCAdn494FZyAK379dRfYM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9GAI+gGVrLQulvo1OjRO1oP30lV3QtZcATjlbKxxO0rUItBH85
	yXZTTDpG6qkSZZrvP+GVKoD9B6iXr6oQ8cPI/M+iPCt5GcOMSEdD+uvWMouson8vfItpJOVMw0m
	Lhx73ILLTd6DreiIs5xDS0IpU9J4EBOoyXe1ObbUHbW8GmeMh3a7Cb3AJFB8fhfqNVxI=
X-Gm-Gg: AZFdTZedgxmZFmtHDGDs/F5UntKyUJtS23AU3GCvx8xPPB7TbTFyZ+NmezFMHFuki1k
	hPssGSiM+BTVhwWJDXkCqkRFldE9+LYrDPnUTylcfUM3zdmlVpfPvaQmwDuGMPbMF+ToCQ5OxWS
	c8eXSfMM0ylG3HnzjgRYcmSEKurLTf2f7ONDkY4Zjp1lbdl6jEpZ1Q+JAzMSuSq6mYl4gnHjGcY
	BdfxSK4UVITejMEcw1kbqVFIDi1v/axdolzQkm4vq0sHPSP3Wt2VJIbVgx8IA+gerG4ZYqY289E
	9zWOVJDSQSiuCYr9rIvh4zmEsh/7SgKxG4DVh3B6fRcI2TS8xWOprP/tzeRO5RUmWpfsyseVmb6
	NijQhqUYfbavjTF+/nWdq8LWcWxbdYFqzVv8R8e7XZaLcwR3UAou8qayfkKa7/IhECaKxa4I=
X-Received: by 2002:a05:620a:8cd:b0:949:821d:98 with SMTP id af79cd13be357-949baa042abmr6077701885a.4.1796040924281;
        Mon, 30 Nov 2026 04:15:24 -0800 (PST)
X-Received: by 2002:a05:620a:8cd:b0:949:821d:98 with SMTP id af79cd13be357-949baa042abmr6077690885a.4.1796040923555;
        Mon, 30 Nov 2026 04:15:23 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba36e355easm13667106a12.3.2026.11.30.04.15.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 04:15:22 -0800 (PST)
Message-ID: <d57f4f9f-4d49-460f-ac71-075616cfbd95@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 13:15:20 +0100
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
Subject: Re: [PATCH v4 1/1] arm64: dts: qcom: lemans: Add Vicharak Axon Pro
To: Ajit Singh <blfizzyy@gmail.com>, andersson@kernel.org
Cc: konradybcio@kernel.org, abelvesa@kernel.org, robh@kernel.org,
        krzk+dt@kernel.org, conor+dt@kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261126094818.77473-1-blfizzyy@gmail.com>
 <20261126094818.77473-2-blfizzyy@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261126094818.77473-2-blfizzyy@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0OCBTYWx0ZWRfXwI5Lb4+WFdva
 lFt9sJ5KO30/diQJ492L5bCcvfGdN0txRPCgXHmKzqJjGap2kQ7FG671exvuX44g8H9IV/M1KPS
 oWsGHZbdihqL5nYru5KPgFLpxAR0sj8=
X-Proofpoint-ORIG-GUID: EN6t55XTsyyK7yuHTCWp6v4qmSx0q1AE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0OCBTYWx0ZWRfX0+ntfAF1FCEd
 NdF7ED6kfcFiTu3oEJ236xOhDbutQ033sDj15K1JSx5dPuz5WFkcmQKy8Hd1kvDOP/cseVx3UOB
 rWdqPPchWJouTpAfjkEGK7BIZbtivIbcX7/638t4cRO9JtyrWsh6wP36w8KGY0U4TMnHVwt4pHU
 vjeFNhoRo1aflg0+eFSg81mumKayTT1i2a0t1UIlQE76H8TsROpDIod8JLL6jbuy2GoWyPhqBo6
 6BNAekNCBUXxCfPh572J07Dn5eHHrnt/w2Jq9iVX1q6pZbTfu5tIIYMj3VLlXjCD66ygWQUhpGZ
 rKex9K4/KMifS2aVQYPNEqWS/HHY3DbF6i8W3wMvJz47RGYmw1muJVufA48RQx1EMg/5vp6YXIJ
 Xb9SX8CLgPsNRs5oJyTrf1DKUWvazWCF0R3bPkgdxDkqvMiVbp8YyPmphPIEjNncCTrw3usds1c
 p+haySeT1IrOc3kvWow==
X-Proofpoint-GUID: EN6t55XTsyyK7yuHTCWp6v4qmSx0q1AE
X-Authority-Analysis: v=2.4 cv=GP2dgeNK c=1 sm=1 tr=0 ts=6b0d68dd cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=cKkmK4qEGt6ZTDJnE6IA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 bulkscore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300048

On 11/26/26 10:48 AM, Ajit Singh wrote:
> Add initial device tree support for the Vicharak Axon Pro SBC based on
> the Qualcomm QCS9075 SoC.
> 
> Enable the debug UART, UFS, USB 2.0 host, PCIe1 (NVMe), GPIO LEDs, GPU
> and DSPs.
> 
> Signed-off-by: Ajit Singh <blfizzyy@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
