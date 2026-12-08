Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728268;
	b=5lNFXT54oezFHCKft/rKw1JSNeEsix1txMqh23yzfG1LKC/ohtf1OF3EOTUsGuSegc/y
	 fDhj1gCfW1opSn5JgRp4j751TuMcKor9m8cXD+KgHE7plqPviDDeMa5dy3K4CDLuc20bv
	 EL4t1lZCMIwqMg/Qc+VEpMfb9S3ORU8c/9Xy6E5097kerXTMjdXXbhqTHkN6feP99tnCE
	 Eh6byP97qHbCNVs/RKe1BgJr54KWPXtIarDrlObtT8MZDT6lVx/2xcTXhpmjW55ozhpQj
	 ZaSgQQfWiZ+dgXfYnZlO3g0XJukxBIkOEVY0PNHQqHIHFCs04bnrZUus91Uxs8P3KMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728268;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ts7gVeRE06ZMWHm62y1cTuQv9p43h5K7HWuebNyBDwQ=;
	b=u5Y5Fr6EL9WMAdyxcvT85Vzwryv9fOYLTxs9XstlN6ewJeHVi1uNfY7W/kocyyjoKgeC
	 sxGZ04Pwy4aaM+aR9CL/igFuVc5vpNvi7EAnacr029w2mhsRUxl9UzPEMKOHSxF9MevVZ
	 wCHaLrD+Wc+kyG4DZSe9vasx5xd16809QUnW/uWEg8UFMvGd+/WZHfDiHMIqxmGbTaPKi
	 dinuM55tGAwFssRWHlW9IW9t1BjmXS2ktsPnI2X4mQdVrNGwILf3KWoDPpS8LjRhM+UJw
	 ryewoEfevfLzbXbF1re844CmM/T1qQdvM4OPtVT3LwDT+aRYlOFj+vNFmYPQtN3FmFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fj7XrTFK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IJI4M6+7;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85C1B606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 11:11:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85C1B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fj7XrTFK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IJI4M6+7
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B88R0C72100393
	for <linux-kernel@vger.kernel.org>; Tue, 8 Dec 2026 11:11:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=ts7gVeRE06ZMWHm62y1cTuQv
	9p43h5K7HWuebNyBDwQ=; b=fj7XrTFKsSkjcBeWi9S3QaIzo+DWTfUOREVSzPgO
	McMCyIWmJpg4E3NF3Lcb49hrHcug+rASiWFqwqmfhgZYv3knny2Q+6lgW1l9uX3c
	9KPFVFGavDoC7we3vnPcfHI6jlv4yllEGS5pWYQBW9A/GSMzJ5lbonE+WxXdRDhF
	Qb+bnIPhBZ12cCY4sOZWY8c/l3DfceqOUjp95Wznqf5mkiPuHiqnFUISz70TgHFP
	VSTp2EheIRjBe1+7bhVFDkV+7XvqNgbeZNEbFHnpwBNsRUy0DWfohunuBj/K7C59
	KkSK8+uP05/h6lB4j4aO+Nl4XptgufioA6iuasvA90ICrA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeed4gjja-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 11:11:06 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94a37bdbae0so640070785a.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 03:11:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796728266; x=1797333066; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ts7gVeRE06ZMWHm62y1cTuQv9p43h5K7HWuebNyBDwQ=;
        b=IJI4M6+7sequ8U3i0YSfPyKV7q2iNHAR6B11x0ojGSkHKj8Z1v462x5QY6dSFwJLU6
         8A9YufzT7orxa03ojTxw3UloRg0V0RqbluqF9vlGIjDsdiTSUg6yashqrln1IiRjMAdy
         2VlB/KSwDWGOBno83dmJa6g+yzprkeEI+jUni/UFLQ/eah5/pfTwHZYP8vPfDGme8PRd
         lb+XL3/7gE10mtLuyFHQlGEx8JnIbR50PUq4wDAqT6Il/cht1SClYnB83Hw4wUlW/8Za
         rMmmgEFkqvH/CpYbwzWV+Zk+MP2Y1ZfaeuWgxHn1RdCll1/+7RS6bqbtt0Lg6hYMjv6X
         ozyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728266; x=1797333066;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ts7gVeRE06ZMWHm62y1cTuQv9p43h5K7HWuebNyBDwQ=;
        b=l9J3p1Bt381Awvn7GrclRCXJOuoqKWSPG38DvvEVfOkXFM1hHK9C/cS8S0HQdS2Y0V
         mK+ZGLQsU1fiuY28qEoI7akamn3BOynVl1W87VjYRBPGcJMRg6QlJLA4iV3Yf/6KW9sb
         T0QDs1VXIfMnjOPdPSAssmEFO64zA3TghmHeawaGwmftrrfRbaq0OLbMxXuRhD6Rj7L1
         u58h0vTOP19XS13SarsMmk1uCffFkat7/uPDlAqFGuN74GQzXM5LaMXqhtEKdjt0GhKK
         TnDOpRqLjvHUBB7hEga5l593I5zodeZx7mQv8ZG2YaxJ4fpyeB/QZmB+Um/nIuI1xecr
         7ZnA==
X-Forwarded-Encrypted: i=1; AL+hErHP5yPAfrkbPb2rVOSO4G0ZuwOJqS1qJhUnAAy7fvGSpVIQaywgfi/bDyazXADobyw3VZ6bSfW+iHEiKxg=@vger.kernel.org
X-Gm-Message-State: APuU4Z9iCMkC6LEDG2RwgHDRTmGewx7+2FmaDF1ASWwqPxfgYqb9oL5G
	orKD3PaLjnAZUU739Kx9aFkmHZigfNIaJtFwwqXXo++/s8IX7an405cQ7ChMdSCPq2RuG6//jJe
	7A6BFj1gSClUjH/ocStWf8fQ4tVD9oFHRdLVkxlVAlkvKFYgDskN/+4MoyOeJPhMylnQ=
X-Gm-Gg: AZFdTZd37+WRIceOCBxfQ1Q1L8JaUIay+JAZZb5FL4U3UYv63qXdKdkriF43+upc9q6
	JMgmBtMWJiG64tGsRH0DYyMrxHHkBuY82KcSkhW6CCgzkNl4UdE2lHSpMu8QVk3TZlT41/YS3d9
	R978rrSqGUsSSVc0O0aTnp6JK9NWuo1Kb0REjhGVgaxTm1Cxf4RznLYF9SvGZ1RfymiZ6KsHeq9
	UTHZZwMYndos4kRX0CM2wXW7EetUXU5F5gXemydfb/gCANtdPcvVk2UQzY8ODRiogZtdpbhRB8F
	4hQPhq8Kwotbu3u/RC2/67saq2ZY3wj/DCkzJ7ScH8fBuxELU1RhXkG8Wtmyjtq9BibyOmG056S
	w29ztDG9uaHjgNjm8kYKz/4SarM1j5us/EQ2jwCiqHbcnRjASSQ/T/vC78/7FTg==
X-Received: by 2002:a05:620a:6842:b0:93e:fc4e:c490 with SMTP id af79cd13be357-94a827e2bb9mr1946385185a.15.1796728265417;
        Tue, 08 Dec 2026 03:11:05 -0800 (PST)
X-Received: by 2002:a05:620a:6842:b0:93e:fc4e:c490 with SMTP id af79cd13be357-94a827e2bb9mr1946380185a.15.1796728264803;
        Tue, 08 Dec 2026 03:11:04 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06bb884fsm59389355e9.6.2026.12.08.03.11.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:11:04 -0800 (PST)
Date: Tue, 8 Dec 2026 13:11:02 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Jie Gan <jie.gan@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 1/4] arm64: dts: qcom: hamoa: Add CoreSight nodes for
 APSS debug block
Message-ID: <pei2n2zc54nw6nso4ecuhccn3twdgw4mkamtiisrjxp4sbdx73@evg7ezjzycua>
References: <20261208-add-etm-devices-for-multiple-qcom-platforms-v4-0-4e3f42b072e4@oss.qualcomm.com>
 <20261208-add-etm-devices-for-multiple-qcom-platforms-v4-1-4e3f42b072e4@oss.qualcomm.com>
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
In-Reply-To: <20261208-add-etm-devices-for-multiple-qcom-platforms-v4-1-4e3f42b072e4@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX9D5VK1JNtp6F
 pz68n0zXAMAhs5SvZSX86JkicG5tX+ZKsjyskLGX5sl5q7iTKtJtOR0Tt7+svsFsqsj4Dp0T8xL
 aHITXOEJLmrGzxI/unyP0YfFYI/fIAY=
X-Proofpoint-ORIG-GUID: i9LI_SP3RDjrJr_KHRWd4mLn31gZ87kG
X-Authority-Analysis: v=2.4 cv=e7yT2qp/ c=1 sm=1 tr=0 ts=6b17e5ca cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=Y4ElfvY1W1FPfAZC0MEA:9 a=CjuIK1q_8ugA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: i9LI_SP3RDjrJr_KHRWd4mLn31gZ87kG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX0fotigTcjMof
 UQa50BQF51zDq2x4nhu5p5G8cQYow+dmAftPdplLiuyGQb25r/gPrnhCyk2bXWaOHrOw5KEWTQe
 1StOFqHWy2a4kPPV1oE0XTPYc79YRVNFR5f2k/iKUU+ll7o47TTOVXql3qieQUlm0C/hwMPvnRw
 9G/JZUAa2ugfdOyqFdhfSl8sRXDyIt1v8NX9qdqHl1Y9sUQfep0t1oOciS2/S1DuxhWE95IdOCb
 VmRrz+2PRLtfRsULtfZWJ18dOOcv7VH7TH80JXDQrs8zfffThEsm5K0Ng3Ad97Y1yzjeRwqQN3A
 rSDq8N4iRM1EJ8kzHitwHFQiIMO+vtjjNrw89grSKTkVO35y6gBydpBB1gMgfnK1jIAhFnoBiV7
 cgduc5zLi7cbyphVjgT4B+Q+XYIJuavDNUmnYO02ceDFfhf6bFZx6FYf44r2TcXEP5VU7unE0hL
 d2SkCMMfh83uPIPOqFw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 malwarescore=0 phishscore=0 impostorscore=0
 suspectscore=0 lowpriorityscore=0 clxscore=1015 bulkscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080037

On 26-12-08 17:57:03, Jie Gan wrote:
> The APSS debug block is built with CoreSight devices like ETM,
> replicator, funnel and TMC ETF. Add dt nodes for these devices to enable
> ETM trace.
> 
> The replicator, funnel and TMC ETF nodes in this block are physically
> powered by the CPU cluster power rail rather than by a dedicated always-on
> rail. Add a power-domains property referencing the corresponding
> cluster_pdN domain to each of these nodes, so their power state is
> tied to the CPU cluster domain and the runtime PM core can power the
> domain on before the devices are accessed and let it be powered off
> otherwise.
> 
> Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
