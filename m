Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797162764;
	b=YsYEMAUR1cfPPxMk20D6MZtMkNJPRO/vZ2NCmMdyCWr55aYTz7wLXKfI7Lb3khNqko5G
	 IvOFZ+96aMhSNa9p50b8wBCS8EFmUczKeK4mX9VI3ExWfTsJkWWZheAGmcYhoVR5vbGXn
	 DdyBLVhRG/75kkSYisM1cPP4jTBWQl/YWUtYs/1Pk/fvcWankDWu7roH0SbJ+k1ye+kEX
	 lpBiDLdMLW5FIRvXPAev92l63TgJIihGt+lEMXmb1wF4X7IDyXn4lrSqB4/Pg8V142Cg3
	 BDemdTdwMY+rJ0FvtzA4IF3Is7LQfpTpqQLZrRxdmqiw1jmiDS9yp3+qhf85SMeWjqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797162764;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=5ggLnRAwps0BmLwnMiqqPaCD+dBIUiKRR6rt8aLizx4=;
	b=1OHzcFN0HpjqGayqPfOOLzRdTMLvehEqlcnwMk2zoag5+JutUmgbwAetPsrIKihi/f8k
	 pC7JQ1Ze9gByUbCjo5q/7qxlZjykpAhBYrInJ9bx1Sqlhc25iMmQLBs2KhY53gpaWf5p+
	 WRTV480pR/zz66opPqPYFv/Cpq9Y49D4hVBLm271DOXN87ObAOABh30cyJcA64hQ5UM5z
	 B2jrsM0UXNkk053RpFyKKvITLntofYoVVokGlEIfxVJ7NHdBFHQirmuj3664+gaocqIGG
	 8/ob2VErPLqwZKNCLHWy39XenSjGUG9OVlenN8Bjx3kwWjsNKUYSsT6XCn6vRwh/Tsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bfnGPxXq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5727C606A32C;
	Sun, 13 Dec 2026 11:52:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bfnGPxXq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D45F91F01566;
	Sun, 13 Dec 2026 11:52:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797162764;
	bh=5ggLnRAwps0BmLwnMiqqPaCD+dBIUiKRR6rt8aLizx4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=bfnGPxXq20Cqx1yLgLu149uAYpp5XVdHybRGmvpuuIa61HTS+EfgPUhIvxB2w7z8N
	 DhTfr5zlxrhdPHnaQKA8W6nDeAadUUd9dKw44iapNFsXVsDDw6Vrd2k1e1Ak3Wa3sT
	 C77pTfGA80nXEsiTvt+kQEGuw5DJYkfiqtq2xLkxF4G2QO7m7ERPY0gLK4JR9C8S3k
	 P6h+ReRArvx2osVfpOWCDdKZsYum7tPkL5AyZkdZvnjn+vk5bZh5H6ntH1lshs4cqp
	 F8cCPz5s1aga+2fRaPfLApKEtC/Ulj6uIhgEC4yJ+EhS8GHVFMMfHeuH0DhLqTYDMO
	 vdwKWTrKX5UjQ==
Subject: Re: [PATCH net-next v23 09/15] net: dsa: realtek: rtl8365mb: use raw
 VID for PVID on family D
From: netdev-bot+sashiko@kernel.org
To: namiltd@yahoo.com
Cc: linusw@kernel.org, andrew@lunn.ch, olteanv@gmail.com, kuba@kernel.org,
 davem@davemloft.net, edumazet@google.com, pabeni@redhat.com,
 linux@armlinux.org.uk, luizluca@gmail.com, maxime.chevallier@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 alvin.sipraga@analog.com, gusfmora@gmail.com, kuncy7@gmail.com,
 fabianotassotti@gmail.com, gabonpivovich@gmail.com, contact@c127.dev,
 o.rempel@pengutronix.de
Date: Sun, 13 Dec 2026 11:52:42 +0000
Message-ID: <179716276236.3136.9898729738289141530@kernel.org>
In-Reply-To: <8137f0a8-1a36-4d20-b5aa-64c9d8551150@yahoo.com>
References: <8137f0a8-1a36-4d20-b5aa-64c9d8551150@yahoo.com>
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

- [Low] The patch is titled and mostly described as dormant family D
  support ('use raw VID for PVID on family D', 'Nothing points to the…

--

net: dsa: realtek: rtl8365mb: use raw VID for PVID on family D

This adds family D versions of the PVID get/reset/set/clear helpers. They
write a raw 12-bit VID into a per-port register instead of using the
VLANMC table. The patch also changes shared code in
rtl8365mb_port_vlan_add(), rtl8365mb_port_vlan_del() and
rtl8365mb_vlan_setup(). Those paths now report rollback failures, restore
the PVID after a failed VLAN 4K deletion, and reset the PVID at setup
through a new per-family hook.

> diff --git a/drivers/net/dsa/realtek/rtl8365mb_main.c b/drivers/net/dsa/realtek/rtl8365mb_main.c
> index a15aa1738ed44..f176726e92826 100644
> --- a/drivers/net/dsa/realtek/rtl8365mb_main.c
> +++ b/drivers/net/dsa/realtek/rtl8365mb_main.c

[ ... ]

> @@ -2461,15 +2470,41 @@ static int rtl8365mb_port_vlan_del(struct dsa_switch *ds, int port,
>  		return -EOPNOTSUPP;
>  
>  	mutex_lock(&priv->vlan_lock);
> -	ret = rtl8365mb_vlan_pvid_port_clear(ds, port, vlan->vid);
> +	ret = rtl8365mb_vlan_port_get_pvid(priv, port, &pvid_vid);
>  	if (ret)
>  		goto out_unlock;
>  
> +	if (pvid_vid == vlan->vid) {
> +		ret = rtl8365mb_vlan_pvid_port_clear(ds, port, vlan->vid);
> +		if (ret)
> +			goto out_unlock;
> +	}
> +
>  	ret = rtl8365mb_vlan_4k_port_del(ds, port, vlan);
> -	/* There is little incentive to try to undo the removal of PVID (if it
> -	 * was really in use) as an error here might indicate the ASIC stopped
> -	 * to answer.
> -	 */
> +	if (ret && pvid_vid == vlan->vid) {
> +		bool member;
> +
> +		/* vlan_4k_port_del() attempts a full-entry rollback. Verify
> +		 * membership before restoring the PVID; the deletion flags
> +		 * do not describe the previous untag state.
> +		 */
> +		rollback_ret = rtl8365mb_vlan_4k_port_is_member(priv, port,
> +								vlan->vid,
> +								&member);
> +		if (rollback_ret) {
> +			dev_err(priv->dev,
> +				"VID %u: failed to verify VLAN membership: %pe\n",
> +				vlan->vid, ERR_PTR(rollback_ret));
> +		} else if (member) {
> +			rollback_ret =
> +				rtl8365mb_vlan_pvid_port_set(ds, port, pvid_vid,
> +							     NULL);

[Severity: Low]
This isn't a bug, but this hunk changes behavior on family C hardware as
of this patch. The subject and most of the commit message describe
family D support that nothing uses yet. The commit message says:

  Nothing points to the new functions until the family D info is added
  together with the chip table entry in the last patch.

But rtl8365mb_vlan_4k_port_is_member() is also new in this patch, and
rtl8365mb_port_vlan_del() calls it on family C right away.

When rtl8365mb_vlan_4k_port_del() fails, family C now also runs
rtl8365mb_vlan_pvid_port_set()->rtl8365mb_c_vlan_pvid_port_set(). That
call finds or allocates a VLANMC entry again and rewrites the frame
filter.

The rollback reporting in rtl8365mb_port_vlan_add() is shared code that
runs on all families. The same goes for the new fi->vlan_port_reset_pvid()
call in rtl8365mb_vlan_setup().

These changes are only explained in the last few paragraphs of the
commit message, which read like revision notes:

  Apply the same best-effort recovery while clearing a PVID: ...
  Remember whether the deleted VLAN was the port PVID. ...
  Also report a rollback failure if port_vlan_add() cannot restore the
  previous PVID ...

The successful family C path does look unchanged. The new early PVID
check matches the early returns already in
rtl8365mb_c_vlan_pvid_port_clear(), and rtl8365mb_c_vlan_port_reset_pvid()
just returns 0.

Could the shared error-path changes in rtl8365mb_port_vlan_add() and
rtl8365mb_port_vlan_del() go into a separate patch? That way they could
be bisected and backported apart from the family D additions.

If they stay here, could the commit message say up front that the
family C error paths change too, and correct the "Nothing points to the
new functions" sentence?

> +			if (rollback_ret)
> +				dev_err(priv->dev,
> +					"VID %u: failed to restore port PVID: %pe\n",
> +					vlan->vid, ERR_PTR(rollback_ret));
> +		}
> +	}
>  
>  out_unlock:
>  	mutex_unlock(&priv->vlan_lock);

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/c445d2af-893b-4249-ae28-765837afb33f%40yahoo.com
