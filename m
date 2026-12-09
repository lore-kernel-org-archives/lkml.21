Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841862;
	b=zf7lxS0fZdu4wnyFrLyzGQSFOSVf7T8pqEOMAsOvHdV8hAT4i9YshSAwxOdb9Q2VcNjy
	 vU0mhQEWOM9J6y9tmByr8CXRqA7V+JebT1p/dfleSRdCZooZXSZrltrmGGfr8Ycxafs7A
	 kuUvPkfOXCguEZg0vzFyttp/86bZMfu1giR9gHezuhJRtGcKT5m8VEmWfbV0tdmmlAwK4
	 JSm8Ide9fBOhF8KXyaFzVBH1vUXydDo8nwGcgUlCzwOh21gwhfpkhaz9yPCDI8Kx+YRaO
	 lbc0NgL3oEAZfgkHniZfQC/EjWoXHgQBYK1mYyuY8VPZe5GraQ4sCzvqrVVCIpe9Kog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841862;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=xRT5RjS1OGXs2cIZYtqCjva4Eky9c/fkKHQBi/I60G8=;
	b=S/LRdw2yZvtto3Q96YI2monYF9IC3iZ573M3374EILX8Vz46unRvCaZPq7/qfUUfizla
	 tACUHyIE2lyqGhPYlaCSY33/JNF4ZafylTTnAc5Vi28TBpBX13tM7K+UNaH+4Rp5l+/eH
	 Gj93At6rHcc5UKshFC/SmUjP9NL2C5cQTQ7+waU2NR4KubyMAcR2az7tmLdkhhsaDzP45
	 wZW6ySZFwalsEehL4t7bM5tWsOMrwn163pF5pcJnuL519glUK1TxXxhGmYsduYzSNAKwu
	 cWWODo69j6XMMVUC/fRjb34AInF0CuVoBroXOv+3R7e7T0tohNIA3VFi7qmsFcamxpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B3+ggZhP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46385606A6B6;
	Wed,  9 Dec 2026 18:44:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B3+ggZhP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B591F1F00A1F;
	Wed,  9 Dec 2026 18:44:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796841861;
	bh=xRT5RjS1OGXs2cIZYtqCjva4Eky9c/fkKHQBi/I60G8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=B3+ggZhPuTERFYh/hbkX2hNLAcnW+gaiRtbPohHRQLwX55xdSlcqSm5fzkEhJEBSx
	 sFyl5y1oRix70CORsVcL5g+wDnDiRwrGtysIMx8Yrhfzpr2EKrjvrdte0xTqJNbiHs
	 20B5hMw51L8Rc5q1QGL2pW266KsVFVfWqZ9JJFohcML+RwjBsdgeTXa7z0KQnKiCs8
	 T+hvz9ROr58J/6V9IRhaNpS2+or4x2lredT4yliwFhnHuqTcZWuO0jJmffBgj2lJmW
	 si5nRXjyKjJTamTPSLaM6DBTQXfOoqi0DZs1LBfI5YhQoNT+uQOhjqZLkxIOoV0ZPt
	 otjYUqDNCpAWQ==
Subject: Re: [PATCH net-next 07/13] net: ethernet: mtk_eth_soc: use BIT_ULL()
 for the required clocks
From: netdev-bot+sashiko@kernel.org
To: hjf3108@gmail.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, nbd@nbd.name, lorenzo@kernel.org, matthias.bgg@gmail.com,
 angelogioacchino.delregno@collabora.com, linux@armlinux.org.uk,
 netdev@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org, dormancygrace@gmail.com
Date: Wed, 09 Dec 2026 18:44:20 +0000
Message-ID: <179684186027.3148.6636535408463402133@kernel.org>
In-Reply-To: <20261205172152.3142989-8-hjf3108@gmail.com>
References: <20261205172152.3142989-8-hjf3108@gmail.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The commit message says this change only prepares for RT3883.

--

net: ethernet: mtk_eth_soc: use BIT_ULL() for the required clocks

This commit changes the required_clks test in mtk_probe() from BIT(i) to
BIT_ULL(i) to match the u64 type of required_clks. The commit message
describes it as preparation for RT3883, which requires the fe clock.

> net: ethernet: mtk_eth_soc: use BIT_ULL() for the required clocks
>
> Prepare for RT3883, which requires the fe clock.
>
> required_clks is a u64, but mtk_probe() tests it with BIT().
> With fe (11) required, along with top_netsys_warp_sel (43),
> the probe fails.

> diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
> index 4099d7c426eb8..83a829bfa0ac6 100644
> --- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
> +++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
> @@ -5266,7 +5266,7 @@ static int mtk_probe(struct platform_device *pdev)
>  				err = -EPROBE_DEFER;
>  				goto err_wed_exit;
>  			}
> -			if (eth->soc->required_clks & BIT(i)) {
> +			if (eth->soc->required_clks & BIT_ULL(i)) {

[Severity: Medium]
The code change looks right. Does the commit message undersell what it
fixes, though?

The clock loop in mtk_probe() runs i up to MTK_CLK_MAX - 1, which is 43.
BIT(i) expands to 1UL << i, so on 32-bit kernels any i >= 32 is an
out-of-range shift.

This already happens on mainline 32-bit ARM SoCs. MT7623 and MT7629 have a
non-zero required_clks (MT7623_CLKS_BITMAP and MT7629_CLKS_BITMAP). Their
device trees provide none of the MTK_CLK_TOP_* clocks at indices 32-43. For
example, mt7623.dtsi only has:

    clock-names = "ethif", "esw", "gp1", "gp2", "trgpll";

On every probe of those boards, devm_clk_get() fails for the missing
optional clocks. The test is then evaluated with BIT(32) through BIT(43).
With CONFIG_UBSAN_SHIFT this should produce shift-out-of-bounds reports.

The explanation in the commit message also looks a bit misleading:

    With fe (11) required, along with top_netsys_warp_sel (43),
    the probe fails.

top_netsys_warp_sel is not required on RT3883. The failure seems to come
from clock 43 being absent: MIPS32 masks the shift count to 5 bits, so
BIT(43) aliases to BIT(11), which is MTK_CLK_FE. Could the message say that
instead?

The oversized shift became reachable when MT7988 support raised
MTK_CLK_MAX above 32. Before that, commit c75e416ccfd2 ("net: ethernet:
mtk_eth_soc: convert clock bitmap to u64") had converted required_clks and
the *_CLKS_BITMAP definitions to u64 and BIT_ULL(), but left this BIT(i)
test as it was.

Since existing 32-bit platforms are affected, could this get a Fixes: tag
and go to net as a standalone fix? Something like:

    Fixes: 445eb6448ed3 ("net: ethernet: mtk_eth_soc: add basic support for MT7988 SoC")

>  				dev_err(&pdev->dev, "clock %s not found\n",
>  					mtk_clks_source_name[i]);
>  				err = -EINVAL;

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261205172152.3142989-1-hjf3108%40gmail.com
