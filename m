Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797306560;
	b=Uo1xROEdThkPRaDW7PQws/N8jA9HCHv4NiRi3Gc4kFKJxrDfdpDqgJ+of+cvoN0aIe/r
	 E9FQyWHUTJTEI6SmCWsi3/uHyldZgKPm0S3ViBcZ824V0WYeyTx1Vaqt5Vj74gWih0R27
	 esoT/1/lhx2GaQl6FrrXSFhvgQrioWPFVAKmLrzb9fJSKPWkfTI+ALSco3W6XnpXUiM1r
	 8oOeiGPPIc0+t+VyCC7djdkK6EXJ+5V+zJ8fszvluowc9SKXY+kTGZ2gWDzRQ2SRb3dBd
	 5X1mwK8+lfdY9fNdCSJjAxaSpAtR2zRXpH0R0bNB6lNQjpE8a/0zth/jNjF6HRsTJDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797306560;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Djel1yRWKvzEZFdaaIFTXzzBWUZGk3FZ/Bt1aSiMOmo=;
	b=IWYTBAQitD/27MhxgH5bszWPgnOBt1UA+HI/GJlZfI7xGPFLUF8nvGdHGvS67XVjTlJl
	 quh/C6hyntei1QWKkJ3KT40dgWRifsg73x0jSu8W3VY6eOboo5Q7JzZles6qV96BKoIfv
	 33XWknXZZrBFcgSrO+zhZmgA9BdpIVNH2SC0YjqqgR9fzjrn/XcjTrTHZBcii+5+2cr1I
	 PMDER7Wg2GJEleDF9Tpn1WcG9lbUX6w2Tm6OZePAOptfnW+Lyx92NL1mKFDkS3o04etAc
	 BeMFR5mVi9SSijqc/ofAKLx6KmyGj06d/VIIERijGRlY9HaDwYpBKYX93h82KcdadDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fY4mgXEN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DC7E606A31D;
	Tue, 15 Dec 2026 03:49:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fY4mgXEN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F37B51F00936;
	Tue, 15 Dec 2026 03:49:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797306560;
	bh=Djel1yRWKvzEZFdaaIFTXzzBWUZGk3FZ/Bt1aSiMOmo=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=fY4mgXENmAAqnCL6N2LUduqXsdmNsrfVq58+QP6O9yXXPuZFSMH9nvXNxbfbW4t82
	 8Dbu9Hk8ObZtmnq6ECUnA86I2VbgvqihpghrTIbQnw4xiN5jH75pXiIvEJr3/EKwsz
	 YU1ZCAmidmIWE7qZpTpPgjUzvY6GUAbTl8ddHEptsBH9PUw3VHrkDpIJCRwXOpPMCJ
	 4Gp64LrF+j4L8GXLD9pDlWhQdhiHEjO+CkWn45pmO/F9X0IiJ2jww3kqIGQcUjEuwC
	 nEPekfFWff7Q5QY9rQEBZh1Ir8tRPn4ECat3zLJo5dooc9iQMHTfL7/OgtMGl3Js62
	 hnHFppMXgPisA==
Subject: Re: [PATCH net-next v22 07/15] net: dsa: realtek: rtl8365mb: add VLAN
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
Date: Tue, 15 Dec 2026 03:49:18 +0000
Message-ID: <179730655844.3136.10323497716437365813@kernel.org>
In-Reply-To: <93918098-e75e-4b3d-814d-34b5ede06189@yahoo.com>
References: <93918098-e75e-4b3d-814d-34b5ede06189@yahoo.com>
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

- [Low] The commit message and a new code comment say the recovery path
  relies on something DSA never does.
- [Low] Two new comments describe a narrower case for invalidating the
  cached IVL state than the code implements.

--

net: dsa: realtek: rtl8365mb: add VLAN 4k/IVL for family D

This adds a two-word 4K VLAN table pack/unpack for family D chips. It also
makes IVL_EN on active entries follow a switch-wide policy derived from the
ports' VLAN filtering state. Used VIDs are tracked in a bitmap so a toggle
only rewrites entries in use, followed by an L2 flush, with best-effort
rollback on errors.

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

> +	lockdep_assert_held(&priv->vlan_lock);
> +
> +	fi = rtl8365mb_get_family_info(priv);
> +	can_rollback = priv->vlan_4k_ivl_valid;

[Severity: Low]

Is the header comment above accurate? It says the state is left invalid
only "after an earlier rollback failure". The rollback label, though,
clears the flag every time, before the rollback is even tried:

rollback:
	...
	priv->vlan_4k_ivl_valid = false;

	if (!can_rollback)
		return ret;

Any failed read, write or flush therefore invalidates the state, even when
the rollback then restores every entry.

can_rollback comes from that same flag, so the next call runs with
can_rollback == false. If that second attempt also fails, it returns
without rolling back. The used 4K entries can then be left with mixed
IVL_EN values until a later refresh succeeds.

The comment in rtl8365mb_vlan_4k_port_set() uses the same narrower
wording: "If the cached state is invalid after a rollback failure, use the
last known state here".

The commit message does say the state is invalidated "even if the table
rollback succeeds", so that the L2 flush is retried. One flag now covers
both "table state known" and "L2 flush pending". Could the comments be
updated? Alternatively, could rollback permission be tracked separately
from the flush retry?

[ ... ]

> +rollback:
> +	/* Even a successful table rollback cannot rule out dynamic entries
> +	 * learned with the temporary IVL/SVL key. Force the next filtering
> +	 * operation (including DSA's error restore) to rescan the table and
> +	 * retry the L2 flush instead of accepting the cached state.
> +	 */
> +	priv->vlan_4k_ivl_valid = false;

[Severity: Low]

Does DSA's error restore ever call back into the driver after a failure
here? This comment and the commit message both rely on it:

  Invalidate the state after any failed transition, even if the table
  rollback succeeds, so DSA's error restore or the next filtering operation
  rescans all used VIDs and retries the L2 flush. This also removes dynamic
  entries that may have been learned with the temporary IVL/SVL key.

In dsa_port_vlan_filtering() in net/dsa/port.c, a driver error returns
right away:

	err = ds->ops->port_vlan_filtering(ds, dp->index, vlan_filtering,
					   extack);
	if (err)
		return err;

The restore: label only runs when dsa_user_manage_vlan_filtering() fails
after the driver op has succeeded. By then
rtl8365mb_d_vlan_4k_refresh_ivl() has returned 0 and vlan_4k_ivl_valid is
true again.

Suppose rtl8365mb_d_vlan_4k_set_ivl() fails on a table access or an
l2_flush error. The dynamic entries learned under the temporary key are not
flushed, and nothing calls the driver again. They stay until they age out,
or until a later real filtering transition reaches refresh_ivl().
dsa_port_vlan_filtering() returns early when the state does not change, so
a retry needs an actual transition.

The commit message also says such entries "must not occupy LUT slots".

Should this error path flush the dynamic entries itself? Or should the
comment and the commit message drop the reference to DSA's error restore?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/4ed49960-855f-4c31-b009-3ecb9ac7fb5e%40yahoo.com
