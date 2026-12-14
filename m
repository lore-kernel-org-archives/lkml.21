Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797252312;
	b=4AS0sb7Kyhv+j2C2IzfbYo5Rq8RPyDMycBEJr4PEOTg6p5hnwgMD3hJOjizoltBA5ncp
	 w2/KuYvfA07gD2+dK4ktpZywTivxYrkjXoByi0/EWeBJByaKNTErCrDR0Z/ZgTvleADQa
	 X5S0gNvAtGLToZHf6wGm9rW3mYS3P1nJX3q8cxprguYWQpNcT+I0rQYN1IJh0LV+BXiSo
	 aqbdtBbKoUdmICO2sG6ujmmAX4wD1nQ5DES6G8eP2mNED0bTlWMOCRci6AS8YnzCQgyZL
	 d97fY7Gwo3OmRJ2ovsXEg4KeXb1o1TD3SHD2vH7Jddo7Knfiz/1pAtvP4O6gmUTpEkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797252312;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pqzT8NqYDhSciSsrVZpGTQ4zsmaA1TEDNOmlp+Nds8I=;
	b=xcnGpSbe9xuEuFyI0Mx5PlTvFmaPVYpc2dFlxBkvsgNTnXUK2t2KpoPcZogC3/VQ87ss
	 ObgJrJJn2MUa4vVcydt7G2JqMEvFj4itwppOivjJ3tBlCAqYpEEr+O681IuToMbSklEOF
	 Wyv4lspmaf+ZYCUBu3LdaknfRD9qCA3EQ3DKG7tE8p/88TcAInf2Wxes/rZqwT1Q8MWbG
	 BsGY+5umBoF1uY16oYP1/kYn8qgxk6SiEKg3d1zZA+LsENr8oy0cl7wvWiw89PMrv3y2m
	 4LIF5CwKFWaex8AqPaFLpEQCWu4q2OtIRrrJfjbZyxoxJvxjdOA21Xhi91QcYlhwmlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m3pgrtnF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ac8RkMWT;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A845E606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:45:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A845E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m3pgrtnF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ac8RkMWT
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHKPT3345215
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:45:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=pqzT8NqYDhSciSsrVZpGTQ4z
	smaA1TEDNOmlp+Nds8I=; b=m3pgrtnF7tAkTqUKB9HbqrWw1rS4SKk+idllg4BA
	+sDQN6K2yeCIbrIdfoLa7jnemTLVUQx20DLLzlc+Y1fi43Ow8RXV5ASmIVGXJSrA
	9MxOT0Bvs490HyalVFN+Mezo1SAN3iiInUpjvB2ZBXPZl1uttYC5kTxNJBtZmK+r
	2KfvnYVSOZrmvpalUZvo++9gyJ4SO4DhvGCdWRltSNYvPQZNQAN6K7VZC077APSx
	sQTorgvlOvNDVCeB16cR6tklIPMoZ9kQ5FXz1ucfyhidURnjpQCjgvUYG3voidpK
	nTg9ZC8Zxv48gDfsWXWdnKIUE/28pAyQI0GzrypH/mYVZw==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf1krc84-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:45:10 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55eaf4e5730so19997841cf.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 04:45:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797252310; x=1797857110; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pqzT8NqYDhSciSsrVZpGTQ4zsmaA1TEDNOmlp+Nds8I=;
        b=ac8RkMWTnqhlZ9Dp4QW/wonqlD6rng76rm/IkiTGNAnMfqHYYpI45dT/Wlpb3tupLP
         IYCryE+WoKBg/MxFMlqptbRmL0w38cAOWcSa7a6USGqn0R5W5cyLRcnjlZ1t7wE12mCj
         lm6b7aVne0KJiS7RyD1Zpm9P4kKzWZPcibgTR/Rq8T7NAABXdUtcywUDb8u/5RuA/iye
         jCJHWYri8OKw6GZuwOW0QcpCA8qIBkz3y5kQr2M3gm4Df05OfKJKjJM8EM2TjweN8Uh3
         e/VAOWUdz0zJOs/tqq7hGC36Q54cx6Wf4bBFcM8zAFRYBU2tphLuSCV951dbwHk6cViO
         8vIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797252310; x=1797857110;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pqzT8NqYDhSciSsrVZpGTQ4zsmaA1TEDNOmlp+Nds8I=;
        b=kR8U7m7G96Ks4gOpPNVZu8RPgsPW20XC7FofMwcCawfTRXKGXr8/P9ACT2U1ZcOSt3
         OKBTGAf1gyG3VUNXSyYwKYzurAfackx1n9m0QJW+CjvbtQIWNV/Rwq7GFswz0VK/LYeM
         Ttp3XGfcsGLAIsvNtGS7AwXKvyxM9D/QGqvBlBQv40mecAQq5ZtVFz2KKboEcWb/XT4V
         pASxq5iXrByrmNWU+n8S5eDnraoy0Go8oEYv1trTAXbA9djnDKg89ab4ifNgcFz0BWOr
         5h7wGHpqGFN7QtgHqOPpgt02uYQ+uy0DWA0xgY9b2LMOX1IBMJVwq+bjP1cu+rHLMpRz
         3HAw==
X-Forwarded-Encrypted: i=1; AL+hErGBqO7fJbh4/UwQRmfap6w/XfxgCBNj6vElpkm/FpdRQETR9wVD90lxVIXhQvxpFNLS+quvP4Esks8U9hw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8IItHiUK/y+bFOVmyolqCS7CjuSiGXH5vg1Tp20spR1+/WpkhN
	9hO9ZXhjoCpBY4551vVXe3I1dDraqKvz3ZOWjjrqafzvtwdolOt1zZbi1vITiDbhXuD42mVjx20
	dUI87f2Mq0dJ2QogOMhp9CotCnOsxIbb8CthaGi8L8uCnf/pUczuLSZ9eYk84Oa+5R8U=
X-Gm-Gg: AZFdTZeWVp6CHo+IT/etSEa6aXqt9C0xlxs6SPxYR0L+A4E+aO1zjXJ5/jfbavjfydr
	6WczIl8h2MaxmSMF+WRPOFKocTlz3824sU63V9aqdtGSMOR1pZWF4Mhgwgl0P3/yz864D851ubb
	AmaVyldP+CSAVZY5N+0BYwlE/QJFtNm7GwvSVmFtSgOkg/vrU2sA0ocBQQx3Qu1bD3XZWhgIeCs
	tpGjkw9smwn8lMYI9cZSo2GzWvkIIPo4tIvTPLk3Qtxu6OZF0xEpm+vz7K2twF4g3ovZKifX7Eh
	5OhQFIBYkYlEjttKbmY/Lyb4TlRpvetAm63R5lofzNBeia/qFN9JVrlSMDm9BOtAhvMiaB55p1O
	z5uWi2vBJ2wh4uoREu+5HsWxMgJHFnGWRmmWer381R1ZGIWbFMcDVXaXoWG5Bbc1R1kRy8aYOdw
	==
X-Received: by 2002:ac8:5988:0:b0:560:2aa9:f7c6 with SMTP id d75a77b69052e-5602aa9fbafmr8050131cf.32.1797252309815;
        Mon, 14 Dec 2026 04:45:09 -0800 (PST)
X-Received: by 2002:ac8:5988:0:b0:560:2aa9:f7c6 with SMTP id d75a77b69052e-5602aa9fbafmr8049161cf.32.1797252309105;
        Mon, 14 Dec 2026 04:45:09 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd867866a0sm19526245e9.1.2026.12.14.04.45.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:45:08 -0800 (PST)
Date: Mon, 14 Dec 2026 14:45:05 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org
Subject: Re: [PATCH v5 3/3] arm64: dts: qcom: glymur: Add SPEL node
Message-ID: <cj4hteqkoce44iq53zvphpesenf2vurud2ogbfdhjor4l4lsnn@zir3nhn5jfjb>
References: <20261211-qcom_spel_driver_upstream-v5-0-0224cd457550@oss.qualcomm.com>
 <20261211-qcom_spel_driver_upstream-v5-3-0224cd457550@oss.qualcomm.com>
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
In-Reply-To: <20261211-qcom_spel_driver_upstream-v5-3-0224cd457550@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfX9t1D0yt9Bog3
 hfCsV1+MUJg12N1Axw7TOUpYWj8zYDuPUr8zI3Zdpf27JD7RmSINSUxzD0sU6ZhRGSEuCCA6V4E
 KO+fQgHWVfX5Wrkol9hq6FT9pMnjbWLJUHPmdKgE7NSL0Rj0+ma1qyqzr1y5DukVHycrIFNdjnh
 UDPJB/Z/xQc6jp3i7z5fKyadRPOE0U/rAXDI/vQWSOwhVsJyeLKp6NipEINcMGVgWYfeA/H6Av3
 JWeIvjRgD7rBHv6Zd9Gujm9wjG/nY0vJgEa4jpXHNXNGG09EUF881ReHUrpPMcFBZdydOOiAN1R
 taEsADt8Hvku4AlmyuyvjV++YCPFfXKZUfcSK8d3g/o4y52VFDnkiD2GpcX7RjpMkXvwRdfqjk+
 n3MIkqwbOC+oA/I8+cs6O3FZLK0P4soPpoEzjnx/sEGzvg/RNsvuOZ4/e2I7rpQ4ZJegixuOo+A
 BDucETgBrLhfDQOjJFA==
X-Authority-Analysis: v=2.4 cv=VpS2kO2n c=1 sm=1 tr=0 ts=6b1fe4d6 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=FE4CwWZ96w3AaQtX72EA:9 a=CjuIK1q_8ugA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-GUID: orV9_026yHYRJ2tkzHFA0F_66M_gzfLq
X-Proofpoint-ORIG-GUID: orV9_026yHYRJ2tkzHFA0F_66M_gzfLq
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfX/rl7iERIAR++
 Nb7tnzISxtUrJyX/8y2rIEnAWqdvs5PQkvNvYEO8p2mKmWaukqenAV04qI2hs+DnGY8II+43XrS
 pxkXH49XJZyW2FAAqta21dQG1+tsYhk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 impostorscore=0 malwarescore=0 bulkscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140050

On 26-12-11 19:48:49, Manaf Meethalavalappu Pallikunhi wrote:
> The Qualcomm SoC Power and Electrical Limits (SPEL) provides hardware
> based power monitoring and limiting capabilities for various power
> domains including System, SoC, CPU clusters, GPU, and various other
> subsystems for glymur.
> 
> Add the power-limits node so the qcom_spel driver can bind to it via
> the qcom,glymur-spel compatible.
> 
> Signed-off-by: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
