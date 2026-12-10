Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796874067;
	b=q6VuSzhAxQtBV/fB8QR4/eu8nzkrHR9arvsHorNKpUd55Rq6hn7XeXPhbXmHfOeFhABQ
	 k1sHx1PvP7o/Tnx8fuUyFGnIpzyPZqOF7VgnmPJeyMEHeSy/nFnS5c5aAG9TdR6rBOkNK
	 eHc6P4RKViNeGmI+cUxU/5QvN2Xybz/v1rDmMZFwrnas+UD18U5rHm2yTVwC3yx9qj7yE
	 qFUOfPNGvNJUPiIBjUv4ZSCn+u9jIbOmOTfWixcEHtLaIdXgGPiwdblTQM24XfSrIRR2J
	 6XB2alnFN2bFEGicLs0UFf4wnUR7zUYfTtjx/etRAuhLZa3aU2sM4TPVmJQQhEVkcSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796874067;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=/bnxFxClnh/CUrAzIrDDOxjjm7By1Xos/csj1DtUo0M=;
	b=I5GRwL6X7Uv7aVSkApRFLkQKmMcrNlR0K4RdlT+BTvaduy7qdSHXVkwy5s8EKJcd+Mb3
	 JfOHEO29Sw3hyDc7AdRmsIuSyD6L2Yq1RZtKarwjLfXt4Jg70LgcpStohzXErT+XUSjZL
	 M3h1u4t1d8h2V3k72cwswW5roHyvZHuutlNBujtQWgzFp59eCvmQDu0NlWi/1JnDm89Pf
	 VF2wmxI53StWxukTxtueWAzJ04kE/xRX8RUDhBxPWVJ4YxrwiZJRocDmXAbmPQIAKwut5
	 hcE7q305BUsAX3p+WuqIwI6mj5Ilqy5uyfRWWSDwfkWSgdSyRv47nTB7xBPwOQ+8R9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dkX9axRK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Vit3ZxO7;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF364606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:41:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF364606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dkX9axRK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Vit3ZxO7
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA02ICa3135497
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:41:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=/bnxFxClnh/CUrAzIrDDOxjj
	m7By1Xos/csj1DtUo0M=; b=dkX9axRKxmfiyK3zjSNvbQBC64EWd4TYVWCKeYql
	lSpWXmGb4ldY5X46r+5/9K5rszvhjJHLLoRtD17+V2b2tIH/f7RJZ7bY/oOopMz1
	mbJGdyJhhIB8RgiyS6JPKthD8+20Dh3ukRHMqPw9lFmPw67UngIxG2RdEEUQeDqp
	GfWvjHYaaIvte3E32LaAvvXl7mGh3EY+kX8f5qXnG0G6PfQlKhXboE8xUe0ooJ88
	8xk/Bw8GMpTpkbK1NOuQljp8+Xwa+4iiS/tTC4A+5ztrVPHkZYd7Zls73pvCLSuO
	mIRS6lM9c2Yp6f1aMkY4v0MLtpAKOKExHcqyIpOtnYe70A==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfb5228p4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:41:05 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b56c696405so2048953c88.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 19:41:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796874064; x=1797478864; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/bnxFxClnh/CUrAzIrDDOxjjm7By1Xos/csj1DtUo0M=;
        b=Vit3ZxO7b9fcd+dSUI+FZ/rOt3WLmwLB+PZCu8EPixtL5ub7na635WZJvTzhs4/efH
         im0GBMjZPu9FkGLYVfjLYKzyO2zlkxnUReGaecKOm9isL6aUZduyHos0A0AJvgHkdZHg
         JDkznZGw1JHDogIM0o3S+ArX2z0r+pZo7xZVoFyMpJJ17DsAVHWedHHjA00mPqxtkTk9
         JH+cfgvr+PegiSemW+CzzHdI5O1bC+Ueh7sk/Ct8ukZIxi872AD9tfh/ff5rQVesjw5x
         ctRsOXd3ojFRrfe+ZBvu5aoJKWkvL34Ybz8ogiGtwi9DQicglVGrW1b7ivah6mK9Uscc
         dkVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796874064; x=1797478864;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/bnxFxClnh/CUrAzIrDDOxjjm7By1Xos/csj1DtUo0M=;
        b=ZcC7iW7ZNHno6vPqGSSCFjFxxYbq4BPtVd/a3ot5eZPG1IbjqH5EWCah7FKYkCLklw
         MGfUcCubYEJdkOf9iXMMEwUdqZ+W4xp5Jy9HKkvhZ2DoFDbNmxVRalkS7tkGaScMcVIC
         cz1LNjob0X2ZuJRwhiKzImwdSPDKn+9yZfvV6wkdGTOI1bkUVKyVo8s51amOWq9WDtIE
         NVSAkgv+m8XkAUfMjJVeCxjN/i0EYJ8qROfXP/T7HHjl5TGRsa9jrL+c9mNtLwDSf6sI
         ileheFHcLMlbk4MEb3Dk8q8LeHuJldB8QowLg9ObWDdvpAfIUabpKqHpuw7VA210JU3O
         gmvA==
X-Forwarded-Encrypted: i=1; AL+hErG3oEFe7im3fAK/ddcJox1g5qGM77kmhWUPTWuC7qzPH43y1zGuTBtqMp5mRkgil2ES3PBsGCemS5rKaUs=@vger.kernel.org
X-Gm-Message-State: APuU4Z9UiS3vex5mX74zJjSNojJV/Xqacmd1LaFhTHD+zkkZA5Ubw2gm
	ogvAfmF16x0je3whtc+CgVZhCyuaUdbp1kk4HeD3HZv9hHEPLB29ExF0LITAbEgHhbKlhuaHZWM
	Pjd4IkS4BwaHMyp+Fru5z6i1varsIzL+3EnsiUTNT4YukFOJomQCjW6+1x54jJ/VTpbg=
X-Gm-Gg: AZFdTZfOye/zBSd9+Lr0LrVobcCpQ2DeppWQkd2FUHp73fzFY2YXY6dr43ym8myacSO
	wpwR2Kb8l6PLCip+CVrfQ45j37GP83E8wv1R0WK0csPKhBHIr45HKGygHbA3K+YLGD37Br/1LKT
	01s363Xl7oJnV4lGjmEfbXW8JAj+EMEkdk+URojV9VNmKSp6lPOQ+Qxls6oCKfhgCcVpwqQFZFz
	oBHKBz8GE4OM+uanjjQTlaq0ZekbPptRH0b8GtFwQp+OKBJD1pjf4E3GacnFRoNSouM8bZ6LfNp
	WpRAJb3i1k7PGfQIwQD29k7wv5hZ9H3qHQyvxKKzwB7ag9s0v/Oix9cQYNJCY3LdjPp1X4zKUF/
	Os1l71obHjt7clIt1J8w6HposKtMO7+QqhWXwviQghdhbWneAG46lWJSryrxhhNqvFk1ICQjcqj
	cgT0CQfXhOERrcq/s=
X-Received: by 2002:a05:701b:450b:20b0:1b2:6d5b:36bc with SMTP id a92af1059eb24-1b5fe8a35fcmr4051077c88.23.1796874064498;
        Wed, 09 Dec 2026 19:41:04 -0800 (PST)
X-Received: by 2002:a05:701b:450b:20b0:1b2:6d5b:36bc with SMTP id a92af1059eb24-1b5fe8a35fcmr4051063c88.23.1796874063944;
        Wed, 09 Dec 2026 19:41:03 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe6b4e7bsm13208697c88.15.2026.12.09.19.41.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 19:41:03 -0800 (PST)
Date: Thu, 10 Dec 2026 11:40:58 +0800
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
Subject: Re: [PATCH v5 2/2] arm64: dts: qcom: nord: add CoreSight debug nodes
Message-ID: <axofSgnSTep5X9gq@QCOM-aGQu4IUr3Y>
References: <20261209084023.534529-1-shengchao.guo@oss.qualcomm.com>
 <20261209084023.534529-3-shengchao.guo@oss.qualcomm.com>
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
In-Reply-To: <20261209084023.534529-3-shengchao.guo@oss.qualcomm.com>
X-Proofpoint-GUID: 355mMsDALafeLrYX_Dc9eWondkj5XTwq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAxNCBTYWx0ZWRfX52H2ZeqffF9X
 n/TNfY1jRrUazrUGS7rq2zRFM9Zl4STay/qz91NwPj69BLNR5PTvcznsz86DMJ9qUFdJ+iZfX/+
 NSiQU+Eou0sLFtVov8Mg4St9F+mN5eVW1504ycIS9BSR3Mcu86enP+4187SdycKSSSLoabhaDYz
 tUc01FdJswgfNPAeVkpVX3zKLsOtQfMKPgz/wUFpEQiPz6bg25zRCWJQt4KGxBfpvviU/9lCQ9H
 ctF9makI771HB0KXLUh4BfgLU7S1D5/u6RIAnmBY7wexV2JSFd0pcNGUWRq1VAP4QGjPVbG+ZKi
 yIN3xOPs8sHNpa5Q4h/siMYfolWYfocV/hwwx12LVNIZRG+12WwvkMXfN+CRlLrovQilvt/P4ko
 Lnl1cELW6hZcveVEiQqfJ73f8cJuXuqoTt6NOhAnj7eSV1l0y00h5CzOa10RlcyvyS/JsyH8dvP
 Xu4mlUOG97BmGgx85iQ==
X-Proofpoint-ORIG-GUID: 355mMsDALafeLrYX_Dc9eWondkj5XTwq
X-Authority-Analysis: v=2.4 cv=GZSCDgXL c=1 sm=1 tr=0 ts=6b1a1f51 cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=ddVm0dDPKpXkE993MjIA:9 a=CjuIK1q_8ugA:10
 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAxNCBTYWx0ZWRfXywcP+O6VYhkK
 IWGg8otvUGPoI5VBQDUaX65e6FQlU5QoCMinjVe5do9+Gh+9IQI+6jecmfqjcugCqfABVncxpO+
 xz25hzMCwbQEgl8XumvAfYyk3/h2JfQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 malwarescore=0 spamscore=0
 clxscore=1015 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100014

On Wed, Dec 09, 2026 at 04:40:15PM +0800, Shawn Guo wrote:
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
>  arch/arm64/boot/dts/qcom/nord.dtsi | 3081 ++++++++++++++++++++++++++++
>  1 file changed, 3081 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/nord.dtsi b/arch/arm64/boot/dts/qcom/nord.dtsi
> index ed6ef7bdc496..741600188981 100644
> --- a/arch/arm64/boot/dts/qcom/nord.dtsi
> +++ b/arch/arm64/boot/dts/qcom/nord.dtsi

[...]

> +		itnoc@12000000 {
> +			compatible = "qcom,coresight-itnoc";
> +			reg = <0x0 0x12000000 0x0 0x2e80>;
> +
> +			clocks = <&aoss_qmp>;
> +			clock-names = "apb";
> +
> +			in-ports {
> +				#address-cells = <1>;
> +				#size-cells = <0>;
> +
> +				port@7 {
> +					reg = <7>;
> +
> +					ddr0_tn_in7: endpoint {
> +						remote-endpoint = <&ddr0_tpdm0_out>;
> +					};
> +				};
> +
> +				port@8 {
> +					reg = <8>;
> +
> +					ddr0_tn_in8: endpoint {
> +						remote-endpoint = <&ddr0_tpdm1_out>;
> +					};
> +				};
> +
> +				port@9 {
> +					reg = <9>;
> +
> +					ddr0_tn_in9: endpoint {
> +						remote-endpoint = <&ddr0_tpdm2_out>;
> +					};
> +				};
> +
> +				port@a {
> +					reg = <0xa>;
> +
> +					ddr0_tn_in10: endpoint {
> +						remote-endpoint = <&ddr0_tpdm3_out>;
> +					};
> +				};
> +
> +				port@b {
> +					reg = <0xb>;
> +
> +					ddr0_tn_in11: endpoint {
> +						remote-endpoint = <&ddr0_tpdm4_out>;
> +					};
> +				};
> +
> +				port@f {
> +					reg = <0xf>;
> +
> +					ddr0_tn_in15: endpoint {
> +						remote-endpoint = <&ddr0_tpdm8_out>;
> +					};
> +				};
> +
> +				port@10 {
> +					reg = <0x10>;
> +
> +					ddr0_tn_in16: endpoint {
> +						remote-endpoint = <&ddr0_tpdm9_out>;
> +					};
> +				};
> +

Spurious newline. I will resend.

Shawn

> +			};
> +
> +			out-ports {
> +				port {
> +					ddr0_tn_out: endpoint {
> +						remote-endpoint = <&tn_ag_in10>;
> +					};
> +				};
> +			};
> +		};
