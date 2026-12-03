Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796299100;
	b=t3l5D28CjauSvtAoQQy2woEivBFdBgN1fMHD3RSozx7vJmVxiW6jRlDrqGL+dI+iO4qw
	 wdZMsEHf7DIhUGsdYLR0SFrHAEstQX3inqbEAB2pye6XojT5GET8AC9VTfUDS7H4z9jxt
	 6kXnfnZ9cNLcKXUG1WcwdRmEDha0XCgSb3zlT4NwXSiYszqU9TkXz+l5rfMGizmsp7fW9
	 bwWF7T47eFtc9y+CX73XqxExkbiPGYz3Ix68CWavg5DCkyjrTpyijvd5mPMEhYkfSSpkY
	 DWOVFvJQnem1gBMW+ytO/NzSkKQ8AnoKMjETRE9toH4uwkquPP+645s2Lbg6b4Ysnqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796299100;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5O0KKWITiO93uILY8MavFv/OoAq3f3jS/aPaTIecTMU=;
	b=e0kaDcKWiUeHmLWaixDz0TZCZN8RxJT5baTSplMZbrisQM83Sc7RIN4jOSpnOI3coSlI
	 IBOnvjL/txuZy83lcyHJddzJZ2bNmlvOs5ZF3bwVHOsW9YMk6Uwxp+hyLAJh2146tyLFQ
	 8djj3KszHWF9nLs4Pos0TDvDmVMrzGk5H9UnLd5nLGTtIM7n9YNTqYLIrkZpJKNcUzE09
	 G4gXBWwzGol99jOaiuX5TusPS2sHCuN11Ao/WBAs6l8BmAIt2TdTKk3UfN3yxFSLCubkh
	 TLu0h6w8s2zOQ+Ylx8BKukK3sqlQ9DCsrdbb3Na6SoRxgZccU++mzh+ZU0xWq9dJ8Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XMr3q06D;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VNSSBj5R;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AC51606A330
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 11:58:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AC51606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XMr3q06D;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VNSSBj5R
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AG7fh1873641
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 11:58:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5O0KKWITiO93uILY8MavFv/OoAq3f3jS/aPaTIecTMU=; b=XMr3q06D0QlgRLtR
	BIBhtSu8ldShbWy+RX0JCSZ/35MFkYICvWkY4lv5diKw5B7fwbQOLkmhd0xGTiYG
	mrfvkbW/+QMEqmsgtJ9hE5p54ojSEe8gXTDvv1DwdD/rbKJUeuuw3Dk9I7Ge16Cg
	KQj6JJoRwSfoYhi0ptFcqy0z1xHKE39FKifLFaf2omRxkiQh8FbYq7HH8IINFHLW
	FnKezkLvsU/8Usa9MgcoP/ISfU1fHBfMjb4564aSuksFAX/qLL6xZaC0QJMYdrVN
	KaObMwAgghPt7okeQqiFnVfugUcUQ1vIXJ5uSG7Qu9m7rUPEi5c6PNTMLWyfsYes
	sAT5Og==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb3f29a8c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 11:58:18 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-550b1b21674so29727031cf.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 03:58:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796299097; x=1796903897; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5O0KKWITiO93uILY8MavFv/OoAq3f3jS/aPaTIecTMU=;
        b=VNSSBj5RbpfKeQZ29NyquPcvi7I/TBM64FJ7QIoJasU/BM3OsvZxwcdVy1o0JCYQuX
         4cjJQ/jh4oRP49fYufGN7s1u14ptuz5oBEbUFHGASKl7zb+BsH/dkSZFIKwsAIoc6o4X
         tsDBSnX2amS7pwhmWERpzcrqgaNWVMJkdVNxyW7KasR8a7XryVxwj3ch9vJFkZeD7Vn8
         auJRyxmoz9xjXo5C4dGQP5+CrolFqzKq4F6gZPGCNgo9F2B4hxIkiJhzxd2+XHBzT9xo
         0J1Qf/jF/K7fJF9IjUK7PNSfexvLQgW5yXsoosEdp6iGsqh+tUi6bTyGvEggHjPGRqFo
         gSjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796299097; x=1796903897;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5O0KKWITiO93uILY8MavFv/OoAq3f3jS/aPaTIecTMU=;
        b=JL8N23lPDd5Og2sbXZc/Pl30ttbWP9gQLPqPopaq7x43t+V4VkTaS2R9zCArPpWt38
         ex3WwvHpAmGr5+QyAdEVSYyFxt8dRTrV1rSEuJMl0dDDqT8HhJfX7SB9/P5pw1h8K4US
         JTjheQ6KZlUUxmBtfLFwa2MXZZA+Cg3fQF7ppPgho1syi9Us1Tk/GLQxEaNNcs1imBBt
         alMzw3n4eDICrHd35fQecJV+1D5fqhPPyQ9/NvZ3gvI117++HXVm7eAqLMMXTb/3TEee
         5oedYQUAeqRzM1QF9/CgctYS9O48AV1752ng633JRHgHoR66IbPbluIH5VsVZN49VXzA
         XEzw==
X-Forwarded-Encrypted: i=1; AL+hErGPXd/OCAz4A9d1vLdjAcVDcelPUsp6bvbWzBLTdmdDlF8VEaDLZeXfQYTtO/15nkeYWQlxqnoBZ7GhyvY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+s5501VDzAjTpUfvtt08NwADgpNTYesqAwU67SK18V7sy+NvOO
	6dFwPvsptxW2YZDmV0jvDD0xxlB9yyFMFubWIgpz2hXtELSjr9+0Z0Mf3lBPim+a3sONOQKH6yK
	9+C/eOGyL1R2G3jNm3UAWkbtm6FR7KQW779NyddZCmvZay0d1SpFUhVCOIIX4DJG3M1o=
X-Gm-Gg: AZFdTZcwgS34MhFL5XxV72p1p0a0xYRrL89gGprtvWEQA1nRjlGvQr6fHBctRQ0Pf1n
	mg5kGzUtYEU84VCfXvTtgYZRNrOu3NSSKNxDD3739ASFuhlVwlS1l8fHd6aBzOXWNV+1GcNMj4W
	q/g+NJH92jJuyPjAmz9nfbKX904a0JSw1wbBXcPD7CDIEBI+rAj8mTp11wH5kbMR8KOhYVzE8gf
	1/8/+bG/JRQtZrXovm7yM/1UxQBGLqZsBxC5S1sk7viY17H8g0UU7/jeMLo6CQ0ftB/+ntvguVK
	VvuVOP6+/J89CWhiB1vzK3HXjFLje68+a7bHF26HBgczVixy1Thn5xhgjG/rYdIi4T71MFhJD5u
	vF19uvr5gmHANAkwoGFKi/sqkDVPIG8at69Vapf0ECCVk4tZJ1XT7z6cfruyC8EC2PneTPw==
X-Received: by 2002:a05:6214:ccd:b0:921:2dd3:19c5 with SMTP id 6a1803df08f44-921d69ce59bmr31773316d6.2.1796299097398;
        Thu, 03 Dec 2026 03:58:17 -0800 (PST)
X-Received: by 2002:a05:6214:ccd:b0:921:2dd3:19c5 with SMTP id 6a1803df08f44-921d69ce59bmr31772826d6.2.1796299096869;
        Thu, 03 Dec 2026 03:58:16 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcab2497b2sm291341a12.6.2026.12.03.03.58.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 03:58:16 -0800 (PST)
Message-ID: <651f651a-a5f2-446e-beec-0cda3aa6c5ee@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 12:58:13 +0100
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
Subject: Re: [PATCH RESEND v3 2/2] clk: qcom: Add SM7250 graphics clock
 controller driver
To: patches@brar.si, Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Imran Shaik <quic_imrashai@quicinc.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261116-gpucc-sm7250-v3-0-df68449f0e36@brar.si>
 <20261116-gpucc-sm7250-v3-2-df68449f0e36@brar.si>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261116-gpucc-sm7250-v3-2-df68449f0e36@brar.si>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0NyBTYWx0ZWRfX4sngsJT9DmRF
 ZvQg5Q8/AcF9cbMZ19HZhVw+LvLLo8GEaFvdc6mIiSmq0Rm3ZMmSUpaxW0/CdPQQn7/Tp3SolAO
 Bz4orMu24oh3o4mEXY6XyYCaWFJmqDK0qTaJPZgM+xSFWjqTv2abc31nxtr6Xjcc+yVAq7v+Cfs
 fM11bOa0KDugpvLvH3YvXww8q0Z8mcG7czgSJY07DqoUucLrVyCYYccbEXniqOOJ1X8Abi9PN3k
 EkuphjXrOYWTDuy7iwNbbpW92eUdato5RZtPArcmeq+ebaqn/yS0Njgiet9i99nmmssnCTkGKpI
 P7Kd9CJ68HztEo2xc1podL5Xl5wb2YuQ3BTsy1yGX/qgtw3ddztlVrpD+oebIQlDYhUyUlQIhse
 iACY7O95O6IPEOZJ3FQYPqIn9/CoOMYOmqjZETvxPTw4Yd/Qr7jb9xjHLAJ+fkp7wpGPXjo8DVj
 +hp2G6co74fo6SO6TwQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0NyBTYWx0ZWRfX7NaqxoW5HpOh
 HGTtucjA5cK5wJwN9nLSsF1YpLmVr25M+nWK4/uuO0v1aOAxRj8ufM0bsRbPCj7g6PQONCo7240
 b7Ke726+bWA67B0S1twRycx9BU/1y+M=
X-Proofpoint-ORIG-GUID: ve_pf8IxWfgBoxyOrxUqzDLd5k8_P0oL
X-Proofpoint-GUID: ve_pf8IxWfgBoxyOrxUqzDLd5k8_P0oL
X-Authority-Analysis: v=2.4 cv=QYPzLcbv c=1 sm=1 tr=0 ts=6b11595a cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=xljH8BPAhW2nnAZQtf8A:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 phishscore=0 clxscore=1015
 impostorscore=0 malwarescore=0 adultscore=0 bulkscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030047

On 11/16/26 7:21 AM, Ishu Brar via B4 Relay wrote:
> From: Ishu Brar <patches@brar.si>
> 
> Add a driver for the graphics clock controller of the Qualcomm SM7250
> SoC (Snapdragon 765/765G/768G). It provides the GMU clock and its PLL,
> the GPU CX and GX power domains, and the GPU SMMU vote clock. The layout
> follows the SM8250 driver, since both use a Lucid PLL and the same GMU
> clock setup; the PLL settings, frequency table, register offsets and
> GDSC data come from the downstream driver of the platform.
> 
> Tested on a OnePlus Nord: the controller probes and provides the clocks and
> power domains for the Adreno 620 GPU.
> 
> Signed-off-by: Ishu Brar <patches@brar.si>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
