Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796730738;
	b=tkZthJaYnCx1t7vJwB/JmQ5CskGGLbeC21IDnaI1tlpk0kIkeKNx3UDtfz7Z0rfbeAvg
	 9ihYB/LPpp+Wi9YLFS8tLSeLzCRrfuiZz+VpjxK5UYDNVikl+kr6D4EZex2rBPTazylEf
	 V9hF//wZrZPekahX5WFXv/IRO2Xv03bn9VMAoATGWlPb99aoN2QSPDVtsIo2Y5XE1Vv+G
	 Sf7FW2vjer1BVVYm63b9Psr8Tis0PoBRWAjcRQiYAppWE7tLbOifepaqjXMODnCe2xKJQ
	 X1DYreAJGTJsxMuFm+pK0KE+7SaoWwLLu6CTRvgS9BLM9kWhDFiZ6OZXyiimADrdXqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796730738;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+b3a70pYglOBlvj07Ppng/BD5kqyWN7A9UlUaA40jG8=;
	b=Z+tCk0CKxHQdRSJsf/zNn6WjIDnqMeCs561C5DByNDG0Ki3+ooLJ4kmPS6t6G1j0e4kT
	 ASxZS0a0ofcur1de3cNk8kfTyqJ2jpxLdiy3JleOlrZnkriWj2pYECCKpJUEf6cpBltM0
	 xIDdRXQCw0FvffUOeTKFDHG1QxVsi3s9MkAv0qgf1qPFjTBJ7hugFMk7NVBmcwUtBTujq
	 sABtWDyF0ts9imaP3OYYTnfnh9NKpoNUbz+0uXgdBUW9tzFUhGp6fr8zdVAfQPkJMXnNl
	 tcMfFkaQw0kQqMH2Dc0AU6gRgZC2zrJQ2Yau5iZaa41f9dAe/axts8WTUbXzn8QrDLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LzAn8a3j;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S4w+BK9g;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FFF5606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 11:52:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FFF5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LzAn8a3j;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S4w+BK9g
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8BQMMq3327610
	for <linux-kernel@vger.kernel.org>; Tue, 8 Dec 2026 11:52:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+b3a70pYglOBlvj07Ppng/BD5kqyWN7A9UlUaA40jG8=; b=LzAn8a3jEG68oTCL
	S+4IjT6BntkAue+g0pFphvFxflPzzhv6C92ajKEnbT6ejWLfsor/c2xcN4gqXylx
	q6HHOvrxBLTl5jIrt3RBPlsFVrViQjhC7LWASjRp4EZaolc0LRpxaTBnjpxbZpq/
	tBba4i11STKYcNCCNtEGhOifAsWmYthSpq1jLxACUr4ycOlIc8YBDMP86wzlvokO
	2wkZzAfYuvQ1vBKDoezzytOQhWCI0fcm1J5h1ZvqjkK2KUTmpedZErI+VJWeoOw6
	l8Tanf6f9h7aA8FHS3tPAXSHpvOkO1NcgrgrwMM2CJx3PENgcv328lfSJTSOZ2e2
	0I6vTg==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee3n8rxp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 11:52:16 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b456fee3b2so4404078a91.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 03:52:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796730735; x=1797335535; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+b3a70pYglOBlvj07Ppng/BD5kqyWN7A9UlUaA40jG8=;
        b=S4w+BK9gRF+19VCMi8UN2r3hiFU2YcO5iXcO7iAPfzjU3M2L/gL2kG5Z2PfQJvpRAT
         tzZj4IBKEqHjA8GfnYgyoOgfdKijbUSabdtzcTksopDiP8cWAABEF7euHCJgqeovO/IR
         Wi9i1R5+Y5VdWepMyds8AyHGq6HKSYyC4axXzXxFhD0SRNnMCPJJMsx1m18SrTwduo2Y
         M1SS9q7kaxT//LXgPzfxx3d1ddsvA87qNy7beBkJFuHbL1e3TEBDE5AXDalOMa09/K+1
         pKtsBy3444X/cFH9HLU/GnP7KLIUFOuI/t7fJaxU2L43Hy6hlWtFbLta5EP7FPoW92Kb
         eObw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796730735; x=1797335535;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+b3a70pYglOBlvj07Ppng/BD5kqyWN7A9UlUaA40jG8=;
        b=PW6j0ASrUNaaqAa8smGabw5GgiCWqDQyWgI857dPFugw7R5fVWp+nAeAI2gP1T7fQW
         BtaDKzj9nLXiOcmytNihXlQi3QaGva/1WNc3xPt3lxSDJnHJy96/JwJGE4J+L2Pi8509
         CWpqKLT1M1X7+PTCLxedSL2f3t4AQaf0MJnrB7gpidZkS4E8QFIx+N4YAkIQPgQ1kO5M
         R+0TlbpjeJqS7bFC/YETEk2pcODpHtT4ReyG2ziAAtKCQnTWv+YNfKY/I8PjYPKQN7Qy
         Lj3SanAIBr3w/wYI4OruqaiG3F3f9h6oRuoZtKjaT1xzwowlxNnaGTZe4qfSuv5UA8OT
         uw5Q==
X-Forwarded-Encrypted: i=1; AL+hErFr6t8PVvcjMIsJ1fCyulQZa+xD7NWL0IQlM8J8yHu7Sg5SIb8BrMKD411eYx+B4STzkT1gP8QWLIJd1dw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEbt/bZgaEAYIiM1EakJoPPUOp/ZcnOlf4rz/P3P0iez6Lft/19
	A82y4NYKmJ5tH/xYfc6fFEvgo5zno1eZ5Rq3opph6IdEIyiQcput7XuTpHybEmQyfuiKyB/qgFD
	w0MxUnVqX6gvRrQ2Uhgc0e1CCMKWSypgLNY2DAJsl/s7bR1WeMZLCrFSdOG61WzDW67Y=
X-Gm-Gg: AZFdTZcdyLq+iebTTeGICUw+ZFJk7OQvpvFivjzysufmLAIakKbU0ZhrgamAqqf1d1C
	spv9lx8x7ZGuCexTGcchD7JfVHiBuHSUyDg1oLxHKP85SWGfZaQYL7Hk0Snk1ZX48Va6RN5IFWZ
	WBAR3NXft63A2KtIM0ApOmTbJPzeLPw2KAq1v/9fA8GWwbEZDbRZeaRimufaHs5Yc1slFsI3c7N
	MY7UKVI7Tqw2jXd785mN4xPzuv+r8DaivIE0tXT8SJqBCpn1acisqBKMlVJg7Es9/R+eD0I+hBO
	zNlL6Jr7yc0h1v/Az6WcGK6yO5C7s38tZzgKO9NSUpNVJlHOOX0FhLA76mwqRUwJ0ZqvwyDNenI
	s1HJd6HMowM1A8F0qf0zM3QaFhArPU1PEw8PJztU0WYQ8JhCGtVYq8CqUE2BMgfrZH7tERKnTB8
	Bq
X-Received: by 2002:a17:90b:5607:b0:3b5:728d:2d20 with SMTP id 98e67ed59e1d1-3b5e064d6c6mr11574563a91.50.1796730734920;
        Tue, 08 Dec 2026 03:52:14 -0800 (PST)
X-Received: by 2002:a17:90b:5607:b0:3b5:728d:2d20 with SMTP id 98e67ed59e1d1-3b5e064d6c6mr11574534a91.50.1796730734431;
        Tue, 08 Dec 2026 03:52:14 -0800 (PST)
Received: from [10.206.111.19] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bda8dfesm3909476a91.9.2026.12.08.03.52.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 03:52:14 -0800 (PST)
Message-ID: <23a31075-d436-4ee3-8733-9b32ff8644f8@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 17:22:09 +0530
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
Subject: Re: [PATCH v4 02/10] arm64: dts: qcom: x1e80100: Add CAMSS block
 definition
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Lloyd Hazlett <lloyd.hazlett@gmail.com>,
        Liviu Nicoara <lnicoara@thinkoid.org>
References: <20261208-hamoa_evk-v4-0-dd77cb623734@oss.qualcomm.com>
 <20261208-hamoa_evk-v4-2-dd77cb623734@oss.qualcomm.com>
Content-Language: en-US
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
In-Reply-To: <20261208-hamoa_evk-v4-2-dd77cb623734@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: X6ZHeSJu_fp2MxWYTn3vGMwME5yYjxA8
X-Authority-Analysis: v=2.4 cv=WZ+Z+EhX c=1 sm=1 tr=0 ts=6b17ef70 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=KKAkSRfTAAAA:8 a=pGLkceISAAAA:8 a=KOsBq0R2AAAA:8 a=EUspDBNiAAAA:8
 a=nLhauNp7qr2LbC_QPbUA:9 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22
 a=cvBusfyB2V15izCimMoJ:22 a=p7IlednmDx7li90OXeev:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA0MCBTYWx0ZWRfX7QjhZrKPqp53
 HKTGAoYiDjr/Wm320Dbb8aHxGMAkcbnaHwND94KHUT5b5pH0wbfPTQ98Bcxklwdl4EdkJYYAZq9
 2wY17RADfQt0UbfUTYpH0kiDM+kwKuI=
X-Proofpoint-GUID: X6ZHeSJu_fp2MxWYTn3vGMwME5yYjxA8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA0MCBTYWx0ZWRfX0SRl7tHOoBaW
 Rw+diPH9r8E2wYnAUr+zMMbqfm8Jz150yPVqI1xEURkcxxAMZkEZEFDHRc/05IEL2ngNgNVaJfA
 ubf0ozVSuu2UNAvpxmCeEMn3q7M5Kg2cOuBklYsm8/UAFOfI6hQvo+PcBc62TUtFd6tvpwIcmtc
 jzEMK6svrRa4acem20vujZ0t6BBOKOzXVZyx49fNPaJwWbql8EId/kT1ej6KpdQjqO/mHrqvuxK
 ozSYg4Q74xmwaGp8rsFXR8gbUwEe1vPz2X6fH5wmyF2mFYVCAVXwoYHchrIWA0UHXYmoWTiPqLr
 uWUXbvz968M655pMrDKEmbPSfmkAaNI4QAWoZrDufj/enFcxcxjrTslYBjibCQ95rrIQ4YRko04
 ZXlCLS44OTQKpjRIFCcM1TuPAJ3cW90fBIHGcWuzTuj77zool5Ubuzuj9Tg7BS0CxBoA7ThO8mO
 XRIZwMPYPRtkO7vSQpA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 lowpriorityscore=0 clxscore=1015 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080040



On 08-12-2026 15:53, Wenmeng Liu wrote:
> From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
> 
> Add dtsi to describe the x1e80100 CAMSS block
> 
> 4 x CSIPHY
> 3 x TPG
> 2 x CSID
> 2 x CSID Lite
> 2 x IFE
> 2 x IFE Lite
> 

Commit says 2 CSIDs, but DT describes CSID0-2. Should it say 3 CSIDs?

> Tested-by: Lloyd Hazlett <lloyd.hazlett@gmail.com>
> Tested-by: Liviu Nicoara <lnicoara@thinkoid.org> # Dell XPS 13 9345
> Signed-off-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
> [wenmeng: use RPMHPD_MX for csiphy4, which is in the MXA domain]
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
> ---
>  arch/arm64/boot/dts/qcom/hamoa.dtsi | 370 ++++++++++++++++++++++++++++++++++++
>  1 file changed, 370 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/hamoa.dtsi b/arch/arm64/boot/dts/qcom/hamoa.dtsi
> index bccc5781a76a5983c44a174d71e17d2ab848bbff..d941c1086c47b209dd87da1c16a61f0e676c2ea6 100644
> --- a/arch/arm64/boot/dts/qcom/hamoa.dtsi
> +++ b/arch/arm64/boot/dts/qcom/hamoa.dtsi
> @@ -668,6 +668,50 @@ smem_mem: smem@ffe00000 {
>  		};
>  	};
>  
> +	csiphy_mxc_opp_table: opp-table-mxc {
> +		compatible = "operating-points-v2";
> +
> +		opp-300000000 {
> +			opp-hz = /bits/ 64 <300000000>;
> +			required-opps = <&rpmhpd_opp_low_svs_d1>,
> +					<&rpmhpd_opp_low_svs_d1>;
> +		};
> +
> +		opp-400000000 {
> +			opp-hz = /bits/ 64 <400000000>;
> +			required-opps = <&rpmhpd_opp_low_svs>,
> +					<&rpmhpd_opp_low_svs>;
> +		};
> +
> +		opp-480000000 {
> +			opp-hz = /bits/ 64 <480000000>;
> +			required-opps = <&rpmhpd_opp_low_svs>,
> +					<&rpmhpd_opp_low_svs>;
> +		};
> +	};
> +
> +	csiphy_mxa_opp_table: opp-table-mxa {
> +		compatible = "operating-points-v2";
> +
> +		opp-300000000 {
> +			opp-hz = /bits/ 64 <300000000>;
> +			required-opps = <&rpmhpd_opp_low_svs_d1>,
> +					<&rpmhpd_opp_low_svs_d1>;
> +		};
> +
> +		opp-400000000 {
> +			opp-hz = /bits/ 64 <400000000>;
> +			required-opps = <&rpmhpd_opp_low_svs>,
> +					<&rpmhpd_opp_low_svs_d1>;
> +		};
> +
> +		opp-480000000 {
> +			opp-hz = /bits/ 64 <480000000>;
> +			required-opps = <&rpmhpd_opp_low_svs>,
> +					<&rpmhpd_opp_low_svs_d1>;
> +		};
> +	};
> +
>  	qup_opp_table_100mhz: opp-table-qup100mhz {
>  		compatible = "operating-points-v2";
>  
> @@ -5823,6 +5867,332 @@ cci1_i2c1: i2c-bus@1 {
>  			};
>  		};
>  
> +		camss: isp@acb7000 {
> +			compatible = "qcom,x1e80100-camss";
> +
> +			reg = <0 0x0acb7000 0 0x2000>,
> +			      <0 0x0acb9000 0 0x2000>,
> +			      <0 0x0acbb000 0 0x2000>,
> +			      <0 0x0acc6000 0 0x1000>,
> +			      <0 0x0acca000 0 0x1000>,
> +			      <0 0x0acb6000 0 0x1000>,
> +			      <0 0x0ace4000 0 0x2000>,
> +			      <0 0x0ace6000 0 0x2000>,
> +			      <0 0x0ace8000 0 0x2000>,
> +			      <0 0x0acec000 0 0x2000>,
> +			      <0 0x0acf6000 0 0x1000>,
> +			      <0 0x0acf7000 0 0x1000>,
> +			      <0 0x0acf8000 0 0x1000>,
> +			      <0 0x0ac62000 0 0xf000>,
> +			      <0 0x0ac71000 0 0xf000>,
> +			      <0 0x0acc7000 0 0x2000>,
> +			      <0 0x0accb000 0 0x2000>;
> +			reg-names = "csid0",
> +				    "csid1",
> +				    "csid2",
> +				    "csid_lite0",
> +				    "csid_lite1",
> +				    "csid_wrapper",
> +				    "csiphy0",
> +				    "csiphy1",
> +				    "csiphy2",
> +				    "csiphy4",
> +				    "csitpg0",
> +				    "csitpg1",
> +				    "csitpg2",
> +				    "vfe0",
> +				    "vfe1",
> +				    "vfe_lite0",
> +				    "vfe_lite1";

-- 
Regards,
Nihal Kumar Gupta

