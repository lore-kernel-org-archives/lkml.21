Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797581374;
	b=yhntwpmSaxgL24ThFAOrCdxnZIPH2SQbhF1fEun5YISIp5SLNwN5gTmjli4aFANJPoX8
	 nGbzGUuO683W7hxotUBDS7qT+gfXww1ETQSlpuZTMzBVnkkDKkmkDVV/3K4+FgzYR0RxR
	 +kUOxDTZmeS35CFStVoj/jd1C/fAv6OrMz9ktjxkiIywOpbY8kiEAmcs+iGhNiGG3UByO
	 SjnmB5phAOAReZQxRNp9C1JM1Y1X8umwmf/q9CIUQrypMSKy/4JXJBhERLtKC70pJyU4g
	 DnVxsAsFmq2H4mwPDrq9m2P6cRmKHvyjC9rIWoQH9Y5ngPKkf/Hf2kXfUUp2AG19jqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797581374;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=J3EkfCgQYEfXWEn9bbN6Ms7qRkW3I4luLCUjHve9OxY=;
	b=Z4AaWWKHDgVqi6GRkNc01P3ObnH3/RqNeUF/j3ewD/4kJjXjphik23uzd+womigA+e27
	 8bauH/+eJ+ozd+NX0fxEmnmetrqi9PfJHmhr0DiSi4adbWMnDs8KTo5mgJ0Uu37BYLkVl
	 cITSKxi3pgJp2At0gXuUhzbkGOSxbuo/U78BXbZtzTTqht8slCqMf5RcaTwQVruZdAmlo
	 g1IoexTRxotYKKIGhUgqRXgzvOxoymIshk+M7oCQeWgNkYYufmTzQtME6DyDJX30ToNHe
	 mRHGkSQlNNcQt3mRbPGMbUsu8I6P++DOi/lJYEH9lrahzNLwRnEg0nQZ8PSw46PU5Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="b7YVr/na";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=amT8Ts+8;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD8A3606A334
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:09:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD8A3606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b7YVr/na;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=amT8Ts+8
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q8kN2015403
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:09:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=J3EkfCgQYEfXWEn9bbN6Ms7q
	RkW3I4luLCUjHve9OxY=; b=b7YVr/naW19p98S+Dc624rY7Kpp13EgglCxHOtQW
	ac6ZuiO5x3z1Iclnm0S+bvGeEiSXa+SzausvfBONduN6ojyQA0sY5J1GC1QItbNR
	Xj0noH6sCmJvGTcawTNou1pUlioHXQlsvvTtK0MSdk6r3iC4yhOPoW+XAnrXdDxc
	SmTpBFrtWagK+0pHipnWfFh2b5X4fGb5RUqsoH1T/FXVYQF7307Iy7FXXp8NHb04
	640rDxwzicZOnoO5HKAlhmyf49PO2zs1aXpOXNd5Jj0w22GV+dfD9SUwGmgu/YFK
	G55ZTxuX6dg+O3nhLR+PyQdOgScLO1mdbeyfRhPBONHYHw==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7aamxc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:09:31 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38a3b2cd6aaso4460512eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 00:09:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797581371; x=1798186171; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=J3EkfCgQYEfXWEn9bbN6Ms7qRkW3I4luLCUjHve9OxY=;
        b=amT8Ts+87qdLzs/j0/2erQ7hDqh12FjA+1U3pYoVcbe18k57S3CtyPAYJMfm0WAXE/
         VHR6AHnwnFgSohgJdnt2j/S4N28vISVgpS5lbr7Tu+3MQGe08K6HweLFCLFPpR6YE8ET
         lPSUmfs1qg2S1uUZKfjhwGJ7JUE710pcOg59WxeqqyTxpFNcIkPfPu8Lur6+KCUhvdD5
         8weRhld8BCZ3mqU0NN7bxADO+qlkoxrBnPG5TZhi2x/g+rYAEihaGHv6GaDtNoGvWTyy
         S89W/de3f/wUVaMTWS9HjNw18hkYOn5iRXFGa2adAbjQ/UbW655BDlbE2/sbdVQRUbuw
         4u1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797581371; x=1798186171;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J3EkfCgQYEfXWEn9bbN6Ms7qRkW3I4luLCUjHve9OxY=;
        b=rEZ4IR8h+q5YadJ4VB0CdHMDf4fcnhoNxo8KfhG4x+qdANwYr1oyCY8H5PjclQrRSD
         v54LrTVLPJwyIPZ2eslic0XDhBeuJwol/OJIou51CbBrlhGcps9AAnEiZ22BuBlAsUob
         9pKU7qdOHWJ7sIson9iKtuDXvR5dvlg3hYBIdODEA3gp2blgQuGHuxEe9xmed1LZ910G
         BGjlF5F0PlMyGSxm6w5HFUsKF8bbrjLoXpCleF/cH7hbLhmGCtNMVepHBhmPdEi+YdOh
         SQWERyGB4bcmHx7DwaEJXb4sRx6znPXJ0faf1LdVQyHp+VZMJu0LrAKOO4F+BW6PIUhW
         Mwwg==
X-Forwarded-Encrypted: i=1; AL+hErEgiW2ObtytNVxUEZvlYZKqZEcVWKPuUudiQNdfXCz+gSv6TJibvQSSfipT9ZOEw+TQ0h86dxzOJEAk0fw=@vger.kernel.org
X-Gm-Message-State: AB4q+uH1UJ2RD5o3kDhx3RVSn5CQkzLPE88EqEpnXlviXXo0SlDLBfme
	fM2PK/L2Dnww+io1gmaUAk35mhz4HHmd7VQRV4/2boIbATMRJNoXJy9Lon3IFsYYgI5lZzwVVCj
	aiqcmeiT/72xFjuojPIRpFpjHke076qej2KREYxAcGFMjkYjpLa1buTiBvxlNULL97P4=
X-Gm-Gg: AZFdTZcr53e5LwENqdc696jTBic5R4FWs/OUm0qkWBSUO13Vw6cRaMd3e0+iji650zO
	pDmDoPGzRPqFToL/NNoYD+jH5UP8KNpyAn/0B1wQxoYGwbqq2AHdBpjg6oQhwan6S+HXeTL5OnF
	e+NCljRyzdz7xF5IisVvd8UmkgqDAY2sE5mBuz09/OdmFSVW12N4gfXHCYSzBcyNsDRyrRIu4oo
	e+n5tuSzztAbEIqd1m9gsEKEbfYnyLpG96retpEk1FO+JKx+XvcoMJnu0NsTrUt2F0hiLnph3i9
	9dwtnzwDiJR54o7XmGy0dRhphebxGA/WsCj+rw5NB9I3/aGowD2uzZSh4mVI58ePN6vRD7sAYFt
	pMM1XSoCJHtQ50QmhvCgRJLquUUPdv3wEmVG+1PEbZjA6KqmxPIaD8316st+hjbLg+lFMUW8KdD
	KWq2CaAKhV6EdoWAoA834LSeL6+w==
X-Received: by 2002:a05:7300:cb14:b0:386:688:7f25 with SMTP id 5a478bee46e88-38a725ea862mr7098664eec.18.1797581370467;
        Fri, 18 Dec 2026 00:09:30 -0800 (PST)
X-Received: by 2002:a05:7300:cb14:b0:386:688:7f25 with SMTP id 5a478bee46e88-38a725ea862mr7098601eec.18.1797581369630;
        Fri, 18 Dec 2026 00:09:29 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a58a6dfcesm20478038eec.18.2026.12.18.00.09.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:09:29 -0800 (PST)
Date: Fri, 18 Dec 2026 16:09:23 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Jie Gan <jie.gan@oss.qualcomm.com>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: Re: [PATCH v7 2/2] arm64: dts: qcom: nord: add CoreSight debug nodes
Message-ID: <ayTqM_SnHGGYUEXX@QCOM-aGQu4IUr3Y>
References: <20261211041204.948381-1-shengchao.guo@oss.qualcomm.com>
 <20261211041204.948381-3-shengchao.guo@oss.qualcomm.com>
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
In-Reply-To: <20261211041204.948381-3-shengchao.guo@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=feo4WEQF c=1 sm=1 tr=0 ts=6b24ea3b cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=ddVm0dDPKpXkE993MjIA:9 a=CjuIK1q_8ugA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzMiBTYWx0ZWRfX1bDfCjm6vFNf
 jR4yHBxOm+BVBe0B/E3NjFoFVFPTouDA2CrgOYA4fwf2zNl8Zr/3QslwwsUV80Pgt1fayXNFNG1
 hmM8a5Hvgy5QLvIOLLvL18dXJxKCPt0=
X-Proofpoint-GUID: G2R5M5F_FCBsRtNJJd6qQFdft_MZDBpV
X-Proofpoint-ORIG-GUID: G2R5M5F_FCBsRtNJJd6qQFdft_MZDBpV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzMiBTYWx0ZWRfXwAV3PX+quDvE
 MsfPeX/YPtY5+19AcQUVlF/cRo2QJgLuV8XpJzvZVDlf4O80lKo0FSfwhC8IwknPOZ2wNuNgzJ0
 3eeP1NPQHtkfUtH/fxasaoUdUGW/ngtB9NFJpHy4vc/glXeew1IbOD1Pa54kIrY7GP9lVmwPycC
 wpS1gZLhIafOdTQUTI879PYWGSD+bQePIn/cxrc6HHue5ptZ8vxJgqNUjh73ZQxF23XEgSqhoxa
 n6WNTcYjJpeWSEyzwpJifUgp5tiKpH+HxwffDc6Do4RJMvqPvUFRvVHUEQpAjIM53ZhdYddMbon
 /coDLLDY8DI7H5X4+9xbz+I4NryU2uibPmkFANkVXTdWwQCq34OAmdAqQ1R7T9S2MYCp+WXdrfH
 WyIsjDt5sCfxLHUKVScODwY4/VnTbexI5a0paNciiWtveXy4gQZrDI98hJe+qlhHVMAT6Reg5s4
 IcVOQgdLf0weL7s+06g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 spamscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180032

On Fri, Dec 11, 2026 at 12:12:02PM +0800, Shawn Guo wrote:
> From: Jie Gan <jie.gan@oss.qualcomm.com>
> 
> Add the CoreSight trace topology for the Qualcomm Nord SoC: CTCU, STM,
> TPDM/TPDA sources and aggregators, funnels, replicators, TMC ETR/ETF
> sinks, TNoC/ITNoC nodes and per-subsystem CTIs. This wires up trace
> sources for SOCCP, BCV/IMH/DPM, GCC, QM, DL_NOC, the CDSP NSP0-3
> clusters, DLMM, EVA, MDSS0/1, LPASS and the AOSS SWAO priority TPDMs,
> plus the DDR0-3 channel and LLCC TPDMs, all funneled through the
> tn_ag aggregator into the main CoreSight funnel and out to the AOSS
> sink.
> 
> Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
> Acked-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> ---
>  arch/arm64/boot/dts/qcom/nord.dtsi | 3077 ++++++++++++++++++++++++++++
>  1 file changed, 3077 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/nord.dtsi b/arch/arm64/boot/dts/qcom/nord.dtsi
> index ed6ef7bdc496..8ea5196d35ad 100644
> --- a/arch/arm64/boot/dts/qcom/nord.dtsi
> +++ b/arch/arm64/boot/dts/qcom/nord.dtsi

[...]

> +	tpdm-nsp2-cdsp-llm {
> +		compatible = "qcom,coresight-static-tpdm";
> +		label = "tpdm_nsp2_cdsp_llm";
> +
> +		qcom,cmb-element-bits = <32>;
> +
> +		out-ports {
> +			port {
> +				nsp2_tpdm0_out: endpoint {
> +					remote-endpoint = <&nsp2_tpda_in0>;
> +				};
> +			};
> +		};
> +	};
> +
> +	tpdm-nsp2-cdsp-llm2 {
> +		compatible = "qcom,coresight-static-tpdm";
> +		label = "tpdm_nsp2_cdsp_llm2";
> +
> +		qcom,cmb-element-bits = <32>;
> +
> +		out-ports {
> +			port {
> +				nsp2_tpdm1_out: endpoint {
> +					remote-endpoint = <&nsp2_tpda_in1>;
> +				};
> +			};
> +		};
> +	};
> +
> +	tpdm-nsp3-cdsp-llm {
> +		compatible = "qcom,coresight-static-tpdm";
> +		label = "tpdm_nsp3_cdsp_llm";
> +
> +		qcom,cmb-element-bits = <32>;
> +
> +		out-ports {
> +			port {
> +				nsp3_tpdm0_out: endpoint {
> +					remote-endpoint = <&nsp3_tpda_in0>;
> +				};
> +			};
> +		};
> +	};
> +
> +	tpdm-nsp3-cdsp-llm2 {
> +		compatible = "qcom,coresight-static-tpdm";
> +		label = "tpdm_nsp3_cdsp_llm2";
> +
> +		qcom,cmb-element-bits = <32>;
> +
> +		out-ports {
> +			port {
> +				nsp3_tpdm1_out: endpoint {
> +					remote-endpoint = <&nsp3_tpda_in1>;
> +				};
> +			};
> +		};
> +	};

I would like to add labels for these nsp2/2 tpdm nodes, so that they can
be disabled for SKU-AD with label referencing. Will send v8 for that.

Shawn
