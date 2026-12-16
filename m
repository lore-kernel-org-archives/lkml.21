Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797382527;
	b=G6JOUBZbqVK/YNWI+fBhUObFniFa/GTd4TUFqtQxRN9YcfnZtLYWy1xG9BlDhSKcy1SE
	 ZykhBcS+ydxa73SJnuUtnx5GMB4tutgCs0zTTIEDYKKbby5ehiv1vEnsMUmjQGU5ow9xB
	 3WDQKqh3oDzvzwqilJpanI347ceNXyjHu9CCqYL42zxXxuiu83lswDffyX+G9UGbx7aug
	 7VHvXtZWwRTTz5hBMvZAHEb5H5/6bcm3p27w3cYdS1/hOoeVoV2mepyyOySeqCwPdXLEE
	 uxZ9S30j607AyXZurIyLJNrs9BUbS0aT1wy0F0aQJ3HEfoSqFcsYjtTOZkKGRcOnV5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797382527;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=xDPyux/2/X7vbWumXVeHlZg4bCnF3Pd8wK7UfKeKgnw=;
	b=sUBHCauYGCwjBLCveeDSYop5KgqHgmo03BFE7u9Vj62FzhopeLk11hoOgu+CQyvPONyO
	 qPBiE6bZy90gXuxSmjaHV/p7uihwAJ1swZIAiPAaFmI+oaVvqW16WTvAvTNXt9csgJKD8
	 3031aA//NVR9TOH5uwjgKZ3Il2EiQIs9t9304HkHv12zfMIXz1G0E3Eqb8Ycd+eAlVAPe
	 /U9SXqswoW/XHGWhD3I6dR7SQWNzJCvYuoLFRlRGGM8wLny3Cm6J4sw5Ljpn8sExyQVep
	 ZnbdeziIewHZka38aLoo+btWrNlw871wmnFFFS2csB/YPbC4oFyQTr+/fVa9DzjYtWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PaUX2ldc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A1B7606A32D;
	Wed, 16 Dec 2026 00:55:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PaUX2ldc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 274E31F01565;
	Wed, 16 Dec 2026 00:55:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797382526;
	bh=xDPyux/2/X7vbWumXVeHlZg4bCnF3Pd8wK7UfKeKgnw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=PaUX2ldc/jXFEm+W6Jz7pxnpRu0Jl2oOHorcR9HRYts9Ppismia6dzBQ5Y3FjNPH/
	 hlsxzW5jxXyhfxsQw7xeRdXN6gBaO2uF1eP4BsHKmzlFDgE7CJfRnqaf+dv9RCsA2X
	 ZmKtIS2z6WZCqNulXfN0vkwtOVpHbqgj4EBoJ1HYTzXsgYVzFXIZh2jIMSDeto7Mzg
	 My0W8rQCwFoWkD4AqmBVp1ptkFkRyVL36Ly2Y4um32fIaM53RU9mq2IQy5DXCusHfN
	 XzL7Zxz/UzhZ3lBk3U0m6n9TFFzCBf0uTHE7Y+KRueEqMF4pkP1Jx7wsWToeF9Nz/0
	 9blXsJ6LpwMhA==
Subject: Re: [PATCH net-next v3 2/2] net: dsa: tag_8021q: clear the context
 when dsa_tag_8021q_register() fails
From: netdev-bot+sashiko@kernel.org
To: julius@bairaktaris.de
Cc: andrew@lunn.ch, olteanv@gmail.com, netdev@vger.kernel.org,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, paweldembicki@gmail.com,
 joey@tinyisr.com, linux-kernel@vger.kernel.org
Date: Wed, 16 Dec 2026 00:55:25 +0000
Message-ID: <179738252567.3136.3589087708153735449@kernel.org>
In-Reply-To: <20261212155523.2509590-3-julius@bairaktaris.de>
References: <20261212155523.2509590-3-julius@bairaktaris.de>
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

- [Low] The commit "net: dsa: tag_8021q: clear the context when
  dsa_tag_8021q_register() fails" fixes a use-after-free but has no…

--

net: dsa: tag_8021q: clear the context when dsa_tag_8021q_register() fails

When one port fails, this patch makes dsa_tag_8021q_setup() tear down the
ports it had already set up. On error, dsa_tag_8021q_register() now frees
any entries left in ctx->vlans and clears ds->tag_8021q_ctx before it frees
the context. This fixes a use-after-free: before the fix, a later tag_8021q
VLAN notification could walk the freed ctx->vlans list.

> dsa_tag_8021q_register() points ds->tag_8021q_ctx at the new context
> before it sets the ports up, and on a failure frees the context but
> leaves the pointer. dsa_switch_tag_8021q_vlan_add() and
> dsa_switch_tag_8021q_vlan_del() read a non-NULL ds->tag_8021q_ctx as
> "this switch uses tag_8021q", so a later tag_8021q VLAN notification
> walks the freed ctx->vlans and can add an entry to it.

[ ... ]

> Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>

[Severity: Low]
Should this patch have a Fixes: tag?

The v3 notes say the Fixes tags were dropped when the patch moved from net
to net-next. Documentation/process/maintainer-netdev.rst says a fix needs
a Fixes: tag regardless of the tree.

The dangling ds->tag_8021q_ctx seems to come from commit e095493091e8
("net: dsa: tag_8021q: avoid leaking ctx on dsa_tag_8021q_register() error
path"). That commit added kfree(ctx) to the err_free path but did not clear
the pointer:

err_free:
	kfree(ctx);
	return err;

Before that commit the ctx was leaked, but the pointer still pointed at
valid memory.

This can happen at runtime, not only at probe:

felix_change_tag_protocol()
  felix_tag_8021q_setup()
    dsa_tag_8021q_register()

So kernels that have e095493091e8 (from about v6.2) appear to carry this
use-after-free. Without the tag, stable and backport tooling will not pick
the fix up.

Would something like this be appropriate?

Fixes: e095493091e8 ("net: dsa: tag_8021q: avoid leaking ctx on dsa_tag_8021q_register() error path")

The rollback of already set up ports in dsa_tag_8021q_setup() may also
need its own Fixes: tag, pointing at the commit that added the per-port
setup loop.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261212155523.2509590-1-julius%40bairaktaris.de
