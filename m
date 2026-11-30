Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796051564;
	b=tdqMQcZmVdgqgaPFjvzhbdOPgmSBGJ/Q/nHVRvN1BK14m6+K25Fg7uG3SgSN5tFpCHRa
	 e7ZVaDErb3Hkgss9+hSpRGjYtHpnhmrtqGtoc7x2P8Q02r86q1CciaHzPsgsae4Hl8lNK
	 JBDVu/Ik18DZN1YF5S1iK1Xg6D7BvmTYsKlnCpomtg8dYt6BEpxqxxmBOrOjqNLF3h/Pm
	 wo0wGGbo2UxY2IH5llIyd1sFqPr9CpZbPKvtoK8VcX7l9KoWjlR85k2z/hqd9P3cBqsQv
	 AF/8VIXQiXTzMYkIYLP99V7W/QODrreo4UQ4JvQpWhAdnkNy0F5hqpPGhxKiXQmelig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796051564;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=hpY3IGwADJhfwIuU/QAaV6aeoo9FPc4wyCzkVDQa6So=;
	b=WM4cBbdCuwFGjwja+RzaHGWhHfaIIJGMWoXf9jq1CPwXd6U6eUQRNuzUe6OZBaCGIpqz
	 G9SK7XdLw/zvE2GaEgr4grgCj5alQJH650P7fbgbptT2pKPgpYm90uIvQvu3wnL55BBNc
	 3RJuiet6zmcrMCOcNl1m0wjCQitZSM462ZF9+ZOXbJkNND844gsT18SNn0Q62M5Nz0zHO
	 mQPofVdusTMyYAjINtsxS0YQ6RU0op3pF+56P4F13dfpvMZ1TZ/Dlbliha+QA6xN2NBA4
	 f/UAaLWNGLC7RyuOMc2SNVj7jAGAvQljlAGhlyx4rVtkVfE4fa5gp0+Co5FqrA3LMuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C7rNAiV6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69959606A327;
	Mon, 30 Nov 2026 15:12:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C7rNAiV6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A57B91F00899;
	Mon, 30 Nov 2026 15:12:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796051563;
	bh=hpY3IGwADJhfwIuU/QAaV6aeoo9FPc4wyCzkVDQa6So=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=C7rNAiV68cguXzbvjw7MEzfZacrVSjM4mZDE/nsf4p5jDuUE3o8IxPu4znMCXlGiO
	 KJavvq4FaWfo6mJgmfcAK0bpfkpCcUQJbsa+sa89ump58Tpjjs4UxJ63WA5OfCPx58
	 YqgVVFfrf5LcelNemCnmp0lR+eP2Kf8cbZHiCTxq8uv+LUkYhkbinc1PPlC3dHfDun
	 Nn3kUGPQdoIFf5o+XcGsByGjE8QxRfkH4E+wbN/Iob7R536oIJW2rr7FTEopS/BTws
	 nSmSMgBywE9Os5BoUDE38zJ51zeWDQRH55XKnACak7ESZKkJfip9awwSrZRf4Mq4pe
	 m7hgOwOWrd+Tw==
Subject: Re: [PATCH net-next v16 05/15] net: dsa: realtek: rtl8365mb: set
 RGMII mode for family D
From: netdev-bot+sashiko@kernel.org
To: namiltd@yahoo.com
Cc: linusw@kernel.org, andrew@lunn.ch, olteanv@gmail.com, kuba@kernel.org,
 davem@davemloft.net, edumazet@google.com, pabeni@redhat.com,
 linux@armlinux.org.uk, luizluca@gmail.com, maxime.chevallier@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 alvin.sipraga@analog.com, gusfmora@gmail.com, kuncy7@gmail.com,
 fabianotassotti@gmail.com, gabonpivovich@gmail.com, contact@c127.dev,
 o.rempel@pengutronix.de
Date: Mon, 30 Nov 2026 15:12:42 +0000
Message-ID: <179605156215.3146.13883366234942897082@kernel.org>
In-Reply-To: <030d0d9d-f7b4-44d5-bfe6-57c9eb289cf9@yahoo.com>
References: <030d0d9d-f7b4-44d5-bfe6-57c9eb289cf9@yahoo.com>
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

- [Low] The commit message of "net: dsa: realtek: rtl8365mb: set RGMII
  mode for family D" says the EXT1 pin controls are now programmed in…

--

net: dsa: realtek: rtl8365mb: set RGMII mode for family D

This patch programs the family D EXT1 RGMII settings: pin drive and
slew controls, clearing the EXT1 RGMII TX clock delay field, the
TOP_CON0 pin mux, and disabling SerDes 1. It also stops advertising
RGMII on port 7 in rtl8365mb_phylink_get_caps() when MAC4 owns the
EXT1 pins.

> Program the EXT1 pin controls explicitly when selecting RGMII instead
> of relying on values inherited from the family C initialization table.

[Severity: Low]
This isn't a bug, but is the wording "inherited from the family C
initialization table" accurate?

The old common jam writes were moved into rtl8365mb_c_init_jam by the
earlier "add chip family infrastructure" patch, and only
rtl8365mb_family_c references that table:

static const struct rtl8365mb_jam_tbl_entry rtl8365mb_c_init_jam[] = {
	{ 0x13EB, 0x15BB }, { 0x1303, 0x06D6 }, { 0x1304, 0x0700 },
	{ 0x13E2, 0x003F }, { 0x13F9, 0x0090 }, ...

In the final state of the series, rtl8365mb_family_d (added in "add
support for RTL8367S-VB") has no jam_table. That means
rtl8365mb_switch_init() never writes the family C values for 0x1303,
0x1304 or 0x13F9 on family D. Family D starts from reset, EEPROM or
bootloader state, not from the family C table.

The later paragraph's "reset or bootloader value" reason for clearing
EXT_TXC_DLY[5:3] is correct. Could the sentence above be reworded the
same way, perhaps a leftover from an earlier revision?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/aebcc7f6-d5f8-4157-b63a-e2e707d9859b%40yahoo.com
