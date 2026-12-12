Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797070262;
	b=nFcxQzwhl7EebPsxbdyrxvKgXRqZKlR/5KV4KK/qSjgiYVLNE9AMqJCBIrIdOc6dK9F8
	 CWvoqS1YxjYO63yF+a4Fpf065cFzmHbJZUqAIhzwPN26DCZ8EKsj33yhTsGu9Bviq0huF
	 GpDIvmorwBzaEUR0bZ32OLGfT6n3aXqmfwM/TRf33c0Yxh1kcAiMqqfFr6hGJCYjvqUwS
	 0EFOoHTZKRHIyA+0RiuPom+hcKVEv6dlZqBZF7gX+16gPKueszrau8+kHNBq6NhOw8SRQ
	 BQjtdAvB3U0N0fPgegO8+7M801zKG/8lqdllEM5uX/had2m9k5g2wYbNl5y2TqW2HPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797070262;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=h+CBCkTfV7c+fIDISNupmDUJytUXkbtNvDlrKmWfsgw=;
	b=ZFucHmS2Hwuxy8cstApn6wu0BS0K1yRa00GFiWhGBUT4MJykjhGVAeyJ3WuVXMw7t7eN
	 pE6TvarUEeOP2uJJa+OMsKW3K53vPj2JgGmh6AH88WSbpLQbzeGsFyDQcYVX7nnrobP+T
	 5DoanqDvCWKoaoE3/u4Sz7tb4xkxSTAc/pjK4b9gR/AuHY+hZkCcsQ33u9A9dG277qyol
	 SOPGUm14GbL+3cGUVQdJV4aAYXgxzyGIe7YoFs0peGwK4mpOlAvNYkYDYPLm3+DcODp+P
	 ZEX3wsoNTafJpS2xdCK+Sx+FSZtAIen+ABcqknYFrNe0vQ+JF/Q7KHGRTsjy5/cMLng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SOvjLrhB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06749606A32F;
	Sat, 12 Dec 2026 10:11:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SOvjLrhB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D18601F00936;
	Sat, 12 Dec 2026 10:11:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797070261;
	bh=h+CBCkTfV7c+fIDISNupmDUJytUXkbtNvDlrKmWfsgw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=SOvjLrhB2wwnGWETMf9wGfKhC7/2TsoN8nK4cEh+ib0gBaETxy2GIvFdQLQiqSYwT
	 vE87r5QcOzLO8Ri26dEn1pYPOv8MRlopzLGO0lUqT9fS4n3svmoImSsxchPgWSy83E
	 xFi3vsp1HKmOJVQtWw6wyRCublaKvd8bs0fxGWcajKfXSt5IDP/o4R0tokNXxdnxgo
	 MjZHBwhvoBiEfe83fZuYKoVNXjFvx2jNgleBpmnJA2widSQ++xwv4G7N0EWEHO0Co8
	 YjI6iCj6ZYblnutTHsPsKW7tfNfsE/kxjUFxpJ954x+zKIEyIlINu30JxXPc81Zjeq
	 gDS//z6AGYqqw==
Subject:
 Re: [PATCH net-next v7 2/4] r8169: hold MDIO bus lock while loading firmware
From: netdev-bot+sashiko@kernel.org
To: javen_xu@realsil.com.cn
Cc: andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk,
 davem@davemloft.net, edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
 nb@tipi-net.de, maxime.chevallier@bootlin.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, daniel@makrotopia.org, vladimir.oltean@nxp.com
Date: Sat, 12 Dec 2026 10:11:00 +0000
Message-ID: <179707026037.3148.5121320282291445197@kernel.org>
In-Reply-To: <20261208092343.778-3-javen_xu@realsil.com.cn>
References: <20261208092343.778-3-javen_xu@realsil.com.cn>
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

- [Low] This patch fixes a race that already exists in the tree and that
  an unprivileged user can trigger, but it is not marked as a fix: there…
- [Low] The commit message justifies the lock only by saying
  'rtl_fw_write_firmware() accesses PHY registers directly'.

--

r8169: hold MDIO bus lock while loading firmware

This commit takes the MDIO bus lock around rtl_fw_write_firmware() in
r8169_apply_firmware(), so other phylib users (hwmon) cannot interleave
their accesses with the firmware sequence. The lock is released only after
tp->ocp_base has been restored to OCP_STD_PHY_BASE.

> diff --git a/drivers/net/ethernet/realtek/r8169_main.c b/drivers/net/ethernet/realtek/r8169_main.c
> index 1da64c6e39e26..1dc98e9d85d33 100644
> --- a/drivers/net/ethernet/realtek/r8169_main.c
> +++ b/drivers/net/ethernet/realtek/r8169_main.c
> @@ -2686,9 +2686,14 @@ void r8169_apply_firmware(struct rtl8169_private *tp)
>  
>  	/* TODO: release firmware if rtl_fw_write_firmware signals failure. */
>  	if (tp->rtl_fw) {
> +		/* Keep phylib users (hwmon) off the bus meanwhile. */

[Severity: Low]

This comment names hwmon as the other phylib user. Is this a race that
already exists in the tree? If so, should the patch carry a Fixes: tag?

Commit 33700ca45b7d ("net: phy: realtek: add hwmon support for temp sensor
on RTL822x") registers a world-readable (0444) temp1_input/temp1_max hwmon
device on the RTL822x PHYs integrated with r8169. Reading it goes through
this path:

rtl822x_hwmon_read()
  phy_read_mmd(phydev, MDIO_MMD_VEND2, RTL822X_VND2_TSRR)
    r8169_mdio_read_reg_c45()
      r8168_phy_ocp_read()

That path uses the shared GPHY_OCP register. Only the MDIO bus lock
serializes it.

Before this patch, r8169_apply_firmware()->rtl_fw_write_firmware() drove
the same GPHY_OCP register through rtl_writephy()/rtl_readphy() and
tp->ocp_base without taking that lock. rtl8125b_hw_phy_config(),
rtl8125d_hw_phy_config(), rtl8126a_hw_phy_config(),
rtl8127a_1_hw_phy_config() and others reach it through rtl8169_init_phy()
on ifup, resume and reset.

An unprivileged sysfs temperature read during firmware loading could then
interleave OCP transactions with the PHY patch sequence. That could
corrupt the PHY firmware patch or return a bogus temperature reading.

This patch sits in the middle of a net-next PTP series. Would it make
sense to add "Fixes: 33700ca45b7d" and route the patch to net separately?
That way stable kernels that carry 33700ca45b7d would get the fix.

> +		if (tp->phydev)
> +			phy_lock_mdio_bus(tp->phydev);
>  		rtl_fw_write_firmware(tp, tp->rtl_fw);
>  		/* At least one firmware doesn't reset tp->ocp_base. */
>  		tp->ocp_base = OCP_STD_PHY_BASE;
> +		if (tp->phydev)
> +			phy_unlock_mdio_bus(tp->phydev);

[Severity: Low]

This isn't a bug, but is the commit message complete? It says:

  rtl_fw_write_firmware() accesses PHY registers directly, bypassing
  phylib.

rtl_hw_start_8117() also calls r8169_apply_firmware():

drivers/net/ethernet/realtek/r8169_main.c:rtl_hw_start_8117() {
    ...
	/* firmware is for MAC only */
	r8169_apply_firmware(tp);
}

On that path the firmware goes through mac_mcu_write()/mac_mcu_read() and
does not touch PHY registers. The PHY MDIO bus lock is still taken
whenever tp->phydev is set.

On that path, the lock seems to be protecting the shared tp->ocp_base.
mac_mcu_write() rewrites it:

drivers/net/ethernet/realtek/r8169_main.c:mac_mcu_write() {
	if (reg == 0x1f) {
		tp->ocp_base = value << 4;
		return;
	}
    ...
}

The phylib c22 accessors r8168g_mdio_read()/r8168g_mdio_write() use it
for every PHY access:

	return r8168_phy_ocp_read(tp, tp->ocp_base + reg * 2);

The "Restore tp->ocp_base before releasing the bus lock" reason appears
only in the v4 changelog below the "---" line, so it won't be kept in git
history.

Could the commit message mention the shared tp->ocp_base state? It could
also say that the lock now covers the RTL8117 MAC hw_start path, not only
PHY configuration.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208092343.778-1-javen_xu%40realsil.com.cn
