Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797411547;
	b=zEooBvae6aBygGxKrcbZkpFNlW5GAur+jN8AYlUFU6Kr/GxogM2QAqte6+QwEfFA654J
	 GeMzGtqRkMA7lsqzqa2Z+lB5sFjjJ6kstuHxRZZ6LsTINAgq2IPpJANVZuQAGRk/pknTO
	 bB5hGF+V39FsLT+EuANQ7R2UyBwtmby2Hh6HXohXzG06I/RrFLrhC7EtfbtvYCysLE/bY
	 lV62F3pLY73+X1V15caKokqeO5/GPUOjtZ1ar0YJ/NXTctI+Lb4zIL5Oqb0heUEPiS6Yo
	 C1ZJQYAIrkWQ1EQTXQEbbW3O1Q/KrAXZu14f2DBxCT3FO0FT7Gxv6Q1YcBWy/H9ObdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797411547;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=A/MWqnUwmHPT5t9yde1CNmbZgufnkLHRfkLEV63oVNM=;
	b=LVPiKyUnqngWy4rx7Liq1JoXXzr67MSF5XuWtYNfKkrKSz6CnauTAvxxW6pcQQFm5cKg
	 NxKyy1ZBaNgkQGtdRwRdUKB6Ri+YQVqNZhisocfi3aSRczOCbDukUpcc+kDQ4kcvqYEL/
	 j83NPCDqTwMuwlwVYNgZ3D6Ylnk3kOAhP74flFOM3Ja9Ej71EXVg65GknMBOfuLp04E6H
	 aXSBQep5n/I5d60YGdloMswcZOMB/EpWgU3RsqloxBEC1y2ibY2xbODFqEw3PLys9Efct
	 JX8dlOdoplVDJzSxHzCSZ+lzZlLA6V3LFa78aSfQRJFyMstPcuts0V6PeXRKNtAYoCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="a4INce/5";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Lspg2cWb;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91A37606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:59:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91A37606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=a4INce/5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Lspg2cWb
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8BJpf3828071
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:59:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	A/MWqnUwmHPT5t9yde1CNmbZgufnkLHRfkLEV63oVNM=; b=a4INce/5U/gmFP2A
	fG/iMwFooxZ6co6m12tMKR156W7sbTE4aPjH8LeTVeyphMkkMUzNWgDQuhytWf8Z
	DZlEzDBo/uDucPEdW8XDWIPiYQ8XadXGu8t1NknVc+NYE8BUTasqO1HzU2ag+uwY
	0ayw1gZEA40LyG/iN/7efWleEVIOihJUJAVcCg849ooq+ZsetZA6PB1hApAS/1kc
	Rs0OUrvYQaQls0V2gpOUJLawNhiTzWKAw96WxzzF3LitS2dOHSTRaeYSrbU0OG/P
	D1JAE8XU3OmkW9kD3HaNKF0h3gC4fU/VkpdJA0laLjlMoLV4I9yB5/leDENGmdRX
	dQIOXA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkb1f2ye4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:59:05 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b92ffca1d0so1864167a91.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 00:59:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797411545; x=1798016345; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A/MWqnUwmHPT5t9yde1CNmbZgufnkLHRfkLEV63oVNM=;
        b=Lspg2cWb/KJ2T35CrEYGiSNnVK9rQfnNmlrHrJDIoU3pAkN//MBMe3caVK+wmXWnea
         zmFppq10GqyV12gXrSSFbbxy1YY67P4NLLuFEdxGvK/1Hm4DW0wc3nGuS2W/veLEsBP0
         ZoSG6Ga76/KKCXdWuPu00qwtCg795r1TruR6vDII30/sc3iNdB5coiHBWuYxxJRap3PV
         HT5p6QCWqS32dGBkjm6waApZ3D8LHvIpCE8oCV+GMMjVoqgLjjRHovSKVdNTqJpv4adq
         nI67lJzvsUwlZeRkVkKK3EBhgH4CBoD8ecDQZxMRdT9EDNCkwkooQNKrPSpVLMSMYU18
         t62Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797411545; x=1798016345;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A/MWqnUwmHPT5t9yde1CNmbZgufnkLHRfkLEV63oVNM=;
        b=2W3Gq3XEubbky1G8a2kEBpsnQ7lnb31Jc+6kanYSK/FYBj3Vdxh9vSWGHVKjglU99C
         R3AxAaDIFLB8bns5v+FMXCmN3YCHUK6fG4MwJv60Ff1V6RhBnGf49C9rPdmAG2TXbaDy
         mRZmtom7eR8hRn4ieaTF+MLsMCD3V2u9wKh5AGPAsSSVEJMFD+vAAWPv3zw9iftu+dlK
         YpAJ6veZCy12JSSMaRkdP/bjzcHA3i/C1OF9L9ZuzUJW61hJz0sj9Q2BZxUmiKr+stO0
         wOIIxreakQLe7PZbsIbO8eOfz/9BfZVn6VKskaXruL5uFJqzqngBU0jFAFoY744xW1t8
         KkKQ==
X-Forwarded-Encrypted: i=1; AL+hErGKTrRRNal6d2fu/Wme0Db9RuMg0B+jxIwqzTyikISjKDN6rD1+RMrO0QEW1uZERt3qYCaiQ4F5pl8MXHQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGxeqgCuCuJAaXvJRbrkBQKNxbv6AUz6LCjas9Ur3VovGMqIcOK
	77NHJKlKIWdbAz1nPHmz3SKfMOFygI/WzqVeBZs1ikwUhObclt8Lrn1w48BhOPJKQSBI9Bmng5/
	GRez0zjOYGM7O0uPqp3yjuvpVTcQysOsh+0B422JLd+zIwkjGjlIeWCO2ezDyu+B5zds=
X-Gm-Gg: AZFdTZcFNNHFHinEhz2uabVSaiUcQcGHlvwdpjF3jyEUMsD9StrzCu99aRQIT0q/O65
	N33AOC4wEki+E3jExTDh3um1t5xCfo/1l+kjK1Dq6Dd9tNvFyyZA2+UEC7sw2SedrV/tsYeX9v1
	kELkdC5LBwdXBpcvWSaMcK+8Z/ZQNV1oiqDIQzKaJ33jrNSj7KHmpWJ2ZV6UN5PmoYNc0WVYc4q
	7enZDpfptgyEMBkvMJuqEJ9c6TfBHJzKHSX1oX4sCUqDk1tCz96CUbetgyOAtZWJg5NTI0Mmkh7
	FurCljtXsH7DVutnM57deJvgdVB0wi8l6qCeVi2avqaT/O5nK791myQ2skcSTAnh8zmGvMgJJcW
	kLYERll5ips9J+fshRKxLwRPctoKVwWuLgnx1Usw+/0YvcsU/kY6L5o0Oru7tcXMNdZpNIhJYiD
	1fUYEkYJLhzZNR6Lkyzw==
X-Received: by 2002:a17:90b:2810:b0:3b9:a25:a2f7 with SMTP id 98e67ed59e1d1-3b946194975mr1581045a91.38.1797411544774;
        Wed, 16 Dec 2026 00:59:04 -0800 (PST)
X-Received: by 2002:a17:90b:2810:b0:3b9:a25:a2f7 with SMTP id 98e67ed59e1d1-3b946194975mr1581014a91.38.1797411544166;
        Wed, 16 Dec 2026 00:59:04 -0800 (PST)
Received: from [10.218.42.145] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79be2b51sm4580800b3a.28.2026.12.16.00.58.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 00:59:03 -0800 (PST)
Message-ID: <32a9f47d-137e-4054-a849-daef1397014e@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 14:28:57 +0530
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
Subject: Re: [PATCH v2 2/2] PCI: meson: Add system suspend/resume support
To: iav@iav.lv, Yue Wang <yue.wang@Amlogic.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Bjorn Helgaas <bhelgaas@google.com>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Kevin Hilman <khilman@baylibre.com>,
        Jerome Brunet <jbrunet@baylibre.com>,
        Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
        Andrew Murray <amurray@thegoodpenguin.co.uk>
Cc: linux-pci@vger.kernel.org, linux-amlogic@lists.infradead.org,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261211-b4-pci-meson-suspend-v2-0-cd4fa0495430@iav.lv>
 <20261211-b4-pci-meson-suspend-v2-2-cd4fa0495430@iav.lv>
Content-Language: en-US
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
In-Reply-To: <20261211-b4-pci-meson-suspend-v2-2-cd4fa0495430@iav.lv>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: RCAQDtkIJenLMns4ivCa4eKCIONF7Fqk
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzNSBTYWx0ZWRfXy0W2Y+n9IY7G
 PDX8xWzRxeqBJZlivPmIfZygib6Wxr5JNtvaDqUgPNZPTMiprfMKlLd0EPCHKsdAQEJbvnX7ddm
 //91fEj6Xgvi9A4KXD/LWiVB5TMDmCWexm16fIiwIv4gkJonl+Zi3H89Gny/1SaGu4b3sZvvRMv
 yTSDSo7PLc/0LkKtV60SrW1qQfdgcI4CJMJeBYowE/IEgA6FSepwo+ZlY4sgB0uxVcIFYu9MQye
 SpmOXP4677KdJTdlGs6iZdo5jz1qVhhSwXnnwVpU2ywKudf0XG31FpeWXhwPIlFAezvJfS06ETm
 0N+VGh42BCaLsdBbeU/5mERm91ww0Nz722Pzd6HbrKxygUig+Y4YizR+GRlCSwoOE9UNnwYoIsO
 j0qEIyh+AhkxVTpOc1YeqAfLGb1+MmDRclTo9Qk2vvczLTwmHtfVxZ0oWkjtz0DQQQQIIiOhBAe
 dNgutNrdwYt69z4zr+g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzNSBTYWx0ZWRfX44VLLIPBYF/k
 g8U2MH9uYQjVUajZwcEumja1ieEHQ397kb8LKQc5J2qN4H5FWJv+p49j1oVDTGUL7eo5AkJqaNZ
 lvTwLpQpVGv+HSctKzJBFiKKw3zLSIg=
X-Authority-Analysis: v=2.4 cv=HvbjiETS c=1 sm=1 tr=0 ts=6b2252d9 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=wkeGY2_SnpJRKNgFY54A:9 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-GUID: RCAQDtkIJenLMns4ivCa4eKCIONF7Fqk
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 impostorscore=0 suspectscore=0 lowpriorityscore=0
 clxscore=1015 malwarescore=0 phishscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160035



On 12/12/2026 1:07 AM, Igor Velkov via B4 Relay wrote:
> From: Igor Velkov <iav@iav.lv>
>
> On SM1 the controller sits in the PCIE power domain, which genpd
> switches off in the noirq suspend phase.  The driver has no PM
> callbacks, so the controller comes back unprogrammed and the first
> config access to the Root Port after resume hangs the CPU.  On
> ODROID-HC4 (ASM1061 SATA behind the port) s2idle never returns
If genpd is powering off then you can use GENPD_FLAG_ALWAYS_ON on that power
domain.

- Krishna Chaitanya.
> .
>
> Add noirq PM callbacks that call dw_pcie_suspend_noirq() and
> dw_pcie_resume_noirq(): suspend broadcasts PME_Turn_Off and waits for
> L2 if the link is up, then calls .deinit; resume calls .init, programs
> the Root Complex, MSI and iATU registers and restarts the link.
>
> Set suspend_poweroff when the controller has a power domain, as on SM1,
> so that suspend enters L2 even when D3cold is not possible.  Without one
> (G12A, G12B, AXG) the generic code keeps the link up unless D3cold is
> possible, and otherwise runs the same sequence; neither case is tested
> there.
>
> Send PME_Turn_Off through the apps_pm_xmt_turnoff bit of PCIE_CFG0
> in a .pme_turn_off callback, so that no outbound iATU window is needed
> for the Msg TLP.  Bit 12 is apps_pm_xmt_turnoff in the description of
> this wrapper in the Amlogic A311D (G12B) datasheet, where bit 7 is the
> app_ltssm_enable the driver already uses.  I have not checked AXG.
>
> Fixes: 1f8607d59763 ("arm64: dts: meson-g12a: Add PCIe node")
> Signed-off-by: Igor Velkov <iav@iav.lv>
> ---
>  drivers/pci/controller/dwc/pci-meson.c | 37 ++++++++++++++++++++++++++++++++++
>  1 file changed, 37 insertions(+)
>
> diff --git a/drivers/pci/controller/dwc/pci-meson.c b/drivers/pci/controller/dwc/pci-meson.c
> index 627470c83bb5..5de3833ab553 100644
> --- a/drivers/pci/controller/dwc/pci-meson.c
> +++ b/drivers/pci/controller/dwc/pci-meson.c
> @@ -9,6 +9,7 @@
>  #include <linux/clk.h>
>  #include <linux/delay.h>
>  #include <linux/gpio/consumer.h>
> +#include <linux/of.h>
>  #include <linux/pci.h>
>  #include <linux/platform_device.h>
>  #include <linux/reset.h>
> @@ -27,6 +28,7 @@
>  /* PCIe specific config registers */
>  #define PCIE_CFG0			0x0
>  #define APP_LTSSM_ENABLE		BIT(7)
> +#define APPS_PM_XMT_TURNOFF		BIT(12)
>  
>  #define PCIE_CFG_STATUS12		0x30
>  #define IS_SMLH_LINK_UP(x)		((x) & (1 << 6))
> @@ -401,9 +403,22 @@ static void meson_pcie_host_deinit(struct dw_pcie_rp *pp)
>  	meson_pcie_power_off(mp);
>  }
>  
> +static int meson_pcie_pme_turn_off(struct dw_pcie_rp *pp)
> +{
> +	struct meson_pcie *mp = to_meson_pcie(to_dw_pcie_from_pp(pp));
> +	u32 val;
> +
> +	val = meson_cfg_readl(mp, PCIE_CFG0);
> +	meson_cfg_writel(mp, val | APPS_PM_XMT_TURNOFF, PCIE_CFG0);
> +	meson_cfg_writel(mp, val, PCIE_CFG0);
> +
> +	return 0;
> +}
> +
>  static const struct dw_pcie_host_ops meson_pcie_host_ops = {
>  	.init = meson_pcie_host_init,
>  	.deinit = meson_pcie_host_deinit,
> +	.pme_turn_off = meson_pcie_pme_turn_off,
>  };
>  
>  static const struct dw_pcie_ops dw_pcie_ops = {
> @@ -429,6 +444,10 @@ static int meson_pcie_probe(struct platform_device *pdev)
>  	pci->pp.ops = &meson_pcie_host_ops;
>  	pci->num_lanes = 1;
>  
> +	/* Genpd switches the controller's power domain off in suspend */
> +	pci->pp.suspend_poweroff = of_property_present(dev->of_node,
> +						       "power-domains");
> +
>  	mp->phy = devm_phy_get(dev, "pcie");
>  	if (IS_ERR(mp->phy)) {
>  		dev_err(dev, "get phy failed, %pe\n", mp->phy);
> @@ -477,6 +496,23 @@ static void meson_pcie_remove(struct platform_device *pdev)
>  	dw_pcie_host_deinit(&mp->pci.pp);
>  }
>  
> +static int meson_pcie_suspend_noirq(struct device *dev)
> +{
> +	struct meson_pcie *mp = dev_get_drvdata(dev);
> +
> +	return dw_pcie_suspend_noirq(&mp->pci, false);
> +}
> +
> +static int meson_pcie_resume_noirq(struct device *dev)
> +{
> +	struct meson_pcie *mp = dev_get_drvdata(dev);
> +
> +	return dw_pcie_resume_noirq(&mp->pci);
> +}
> +
> +static DEFINE_NOIRQ_DEV_PM_OPS(meson_pcie_pm_ops, meson_pcie_suspend_noirq,
> +			       meson_pcie_resume_noirq);
> +
>  static const struct of_device_id meson_pcie_of_match[] = {
>  	{
>  		.compatible = "amlogic,axg-pcie",
> @@ -494,6 +530,7 @@ static struct platform_driver meson_pcie_driver = {
>  	.driver = {
>  		.name = "meson-pcie",
>  		.of_match_table = meson_pcie_of_match,
> +		.pm = pm_sleep_ptr(&meson_pcie_pm_ops),
>  	},
>  };
>  
>

