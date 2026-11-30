Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796019932;
	b=TFyIRHjcj6zwptVB8XT0OkdNnZ6zHpYLQ/5sM5DU36OIOQ2RhRtg89BAh+b13RlIHu/2
	 eokgLa7g1k8et1UqL0ZwkTu4kDOUN1zIrtHrI9NCLsthmaWMzHiHTFLI39p6k7Xkt2cyJ
	 355eDLpbXLuOB0qu4BkNYAultpQZgoUo1VKwoFRmLFpKBrFVfYF2twcRUpZsEn9rxaMLy
	 G6xEucOOp5dZInxzBzWBXeqA6o4S2MuC1VGBAu/5/GABxWCSVpzzV4KG9sGmCKo2sh9XH
	 jEuhu4HJSSNR04Em9o4ICn/OtpcNFBr3yI3CIjtvmmkOLRXTyqOfL8ZZl4Gi3YHcdlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796019932;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=IhppyCvfH6OUAId/hBJGbFpesLVFPjcHp+IjobLO0IM=;
	b=Z0CPY52F7h0kcPWji+GOhr5IfdorCxaSo5RbpWdbkJkybp+BFCdizvN7lSk4DumyhQLU
	 O8VYMNa4jyHWpBHsnjHH3NTkmARQ2iAzlmGUeLSrg6MlofQPHWlyGaFmB20VAekG5rfvc
	 Jm6sSbcjgWYlp+N207dUFo+q6yxdqAjfvQCUt+ZGFs2lqoz+tsBMzA5PnRkbC53Y5Cnsh
	 eD3bvNJMTLkwbTfWXvmRcTGnlclJzfkEWQUsbhUffN/elkZ7ivXLCHeh073GVuGmv9t8D
	 V120aq+RTdMFqjdnfhcHTczBpdvb04/g8sT/251vlwxRmp1nptTOc5SkblHORH++Sbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YSM5XxPM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NASSMHhp;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB458606A32E
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 06:25:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB458606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YSM5XxPM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NASSMHhp
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GWQ9008283
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 06:25:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	IhppyCvfH6OUAId/hBJGbFpesLVFPjcHp+IjobLO0IM=; b=YSM5XxPMcsZqLTRQ
	tKW8z4/4qOA/UvVRzcumKUPoOKUP6WsIkMa3MO5ROTMAa6qFDqPIOpuNzoqymql+
	GB/N6keLUVMYYR8nsdB9cFMeuxIiriT262+S5R5m1Uf2uxovO/99OKVD+IuxPcn8
	ysNOxFUtnccZWutt44FlS3eu+dRioBxfxeleW82LUgyOdVOXKMxARR1PXdFMCB0P
	c2vv05FxSpjpNyLGYALUKaLEpJqrkj2cIq/1bLhDf1cFYrUgMwql6fGAw7MzjpUK
	NY39r26qLFcEXy36yJbIK70qaXHWz1VaoJFMEAuUm3qn8qU5mSnGMA/6HC4X9znF
	utBk8Q==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7r4jcth3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 06:25:31 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b421417c3cso8650279a91.0
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 22:25:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796019930; x=1796624730; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IhppyCvfH6OUAId/hBJGbFpesLVFPjcHp+IjobLO0IM=;
        b=NASSMHhptIay7WoEJLox7KU953IHHqP4uG6V3bBtK2BLDYOkDGtYElMNGs/uteI9di
         4PwbsW7lUB7tLBNvJKuD41YSBGjlcQgA6po2GCrs3V0/R6vpxy+1eCpyxRzo0kOKkN0M
         EXcu7sYIgPGDvena1i6nAdLjL9z5YFCWRIsoZeKWYf6i/886+iw1WrNTI9pi9EhVVEsD
         O4OAkuLRhJqrN6/+TR26+inM7Fq0I3b8LlEL8c4iMTDiwPNhQJLAZ6Askg4lo49k65Zh
         LdUP++UZaGbLEJivS87o9xUIw6y5+FWQALxrE/KKmdB4T6MAn8FE0yqNWIPr/zoHdzy8
         JOJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796019930; x=1796624730;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IhppyCvfH6OUAId/hBJGbFpesLVFPjcHp+IjobLO0IM=;
        b=krGWTCjy03SqfTbgcz0GP1c8qzB6B34qqKP1foZ1jqt9GhJAmQdiM/tXKreXnR8boj
         BTqCkgye1Rnx0AuK/tr6/tlSGID1T/6yKk5LPEUpMwQITCXMlyU6hrJBugI2g4IONsCf
         77SAATYvtp157bbzRt8eJBysWc3tgRAJJpCknsXLn/oBLILhABEFfxCkRFv9bj+/j1NZ
         QZUSSwCyuLE6uNP4A7uMJBplBgjWrEi4SJCEvfmsD6iF6Zl5qfsVhhdQkmPAjZRx0lzD
         Zsq/SdSaEyvTyfxhrDmoyr50LTAtCMDWPCDfguLcZK1owBIx4LoBdR8VeREmj4hbZPE4
         gWlQ==
X-Forwarded-Encrypted: i=1; AL+hErHOprPNQSMzHwqXaU5Irgg6iWPJR/2C0OHhKgij6pSohodJNuxWfFfsO2eJZ940BVOz8E/2OB5QA90Ey0o=@vger.kernel.org
X-Gm-Message-State: APuU4Z9/7mZXY0esVbs8R0NkYML7NhpBZe4UERpMH5mAsrK+RtND5DFg
	gwyNi3Sq9wwDicfanu5I9jZozzISFLrYrwWtHBgr6IIuOtHOyURnKKtfOKboVyGCQt9sBD3elB/
	4COiwjA1DFeUBWPkXFVqvWpYW9no2jZgvmGyqgdipDRy9OGSSd+hwCOBNqW4+cLZKf2s=
X-Gm-Gg: AZFdTZc3CyEb+97EDipXHczlMqtaqyBoDyFVOmRa+XPsFOsbapcJjbyPa6ukOvye0Fm
	6aXuqz4w+dQ7zuMO9FTeQeW2djZSwXKYxLQIRJp344pEhMbr9F14SI6on1wSon186pmwNjCV4uH
	r8KOOmsC4pT+MCTymjOn/kmVJ/2W/SNAbf9Vo78x3YxSSMjqsokf0vxwNYZOAump4QigsiE1DtT
	uGZQwj1jWB+GQKDqbZZgE9HVviy/zY1d7HQG1DpV1meSUEvFGjpzeRWDYHk/VN0puyTUHWxI+L2
	vsXTeWTgccEDXgiUj7cSZiTe7g4r4rTlZ3P2VsXeYOS/ndYZ7DY3zoP115PErB1XFM2qXPzDrTq
	sOiQitkCzdhb1GW+T98ThBTzFQ11x1T7zS5eOEuSmF10XaoVlCu/5ilodIAaWBaqH4UWtcrvmKK
	ntFavQbQ==
X-Received: by 2002:a17:90b:1802:b0:3b0:9f53:e8a8 with SMTP id 98e67ed59e1d1-3b41c959dfbmr31695954a91.52.1796019930412;
        Sun, 29 Nov 2026 22:25:30 -0800 (PST)
X-Received: by 2002:a17:90b:1802:b0:3b0:9f53:e8a8 with SMTP id 98e67ed59e1d1-3b41c959dfbmr31695936a91.52.1796019929943;
        Sun, 29 Nov 2026 22:25:29 -0800 (PST)
Received: from [10.217.216.47] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41ad0b2c4sm50803918a91.4.2026.11.29.22.25.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 22:25:29 -0800 (PST)
Message-ID: <363a8b32-6f11-4da4-9f67-c7f34599ba8a@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 11:55:23 +0530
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
Subject: Re: [PATCH 6/6] clk: qcom: rpmh: add RPMh clocks for Seca
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Taniya Das <taniya.das@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Tyler Baker <tyler.baker@oss.qualcomm.com>
References: <20261127-seca-clocks-v1-0-1781298e658b@oss.qualcomm.com>
 <20261127-seca-clocks-v1-6-1781298e658b@oss.qualcomm.com>
Content-Language: en-US
From: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
In-Reply-To: <20261127-seca-clocks-v1-6-1781298e658b@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: vv1bfCf7x9ZAbGDTgq7vzODI2aA3bqVF
X-Proofpoint-GUID: vv1bfCf7x9ZAbGDTgq7vzODI2aA3bqVF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAyNSBTYWx0ZWRfX38P82Lb89hC1
 dwMGcD5KZxW+hCBUFzuDE4V3PkLTJhMDlV+rwzlVq6Lt65zmD1eYztkG1u47KyKMxIuY3SOLNEy
 t2w92WCg+3vw6oW7m8xEMvtWhgTl1cCZ8jAwPbcI0KX2BYEd01QNl2lZ2+yrrZakqyeJJ3ttL4c
 RXfEBLx/Wko2EAfe+13m82k8H60i297F3bS2X7qUu4oLIenxyrmZRoohD5vAPGR5OTMXBNPNmBF
 ulqvtPh7bKPiTxLDshGxIUQqPFakTjz+Vb1/T5eA5dEvm4sEMrNA/d5kfxCKnDtr9QZH649+Iz6
 SxFHg0Fcx19fM9ch7dbJtxCrhRDt8hdwXhhRhp5sB5+F52kois7Cpt/WJtjnDgvCHPr2tVFmml6
 K1h1uZp4d0OYVGrLSuk5vFOmPw3Zctr6fZT48VSCVmA741bd71kqLisQokO9cnXpHkDZwIvuuRT
 XrBp9ksIT5C36Ec+37w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAyNSBTYWx0ZWRfXyG0edraE9CQh
 w76rOgX5+7ESNSWjQRGliBCJ3LQxh8w0tWBLv6OwMFND3jNgCO9VU946NS+cqtfN58vs+kGWpWg
 1/m5DkG6mDyypSmJnErn91mTaiE/FMs=
X-Authority-Analysis: v=2.4 cv=Mdr5KJ/f c=1 sm=1 tr=0 ts=6b0d16db cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=XUxELRk0mu9mbzZc008A:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 adultscore=0 malwarescore=0 clxscore=1015
 priorityscore=1501 lowpriorityscore=0 spamscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300025



On 11/27/2026 5:11 PM, Bartosz Golaszewski wrote:
> Add the RPMh clocks present on the Qualcomm Seca SoC.
> 
> Co-developed-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
> Signed-off-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> ---
>  drivers/clk/qcom/clk-rpmh.c | 16 ++++++++++++++++
>  1 file changed, 16 insertions(+)
> 
> diff --git a/drivers/clk/qcom/clk-rpmh.c b/drivers/clk/qcom/clk-rpmh.c
> index 68640e5904a6484a37d48124f9d253d15c9602e7..178f39ca3aef8bfffcde2b7065884d1408eb24e1 100644
> --- a/drivers/clk/qcom/clk-rpmh.c
> +++ b/drivers/clk/qcom/clk-rpmh.c
> @@ -994,6 +994,21 @@ static const struct clk_rpmh_desc clk_rpmh_nord = {
>  	.num_clks = ARRAY_SIZE(nord_rpmh_clocks),
>  };
>  
> +static struct clk_hw *seca_rpmh_clocks[] = {
> +	[RPMH_CXO_CLK]		= &clk_rpmh_bi_tcxo_div1.hw,
> +	[RPMH_CXO_CLK_A]	= &clk_rpmh_bi_tcxo_div1_ao.hw,
> +	[RPMH_LN_BB_CLK2]	= &clk_rpmh_ln_bb_clk2_a1.hw,
> +	[RPMH_LN_BB_CLK2_A]	= &clk_rpmh_ln_bb_clk2_a1_ao.hw,
> +	[RPMH_LN_BB_CLK3]	= &clk_rpmh_ln_bb_clk3_a1.hw,
> +	[RPMH_LN_BB_CLK3_A]	= &clk_rpmh_ln_bb_clk3_a1_ao.hw,
> +	[RPMH_IPA_CLK]		= &clk_rpmh_ipa.hw,
> +};
> +
> +static const struct clk_rpmh_desc clk_rpmh_seca = {
> +	.clks = seca_rpmh_clocks,
> +	.num_clks = ARRAY_SIZE(seca_rpmh_clocks),
> +};
> +

I see the clocks list is same as nord, so can we please use nord as the fallback
compatible for seca, similar to how maili reuses the hawi clocks and this change
can be dropped.

Thanks,
Jagadeesh

>  static struct clk_hw *hawi_rpmh_clocks[] = {
>  	[RPMH_CXO_CLK]		= &clk_rpmh_bi_tcxo_div2.hw,
>  	[RPMH_CXO_CLK_A]	= &clk_rpmh_bi_tcxo_div2_ao.hw,
> @@ -1155,6 +1170,7 @@ static const struct of_device_id clk_rpmh_match_table[] = {
>  	{ .compatible = "qcom,sdx55-rpmh-clk",  .data = &clk_rpmh_sdx55},
>  	{ .compatible = "qcom,sdx65-rpmh-clk",  .data = &clk_rpmh_sdx65},
>  	{ .compatible = "qcom,sdx75-rpmh-clk",  .data = &clk_rpmh_sdx75},
> +	{ .compatible = "qcom,seca-rpmh-clk", .data = &clk_rpmh_seca},
>  	{ .compatible = "qcom,sm4450-rpmh-clk", .data = &clk_rpmh_sm4450},
>  	{ .compatible = "qcom,sm6350-rpmh-clk", .data = &clk_rpmh_sm6350},
>  	{ .compatible = "qcom,sm7250-rpmh-clk", .data = &clk_rpmh_sm7250},
> 

