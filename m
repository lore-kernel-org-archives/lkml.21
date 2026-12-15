Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797338088;
	b=HZ4sm7oJnrw8WC5l3RVywHZmtdhxykUigrgcwDlCywwfDffrJwoGIL+Pcb0qyf/if6RO
	 QVTH0I2tAK1uuL2VMhumooWFB6opFARe4TEANk92x97v4GOm2YGD5bQwWvWonDoZ6wgza
	 D56V+nRXj3OGvBp6KNrKj3qMw6OtFlxTHJuAuEDNaC4NgMRZOE5zWl1KQUjbq+8eL3E3m
	 R5w8FEmvWi66YETY3WfvpMuhR2T8XHkILx7ih9ZwEppqIerq/kdtoxilYgDneuix0XOaA
	 GfzCogp2jkdOhb2c0VlInAZUOcEyieSupYplA14EEJY16BsGlSTj98LldEmXaXMXwHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338088;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=T1L42+60CxLy2+dXjz5TriTKMXs7H2WRi2rd2Dz69Hs=;
	b=om3a+clHNKiThRGXwr+0ziKp+At7t6DEUu18V1fcEx/7VJ24a1cVOAxXm8EB9EoHFRdt
	 8Zwi+9rWLB9tfIoXV4Z+LhWDF2g+oC5gdirY6cIZDPqNSCHKw5rt8BfgbbB0gMBMmzBvv
	 mFI2e7IXxdAR8g5d397mg8er9leqbVtA2aZQk+GLbBbvqpJXSQAUXuOYbGb4kmZIlDwOS
	 H2Cj7iV4AAGR5CwkBJzF6cKpvQStfJNJD7qmJ8xuDnoAXziaW7ESPpmM28zTpR2k6Fuba
	 FKpvl1U/q+fTx5SeoQPwhWI4P3QErUpba3BGP6Hcz6LFBLUQv5aCasBiDylcms9H1JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y+BaP+Qu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aXWt0IjF;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4819606A326
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:34:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4819606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y+BaP+Qu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aXWt0IjF
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFCLKpa2479045
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:34:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=T1L42+60CxLy2+dXjz5TriTK
	MXs7H2WRi2rd2Dz69Hs=; b=Y+BaP+Qu0U9wOQEA3FCB06+hrx2TEMDpE0EZ0L3n
	AJylomz/bisp7RMJl47sQBoUUVNaOOJRviiwysdFWQiShoYORTW2RGeXIyKQTYmt
	WSDJn221ZufMnTa70vjXk4Stu2DZ+TsMJp18x6F0dZo83nU1BebYgNlXoy/VflV1
	W/ikzNFFbmROtGxVJEH7Nr1sLYfPgjvmfRNn3wq12T9bZTkTwFHzpKP81FVkevK2
	p+ex6mfoyKvRdWA6Zmu1MDGrJimRQh4VAk8Rm6FvUw/05E6t6fzTZfcJr4Gm22ud
	nM4HJDMXRKcqgYjzu/JO4KWkxj9rKObtwDiSdPEIBlxvcA==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy41xha-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:34:47 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55f803d850aso11468751cf.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 04:34:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797338086; x=1797942886; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=T1L42+60CxLy2+dXjz5TriTKMXs7H2WRi2rd2Dz69Hs=;
        b=aXWt0IjF+1CTOcsLnqAxcfW1smrcwC3/cP5y/CKHiBg99r4I4jFYMkAo6fxVVemooO
         sni1sCs8bor7M8g21kC2j8dTnbApxwplsWttEYZpSWVSw0ZyQonW1GuYipOyCrpT2p4G
         xlpeAlg4/xXcX9d6Ud7q7xA5UpdbNGtqf36WJOCrUSDW6+6a0aCu9aP0trzVW4G/aLwY
         JVtQh/CZxQj8s5jliBO/eDhFoOYTie3uFVUCPCZ3nfjqJkimY6Cxg2vDZ639SAdhnZZz
         XIQuNoY1kKUSv9YmRW01YJvVblg1CJtr7V1zSPMhiD7xgcq7EnaVAbJqxPeNpjBbwX55
         dStg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797338086; x=1797942886;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T1L42+60CxLy2+dXjz5TriTKMXs7H2WRi2rd2Dz69Hs=;
        b=F3eLUEYF1NFhVevgJbreWsQyzMjpnCgR7NqQER17pdLvfX9RawHFiLoxTYCxOPHafY
         s9KU4l4e6eNjcEP0yZqZUWF70TQAm8BLFRnR1eP1EIS+GsyfagfSPgp+KrSUv3Wy3HJh
         F9x/X+eWRuaX7TQJ0MaYD/dVrmnSHrKaJHf88plSeQLWQoTbO9H+XCF28btlnjWyIUbm
         N7LuyUxSPQCdi5uPhkLIE9WQ1wpsK4x4UsyGUi1l081kVuYIPEHoLcGVQKUTE9+KsAQc
         ykBxkPe0YRYKEpFuK9QOGfjKbQEGVW0YmYbTgJaZJ+4w1XyVUN+ENWI1cmdyrw4hKlmP
         8PTA==
X-Forwarded-Encrypted: i=1; AL+hErE6XRtKh/vXwYpXpjiOPeLkBP5+/6sdNIw0BmdpwlF5ZChHpRcwiDCbZeOjlbJ2UC0QH3q+hNZmh1I0vH4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFxeM/m1ZWWPD5hT94XCFUzpgPlxaN9JDgS3snxvP54cbXJmOXo
	S2sO7W8knGzqmxifl0Y+mZTGXHyIR1Iq4T/MaVqAX3yBuLq0qIpuRbTiylDAH3dRZg++YlLaBxH
	ci7a0IVoEIU/5a1FFp3Bew4n008y6SWCABuAifHKwxRpviFq+dT2OMt6TIu0i9mR242U=
X-Gm-Gg: AZFdTZc2Z0mzkwGfKvCYJv9QtJn46jbSWlxEEVTYxyBfGXg6PTxaunxrHKc+IXu8ino
	rXlAykdladgNDMk0iOF1sSHHjcb/8H/s5NJ9LoJ9xBZ801Er6B5Ro9oNABd2CB1G6efcCVm4lj+
	02yWzY3AVWl/mJDU2rzlo3YyvvE1g36T3YsM6sxe9kplOreUv4OFKPRgRvIMsljQ8q5Ugvdkb1s
	hjcA5JSpnnvVmB5JOas43WzQMZRq7ZBvxDp4ZWmk/ftDr90F/1RfAsRT5Gf4nhn1vOTveg5bAuO
	SaSSMf2ciJxdHQQiVNY/25T9HShHPRjxN2yjFophbhMB2+nPoiXW1gNwOvniNgluBNVugZ6sjh9
	Ky3Stnog7SaAetN2FqUwPBq/grOTFYH7Z6pbfKmJw6mBYKdmmEN5bqcSDTRD/jBKHPDNHvZ3uhw
	==
X-Received: by 2002:a05:622a:a582:b0:537:5488:de83 with SMTP id d75a77b69052e-5602fe02d23mr37627381cf.54.1797338086050;
        Tue, 15 Dec 2026 04:34:46 -0800 (PST)
X-Received: by 2002:a05:622a:a582:b0:537:5488:de83 with SMTP id d75a77b69052e-5602fe02d23mr37626581cf.54.1797338085400;
        Tue, 15 Dec 2026 04:34:45 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8977c55dsm72987875e9.3.2026.12.15.04.34.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:34:44 -0800 (PST)
Date: Tue, 15 Dec 2026 14:34:42 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
        Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        linux-usb@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-crypto@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: Re: [PATCH v5 09/10] arm64: dts: qcom: Add initial Halliday dtsi
Message-ID: <wo4scdztuqmsdrfuiwjkosyxo7jz3pzzg3bkpbt2nqf7f3gemb@kvf7mstd2gkc>
References: <20261210-halliday-dts-v5-0-43cdd5b695dd@gmail.com>
 <20261210-halliday-dts-v5-9-43cdd5b695dd@gmail.com>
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
In-Reply-To: <20261210-halliday-dts-v5-9-43cdd5b695dd@gmail.com>
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b2133e7 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=LhRocqwud-vUSYytIowA:9 a=CjuIK1q_8ugA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: KIUTP0cXMpIxTl_MWgMoK9dIVgvEcgYs
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfXzwxBNoaubwBe
 vIjZ7ZbXTqciU/ZhHbJWOYs9iB/JXI+yZevb9KqOAi2Vf+AAkMQcswMd1SgIM68jU7lXBZDX0g4
 EEtyASqBCTCVHesGRhBtafc9yjDMglaq6iJ9RXTYVKAA+qoDG0imOrROPSu4hdONoUWlRBOF1II
 7H1ewO8hUx4YYkUr6g+YNuYbPYEXCO6qBtl7JraO1S+9og796PWdllK/fkoi2uweH3xAjSvdttB
 VdDMatuQBJffYEGO/zu/D/g+0z0cNyElre4R5qarxaAvSZVUSwhI82qLKBcfwKiQY08WVM3HUxJ
 Ka402dyCpWAxwSaY/UJIv8alrNVrA7gksTZ4zvdTWgoko8Mp6Jpxba1HuoeJsmIveBaAZqxD8ew
 VjSax82ygEo6DBos/Te/+NyeCxoTUr+wKzgctvP5LwvUN3A4WcFDrvUgdtI9r7D+kyES+jBYiON
 RLC4Qvgse6v/Sn3yljw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfXymrxPhqwXw1i
 dVaxiIWGtWz6wM8FSgzzC8lW+JgZCC9dFN25Vbgq0Iqou7k9MuXSYYQA8JRR3BUUc+W+ZuwNPrh
 yo0Vc0qpMzYPojrl3bMpSKGqXngG9q8=
X-Proofpoint-GUID: KIUTP0cXMpIxTl_MWgMoK9dIVgvEcgYs
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 adultscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150049

On 26-12-10 14:20:49, Stanislav Aleksandrov wrote:
> Add the device tree for the Qualcomm Halliday SoC
> (SXR2250P / Snapdragon XR2+ Gen 2).
> 
> It describes the CPUs with their idle states, cpufreq and OPP tables,
> the GIC and the PDC, the timers, SCM, SMEM, RPMh with its clocks, power
> domains and interconnects, TLMM, GCC, SPMI, the apps SMMU, USB, UFS
> with ICE, TSENS with the thermal zones and the PMU.
> 
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
