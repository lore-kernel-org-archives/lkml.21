Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795945813;
	b=mslh2td1EVHmKfU/nyA/vR1IcPhHlmA0x55/lTbSWPmJUCaMAh6iZoQmmUcMROKd/U4L
	 JZzav8mdPLa7ZpBwjnnE9fVOh5PXzWx3IdSzm1Ol2U1U9whIkzH3xZnduf5/JfqWdcGpi
	 ljtRfR1uWiajhNiZKfU0ajwThWQs2qygXIWQnJULA2RPjRFkh0iIjzjiEIQ8x0Y+tKFZk
	 EY5cbhdRCT1vzjnWS17dAm2m4AetmxESwrWlBhpHYIk4xaVoSCEhl5ChGsPOXGxaZtXnf
	 X65rmwBcbY4Vi0WegXQGQj4kaHGwZn3mmmgGxEphho7SyzRm+qdfrQbuPLmzZwLPllA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795945813;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=fRArdfr5rX6KSINAZs0WRlFfpGIk9GvnpoOEks9K+Lc=;
	b=a3T2R6SKlaqJV0NdqqXdXE8BMeSDeZ482IZpY5HJ8hJ6xS60RvaqPjAbkcDk/nlEVBKP
	 3SOg/8vl7qJ5gevFiQ5xUo9qnUTrq9TrN1K1jBJqdscUG1T1BksLbCLvfOo6ZbbBMCoki
	 yfugdksUDtupNZB7hwVEvjARcVT9jgYsULnfALZU1f4EyGXCs7yxxEJJapLk36nMudFce
	 kZYHXJa0zG894p1d80VufeDn2W5U7asicup3jji+Zm45Ci/9RHi0yLUFhUnXNVLXPuNM+
	 Qhf+scXQK538U7BSX9jkUNTRaCO3qjKAcUJmbmzE3UQUIOpYv+JwcOtX3MZNeCKjo+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=djXSBCJX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E113B606A31C;
	Sun, 29 Nov 2026 09:50:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=djXSBCJX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D4E1B1F00897;
	Sun, 29 Nov 2026 09:50:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795945812;
	bh=fRArdfr5rX6KSINAZs0WRlFfpGIk9GvnpoOEks9K+Lc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=djXSBCJX3WDR4yT/mdSqL3xGcvsROqKTjBEi1kC+ZAdg7GLoUGQ6rnID8Nef10jG+
	 Mkut8L8Ya5iZmvA2gwM1PRUsZ+xlvvocjOzXfgMtl62zOheg8klztFWQoY4DS1Pasj
	 XVVSbOk7S7g8j/ClSUq+3PR2FFORfvoTk5kFDiyfe+InWw0WS3j0v+IQa0BiNfDteb
	 EjsHgrM1ILrvb4ENMW8KxPXH070Ef0QlAu3es4GlG8Ya78l8ue/CH+qsSjN7KV6oD1
	 r84DSVDfkILrPDdzsooTW/gtytKAYlEteoXBDt/RCP2kpdjcMUP3YjEr2Vi3lpYGeX
	 /gg03hmdq1uyg==
Subject:
 Re: [PATCH net-next v4 1/3] r8169: hold MDIO bus lock while loading firmware
From: netdev-bot+sashiko@kernel.org
To: javen_xu@realsil.com.cn
Cc: andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk,
 davem@davemloft.net, edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
 nb@tipi-net.de, maxime.chevallier@bootlin.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, daniel@makrotopia.org, vladimir.oltean@nxp.com
Date: Sun, 29 Nov 2026 09:50:11 +0000
Message-ID: <179594581133.3146.17688187445404564252@kernel.org>
In-Reply-To: <20261125090217.1198-2-javen_xu@realsil.com.cn>
References: <20261125090217.1198-2-javen_xu@realsil.com.cn>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The commit message presents this patch as groundwork for the PTP
  patches later in the series.

--

r8169: hold MDIO bus lock while loading firmware

This patch takes the MDIO bus lock around rtl_fw_write_firmware() in
r8169_apply_firmware(). Other phylib users then cannot interleave their
PHY accesses with the firmware sequence. The lock is skipped when there
is no phydev, and tp->ocp_base is restored before the lock is dropped.

> diff --git a/drivers/net/ethernet/realtek/r8169_main.c b/drivers/net/ethernet/realtek/r8169_main.c
> index f151ab6813932..b289ff6c30645 100644
> --- a/drivers/net/ethernet/realtek/r8169_main.c
> +++ b/drivers/net/ethernet/realtek/r8169_main.c
> @@ -2686,9 +2686,14 @@ void r8169_apply_firmware(struct rtl8169_private *tp)
>  
>  	/* TODO: release firmware if rtl_fw_write_firmware signals failure. */
>  	if (tp->rtl_fw) {
> +		/* Keep phylib users (hwmon, PTP) off the bus meanwhile. */
> +		if (tp->phydev)
> +			phy_lock_mdio_bus(tp->phydev);
>  		rtl_fw_write_firmware(tp, tp->rtl_fw);

[Severity: Low]
The commit message doesn't say so, but does this also fix a race that
mainline users can already hit?

Since commit 33700ca45b7d ("net: phy: realtek: add hwmon support for temp
sensor on RTL822x"), rtl822x_probe() registers a hwmon device for the
internal NBASE-T PHY. Any user can read its sysfs attributes. A
temperature read takes only the MDIO bus lock:

rtl822x_hwmon_read()
  phy_read_mmd(phydev, MDIO_MMD_VEND2, RTL822X_VND2_TSRR)   <- bus lock
    rtl822x_read_mmd()
      rtlgen_read_vend2()
        __mdiobus_c45_read()
          r8169_mdio_read_reg_c45()
            r8168_phy_ocp_read()

r8168_phy_ocp_read() writes the GPHY_OCP command register and polls it,
and it takes no driver lock of its own:

	RTL_W32(tp, GPHY_OCP, reg << 15);

	return rtl_loop_wait_high(tp, &rtl_ocp_gphy_cond, 25, 10) ?
		(RTL_R32(tp, GPHY_OCP) & 0xffff) : -ETIMEDOUT;

Before this patch, rtl_fw_write_firmware() reached the same GPHY_OCP
sequence without the bus lock:

rtl_readphy()/rtl_writephy()
  r8168g_mdio_read()/r8168g_mdio_write()
    r8168_phy_ocp_read()/r8168_phy_ocp_write()

Firmware loads during open, resume or reset:

rtl8169_init_phy()->r8169_hw_phy_config()->r8169_apply_firmware()

If a hwmon read runs during a firmware load, can the two command/poll
sequences overlap? A firmware PHY write could then be lost or go to the
wrong register.

Paged C22 accesses that write register 0x1f also change tp->ocp_base,
and the firmware sequence depends on that value.

If so, could the commit message describe this race and add a Fixes: tag
so that stable kernels get the fix? For example:

Fixes: 33700ca45b7d ("net: phy: realtek: add hwmon support for temp sensor on RTL822x")

>  		/* At least one firmware doesn't reset tp->ocp_base. */
>  		tp->ocp_base = OCP_STD_PHY_BASE;
> +		if (tp->phydev)
> +			phy_unlock_mdio_bus(tp->phydev);

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261125090217.1198-1-javen_xu%40realsil.com.cn
