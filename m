Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796771764;
	b=Pj75X2oR0PpGFuWtop8iWmFQ3EvLADSPCIaAPSIb3aAjRsUghfZU4QkJJa46ELsv5Em6
	 IUS/razBTHdjWsZvIPwInWsdrRw4hUSJl8izK6fD1cBI5cyLSGVr/nr5E922OW3J2XJY+
	 7rghmaUAzf7tOWA7O9dpcwfSLzGl4VI9rqLglrJ5ePu9rXh1M7aoaAnzKhPpc3OvxeD5f
	 dhtScJdPwT4lWxNHbB9mIqMFTyxQ4bB3ocbpDMk9uTbboYw59/5GsB0L6f3Q5Fk0gz2kp
	 wE+NBzYH7EAPB8WpOSknfVXb6jQCjQUQvAv05mLh7vG3UDmijIKEj+gKa8jw2cgjaTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796771764;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=B4/M5o5aiKZ2A+JUUwD40reUsqocl+zKuNspSiDfbmM=;
	b=aqmh59WFt7/w2nQ+5F1Gn5iILRnw75aPyq+Mhf2PEoOIu+0nPjHr99wHSRA8/R6gsytK
	 Z+Yioq97knJ9DqO4S4OIs+IJhUq59dvfmsjpdafl/g5IgtpKDlOm1K7K78dHs5P1tUPkP
	 KvpBv14k6X7Jsb3hgdG5WVT6E63njbAH724meJK4f9a3UuiXZt0uHVlQCEWj5RB6hj2Qv
	 zgJO/DZknzhkfmyK2JsQuCo4B8yTRVqiaouHzAAEWu5R6jkik099QkU+pxp/Isq2G7CSq
	 BSNjoEWqI4XQEj6UOg4l820+p+koQbcM0sD8Zn65Uc3U0ydH0UYzemb61/ejdhIPsfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=KGPGZh9x;
	arc=none smtp.remote-ip=209.85.208.173
Received: from mail-lj1-f173.google.com (mail-lj1-f173.google.com [209.85.208.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC3BB606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 23:16:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC3BB606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=KGPGZh9x
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3af959b569aso303571fa.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 15:16:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796771762; x=1797376562; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=B4/M5o5aiKZ2A+JUUwD40reUsqocl+zKuNspSiDfbmM=;
        b=KGPGZh9x3h1cnQp/B+/w6vfXUcZu1b5yfCEHsp/keifM4XxBKlqdgoJYmUdL3IWSRu
         CCXRsEbfsP8utURdA1+Yj40L9FtLpUcxMX2iht+Qo2rZ2kgZznaGAUOkNlAiwrzAOcAi
         ARWAy1OnbWAXC7rmtl3qPlgaa7eTvDwzMMO30o2BHx3lWj3l1Gpb4HFGmksUaiwPSElJ
         3iPbRiL/IXX5JHhD38/vIAHuIhvQoplouhKwBj1dBkQtRnvvVBsjmXqFlumJQAxiHkoe
         In89PsQbvVGatX2CLh4QH4emCSGBamOT/WSzhNBrwT9uBNdWuH7gW73hvQGlhbTVMTBT
         PBcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796771762; x=1797376562;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B4/M5o5aiKZ2A+JUUwD40reUsqocl+zKuNspSiDfbmM=;
        b=oVTa2YpAt3+jPtkZVU+Y0T9n8m2uSujYmHNkvb0aYO5IbYQVQaHwbjIVyRnFh4r1z1
         Rsw4w23JvCPkz+d3QeDlxghZaYbqcB+bVZdjeLID3POZxQOn8pyxhAvrYR2x/d9VwED8
         lg7Rd3ntCTPNc0joOrGK4Z9ze/l9F/HI6jJt15onX5xUPnMoxgMn+A0GKeHmxfxuNgQo
         94eVejB1nUdW3BYBge7jU2KFJqTvge78SWZuScegnVWwh1M/acVudEJQub05WnlP2deF
         6LrIIwqsfhFIMreDX0SXbDPB00VTiM4umEMwLKPnluLBynz614cClTWjbLpVrZW64m2A
         DGsA==
X-Forwarded-Encrypted: i=1; AL+hErGONyPaUuUX3bp/Vo780mSIhT71TJhiE+mSiKV45DrTOVDWJlHq8/ejGbsYvoCIjSJn1M1FmYZnRMrb3QQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFUh76U6Sg5kqR8U1S8reQqWkzBv2YtPwo03M1qPOnQIAgFvckP
	sG2uY8yAprvyv+K0iMaxpESr9GMr5PMlzYeeWc8xd617tAj+oqFe61L7t94n0niC5AU=
X-Gm-Gg: AZFdTZeb5mk6Gn/5lGLOJ4mr2v+IEgfKtzyO+IrR19oegkyx/1N5VAU7/KoC2RrQmk1
	/sUIt7+V7TLMx0gLY/t7KvRz5n8JO6fXSyC1vnJLGFFCRNl74GhVXtzkCfvdgDsewg6EH5wTEeP
	/JP0TwcsFSuRz2n/sznzKYZ/16CCIxei23qXTQENSIgAqneJLlfxWZ3k1lFFAnsow1ZRsruIcow
	w4c22q2F/iXE8ev26iT2UhUIMfPHWbhCyfzC8PgrKCBf6rE63NuDfxlpvTxbK6Wc6PuwiDf0f1a
	9sKJyK11rJ5gNqdNFuWAM+1nRs1cNjnXAyK5e6FhkMrFpo/lwW5J3hYxRqIlttsVdjdlZuclU2h
	aZ5io6H68BjZFBB+m7oB4HSKMYiwvDnKx0TSlMV9BoCK4sFqv42BVHbGoTaY0QFGCgAgws9OZzq
	qqz1T9tQa9NLjEmP0+lWA7q/HzJiD1nkbjaEa8XJzZToZ+oI8Pux0GXHtddfYRwdgjieFKE/nI8
	1hx318CVIIV6lobb1dRSrElLDHjTPJ2b1BtycHqqTLeXZeflhwFDrJGzvdzjk0NLYPB9ygkUaBn
	bWNZRuu9slj2gaf3pU78498EfM2BzceA/5nmJWnA/Njo0zWqDK/l2vqviBTzhPy9fZ4bMhT9G67
	s3MoIvA==
X-Received: by 2002:a05:6512:b9b:b0:5c1:7a17:6f69 with SMTP id 2adb3069b0e04-5c3b4bec044mr251136e87.6.1796771762029;
        Tue, 08 Dec 2026 15:16:02 -0800 (PST)
Received: from [192.168.1.100] (91-159-24-186.elisa-laajakaista.fi. [91.159.24.186])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3b45964c3sm204140e87.29.2026.12.08.15.16.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 15:16:01 -0800 (PST)
Message-ID: <063dcfe3-3dd6-427c-8754-78c7aece3e8a@linaro.org>
Date: Wed, 9 Dec 2026 01:16:01 +0200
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
Subject: Re: [PATCH v4 07/10] arm64: dts: qcom: purwa: Add camss node
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261208-hamoa_evk-v4-0-dd77cb623734@oss.qualcomm.com>
 <20261208-hamoa_evk-v4-7-dd77cb623734@oss.qualcomm.com>
From: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
In-Reply-To: <20261208-hamoa_evk-v4-7-dd77cb623734@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/8/26 12:23, Wenmeng Liu wrote:
> Add node for the X1P42100 camera subsystem.
> 
> The X1P42100 CAMSS is a cut-down variant of the X1E80100 (Hamoa)
> CAMSS. Compared to X1E80100 it has:
> - 2 x CSIPHY (CSIPHY0 and CSIPHY4) instead of 4

CSIPHYs 0-5 clocks are found in the camcc-x1p42100.c driver,
please confirm that there is just two CSIPHYs on the Purwa SoC.

However X1E80100 CAMCC also provides 6 CSIPHY clocks...

> - 1 x IFE instead of 2
> 
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
> ---
>   arch/arm64/boot/dts/qcom/purwa.dtsi | 103 ++++++++++++++++++++++++++++++++++++
>   1 file changed, 103 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/purwa.dtsi b/arch/arm64/boot/dts/qcom/purwa.dtsi
> index 4348dd3d1dc5909ed16fc8963c2ecdf90f9f05a3..1f37512cef5cef0b1dd94350a42a11481e40cc89 100644
> --- a/arch/arm64/boot/dts/qcom/purwa.dtsi
> +++ b/arch/arm64/boot/dts/qcom/purwa.dtsi
> @@ -9,6 +9,9 @@
>   #include <dt-bindings/clock/qcom,x1p42100-videocc.h>
>   
>   /delete-node/ &bwmon_cluster0;
> +/delete-node/ &camss_csiphy1_in_port;
> +/delete-node/ &camss_csiphy2_in_port;
> +/delete-node/ &camss_csiphy4_in_port;
>   /delete-node/ &cluster_pd2;
>   /delete-node/ &cpu_map_cluster2;
>   /delete-node/ &cpu8;
> @@ -19,6 +22,8 @@
>   /delete-node/ &cpu_pd9;
>   /delete-node/ &cpu_pd10;
>   /delete-node/ &cpu_pd11;
> +/delete-node/ &csiphy1;
> +/delete-node/ &csiphy2;
>   /delete-node/ &gpu_opp_table;
>   /delete-node/ &gpu_speed_bin;
>   /delete-node/ &iris_opp_table;
> @@ -39,6 +44,104 @@
>   /delete-node/ &thermal_gpuss_6;
>   /delete-node/ &thermal_gpuss_7;
>   
> +&camss {

There is no good reason to keep the Hamoa CAMSS device tree node and
then completely rewrite it.

Basically the single inherited property is status = "disabled";

Please delete &camss node and write the new one for Purwa, also it
will give much better description of camss_csiphyX_in_port nodes.

> +	compatible = "qcom,x1p42100-camss";
> +
> +	reg = <0 0x0acb7000 0 0x2000>,
> +	      <0 0x0acb9000 0 0x2000>,
> +	      <0 0x0acbb000 0 0x2000>,
> +	      <0 0x0acc6000 0 0x1000>,
> +	      <0 0x0acca000 0 0x1000>,
> +	      <0 0x0acb6000 0 0x1000>,
> +	      <0 0x0acf6000 0 0x1000>,
> +	      <0 0x0acf7000 0 0x1000>,
> +	      <0 0x0acf8000 0 0x1000>,
> +	      <0 0x0ac62000 0 0xf000>,
> +	      <0 0x0acc7000 0 0x1000>,
> +	      <0 0x0accb000 0 0x1000>;
> +	reg-names = "csid0",
> +		    "csid1",
> +		    "csid2",
> +		    "csid_lite0",
> +		    "csid_lite1",
> +		    "csid_wrapper",
> +		    "csitpg0",
> +		    "csitpg1",
> +		    "csitpg2",
> +		    "vfe0",

One IFE, but 3 CSID I/O regions, that's odd...

Does it make sense to remove the unused (and never tested?) CSIDs
from the scheme?

> +		    "vfe_lite0",
> +		    "vfe_lite1";
> +
> +	interrupts = <GIC_SPI 464 IRQ_TYPE_EDGE_RISING>,
> +		     <GIC_SPI 466 IRQ_TYPE_EDGE_RISING>,
> +		     <GIC_SPI 431 IRQ_TYPE_EDGE_RISING>,
> +		     <GIC_SPI 468 IRQ_TYPE_EDGE_RISING>,
> +		     <GIC_SPI 359 IRQ_TYPE_EDGE_RISING>,
> +		     <GIC_SPI 465 IRQ_TYPE_EDGE_RISING>,
> +		     <GIC_SPI 469 IRQ_TYPE_EDGE_RISING>,
> +		     <GIC_SPI 360 IRQ_TYPE_EDGE_RISING>;
> +	interrupt-names = "csid0",
> +			  "csid1",
> +			  "csid2",

Same comment as above.

> +			  "csid_lite0",
> +			  "csid_lite1",
> +			  "vfe0",
> +			  "vfe_lite0",
> +			  "vfe_lite1";
> +
> +	clocks = <&camcc CAM_CC_CAMNOC_AXI_RT_CLK>,
> +		 <&camcc CAM_CC_CPAS_AHB_CLK>,
> +		 <&camcc CAM_CC_CPAS_FAST_AHB_CLK>,
> +		 <&camcc CAM_CC_CPAS_IFE_0_CLK>,
> +		 <&camcc CAM_CC_CPAS_IFE_LITE_CLK>,
> +		 <&camcc CAM_CC_CSID_CLK>,
> +		 <&camcc CAM_CC_CSID_CSIPHY_RX_CLK>,
> +		 <&gcc GCC_CAMERA_HF_AXI_CLK>,
> +		 <&camcc CAM_CC_IFE_0_CLK>,
> +		 <&camcc CAM_CC_IFE_0_FAST_AHB_CLK>,
> +		 <&camcc CAM_CC_IFE_LITE_CLK>,
> +		 <&camcc CAM_CC_IFE_LITE_AHB_CLK>,
> +		 <&camcc CAM_CC_IFE_LITE_CPHY_RX_CLK>,
> +		 <&camcc CAM_CC_IFE_LITE_CSID_CLK>;
> +	clock-names = "camnoc_rt_axi",
> +		      "cpas_ahb",
> +		      "cpas_fast_ahb",
> +		      "cpas_vfe0",
> +		      "cpas_vfe_lite",
> +		      "csid",
> +		      "csid_csiphy_rx",
> +		      "gcc_axi_hf",
> +		      "vfe0",
> +		      "vfe0_fast_ahb",
> +		      "vfe_lite",
> +		      "vfe_lite_ahb",
> +		      "vfe_lite_cphy_rx",
> +		      "vfe_lite_csid";
> +
> +	interconnects = <&gem_noc MASTER_APPSS_PROC QCOM_ICC_TAG_ACTIVE_ONLY
> +			 &config_noc SLAVE_CAMERA_CFG QCOM_ICC_TAG_ACTIVE_ONLY>,
> +			<&mmss_noc MASTER_CAMNOC_HF QCOM_ICC_TAG_ALWAYS
> +			 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
> +	interconnect-names = "ahb",
> +			     "hf_mnoc";
> +
> +	iommus = <&apps_smmu 0x800 0x60>,
> +		 <&apps_smmu 0x820 0x60>;
> +
> +	power-domains = <&camcc CAM_CC_IFE_0_GDSC>,
> +			<&camcc CAM_CC_TITAN_TOP_GDSC>;
> +	power-domain-names = "ife0",
> +			     "top";
> +
> +	status = "disabled";
> +
> +	ports {
> +		camss_csiphy4_in_port: port@1 {
> +			reg = <1>;
> +		};
> +	};
> +};
> +
>   &camcc {
>   	compatible = "qcom,x1p42100-camcc";
>   };
> 

-- 
Best wishes,
Vladimir
