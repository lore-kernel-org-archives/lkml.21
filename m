Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797382526;
	b=KaL31Ys4Xoj8GRjk+DYvT1Jpo7e9APlA1HBA4/19pZMdlyC+95yZ6bEI2R3sk3H6vMvK
	 AXVgzzD0erkFBKSond6ItfhF2dnXGigAM0zGYSoGijqQ0jAFlLcDcwnJ6upXpWDOM6iRh
	 8kjF9qXsjmih3PjbBFnBMM7RL3kN6H89XLSmYK4KK7LD8uh8U0rmhf0wpmcQUrjonofCU
	 02jY/ynCrrhSHOzVyPS415EeuI/MveAXLqzqYKbXsZUgax4JI8NuYKbQCDZBzMHANVflY
	 KLOnhEEgn0Q+G/po9mY/+xl/Nt79vDFwQwqo8UiozYadYWlIoodeor2qEGv3LByTXgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797382526;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=JNwE2I6nBu2yoDiNDmA5QgAxLzEv3TZiExIn2ZsVu+8=;
	b=W5UffIUTQsokP2x2YadXnX8a8nWlOnhW1G0meT9ApRgK4f8opO8L8+n4pMRpgNbFfqOn
	 +hiBPWhduA74ourgrVI7y6piFUyDrW6kqIVt+hSL3oSiYo5TiybfGaqQQFwN1KhY3w/rY
	 UD7244ycD51lmk8fyne/g+PsjpZSrcCzZMS7hmrtu++cL8xZ+Ew2HlAc75KzseN2uYEuX
	 rJHeP6VECWwMax9AWOnTsh4zcfKgwYaHo2TbP5Ocr4XxY415GxM9vcd9Ybnk5uphDWctK
	 c2lthVAoo9TQkA2DXwZOY8sx5YV/DkkjPoRex7GpGtGxpL5qYJCdiiy6Guig5Gt9X0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ttm4RCAq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A5D4606A31D;
	Wed, 16 Dec 2026 00:55:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ttm4RCAq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B3EFD1F00936;
	Wed, 16 Dec 2026 00:55:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797382525;
	bh=JNwE2I6nBu2yoDiNDmA5QgAxLzEv3TZiExIn2ZsVu+8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Ttm4RCAqRrHCFVThTxHyYX6giQTObPMNkppgOBWK+krmkdNxPDtpKnj4TmTKUOp8/
	 TqvkPqKacY/MeKAVbfBqTsjczUHe2FjV/tJGp37c2zOmhl/uIvAsPO8mv6cDujg/8t
	 hJ/A+m9BdoBQI26HqLZ0lMZlYC4JyfUQcqUtGBC0SRibmYIop+cnRAK9uBGrLxlBsU
	 HLGEdtkvmp6tLT8EOx0VfIDxogmxHAx1dXa7/xB1pE7mfL+2SpvxxpdaS/zUHmoEk/
	 UlniwL9LRdJJXCYd4KtsFUSLhPPvAKblwa0k9fBTk33trDv8/OT9xVk1Ad4Ec8pTGF
	 I40lmmUFVcldw==
Subject: Re: [PATCH net-next v3 1/2] net: dsa: tag_8021q: undo a partial VLAN
 add on the ports of a switch
From: netdev-bot+sashiko@kernel.org
To: julius@bairaktaris.de
Cc: andrew@lunn.ch, olteanv@gmail.com, netdev@vger.kernel.org,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, paweldembicki@gmail.com,
 joey@tinyisr.com, linux-kernel@vger.kernel.org
Date: Wed, 16 Dec 2026 00:55:24 +0000
Message-ID: <179738252421.3136.1464298792275804414@kernel.org>
In-Reply-To: <20261212155523.2509590-2-julius@bairaktaris.de>
References: <20261212155523.2509590-2-julius@bairaktaris.de>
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

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The new rollback in dsa_switch_tag_8021q_vlan_add()
  (net/dsa/tag_8021q.c:248-253) only undoes ports where dp->ds == ds, so…
- [Low] The new comment "/* The reverse order of
  dsa_switch_tag_8021q_vlan_add() */" in dsa_switch_tag_8021q_vlan_del()…

--

net: dsa: tag_8021q: undo a partial VLAN add on the ports of a switch

This commit changes dsa_switch_tag_8021q_vlan_add() to add the VLAN to the
CPU and DSA ports first and to the user port last. On failure it deletes
the VLAN again from the CPU and DSA ports of the switch. Deletion now
removes the VLAN from the user port first.

> diff --git a/net/dsa/tag_8021q.c b/net/dsa/tag_8021q.c
> index f91646e602465..3db36dd739512 100644
> --- a/net/dsa/tag_8021q.c
> +++ b/net/dsa/tag_8021q.c

[ ... ]

> @@ -228,22 +221,36 @@ int dsa_switch_tag_8021q_vlan_add(struct dsa_switch *ds,
>  	if (!ds->ops->tag_8021q_vlan_add || !ds->tag_8021q_ctx)
>  		return 0;
>  
> +	/* The CPU and DSA ports first and the user port last: the user port
> +	 * takes the VLAN as its PVID only once the path to the CPU carries
> +	 * it, so a failure never has to take the VLAN away from it again.
> +	 */
>  	dsa_switch_for_each_port(dp, ds) {

[ ... ]

> +rollback:
> +	dsa_switch_for_each_port_continue_reverse(dp, ds)
> +		if (dsa_port_is_cpu(dp) || dsa_port_is_dsa(dp))
> +			dsa_port_do_tag_8021q_vlan_del(dp, info->vid);
> +
> +	return err;
>  }

[Severity: Medium]
Does this rollback handle multi-switch setups? It only walks ports where
dp->ds == ds. That means only the switch whose callback failed gets undone.

The add reaches each switch through dsa_tree_notify() (register and
bridge_leave) or dsa_broadcast() (bridge_join). dsa_tree_notify() uses
raw_notifier_call_chain(), which stops at the first error.
dsa_broadcast() also stops at the first failing tree:

net/dsa/switch.c:dsa_broadcast() {
    ...
	list_for_each_entry(dst, &dsa_tree_list, list) {
		err = dsa_tree_notify(dst, e, v);
		if (err)
			break;
	}
    ...
}

Neither one sends a DEL to the switches that already succeeded, and the
callers don't either. dsa_tag_8021q_bridge_join() returns without
deleting bridge_vid:

	err = dsa_port_tag_8021q_vlan_add(dp, bridge_vid, true);
	if (err)
		return err;

dsa_port_bridge_join() then goes to out_rollback, which skips the
DSA_NOTIFIER_BRIDGE_LEAVE broadcast. dsa_tag_8021q_bridge_leave() only
logs the error.

Say switch A is notified before switch B fails. This can happen in the
same tree, or in an earlier tree during a cross-tree broadcast. Wouldn't A
keep the refcounted dsa_tag_8021q_vlan entries and the driver VLAN state
on its CPU and DSA ports?

If info->dp is on A, A's user port also keeps the VID as UNTAGGED |
PVID. When the CPU port is on B, that user port has a PVID with no path
to the CPU.

The commit message says it removes these two outcomes:

  "a user port can keep a tag_8021q VLAN as its PVID without its CPU and
  DSA port entries, and an earlier CPU or DSA port keeps an entry and a
  reference nobody drops"

Does the new comment's "a failure never has to take the VLAN away from it
again" hold across switches? It looks like the ordering only applies
within a single ds.

The follow-up commit "net: dsa: tag_8021q: clear the context when
dsa_tag_8021q_register() fails" doesn't seem to fix this. On a register
failure it only frees the failing switch's own ctx->vlans entries. It
doesn't touch the bridge_join and bridge_leave paths.

>  
>  int dsa_switch_tag_8021q_vlan_del(struct dsa_switch *ds,
> @@ -255,8 +262,17 @@ int dsa_switch_tag_8021q_vlan_del(struct dsa_switch *ds,
>  	if (!ds->ops->tag_8021q_vlan_del || !ds->tag_8021q_ctx)
>  		return 0;
>  
> +	/* The reverse order of dsa_switch_tag_8021q_vlan_add() */
> +	if (info->dp->ds == ds) {
> +		struct dsa_port *user_dp = dsa_to_port(ds, info->dp->index);
> +
> +		err = dsa_port_do_tag_8021q_vlan_del(user_dp, info->vid);
> +		if (err)
> +			return err;
> +	}
> +
>  	dsa_switch_for_each_port(dp, ds) {
> -		if (dsa_port_tag_8021q_vlan_match(dp, info)) {
> +		if (dsa_port_is_cpu(dp) || dsa_port_is_dsa(dp)) {

[Severity: Low]
This isn't a bug, but is this comment accurate? The user port is deleted
first, as the comment says.

The CPU and DSA ports are then walked forward with
dsa_switch_for_each_port(), which is the same order as the add. The
rollback path in dsa_switch_tag_8021q_vlan_add() does walk them in
reverse, using dsa_switch_for_each_port_continue_reverse().

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261212155523.2509590-1-julius%40bairaktaris.de
