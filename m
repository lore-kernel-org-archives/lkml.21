Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798046548;
	b=2nkQljCLs9k0uTcDs+9i/KIaRI2sj6AHgG3vbZ+SnlaB0JJdVO+g8gXej3lQZrUNbp5F
	 n5bpwCSzK03847Y7rJJAdWkxPx4jH3PN9ucwdAlEuZ+flSx01uatd+sZfvOtJtB9kONwm
	 3Gsn1WnAjCfei6kOn0Z6XnaXMrHHFZrPuVAXOwjPlaKD+rF9pf3DDx8P1KuYFK1aPhZAV
	 BDBTmUGXxjI3g2sndN2Svuskv9W/SfNpqePMI3kwC4iDh44I8b5zfLcKIt8QouGHAnBnn
	 PXQiw0RmA+SpQuMk9qxtxr7p5Xp5K2hseCRg9UMi9htWhsPUTc/WLXd/k8Ge4yLkj1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798046548;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=lJ9/+hlAN3Le6oMPCPOhMhYHZ7Fj2+WM3ZWBavVnAIA=;
	b=GCmEQoPMtzt4PWfifp+HEr2l1k+uwCP5bvXXBtUk2B2Fod4i7d8EGFyMTKkRJxm0d6xT
	 uB8wnTrK5gUnfe7Zj/ys9btCKBVdeazEUeXk+NmgfydP8d2j2JYwx2uMUCxrprEnUsTU1
	 +UoGgleH8h+2Glk3R0BH83JnOUuzmx2IjUrjv1UKLnUSPi28Ms4FbGUO6k/Y6VLKUzcHJ
	 3dpZ1SXp1PkMQiJE6FBlVhslRRKfgBND5I8hWC87tyjHhQ/ko2TsPmvGB3VVLO8XtnziO
	 idRkXYD+NsK0t/axXTpRf5RLzouxBtpbgU1MG7sbtu1qdDufHwM/9VkkFRoKdAhZ4og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TOcVUKkz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B5u2DCHM;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D17F6606A333
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 17:22:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D17F6606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TOcVUKkz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B5u2DCHM
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNFpYaY4119648
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 17:22:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=lJ9/+hlAN3Le6oMPCPOhMhYH
	Z7Fj2+WM3ZWBavVnAIA=; b=TOcVUKkzZw9/nrDj1Wq6BpNQ0IA4CDMVwDgGY8bt
	xxe+Jja3q8xT8VHwWzLfErXPEqSxk6GV+GEhR1ckgPNKG1YpyPWQ9TJOxbYxiCfU
	YQt1976DXBQ34s5oDbm6+RBJ7BWtk3aoiKZ1av+StPYhGA8EpeJTiHUYikOCKbD2
	kzdhhyB7zG8KvHlqmZoIsUR3pBzsJkr/d6KTLuGOYL88Hj3DaVuJrl1qWBZ14VBq
	nVTyDDS6h/YQTKNd6BkU9QayTiingnXK5xB0MRfhbKHV2/UsDrl8Os+Y+zK4YXRO
	i2xE8sHHum01X0UZwAT3oScJ7g3EB01GH6Rk3vlvhwTaLw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrb3yspdm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 17:22:27 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94d50bd21f9so374836585a.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 09:22:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798046546; x=1798651346; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lJ9/+hlAN3Le6oMPCPOhMhYHZ7Fj2+WM3ZWBavVnAIA=;
        b=B5u2DCHMoGB1rWQnS1JUTZPIQa5Ov10q3uEqeNNlTmS73hgX9ozXtGo8Qc5EY1W9rk
         sS2xzGrousKm/PYf99aL3HAs8eKl8Bo2X1bw7PgxQp5z6xXcwAmWklZ1AzeQMUs2WflR
         mxr+Ow5EGavTyHy3blIjIjjFEWHnQaxECdJhBO9gVFPw/vyKKonrOW3Wjr8UCUZ8DADT
         qW6FaDlywkMCZHPBlqLLbkSW6rmm2ynuDvMnJtmnkt4COIc/fjIqMIJv0P2ozYst83GN
         ga/Yz+LGinVThIaUI9EH0aEkAuseVKZ9voNaIQKEpsILnU7DBobru7unIdwZAjDEXwA8
         kchw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798046546; x=1798651346;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lJ9/+hlAN3Le6oMPCPOhMhYHZ7Fj2+WM3ZWBavVnAIA=;
        b=CH6rm4d+Q/W+6zEc7Yk2lPcQlaGIWc9QpsnT9ThxJV4nfOeZl2q03Gh5SHhWbRfxMz
         GUUiid2Ndnm1USGeQ743AUzuRMSjC6OSFna8Wvj3jffElZnB7SDonEANxtghen8zGeTQ
         NYaFiRQcL+idWtL3veD9ELKf3SHLdQcxVnMQI4PxGXmU2dgq8iJR6BUVf+/FRlilDIeu
         1VECWqeb11WZnCAmMvDeJDt0hPsBLhXnVji+WfJ5fuxVg712TilvYoj34wwYuUm3HB6+
         mrqgmBb+nObVYaPsdRxDz8TP4pcKKgmHzgRh5hUtFfwYFZ9bYRbdFhoukptded7XB/RM
         XUAQ==
X-Forwarded-Encrypted: i=1; AL+hErHi+TVRZy8iLGQRQjPlaq/Jbv2uiwGhjvms2jsSPOBeNYbDgvR/tzFRaboCYrNO0QAAHO3krehZ10L1ZmE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHfXy2bKEDn1wxrmyFjLwgBRGxXHqyiKkbTjFcwfJCT4kLlKjx7
	kIbm0zlpPSeQbkyXkyoBmjmmRMxlnij0OQi95aHeFTzeABW1LhliawtRZPXKL83iGb/0jh9U0V6
	+YraWqRfELfqzEDs3AlsxDlJ049tDaYwSwbV5Oo2A8Pejpgdi7s6N4xKv1iE6qNpvk9g=
X-Gm-Gg: AZFdTZeZyuyN2txzQfnDpsjtJjcQKCgpSB0C7QBrd39fAm9mv4HgFDrM2fk/wducmVm
	+850aiIYy7A2Pw1c5xi9AVteycuPJl7DUXAokO9o75rl6z2+O6cBDVjtRy6syzjAqndrTeq2kRF
	fYcSI3cFs4JjRED0XCjJg0/oGBJlyqzp0KDubk7/v0fAtX40W2BAiyKuxeE8+nZbeMReDvYWYVU
	8OSd+ath+0MtrXeGdc2sZ/VNSxuJ6VKVQjMx5S36Q1idUYxnBKxxX0NdH9NOxzq+/5zBGgBm6oR
	pohvyGQbfzjkrkpZYr4XhodJwYa7elgMgLQcSYqpZpJGU7Bx9LpaOVU0K1uJDXo+ls03XctW3x+
	8pK9SZQYRotxni2U7cHBhC/Xn4G2Q6WJFO/Hpw15+AyATRW9KwM0D+3SuIsj/KQuJGq+tmymGGD
	U=
X-Received: by 2002:a05:620a:2848:b0:94e:5f64:c994 with SMTP id af79cd13be357-9562c9bb853mr1077002285a.47.1798046545884;
        Wed, 23 Dec 2026 09:22:25 -0800 (PST)
X-Received: by 2002:a05:620a:2848:b0:94e:5f64:c994 with SMTP id af79cd13be357-9562c9bb853mr1076995285a.47.1798046545287;
        Wed, 23 Dec 2026 09:22:25 -0800 (PST)
Received: from localhost ([130.25.106.143])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13c5eb94asm7271440f8f.43.2026.12.23.09.22.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 09:22:24 -0800 (PST)
Date: Wed, 23 Dec 2026 18:22:23 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Serge Semin <fancer.lancer@gmail.com>, Andrew Lunn <andrew@lunn.ch>,
        Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        Richard Cochran <richardcochran@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Giuseppe Cavallaro <peppe.cavallaro@st.com>,
        Jose Abreu <joabreu@synopsys.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Eric Dumazet <edumazet@kernel.org>, Heiko Stuebner <heiko@sntech.de>,
        netdev@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Zhangfei Gao <zhangfei.gao@oss.qualcomm.com>,
        Jitendra Vegiraju <jitendra.vegiraju@broadcom.com>,
        linux-rockchip@lists.infradead.org,
        bcm-kernel-feedback-list@broadcom.com
Subject: Re: [PATCH RFC net-next v2 09/11] net: stmmac: qcom-ethqos: Support
 external XPCS
Message-ID: <aywDTwRkzwSJcCsS@lore-desk>
References: <20261222-qcom_xpcs_nord_emac-v2-0-8c0578d96f8a@oss.qualcomm.com>
 <20261222-qcom_xpcs_nord_emac-v2-9-8c0578d96f8a@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="NieVKY1vO2kAtWpx"
Content-Disposition: inline
In-Reply-To: <20261222-qcom_xpcs_nord_emac-v2-9-8c0578d96f8a@oss.qualcomm.com>
X-Proofpoint-GUID: pQDBeR1rDIO_1LfILxKdpvstSLVnt7Ir
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA2NyBTYWx0ZWRfX2yKbGqdcQ56B
 TBkvvRdx7wcol+vkO3KwYQ6HtKaAz9/FHrHqfwyWmwVi5ESNarWQfM0KK0Ysd1odDD4wE+SwYQE
 b3uzsyOqwMaZhEPGGTkg3Xpv3Xjwpg0qXnw/5eFX7in9eUW645Bfyu3jkPV1PD8ZFH/MUwiPDFI
 xifBrLYQhzhVU2ML53X8eD7oCl6v+bEwveS2yxfQmOLXRPsIk0W0jXprqNJbGkDjhBq99DeH6az
 pWS6OFOohMXEnpzqq8zYmOwQL29+7ZJUbplIko1k+2DXwgYKqVzA/55IPVCFIDNeUAxyqRMrwpB
 I6BOt/DUAZNor/8O873S0P4eFakD/mj3xfTXo7C+ggAumzAZUf57nCMWgieY4ag2FLujnVWIe31
 F8JlY2Cx09ruLYsGmamCCnndOnDip1smxST24dgrhb7dwhadL5hgJqKhAMM87R9bUZopX4JDn8V
 8I4umnReF6hVtDsSMNA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA2NyBTYWx0ZWRfXyT2yhAqQOkkD
 jfws+lAbzonKzKBWkszFbwEP+VuuhEQe90+UBjGU8lx8zDDN7eX+EAMaleEy6JXZdp0RUO7yyoR
 kozbtFkBw1sp8uLrzOiyQTTR/wWj8G8=
X-Proofpoint-ORIG-GUID: pQDBeR1rDIO_1LfILxKdpvstSLVnt7Ir
X-Authority-Analysis: v=2.4 cv=c78+0h9l c=1 sm=1 tr=0 ts=6b2c0353 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=S00WxFU/ru2S6GfaO9xsmw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=jV6hWrzWnG3n0aLDe54A:9 a=CjuIK1q_8ugA:10 a=w9IuGzZL_JzChWB9GSEA:9
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 adultscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230067

--NieVKY1vO2kAtWpx
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> Add support for an external XPCS, following the Intel stmmac glue
> driver.
>=20
> Resolve pcs-handle in the PCS initialization callback and create the
> XPCS with xpcs_create_fwnode(). Destroy it through the matching exit
> callback and return the phylink PCS from select_pcs().
>=20
> Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>

just a nit inline, fixing it

Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>

Regards,
Lorenzo

> ---
>  .../ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c    | 45 ++++++++++++++++=
++++++
>  1 file changed, 45 insertions(+)
>=20
> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/dr=
ivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> index d24509a4b4d7..a5f0be3dbfd1 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> @@ -5,9 +5,11 @@
>  #include <linux/of.h>
>  #include <linux/of_net.h>
>  #include <linux/platform_device.h>
> +#include <linux/pcs/pcs-xpcs.h>
>  #include <linux/pm_domain.h>
>  #include <linux/phy.h>
>  #include <linux/phy/phy.h>
> +#include <linux/property.h>
> =20
>  #include "stmmac.h"
>  #include "stmmac_platform.h"
> @@ -869,6 +871,43 @@ static int ethqos_scmi_setup(struct qcom_ethqos *eth=
qos,
>  	return 0;
>  }
> =20
> +static int qcom_ethqos_pcs_init(struct stmmac_priv *priv)
> +{
> +	struct fwnode_handle *pcsnode;
> +	struct dw_xpcs *xpcs;
> +
> +	pcsnode =3D fwnode_find_reference(dev_fwnode(priv->device),
> +					"pcs-handle", 0);
> +	if (IS_ERR(pcsnode))
> +		return PTR_ERR(pcsnode);

I do not think we need the check above, right?

> +
> +	xpcs =3D xpcs_create_fwnode(pcsnode);
> +	fwnode_handle_put(pcsnode);
> +	if (IS_ERR(xpcs))
> +		return PTR_ERR(xpcs);
> +
> +	priv->hw->xpcs =3D xpcs;
> +	return 0;
> +}
> +
> +static void qcom_ethqos_pcs_exit(struct stmmac_priv *priv)
> +{
> +	if (!priv->hw->xpcs)
> +		return;
> +
> +	xpcs_destroy(priv->hw->xpcs);
> +	priv->hw->xpcs =3D NULL;
> +}
> +
> +static struct phylink_pcs *
> +qcom_ethqos_select_pcs(struct stmmac_priv *priv, phy_interface_t interfa=
ce)
> +{
> +	if (!priv->hw->xpcs)
> +		return NULL;
> +
> +	return xpcs_to_phylink_pcs(priv->hw->xpcs);
> +}
> +
>  static int qcom_ethqos_probe(struct platform_device *pdev)
>  {
>  	struct device_node *np =3D pdev->dev.of_node;
> @@ -956,6 +995,12 @@ static int qcom_ethqos_probe(struct platform_device =
*pdev)
>  	for (i =3D 1; i < plat_dat->tx_queues_to_use; i++)
>  		plat_dat->tx_queues_cfg[i].tbs_en =3D 1;
> =20
> +	if (fwnode_property_present(dev_fwnode(dev), "pcs-handle")) {
> +		plat_dat->pcs_init =3D qcom_ethqos_pcs_init;
> +		plat_dat->pcs_exit =3D qcom_ethqos_pcs_exit;
> +		plat_dat->select_pcs =3D qcom_ethqos_select_pcs;
> +	}
> +
>  	return devm_stmmac_pltfr_probe(pdev, plat_dat, &stmmac_res);
>  }
> =20
>=20
> --=20
> 2.34.1
>=20

--NieVKY1vO2kAtWpx
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaywDTwAKCRA6cBh0uS2t
rP77AP9m5gjsd9Z1z2W0WfmUDhPqXCq5+fuH+YoIHOhS91U0VgEA5wukiZzSiYxP
9icBzmIAGwFz6ZVjD0oHhwL8bGcDuw4=
=3//p
-----END PGP SIGNATURE-----

--NieVKY1vO2kAtWpx--
