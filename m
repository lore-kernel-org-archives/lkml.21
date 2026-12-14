Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253098;
	b=R+8JVU+USz6Qek2JpprD4WcsgId5ZtV2BIlZ0mhOin/BbAEEZ7ZoZdmFjMz2Ed395xlH
	 upOMsznc9ZuSszv/KRNJOYDaG348eq+XKFXtJ/yenfFvE1dfv6upezyy7ba0v4oEIsWU7
	 knqcT0vB2eZZ2t7kY/PdmpjxU37Q8d2kcDBqQzHddrGoPrbmMenQdvf9ojLoSHmelZtN6
	 OCVbfp7vs/0994oVPn1/8rTKHmwQ69htLxvHz9/bpP5FtuBkKZ/1qFYQQ7XU656B29CAU
	 vZVSnxPLn//T5DwO7B/aZbppsY3uOHaoUk2j5ZtFXrjic9fviFb4XXumpd0tGR7QMcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253098;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=IVO5nypTdPNGNv/ZdII7r4Vgbi37SO8G4t8qQh4mW5U=;
	b=2ltix83Xe4SN8M5nt5h9zjKYJECM2KIXbYdhfsZuHiGCkaQW3pvp5IYa7I2aBt98/OSo
	 utNEbfLmk4qdRkcsJkQHkV8YUsWhEeRGdLHlXejsq1fukiF5G2hpaieEpjU9pkjb2We+O
	 i/FuIaNzkenB0A/6pnNzGBqiisLQUd5924Cb7iBrRypmTj5qCmiMa5TS/SEyHuBY2oEZ8
	 eXBobcBQW1vc+Al0DkglSO3WPy3OiveVpSU1DAWQk5e6WdrkIxQPmjk70Nl7YQyIH0yUH
	 tyyFLmoxA9PeKW5XO+R8KS3bwIXd85UONPwth+3hBxw7AphsGuh6wS7AYFD85/V8cpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PJxRJvC1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fPXTb4z4;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 225B8606A32E
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:58:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 225B8606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PJxRJvC1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fPXTb4z4
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHKiN3307662
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:58:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=IVO5nypTdPNGNv/ZdII7r4Vg
	bi37SO8G4t8qQh4mW5U=; b=PJxRJvC1u1Y9n6tMPZbCKcKB1uWTBrCr3MsFAE79
	r6Ir7YdQobTaWDawE5BPoLPWJRJX0thXjwH7+/3d8M9rJbvSL/QXPilNG4lxZvcJ
	nvijWNVWKAoMOf1hBG2nTdySGl9x88ctiNm/z0AZkP/KCXo3fpcNuLI/UgPkRKFr
	goN7Yrtn9If+HSORC3o0exm3ZBcXxLsIQyOvtknw4TEb6SB0QG8H4vlAXpErGJlS
	dD7/vgE37axc/r5JQ26I2b0XCOX7RMo3SdNCcOEjJYyywv5ks2j8iFPOgcfAQo9c
	dyyCsyP3Aen4yOgULmjEBmJaQn2FU97crrOYhGG52w47jA==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdd98vcf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:58:17 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7db10ddf63fso619331137.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 04:58:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797253096; x=1797857896; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IVO5nypTdPNGNv/ZdII7r4Vgbi37SO8G4t8qQh4mW5U=;
        b=fPXTb4z4bxmngtlV2rETwQqE4AioQPu6gbpua6gHomQ7QSeZmVEN1cMgNqc9RogZBU
         0zzuoK9/ziilg5OpXScdlgGESGkvelUvTl8b4qSBmgAC4gZtefA2m+Webji+fDi1jFOA
         8yvWvJfnNuOwUlVZ1LXwh0yPHWNSUKYRL05L2WqKsbkPxkjsVlrE3DrVS92RynfdjKAC
         5s8kVUMndmAkXNFnMwbqOznOL6XW206SDggktg/ZlCZVdxUTK0QaC5hrs+nhb3Lsvp5u
         870rPnwWjfqoeZIuh1njzcQeom438TJRkNnsUis0sLhVCkeqvC9FmXZ+ulO4ck3uzrWn
         3c2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797253096; x=1797857896;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IVO5nypTdPNGNv/ZdII7r4Vgbi37SO8G4t8qQh4mW5U=;
        b=ZssdZXCjb4R+No/jVCT/udvgHz6IoZ07EPcB+3kbqKx0raznzmLu/Xmx/JLs59UtyN
         L5kVmmEV+qE64kK/FTxUMRp3g8ABHw+U9s2DOtD3balaOLM3KtoVEjgemj8qSNUixthD
         AVY9/UZNNS9T9of3a466F1IDSZtyGFuZ/2zoHDxXWh4ZeqiSYWRg7owrNicWyEYEeG0C
         cuubUL8i+NTNxM4lgZh8mYjuhORi+PTMM4VdFkjnfMBoVC7hlA/KZybPDM0MJwG4e1nc
         Cf9lqFtzk6p9PVgpk4wmXAx/qFDXDbSgNuejBGK9JAurnrGd1QXLLhedn67j/IkhM/RC
         f8IQ==
X-Forwarded-Encrypted: i=1; AL+hErGGgbR2dkNPmJXZOmvrXaWkHyGA+obS7FJKqkVQveYFGy3vTFrH4gs0x+hC3tyA/ESqRl0TiUyzEiGCitQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGmtz5QIZ9E748yO/9ysxkUKsTcMI697ELvuc4l+2quLc6yOALH
	i3eXWEvGh+rZPYCT70HAgemkg3lmMXzKF5FqAyjnh52olZ8tlYJiGV8nT6jeKcMJSF8vKqORz9B
	OlShVeq9PiTFm0Bz/yvHRyCQ4nWgR8OKKU+Vm7EJcbr8+h77ijDhfnm/PLglJ8ag/hOM=
X-Gm-Gg: AZFdTZeHTzjws61m1rOfwubmCdTTb9HTeJmkm0QoMtgpNsFaMf8+hj0a71XCePxEqfF
	N2E++8rdbtlp+5hPZRsseMWPGfcbFOEJYf5dRPf0X6yyycV4Fdqjes1H60Ke6t8mkd4gkysdGKw
	0VP9r5/dgnSnIhy3OnxrBtcvffZ+QiwuRs0e2pdLZVY+HvUKeCpRiwdMIxU2MuCkIiNZPQHFG0U
	Lc7NajuVPW5SINfcBmLC9/QkP8ZvAN6VhbKsDKNy2W4WASxin6x1JGjPF9OucTfaijk+LQunFiC
	Ey4P7TC8yVlIiRTvmPQpTOqX1IjNj4xnamqTomrHx9Xdy5HHVD8XiOpiR09KkZ4HfAzyur5H1hB
	aqY/pXpd/wbhmLiBsu8OMS8EB7rmahqXekpWxlDoIxS3VRNB5aQsLGzNBrqYHBd6DPCeVP8VS
X-Received: by 2002:a05:6102:148f:b0:7db:85fe:4435 with SMTP id ada2fe7eead31-7db8e17f96dmr2873914137.33.1797253096213;
        Mon, 14 Dec 2026 04:58:16 -0800 (PST)
X-Received: by 2002:a05:6102:148f:b0:7db:85fe:4435 with SMTP id ada2fe7eead31-7db8e17f96dmr2873895137.33.1797253095525;
        Mon, 14 Dec 2026 04:58:15 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d73add5sm10439682f8f.57.2026.12.14.04.58.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:58:14 -0800 (PST)
Date: Mon, 14 Dec 2026 14:58:12 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Wangao Wang <wangao.wang@oss.qualcomm.com>
Cc: Bryan O'Donoghue <bod@kernel.org>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Stanimir Varbanov <stanimir.k.varbanov@gmail.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Hans Verkuil <hverkuil+cisco@kernel.org>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 4/5] arm64: dts: qcom: maili: add iris video codec node
Message-ID: <6skysjznevmbextzvjcastjy5sl666lgtmujsr7uoi7mv7jxwl@qoog2rvdwtt5>
References: <20261119-add_iris_for_maili-v3-0-d47d047a3f7c@oss.qualcomm.com>
 <20261119-add_iris_for_maili-v3-4-d47d047a3f7c@oss.qualcomm.com>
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
In-Reply-To: <20261119-add_iris_for_maili-v3-4-d47d047a3f7c@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=ApN7T+9P c=1 sm=1 tr=0 ts=6b1fe7e9 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=PZS3lQ95PdVc4097KfsA:9 a=CjuIK1q_8ugA:10
 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-GUID: AFyst0jukbvDWErjQ0LS9mLZtlpi2U2b
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MSBTYWx0ZWRfX5U0iW6mxAA/+
 Sf7Ee7uWmb1Fb3d86oG7uHzogzXmFAqG92sHhMnjRRVNdHSL1oN8qWkQOEqSKrP+6hLdWkxcMiH
 b2plW8EIuttT2Lxegau42fFTwwAycnsEnv8c1a3XJP49x1yoyiLnfUCd3QtyFga5UseOUu+W4OK
 AufIAtcgHHKEKv/QyD8U4PcDTGMElRB8ewzg/QXZrUZWee4b4W25bicLlsYSRzd0nKiyDcDA81p
 HY8INfPadx8841/t5TVrL95DHUInsPUP1ZbMsHCHUaYfvIUpnraQvJ2TVs3wj7v7dOrHd4nTVrV
 AhszQl6/VnNJsXktzohPZTtKiKOHyoGL3fpMQxAbSaDx13B6BIJ10vyDYcz2k7RtnyyynFzoibm
 j7AwedzeeVYEyjC8OQE5Npl6CzYzbis3L0xKr/RE8BilngADKoGuGcyE2FcP3whMRnCUVjYhLnv
 0p+QqL3uATTjmjTCQmw==
X-Proofpoint-ORIG-GUID: AFyst0jukbvDWErjQ0LS9mLZtlpi2U2b
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MSBTYWx0ZWRfX+yw6HiIox3H7
 uS9IOIYoDS9XR7uO0ng49Z8ob4PCIVXc71/Lf9Po/qAGd3RC7TT/a1jctWgLM9bRbJYhV7ykFfU
 UEhLz7lG0vgIJ+cLtJ2D2PGHh4Yo4wY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 phishscore=0 impostorscore=0
 lowpriorityscore=0 adultscore=0 suspectscore=0 bulkscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140051

On 26-11-19 13:13:27, Wangao Wang wrote:
> Add the iris video codec device node for the maili SoC, describing the
> register space, interrupt, five power domains, eight clocks, two
> interconnect paths for CPU config and video memory bandwidth, IOMMU
> Mappings, and the operating point table covering 240 MHz to 1000 MHz.
> 
> Signed-off-by: Wangao Wang <wangao.wang@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
