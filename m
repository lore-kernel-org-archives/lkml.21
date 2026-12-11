Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997243;
	b=HNCu1Mvz2cClDSyVFpj3Rc3re9qxpTckRT78VIrFi+P0R2i8mkO8U56Sc0fi5jk6yHk7
	 XkRnmpILPz6pcbmRFJ0UjeaF/VC7AV5CftHrp3vCTpg8zgRt4nEZnOzFkbVoqe1gycCLE
	 FtS4F8TqQ1G7qp467bUDcXBWHiGLXMH5KMgtWyr61WSnQrQnqspEPt7TRiSDelMVivp8L
	 oZKmvLctITsQUVH3D3GAMqbzuGa9Vf4PvEgmjchOp1nvo+WqN6txq7RUkOSZsfjZX4mrg
	 1MP72duMmuR250oMgOsArRIoxgZ4m/eOlAbsv8gMwc8xAUK4EbaV8vDwdFBD3IuduXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997243;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kzI/3tSf7REJOHWyzlM+DFIYZOuO8BdgP+SncRGE22Y=;
	b=cC9IDZAq/o9JJmDi21H6iNqPadI60poQP/sm5Xu7wBhfAjcKbibVqQcONjNW7tPEA8ir
	 ajkVXyVOxv+IahqrgSCQUCa5awqT1svNr/d51omoCUSRH7eoxy4LklE7zckcZyNwqsbW+
	 RAO8AXjGDrvufxzX6inbxo1b+2YxIOIxO24Voar8Es9ndiKFNWDNuu2dAZkZjJqm0EgRE
	 85o4STZyXgNjpzKB76V8cYhCMKPv7TilvpTMdEpbTEd5iGL5zh/nSrDo29gWSXuQ5oq7S
	 ATrKQCqDJhLbz2+LYcMRrTY4hJo9IemcvfRpN7wz4NjdN/2U0/d74uNeoqaBZswgbjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jkHwF+GF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="H/4vWhDl";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DC1A606A327
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:54:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DC1A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jkHwF+GF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H/4vWhDl
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pSuG3405983
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:54:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	kzI/3tSf7REJOHWyzlM+DFIYZOuO8BdgP+SncRGE22Y=; b=jkHwF+GFM2btWiPs
	UCOf/mGof60Kuy85cc/OZct6r2w7s+GGdP5y/ynw6BfLtfouvZczxk0E7YTA3JJG
	2FFvY733lplTDwtGdNsShWefhZVrZ/oLDV4nllEg2mKZFI+0XK+yGRVR8YkU8aTI
	8C9tG5qjk4SCADf6i+j4xQwD4vqwNKSYVCfy4UZWK+dORjdazpj4/FMsdzWkyZhD
	BUM9U6aFa2X27dpf7RrOljc0zF5Lvq6eatjBvca5RvG/LjIqYeQflqGKp3qqxtZe
	LxC+NBa2l23Fo83TBLpVKZ7wGPcn3MTAA0glWyn8Obkdqi2/dgd8Uv3xUu0ztKlb
	z00BZA==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg5xbaqym-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:54:02 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-99f15942731so11564241.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 05:54:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796997241; x=1797602041; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kzI/3tSf7REJOHWyzlM+DFIYZOuO8BdgP+SncRGE22Y=;
        b=H/4vWhDliiwJWvX5RhZOacK/Szj5D0+xXnAF7/E6iDEaJWSkdXlDbdy++8qW50gKu1
         rto/2n0psMnQBYE8HjacYTznoVTa0mZNZdLjHw/do8q6VtDDDTK9bc/6WtAiUdYTacVL
         qx+yNo0xmPmQlOHFnKEGRHySO70OHxz4r5X/OdAEPhdwopJQS5CWIx6gRR880VUQt5KM
         vg1qltfxDnkY+J2nCJwYRnp9ZpSI4YUnNnB/PvqAN79z2NH0pSsy/QprUY4XBpiLcSpm
         qi2NgkdddZhAPsCgUoStg5lZKewmGi1Am9CNR/G+H8ZZWjjOTgcikRSP6betGUYbwgP2
         g7Ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997241; x=1797602041;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kzI/3tSf7REJOHWyzlM+DFIYZOuO8BdgP+SncRGE22Y=;
        b=OrFxBnw/mbmVacuAR0GpPLM+e9FHsiHupIlNpAU6q1Qizdx/OaPkSPmHgJpakV6iJH
         xzUgO+M7wlcpi8csHv4CKSsDl0xI6hy9SvejE1dSjE6suvQJoeMWFGDnXtXSxsvoLLsJ
         5sIi9IkOzJnb+9OwKIlG+bzj4+nBeracQu8VxrI315X3tvVA55qgiT9z7BYvHYSjjyh6
         PE30p74XfeAKg2o+Zy/VJuSFaCaAn1hei+GtwGVecyVVRMYwA8YqibK1NbcotiP5iUlH
         klvGbh41TkH3hSF2poGb9l8KDXsy7bOVjy9BxTE2YWEGImZnl3jTAF4yHBY3TNP8cWFm
         diSg==
X-Forwarded-Encrypted: i=1; AL+hErFGblApmEDp2mHgxzN2ioGnkHc1XYTs9wpwH5IwHy0UCnq64lXqa5/MrK6oNPaqaLClcio43yDPDSN2tfo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGsE7A9GXiiTNXRcvA5z6jwn9UsMT3cdGQ/0tVqvfhEBncCIGBd
	m1WLCHM//35/Vl7/y1ldQo1t87/xsyTLxNfiUpfqGB44FM3OKz+jar6ZQwiadThYBS9XPTBCvfG
	TSNDjFPYF2JBZWUgTqmLFiT1X96ZDZ37GtZNNwPcCrAi/LVDf1dDhbw/07OXRzTqvOlI=
X-Gm-Gg: AZFdTZd41fTgVY7P3Zhc0rqIEinAKGI1Aqc78pInpepsd2dgaJzlRFUnG0csYbQYEtk
	ZPGxNkY8d4/K8bl4eFAZPNGCiOO+zCWZU5YSq1Pn80D2lPrwuJSkN05Q0//NXcChLHlU7gRYhTp
	ZwnH5atsXbfNcVhi5NbBYZhYYwXODUCsMWCuQe/GIgKMslgOY1HN5tALLTVTCHZkUxxjd96949S
	bucknDPVYagvGgNwxchXJZqrKcEkvdIKnC+IuWxMzItxjB+aswarFbp72ZLeRSEtah+QpyqE8+w
	Okt+t2CTw7BLGTr7xP2SD3lReJ0p8gORWpvYjpoD/JDj6aSJ1M3hu8ZUqt2+p5f3KHKSU7/EqgW
	W/aiJX/6wY/mNRbPBD8YJmpicGhIvett4CIRON469dmx077xwYC7evMHvAUIEqnLDn5mINho=
X-Received: by 2002:a05:6122:a50e:b0:5f0:2e48:e418 with SMTP id 71dfb90a1353d-5f06736e22emr2348406e0c.0.1796997241303;
        Fri, 11 Dec 2026 05:54:01 -0800 (PST)
X-Received: by 2002:a05:6122:a50e:b0:5f0:2e48:e418 with SMTP id 71dfb90a1353d-5f06736e22emr2348388e0c.0.1796997240753;
        Fri, 11 Dec 2026 05:54:00 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d065687csm84295466b.1.2026.12.11.05.53.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 05:53:59 -0800 (PST)
Message-ID: <82341f93-575f-4d81-ae06-8e6578e32740@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 14:53:56 +0100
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
Subject: Re: [PATCH v2 5/6] arm64: dts: qcom: add devicetree for the Seca
 Embedded variant
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Yadu M G <yadu.mg@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261202-seca-base-dts-v2-0-43d1951f68e7@oss.qualcomm.com>
 <20261202-seca-base-dts-v2-5-43d1951f68e7@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261202-seca-base-dts-v2-5-43d1951f68e7@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: Q2xjq4rLLdeD0gzVXhZBI4_YlZZrUrXk
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NSBTYWx0ZWRfXz0GiaC6ws1P9
 UuQYSif2T+cjumxDBnQuNS3nHAsbf60I1JYCXOIIo35LOQo+j1yZhqVYC4rxswd2Obf09a+IVZs
 UV4JafzD/CTDAX1nIdefbvFbi9X0h2QWbKJBK3ultovK93KujK4h8zsGtLundT77BgOrBZ41nQz
 paacW7oUWy1z2PJdfxtvgtuSn5TFmROPnlGJuFkPwttI6EgF6FxknweCkRhBlaEZOC5IEQUyvhb
 DlCTXD/mxG1kaPFapHkd0F7VNbWfzuaAFxB7dHy6hW4OE+iwgLDg3IAvMsA0P7Co4lTVkpSs/jc
 PVaPjvYJUemMLeIuJkBfNJMU/xRHyryOkDTIuVYkF6K7gSuLcpbA9HZnFv/8RaGzruent7yAYoq
 rumx6YO9gGCPyWogjOsYUWkz+W8LbVB8ZXKJU4f2tb3o/+2uOwzcmTIIqIUUxZMG8KiFD2mgD5J
 Qwn+yWRlo0ZkeEi6b7A==
X-Proofpoint-GUID: Q2xjq4rLLdeD0gzVXhZBI4_YlZZrUrXk
X-Authority-Analysis: v=2.4 cv=LLPz05W9 c=1 sm=1 tr=0 ts=6b1c007a cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=Sv0kMCm7tMvieHkFxUEA:9 a=QEXdDO2ut3YA:10
 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NSBTYWx0ZWRfX5gaC4jcWCgMa
 EALYFWWdic1AadjGJger/cWaXDqiRlm1mSi9RGvtv1nWg1Cgf1IeMh2PfXJOP4i0CZ3gbwTI4t3
 O61oxyfgGA5DOFZWN7esSBkZuB3PHqM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 phishscore=0 impostorscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110055

On 12/2/26 4:27 PM, Bartosz Golaszewski wrote:
> Unlike the GearVM variant, Seca Embedded variant has platform resources
> (clocks, regulators, powerdomains, pins, etc.) directly controlled by
> the operating system. Add a separate dtsi file extending the existing
> top-level seca.dtsi with nodes representing these peripherals as well as
> describing how they are wired up with the already defined components.
> 
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> ---

[...]

> +&qupv3_0 {
> +	clocks = <&nwgcc NW_GCC_QUPV3_WRAP0_M_AHB_CLK>,
> +		 <&nwgcc NW_GCC_QUPV3_WRAP0_S_AHB_CLK>;
> +	clock-names = "m-ahb",
> +		      "s-ahb";
> +
> +	interconnects = <&clk_virt MASTER_QUP_CORE_0 QCOM_ICC_TAG_ALWAYS
> +			 &clk_virt SLAVE_QUP_CORE_0 QCOM_ICC_TAG_ALWAYS>;
> +	interconnect-names = "qup-core";
> +
> +	iommus = <&apps_smmu_0 0x1400 0x0>;
> +	/* SE DMA coherency is not proven with Linux owning the SMMU */
> +	/delete-property/ dma-coherent;

Just see if it kabooms?

[...]



> +&tlmm {
> +	qup_i2c0_default: qup-i2c0-default-state {
> +		pins = "gpio111", "gpio112";

Please sort by pin idx

Konrad
