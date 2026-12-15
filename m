Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797335890;
	b=J7iFjBWPSPt8wJ6nLZYSfaF8kIxQtA7LBxwPK1fAMGxMRXWVM6ZlClRoKSZYNMXBZhBq
	 DLCP1bA0+umroGqzTc+Lgy0TsF3IwTbVnUAFLl4pulmdPwKpU5GE/RXaZfC9AmkGD35go
	 Rl869E06iiHeBnvmTbBE4ETLHR3sb8174j14t1WAUx7vQ30/Vq3+3Ce0f9OGr0IRoQGst
	 a5EXC2uzmywqPM0tEKw2IIr+M8FnjzfOzO/tXqlycvLaT3EKuNIvOQZNUV+JoEw5AJrYZ
	 1MYi5Eggq00k6MP7axFs+DoZEmJ4zkHPYCmK0vwSjmepeVP/1eCdKtshwTK7XDldU9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335890;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zxMQPxaLN3xRtrROAQdusBD375YsMEoV/6Osbmcvbg0=;
	b=li8MvYukHkHdQ1qJuR4mlL5KvBtut71c3fQru2O16kEp661U2CR2WejLu8W3Rt2wbWxM
	 HZoCeGv1gYCtrkrSbDxFxkYFSCS4qb7yB/2n0ngFErYOpUSPI9QfvExgVUZkSyh9N+fBq
	 j+2yqjVgO7RfA7Ui5sOGpu7E5XIK6/5gRkpZx/ryuJkA5DXAHWksXat6aekGZKSG3Dxf+
	 2XgBk559HyA5AXbMaP3DXEzljivvO8oDVNBdkHFV4u9BafZc0NdifNfGLSjFYtqltcfEA
	 14mISVJog0rfJ/w0hJrzhqEld2p75NYiZr21dchYoyhaQH0at6/IhWur651wpfBrYrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZuzikiOW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NFXLqr2y;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8AF7606A33E
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:58:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8AF7606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZuzikiOW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NFXLqr2y
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF8vtk52170139
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:58:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=zxMQPxaLN3xRtrROAQdusBD3
	75YsMEoV/6Osbmcvbg0=; b=ZuzikiOWEBNNg4gZsWbyDDJ7La9lPljnbye9/S1p
	W1of3V5tgo3ZBn+fE3YRe+FKCc+XcspG6hXlXoqks2hSqrOzalwa8MIVHyYUXsi2
	HJZK/5w77f5HEkZqlYTilC8Ukw4TnrlSKBzADOVmUGyueC/DM7+gnmQTXe0fjYwy
	eBJUpSCAXr16Efww9zE4tl34tEF16o+Uo1eMDyn7SK/IdWzptkCq7wssw6Q373xI
	IiN1UMSJzCErgF1sCqg/ySeewIFbFaboEH9Mu+EAgRogLkOzA3iWOsEieE8UDfI9
	dtYQCTPEXhGl49x1Ydef7kOi1iR8mJnGSTVJLD+OWIhgwA==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjvjaa868-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:58:08 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-5363763b556so10396701cf.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 03:58:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797335888; x=1797940688; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zxMQPxaLN3xRtrROAQdusBD375YsMEoV/6Osbmcvbg0=;
        b=NFXLqr2yqakBh9DsdHSePi2V7IRHoOdDUg3+mLN/vpCqzaGRXVttaW68uy4154kGFw
         BH8tJqF42SPcSuprMzfmPv3sl7wMZq0KUnCkcTm6us9KEcupuyJhtz3v+uvjR4FAoZca
         Jk/odq1bxjUi5jr7tr2j0uaJ18lUQXzqG0GcqfSORUM5TrbI+gQnpkUZs9nXvamUtEWz
         E8MGiB1zmLeHChmhMl1n00zfYGRJYJzL/bB5FxKUkVBtI3zPFaUcH+ZI49STqjzqvZNe
         ZN8MtWOvXRqDSopGJJua86r/YfYpDFRkExtsLnQiLVlLYY0DWsBtOR+Cj5no7H0zMuKc
         SrYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797335888; x=1797940688;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zxMQPxaLN3xRtrROAQdusBD375YsMEoV/6Osbmcvbg0=;
        b=PLUPh8IjfZ37KmBM1NN/rkcy+AFF4BEY2FFlVSWypccOzVnLbb1Ary2cohbqxDK3M5
         uA7Hmb3C/pNYM+M0944lPBFKZxmMiY9/hk2Ik465kRl/buBbSRKDFe2hVlq/Q9bzDlvo
         GbTUFTTANEPUPCUWAYcgvA0ujJvcgBxLFIRAFEhpDJMgPLhbS1mTfnRXbb9lYQz5Hkfj
         V0Q2DpLwqMpLNYXgZBFFN+X1yEEMrXwCShAR98J0Ys8sWf3eJW6B6nGC1vqzYsLG5FU1
         yWfdyMeIs9TjXruqUd0ZSkSvkO1BWr2n/fFzFiovVVEHTz/E9jxhHIRaSijY8vcaQpj2
         IMrA==
X-Forwarded-Encrypted: i=1; AL+hErGtdaDES8IceL6hQuX4dsUfv4SgvzH73rVzJecaiXm22S4CBOzt8XY8i5SOHJrY2PXcK1/BZEHpNcB7uYc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGuZDj/jsUr3FvjjOBvSRp3Hz61/uuPOvAbotxKE4Z/6YyfpMkR
	4S8HZ5FRnyfEFapcFRf7tQGZ6DOdhFzZL6iaLVhTgLYx/hnHBjpwEcommKUT4AQLuyfIN4tYpjc
	CeYtVK0PYY2I3z8xHNeJfCLmep9EEe7IXqxHLM5xSnptrCobC69A8MtLxtJ0wd+lrzCc=
X-Gm-Gg: AZFdTZdYOunh1E78cNh2A/uOqjiMcF+MNTvN0gqALqjwTvFrJR9GjYJ/mfMt/X2PtsC
	gGBQM0L5lMsk0P9k6esspYo63Lc2YrW+94dLRDxzqXC7kPYRzTliF2U3dXOE28ie0VrXWlPYcqS
	EN7pjn6cTa4hWhRbX9sx6b8XTA3lfNSYyB43bh+75+oVG3A/J483doEmOs1FhTcHDcJbtd7Z9SE
	6315v9Mke7wNpvYkZzGqZfgHJ9lgPzrX7GrscBLSZ3Yw/GNt0FpHHKRaeKbCZYbmIMU0Fxc07Tq
	uMDK4HB8xxhZymkFo99SbZfT3JTVNYvcr00IKiao42sFoDCjvXJN8G+U/J9OEOYldlE0WJKlW1I
	/CrD/ozlGe7lc9M7USye4MJgDfsSh/FLAOeM194gR1Vo3yyTZZg5eomkjj4kmcUX8DoGJTLU1Og
	==
X-Received: by 2002:a05:622a:c86:b0:530:ea8c:1b6b with SMTP id d75a77b69052e-55eab4d1f0amr159503651cf.3.1797335887670;
        Tue, 15 Dec 2026 03:58:07 -0800 (PST)
X-Received: by 2002:a05:622a:c86:b0:530:ea8c:1b6b with SMTP id d75a77b69052e-55eab4d1f0amr159503061cf.3.1797335887092;
        Tue, 15 Dec 2026 03:58:07 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95ae5fe0esm3295644f8f.2.2026.12.15.03.58.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 03:58:06 -0800 (PST)
Date: Tue, 15 Dec 2026 13:58:03 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: muzafferkadir@mainlining.org
Cc: "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Jassi Brar <jassisinghbrar@gmail.com>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        Krishna Manikandan <quic_mkrishn@quicinc.com>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Kees Cook <kees@kernel.org>,
        Tony Luck <tony.luck@intel.com>,
        "Guilherme G. Piccoli" <gpiccoli@igalia.com>,
        David Heidelberg <david@ixit.cz>, phone-devel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-clk@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-remoteproc@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: Re: [PATCH v9 8/8] arm64: dts: qcom: generalmobile-shamrock: new
 device
Message-ID: <sl5vcu5qbw5h3vouacwvi7fdcx4eeuz32h63zrmahppyetqokz@6z3htns6eu4a>
References: <20261201-msm8952-initial-support-v9-0-06eea7c97f69@mainlining.org>
 <20261201-msm8952-initial-support-v9-8-06eea7c97f69@mainlining.org>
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
In-Reply-To: <20261201-msm8952-initial-support-v9-8-06eea7c97f69@mainlining.org>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0NyBTYWx0ZWRfX7WPvxWzuFNjh
 RyVo5/ivNULFsOOvuapl0y/Wo98Hsc7O5ub4S4FWM/nK7F6/6+PdZJw3hNc3j6m3nXRtXk43EsA
 1zDI6wQHlR6J0ywUZqnlusxik+PX+8I=
X-Authority-Analysis: v=2.4 cv=ba/+w+PB c=1 sm=1 tr=0 ts=6b212b50 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=NCdQflJRAAAA:20 a=OuZLqq7tAAAA:8 a=EUspDBNiAAAA:8 a=gPgdecO3v_1KJYKv7AYA:9
 a=CjuIK1q_8ugA:10 a=dawVfQjAaf238kedN5IG:22 a=AKGiAy9iJ-JzxKVHQNES:22
 a=bA3UWDv6hWIuX7UZL3qL:22
X-Proofpoint-ORIG-GUID: ds3tjqZSMHfk1ApmzyJCSpTcR2gnhguN
X-Proofpoint-GUID: ds3tjqZSMHfk1ApmzyJCSpTcR2gnhguN
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0NyBTYWx0ZWRfX/f9cyqbJH+8W
 wp3DKEt9Fm3LPT6s7e90dizMHQiZxm8JtGrqefty050sSjyzQWmMBMELQXKNcyaSx4uv0RjL5g4
 nqyBeaBkup4OrCPvtFhhN7z4Nf1eB8bBZbetUZHZ8MbflqUR91KcJPvci6sQkTsbAjP0ubcn+J1
 BLWl+SWMx7FDuJKDHZ4jid2L1cVrge5XkkT8OZxnktHuj7aGf6RSn19DwLf+p2G7dw3qw74FDKm
 jTanSDKtrsp+5ibIl4zmrzbBtG3twzUJEHfXFVe02dSm4Qa6MWqhBCLjT5UQllgwIyeesFo3in6
 7qSLXxxOnAlQOToHq7lWdH3GKtMbcKDcK8dqJIDkF2WkOfcUrjhTml1nAXsI5gpiYmzLey8dhnL
 9pEYicHSyOOhmn5R9Ag6iQrw5x3MNRImOXMYzdAbOOGE3L69O97Clw5Kq1C8/4TMlfVB2Uo7xkg
 Hv2bw/HfVPFdcU4kvxQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 phishscore=0 malwarescore=0
 priorityscore=1501 suspectscore=0 bulkscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150047

On 26-12-01 22:43:50, Muzaffer Kadir via B4 Relay wrote:
> From: Muzaffer Kadir <muzafferkadir@mainlining.org>
> 
> Add General Mobile Shamrock (GM 5 Plus). Shamrock is designed
> similar to L9300. Downstream reference is [1].
> 
> [1] https://github.com/Asderdd/android_kernel_generalmobile_shamrock/blob/cm-14.1/arch/arm/boot/dts/qcom/msm8952-l9300.dtsi
> 
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Signed-off-by: Muzaffer Kadir <muzafferkadir@mainlining.org>

I'd change the Subject line to something like:

arm64: dts: qcom: msm8952: Add General Mobile Shamrock
