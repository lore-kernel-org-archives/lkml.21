Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797522143;
	b=Dr9eSMISkvlLZt28iZztZNpcqf6rN+b4U0ci/XaPIp1xXmnGMhXrnL1S5GXs4WiAG2kn
	 +RkPV5ByfGWMjYL82NHRVxcxTReQvkXt1mKEtc2+JcvvMmMlCdS97fTJaJYMb39GQirlI
	 uKW70G4dg4OsqGhKI24KjipbTKSggoVbNyr0fFeog8XroZhvtXe/DLBp5T90keedVxGnR
	 KwYNSXGbigCYWozCAqM5afm21cTwxty38g8hrXBZPQHSVAaXlkbG9tFlFp+0nj7dzKjYA
	 9y9NzrLZIHfrh8HrGUjkqj4C8KhKv6/sntqp/fDd4k6IK3qY1TyWEjT5YxfrzDn77TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797522143;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=dxNLuBoZDLaGgJYEeJuk1W4DYftMlx5u3tqy9kdDs/8=;
	b=OOh9YjnXcriiYhwtGmm1e0tv+Nj0lHWqc1Xsos+WmzMQXN8DPkLmKth1OwsPdXBFgege
	 bS+BVsY5fIL7ko67huxJoAcG+8pEdlL+8NjoPGo7YUVF8XQdhXT2lMzyYQsayoqgmXvBh
	 XwDaKEfkjZ8jtLLCyYVUBeWddgDifuNljsMpZgr/jK5S72lq7XkKNBLZqOXqPTEHpbdKo
	 nT4jleNcmrx+mUS8c1mbb4PANP41jHmjRTuFGg1XNzOzpUC6lIGvyyxWV11cee3BRxSc0
	 ZzMnKW+tOMD00Ok+ieIj1oRujoHgRXH0guBDP9z22WXLXNBdIet4V8Ntu8/cCAPoUYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QnWzBdti;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5A73606A338;
	Thu, 17 Dec 2026 15:42:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QnWzBdti
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE92B1F000DB;
	Thu, 17 Dec 2026 15:42:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797522143;
	bh=dxNLuBoZDLaGgJYEeJuk1W4DYftMlx5u3tqy9kdDs/8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=QnWzBdtiDikEDnAXjxUzMQF2dutUUFXJ0XCZor4YX5NZBMwSQBx4VqWjBCLLjs5JI
	 /0X0qcdd5fnEmuqVmmPO5sHQ1+mjk3/Bz0hGvSzhvjU/Rl1HWGcncP70/vov0wlnev
	 Lfo+HicN1pbi82Ka89s8W7k75r/23UT0K4rXvOwnFgKlKwp7rfwbvc2Rg8Yu0bsE4C
	 7xzKJQ/ufnz6WBKMxqCP8P3uVP+ds4JdrM/IA5u8rp0ze7CCCVsWOcY9Ms1BPRtuiz
	 qBm4TB3IHb1I7vj+bf0P7iCPedlftYGSNAAV6jhi6iLLCtko3lKvHOCC5IghOnyUSh
	 IvyokXTYTWaRQ==
Subject:
 Re: [PATCH net-next v8 2/4] r8169: hold MDIO bus lock while loading firmware
From: netdev-bot+sashiko@kernel.org
To: javen_xu@realsil.com.cn
Cc: andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk,
 davem@davemloft.net, edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
 nb@tipi-net.de, maxime.chevallier@bootlin.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, daniel@makrotopia.org, vladimir.oltean@nxp.com
Date: Thu, 17 Dec 2026 15:42:22 +0000
Message-ID: <179752214238.3147.14994858964965878127@kernel.org>
In-Reply-To: <20261214064136.617-3-javen_xu@realsil.com.cn>
References: <20261214064136.617-3-javen_xu@realsil.com.cn>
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

- [Low] The commit message for "r8169: hold MDIO bus lock while loading
  firmware" reads like general hardening ("so other phylib users cannot…

--

r8169: hold MDIO bus lock while loading firmware

This patch takes the MDIO bus lock around rtl_fw_write_firmware() in
r8169_apply_firmware(). The goal is to stop other phylib users from
interleaving their PHY accesses with the firmware sequence. The lock is
skipped when tp->phydev is NULL.

> rtl_fw_write_firmware() accesses PHY registers directly, bypassing
> phylib. Hold MDIO bus lock meanwhile, so other phylib users cannot
> interleave their accesses with the firmware sequence.

[Severity: Low]
Should the commit message describe the specific race this closes, and add
a Fixes: tag?

The comment this patch adds in r8169_apply_firmware() names the user that
conflicts:

    /* Keep phylib users (hwmon) off the bus meanwhile. */

The commit message, though, reads like general hardening. That hwmon user
comes from commit 33700ca45b7d ("net: phy: realtek: add hwmon support for
temp sensor on RTL822x"). In that commit, rtl822x_probe() registers a hwmon
device for the integrated PHY on RTL8125/RTL8126.

A temperature read from sysfs takes this path:

rtl822x_hwmon_read()
  phy_read_mmd(phydev, MDIO_MMD_VEND2, RTL822X_VND2_TSRR)
    r8169_mdio_read_reg_c45()
      r8168_phy_ocp_read()

r8168_phy_ocp_read() writes an address to the single GPHY_OCP register,
polls, then reads the data back. Only the MDIO bus mutex serializes this:

	RTL_W32(tp, GPHY_OCP, reg << 15);

	return rtl_loop_wait_high(tp, &rtl_ocp_gphy_cond, 25, 10) ?
		(RTL_R32(tp, GPHY_OCP) & 0xffff) : -ETIMEDOUT;

Before this patch, rtl_fw_write_firmware() used the same GPHY_OCP register
through rtl_readphy()/rtl_writephy() without holding that mutex. It also
changed tp->ocp_base through r8168g_mdio_write().

A temperature read can overlap a firmware load on open, resume or reset.
If that happens, the two OCP sequences can interleave. The firmware's
PHY_READ results, which feed the conditional skip opcodes and
PHY_WRITE_PREVIOUS, could then contain data from the other access. The
temperature value could also be wrong.

Kernels from 33700ca45b7d onward have this race. Nothing in this patch
marks it for stable backport, and it seems to be part of a net-next
feature series. Would it make sense to add a Fixes: tag and send this
patch to net separately?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214064136.617-1-javen_xu%40realsil.com.cn
