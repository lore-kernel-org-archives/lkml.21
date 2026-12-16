Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797411313;
	b=DLyhXUyyVpF3DASClUUxMUKGvRejNRfms/0XvWmsD8ObkQ6ceHfzuU2Y65CN75RCRDfY
	 wpvoFHqnT4O8OwApZYCcICI9y8oFCecKm6y4zBFdPFjCqAJrGO2AhfmolsGxnvUTQr2jW
	 ujusqclK0BjsZpbrktTStsgim32Yl3QQ0CHfOgo5OTeBQQj4MPxH9/x2gjF+N3AjO6Qll
	 k7UutJUyEiqC1C+KJr0xhSqNIV/gSodVrpiAyo04ngZqeydCAmLK9F9IyjAD8Y0R+THQU
	 ljJkDJhowncibpN/AzU7Ef6agJSJlKKjcb02tCQ0iRsR19N5djcjmTdKBZy8lXLu2oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797411313;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=wmi3pD4x7fU3L9X/Nwea7oK5Dc8ndYKkKFofp0tzbho=;
	b=MiwFs1ryy2DO7oKCTbJmon2MlBSw1ySarUkwMGu5Uul31y7Dolg9XMOqdMGJTGaEyQic
	 oYK67XoTmoUyT4AI2zx2BAQNAxoTZeKCveXnLdfESksBDvvVOBrNcLnUiMZLXt8Eova82
	 CQWXDxKuj+6BGfV6qppxW949NQuneJl3i3tNHBzz9lPeG6m1xzr+aRKNpqAeRbUhYTTMM
	 r0Z+gfg7nyLpDLWgWGWeeAIO1wRLl0v95Gu5Gj1/PAoNnOReUvap4QVqBHIQECfDnodgi
	 QhwDRb6URoK3FVMzk7+YkckKEIa41ROZqpu0bw5nOuZ9D23Qiq+upL6u7nrIbTPExrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QLSl0N14;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I61MfwzY;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91669606A322
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:55:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91669606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QLSl0N14;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I61MfwzY
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8B9Er972801
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:55:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=wmi3pD4x7fU3L9X/Nwea7oK5
	Dc8ndYKkKFofp0tzbho=; b=QLSl0N1444xiCzmoeB9793/HsvT8orDkL2E6VrST
	QPwNknE1AvAAHcU/bMUVKKfeF2aMJ2/lvxttvSFWN2vQL302ATkEyGa8oi8LnVib
	Pp6jal+6Di4fauGocDyl2ZezjrzWxt0Qs6aUf1e0Q7BJ4dj28geE/kr7hLzU9WHp
	4HRnF4ZFrlPNASPdxIhvTduWYAzREKlF+0fAzCQ47D4LQRbvQVLshqfxB5wOpCCF
	HQv3AZLqws1gbyY01clUlDKB5VW1Xhji5orTi2s0Th+tH/LiAfsAWpSr5rgXMNvv
	4xHgLm5qsu3vwXNA1xTNoiaDHznUxWA39+BYxeTr/qJ2Sw==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbqvjshj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:55:10 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b49dd1e77cso1539183a91.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 00:55:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797411309; x=1798016109; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wmi3pD4x7fU3L9X/Nwea7oK5Dc8ndYKkKFofp0tzbho=;
        b=I61MfwzYc5pmoq6L4RUhoclKiy3PRqfkKAz1GElXZNSRiJ6l/FMtkhqw+hqilEiCJP
         2CfEiFZkJPtnKzSgnecCfRFDIFUFZF9TZJH/Y9N7oVAypA2ClqloM7WgTYiO+2aD28wv
         ukIntKkVE5l4CZYvgvbOxyz5eGGjpBFcotBCRdI6nht3CoLLq1LTWo+vX8SssVQRtnjd
         Xmg/6fcxVdcYTS54E59QhHVdFZPKbebwQa9Szjp7273xsBi5fpTXQoG6+14Bsl1SbDqQ
         SemC/zGmUX/yBWXFzVFN7x4+4mA49otrm2wPDPG90hNGFtqaEOgQA53E5pEyLaqDPKC0
         fHvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797411309; x=1798016109;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wmi3pD4x7fU3L9X/Nwea7oK5Dc8ndYKkKFofp0tzbho=;
        b=e5ag2LlCsGsCcVvCVkFR0I9QYrHI5IKVs+mMuoqzvtPW3uvWsFPVq45pyh0ct9vEvo
         D4oZjPQOiLcTP3yVdnqq5mqMyDV31XUlF40q+wG2mx9tydeLn4F0IJb9+HffUt7xB9FG
         HhF11fgKr0sW/5hoWw/vviz1JWT5VhsurIe4xUGEn05gcF6AQi6yv1GPUEM84s8KcDbL
         71g72xfbNEUrc3dTFGVDdWti90/ezNz4RWcv6/PipWt108cV4Fbq8AKu3aP+zFoVL9TK
         jjapTZ3VQGrD652SiqPZCfZo1ik/se6y+8UbfYE8Am573AW67h1ZsZMrGcLS5Z5QApLw
         66cA==
X-Forwarded-Encrypted: i=1; AL+hErFxrStblM9YAkGF+3mcdGKGBOZ7lXd08v4ey/uPO4uzJkSvXBWTXj1d3FyTvQpL1XdSNWlDE+PBA+QiGjw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHiBiak38QV88NbtcMFcnQWqFYOH3d11VUegK8LAHhRw3jxIrxk
	4/2fTLHat1/8gnuQAJDvX/CnqAiBbmxgpdovEV4piDDJd1qbYZLa6euSGE0ZYnqxHD8OJ5cNyIv
	4xtPUclImdnBG3ytb5U9o/OB8N+C/u8qQGbKwtwWBre0NbM/S+rp66EgMY0z2WrWv/A0=
X-Gm-Gg: AZFdTZe8D0cGCmpKvyBT4KYRQb273Z491CRpxGDL6Hau7rZmGnzzsQYbOIfSLpfB6Et
	sCT8sNx6HnttPqSpUT6UptLikR53154x1CCpA6u0ZrRusPZxZZp5H0W6y5EmP1ffCrEUNJU78/N
	YUrzBIDAEb81AXBbfctO8X7YpcD29uvQW3E7Pd/6ez4FxAEJPFaq25fQFEm92nDaQhRW3ttJ4BR
	YRzm0nkwNfbq9V3Zjz9H2yarBrpwMP2Fa2r93mYgrtRo22L6vVhUu5d+5g8RWmVhdhv2o8tumpg
	U36Tl8Cv52OQoqzRZfP6BsDNx+CJFp4Mk6lVXVuO60Sfz7SpWNss4Sgj0dQgXSKKtJ91X9TBw+w
	jI1JEPJX7UJPEfWELesStR0VEiymtYITjO3Z3k8FW9qSN80DkZvldA1qHnq2Q+Zbe9Jhko648Og
	==
X-Received: by 2002:a17:90b:390e:b0:3b8:7384:e2c9 with SMTP id 98e67ed59e1d1-3b9461864a5mr1949208a91.54.1797411309317;
        Wed, 16 Dec 2026 00:55:09 -0800 (PST)
X-Received: by 2002:a17:90b:390e:b0:3b8:7384:e2c9 with SMTP id 98e67ed59e1d1-3b9461864a5mr1949177a91.54.1797411308622;
        Wed, 16 Dec 2026 00:55:08 -0800 (PST)
Received: from oss.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b93531d3d9sm8622981a91.17.2026.12.16.00.55.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:55:08 -0800 (PST)
Date: Wed, 16 Dec 2026 14:25:00 +0530
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
To: Thomas Karpiniec <tom.karpiniec@outlook.com>
Cc: netdev@vger.kernel.org, Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Russell King <linux@armlinux.org.uk>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S . Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Choong Yong Liang <yong.liang.choong@linux.intel.com>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Coia Prant <coiaprant@gmail.com>, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Subject: Re: [PATCH net v2 3/3] net: stmmac: qcom-ethqos: enable 2500BASE-X
 in integrated PCS
Message-ID: <ayJR5K6ZlQz1nnXH@oss.qualcomm.com>
References: <SJ2PR11MB8401F5C3A075DE2A0013E063E4872@SJ2PR11MB8401.namprd11.prod.outlook.com>
 <SJ2PR11MB84018DBB1F18F07D79DBC5E3E4872@SJ2PR11MB8401.namprd11.prod.outlook.com>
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
In-Reply-To: <SJ2PR11MB84018DBB1F18F07D79DBC5E3E4872@SJ2PR11MB8401.namprd11.prod.outlook.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzNSBTYWx0ZWRfX+IQ+K8Z3ujSy
 s+IlszDmcZONbO88Ues0J1TIvhcmrIrUkA7HAELTmlIoLbNMqKMpAQErLAmwUX5RBlYDMIJAvp3
 iZu98jWxj8VxqkGG4gW1gOY0/FlAlmM=
X-Authority-Analysis: v=2.4 cv=bb3+w+PB c=1 sm=1 tr=0 ts=6b2251ee cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=NEAV23lmAAAA:8 a=VwQbUJbxAAAA:8 a=1501eW_XAQY_k9SjNJ8A:9 a=CjuIK1q_8ugA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: grnJJCDhCbn2tHRd_qi-2vfIu_d1UQ_O
X-Proofpoint-GUID: grnJJCDhCbn2tHRd_qi-2vfIu_d1UQ_O
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzNSBTYWx0ZWRfXzXBiKiS1TbwJ
 q8taRkorDXX1HSfkNlZXSLBTkCLc46B0Bhgy2ndXVwTLHbFhn7SM3do8gAfqZLNUwEzq1wOFc8S
 AD/bxmORnl/cnEp9cncz3SmsJ5/UgQNswLd8tM4XwcgoYhID+dkYlmN6tfp8rr3FQukgLnfmIal
 kFHWIpMfitPkV3VAuMnfJ7xJ4eAI88nDPXh1NCf2366LAWy4muNcNO1s9NKuG4BWxKZP9YtY7o0
 pDXl+xUpkCbG/nKizPe5voze4y1syNnHsmy/KK4kgzD5/A/6PC1UylK9VsJ6t9acH1bslKCNwip
 lBtkAfRsoaaWV1V0+Koxetv/QIbW0150G52np05U6Fw7lM4j9zLdjOk8aK7oVxmcUb+74/0XE5t
 KPRzi/eYMx+NhNNbq2Qm1+5eJqyxB4RxpsODt8iXGrDlNTN+pwcgolIkFZwRosng7vHpkl2w47W
 JLppT1AgyWehMIGEd0w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 phishscore=0 bulkscore=0
 priorityscore=1501 adultscore=0 malwarescore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160035

On Fri, Sep 18, 2026 at 02:50:56PM +1000, Thomas Karpiniec wrote:
> From: Thomas Karpiniec <tom@wendy.sh>
> 
> The Qualcomm ETHQOS SerDes supports SGMII, 1000BASE-X and
> 2500BASE-X. However, the integrated PCS only includes 2500BASE-X in its
> supported interface bitmap when the platform sets
> STMMAC_FLAG_SERDES_SUPPORTS_2500M.
> 
> Set the flag when the optional SerDes is present. This allows stmmac to
> select and configure the integrated PCS for 2500BASE-X and, once its
> interface bitmap is propagated to phylink, preserves both the
> lower-speed SGMII modes and 2500BASE-T.
> 
> Fixes: 61e9be0efbe8 ("net: stmmac: qcom-ethqos: add support for 2.5G BASEX mode")
> Cc: stable@vger.kernel.org # 7.0+
> Assisted-by: LLM sparse
> Signed-off-by: Thomas Karpiniec <tom@wendy.sh>
> ---
>  drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> index ac7d6d3e205a..0e07225a70ca 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> @@ -786,6 +786,7 @@ static int qcom_ethqos_probe(struct platform_device *pdev)
>  		plat_dat->host_dma_width = data->dma_addr_width;
>  
>  	if (ethqos->serdes_phy) {
> +		plat_dat->flags |= STMMAC_FLAG_SERDES_SUPPORTS_2500M;
>  		plat_dat->serdes_powerup = qcom_ethqos_serdes_powerup;
>  		plat_dat->serdes_powerdown  = qcom_ethqos_serdes_powerdown;
>  	}

Thanks to Loic for reminding me about this.

For the past couple of weeks, I have done a lot of experiments on the
two Qualcomm designs using an integrated PCS: Lemans EVK (same as
Thomas, with the QCA8081 PHY) and Lemans QCS9100 Ride R3 (with the
AQR115C PHY). As mentioned previously, this series as-is would still
rely on the glue to "fix-up" the PCS. So my experiments revolved around
trying to get rid of that dependency.

The main problem is that the two PHYs handle SGMII in-band AN
differently. Both boards use the default MLO_AN_PHY, under which
phylink passes PHYLINK_PCS_NEG_OUTBAND to the PCS for SGMII.

QCA8081 (Lemans IQ-9075 EVK):
- The PHY driver does not implement inband_caps()/config_inband(), and
  SGMII AN remains enabled on the PHY side.
- The PCS therefore needs ANE=1 for SGMII, whatever neg_mode says. When
  I made ANE follow neg_mode (ANE=0, SGMRAL=1 for outband SGMII), 2.5G
  -> 1G broke: AN_STATUS showed link up, AN never completed and no
  traffic passed. Setting ANE+RAN by devmem restored it immediately.
- 2500BASE-X works with ANE=0. This matches the Sashiko comment on patch
  3: pcs_config() sets ANE for BASE-X without TBI, and the glue clears
  it again at link up.

AQR115C (QCS9100 Ride):
- The PHY driver implements config_inband(), so phylink tells the PHY to
  disable SGMII AN.
- With ANE=1 in the PCS (current behaviour), 1G -> 100M breaks: the PHY
  no longer sends a new control word, so the PCS stays at 1G (PHYIF speed
  125MHz) while the MAC is at 100M. An AN restart in the PCS doesn't
  help. ANE=0 + SGMRAL=1 works - the same setting that breaks the
  QCA8081.
- With managed = "in-band-status" in the Ride DT, phylink keeps SGMII AN
  enabled on the AQR, the PCS keeps ANE=1 and the speed comes from the
  control word. 1G <-> 100M, boot up at 100/1000, link toggle all pass.
  However, two issues remain:
  1)While the copper link is down, the PCS keeps the old link state and
    speed. On every speed change the MAC link first comes up at the old
    speed for ~40ms, until the PHY's new SGMII AN takes it down and back
    up at the correct speed.
  2)On administrative down/up, phylink_mac_initial_config() in
    MLO_AN_INBAND uses pl->link_config, which still holds the last
	resolved interface (sgmii), while the PHY is back at its attach
	interface (2500base-x). config_inband(ENABLE) then enables SGMII AN
	in the AQR's 2.5G system interface config.
- I also uncovered a random downshift problem with this board + PHY
  combo (PHY negotiated at 2.5G but then it downshifts to 1G).

I have a couple of extra patches that could potentially allow us to remove
the glue interaction with PCS entirely, but they are still a WIP:
https://github.com/ayaan-anwar/kernel/commits/qcom_ethqos_integrated_pcs
(disclaimer: commit messages may contain LLM slop.)

In short, I am fine with the current series if we accept that
qcom-ethqos still needs to fix up the PCS configuration after phylink.
It at least resolves an annoying user-facing issue where Lemans EVK
reports support for just 2.5G and doesn't negotiate to lower speeds on
its own.

While this problem is trickier than I had expected, I plan to continue
to work on it and see if we can properly fix it. Happy to get any
inputs from anyone here, since it's entirely possible that I am
overlooking something obvious :).

	Ayaan
