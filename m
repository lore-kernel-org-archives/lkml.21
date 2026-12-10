Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.140
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796922627;
	b=oUa62Tl1zq2O3toJa8WfUDK4TRkKyYLsjk6uFTBSexuxu/sjFWSmp9InGNmiH3fOzlY6
	 6BhoNE1VpOCg27J7VFr9ec/Lrp7g1xDkVBWqroPfECPKKIoV0vIQcGvmlgt825rH9y69M
	 4BJ0DYNv5pcjYElOnYPsLThdk3GxLdnY/337sG+fMJQXUYp3/TE9g9Q9a7bs3NjyksVnS
	 M9VD/NyQHjSQwLYfd0M9TQ3Fzexpk0G3YjUanO4UvvUx6em5lMFEkPvauDbfcnbWPfhZ1
	 G7bUDlgTZGy6lx2eoTzzkOdsyklOH94/FPetdRMRZyCm0lHkuvpOaNDoPNZTURsxnUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796922627;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=1i/IkoScnReDKMIa3gxBqZ4K9ZEXW8Z30y5dFf+g6XI=;
	b=A0LXirmHMZCSkrhfF13Hec2plzsPysHWSQoLKf4XpYmG+QpmiWY13pbyiyuGjfDzpl+V
	 bi1RWJMi7k6Y90KN8WycuEbGJ+ELRdDIq0Ta6eIS4iKRI+SLnSsP4TJyIkm3MYuHC+jDf
	 b8fN3jcQfOzOm1asalGAvK9fJMcg2lmSpC4qSJqpTrPFOmq+B1HBon40JQWf3DFenP7ZT
	 rr571AjagGCFiKY/m/z90XBllsqCpbnewFwXdJgDbqWkPsUPn9xOQYnRl9MDdTu9UhxOg
	 /AC9BkdAVOkOuoZcB4r17ACWHZFa++JS0NsSpOy5x0pkkC11vlpw6zppdaULF/X+Wuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=glider.be;
	spf=pass smtp.mailfrom=glider.be;
	dkim=pass header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=fehyUve6;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="fNKC+/cp";
	arc=none smtp.remote-ip=202.12.124.140
Received: from flow-b5-smtp.messagingengine.com (flow-b5-smtp.messagingengine.com [202.12.124.140])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98E05606A325
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 17:10:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98E05606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=glider.be
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=glider.be
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=fehyUve6;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=fNKC+/cp
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.stl.internal (Postfix) with ESMTP id D4A0E1300D74
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:10:25 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Thu, 10 Dec 2026 12:10:26 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=glider.be; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796922612;
	 x=1796926212; bh=1i/IkoScnReDKMIa3gxBqZ4K9ZEXW8Z30y5dFf+g6XI=; b=
	fehyUve6gXJv+h9MdiWGrEz84fB2780rexEoOuVKtVQSlMdOVctrCSU5sgnzHLo8
	U+g1qqogts53WNBkfTTS+DLlOGmcfezTruPE1IU14WEVN6hZiTT/aJrw5DC64H6F
	w2haosqGqZn2rHXL0jOeJkyhhxdVB74fbgHFV6cD1gadcY0WlcfXs6SwSyvlCm3Q
	sllzPSh9aKghsut4oWyoz+qIwjMPi+NHnAkhGVnNBR1pBfwERcpVKWbE9GSovo7R
	I5JYFLEtxBz7fxpdnE1p+zY+QB3+ZTCjXcR8aPoMm3Ps21iatppeY3cJzopafRjW
	z9SYCKUpg0lEdO11v4k71w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796922612; x=
	1796926212; bh=1i/IkoScnReDKMIa3gxBqZ4K9ZEXW8Z30y5dFf+g6XI=; b=f
	NKC+/cpnuAVBt5dpJB9ZhzlsxbkuabilgOsU8SGKJjnX/UjPcaz4s0eGfMolJxrS
	iKuuA3qm9Y5CKlbwPj1O8XCsGr7k8wEmESO8rz50lavx2rs7jiwYB/1iI4ao8bB4
	VZZ5K8495iAXk2czaYVj4HSc5C4a6nJoaCgGxPqfDGz/NxyLmI9Mi6rTMAVH1dtI
	aO1HJ4OBwDzPOGm6LrM+IaAeO/qJeA+xYsGvotstgB17W9O6eh+5yKG+A4bIdubs
	9SJDHQCfUzcBmRM1J5G9Kf/CkZK2NPEnL64L3NM8WCU53pq1Mjx4hhzD+usK4/lX
	mK256pcA9a5trmOSaQFcA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=glider.be a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796922612; d=glider.be;
	mf=PGdlZXJ0K3JlbmVzYXNAZ2xpZGVyLmJlPg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:Y4mq1KZUQlrblPvtVLDlyxdktfXJG6c4Dh760Bo0Eu6XHgJ
	fEJRr4DvGdkXqgxyOQIywKkxIoH4MQZh/2+AI7LnkrU5Ff/QLKW/JB4CvVBpvoEW
	WHPOE9Ai9E61P/5TsUd+ebg1gWK7h+S/+snyIdukB5exgRFtj+JsknV8qzHVbAoo
	6Y5de/+rxL1Io2MeQeycCkDins2EYyyNcO5K7HGHSIpGjp4ZQr6CRbGXqgt12Bhp
	+Dw1p8Hxu0vkzW5BBUyUpjqV3JVgzNmoxJjXIa4ec+n+mSEZQQdtJ7Uo1U81w9bv
	vPkUmPxD+28MkQuHgL/XUEzaBmB6Jm19kcWEyfQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:wfEf80GrzSgeMVMI8vokO3nHkxjtwrO9sFsLs1RL8Go=:dY9J1CM6n7vI+iNiNzzp5it6dl4VJaR/oaHJ2zUMyU4=;
X-ME-Sender: <xms:7NwaaxjWWWmBD_wa5wPgwD97dNrSISj3IQxwmDWS2oxpCh3SEmidbA>
    <xme:7Nwaaw2MSJtBVlWt4VHXGCakuZq7Pa1rpdC8jBRj9XuqkbRqKQz4aEmfitnejsBYV
    2P-v5IUxauZpEf63J6wF9nndZ4AoVw8CwFkSh8XMy6BgF1h2WIGCLDp>
X-ME-Proxy-Cause: dmFkZTFosIuxlHzYnRBB8pZ8S91lRFezzF3E8/OxSKWHbN4iLIf/R9N6qEKTmqnq9kCC4I
    GQEAkYud4+UujUWk27TBZUQ5HvjpJ9R0VE0XSauc5plSrAhbpt110vTB0ym9cKsmglofHw
    8CC3+7t6Xxhi+D1yX9kQb/7E0WySXPRpcMiLfViOA9kgQLf8UB+TgxD/gp+CQbxY0FkCHh
    o216tDkWHB0LLXNNG2WWou/lRzR8J8K5dRjwIoP+X8r+pVthY/VzTCZ6m5nE4LrPmnkzRz
    279G5ek3VSkEX7ugAoPluqHjyWsHcKQOFbCzK7VRz6Q/QjfgqKQfK3Jp+2RiPQa+/5RQaB
    KqNJJCDQwnzrxfzpZhcVzISq+72KmBhGs2ZUBkg9mud6bWoIjmXLrU01Ysid/EocrK77jk
    PcCz6PGZ8j9ZSPsdE2xMT3MtEzPKiRtazqVnbLiHlk3wngom2ZkA4jHQdkQFF/ZA5J1V3H
    NZ96cDeQIQnL1BwWN8WwXMX04257bRzSsbzZfq38ZWqnfwKCT/qQ9x0qya6B1cTVYnM6lz
    PMyR07th8if1Gtgf/qXRFqUyiuJuQwd4NarMPElgu1NzqHAbnrGiuu2Xq6S4Lc7TkG+IFY
    8WEL2M4G5KvtOiIvMRunsileJiMepzEi1e7F+NTni/THHbhH/71hR7G+eAnw
X-ME-Proxy: <xmx:8NwaaxSIp1Z2BwgdD1Mivzos2D5qnMnnc63L4adLshP3ocYV9E2frQ>
    <xmx:8Nwaa7Ovc096l0R6Ulm7OtR62TlrLbR7XebdPyvOCTfzkQIR94jcpg>
    <xmx:8Nwaa8Tk3ssVFh9w4-WnTGTecIO90tWfF09Spt1ka87gPSqPqx-X7Q>
    <xmx:8Nwaa2_WVwLaGDBuiA9LFliBk3L115Qncw-ExmWcELWcBzpzxVd_6Q>
    <xmx:9Nwaa_tR_906bE8HZWWcuT5s1pnwJfT1haJ93dB-NJwe_2MdVBEqZ4YX>
Feedback-ID: ia0f84a9e:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id CCE77F8009C; Thu, 10 Dec 2026 12:10:04 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: A8YGS35KSVus
Date: Thu, 10 Dec 2026 18:09:44 +0100
From: "Geert Uytterhoeven" <geert+renesas@glider.be>
To: "Marek Vasut" <marek.vasut+renesas@mailbox.org>
Cc: "Thanh Quan" <thanh.quan.xn@renesas.com>,
 "Phong Hoang" <phong.hoang.wz@renesas.com>,
 "Hai Pham" <hai.pham.ud@renesas.com>,
 "Yoshihiro Shimoda" <yoshihiro.shimoda.uh@renesas.com>,
 "Arnd Bergmann" <arnd@arndb.de>, "Biju Das" <biju.das.jz@bp.renesas.com>,
 "Conor Dooley" <conor+dt@kernel.org>,
 "Krzysztof Kozlowski" <krzk+dt@kernel.org>,
 "Magnus Damm" <magnus.damm@gmail.com>,
 "Manivannan Sadhasivam" <mani@kernel.org>,
 "Neil Armstrong" <neil.armstrong@linaro.org>,
 "Rob Herring" <robh@kernel.org>, "Tam Nguyen" <tam.nguyen.xa@renesas.com>,
 "Tommaso Merciai" <tommaso.merciai.xr@bp.renesas.com>,
 "Vinh Nguyen" <vinh.nguyen.xz@renesas.com>, "Vinod Koul" <vkoul@kernel.org>,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-renesas-soc@vger.kernel.org, linux-phy@lists.infradead.org
Message-Id: <85a0ab38-1ff8-4fcc-bedf-2ce07caab5e0@app.fastmail.com>
In-Reply-To: <20261201002008.413380-2-marek.vasut+renesas@mailbox.org>
References: <20261201002008.413380-1-marek.vasut+renesas@mailbox.org>
 <20261201002008.413380-2-marek.vasut+renesas@mailbox.org>
Subject: Re: [PATCH v3 2/3] phy: renesas: Add Renesas Multi-Protocol PHY driver for
 R-Car X5H
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hi Marek et al,

On Tue, Dec 1, 2026, at 01:19, Marek Vasut wrote:
> From: Thanh Quan <thanh.quan.xn@renesas.com>
>
> Add Renesas Multi-Protocol PHY driver for R-Car X5H (R8A78000) SoC.
>
> This is a multiplexing PHY block with inputs from five IPs, and outputs
> to four separate IO blocks. The five inputs are two PCIe4, two USB 3.2,
> and ethernet PCS, each connected into the PHY with up to 4 times 2 lanes.
> The inputs can be multiplexed to the four IO blocks as needed.
>
> The datasheet describes initialization procedure without many information
> about registers' name/bits. So, this driver does contain a bit of magic
> to initialize the hardware.
>
> Signed-off-by: Thanh Quan <thanh.quan.xn@renesas.com>
> Co-developed-by: Phong Hoang <phong.hoang.wz@renesas.com>
> Signed-off-by: Phong Hoang <phong.hoang.wz@renesas.com>
> Co-developed-by: Hai Pham <hai.pham.ud@renesas.com>
> Signed-off-by: Hai Pham <hai.pham.ud@renesas.com>
> Co-developed-by: Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>
> Signed-off-by: Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>
> Co-developed-by: Marek Vasut <marek.vasut+renesas@mailbox.org>
> Signed-off-by: Marek Vasut <marek.vasut+renesas@mailbox.org>

Thanks for the update!

> --- /dev/null
> +++ b/drivers/phy/renesas/phy-rcar-gen5-mpphy.c

> +struct mp_phy_priv {
> +	void __iomem *base;
> +	struct device *dev;
> +	struct dev_pm_domain_list *pd_list;
> +	struct reset_control *reset_core;
> +	struct reset_control_bulk_data reset_phy[MPPHY_NUM_CHANNELS];
> +	struct clk *clk_core;

Do you need to obtain and manage this clock?
The bus clock is S0D8_HSCN_PCI4, which is always-on.

> +	struct clk_bulk_data *clk_phy;
> +	int num_clks;

There is only one other clock (USBSSPCLK_HSCN_PCI4), s
 "struct clk *clk_usbssp" should suffice.

> +	const struct firmware *fw;
> +	struct regmap *map;
> +	struct mp_phy_chan_priv chan[MPPHY_NUM_CHANNELS];
> +	u32 num_lanes[MPPHY_NUM_PCIE];
> +	u32 pcs0reg5_mask;
> +	u32 cmncnt[2];
> +	u8 sramcnt[MPPHY_NUM_CHANNELS];
> +};

> +static void mp_phy_update_firmware(struct phy *phy)
> +{
> +	struct mp_phy_priv *priv = phy_get_drvdata(phy);
> +
> +	for (int i = 0; i < priv->fw->size; i += 2) {

unsigned int

> +		writew(get_unaligned_le16(priv->fw->data + i),
> +		       priv->base + MPPHY_FW_BASE + (MPPHY_FW_CH_OFFSET * phy->id) + 
> i);
> +	}
> +}

> +static void mp_phy_init_pcie4_ch_req(struct mp_phy_priv *priv,
> +				     unsigned int ch_first, unsigned int ch_last,
> +				     const u32 cntxt2, const u32 txreq)
> +{
> +	int ch;
> +
> +	for (ch = ch_first; ch <= ch_last; ch++) {

unsigned int ch

> +		regmap_set_bits(priv->map, MPPHY_PXCNTXT1(ch), 0x2010002);
> +		regmap_set_bits(priv->map, MPPHY_PXCNTXT2(ch), cntxt2);
> +		regmap_set_bits(priv->map, MPPHY_PXTXREQ(ch), txreq);
> +	}
> +}
> +
> +static void mp_phy_init_pcie4_ch_clk(struct mp_phy_priv *priv,
> +				     unsigned int ch_first, unsigned int ch_last)
> +{
> +	for (int ch = ch_first; ch <= ch_last; ch++) {

unsigned int

> +		regmap_set_bits(priv->map, MPPHY_PXREFCLK(ch), 0x30);
> +		regmap_set_bits(priv->map, MPPHY_PXREFCLK(ch), 0x4);
> +		regmap_set_bits(priv->map, MPPHY_PXREFCLK(ch), 0x1);
> +	}
> +}
> +
> +static void mp_phy_init_pcie4_ch_rst(struct mp_phy_priv *priv,
> +				     unsigned int ch_first, unsigned int ch_last)
> +{
> +	for (int ch = ch_first; ch <= ch_last; ch++)

unsigned int

> +		regmap_set_bits(priv->map, MPPHY_PXRXCNT(ch),  MPPHY_PXRXCNT_RESET_VAL);
> +
> +	for (int ch = ch_first; ch <= ch_last; ch++)

unsigned int

> +		regmap_clear_bits(priv->map, MPPHY_PXRXCNT(ch), MPPHY_PXRXCNT_RESET_VAL);
> +}
> +
> +static int mp_phy_init_pcie4(struct phy *phy)
> +{
> +	struct mp_phy_priv *priv = phy_get_drvdata(phy);
> +
> +	if (phy->id != 0 && phy->id != 1) {
> +		dev_err(priv->dev, "Invalid PHY ID for PCIe 0 or 1\n");
> +		return -EINVAL;
> +	}
> +
> +	switch (priv->num_lanes[phy->id]) {
> +	case 2:
> +		if (phy->id == 0) {
> +			mp_phy_init_pcie4_ch_req(priv, 0, 0, 0x2020201, 0x80004);
> +			mp_phy_init_pcie4_ch_clk(priv, 0, 0);
> +			mp_phy_init_pcie4_ch_rst(priv, 0, 0);
> +		} else {
> +			mp_phy_init_pcie4_ch_req(priv, 2, 2, 0x2020202, 0x8);
> +			mp_phy_init_pcie4_ch_clk(priv, 2, 2);
> +			mp_phy_init_pcie4_ch_rst(priv, 2, 2);

"0, 0" and "2, 2" are actually "first, last", with

    first = phy->id * priv->num_lanes[phy->id]
    last = first + priv->num_lanes[phy->id] / 4

right?

> +		}
> +		break;
> +	case 4:
> +		if (phy->id == 0) {
> +			mp_phy_init_pcie4_ch_req(priv, 0, 1, 0x2020201, 0x80008);
> +			mp_phy_init_pcie4_ch_clk(priv, 0, 1);

Same rule for first and last?

> +			/* No reset pulse here. */
> +		} else {
> +			mp_phy_init_pcie4_ch_req(priv, 2, 3, 0x2020202, 0x8);
> +			mp_phy_init_pcie4_ch_clk(priv, 2, 3);
> +			mp_phy_init_pcie4_ch_rst(priv, 2, 3);

Same rule for first and last?

> +		}
> +		break;
> +	case 8:
> +		mp_phy_init_pcie4_ch_req(priv, 0, 0, 0x2020201, 0x8);
> +		mp_phy_init_pcie4_ch_req(priv, 1, 3, 0x2020202, 0x8);
> +		/* No clk settings here. */
> +		mp_phy_init_pcie4_ch_rst(priv, 0, 3);
> +		break;
> +	default:
> +		dev_err(priv->dev, "Invalid lane count for PCIe 0 or 1\n");
> +		return -EINVAL;
> +	}
> +
> +	return 0;
> +}

> +static int mp_phy_init(struct phy *phy)
> +{
> +	struct mp_phy_priv *priv = phy_get_drvdata(phy);
> +	struct mp_phy_chan_priv *chan = &priv->chan[phy->id];
> +	int ret;
> +
> +	if (chan->initialized)
> +		return 0;
> +
> +	/*
> +	 * Note: Current source code support for Ethernet, PCIe initialization
> +	 * is based on the bare metal code shared by the board team.
> +	 */
> +	ret = pm_runtime_get_sync(priv->pd_list->pd_devs[phy->id]);

"[phy->id + 1]" (see .probe()))

> +	if (ret < 0) {
> +		dev_err(priv->dev,
> +			"Failed to power on domain for channel %d: %d\n",

%pe?

> +			phy->id, ret);

ERR_PTR(ret)?

> +		return ret;
> +	}
> +
> +	switch (chan->phy_type) {
> +	case PHY_TYPE_PCIE:
> +		ret = mp_phy_init_pcie4(phy);
> +		break;
> +	case PHY_TYPE_XPCS:
> +		ret = mp_phy_init_ethernet(phy);
> +		break;
> +	case PHY_TYPE_USB3:
> +		ret = mp_phy_init_usb(phy);
> +		break;
> +	default:
> +		ret = -EINVAL;
> +		break;
> +	}
> +
> +	if (ret)
> +		goto err_init;
> +
> +	chan->initialized = true;
> +	dev_dbg(priv->dev,
> +		"Channel %d successfully initialized for protocol %d\n",
> +		phy->id, chan->phy_type);
> +
> +	return 0;
> +
> +err_init:
> +	pm_runtime_put_sync(priv->pd_list->pd_devs[phy->id]);

Why the sync-variant?

"[phy->id + 1]" (see .probe())

> +	return ret;
> +}
> +
> +static int mp_phy_exit(struct phy *phy)
> +{
> +	struct mp_phy_priv *priv = phy_get_drvdata(phy);
> +	struct mp_phy_chan_priv *chan = &priv->chan[phy->id];
> +
> +	if (!chan->initialized)
> +		return 0;
> +
> +	chan->initialized = false;
> +
> +	pm_runtime_put_sync(priv->pd_list->pd_devs[phy->id]);

Likewise.

> +
> +	return 0;
> +}
> +
> +static int mp_phy_read_poll_pcie4(struct phy *phy)
> +{
> +	struct mp_phy_priv *priv = phy_get_drvdata(phy);
> +	u32 rx_ack = 0, tx_ack = 0;
> +	int id;
> +
> +	for (int i = 0; i < priv->num_lanes[phy->id] / 2; i++) {

unsigned int

> +		id = (2 * phy->id) + i;

unsigned int id

> +		tx_ack |= readl(priv->base + MPPHY_PXTXREQ(id));
> +		rx_ack |= readl(priv->base + MPPHY_PXRXREQ1(id));
> +	}
> +
> +	return !(tx_ack & BIT(9)) && !(rx_ack & BIT(1));
> +}
> +
> +static int mp_phy_power_on_pcie4(struct phy *phy)
> +{
> +	struct mp_phy_priv *priv = phy_get_drvdata(phy);
> +	int id, ret;

unsigned int id (or declare inside loops below)

> +	u32 status;
> +
> +	if (phy->id != 0 && phy->id != 1) {
> +		dev_err(priv->dev, "Invalid PHY ID for PCIe 0 or 1\n");
> +		return -EINVAL;
> +	}
> +
> +	if (priv->num_lanes[phy->id] != 2 && priv->num_lanes[phy->id] != 4 &&
> +	    priv->num_lanes[phy->id] != 8) {

switch()?

> +		dev_err(priv->dev, "Invalid lane count for PCIe 0 or 1\n");
> +		return -EINVAL;
> +	}
> +
> +	for (int i = 0; i < priv->num_lanes[phy->id] / 2; i++) {

unsigned int

> +		id = (2 * phy->id) + i;
> +		ret = mp_phy_update_firmware_sram(priv->chan[id].phy);
> +		if (ret)
> +			return ret;
> +	}
> +
> +	for (int i = 0; i < priv->num_lanes[phy->id] / 2; i++) {

unsigned int

> +		id = (2 * phy->id) + i;
> +		ret = mp_phy_reg_wait(priv, MPPHY_PXSRAMCNT(id),
> +				      SRAM_INIT_DONE, SRAM_INIT_DONE);
> +		if (ret)
> +			return ret;
> +	}
> +
> +	for (int i = 0; i < priv->num_lanes[phy->id] / 2; i++) {

unsigned int

> +		id = (2 * phy->id) + i;
> +		ret = mp_phy_reg_wait(priv, MPPHY_PXRXREQ1(id), 0x2, 0);
> +		if (ret)
> +			return ret;
> +	}
> +
> +	ret = read_poll_timeout(mp_phy_read_poll_pcie4, status, status,
> +				20, 2000000, false, phy);
> +	if (ret)
> +		dev_err(priv->dev, "TX/RX ack timeout\n");
> +
> +	return ret;
> +}

> +static int mp_phy_power_on(struct phy *phy)
> +{
> +	struct mp_phy_priv *priv = phy_get_drvdata(phy);
> +	struct mp_phy_chan_priv *chan = &priv->chan[phy->id];
> +
> +	if (!chan->initialized) {
> +		dev_err(priv->dev, "Channel %d not initialized\n", phy->id);
> +		return -EINVAL;
> +	}
> +
> +	/*
> +	 * The datasheet describes initialization procedure without full
> +	 * information about the registers. Therefore, the source code is
> +	 * based on the bare metal code shared by the board team.
> +	 */
> +	switch (chan->phy_type) {
> +	case PHY_TYPE_PCIE:
> +		return mp_phy_power_on_pcie4(phy);
> +	case PHY_TYPE_XPCS:
> +		regmap_set_bits(priv->map, MPPHY_PXSRAMCNT(phy->id), SRAM_EXT_LD_DONE);
> +		return mp_phy_reg_wait(priv, MPPHY_PXRXREQ1(phy->id), 0x2, 0);

Use a helper function for symmetry with the other cases/

> +	case PHY_TYPE_USB3:
> +		return mp_phy_power_on_usb(phy);
> +	default:
> +		return -EINVAL;
> +	}
> +}

> +static int mp_phy_suspend(struct device *dev)
> +{
> +	struct mp_phy_priv *priv = dev_get_drvdata(dev);
> +	int ret;
> +
> +	ret = reset_control_bulk_assert(ARRAY_SIZE(priv->reset_phy), priv->reset_phy);
> +	if (ret) {
> +		dev_err(dev, "Failed to assert PHY resets\n");
> +		return ret;
> +	}
> +
> +	clk_bulk_disable_unprepare(priv->num_clks, priv->clk_phy);

"clk_disable_unprepare(priv->clk_usbssp)", as there's just one
additional clock.

> +
> +	return 0;
> +}

> +static int mp_phy_resume(struct device *dev)
> +{
> +	struct mp_phy_priv *priv = dev_get_drvdata(dev);
> +	int i, ret;
> +
> +	ret = clk_bulk_prepare_enable(priv->num_clks, priv->clk_phy);
> +	if (ret) {
> +		dev_err(dev, "Failed to enable PHY clocks\n");
> +		return ret;
> +	}

clk_prepare_enable(priv->clk_usbssp) ...

> +
> +	ret = reset_control_bulk_reset(ARRAY_SIZE(priv->reset_phy), 
> priv->reset_phy);
> +	if (ret) {
> +		dev_err(dev, "Failed to deassert PHY resets\n");
> +		goto err_reset;
> +	}
> +
> +	/* Reload configuration */
> +	regmap_set_bits(priv->map, MPPHY_CMNCNT1, priv->cmncnt[0]);
> +	regmap_write(priv->map, MPPHY_CMNCNT2, priv->cmncnt[1]);
> +
> +	for (i = 0; i < MPPHY_NUM_CHANNELS; i++) {

unsigned int i

> +		regmap_set_bits(priv->map, MPPHY_PXTEST(i), MPPHY_PXTEST_BIT);
> +		regmap_write(priv->map, MPPHY_PXSRAMCNT(i), priv->sramcnt[i]);
> +
> +		if (priv->chan[i].phy_type == PHY_TYPE_XPCS) {
> +			regmap_write(priv->map, MPPHY_PCS0CFGOVRD4(i), 0xff0ff);
> +			regmap_write(priv->map, MPPHY_PXCNTXT1(i), 0x180023);
> +		}
> +
> +		regmap_clear_bits(priv->map, MPPHY_PXTEST(i), MPPHY_PXTEST_BIT);
> +	}
> +
> +	regmap_clear_bits(priv->map, MPPHY_PCS0REG1, MPPHY_PCS0REG1_VAL);
> +	/*
> +	 * Release only the PCIe PHYs here. Ethernet PCS released while its
> +	 * PHY is still not initialized blocks the PCIe40 rate change (link
> +	 * stuck at Gen1).
> +	 */
> +	regmap_clear_bits(priv->map, MPPHY_PCS0REG5, priv->pcs0reg5_mask);
> +
> +	return 0;
> +
> +err_reset:
> +	clk_bulk_disable_unprepare(priv->num_clks, priv->clk_phy);
> +	return ret;
> +}
> +
> +static struct phy *mp_phy_xlate(struct device *dev,
> +				const struct of_phandle_args *args)
> +{
> +	struct mp_phy_priv *priv = dev_get_drvdata(dev);
> +	u32 id;
> +
> +	if (args->args_count != 2) {
> +		dev_err(dev, "Invalid args_count: %d\n", args->args_count);

%u for unsigned

> +		return ERR_PTR(-EINVAL);
> +	}
> +
> +	id = args->args[0];
> +
> +	if (id >= MPPHY_NUM_CHANNELS) {
> +		dev_err(dev, "Invalid channel ID: %u\n", id);
> +		return ERR_PTR(-EINVAL);
> +	}
> +
> +	return priv->chan[id].phy;
> +}
> +
> +static int mp_phy_parse_dt(struct platform_device *pdev, struct mp_phy_priv *priv)
> +{
> +	u32 phy_type[2 * MPPHY_NUM_CHANNELS];
> +	u32 ext_ref_clk[MPPHY_NUM_CHANNELS];
> +	u32 out_ref_clk[MPPHY_NUM_CHANNELS];
> +	struct device *dev = &pdev->dev;
> +	int i, ret;

unsigned int i

> +	/* Test whether the supplied configuration is valid. */
> +	for (i = 0; i < ARRAY_SIZE(mp_phy_valid_configs); i++) {
> +		if (phy_type[0] == mp_phy_valid_configs[i].phy_type[0] &&
> +		    phy_type[1] == mp_phy_valid_configs[i].phy_type[1] &&
> +		    phy_type[2] == mp_phy_valid_configs[i].phy_type[2] &&
> +		    phy_type[3] == mp_phy_valid_configs[i].phy_type[3] &&
> +		    phy_type[4] == mp_phy_valid_configs[i].phy_type[4] &&
> +		    phy_type[5] == mp_phy_valid_configs[i].phy_type[5] &&
> +		    phy_type[6] == mp_phy_valid_configs[i].phy_type[6] &&
> +		    phy_type[7] == mp_phy_valid_configs[i].phy_type[7])
> +			break;
> +	}
> +
> +	if (i == ARRAY_SIZE(mp_phy_valid_configs))
> +		return dev_err_probe(dev, -EINVAL, "Incorrect PHY configuration\n");
> +
> +	/* Infer PCIe lane count from renesas,phy-type DT property. */
> +	priv->num_lanes[0] = mp_phy_valid_configs[i].num_lanes[0];
> +	priv->num_lanes[1] = mp_phy_valid_configs[i].num_lanes[1];
> +
> +	priv->cmncnt[0] = 0;
> +	priv->cmncnt[1] = 0x33330000;	/* All res_{ack,req}_in_sel are 1 */
> +
> +	for (i = 0; i < MPPHY_NUM_CHANNELS; i++) {

> +	}
> +
> +	return 0;
> +}

> +static int mp_phy_request_fw(struct platform_device *pdev, struct 
> mp_phy_priv *priv)
> +{
> +	struct device *dev = &pdev->dev;
> +	int ret;
> +
> +	ret = request_firmware(&priv->fw, MPPHY_FW_NAME, dev);
> +	if (ret)
> +		return ret;
> +
> +	ret = devm_add_action_or_reset(dev, mp_phy_release_fw, (void 
> *)(priv->fw));
> +	if (ret)
> +		return ret;
> +
> +	/* Firmware blob size must be even. */
> +	if (priv->fw->size % 2) {
> +		return dev_err_probe(dev, -EINVAL, "Firmware blob size %zu is 
> odd!\n",
> +				     priv->fw->size);
> +	}
> +
> +	/* Firmware blob size must be even. */

not be too large

> +	if (priv->fw->size > MPPHY_FW_CH_SIZE) {
> +		return dev_err_probe(dev, -EINVAL, "Firmware blob size %zu too 
> large!\n",
> +				     priv->fw->size);
> +	}
> +
> +	return 0;
> +}

> +static int mp_phy_probe(struct platform_device *pdev)
> +{
> +	static const char *const pd_names[] = { "mpp0", "mpp1", "mpp2", "mpp3" };

There are 5 power domains, best put the common one first.
Note that all existing indexing needs to be adjusted by + 1!

> +	const struct dev_pm_domain_attach_data pd_attach_data = {
> +		.pd_names = pd_names,
> +		.num_pd_names = ARRAY_SIZE(pd_names),
> +		.pd_flags = 0,
> +	};
> +	struct device *dev = &pdev->dev;
> +	struct phy_provider *provider;
> +	struct mp_phy_priv *priv;
> +	int ret;
> +
> +	priv = devm_kzalloc(dev, sizeof(*priv), GFP_KERNEL);
> +	if (!priv)
> +		return -ENOMEM;
> +
> +	priv->dev = dev;
> +
> +	ret = mp_phy_parse_dt(pdev, priv);
> +	if (ret)
> +		return ret;
> +
> +	priv->base = devm_platform_ioremap_resource(pdev, 0);
> +	if (IS_ERR(priv->base))
> +		return dev_err_probe(dev, PTR_ERR(priv->base), "Failed to map PHY registers\n");
> +
> +	priv->map = devm_regmap_init_mmio(dev, priv->base, &mp_phy_regmap_config);
> +	if (IS_ERR(priv->map))
> +		return PTR_ERR(priv->map);
> +
> +	priv->clk_core = devm_clk_get(dev, "mpphy02");

"bus"? But do you need to obtain and manage it, as it is always-on?

> +	if (IS_ERR(priv->clk_core))
> +		return dev_err_probe(dev, PTR_ERR(priv->clk_core),
> +				     "Failed to get PHY core clock\n");
> +
> +	priv->num_clks = devm_clk_bulk_get_all(dev, &priv->clk_phy);
> +	if (priv->num_clks < 0)
> +		return dev_err_probe(dev, priv->num_clks, "Failed to get PHY clocks\n");

There is only one extra clock, USBSSP.

> +
> +	priv->reset_core = devm_reset_control_get_exclusive(dev, "mpphy02");
> +	if (IS_ERR(priv->reset_core))
> +		return dev_err_probe(dev, PTR_ERR(priv->reset_core),
> +				     "Failed to get PHY core reset\n");
> +
> +	priv->reset_phy[0].id = "mpphy01";
> +	priv->reset_phy[1].id = "mpphy11";
> +	priv->reset_phy[2].id = "mpphy21";
> +	priv->reset_phy[3].id = "mpphy31";
> +	ret = devm_reset_control_bulk_get_exclusive(dev, ARRAY_SIZE(priv->reset_phy),
> +						    priv->reset_phy);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "Failed to get PHY resets\n");
> +
> +	ret = mp_phy_request_fw(pdev, priv);
> +	if (ret)
> +		return ret;
> +
> +	platform_set_drvdata(pdev, priv);
> +
> +	ret = devm_pm_domain_attach_list(dev, &pd_attach_data, &priv->pd_list);
> +	if (ret < 0)
> +		return dev_err_probe(dev, ret, "Failed to attach power domains\n");
> +
> +	for (unsigned int i = 0; i < MPPHY_NUM_CHANNELS; i++) {
> +		priv->chan[i].phy = devm_phy_create(dev, NULL, &mp_phy_ops);
> +		if (IS_ERR(priv->chan[i].phy)) {
> +			return dev_err_probe(dev, PTR_ERR(priv->chan[i].phy),
> +					     "Failed to create PHY %d\n", i);
> +		}
> +
> +		phy_set_drvdata(priv->chan[i].phy, priv);
> +	}
> +
> +	ret = mp_phy_resume_early(dev);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "Failed to resume PHY\n");
> +
> +	ret = pm_runtime_get_sync(dev);

This powers on all subdomains, so the individual pm_runtime_get_sync()
in mp_phy_init() is moot.
You want to power on the first (common) subdomain instead.

> +	if (ret < 0) {
> +		dev_err_probe(dev, ret, "Failed to get runtime PM\n");
> +		goto err_resume;
> +	}
> +
> +	provider = devm_of_phy_provider_register(dev, mp_phy_xlate);
> +	if (IS_ERR(provider)) {
> +		ret = dev_err_probe(dev, PTR_ERR(provider),
> +				    "Failed to register PHY provider\n");
> +		goto err_resume;

goto err_pm_put;

> +	}
> +
> +	return 0;
> +

Missing:

    err_pm_put:
            pm_runtime_put_sync(priv->pd_list->pd_devs[0]);

> +err_resume:

err_suspend?

> +	mp_phy_suspend_late(dev);
> +	return ret;
> +}
> +
> +static void mp_phy_remove(struct platform_device *pdev)
> +{
> +	struct device *dev = &pdev->dev;
> +
> +	pm_runtime_get_sync(dev);

pm_runtime_put_sync(priv->pd_list->pd_devs[0]);

Missing:

    mp_phy_suspend_late(dev);

> +}

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds
