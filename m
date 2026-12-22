Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797949726;
	b=tjNs0SlwsToGxGoInaPrNP1afoMtJn8U1qm3a/UZ99udVV+rT35FCzugDfmTYJ7jp9xI
	 OUYycSLSd9cToaUPG1ZpM3bBT1apIOH9Q2TLrhEZxd3vLtCcrc9rcPuKkCJMLj3Er5vUW
	 MfkR7zkqz3HN5LGDaAnXaFoYjw5cR5uQMANINhgr2CRkMdVWXrnqnE7530lAy9gW3A3J/
	 9fSqwCEmp4H5XpYmMi/0xHeX4Tjjr/9jxd6UcOwG6sEwcEp8yNO4qXL9VeRLtNVZyne+u
	 m82NDkxdQCYAkkg8LnE7Tn17vE/Na4FfqXc3J37RJLkd43iuHgRsjHTcPFkHeGFWCSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797949726;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=luf7AbdmZU2ecirVWcbFUVPD7xq/thICJSlGWmk1U5s=;
	b=xUjwJnpKMXjdoM2rM5QGkgHBVQKtPjrdg7pjwm5xf+tQ3f4bLhi4Lw0R0XGsZVe7jX5o
	 2QWbH7xvX0qLuY5HccaMCqwwwhC8nEM1zdyE6DJRkCoe4yQlwRl4NUvcWRjDceAMbXY6E
	 w8G4r6nqsBYEiOkTmvvd9WcMHPxp+yUnsSauCi6YOf9yQMWej3j2eyFgpWzVeaFwsECxc
	 zRshm8ha+dGHqiHL0LNb2ekj7IyzPag3sTVYCsfA2h6w9ia5+Mac3Rrp44vQcK0bLaR8S
	 1JmgdNRCrBzLcJJf+aJN/fX4HrLvZs+zknTrY85lXFMShDd1itwA/ZykC1c72cFN2Ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Mz3neklG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Yx2dPCNw;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E053B606A334
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 14:28:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E053B606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Mz3neklG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Yx2dPCNw
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMELX14465050
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 14:28:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=luf7AbdmZU2ecirVWcbFUVPD
	7xq/thICJSlGWmk1U5s=; b=Mz3neklGEwpiYZhPvGW2OVC29t3KBWm9E7ju+Iph
	ART4MSZCKN3QY6S6sYspqmFYSoFcqfJZUfSk0GyU2ocCTye5eEx1Y4HkRfsHHQ75
	aaTEOoYhgtTIPP7tC0CkiYOFoU+T9JYjEsCGSLKNV8bSns8RNHiglvHii4A4vjjd
	WZebRzQJJqzwOLmvnHQ1e44esAmVXY228mfAYBy1F9QUpnU6K2mKQJPGVy231OY5
	PtiY0Yl3UEIjOCnmIpFAmuh9eeMBqwTN66ECI3GFrz3449O+vCNTkD8Cz5IhY8VT
	CdGT0wULUq8GGcLsMmG3ThsXaM3F2iTmSLvCx7MmWj2xhw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqm1thjrf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 14:28:45 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f32050e72so134272685a.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 06:28:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797949724; x=1798554524; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=luf7AbdmZU2ecirVWcbFUVPD7xq/thICJSlGWmk1U5s=;
        b=Yx2dPCNwLAWu0m/hNDMLxMfRPJrxbzAwlaAj6QEhi0M+uK3SeL2zRXqiwOCkWzfPpJ
         eSG3az7ylTedAZzywqcRRyhmNHzfpdLzv32WYNXb5F6F5FqDQOg2pXokGK1smrdyDk3h
         rwyRUGD4BrSdYbGf3R44csFSV2vmQMMyMR2zRhqpGSTvF7ydC0U3xlJjGMy7gxSUiVtt
         yugyOSix9BjqV+HbgWlCtVDiAlTuCrxS4IKFB8+8WR0rLhISagFG8p8Edr+8b1oHNCzS
         iyqPpZlrnAtcEJJBYvNkMtMRH+9jnBTiIkf4MY4z7ogDGYsdiXkLdfmNE90SMT0geIP6
         5fYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797949724; x=1798554524;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=luf7AbdmZU2ecirVWcbFUVPD7xq/thICJSlGWmk1U5s=;
        b=yxPFfLxdgo0sbKp+ESscJbfSeYw3fTW/jKx2VXwsg8/MS58DInuvJB9KTBtBJOsZP/
         Gtc2ER8ANkKEBr/eu46NJyCJ7lD4RY7do0pU/Aj2K8yuDpmonkU4Q1kDXdO9QfCbp/TH
         3Tz+VUo0+4W9WkonGhnqUOeYB18Y1d1NF69yG6myMlAwah+OQoW5jTBQ+kUEB+xgyHQ5
         Hsb9uHPb2elhHBHSpOis08ICJOydkFxg70PaDiDmV0GBe7juEpqgXxymks293PG/vOfy
         ZluRxqk9Gv7KtzYlgViazviHIEYM60oPUy2ePJMD+/qrRC0beyZwerq/mLjE6xK7B2L3
         6zIA==
X-Forwarded-Encrypted: i=1; AL+hErGMC9A8zLXXzYZ94KGCfJuqQXDOMAIVi86ikzmpsyKRUSWwQuD/+hXNHnZYu7hv34u70nER+q1bEekearQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEif/JAqETIMUvHIMoaGd9sPBr6xZBD8ePJiljFl4ntXKSbHQPd
	JyCxCLwinDDab4HD+JhCjP9KvbXzb5rJO0rQZgK15gtNeIby0B68f8ufDe/WGRHMzpoTQz6fBQR
	4WnK4gxbHStFgTf5w/aSLr4xGgDbujWXpC25R22HoWaqpZl/0uSQcXPqKzW8lFHqeW3s=
X-Gm-Gg: AZFdTZcl/s9VIY5AktysxsKj/ur3Gl3z4gF+dwXJdrdSDXMS8qpZ6Ob8qcRwnq4MyLt
	a+TtCeHAZKhLl7FpqVK4cL9U3BzKSgNP2JSm79KySvqTLueszfXQIxC+UZzT066p+Zi8Nd2W9pt
	BHJaisymz+0XjR6eDGS4Mry891NV2y/VmvlLI27yIgSlxUpgxgnUfgIBgqcccDFPatWNijhnArj
	imNyWzM6dku+tDaB2AL79epMlHTbepPo01yyrgClq1+Otslcarrv6GAlHq738IFYkRVRXtROh5A
	vdR4E2z8DnRlBw3mIY9t0BZ21o2EgRDnU3WEFkG7Y7xprL+XbRx2exGXJxD9E7kvpoZ48J7DqBO
	/IMme58RZSIiVQVIUgIS2TTwqmU68tolOvme+a5sL+HvWB0CZKKczLRYGQCNi7fXQoGwolnPivH
	9MdYKgqPg5N0xNf0rt5FvR9TTcz+gfoxoN6BUNzGWW5cUl0V3AP8kvG93Rx99PFe0uwi2FZ5Wu
X-Received: by 2002:a05:620a:a10e:b0:94a:d268:9d76 with SMTP id af79cd13be357-9562c6ce883mr284043385a.68.1797949723914;
        Tue, 22 Dec 2026 06:28:43 -0800 (PST)
X-Received: by 2002:a05:620a:a10e:b0:94a:d268:9d76 with SMTP id af79cd13be357-9562c6ce883mr284036185a.68.1797949723331;
        Tue, 22 Dec 2026 06:28:43 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c598cd683csm844702e87.41.2026.12.22.06.28.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:28:42 -0800 (PST)
Date: Tue, 22 Dec 2026 16:28:40 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Karthik S <karthik.s@oss.qualcomm.com>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
        Abel Vesa <abelvesa@kernel.org>, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/5] arm64: dts: qcom: shikra-iqs: Add LT9611UXD HDMI
 audio overlay
Message-ID: <phnn44qsj4gztrri55i3v2jec7mqiylybctgaqzxsdwqybxq7o@asohpznatt2k>
References: <20261222122256.2708126-1-karthik.s@oss.qualcomm.com>
 <20261222122256.2708126-3-karthik.s@oss.qualcomm.com>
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
In-Reply-To: <20261222122256.2708126-3-karthik.s@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA0MSBTYWx0ZWRfX6hPpQKE3YqOn
 bEAidXuewcp4RSH6NdQcOy80VLPlcf+kr07s+eLyAmWgGE50fdFU6mU8bv3d7b2rvXiWN/30FXN
 BmVypZcGxqZmhqGfsp3vu6VcsIIdQPQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA0MSBTYWx0ZWRfXxJZZYXct47o9
 W2hHRrSGLQLBmCKFBjtjr8uZE881/L5PizRJdUNjrElkGBdH+Rte80xpTqeRZFbLIUFz1wMJgr6
 velr99AiWNTHtiRejeE3DhCV1ABM3437+01BWoqyl5GPH++Yj/mEGQ7lvbitllHFCAlUBo46pDR
 zVOrUht7uxZ1zmPMYfT/tfv4f41h0AFKnUZHpFPWZVnlM1B3CMBFuxaGEpF0vyWJvX09p7jNhsK
 0VdOuC3LWUYpaxV3AQce36apoCPERkbI8NPglCAe+IxZhu7MnExAJr00+sEyjXbBUw+g4FofiM0
 eTF7Jz8bLAiNcZuhlPIpk+dP3pg6srjoqA5Lt8v17iAliMQCA35TIND4SLgmJ0GyGXR2CM5xn8Q
 vEMlTW8fORfPk+z+PrzxkC1hd7+O7CtKF1yu2BlQdUSmNMzJwXFrivBasKWA4bABQMer6YmBONj
 jg6N/KrUyMRAvKWYObg==
X-Authority-Analysis: v=2.4 cv=FpuQbGrq c=1 sm=1 tr=0 ts=6b2a891d cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=zXRWC6Fggt1yQqg9vnEA:9 a=CjuIK1q_8ugA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-GUID: S9EMvJ8gMkmioo2JPZEmDCn_tnqdQuhw
X-Proofpoint-ORIG-GUID: S9EMvJ8gMkmioo2JPZEmDCn_tnqdQuhw
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 bulkscore=0 adultscore=0 malwarescore=0
 spamscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220041

On Tue, Dec 22, 2026 at 05:52:53PM +0530, Karthik S wrote:
> Add a device tree overlay for Shikra IQS EVK boards that use the
> LT9611UXD HDMI bridge as an I2S audio codec instead of the MAX98091.

Why is it necessary?

> 
> The overlay reconfigures the sound card compatible to
> qcom,shikra-iqs-lt9611uxd-sndcard, overrides the primary I2S playback
> codec to LT9611UXD, disables the capture DAI link, and disables the
> MAX98091 codec node.

This comes from the first question, but do they conflict in the
hardware? Why do you need to completely remove MAX98091? Is there a
DIP-switch? Describe the reasons for the commit rather than describing
the obvious changes.

> 
> Add a node label to the sound node in shikra-iqs-evk.dts to allow the
> overlay to reference it, and wire up the new composite DTB in the
> Makefile.
> 
> Signed-off-by: Karthik S <karthik.s@oss.qualcomm.com>
> ---
>  arch/arm64/boot/dts/qcom/Makefile             |  4 +++
>  arch/arm64/boot/dts/qcom/shikra-iqs-evk.dts   |  6 +++-
>  .../dts/qcom/shikra-iqs-lt9611uxd-evk.dtso    | 30 +++++++++++++++++++
>  3 files changed, 39 insertions(+), 1 deletion(-)
>  create mode 100644 arch/arm64/boot/dts/qcom/shikra-iqs-lt9611uxd-evk.dtso
> 
> diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
> index 88230c4e00ea..ff60881bc923 100644
> --- a/arch/arm64/boot/dts/qcom/Makefile
> +++ b/arch/arm64/boot/dts/qcom/Makefile
> @@ -376,6 +376,10 @@ dtb-$(CONFIG_ARCH_QCOM)	+= shikra-cqm-evk.dtb
>  dtb-$(CONFIG_ARCH_QCOM)	+= shikra-cqs-evk.dtb
>  dtb-$(CONFIG_ARCH_QCOM)	+= shikra-iqs-evk.dtb
>  
> +shikra-iqs-lt9611uxd-evk-dtbs		:= shikra-iqs-evk.dtb shikra-iqs-lt9611uxd-evk.dtbo
> +
> +dtb-$(CONFIG_ARCH_QCOM)	+= shikra-iqs-lt9611uxd-evk.dtb
> +
>  shikra-cqm-evk-imx577-camera-dtbs	:= shikra-cqm-evk.dtb shikra-cqm-cqs-evk-imx577-camera.dtbo
>  shikra-cqs-evk-imx577-camera-dtbs	:= shikra-cqs-evk.dtb shikra-cqm-cqs-evk-imx577-camera.dtbo
>  shikra-iqs-evk-imx577-camera-dtbs	:= shikra-iqs-evk.dtb shikra-iqs-evk-imx577-camera.dtbo
> diff --git a/arch/arm64/boot/dts/qcom/shikra-iqs-evk.dts b/arch/arm64/boot/dts/qcom/shikra-iqs-evk.dts
> index 368d56452701..3a6e654a622c 100644
> --- a/arch/arm64/boot/dts/qcom/shikra-iqs-evk.dts
> +++ b/arch/arm64/boot/dts/qcom/shikra-iqs-evk.dts
> @@ -24,7 +24,7 @@ chosen {
>  		stdout-path = "serial0:115200n8";
>  	};
>  
> -	sound {
> +	sound: sound {
>  		compatible = "qcom,shikra-iqs-sndcard";
>  		model = "shikra-iqs-evk";
>  
> @@ -113,6 +113,10 @@ max98091: audio-codec@10 {
>  	};
>  };
>  
> +&lt9611uxd {
> +	#sound-dai-cells = <1>;

Move this to the lt9611uxd node itself.

> +};
> +
>  &q6apmbedai {
>  	#address-cells = <1>;
>  	#size-cells = <0>;
> diff --git a/arch/arm64/boot/dts/qcom/shikra-iqs-lt9611uxd-evk.dtso b/arch/arm64/boot/dts/qcom/shikra-iqs-lt9611uxd-evk.dtso
> new file mode 100644
> index 000000000000..d06fe86db9ff
> --- /dev/null
> +++ b/arch/arm64/boot/dts/qcom/shikra-iqs-lt9611uxd-evk.dtso
> @@ -0,0 +1,30 @@
> +// SPDX-License-Identifier: BSD-3-Clause
> +/*
> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
> + */
> +
> +/dts-v1/;
> +/plugin/;
> +
> +&max98091 {
> +	status = "disabled";
> +};
> +
> +&sound {
> +	compatible = "qcom,shikra-iqs-lt9611uxd-sndcard";
> +	model = "shikra-iqs-lt9611uxd-evk";
> +	audio-routing = "VA DMIC0", "vdd-micb",
> +		"VA DMIC1", "vdd-micb",
> +		"VA DMIC2", "vdd-micb",
> +		"VA DMIC3", "vdd-micb";
> +
> +	pri-i2s-playback-dai-link {
> +		codec {
> +			sound-dai = <&lt9611uxd 0>;
> +		};
> +	};
> +
> +	pri-i2s-capture-dai-link {
> +		status = "disabled";
> +	};
> +};
> -- 
> 2.34.1
> 

-- 
With best wishes
Dmitry
