Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504993;
	b=5fk0AvNZDJz7+N/WANMg3U6ct1OSITql3e0bqYRyTCQhrzPThAIwLzdWI/cEGs084xIt
	 Qzj83RkWqmcovDucX35i9fLOffbMpwhHpw1hNAMYYUQy956afRsFj1KRRFJtoVUzuaeHE
	 nQNpuyJWqcYpsDYIRlCUsfbVbgZcPXMqGNxbA5qZ5V+H94PdqjjL3JWlk0lX8LXnfMNQQ
	 2lAVmNsL552FSvBanVmJrVm29YtxYIFIPzpRAYIW3mv3ar+Qr3TSpZDJ4W65kP7Q5hqYD
	 HWppS105fN2pr2uL5ynnU5wImxfrgyi2GSLK7zCFCkUtF8NDTpWAAFB7Xk1hpOzhUDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504993;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=KCTuZOoG7TLYwb/8I6xFAdmmWxBZHokx0Pv4/weTXCY=;
	b=q5BaKAS3FwyU+ZTxEN5xDdHh6xBqx2LZOmbJoU36l+pfHRtFfSgt+Bj8/7u2BebFOkdT
	 u6gTEd+n9rDKBTd1iA3UnUeBfT7tpn7XKra7kLbaEA4a416eGQY51WRih0ywQd8vLrw9n
	 xkeQTYlEhJrvx7zwEZGupwEd1LBFTl3JeGOBtIPhwXEWkXkXYzsceGkTjH+iQ5bT4rdRM
	 OLQB4/j6Z1rZmvNTkmuTRwYc6L6xtQsKtmizNitQ1o7X5a36bLz0oSFk3pS1WxPDSomOt
	 k0Por/uAjt9eawOxwa0BI+LhmZHkQ5pudCr7S89JUdbQ+QgO47owP10e/VoEh41AxnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="A+/4PN+g";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H9Ilf79T;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B53A606A32D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:56:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B53A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=A+/4PN+g;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H9Ilf79T
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHAp4t0942119
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:56:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KCTuZOoG7TLYwb/8I6xFAdmmWxBZHokx0Pv4/weTXCY=; b=A+/4PN+gOwzyDJt8
	PnFGZ04zJsgGU1qqsY8b2CvrFNC2vAUqQS8kih0K1OSnzvxAbOvRCPjBsPzSenOb
	jes3QrPeUZBfVpylwVvo/TDLgx0iJwZXE9ywsz3hQU/QwRSMvsz0QXdLIJ0h1Eoa
	wpLkeTo6ZmP2mSG8A6A3yp3B4bmuV3knuj4KwIq4gXo68t7wvw+49E0i1Lq8TTTt
	d/IvO/Ib8iANRhGfTyNgerzIGJA9hdIlpDHMWAvfrWbxyTGnMmBPJyZ+GU85v6Hn
	UXRCrRKVsjvSZuaDzSyGOJXopJ1GEqd8A1lWO+ftOEMf7E1aAx0D4RpLQlzgzoKi
	H8VMtQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm0nn3887-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:56:32 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94e8dbc494bso16258485a.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 02:56:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797504991; x=1798109791; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KCTuZOoG7TLYwb/8I6xFAdmmWxBZHokx0Pv4/weTXCY=;
        b=H9Ilf79Tc75Ak01nCN+xLqnznJA9fTt2uT9qZVRHA6II8p047GrgjSU4gQXG3YXbVy
         5uNhv0tlAU3fSBTuqVmGhsfXe4XhyyC6LLObnZQi7dZEuCWgLRCfLDDXwOxmze2BAxAC
         UF/g7pxo7f748t3mFSaqtUV904tdTY6bA+9Ny/zkFUSPRTGpNCy5xWCfDZsQWNold03p
         HGGR4qzCv1uf27LHqT11H1pOUIEEXGEdIoCCgk9cbgV5y52ycm0uGMZIoMNqrCblN+cV
         MuADyGzDvVkoZKv33SmEDMgmoRPWXlWLY6f52Jv48RhN+y1wjQ6WoHmsI+92K2Qlq3em
         H8jQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797504991; x=1798109791;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KCTuZOoG7TLYwb/8I6xFAdmmWxBZHokx0Pv4/weTXCY=;
        b=IUM+5edGsv9h/HexEyiapR0gD9BW02+gzjOIV/VpxSQwvPkkE7Yd4dpBWw0sqVgsDP
         GUgiGb7PrWK+D8aVVMzHSmzaC4WvNY6hp6AnrY68469BDCV9ED71xCX7ZO5fGlm9yAXR
         q97vks6lm9M4CE5Eyhgmg13bqOdoWuAoDI1lzS7v5485G7AxM2ygd7pk0Em86xjjSu6V
         SZ4LitKD8UJZQhiK7PKFsPLWvb/GjHp9yBh93YIgV9VemGC03Svdtdk0/oMA7OJvx7T6
         uPThrdAlMs3DXy4wzCzpo74dEDbIJqLAMLT2BGgqiW8CiZRv0NcihNhEcMKf2mybinyK
         1PkA==
X-Forwarded-Encrypted: i=1; AL+hErHC+PqpnBteRml9M0L+xt7gaNBiVT/XbxuVk81Z5NVDPmZv3Ircf/bzJwuG7X+SGsknrgTDTmKV0mSSS6M=@vger.kernel.org
X-Gm-Message-State: AB4q+uFqPW6xBKvNm3WUAQlTcNtWUMuwDm94Wyr62XaxtxR2RNH0Bj7K
	qzD3cUkYz5nIbaUuOCglPtpY6xBFScZBUmr0FWzC9cugLHnHc8bfmiVPhg+DoaRoYzhiKiXWoYc
	OFqWpgiOBm/aPYDl9/PNgUOG9GGKFlHbZi1dSR9otViiW1ulywnDro2mjIv09lYsBHAgBRkzJjc
	M=
X-Gm-Gg: AZFdTZdjltp6jvd6PjGe5GAq4sTuNDgFrBZZ06FgtMAk3foJVjh1f1teNzn6UhJATeP
	O4Y2TUtRsFoO+/6SzJoirgD4lecsduTqgyQ4ul3yGNWzwJ4UBEv9/6WZHFAnTJKktLf8aOE8Y5M
	dj81K7PyhlDgcgBjeKuFQ0lXPNEAAlrMa8sCSk+KEBZMYS1Y9cI54nBfwUszxSKn1LBeMYBDiUp
	Zrsr3AWrtYsRyN8pT0wpURdAhHv/sCC9rZnQwfDnU7RXx32pa/DlfEdwZE1apHFfAfwwLoIguc1
	I5kcjkmBySQ/8xebDnEAbUOXsS3aqS23ms0P5bMqEV8KwTEhQ+pSsOJEYtqnknBJ6R9W3yzRlGX
	TWt8bgode11Wo9KAdKKKVSUkJKwOWRLTgxznfo7T2tEAPOyeq6G/acldZ13s8sanz5qVpCcw9fe
	eVaUwwZA==
X-Received: by 2002:a05:620a:a202:b0:94f:5f96:ee98 with SMTP id af79cd13be357-94f5f96f1afmr133553785a.2.1797504991568;
        Thu, 17 Dec 2026 02:56:31 -0800 (PST)
X-Received: by 2002:a05:620a:a202:b0:94f:5f96:ee98 with SMTP id af79cd13be357-94f5f96f1afmr133550185a.2.1797504991080;
        Thu, 17 Dec 2026 02:56:31 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ed0a00sm169059366b.62.2026.12.17.02.56.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 02:56:30 -0800 (PST)
Message-ID: <99659d07-447a-4856-8301-fc6db6a1033f@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 11:56:27 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: sm8750: Add UFS MCQ and MSI support
To: Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Nitin Rawat <nitin.rawat@oss.qualcomm.com>
References: <20261217-ufs-mcq-msi-sm8750-kaanapali-v1-1-70f0c49f65c9@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261217-ufs-mcq-msi-sm8750-kaanapali-v1-1-70f0c49f65c9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: XOHNLBUl6hixqQ6YGSayHjVxG9YnQGG4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfX1xcbN3yA3sXq
 sPvBojWydBMEw30JBIIEJsdnXI5S2+urReQWqIfBH8F8i0Ody+xJJASb587X0v+Vg20B1bn+Aqh
 vbvvgqtm+y5MGCflo8Bvs7cB1DZjYrHREMRJeHe+65AQ89Fzo0lB30fTvnVsufMsKjNJeX9wzbv
 7N8byQ/DhyRIAftawe0SfH7neGNgglJogVqNnFpS/lczPBNONDCHNT3OxFwgxw4TMEwn5f9Uv2r
 ZtGW8VjSyYynmXv6CTFWflq8PWts2o/nWv96Ni91baNstmgnQlrskc8NVYqP5m6MbazNNTlwgwN
 gKSA6pJ4xlx0txh3+vZ7aaVqUVakkD0Gux7cCPsLwqL0hGbfQBUMSgfRlanmivsSyhAiEe7oNLR
 z+M9MVGaEsXtgTpuKFKdhNgX0s7Dr/Mmt/lcAiLGnigkyCub8XPnQ8OJwNMo/4qa7UKr3Dgl5Jq
 YNNHmpkSJhkvfAnfAlA==
X-Proofpoint-GUID: XOHNLBUl6hixqQ6YGSayHjVxG9YnQGG4
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfX411OwqrpXRf0
 5Fyt82WLGaXjM1Ybe7VWrXnJfV0z/NU2qO8KOJBmMSCmsJH+kUGzCAVWMwr73pn/st4Lhxk2hZL
 73qXHrqK1hQgHh450qKHZVpv9uVPnIY=
X-Authority-Analysis: v=2.4 cv=a9KlZkSF c=1 sm=1 tr=0 ts=6b23bfe0 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=82lumVrxdTwnq790t_kA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 suspectscore=0 malwarescore=0 bulkscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170042

On 12/17/26 8:35 AM, Giri Prasad Goriparthi wrote:
> Add the Multi-Circular Queue (MCQ) register region and MSI parent
> configuration to the UFS host controller node on the SM8750 platform.
> 
> The UFS controller on SM8750 supports MCQ mode which requires a second
> register region in addition to the standard UFSHC registers.
> 
> Additionally, wire up the GIC ITS as the MSI parent for the UFS
> controller, enabling MSI-based interrupt delivery for improved performance
> over legacy level-triggered interrupts.
> 
> Signed-off-by: Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

> Enable Multi Circular Queue (MCQ) mode and MSI based interrupt handling for
> the UFS host controller on the SM8750 SoC.

Don't include "cover letters" for single-patch series. Just remove
the EDITME line in b4 and leave it blank
