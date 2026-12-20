Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797728181;
	b=H8127niX/AGCgbQ246YHrpuvwyPU/6k7Klqsnj7+z26FeJ+QfY+2+k3bpphDVE/lQ0u/
	 cnwrEY2RQScmFk6LkkoZl+Ot5Ri63bpKz5of3VvRU1Tmy1anQcY+w9sp/CBfcmHzd90hm
	 hrREGRvUMmB6XlTZwBHy7cqrHq7z29v+a3ML18pcV67lZS3fMObpLpxPWuAQu59VG6Skf
	 BpWUITehxNBcG6tm9fkbMqT0xlSGc9j3Lg9sHsBo/Ab/bxu/eht5RDNgEnwo5hJFjACQJ
	 0a40urlqgAtmvevgublygLbf5FTEarejjYcPoQuiDpYI3A6VCT7SoJG8k+a9SBJde4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797728181;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=5ITZqvJXeiUjEa4XRZOonynwgkftbcWSMNHrfVi/fJo=;
	b=W5X+xDbtN/XTYIazxnWKjI5ZgLDVR/9Ohc2VzmcX0WWkDR7n79mrZ1AWEpcp3hBehxz7
	 lI+Zy17VuotdaDLILH22xlkRcqUgy5k0r5bzrGjNWusTTtEZoEyhX0zEhfqdgRigTi1Dc
	 8I5GKeqytCjO1EtP+RrVm41aLrDnzaYkj8C1CJAgq5OFNOrNwqUkBHfMPmI5bb/ftQBWM
	 xtTxZSN7UMYf1lgMIPLCU4v1Xh3A8ZfiyEwEoVdgoTsJveyknHjI3D4uI2EyOUAtBXMAj
	 6eQEbS1/u1ZX+ZXOwjRFXwYAk/4fP1IdT2yExXJR/RAUtE+tlvVhhTzI70YIifvcC0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i3qnD0Tq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0BFF606A33D;
	Sun, 20 Dec 2026 00:56:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i3qnD0Tq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BCF441F000D9;
	Sun, 20 Dec 2026 00:56:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797728181;
	bh=5ITZqvJXeiUjEa4XRZOonynwgkftbcWSMNHrfVi/fJo=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=i3qnD0TqFdQeJBFrJlRDtOAhwzG6Hl2cd93Lw0T3oLtZMM9QoB+UerVAS1erB0Gep
	 dMUv1xUjQRiHpWZIXVf+mFGigz8ON6f5+FFVyZq/4ukiUPtvQAhEJSgN52ADMMxsMq
	 DMhCNbUWdTRfEme9ePrUcRZzIxY6Gns0VauVoqBKGhOKIUvuPwLy+lWvAQZSxBHXMm
	 R/FvVG89SZr3cG4Y0EZ6x1OQgGmO+xsGPALmSboDop70rLrdyr3+IIcAdBnjEbh31d
	 VwsY2V75hZk8TQOuc+BUhEVOAulr472i9jfutWt4lZ6Ep57SWDm/uO8s1kUQX6e3dg
	 FfUtpSTnkHigA==
Subject: Re: [PATCH net-next v4 1/2] net: dsa: tag_8021q: undo a partial VLAN
 add on the ports of a switch
From: netdev-bot+sashiko@kernel.org
To: julius@bairaktaris.de
Cc: andrew@lunn.ch, olteanv@gmail.com, netdev@vger.kernel.org,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, paweldembicki@gmail.com,
 joey@tinyisr.com, linux-kernel@vger.kernel.org
Date: Sun, 20 Dec 2026 00:56:20 +0000
Message-ID: <179772818035.3147.17259001110340526490@kernel.org>
In-Reply-To: <20261218102258.3270851-2-julius@bairaktaris.de>
References: <20261218102258.3270851-2-julius@bairaktaris.de>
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

- [Medium] The new ordering in dsa_switch_tag_8021q_vlan_add()
  (net/dsa/tag_8021q.c) adds the VLAN to the CPU and DSA ports first and…

--

net: dsa: tag_8021q: undo a partial VLAN add on the ports of a switch

This commit reorders dsa_switch_tag_8021q_vlan_add() so that the VLAN is
added to the CPU and DSA ports of a switch first and to the user port
last. On an error it deletes the VLAN from the CPU and DSA ports already
done. dsa_switch_tag_8021q_vlan_del() now deletes from the user port
first.

> diff --git a/net/dsa/tag_8021q.c b/net/dsa/tag_8021q.c
> index f91646e602465..239e768c839d9 100644
> --- a/net/dsa/tag_8021q.c
> +++ b/net/dsa/tag_8021q.c

[ ... ]

> @@ -228,22 +221,35 @@ int dsa_switch_tag_8021q_vlan_add(struct dsa_switch *ds,
>  	if (!ds->ops->tag_8021q_vlan_add || !ds->tag_8021q_ctx)
>  		return 0;
>  
> +	/* This switch's CPU and DSA ports first and the user port last, so a
> +	 * failure on one of them is undone here without touching the user port.
> +	 */
>  	dsa_switch_for_each_port(dp, ds) {
> -		if (dsa_port_tag_8021q_vlan_match(dp, info)) {
> -			u16 flags = 0;
> -
> -			if (dsa_port_is_user(dp))
> -				flags |= BRIDGE_VLAN_INFO_UNTAGGED |
> -					 BRIDGE_VLAN_INFO_PVID;
> -
> -			err = dsa_port_do_tag_8021q_vlan_add(dp, info->vid,
> -							     flags);
> +		if (dsa_port_is_cpu(dp) || dsa_port_is_dsa(dp)) {
> +			err = dsa_port_do_tag_8021q_vlan_add(dp, info->vid, 0);
>  			if (err)
> -				return err;
> +				goto rollback;
>  		}
>  	}
>  
> +	if (info->dp->ds == ds) {
> +		struct dsa_port *user_dp = dsa_to_port(ds, info->dp->index);
> +
> +		err = dsa_port_do_tag_8021q_vlan_add(user_dp, info->vid,
> +						     BRIDGE_VLAN_INFO_UNTAGGED |
> +						     BRIDGE_VLAN_INFO_PVID);
> +		if (err)
> +			goto rollback;
> +	}
> +
>  	return 0;
> +
> +rollback:
> +	dsa_switch_for_each_port_continue_reverse(dp, ds)
> +		if (dsa_port_is_cpu(dp) || dsa_port_is_dsa(dp))
> +			dsa_port_do_tag_8021q_vlan_del(dp, info->vid);
> +
> +	return err;
>  }

[Severity: Medium]

Does this rollback assume that a failed ds->ops->tag_8021q_vlan_add() on
the user port leaves no state behind?

When the user port step fails, the rollback removes info->vid from every
CPU and DSA port of the switch, and no caller sends a delete for the user
port. Some in-tree drivers can fail after they have already programmed
part of the user port.

vsc73xx_tag_8021q_vlan_add() commits the PVID before it updates the VLAN
table:

	if (pvid) {
		portinfo->pvid_tag_8021q_configured = true;
		portinfo->pvid_tag_8021q = vid;
	}

	commit_to_hardware = vsc73xx_tag_8021q_active(dsa_to_port(ds, port));
	if (commit_to_hardware) {
		ret = vsc73xx_vlan_commit_settings(vsc, port);
		...
	}

	return vsc73xx_update_vlan_table(vsc, port, vid, true);

If vsc73xx_update_vlan_table() fails, the new PVID stays in hardware.

sja1105_dsa_8021q_vlan_add() writes the VLAN_LOOKUP entry and updates
tag_8021q_pvid before it commits the PVID:

	rc = sja1105_vlan_add(priv, port, vid, flags, allowed_ingress);
	if (rc)
		return rc;

	if (flags & BRIDGE_VLAN_INFO_PVID)
		priv->tag_8021q_pvid[port] = vid;

	return sja1105_commit_pvid(ds, port);

Nothing undoes those changes if sja1105_commit_pvid() fails.

felix_tag_8021q_vlan_add() returns from its RX loop without removing the
RX VCAP rules it already installed for earlier CPU ports:

	dsa_switch_for_each_cpu_port(cpu_dp, ds) {
		err = felix_tag_8021q_vlan_add_rx(ds, port, cpu_dp->index, vid,
						  dsa_port_is_vlan_filtering(dp));
		if (err)
			return err;
	}

Only a TX failure is unwound there. That gap is inside the driver and
the core rollback does not change it. It still leaves the stale felix
VCAP rules that the commit message mentions.

In these cases, can the user port end up classifying ingress frames into
a tag_8021q VID that no CPU or DSA port of the switch belongs to anymore?
Host-bound traffic from that port would then be dropped. That seems to be
the state the commit message says this removes:

  "a user port can keep a tag_8021q VLAN as its PVID without its CPU
  and DSA port entries"

This is reachable only on error paths, for example via
dsa_tag_8021q_bridge_join()->dsa_port_tag_8021q_vlan_add()->
dsa_switch_tag_8021q_vlan_add(). The trigger can be an SPI or MDIO error,
or a poll timeout, on sja1105 or vsc73xx. On felix with two or more CPU
ports, it can be an allocation failure in the RX loop.

In the usual layout the CPU port index is above the user ports, and the
old loop reached the same state. Where a CPU or DSA port has a lower
index than the user port, the old loop kept the CPU and DSA membership,
with a leaked reference. The new rollback now removes that membership.

Should the error paths of these driver ops be made atomic as part of
this change, so the core rollback can rely on that?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218102258.3270851-1-julius%40bairaktaris.de
