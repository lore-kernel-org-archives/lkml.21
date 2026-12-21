Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797864124;
	b=waNZwbxlancZfyNuY3EP83gG633R47BllIi/0JRG9A3qkZ9QTwjXgI7vw/bd12EgQzwD
	 wPK+NIepnveJpgPelaQpDZ7blpdun3caFA2hLWJyVCUtWxcZ1uVUMHUNGPlSLYDZRr5Zd
	 hkyQxd3xTkUbjIsoPpM8Kjz8G8DNGdI07m3APOR74vzthOEPKAaC+Actp8TnA8F/Nqfb3
	 n4wyx9o1XH208TPxMmk73KntrDNlFZmb+cq5zWTrqG2EcK5ZvSIkRdMofUB+1shbvBx3o
	 FkOekQ869T+yiGsK3TA2lTsU/8XltM1hkXs91p7BpskdCkgPgT85myQrJSChtjXM6Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797864124;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=P6d25IEsNFZyDCsIdvJv0DG/el9/oq5F/swzmpjhkG0=;
	b=f4xT4yuU+7Hviedh8NTqgy25OpHCqhaSS/WeBYruyQpOxQknAAdB2t8UEfvCMIXaE0Vu
	 82KEBHv28e6yNLiJ8NFRO4pzV2gGbLWVSRcOiMGoUTHTRcqj5JZ1UkhBg2nto+ob6FYU8
	 d4sz+EdCxtNZuUG5jIURGZKEExLMNkubAwGxDJ1X18QSMkvX1oo8GUZ6pSXKiqCP4bVDq
	 0df2Myw5EFopEss1R+UDCiOYh/LVHVyXtFacLMB2DMCD3C/7251hC+XRg+fe6Kby127GN
	 7Z8gIypY6V0rPOg03N70HyknOQK25AS21tkooSRYMRFOqI81It51H6XN2hF+C4pCeuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hJkSfpAZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Jg8JsXgk;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 696F5606A334
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 14:42:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 696F5606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hJkSfpAZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Jg8JsXgk
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBUoiI2924186
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 14:42:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=P6d25IEsNFZyDCsIdvJv0DG/
	el9/oq5F/swzmpjhkG0=; b=hJkSfpAZju8I3FYozqoOrmlFGfartyn47dpLmJnQ
	/5uGsjOZ1ccKlrceiGIo9YqvAv8CV7S1hy8alrS9UENULF5CPvEGEwJw9TO95erE
	MZXoz6iul6pSaI/9+fSbRL72Nrd2VqIom2CWvVYaIFJCCx2048ADvykT0BdMZWqO
	uiefaHfOttkJrhdey/sP3poXZFpS7xxGxlumgH+M+A/0YCoeVZNTpw6dqCLc9wJe
	ngliJ++Vl3hhdpQmpcd6Gfo16lsiZeeM5gKqlU0hudle4zQfxcAx538HeENU6MjH
	lK8BgR8G3u/ka0A9ETEndbiDXpnE2aVa3pt8HynqIrK0Sw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy3jsj14-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 14:42:03 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9545d18b186so242584085a.2
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:42:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797864122; x=1798468922; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=P6d25IEsNFZyDCsIdvJv0DG/el9/oq5F/swzmpjhkG0=;
        b=Jg8JsXgkGepiqL/yBdirCCTido2Ca2er1EUMjQ4g/rHlHzEGXtrt5EGZK++shfqhKQ
         LqGYDO/9UAz+ObPUajHAo1h3YezD1D2Vu9nkXg5CLxeX1Qt+XRE6jH3XOjno4BXTVSDN
         TddfcUJubwjA4KfQL+8G8tJWPRnLZruesC35qTUadGwmNtLLGry8YzjZchY1X3TswbJG
         OjRX7DFiFpIwdP1j/nmP/+QM5s3TttvN5o1+i81M55rVFNxKbPfAvLfPlQDEe84llf/Q
         kyd4ReO5/O99dfpMsaWchb7aXA7Hky8Fi7YYRGnCF2bN0V7inn/5F+HreWESwoQsI1de
         EIxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797864122; x=1798468922;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P6d25IEsNFZyDCsIdvJv0DG/el9/oq5F/swzmpjhkG0=;
        b=aaEoK7GrZSCiG7+VGsxrfhRfKbXPNjTCjvKYbZMXkOpdfHSMbfKmBDOpUmp/BDUjPs
         Iyrpnz2Cswy7jGUu/Js9DjuBOMQyKqLB7BLcpCeYPSCC0ez6Q1/TjLoaH2DasHOODMNu
         sT5fbkHCMXjWuEm1NTCDZCIWeY38r0aJEHIQRi6fzDmQkeW/tcQUx7XEnXhKvb2LTa3/
         o9wkBWJFxMYZdq91GpTjI99ywyRtae0zihkxX1i54NM83O/eTXmgUu3vxl0vk+kqHir+
         TNPZDbgfCXwG83AJstjfQR3FKJQNdCpRtiorJbfhWvkxhoRWGXcdlb3wLTCsJidneQGE
         xTMQ==
X-Forwarded-Encrypted: i=1; AL+hErEHagkEaHw7UkrxIAengGuHL3Xx8gAeMcVjCS+IPentdRY/6yZnavra0vSLZR9LxmMLU7NVc2fITWQbt9I=@vger.kernel.org
X-Gm-Message-State: AB4q+uEDU2XI3JYAhUSCwIgFgioxwR2VlbrPLmL/oCIlcD17xxohkM39
	pflVrge/wKa6UDKc9YEu1JcWa3XfMODj0p+GEFxK7Y+7M+XwnxZ9OBJIp/NNqutTj3q/2RzzaaJ
	BiViBSxN4eJda65VtePUw+8/RnNr2SaiU4MghCivBgUmok7fAHi+8v9xoTpJvlhapHuc=
X-Gm-Gg: AZFdTZcQetpXlJXgzJ0l1DCJPpJn27Vvzi7gkelkG3ZsTVSViU8FHLQzu7ymu2gTSrW
	8VHFSTYSlNu+WD4H896H/ATFtI/68HKsZ/zTkx/669QlxCxb/j2tfs3DsgJ4c8q8IaRZciL34eI
	hjOnyt6PaupNmqTc+CnFmOpFDMVaKdR5gk+edwlppJbJCbcLrZz3FTnqdEynu/xAOtOhPvGZ8Ys
	R7evidjcNVHXv+0In/xsl6rLFJFbf9u1hTI+UTq/NjgzeiMcXiDRj++iejjyeq4PDniNBlc5VNw
	JLEtqprn2fpSoefnQbeDelK8pMx38BfhA4qF9exxTIvQQ196iPv5tvGYVri1vGy4yulNWEYpv73
	7KoOv0qZYORweih/64y0yuO7a9qKKUjUEB+9RVBHKjp1IheTP7rYva27wSprhxXwee1Db9UPUm0
	lZpIPj/Fc0kIQREkJhtvyoQdINWCDZFvgMYSasVAmssvalnVSqtRrHlQcfBxoet/gzcNw2NnqJ
X-Received: by 2002:a05:620a:a01c:b0:953:5ec2:583 with SMTP id af79cd13be357-9535ec207f2mr756169585a.46.1797864122405;
        Mon, 21 Dec 2026 06:42:02 -0800 (PST)
X-Received: by 2002:a05:620a:a01c:b0:953:5ec2:583 with SMTP id af79cd13be357-9535ec207f2mr756160885a.46.1797864121762;
        Mon, 21 Dec 2026 06:42:01 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3bf6ea53ce8sm13421731fa.5.2026.12.21.06.41.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:42:00 -0800 (PST)
Date: Mon, 21 Dec 2026 16:41:57 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Robert Marko <robimarko@gmail.com>
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
        andersson@kernel.org, konradybcio@kernel.org, abelvesa@kernel.org,
        ilia.lin@kernel.org, rafael@kernel.org, viresh.kumar@linaro.org,
        ulfh@kernel.org, lgirdwood@gmail.com, broonie@kernel.org,
        angelogioacchino.delregno@somainline.org, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-pm@vger.kernel.org
Subject: Re: [PATCH 6/7] arm64: dts: qcom: ipq8074: add APSS CPRv4 and OPPs
Message-ID: <k5zf6jhp3pefolblrrglrkg6fsfq2dbqzmqoc3sggkxsgxkr2u@jwc2uxqjm33y>
References: <20261201213534.343361-1-robimarko@gmail.com>
 <20261201213534.343361-7-robimarko@gmail.com>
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
In-Reply-To: <20261201213534.343361-7-robimarko@gmail.com>
X-Proofpoint-GUID: cBpZlXCdx3kcgqF34FH4Gg3i2eSWYUIS
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzNSBTYWx0ZWRfX+5dLHl/t3MRD
 Dhay2gqJncquvZn902pxhJNwPioS67qqgDijxzBoP9z2yR0fnF2xtixOyDDd5nkJiQGkM9sgugx
 6woldp9dpQJV48hbK/pwwNynwoKosHM=
X-Authority-Analysis: v=2.4 cv=PuoG/AM3 c=1 sm=1 tr=0 ts=6b293abb cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=pGLkceISAAAA:8
 a=saXbP1Hq_pybTW5HbtgA:9 a=CjuIK1q_8ugA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: cBpZlXCdx3kcgqF34FH4Gg3i2eSWYUIS
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzNSBTYWx0ZWRfX/tCcMCF8tND2
 KHwHjEOP3u5XPRZM4nHbQPBIG7Or9gBu4xuhvEj3tfQrMza1m36xhdanNzzW7q1tEb38O10yJeq
 phc6Y9SZUK9vEOPd+wqspB9MOLMZTi3dPH8FOuH6Lx3vycBueOgCaAm/Oq6XskWvt9J/b1zq1M5
 ELl8u9awOgRgto5N0kWykxf84kw3haPDGZLrYrWgsiCKhCSLGRgdggWL27BXvQMlmT3WBTFonAX
 ZvQ/2bB2SbLnP3Uhi2B++7f5k3OREUxE0mTIVQs0SqjFOdj3NeB3vjKRgU+Yqrj38BIar7Su1UD
 cTdRHE/iCLEIjec5pULdD08V2CZfW4A1o1Jww1ye3KVTO/ozJ2JiaVBdxgiq1xJZbhXqFUYcRMP
 iTvBKrfEyrNAhcGx1NJ8SSpVBzEIJm1FSBs1XMGAqLYZVBmNqnZiASo+05Ugax3omSp6rSJZrwG
 Zqsh3CKlPtf8sGxPXlw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 impostorscore=0 phishscore=0 spamscore=0
 malwarescore=0 suspectscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210035

On Tue, Dec 01, 2026 at 10:34:19PM +0100, Robert Marko wrote:
> Describe the IPQ8074 APSS CPRv4 controller, its calibration fuses and
> voltage corner OPPs. Supply the controller from PMP8074 S3 and connect
> it to the APCS array power mux.
> 
> Add a CPU OPP table and connect all four Cortex-A53 CPUs to the APSS
> clock and CPR power domain. This enables CPU frequency scaling, with
> each CPU OPP requiring the corresponding CPR voltage corner.
> 
> The cpufreq driver uses the SoC ID to select AC or HK frequencies. AC
> supports up to 1.3824 GHz and HK up to 2.208 GHz.
> 
> Signed-off-by: Robert Marko <robimarko@gmail.com>
> ---
>  arch/arm64/boot/dts/qcom/ipq8074.dtsi | 138 ++++++++++++++++++++++++++
>  1 file changed, 138 insertions(+)
> 
> @@ -79,6 +100,89 @@ l2_0: l2-cache {
>  		};
>  	};
>  
> +	cpr_opp_table: opp-table-cpr {
> +		compatible = "operating-points-v2-qcom-level";
> +
> +		cpr_opp1: opp-1 {
> +			opp-level = <1>;
> +			qcom,opp-fuse-level = <1>;

Please move fuse-levels into the driver. There seem to be no flexibility
here, so there is no point in having them in DT. It also saves you from
having separate compat string for these OPP tables and removes a need to
involve other maintainers

> +		};
> +
> +		cpr_opp2: opp-2 {
> +			opp-level = <2>;
> +			qcom,opp-fuse-level = <2>;
> +		};
> +
> +		cpr_opp3: opp-3 {
> +			opp-level = <3>;
> +			qcom,opp-fuse-level = <2>;
> +		};
> +
> +		cpr_opp4: opp-4 {
> +			opp-level = <4>;
> +			qcom,opp-fuse-level = <3>;
> +		};
> +
> +		cpr_opp5: opp-5 {
> +			opp-level = <5>;
> +			qcom,opp-fuse-level = <3>;
> +		};
> +
> +		cpr_opp6: opp-6 {
> +			opp-level = <6>;
> +			qcom,opp-fuse-level = <4>;
> +		};
> +	};
> +
> +	/* HK and AC speed grades share corners; the SoC ID selects OPPs. */
> +	cpu_opp_table: opp-table-cpu {
> +		compatible = "operating-points-v2-kryo-cpu";
> +		nvmem-cells = <&cpr_efuse_speedbin>;
> +		opp-shared;
> +
> +		opp-1017600000 {
> +			opp-hz = /bits/ 64 <1017600000>;
> +			required-opps = <&cpr_opp1>;
> +			opp-supported-hw = <0xf>;
> +			clock-latency-ns = <200000>;
> +		};
> +
> +		opp-1382400000 {
> +			opp-hz = /bits/ 64 <1382400000>;
> +			required-opps = <&cpr_opp2>;
> +			opp-supported-hw = <0xf>;
> +			clock-latency-ns = <200000>;
> +		};
> +
> +		opp-1651200000 {
> +			opp-hz = /bits/ 64 <1651200000>;
> +			required-opps = <&cpr_opp3>;
> +			opp-supported-hw = <0x1>;
> +			clock-latency-ns = <200000>;
> +		};
> +
> +		opp-1843200000 {
> +			opp-hz = /bits/ 64 <1843200000>;
> +			required-opps = <&cpr_opp4>;
> +			opp-supported-hw = <0x1>;
> +			clock-latency-ns = <200000>;
> +		};
> +
> +		opp-1920000000 {
> +			opp-hz = /bits/ 64 <1920000000>;
> +			required-opps = <&cpr_opp5>;
> +			opp-supported-hw = <0x1>;
> +			clock-latency-ns = <200000>;
> +		};
> +
> +		opp-2208000000 {
> +			opp-hz = /bits/ 64 <2208000000>;
> +			required-opps = <&cpr_opp6>;
> +			opp-supported-hw = <0x1>;
> +			clock-latency-ns = <200000>;
> +		};
> +	};
> +
>  	pmu {
>  		compatible = "arm,cortex-a53-pmu";
>  		interrupts = <GIC_PPI 7 (GIC_CPU_MASK_SIMPLE(4) | IRQ_TYPE_LEVEL_HIGH)>;
> @@ -902,6 +1006,40 @@ watchdog: watchdog@b017000 {
>  			timeout-sec = <30>;
>  		};
>  
> +		apc_cpr: power-controller@b018000 {
> +			compatible = "qcom,ipq8074-cpr4";
> +			reg = <0x0b018000 0x4000>;
> +			interrupts = <GIC_SPI 15 IRQ_TYPE_EDGE_RISING>;
> +			clocks = <&xo>;
> +			vdd-supply = <&s3>;
> +			#power-domain-cells = <1>;
> +			operating-points-v2 = <&cpr_opp_table>;
> +			nvmem-cells = <&cpr_efuse_ro_sel0>,
> +				      <&cpr_efuse_init_voltage0>,
> +				      <&cpr_efuse_quot0>,
> +				      <&cpr_efuse_ro_sel1>,
> +				      <&cpr_efuse_init_voltage1>,
> +				      <&cpr_efuse_quot1>,
> +				      <&cpr_efuse_quot1_offset>,
> +				      <&cpr_efuse_ro_sel2>,
> +				      <&cpr_efuse_init_voltage2>,
> +				      <&cpr_efuse_quot2>,
> +				      <&cpr_efuse_quot2_offset>,
> +				      <&cpr_efuse_ro_sel3>,
> +				      <&cpr_efuse_init_voltage3>,
> +				      <&cpr_efuse_quot3>,
> +				      <&cpr_efuse_quot3_offset>;
> +			nvmem-cell-names = "cpr0_ring_osc1", "cpr0_init_voltage1",
> +					   "cpr0_quotient1", "cpr0_ring_osc2",
> +					   "cpr0_init_voltage2", "cpr0_quotient2",
> +					   "cpr0_quotient_offset2", "cpr0_ring_osc3",
> +					   "cpr0_init_voltage3", "cpr0_quotient3",
> +					   "cpr0_quotient_offset3", "cpr0_ring_osc4",
> +					   "cpr0_init_voltage4", "cpr0_quotient4",
> +					   "cpr0_quotient_offset4";
> +			qcom,apm-ctrl = <&apcs_glb>;
> +		};
> +
>  		apcs_glb: mailbox@b111000 {
>  			compatible = "qcom,ipq8074-apcs-apps-global",
>  				     "qcom,ipq6018-apcs-apps-global";
> -- 
> 2.56.1
> 

-- 
With best wishes
Dmitry
