Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797334861;
	b=Oww2fUyBen2dn0LaMZ1Z+WxHs6kMQezeoIDPcyHz2ptYY6qCCWL5B2Uz9tiLLZIR+76v
	 28lvSgNF8f5UXuRZsz7TbcaNxBPl+P9igya0TE7/MkMOk1Doph8JYiv+WK4gZdEO61QqR
	 TkM6MSxsVxAWF9vbw1nMpfailIkZwrRosHsCKOHVeERkRaXlyUvtzh8l/pDrXZrcPHfRu
	 SrZobAqnBYl8pQEQtcPtHfLWBaAmkg7XE5qdvLcmDxln3HX/XNS45yzm1pyLJTTMRqmQM
	 pbeiI46IiYsyMlDdrgSyqm3ZD1mEpapKO2WQ+j7kVzANnXEd9iX3HnHl4/qc3akksSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797334861;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zzFJthXX5ZcOLRFEiTrKB586cm+vQMxlONzmlEsK1Ro=;
	b=MuL3in8JdYRXRhoDFHXvLFkA6CKS1zsaLbua0voov8YdGrJ+dkTe692EOpEx/Uz7xO6/
	 DWiqjpG3SCFYUZWAxFmS/Ye3oIht5iUK/5oPICCIGsTiHyA+MBxyriycVhY7cXoOuKJWc
	 WdQOUG7eXSUDt9pdgJ7YDx825pZSgdlvj1GwoODWW4++IxhWR3+f6LMleUMmidPW8uc5A
	 8I/sjV0a+Gw/YZ8Uuz858saOt/Vurefy+yApXtj7iKk4CeE5jkeh/pOWX4QiLaX470OWU
	 in+dsiPVYuTaLzARJkC+KptYoVZIp/lpjYnoB6CHgws4/svi89Hov18kb9KFpBSwmKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QH5nFHDu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FXfsA6u4;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8F8A606A322
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:41:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8F8A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QH5nFHDu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FXfsA6u4
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF9r3W41465469
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:41:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=zzFJthXX5ZcOLRFEiTrKB586
	cm+vQMxlONzmlEsK1Ro=; b=QH5nFHDuGNI8R2XU7ZAWKh3X+xe5iMcVuLwxybHa
	BvQqIYnZZdJBRTcF8T+GYTMJdFec9Z0rlg+juTLb2ApvYAN8Nc6a3AxevIx7omYD
	aD0szrr7Sjkps3sRYGYXnhTlrZQfXjww4K1Kg3rRQq9aROGrbqfVkLun+MGQ40M4
	lKOuvUfqHBz7GlG98MLThs4zSLmJjqZmLZOQQdJzMtW3bsEzgDrODrgn+DCVFUDx
	Rh9y1nuWjLWa+SwegtSi2ETYodWa6Gm3Hou02Pq4oDoYKHSGq9Khm1YMTbFE9VgZ
	nExK361vhTITRBcSu1yEGsQlh5c+6HSY5CDtOhLo9SUBQw==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy41p85-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:41:00 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-5363763b556so10111361cf.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 03:40:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797334859; x=1797939659; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zzFJthXX5ZcOLRFEiTrKB586cm+vQMxlONzmlEsK1Ro=;
        b=FXfsA6u4dvoJP9fxdQGhwKEs/E5hU13wwnGy8zO4tCnhipwTHjdKoHq9BeNByEgGDV
         6i5qaq3C0yifagVkkkpWA5wnyKSdItm8IqZcA4uSF63Zq4Jz61PrGv/6bOP44lkFcZf3
         KSWW4M2GWtePK/A//majDATOxHwBMHO1kPqFRBuLrd1BJFIe0aOF4i6pXBz6O8oVdTnX
         FCwOdEPLoWhUJw00irZ9DPsR0UujmTCQzvLu2B8USzhZeK4IlLoc8iTV8+LbHAIQ6bGH
         R2nou/SLrF8pJxAPnhszstAhh6KwXPGzEhTSpQNeIMU0gCP70jiufe39xjDpsyz5pKsA
         8lAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797334859; x=1797939659;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zzFJthXX5ZcOLRFEiTrKB586cm+vQMxlONzmlEsK1Ro=;
        b=HfDmS0A0U/56yWAc44gn0T3OtHMR+5RjoaL/iRv3VhDMqmw3jDoMkJSHd4tqMyL3Xz
         LF5umeZ5cFAlMq2UIxr7/xsAY+zCgOyjakmDi3DkNmWg+I7o96orLmlooDCsHVBdIkmF
         kwKUHxh3lQbtJwEJ7QSatOYFWNTGr/ztWYySPoE78QIHzLl7z2enp5rn3B6thHyzwd05
         TvVg8T2h1vNXd+LLSuOfNoFL0SHUDjqVDdOvravLe9v6T8dDzkdzYqMNX7wNFLvi6Z0k
         ZqCurt3W358VOG7luN9VCdK06RYYl5CcNGG2FbJdGjF5rxcI6tlpQ4GcFvf0blIOt93L
         x4Iw==
X-Forwarded-Encrypted: i=1; AL+hErGNigKuHyD7rpPkPgL3gRbfVsc4QuM90A1+uuZj/9/v3O+mUy+Fd9YZjde4U3JQA6P2ovy5c+CsRDHqyYc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHPGz7Es3BaUHRuu1AAQqyo99Emfsyt3mXjUmdykRWeGNs/JpoQ
	/HxlrZISebtX8ZJgwtuQRF4+pVMCNtKEtOAEizwKENiybzfWq9GJQSWRR/V1+G2PyegMm1VO0cD
	ztY+6AtMnKXFdlw24GX06bSVbwr/i07kMC1G6FJxSRbnT00veTxoIVaXwoggs7NFECfA=
X-Gm-Gg: AZFdTZdu0bh8LIoo6VsrG6mO7AEcFFa1pkAhXpcg0+2FZPbf/wbxrJ/hmDyScQO3uH8
	2dYqpPEtYfet0l5csx5SvQuztNdLD5mTHpejLuxuoeeKfXJKzefMHCiK/nANVHeeat2OaFTJSbp
	nUF7jn9DzuYPxrHfXRmSFfIgHdugKctO3x4Jde+HNMEpAbv4V0FCORET2NILZvQCkKnt7MuN7pM
	FuRS5oCHa6MIILOBUd48nFdpc287TK1MipaUIjqK9zvilyZNC76H4hiuwMnkXSXNDSye6dS4MYN
	PhDRiwYK4e+F8GNxgZOEyg2rqiopEx1ioMkOfYGvWI6vsY4M77gsGeY5zuBd+igOetSDy0SqoBz
	547FhpIWigv2zL70NcsP4fOCuPomj9ivYMkbn7TRav82Dc2u/ldjwKcx0CXIKPxZ1fjxZTSFj
X-Received: by 2002:a05:622a:5446:b0:560:27b3:9851 with SMTP id d75a77b69052e-56027b39accmr77390301cf.13.1797334858907;
        Tue, 15 Dec 2026 03:40:58 -0800 (PST)
X-Received: by 2002:a05:622a:5446:b0:560:27b3:9851 with SMTP id d75a77b69052e-56027b39accmr77389891cf.13.1797334858331;
        Tue, 15 Dec 2026 03:40:58 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95edc7070sm3239780f8f.42.2026.12.15.03.40.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 03:40:57 -0800 (PST)
Date: Tue, 15 Dec 2026 13:40:54 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
Cc: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 3/3] arm64: dts: qcom: mahua: add iris video codec node
Message-ID: <6vxpn6dpgs4eguz5y6fgouyv2okquiyzavzxte5th4mdzrsln5@6pnjjhp3znyb>
References: <20261130-mahua_iris_enable-v3-0-311fdb15a11e@oss.qualcomm.com>
 <20261130-mahua_iris_enable-v3-3-311fdb15a11e@oss.qualcomm.com>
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
In-Reply-To: <20261130-mahua_iris_enable-v3-3-311fdb15a11e@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0NiBTYWx0ZWRfX8e1aB9xYdJme
 19ida1682wR0uVVBdFBQVYZGh6tOUc0++AEWQ7Sey5FOw69mKK1IVX20DL4iZOQJ9a/6XfvrheF
 be3XdSgzek1XPVD+tLuZTZy4+t7LgZ4=
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b21274c cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=SIEDkH9lp5pcqqo7mPgA:9 a=CjuIK1q_8ugA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: weDLbakrUP1iuUjxFzxanrL_iyeTpozs
X-Proofpoint-GUID: weDLbakrUP1iuUjxFzxanrL_iyeTpozs
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0NiBTYWx0ZWRfXzT//1teM0d3n
 o6vlPYh+fioOJFx4YTF4PvxeNVqQyVlf5DZuFk2/PepeYVl3z4kiCksadV4TpN4Sz0MUK+TDE+Y
 ovwuLUPebSyJmJjMz3F0lCnUYjMRmrVPZ6scTPX1RIi+aAkov/b3t9eGA3V4lnpqlZXu+qiI61y
 vjjyqL+wBj35Yw8Uie1Y1MXnbcvATJdn94qFtXQxn2IX+wwN+IzQ3ZUZL/4dLHF/blVV97oigtk
 TQV7fmWaUG0XHdDnB7nVCrbxPZlh2mcEFMJi0I1RXVh0FMjobiTkq6sCdK48C3nWrLXqAoqNhxi
 n3EaUMsHDVnU/cenDqzvMtC2gGF+nmwm1uPyZuRicPo1Vl3fowKVF24vyasKqm3eKZbE/N4iZHB
 2wo2tQLr1vRBySWCK5wYN49tiipL8A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 suspectscore=0 malwarescore=0 classifier=typeunknown authscore=0 authtc=
 authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612150046

On 26-11-30 16:00:18, Deepa Guthyappa Madivalara wrote:
> Add the iris video codec device node for the mahua SoC, overrriding the
> fields clocks, power-domains, resets and opp-table reflecting single core.
> 
> Signed-off-by: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
> ---
>  arch/arm64/boot/dts/qcom/mahua.dtsi | 77 +++++++++++++++++++++++++++++++++++++
>  1 file changed, 77 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/mahua.dtsi b/arch/arm64/boot/dts/qcom/mahua.dtsi
> index e7141f8c9e0d372aa30f2ac1ecdc5941d249311d..f87f651d7bcc544a94c5c02e3c23be78dfb3d651 100644
> --- a/arch/arm64/boot/dts/qcom/mahua.dtsi
> +++ b/arch/arm64/boot/dts/qcom/mahua.dtsi
> @@ -150,6 +150,83 @@ &hsc_noc {
>  	compatible = "qcom,mahua-hscnoc";
>  };
>  
> +&iris {
> +	compatible = "qcom,mahua-iris";
> +
> +	clocks = <&gcc GCC_VIDEO_AXI0C_CLK>,
> +		 <&videocc VIDEO_CC_MVS0C_CLK>,
> +		 <&videocc VIDEO_CC_MVS0_CLK>,
> +		 <&gcc GCC_VIDEO_AXI0_CLK>,
> +		 <&videocc VIDEO_CC_MVS0C_FREERUN_CLK>,
> +		 <&videocc VIDEO_CC_MVS0_FREERUN_CLK>;
> +	clock-names = "core_iface",
> +		      "core",
> +		      "vcodec0_core",
> +		      "vcodec0_iface",
> +		      "core_freerun",
> +		      "vcodec0_core_freerun";
> +
> +	power-domains = <&videocc VIDEO_CC_MVS0C_GDSC>,
> +			<&videocc VIDEO_CC_MVS0_GDSC>,
> +			<&rpmhpd RPMHPD_MXC>,
> +			<&rpmhpd RPMHPD_MMCX>;
> +	power-domain-names = "venus",
> +			     "vcodec0",
> +			     "mxc",
> +			     "mmcx";
> +
> +	resets = <&gcc GCC_VIDEO_AXI0C_CLK_ARES>,
> +		 <&gcc GCC_VIDEO_AXI0_CLK_ARES>,
> +		 <&videocc VIDEO_CC_MVS0C_FREERUN_CLK_ARES>,
> +		 <&videocc VIDEO_CC_MVS0_FREERUN_CLK_ARES>;
> +	reset-names = "core_bus",
> +		      "vcodec0_bus",
> +		      "core",
> +		      "vcodec0_core";
> +
> +	/delete-node/ opp-table;
> +	iris_opp_table: opp-table {
> +

Nit: drop this empty line here.

> +		compatible = "operating-points-v2";
> +
> +		opp-240000000 {
> +			opp-hz = /bits/ 64 <240000000 360000000>;
> +			required-opps = <&rpmhpd_opp_svs>,
> +					<&rpmhpd_opp_low_svs>;
> +		};
> +

[...]

The rest looks good to me, so:

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
