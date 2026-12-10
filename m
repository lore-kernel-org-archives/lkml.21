Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796900466;
	b=pypEuyVhQL5gRdcsrSG1dmCLSuNmuDHKgUlX3s6iddj54ienTqCHaejni1I0oO6+kY1S
	 8GrCrZ044QfzTd7dBDRooyI73s1xcT1y1d8Tz8hxreeSk9UEAu2g6heTzz6r1gvGNL758
	 zoWaPmLta0T43hycoEggbJmcMOJYXU3WWBJ8g1RS/uIb6c8OYjwpU1D/MOVZCmi3vgPbk
	 pl9uJqaCNeCZ/RAl14j+79+76a19VpmnBtNAyjVjVXpsa8OWmryDhkxWNADeV3hZIZWtd
	 EnPCp5Y+FD4ddACOENVulBgqaQxGq97GKfbiVL3wcUzwbvIxzJYo2n0H2/3mwMiwOkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900466;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=dovOz9rbqn29xKycUufg5zawpACyqgPOhE9Hg+ZW12M=;
	b=g8fmgywjSxNwPsYz1RT+apxrJSlOCv8nCgOa2+OF+GcNTQZUT2Yzny9Bwxgq51gpbxre
	 xv9mhxBgxG1mBZ7+uLaecZBe5vjC5cIuA6dJxwAo2ovWspvOFxrkuVCz+4PBmhw64pR/0
	 aClze7qDrZu0O6h3D2N5tZmQ+su4F2ubRX81uDY4wHblenp+kDW+76aRqlsYnu84wryMu
	 4iu+zvcE1hUj6aD7cENTlj938LgCPUk7/LhIMBzrYtOG3ktOsK3Qc16Liqv27jYTLtzDe
	 9QRoyJUrziO8NzJ6YV+NVOZ4yKFi2yfc5jiEGclCHSYx/tWxbr83waKraFlV3Vlztrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OzahCEwQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WKgl+GoE;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7866606A330
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:01:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7866606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OzahCEwQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WKgl+GoE
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7J1Sq3177869
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:01:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	dovOz9rbqn29xKycUufg5zawpACyqgPOhE9Hg+ZW12M=; b=OzahCEwQHo9/XcbM
	ImGdg9NZsmPsO5t5JVqkhlBcjyaYXARCUEZT8VfUwOkuMHPcyPeroleJD4t1X7lx
	P250ju0K1UwodRfOSrHbrtgNQ60vOG1gjS6howcZBNQSYVpQvkHF4gY7y59/CDWp
	9jRIE2PTehP1KO6Hi5lHOV98yHyls78HjzG8KNP2r1748MV3ljtXopyokWxBlJUr
	7fjLtzLHRH8+NaV9xvXDzZBcPc9sMCah/Qj4O7ogw5UDAvaJ8Uu2vqjaUsQj5Qfs
	O7SurD2u+paFeLkSQuDvcAAYYjL8IKbDr1liwUp5ATVK8Cy9HvFPD2dJYA/0Qd6g
	dTuu4w==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqk8gt1y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:01:04 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-92100ea3296so2436216d6.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:01:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796900463; x=1797505263; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dovOz9rbqn29xKycUufg5zawpACyqgPOhE9Hg+ZW12M=;
        b=WKgl+GoEiU4nB2BgWh3pDij1P7lYeJZqTlqeitZ2tr85yAK0CyuU3ovjQqFtaRK9Hx
         SfrgAiIosT0mN08Myajqlj1S+aPPuPW2E10xmIhBAa7MvaZhsSXknxVyh5CMZ8v0C35L
         KQavHetoEYvkL69QINtZniv6IH2ENx74tqujQso1W8nuLaiPaBY8SJwDbY5OrbceUmKB
         BrL78wd9DESuZQnocg3F6pcob7Dqp/lzZuISbRcFQ9cDDpWemuMgWmLraFQ5sXVVYmrL
         rY1mR7c6A8uBFqXnQu0Qwt6uCjujV+UC1Mh+uFCD/R8sZoa4rFUat3GZki7tjpbcaoXX
         EZMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796900463; x=1797505263;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dovOz9rbqn29xKycUufg5zawpACyqgPOhE9Hg+ZW12M=;
        b=xWQkL28XiRnaG7rxoat/TUHvag+mpcop0VHtgXWQtn/iNby9HkXL4qlRtHBbuDYI2U
         PbHftA8GNCcODHuyMWBYkCN2arjQ9PTtdJDGKdMDTtyFurpwbT94Ks4iaOSWHSS+XE3C
         1U/8WFjw7DNiHHlW76rWsQA7/vAD2cHEENIP5JEtv8wstegXNx8JU6nThvg5ZrK7cb0y
         QYXRKKYj+5cehT/xws3rcOzH3mq7RS1tAZaJ3qtutS/iHIzmUC4I4fnsMmDVxQkoXY7t
         7PNzQWqs9eFW2dT9siXeaorcqqU+g8Vg4xYwUH/GiLNNcwOBgZbc5KuLaRFjClZRLSmO
         N92g==
X-Forwarded-Encrypted: i=1; AL+hErGzk6FbRy46Cfz5MJ2tyU+00FmBbM3hRbpyPFt2tlxRc4vgG8aesCBbiEPNOhMS6YzAm8PZ/TAhfdzn8HI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEvD8/ZnBjKsfqKcYU8mqCtiq2rjnC9cKRT0gNpFbvazblYD8RN
	8nUxUfnWuyTtuj5Zh1H594EtLvOdROLmx5eUa2XmMYNNu3bEcInWrR5N4aPBe5x/OPOUbhUyDgr
	Vn4rDZOC/AkcMwOHUAHZps+aKMGVX+5lrgp+vurv/qlw1i+BPoO1ngeGrwQGQBku9ZQw=
X-Gm-Gg: AZFdTZf2p+A7T53nb1U1kLpnfbnlB6bv/EbiRJUCP0KfqTdcWHLf7W9mBUKL0j8qC+b
	fFC6npQcCvWp9w3JSaqb2jRTWiH9R+Pl2klEkZVsAItRfuF6IOVdheAvIp+2wXUFqMqcJ2V+Kz6
	CDK3BAWOn16F6InT5qXsDt4lC30yRu96lodcsKzkvOztbxsopVvHGINodP/UM0jyIUH+GewLf/u
	RP5p9g4POVKIC8W0ey17TFzJO31kh0/tBv1H1cILjhFrl7Cr914BN2gf5LzjauFQiK6mlnN+kTS
	rKyI3Q29cYKFM8L37hcHS2M+F3+9Xb2WyMcfgHAWcVcGXwhcJ7lHWu9820L+Meh+qijHB/9Z1cV
	x85lCIxyPtc0fvxXCtcZz3rRbJnybatLpqae8FpHCY3EJWCZCXEttMbrI9l8DbIG+kLYu2DY=
X-Received: by 2002:a05:620a:a409:20b0:949:6fa5:1edf with SMTP id af79cd13be357-94ac93181cdmr655381585a.1.1796900463324;
        Thu, 10 Dec 2026 03:01:03 -0800 (PST)
X-Received: by 2002:a05:620a:a409:20b0:949:6fa5:1edf with SMTP id af79cd13be357-94ac93181cdmr655365785a.1.1796900462379;
        Thu, 10 Dec 2026 03:01:02 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be65e25416sm1642612a12.1.2026.12.10.03.00.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 03:01:00 -0800 (PST)
Message-ID: <c1a62cfc-4770-47a1-86e6-565699180645@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 12:00:56 +0100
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
Subject: Re: [PATCH 04/16] dmaengine: qcom: bam_dma: add the IPA BAM
 configuration
To: Nickolay Goppen <setotau@mainlining.org>, Alex Elder <elder@kernel.org>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller"
 <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Vinod Koul <vkoul@kernel.org>,
        Frank Li <Frank.Li@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Andy Gross <agross@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, dmaengine@vger.kernel.org,
        devicetree@vger.kernel.org, Sireesh Kodali <sireeshkodali1@gmail.com>
References: <20261207-qcom-ipa2-support-v1-0-b8c03d7f69d2@mainlining.org>
 <20261207-qcom-ipa2-support-v1-4-b8c03d7f69d2@mainlining.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207-qcom-ipa2-support-v1-4-b8c03d7f69d2@mainlining.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=UO1Ijyfy c=1 sm=1 tr=0 ts=6b1a8670 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=U0ELG4yGjlUdYSH6GLEA:9 a=QEXdDO2ut3YA:10 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-GUID: qa-1L92Iqneo1xQqZFZPgUzliLC-PX1e
X-Proofpoint-ORIG-GUID: qa-1L92Iqneo1xQqZFZPgUzliLC-PX1e
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0MyBTYWx0ZWRfX2Qx1DXU0BAzl
 Gw1x6sQMSCHhMCCblfAfAa+IseMypeNimyzl+nGLN7vWlLT2hoVHXM7BEiNpzxNzgufNVpL1xRU
 BFoLh+nfQSDx0oc5cwuQKZM/4zxOtyJuS30djGZ6U7bswa/Sv5nXSxAsDqdxrrZpcGmgtnj6/Er
 6VcHjmeYOFyQJtRqDF/Rt3gKJLVk7VfxqX3P/zlH29GvjS1kug+RbBCr/Oy9gPI+kyD9/vnsZEt
 IpnoW8/orHzKML5Og5fT2gglaCpXUiZduTd3HWxY0CP4N4aJ+sgkZgC6aSiCCoiXYFGQa2PQE87
 ezTfRwjYZCiClfyLP8rFDW5tHXMZoHazODrEma6OSJY6TWiMUoqg9jPCOcxtPJ15fGDibvZDAZX
 K14n+hAfRlc9ivLqtHQPHoWgtlSqjZ333/7aBktmRqixqguUOXllgBj2iWQIdjGpU5Y2yScjPc2
 1pXjf5KTS12FgH/A3jg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0MyBTYWx0ZWRfX/nTztHkxC4B0
 b/hLuJGteNpdVs8NTHEzLGEICBcjfTFOi9U7qaf5F21NX5GGkKmxfSyGkI/RyCTaKx4wrag3Rfk
 PI7gIzQSEGIo2tQ/wvFaCzACh9ujJSw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 phishscore=0 impostorscore=0 adultscore=0
 spamscore=0 lowpriorityscore=0 bulkscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100043

On 12/7/26 1:46 PM, Nickolay Goppen wrote:
> IPA v2.x uses BAM as its DMA transport, with the IPA BAM instance
> configured the way the downstream SPS driver configures it: all
> workarounds except BAM_FULL_PIPE, no local clock gating, and no
> cache-miss error responses or cancelled-writeback messages.
> 
> Add a "qcom,ipa-bam" device tree property selecting that configuration,
> plus "qcom,event-threshold" and "qcom,desc-threshold" properties for

I've only skimmed through this briefly, but that sounds like something
that the DMA client should configure through some runtime API

Konrad
