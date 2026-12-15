Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797332260;
	b=Y/INM4+dviZWvzDuK81uFz8s3XX9i3S91p4XwI8yI6cPUO8JlDmS9VMLoeJnbkw7+bTa
	 GiUpFjq6EV3sAU8SJTPWK2OSg45Dw1BetCywIgc6x/gBhUTktbwfw/xSypuGYfPUocia7
	 iyorWIWhh75ZmfsEMJlJT5DfmYNsuRr2vtNqun+iIfFxS2a/3pAQ8NUCRV1zqs+HWBLyd
	 hoi/WAdSzsmCEpKThpOW5wJBiSFHGimjt954qNtk+gTs5WBB0rGml20frrNsfNRNjIXBI
	 9suPxiPnZPFIkwfcbHW6z63huL5xeA0irOGypyn/7p5BaVz5nGNbhUoWXu2KwqXceyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332260;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=nfkpJEr/mvx4x9cyTgveZK4WFxde2Xt+WmyNbuM1Eeo=;
	b=gaKdno8Vzoth/OEgKuUXE9Fztx4L67TFTS4urFXvchyEdnsFPmHeVEN+h0npMGJeCx3q
	 zHh0RDnwFGFN8wCd0oSELo+S6vPRNw6q/121DZtjFo1k8/IVEPnXJc91CsOt5IfRfAJp1
	 h/RohHjCJtMZL9o8cQtOSv8pexWorSuRr9ubtUUZuBSd9fLXDq23pZRXVSc+1HVnEgJ6j
	 Dbzty8Y/HgqGMQeaDWU5of4rHJ4eiKR8zUKtX6sz1mdbaOzH9dv+CrRfUyJjHAsbBb6KI
	 wi4kRZZrsfViVZhHATGqGcmOOJ1L8n34zMEuXw56E6INnZudDFXoN0BqzgQ7XhBJejA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nyLmAZYb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="D4/LhP7y";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDCB7606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:57:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDCB7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nyLmAZYb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D4/LhP7y
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF9uHlJ1465419
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:57:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	nfkpJEr/mvx4x9cyTgveZK4WFxde2Xt+WmyNbuM1Eeo=; b=nyLmAZYbNYoTcD1K
	xWvj4taTXFfHBLDxBMhqCOBBLnvhyOhBqXx6deOxXCx49VyR4GpEnVa3OMzSXFA9
	PU7ogFotAHdpdqoBcgAs1sNq3JjoJVA5JgHeJmLJ7QYCvnDfkHtUlWQKG9qKgiAO
	PDY898ymrqFyrVJfEX31RDk4rTb7Kme5LS0zG+xBsZ+lS1oK/D9RxElUr7EUpoUa
	T91m3qx3HDyahrouc8p/IZxLyrqootoloAGr0Aqcy/RWVY+koNaq2etmrIfNC6q2
	NSZSkmL7bnFKe1XIbrsSBgDUQVJwXfq2LgJEP0Dwayz+zMlbY7makxHx7oY0ttbi
	DFEZhA==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy41gjx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:57:39 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-550b1b21674so845141cf.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 02:57:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797332258; x=1797937058; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nfkpJEr/mvx4x9cyTgveZK4WFxde2Xt+WmyNbuM1Eeo=;
        b=D4/LhP7yH1HncD18QVLZX4ZtEEIwKfLkNMO8p/XpYQc1zE7jMiy6FCajDWCi0bSEzq
         iG/VZ1Ge14fLVROW/ZJEp0D28orJ7fZOvaioEDbPKknQ242ceFRDgQm5e5z7qKmE7FjJ
         41pCo8VK10HUAjDbHcrEJay4q8A0qIb5i3wvbGoHMoC7R5G7nuYQgZsk1lrD5wwn7XHb
         7+7pYw9FuMDH4QkTvLf9mlkuIo6V82n+n1FVhgjY++H6rP53PmMYrLxDXp+trysJeJog
         5Z6ZrdDRg/pwxL3xpWsL6ukJ34I5e2Dj7Xs0PDOddvW1aiE6o9piJa0iObodEnChJHnz
         ZPcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797332258; x=1797937058;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nfkpJEr/mvx4x9cyTgveZK4WFxde2Xt+WmyNbuM1Eeo=;
        b=22oCeg8k9t1TI4Dml069/ivsnB3gwl9hbOLT1fzF8BuamlOtHfPsPVpYxxMGZHGIqQ
         9pqmHlgwJSlA+ZDi6Zb9nPuL1nxTYwTYzKbA+/RRZeRpVwKi1S4F0sZ6DtaGF7vU0lYy
         /i73SytVzWERKN567qWOBeO+Rt6DyDqT+g5nSmxBMNahU5CxQ5JIAoc8bJClIvacAWv5
         jtjNRmBf6BEdAzzH7cSLcOl7zk2jQG/upzFF3p5WJEGMiffFyFZ8QhNAQB9dHtAxSs3U
         q+k9zXw0SScd6HiZehmNZ1EMAxplfPHNIcvy85CBUyCMuZmcty/geXEprDRPfs7/q67b
         kO2A==
X-Forwarded-Encrypted: i=1; AL+hErHEeDgIM/SrxvoLMSiwJhfnMjwY7fYiHe15uN9MXJikDvsQ9GdYxio4Bcr/qHKy1EQejRO9VQeAQfQqxr0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFuOnlEVIkzRAIDPpIu1Fx7bWpBWcLNYfKSo08tN0L1oGLtgk2T
	dYXlQ/zC858nNjBs2UGN/3RVNqrYU3PxGmr2DAwaujAwTa+C9KiRpQfIwkzQ6PL9qTQ8koCTxU1
	yV1u+5WoO+zqT4dY49nxTiv9xEJDizYnhtF5/oZIXZQDPVb5Bv+vGSwVSjLFHf8KSSNE=
X-Gm-Gg: AZFdTZdM/7NaQ0xKTx02V6QOy56tJi9sdUDHdUapl2CClgF04QJG7uSKxefsEmiNQUZ
	VYHDSY4Q+KPF5p5ffRUWstwkx6Gy0NQt3z6XQvrbNW5lkoW8fgHhsqniesQR6xGSTfUiMUkaY5s
	llSfMHyC8AD5CptkN9OGIhX1xOZ5AL/unIkNAoiVujJtRQhO3D+ZOm1PoUtcjUpNpCZkhKA0asL
	Oclme8GEC1RZbQSMBRzdIsCZhAfb3jAwLqehbWe7u3BpUsNrC86L2N+Bsw7uMUaV1WIrHHUUre7
	JaGG471ohvyCBdIfsya3zbVFV2oU2wNVJYpc+1TbTPir+XjVn7qfgPdsw5Q+3jIt4qn5j1L3UVO
	qePA+WmH+clSAeFKyNz4RMLOV4uGrqTz06xei7fIi6zhf2+xrEMu6U+IYctalBhMtAZpbSOw=
X-Received: by 2002:a05:622a:e48c:10b0:560:25fb:d98a with SMTP id d75a77b69052e-5603014eb19mr31108461cf.2.1797332258064;
        Tue, 15 Dec 2026 02:57:38 -0800 (PST)
X-Received: by 2002:a05:622a:e48c:10b0:560:25fb:d98a with SMTP id d75a77b69052e-5603014eb19mr31108151cf.2.1797332257554;
        Tue, 15 Dec 2026 02:57:37 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5657363ecesm45424866b.2.2026.12.15.02.57.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 02:57:36 -0800 (PST)
Message-ID: <a1894d6f-d310-42cf-9860-703ddbd60133@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 11:57:34 +0100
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
Subject: Re: [PATCH v5 2/3] arm64: dts: qcom: qcs615-ride: enable ethernet
 node
To: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        Yijie Yang
 <yijie.yang@oss.qualcomm.com>,
        Yijie Yang <quic_yijiyang@quicinc.com>
References: <20261215-qcs615_eth-v5-0-9866182bb24d@oss.qualcomm.com>
 <20261215-qcs615_eth-v5-2-9866182bb24d@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-qcs615_eth-v5-2-9866182bb24d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b211d23 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=MR-o3SfDeBAtyNWsad4A:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-ORIG-GUID: z3nG1RF_oYCV6k0TixWPgBe3ziPc4YlQ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MyBTYWx0ZWRfX08jJA3+2a9Tm
 mfO/ef1LVgiXuqd0vXeV6Qw3EN4ltxp82t3iMzrkQ0H9lMJvd5Ui6t0k0EDBuc81mkceRLv542u
 eqsIW8KtPspROYBngf1hopGfHbJJXuamLQ2gVcqEa9tw4J1A3DbYHDi8FY7ucpFwVWtbTYmFOy1
 lYDLhlxQIL3KtuVTmFQfRJKA3KVCu6UbHM39QXbLnD7yyF5gEc0nlsx7D5kIQpg1x8jKS2dv6sk
 UFxcCy+brwstykJLJRL24teaZLVAH9FP2yckucRPRsJb60GKvNIHG4VSQZNma85INBsGPDkLs0P
 jOqmuse+0AgtKz5Ni6yx6JRF9Ccr81Z47G5XwHWNt0E+dMDh986vj5ojZeE6N/vp+mFtjdJ+Sfs
 UhTAr7gp1i0Jhy5Z+U9MnvRiI6S596JSjaBCnIijGSvnDdpvq8evI/nwmvM3i0LBnG84P9aJ3Qt
 LnRq2d2B31BHHFuBv6Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MyBTYWx0ZWRfXwT7UJfYCnvfC
 Jj/B8btPhGtoT+jrz6xYLgjqunILyGdkHEVYPyAJWYBBd/RdOr8ds4vXFOIrAPQOPMbJTDApTUw
 GTRhFAPEMgiqF6oCs/urs41obMdfHJ8=
X-Proofpoint-GUID: z3nG1RF_oYCV6k0TixWPgBe3ziPc4YlQ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 adultscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150043

On 12/15/26 7:23 AM, Mohd Ayaan Anwar wrote:
> From: Yijie Yang <quic_yijiyang@quicinc.com>
> 
> Enable the Ethernet node on the QCS615 Ride board.
> Configure the RGMII PHY and the board-specific interrupt, reset and PPS
> pins.
> 
> Signed-off-by: Yijie Yang <quic_yijiyang@quicinc.com>
> Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
> ---
> Changes since v4:
>  - Use level-low PHY interrupt rather than edge-falling.
>  - Removed MTL config and pinctrl states already defined by talos.dtsi.
> ---
>  arch/arm64/boot/dts/qcom/qcs615-ride.dts | 48 ++++++++++++++++++++++++++++++++
>  1 file changed, 48 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/qcs615-ride.dts b/arch/arm64/boot/dts/qcom/qcs615-ride.dts
> index 142dafb04324..56a226906b6d 100644
> --- a/arch/arm64/boot/dts/qcom/qcs615-ride.dts
> +++ b/arch/arm64/boot/dts/qcom/qcs615-ride.dts
> @@ -346,6 +346,33 @@ vreg_l17a: ldo17 {
>  	};
>  };
>  
> +&ethernet {
> +	pinctrl-0 = <&ethernet_default>, <&ethernet_phy_intr>,
> +		    <&ethernet_phy_reset>, <&ethernet_pps>;

Wouldn't it make more sense to bind the PHY pin states to the
PHY node below?

[...]

> +	ethernet_phy_intr: ethernet-phy-intr-state {
> +		pins = "gpio121";

Please keep this roughly sorted by pin index

Konrad
