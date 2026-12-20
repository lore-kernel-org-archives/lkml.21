Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797728182;
	b=o49n3eai6nDN9/Vk4JC85waG963cu7Yy9KK2v/orbtZfaCNyXO68XVWpDdgnQoI/JdJi
	 C4AGT65ZDbUdE3PcS0ZUCLUpOsMaISQtchSVwsxcFIa+sBjA31w+Tm3UKN7viqSigqurW
	 6QdkDWUSR1MrkekNIYaFXpjRiQBw5ylwa8WJv/iMGKe3MLTrz1R2xJRJlBgd8s1wHNKD4
	 jickH/3u0qp9mdvvj8IZP4R+y7XDTtCLRMl/DrhQsCG9v24KWvlvGuKGdrjj8w7FvpiP0
	 83APfFSnSiOfDCFAolS+SHY27QaTFTwVsNZNO7PqxphtT8U3GvVx4ywKfzUUczmPqXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797728182;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=2Ouf5wvG5iF9ggGSxFLNiJSzh64tbOyQ3Ih8B8IhtqU=;
	b=FwqF45VzHTEgEoI6cBofPs8fQNNCuddH9YaghhTsbiA/ARrh1YmZodh6Uw8IO1DkljcD
	 I9HsxYFHPxA0OpTM5RNtgsaySyGyGjgO3bjdbIJDYL/0Y6a+2iQHJi7p21xi7Oa7qua/c
	 k2apJ4XJ4F63GzCs8Qa1G8u9UGyn8Ue07RqKtm4ezpL938GmTRcUVllqC2NKUXIbQlHms
	 VB5e58oVeIb37N0WQ+sX+LFX6zKNsBO2rBCnIo0tVpKg2/kABm9WWXsDpAR85xjL0rZm7
	 2RPIYAFgQHXqE1+/EB2g9frfIqNX36rVPuK4/zCmRqUcLEcKejSENOpN9iVN2aEasig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j4HXP8AJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA330606A33B;
	Sun, 20 Dec 2026 00:56:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j4HXP8AJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF7E11F000D9;
	Sun, 20 Dec 2026 00:56:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797728182;
	bh=2Ouf5wvG5iF9ggGSxFLNiJSzh64tbOyQ3Ih8B8IhtqU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=j4HXP8AJ2m1q56ouTi9chWirVOURjjZxAXdlzdMstcKqVIdCjeLs6jg4BFasEH4y3
	 NGXJJuU59O4vp/JtpTTPpNNVgzJvHtp+yldbGmvhMf2mRYLlw/XPv/77uPPpTZd4Gy
	 j3EmWhGpiChaInoXlRz7vz4GUoYe9e+c3JuO9HmTjj3fmpGHyoIT6LRXk7Qo1LIv5T
	 IleMBMz/reEEStactiQVE1PddYj6tTBPNnu3EJJwxQ2SEaIqGhFvOu3BIiPKUGi6Qg
	 4noTMs/ZpJGcmiU40qDZmkvJTxy/pR4nMQB0eH44fgDRz4wyVjjqeVSzM2mgoVca1c
	 a8hswTWOHx1Jg==
Subject: Re: [PATCH net-next v4 2/2] net: dsa: tag_8021q: clear the context
 when dsa_tag_8021q_register() fails
From: netdev-bot+sashiko@kernel.org
To: julius@bairaktaris.de
Cc: andrew@lunn.ch, olteanv@gmail.com, netdev@vger.kernel.org,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, paweldembicki@gmail.com,
 joey@tinyisr.com, linux-kernel@vger.kernel.org
Date: Sun, 20 Dec 2026 00:56:21 +0000
Message-ID: <179772818156.3147.7953038661291432180@kernel.org>
In-Reply-To: <20261218102258.3270851-3-julius@bairaktaris.de>
References: <20261218102258.3270851-3-julius@bairaktaris.de>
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

- [Low] The use-after-free fixed here is not routed to stable.

--

net: dsa: tag_8021q: clear the context when dsa_tag_8021q_register() fails

If one port fails in dsa_tag_8021q_setup(), this patch now tears down
the ports that were already set up. The err_free path of
dsa_tag_8021q_register() frees any leftover ctx->vlans entries and
clears ds->tag_8021q_ctx before it frees the context, which closes a
use-after-free on later tag_8021q VLAN notifications.

> diff --git a/net/dsa/tag_8021q.c b/net/dsa/tag_8021q.c
> index 239e768c839d9..a352ea6385f1d 100644
> --- a/net/dsa/tag_8021q.c
> +++ b/net/dsa/tag_8021q.c

[ ... ]

> @@ -453,6 +460,13 @@ int dsa_tag_8021q_register(struct dsa_switch *ds, __be16 proto)
>  	return 0;
>  
>  err_free:
> +	/* Entries the rollback could not delete */
> +	list_for_each_entry_safe(v, n, &ctx->vlans, list) {
> +		list_del(&v->list);
> +		kfree(v);
> +	}
> +
> +	ds->tag_8021q_ctx = NULL;
>  	kfree(ctx);
>  	return err;
>  }

[Severity: Low]
Should this patch have a Fixes: tag and go to stable?

The stale pointer came from commit e095493091e8 ("net: dsa: tag_8021q:
avoid leaking ctx on dsa_tag_8021q_register() error path"), which added:

err_free:
	kfree(ctx);
	return err;

That commit did not clear ds->tag_8021q_ctx. It has
"Fixes: 328621f6131f", so stable trees have probably picked it up and
now carry the dangling pointer.

In those trees, dsa_switch_tag_8021q_vlan_add() and
dsa_switch_tag_8021q_vlan_del() only check that the pointer is
non-NULL:

	if (!ds->ops->tag_8021q_vlan_add || !ds->tag_8021q_ctx)
		return 0;

On felix, felix_change_tag_protocol() stays on the NPI tagger when the
change to ocelot-8021q fails. After that, a bridge join or leave on an
sja1105 or vsc73xx port in another tree broadcasts a tag_8021q VLAN
add or del. That notification can walk the freed ctx->vlans and call
list_add_tail() on it.

The v3 changelog says the series moved to "net-next instead of net,
without the Fixes tags". Stable trees that carry e095493091e8 would
then keep the use-after-free.

The commit message also says:

  The failing port itself leaves nothing behind on this switch, since
  dsa_switch_tag_8021q_vlan_add() undoes its partial work.

This relies on the previous patch in the series, "net: dsa: tag_8021q:
undo a partial VLAN add on the ports of a switch". The err_free purge
depends on it too.

Could the message mention this dependency? A backport of this patch on
its own would behave differently.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218102258.3270851-1-julius%40bairaktaris.de
