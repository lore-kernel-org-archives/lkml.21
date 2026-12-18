Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.142
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797602356;
	b=myavJaQuRcoT17drSLqo8kmFZMEEKVtXjr90FhwAsUQvcPfcBlGX7suwOQOSxvbbWcAO
	 5UzIHJOCt/AE8BG1toE7eNL3Xlwyw1WdiP1El15RWQBkPcddHaPnL2B+yRqhyQZqLNuxp
	 +jFE1jNVE2Ax6TbnnHOisxL96Hpl6FOeTWxZdo8XdPz/SxgUKKuUJ+pol1A8hHyTgXt1S
	 zdNKKEO9dFzPeNCP1zztwerJcsyi8iMRIAPtUWNNX5wxoGfi4Au5fvcvyDkKlBkO6lUV9
	 hcN6+XpIFCP4E+3li4LaVodC/fOb0vKzhAs+wiZkAMTLlRubwGfVgXcfJXpRIN/c3rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797602356;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=pe2E7FKYFKtM2tuVZzI20xS8ReONT/4KOxC/gCvnZ6E=;
	b=QNK+oR0H18MlIdh5ZnEp0I7XfpZik8R92uIcczH7okPZm6sPVuu+wehCzOB4DrtKk0lX
	 +UvSp1V/dm2jh7GAX8DqmX6drfMqtXSnd6Z6d1K4F4yut4efxeLK6t6yiPbKuPS8ZVPQA
	 bjvJT+Fi6jSDZMpv9Se4GLOiq5Y797KzCD6vts/BBxiMl7Bc8EHafhDs5U6Htt7qP46zO
	 N7BSghEdoc3uUhIQJvuJDJv1uVfsxRKjwBOegZQMKO77aGvBQKbkKQtPtjPrmbMH8Qa7A
	 lW3DDirCkZ4HYXc1qn7RsI8eQBrZHmOsyl3Ip3NfQJaWyJ2os2isAjenAAc5fyPYgtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=glider.be;
	spf=pass smtp.mailfrom=glider.be;
	dkim=pass header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=WoG8UlO+;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=hRwRXwxI;
	arc=none smtp.remote-ip=103.168.172.142
Received: from flow-a7-smtp.messagingengine.com (flow-a7-smtp.messagingengine.com [103.168.172.142])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC16D606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 13:59:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC16D606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=glider.be
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=glider.be
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=WoG8UlO+;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=hRwRXwxI
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.phl.internal (Postfix) with ESMTP id DD8971380729
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:59:14 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Fri, 18 Dec 2026 08:59:15 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=glider.be; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797602344;
	 x=1797605944; bh=pe2E7FKYFKtM2tuVZzI20xS8ReONT/4KOxC/gCvnZ6E=; b=
	WoG8UlO+rlqXyjVRCrTJtBJKtrR4G6DGrR5ssE5jLDkgDOEvFMlUP+zogfAQ5H60
	Cw4aXRB745m2NfsyXZCXMj7W1RAQWUn6uoGwPpoMSm4kydPrnCvlhHRmWjCE/EvR
	+kww66fHxGm8Q9Je4BC9pwMrhZLNwIzvrT1HeYmkZ1ARhFjX5mUS5Z3m7ax9t+8e
	AhKECD8gEKe/gZrIYUm8ekwf62XeNA17nZA+hdrcGw1mtLbu9dkLw31RzMVmvbsZ
	BITjqWBbjGSMe99zHhz9UpAv0iNEPQ/oCKdpXLjdOYbqIXu5xD8Z3RVVvB0Abhlm
	vxv/NZSPmdf9dOxQSceVIA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797602344; x=
	1797605944; bh=pe2E7FKYFKtM2tuVZzI20xS8ReONT/4KOxC/gCvnZ6E=; b=h
	RwRXwxI7oRMFHczfkoA07HygIkN/41jHD37e4XrGPPLOA7AtctowQHRRnpRctd16
	zs9rSn/mW0m3cr6nLtW3KuTctwqfre6ODs1CN3Uk6fXI5NM+YoPWMQTf6UfreEtr
	Y44/cIIBSTOjoxWBNsiBcoqZ95K7n+Uosfn+G0GUHpP8EAtchpPXxFv2X8u+saZw
	5qzCks0E5CZurI4feUmK9xgzsv/lKAA005T6wS+Aj8lSREi2wFr1enKQyV5lBoVb
	lla5V/kecNgdeQNSuEZGikOU6AS10KOaqjahOxj7NxPgjM7uMXefAbsN7aI2N2om
	nAcPiUKlMF3uk7Ellfa/Q==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=glider.be a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797602344; d=glider.be;
	mf=PGdlZXJ0K3JlbmVzYXNAZ2xpZGVyLmJlPg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:fc5VN6Sn0lZYx+A7fTC/0Cb2FzvPE/lJxIhvF6xynuv8QcS
	u0rqTcDOA267BPqlU4yhqA1F1oPHe+8qF3Jsfm0KJ4gqSRuh9bxhPpuKF4H3CWLy
	BOpDWqbjMaGoTkMbWOStLvp57XBDVyl6hFsRVM6HNXrRdV+nEKB0VTowLe0DgZyj
	i+l4bAWRetTR+sbkG2wFA/3aUt2PIKMmxr1Lx8aaaV3EOLc4IyNuYo4087t5iyc4
	CVELBcoyUxYeyYOLf/vR4ZZRoxJpvyfxS9y2mwoynputI8sWtgOryxAbtzcMvEKs
	EPklV3n0UJvXXV513lPZspwZ1yvS+rYV6lR6iWg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:mY198tEtXMYLN4B7w/lh/MgY+trc+YopMJro7L3EwIg=:MYrWXyqUzVAVmuQndNaqxGVfbt3aPxp8Q13mIjA3xwU=;
X-ME-Sender: <xms:IzwlazcusirYq5qA4R3zl56oCjqSe6aBm3aSrrYI1W0KcJCuU4dTKA>
    <xme:Izwla0DrpWvyizTrcaWEIHCX4ZG-1fRfkXevnsL3UxQyH_gJXwDuAqcLx354GE7i0
    yDneWJDOLYvEZHLqtoO9jYTaYyxrORLVMzOATIuLScVAkZTjc2vxbE>
X-ME-Proxy-Cause: dmFkZTEybhSsZE7Hc32uSOU6NeZEw2wEByEkb54HBUHUZZavBcCOaikU1+QejzRdiEiLRS
    hEy7S3cCqYBPJzD82Y58avTDPMMDEpXuvJV1mti9Q2ne/cfjDkmFOs22PbNCjwDV3Ml3ls
    yLNVFzdgZxWZPfDDwkcH/iFO7xxQUq6R3Ji6QVbSXWMAVLnf539I/vOMN73fSmyoUPmYHB
    RjoQmnn6SHyEfUICZ49QFwSmE1ODPXm7hm97A7iCksFeQqogSWgG/zvcYM2LiXGZSZRmPB
    i4bXE9Tp/PEzmpSnUd7uqUgXL/jFjhnYu+hhNrtvnykdq5sUvszRABgV7EjBwe/iZEkef1
    B9eGFVuB32OUWhFR3qZMImvW4QsqjxLmwicjGblIDJ8YWIvKbrwZD3UggeLeo3m95SBkzf
    +L16heLOpJ/QpeRJbXdn6iSSErCx1BeFTl72agLPFmhr65YpW830pOdQFA4eoETIwvbKoT
    up6CX2lvhdSO97Vhbv2V5bVB90tZB6WXyH9hLVaQHnud5Jw4zYu1OZlQQDOxQpvalAloO1
    NaPEbzv/wsl1TTv5e9miVTigGBZHEB1Lzlb5LE6GL51C+4kBjYSzMUx7tE2UehWkY4NJ/1
    A0V+cVyl73CIzTGLujpgek9vQdEEIP/eyVhRaOxUc6he6jIGG7n9+4QUMNaQ
X-ME-Proxy: <xmx:Jjwla3ZOK8YCOa9QK5FqTRFettxmBy6bszNW6DhUIgf_xroNwo574A>
    <xmx:Jjwla8uvdMa8XR_ZsspkatWH406w_s3SArO44ADNb2scOIym571aVQ>
    <xmx:Jjwla2qS-4Sdnx88zDWnaR5AanDKsVGo2qKKG2aWXQtATVgpZ5iHpA>
    <xmx:Jjwla8QLGIJz0VKft9qZyy9K0J5NE5mmJ6h7ZlRmN3JESR4GTaGZJQ>
    <xmx:KDwlaxqJnitn027uhKuUDiUduH1_lIDA6mukMaa-VA8IhJKZcGSiokJz>
Feedback-ID: ia0f84a9e:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 8B17DF8009C; Fri, 18 Dec 2026 08:58:59 -0500 (EST)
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
X-ThreadId: Auc8_oVE1qoN
Date: Fri, 18 Dec 2026 14:58:39 +0100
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
Message-Id: <793a85ae-d177-45ab-b27a-c9ef174ad8e1@app.fastmail.com>
In-Reply-To: <20261215184723.332083-3-marek.vasut+renesas@mailbox.org>
References: <20261215184723.332083-1-marek.vasut+renesas@mailbox.org>
 <20261215184723.332083-3-marek.vasut+renesas@mailbox.org>
Subject: Re: [PATCH v4 2/3] phy: renesas: Add Renesas Multi-Protocol PHY driver for
 R-Car X5H
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hi Marek,

On Tue, Dec 15, 2026, at 19:46, Marek Vasut wrote:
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

> V4: - Switch multiple signed iterators to unsigned
>     - Introduce mp_phy_power_on_pcs()
>     - Rework the driver to use power domains for both core and PHY gating
>     - Rework the driver to match non-SCMI bindings
>     - Release each PHY using power domain only when it is initialized

Thanks for the update!

> --- /dev/null
> +++ b/drivers/phy/renesas/phy-rcar-gen5-mpphy.c

> +struct mp_phy_priv {
> +	void __iomem *base;
> +	struct device *dev;
> +	struct dev_pm_domain_list *pd_list;
> +	struct reset_control *reset_core;
> +	struct reset_control_bulk_data reset_phy[MPPHY_NUM_CHANNELS];
> +	struct clk_bulk_data *clks;
> +	int num_clks;
> +	const struct firmware *fw;
> +	struct regmap *map;
> +	struct mp_phy_chan_priv chan[MPPHY_NUM_CHANNELS];
> +	u32 num_lanes[MPPHY_NUM_PCIE];

num_lanes is only compared to literal numbers 2, 4, or 8, or divided
by two to get the number of pairs.
Perhaps replace it by num_pairs or num_lanepairs?

> +	u32 cmncnt[2];
> +	u8 sramcnt[MPPHY_NUM_CHANNELS];
> +};

> +static const struct {
> +	u8 phy_type[2 * MPPHY_NUM_CHANNELS];

The even values are indeed PHY types.
The odd values are PHY mode indices, according to the DT bindings.
So perhaps

    struct {
            u8 phy_type;
            u8 mode_idx;
    } ch[MPPHY_NUM_CHANNELS];

?

> +	u8 num_lanes[MPPHY_NUM_PCIE];

num_pairs?

> +} mp_phy_valid_configs[] = {
>         /* PHY0,1,2,3: PCIe.0 x8 */
>         { { PHY_TYPE_PCIE, 0, PHY_TYPE_PCIE, 0, PHY_TYPE_PCIE, 0, PHY_TYPE_PCIE, 0 }, { 8, 0 } },

> +static int mp_phy_init_dom(struct mp_phy_priv *priv, unsigned int ch)
> +{
> +	int ret;
> +
> +	ret = pm_runtime_get_sync(priv->dev);

pm_runtime_get_sync() is deprecated, please use
pm_runtime_resume_and_get() instead (everywhere)

I believe operating on priv->dev, will resume _all_ subdevices, making
the call on priv->pd_list->pd_devs[ch + 1] below moot?

What you really want is:
  1. mp_phy_resume() resumes the common part,
  2. below resumes the active channel.

> +	if (ret < 0) {
> +		dev_err(priv->dev, "Failed to power on PHY: %pe\n",
> +			ERR_PTR(ret));
> +		return ret;
> +	}
> +
> +	regmap_clear_bits(priv->map, MPPHY_PCS0REG5, MPPHY_PCS0REG5_CH(ch));
> +
> +	fsleep(10000);
> +
> +	ret = pm_runtime_get_sync(priv->pd_list->pd_devs[ch + 1]);
> +	if (ret < 0) {
> +		dev_err(priv->dev, "Failed to power on domain for channel %d: %pe\n",

channel %u (everywhere)

> +			ch, ERR_PTR(ret));
> +		goto err_phy;
> +	}
> +
> +	fsleep(10000);
> +
> +	ret = reset_control_reset(priv->reset_phy[ch].rstc);
> +	if (ret) {
> +		dev_err(priv->dev, "Failed to toggle reset for channel %d: %pe\n",
> +			ch, ERR_PTR(ret));
> +		goto err_rst;
> +	}
> +
> +	fsleep(10000);
> +
> +	return 0;
> +
> +err_rst:
> +	pm_runtime_put_sync(priv->pd_list->pd_devs[ch + 1]);

Why not pm_runtime_put() (everywhere)?

> +err_phy:
> +	regmap_set_bits(priv->map, MPPHY_PCS0REG5, MPPHY_PCS0REG5_CH(ch));
> +	pm_runtime_put_sync(priv->dev);
> +	return ret;
> +}
> +
> +static void mp_phy_exit_dom(struct mp_phy_priv *priv, unsigned int ch)
> +{
> +	int ret;
> +
> +	ret = reset_control_assert(priv->reset_phy[ch].rstc);
> +	if (ret)
> +		dev_err(priv->dev, "Failed to assert reset for channel %d: %pe\n",
> +			ch, ERR_PTR(ret));
> +
> +	pm_runtime_put_sync(priv->pd_list->pd_devs[ch + 1]);
> +
> +	regmap_set_bits(priv->map, MPPHY_PCS0REG5, MPPHY_PCS0REG5_CH(ch));
> +
> +	pm_runtime_put_sync(priv->dev);
> +}
> +
> +static int mp_phy_init_ethernet(struct phy *phy)

Move between mp_phy_init_pcie4() and mp_phy_init_usb() below to follow
the flow?

> +{

> +static int mp_phy_init_pcie4_ch_dom(struct mp_phy_priv *priv,
> +				    unsigned int ch_first, unsigned int ch_last)
> +{
> +	int ch, ret;

unsigned int ch

> +
> +	for (ch = ch_first; ch <= ch_last; ch++) {
> +		ret = mp_phy_init_dom(priv, ch);
> +		if (ret)
> +			goto err_pd;
> +	}
> +
> +	return 0;
> +
> +err_pd:
> +	for (; ch >= ch_last; ch--)

This only ever cleans up the last one, iff you get that far.

while (ch-- > ch_first)

> +		mp_phy_exit_dom(priv, ch);
> +
> +	return ret;
> +}
> +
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

> +static void mp_phy_exit_pcie4_ch_dom(struct mp_phy_priv *priv,
> +				     unsigned int ch_first, unsigned int ch_last)
> +{
> +	int ch;
> +
> +	for (ch = ch_first; ch <= ch_last; ch++)

Reverse order for tear down?

for (unsigned int ch = ch_last; ch >= ch_first; ch--)

> +		mp_phy_exit_dom(priv, ch);
> +}
> +
> +static int mp_phy_exit_pcie4(struct phy *phy)
> +{
> +	struct mp_phy_priv *priv = phy_get_drvdata(phy);
> +
> +	if (phy->id != 0 && phy->id != 1) {
> +		dev_err(priv->dev, "Invalid PHY ID for PCIe 0 or 1\n");
> +		return -EINVAL;

This cannot happen, as mp_phy_init_pcie4() has validated the
configuration before.

> +	}
> +
> +	switch (priv->num_lanes[phy->id]) {
> +	case 2:
> +		if (phy->id == 0)
> +			mp_phy_exit_pcie4_ch_dom(priv, 0, 0);
> +		else
> +			mp_phy_exit_pcie4_ch_dom(priv, 2, 2);
> +		break;
> +	case 4:
> +		if (phy->id == 0)
> +			mp_phy_exit_pcie4_ch_dom(priv, 0, 1);
> +		else
> +			mp_phy_exit_pcie4_ch_dom(priv, 2, 3);
> +		break;
> +	case 8:
> +		mp_phy_exit_pcie4_ch_dom(priv, 0, 3);
> +		break;
> +	default:
> +		dev_err(priv->dev, "Invalid lane count for PCIe 0 or 1\n");
> +		return -EINVAL;

Likewise.

> +	}

So basically all cases boil down to:

    unsigned int basepair = phy->id * 2;
    unsigned int npairs = priv->num_lanes[phy->id] / 2;
    mp_phy_exit_pcie4_ch_dom(priv, basepair, basepair + npairs - 1);

Dunno if "pair" or "dom" is more readable.
The "- 1" could be handled in the various loops if helper functions
like mp_phy_init_pcie4_ch_dom() would take basepair and npairs directly,
i.e. (simplified):

    static int mp_phy_init_pcie4_ch_dom(struct mp_phy_priv *priv,
                                        unsigned int base, unsigned int n)
    {
            for (ch = base; ch < base + n; ch++)
                    ret = mp_phy_init_dom(priv, ch);
    }

I think this would make the code more readable, as passing base and
length is more common in Linux than passing first and last (inclusive).

> +
> +	return 0;
> +}

> +static int mp_phy_power_on_pcie4(struct phy *phy)
> +{
> +	struct mp_phy_priv *priv = phy_get_drvdata(phy);
> +	unsigned int id;
> +	u32 status;
> +	int ret;
> +
> +	if (phy->id != 0 && phy->id != 1) {
> +		dev_err(priv->dev, "Invalid PHY ID for PCIe 0 or 1\n");
> +		return -EINVAL;
> +	}
> +
> +	if (priv->num_lanes[phy->id] != 2 && priv->num_lanes[phy->id] != 4 &&
> +	    priv->num_lanes[phy->id] != 8) {
> +		dev_err(priv->dev, "Invalid lane count for PCIe 0 or 1\n");
> +		return -EINVAL;
> +	}

All of this was validated before in mp_phy_init_pcie4()?

> +static int mp_phy_power_on_usb(struct phy *phy)
> +{
> +	struct mp_phy_priv *priv = phy_get_drvdata(phy);
> +	int ret;
> +
> +	if (phy->id != 2 && phy->id != 3) {
> +		dev_err(priv->dev, "Invalid PHY ID for USB 0 or 1\n");
> +		return -EINVAL;
> +	}

Validated before in mp_phy_init_usb()?

> +static int mp_phy_resume(struct device *dev)
> +{
> +	struct mp_phy_priv *priv = dev_get_drvdata(dev);
> +	int i, ret;
> +
> +	ret = pm_runtime_get_sync(priv->pd_list->pd_devs[0]);
> +	if (ret < 0) {
> +		dev_err(dev, "Failed to enable PHY core clock\n");

Failed to power on PHY core

> +		return ret;
> +	}
> +
> +	ret = reset_control_reset(priv->reset_core);
> +	if (ret) {
> +		dev_err(dev, "Failed to deassert PHY core reset\n");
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
> +
> +	return 0;
> +
> +err_reset:
> +	pm_runtime_put_sync(priv->pd_list->pd_devs[0]);
> +
> +	return ret;
> +}

> +static int mp_phy_parse_dt(struct platform_device *pdev, struct 
> mp_phy_priv *priv)
> +{
> +	u32 phy_type[2 * MPPHY_NUM_CHANNELS];
> +	u32 ext_ref_clk[MPPHY_NUM_CHANNELS];
> +	u32 out_ref_clk[MPPHY_NUM_CHANNELS];
> +	struct device *dev = &pdev->dev;
> +	int i, ret;

unsigned int i

[...]

> +	for (i = 0; i < MPPHY_NUM_CHANNELS; i++) {
> +		priv->chan[i].initialized = false;
> +		priv->chan[i].phy_type = phy_type[2 * i];
> +
> +		switch (priv->chan[i].phy_type) {
> +		case PHY_TYPE_PCIE:
> +			priv->sramcnt[i] = 0x3;
> +			if (phy_type[(2 * i) + 1] == 0)	/* Channel 0 */

So anything non-zero is treated the same?
Then what is the meaning of the various non-zero values?

> +				priv->cmncnt[0] |= 0x0 << (i * 8);
> +			else				/* Channel 1 */
> +				priv->cmncnt[0] |= 0x2 << (i * 8);
> +			break;
> +		case PHY_TYPE_XPCS:
> +			priv->sramcnt[i] = 0x0;
> +			priv->cmncnt[0] |= 0x1 << (i * 8);
> +			break;
> +		case PHY_TYPE_USB3:
> +			priv->sramcnt[i] = 0x9;
> +			priv->cmncnt[0] |= 0x3 << (i * 8);
> +			break;
> +		default:	/* Cannot be reached. */
> +			return -EINVAL;
> +		}

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds
