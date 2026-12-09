Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796776455;
	b=a5OwaCWqPdDm3dVDFs+ydOgmMI9bIWZSa17Wzdq2S7n1hGJkkOl85izt125aOQshKZCg
	 xb6Qlx4w0ZH7uIazR6wjQatw8mp0Y/3fjSK4gzncdhBsJSOW/AhhKsJB2lXDwiyqWrI0I
	 AZocIFBSpeoKpvbmwhGrBRWd4q58qHbMJgBBIjY+rFqieLkEOfpfDzjc2QEHqPvFiAFDP
	 bnq2FqkmH3XRHyS4M/s4b8CW9eVdV8dwxfFStyfE6y4pWN/s2m1axgTePMTBDM2Fmhawc
	 e94SDFU7qnyYf65/kvtIX4uLTBepyDg5wd9zxKkB0R94j6SLirFXNwTDyHGdrSpXvWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796776455;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=zaZrM8ol8/WxgYjeAnHMYZSCfZTHcwHUkpSwdwDE4xs=;
	b=F6KF9Mj6whQurglQqOCKWdyIyKTDc950BnIUp5kFP4oUQsF9My7yPaAg3nJWMii3Np9T
	 JPqdBafFq6bs1zqW4PkBWKSauzrW6ic1cBVZmSFl1elVfYPGyc1rmH+yzDrgtm1MeltuQ
	 nra6GZKA1LQCk1eUrQQNNNu7dAUlIK0wrTYfeSpUvokmB6McD2Z1HVNBcpdnWqaPELsKK
	 Yc5WoEvyHdkrh1mPdYmR2RADQ7eBANsL5ieWlJydSYfHxMiKYhndkjZHkucT3XCLjemI0
	 8VCXttn4cLjIu7SjrDQ3WT2yfjy6TEk/Xy9i/ed++S44xfJimOu/pYvtMRzSjR/N8pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rtb9Ki0n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7238E606A31D;
	Wed,  9 Dec 2026 00:34:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rtb9Ki0n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 574121F0092B;
	Wed,  9 Dec 2026 00:34:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796776455;
	bh=zaZrM8ol8/WxgYjeAnHMYZSCfZTHcwHUkpSwdwDE4xs=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Rtb9Ki0nDx1xiKj/H2UXvzoebLY6URU6XvAWRVw+XDYW6x/i2rpWD4bQD91OeQfnI
	 gabIct0NvDBYxOK8Bx6tmBGCoQhjafoN6B1WmIeI+Fr1w9Yuh96DhCXUWj68qxeVPH
	 0JIQ8G5aK0eVgq8O7DzW9Hl2/BF4xAZmhscBSStOpzYwdOBYtaMG2rK0/E4mYfXJWa
	 /bdvNmfXTSO1BgQ9RWVZcQnYlDNLjYrhJRWIxzxcK860G7IJS0ufk8pPsogoxTiYIh
	 7qmU/QNbeXkoTGUOn89Bu0/sTxTn4IbIvX8HsGSj0WlGUPdzsRsE6Vd8+3rnwR9RJk
	 nWpZwj0F3FKmQ==
Subject: Re: [PATCH net v2 1/2] net: dsa: tag_8021q: undo a partial VLAN add
 on the ports of a switch
From: netdev-bot+sashiko@kernel.org
To: julius@bairaktaris.de
Cc: andrew@lunn.ch, olteanv@gmail.com, netdev@vger.kernel.org,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, paweldembicki@gmail.com,
 joey@tinyisr.com, linux-kernel@vger.kernel.org
Date: Wed, 09 Dec 2026 00:34:13 +0000
Message-ID: <179677645387.3148.4792709934304731919@kernel.org>
In-Reply-To: <20261206083139.1730290-2-julius@bairaktaris.de>
References: <20261206083139.1730290-2-julius@bairaktaris.de>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 (1) · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] [Resolved later in the series, not reportable] At this commit,
  a failed dsa_tag_8021q_register() still leaves state behind.
- [Medium] The new rollback in dsa_switch_tag_8021q_vlan_add()
  (net/dsa/tag_8021q.c, lines 248-253) also deletes the VLAN from the…

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but the new
  rollback in dsa_switch_tag_8021q_vlan_add() (net/dsa/tag_8021q.c,…

--

net: dsa: tag_8021q: undo a partial VLAN add on the ports of a switch

When adding a VLAN to a port fails in dsa_switch_tag_8021q_vlan_add(),
the function now walks back over the ports of the switch that were
already done and deletes the VLAN from them. The VLAN add notification
then ends up on all matching ports of the switch or on none of them.

> diff --git a/net/dsa/tag_8021q.c b/net/dsa/tag_8021q.c
> index f91646e602465..78c9fe735e80c 100644
> --- a/net/dsa/tag_8021q.c
> +++ b/net/dsa/tag_8021q.c
> @@ -239,11 +239,18 @@ int dsa_switch_tag_8021q_vlan_add(struct dsa_switch *ds,
>  			err = dsa_port_do_tag_8021q_vlan_add(dp, info->vid,
>  							     flags);
>  			if (err)
> -				return err;
> +				goto rollback;
>  		}
>  	}
>  
>  	return 0;
> +
> +rollback:
> +	dsa_switch_for_each_port_continue_reverse(dp, ds)

[Severity: Medium]
This isn't a bug introduced by this patch, but the rollback only walks
the ports of the switch that failed.

dsa_port_tag_8021q_vlan_add() sends DSA_NOTIFIER_TAG_8021Q_VLAN_ADD
through one of two paths. dsa_port_notify() reaches every switch in the
tree. dsa_broadcast() stops at the first tree that fails:

net/dsa/switch.c:dsa_broadcast() {
    ...
		err = dsa_tree_notify(dst, e, v);
		if (err)
			break;
    ...
}

If a later switch fails, do the switches notified before it keep their
hardware VLAN on the CPU and DSA ports, and their refcounted
dsa_tag_8021q_vlan entries? dsa_tag_8021q_bridge_join() and
dsa_tag_8021q_port_setup() just return the error. Nothing sends a
matching VLAN_DEL to those switches.

These entries are freed at the next dsa_tag_8021q_unregister(). Other
DSA notifiers behave the same way: dsa_port_bridge_join() does not
broadcast BRIDGE_LEAVE after a failed DSA_NOTIFIER_BRIDGE_JOIN. The
follow-up patch in this series also mentions entries left behind
because the notification stopped at an earlier switch.

> +		if (dsa_port_tag_8021q_vlan_match(dp, info))
> +			dsa_port_do_tag_8021q_vlan_del(dp, info->vid);

[Severity: Medium]
The VLAN on info->dp was added with BRIDGE_VLAN_INFO_UNTAGGED |
BRIDGE_VLAN_INFO_PVID. On sja1105 and vsc73xx, that add has already
replaced the tag_8021q PVID of the port. Does deleting the VLAN here put
the previous PVID back?

On sja1105, sja1105_dsa_8021q_vlan_add() does:

	if (flags & BRIDGE_VLAN_INFO_PVID)
		priv->tag_8021q_pvid[port] = vid;

	return sja1105_commit_pvid(ds, port);

But sja1105_dsa_8021q_vlan_del() only calls sja1105_vlan_del() and does
not touch tag_8021q_pvid[port]. Then sja1105_bridge_join() handles a
failed dsa_tag_8021q_bridge_join() like this:

	rc = dsa_tag_8021q_bridge_join(ds, port, bridge, tx_fwd_offload,
				       extack);
	if (rc) {
		sja1105_bridge_member(ds, port, bridge, false);
		return rc;
	}

sja1105_bridge_member() calls sja1105_commit_pvid(). Wouldn't that apply
the stale bridge_vid as the PVID of the port, which is standalone again?

On vsc73xx, vsc73xx_tag_8021q_vlan_del() clears
pvid_tag_8021q_configured. That leaves the port with no tag_8021q PVID,
even though its standalone VID is still a member.

In both cases, would untagged ingress on that port stop being
classified into the standalone VID? RX to the CPU from that port would
then stay broken until something commits the PVID again.

dsa_tag_8021q_bridge_leave() seems to hit the same problem the other way
round. The rolled-back standalone_vid was the PVID, and bridge_vid is
deleted right after.

The end state before this patch was broken in a similar way, so this
looks like an incomplete fix rather than a new regression. The commit
message says it addresses the case where:

    a user port can keep a tag_8021q VLAN without its CPU and DSA port
    entries

On sja1105, though, the PVID still names a tag_8021q VLAN that has no
CPU entry.

> +
> +	return err;
>  }

[Severity: Medium]
With this commit, a failed dsa_tag_8021q_register() can still leave
state behind. dsa_tag_8021q_setup() returns on the first failing port
and does not tear down the ports already set up:

net/dsa/tag_8021q.c:dsa_tag_8021q_setup() {
    ...
		err = dsa_tag_8021q_port_setup(ds, port);
		if (err < 0) {
			dev_err(ds->dev, ...);
			return err;
		}
    ...
}

Those earlier ports keep their standalone VID on the user port (VCAP
rules on felix), on the CPU and DSA ports, and in the conduit RX filter
through vlan_vid_add().

The error path in dsa_tag_8021q_register() then only frees ctx:

err_free:
	kfree(ctx);
	return err;

Are the ctx->vlans entries leaked here? This path also leaves
ds->tag_8021q_ctx pointing at the freed ctx.

The next patch in the series, "net: dsa: tag_8021q: clear the context
when dsa_tag_8021q_register() fails", seems to fix this. It adds a
reverse dsa_tag_8021q_port_teardown() loop to dsa_tag_8021q_setup(). It
also frees the remaining ctx->vlans entries and sets ds->tag_8021q_ctx
to NULL before kfree(ctx).

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261206083139.1730290-1-julius%40bairaktaris.de
