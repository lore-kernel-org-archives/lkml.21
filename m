Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797477683;
	b=Q2tcHbkO6IVBAp+wXiNuCWjCxlQB57puC/1vIi422FJ4UzYa+87cBJEV25Yqd7QbmaL6
	 zC2kw2t5DtXF9EanBor8+Vc8ZlJMZFccDF6xY3kqBLyxOcTazTUsttNUNg+etLuQlSHZV
	 ItmBNOc2faR2W9EigvLu6FNIDE12GAil9jU+6SHNBENi8BE1yyNOtJVhMB6abWHV3lXHt
	 DC4oJP5byZwhqfDa1CGDYY4ogOeDYUaZ4s6LhDqrYmVzQ6280XzREqrW1/43sukx9H0pV
	 b3l7LaGc1UPrB73X9vJ8cH/V2nrTnVKji4Dcn96lpBP1Mljt8GKWRotnIrwzGiF8ZeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797477683;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=ypTu2D205BQJbyBFBdbj5LPE+nZDnxQKhx6g0Xq/WVc=;
	b=wHrLkFOTb2SQxWbOJIWyfownW6mN9uzkSDIHDu+T/vSzrJ5v1Gx6HQSfZFJOdHzAkE9G
	 pn/3IWILvoHBUIO142ZP31W6IshtZcoKBmN0XXQv9zWDemWcoPJBO+q03lZmvBBGybf0A
	 tkQGvvnMaZq7uH5SYMU6qTnWBgsEuJJMrLezAUffDb3Jol7flqtwW+A4y5GzwL9ivcIC9
	 wDwqFlMDIbS6XujtLLdNzUdsKWogDq7U9ODGjRUXk2ga9DJcnBu3qwEOHnr/J1AG/m0v4
	 9a0Sp5f7LXzml1DtXIqETtHxE+kwkxSViLEXMBNybbkPbhGfE70mVs+lVdXhoHVBM4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EkDDXXWC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2339606A320;
	Thu, 17 Dec 2026 03:21:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EkDDXXWC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6379C1F00936;
	Thu, 17 Dec 2026 03:21:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797477683;
	bh=ypTu2D205BQJbyBFBdbj5LPE+nZDnxQKhx6g0Xq/WVc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=EkDDXXWCGNWjgKIRyR54ABUfkfL9Z0+/3hzaecHKLVNEnbWgAtZn5ESIJbzQ1GRTr
	 k5PIUQi9KTEXJF/hy+64x4iovdzNoTkMvFWObwneUwPuePevQMaosboyvoUYsseZRx
	 lm5D7L85cRsQnmg3TaXQ03uYcujcLIaD+5AWm0BVQW9D1WTWxIGp7/pGmOblbC69aJ
	 hqmpro0LNAPxFgmgcL6Yj2ia95cyPcwOxB/5mVvcck8TDOoxx0MQVHNIx/TpQVTUEi
	 M+CAudPXJgX+YRXRFlUF0X1Inc8UfMEvmO4W8wyKvjadwDeQ9wVuUqnW0px0x4h4aL
	 regoxu/eb/JCQ==
Subject: Re: [PATCH net-next v25 07/15] net: dsa: realtek: rtl8365mb: add VLAN
 4k/IVL for family D
From: netdev-bot+sashiko@kernel.org
To: namiltd@yahoo.com
Cc: linusw@kernel.org, andrew@lunn.ch, olteanv@gmail.com, kuba@kernel.org,
 davem@davemloft.net, edumazet@google.com, pabeni@redhat.com,
 linux@armlinux.org.uk, luizluca@gmail.com, maxime.chevallier@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 alvin.sipraga@analog.com, gusfmora@gmail.com, kuncy7@gmail.com,
 fabianotassotti@gmail.com, gabonpivovich@gmail.com, contact@c127.dev,
 o.rempel@pengutronix.de
Date: Thu, 17 Dec 2026 03:21:21 +0000
Message-ID: <179747768192.3147.3918359864772833874@kernel.org>
In-Reply-To: <9160eca9-fdda-4e9b-858a-6b0672e83554@yahoo.com>
References: <9160eca9-fdda-4e9b-858a-6b0672e83554@yahoo.com>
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

- [Medium] In rtl8365mb_d_vlan_4k_set_ivl()
  (drivers/net/dsa/realtek/rtl8365mb_vlan.c), one flag,…

--

net: dsa: realtek: rtl8365mb: add VLAN 4k/IVL for family D

This patch adds a two-word 4K VLAN table pack/unpack for family D. It
also makes IVL_EN follow a switch-wide policy derived from the ports'
VLAN filtering state. A vlan_filtering transition rewrites IVL_EN on the
used VIDs tracked in a new bitmap, flushes dynamic L2 entries, and tries
to roll back on failure.

> diff --git a/drivers/net/dsa/realtek/rtl8365mb_vlan.c b/drivers/net/dsa/realtek/rtl8365mb_vlan.c
> index 566c6bc1449af..e2b97f1239fc6 100644
> --- a/drivers/net/dsa/realtek/rtl8365mb_vlan.c
> +++ b/drivers/net/dsa/realtek/rtl8365mb_vlan.c

[ ... ]

> @@ -277,6 +326,179 @@ int rtl8365mb_c_vlan_4k_write(struct realtek_priv *priv,

[ ... ]

> +/* Set IVL_EN of every 4K entry in use to @want_ivl. If the current state is
> + * known, a failed update is rolled back to it. If it is unknown after an
> + * earlier rollback failure, leave it invalid on error so a later call retries
> + * the complete scan. Must be called with &priv->vlan_lock held.
> + */
> +static int rtl8365mb_d_vlan_4k_set_ivl(struct dsa_switch *ds, bool want_ivl)
> +{

[ ... ]

> +	fi = rtl8365mb_get_family_info(priv);
> +	can_rollback = priv->vlan_4k_ivl_valid;
> +
> +	for_each_set_bit(vid, priv->vlan_4k_used, VLAN_N_VID) {
> +		cond_resched();
> +
> +		ret = fi->vlan_4k_read(priv, vid, &vlan4k);
> +		if (ret) {
> +			failed = vid;
> +			goto rollback;
> +		}
> +		if (!vlan4k.member || vlan4k.ivl_en == want_ivl)
> +			continue;
> +
> +		vlan4k.ivl_en = want_ivl;
> +		ret = fi->vlan_4k_write(priv, &vlan4k);
> +		if (ret) {
> +			failed = vid + 1;
> +			goto rollback;
> +		}
> +	}

[ ... ]

> +rollback:
> +	/* Even a successful table rollback cannot rule out dynamic entries
> +	 * learned with the temporary IVL/SVL key. Force the next filtering
> +	 * operation (including DSA's error restore) to rescan the table and
> +	 * retry the L2 flush instead of accepting the cached state.
> +	 */
> +	priv->vlan_4k_ivl_valid = false;
> +
> +	if (!can_rollback)
> +		return ret;

[Severity: Medium]
Can two failed transitions in a row leave the 4K table with mixed
IVL_EN bits?

Every failure clears priv->vlan_4k_ivl_valid before the restore loop
runs. Nothing sets it back when the restore succeeds. The only place
that sets it to true is rtl8365mb_d_vlan_4k_refresh_ivl(), and only after
a fully successful transition:

	ret = rtl8365mb_d_vlan_4k_set_ivl(ds, want_ivl);
	if (!ret) {
		priv->vlan_4k_ivl = want_ivl;
		priv->vlan_4k_ivl_valid = true;
	}

Consider this sequence on family D:

1. A vlan_filtering transition fails in rtl8365mb_d_vlan_4k_set_ivl().
   This can be a table read or write error after some lower VIDs were
   flipped, or a failure in rtl83xx_port_fast_age_checked() after the
   full scan. The restore loop then restores every entry, but
   vlan_4k_ivl_valid stays false.

2. The next transition calls rtl8365mb_d_vlan_4k_set_ivl() with
   can_rollback = false.

3. That attempt also fails at VID N. The function returns at the
   if (!can_rollback) check above without restoring the VIDs below N,
   and nothing is logged for them.

rtl8365mb_port_vlan_filtering() then unwinds the egress mode, frame
filter, transparent VLAN and ingress filtering, and DSA keeps the old
dp->vlan_filtering.

At that point some used VIDs would be in IVL and others in SVL. Would
the VLANs left in SVL share one learning key while the bridge is
VLAN-aware? Meanwhile rtl8365mb_vlan_4k_port_set() keeps writing new
entries with the stale priv->vlan_4k_ivl. This lasts until another
vlan_filtering transition rescans the table.

The comment above the function says rollback is skipped only when the
state is "unknown after an earlier rollback failure". The code skips it
after any earlier failure, even one whose rollback succeeded.

Could this use two separate pieces of state? One would record whether
the table contents are known, and the other whether an L2 flush or
rescan is still pending. A successful restore would then leave rollback
available for the next attempt.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/9d1c4cee-d768-44a5-8a5e-bdd666391f53%40yahoo.com
