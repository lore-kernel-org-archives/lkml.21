Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=83.149.199.84
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797768893;
	b=jtQovxZqvVJlgr3fSv7eG5eOxyXXHHKJDAFs9STrdzBOPJzuhkE6CBnv5q5T0dHOlGhE
	 9PHCPI8FG9F61DSLR4gjwcFuOr6lLlyC6iqzNzGwGk2n00Ggrt9bszwQ3KE55ta9j7M/0
	 ez8ZjssI/CHVIoXADeA2i6HCxijctS7TTO41ogfzPsSs/d2LgVM+1EfNuObbbM3H3jq3H
	 bGVqO0Z7bzeJKYUCl0N92bZm4D+NxIiQIv6ye/eX2xHeIhqxuiz3GevesY61xOTydwDY2
	 fbqd29bpbFRIMfRkh8+bqVoLTquKQ0G+oQdMwnN1NsTvqVFKbGSa6CGSYoTvP3mj+uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797768893;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=iHj72PIXaY5QZzREevzpZ62CF71Vb1odB6qwn4np7I4=;
	b=xV+Q95sm+xe3JV/TqStuHRY62k9AHkGznHASOACcZ6aoirpWp3WvWVDER7DoJhmkGHUI
	 hfHNOSgJjtXGGybGSzW6UyYAeS4MDUctyntSTlwnqbabKMTTYtt4StKKTFadY3iycI1rv
	 H+TdJjkMHbrCbK0/ucfW+34EHtWy662OcaCHJRStyLPeYO49X1BgG0Qn43SPgB/xVvLk7
	 V7lS73WC4Ixdz5wRn7aPTBpKGXmbUbOZqA2uEiCd7wty+dOHgzXF0xQ97ZWZu5dxcPIQv
	 E4+VQs+B4W+6npM9GNCsifoaVLzPBY5DsNVCsqgclFBhtuI4Yw5VCc2ybcJNub/QZzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ispras.ru;
	spf=pass smtp.mailfrom=ispras.ru;
	dkim=pass header.d=ispras.ru header.i=@ispras.ru header.a=rsa-sha256 header.s=default header.b=TDXyeVUt;
	arc=none smtp.remote-ip=83.149.199.84
Received: from mail.ispras.ru (mail.ispras.ru [83.149.199.84])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2B45E606A31A;
	Sun, 20 Dec 2026 12:14:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B45E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ispras.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ispras.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ispras.ru header.i=@ispras.ru header.a=rsa-sha256 header.s=default header.b=TDXyeVUt
Received: from localhost (unknown [10.10.165.84])
	by mail.ispras.ru (Postfix) with ESMTPSA id 5A8A840748BD;
	Sun, 20 Dec 2026 12:06:13 +0000 (UTC)
DKIM-Filter: OpenDKIM Filter v2.11.0 mail.ispras.ru 5A8A840748BD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ispras.ru;
	s=default; t=1797768373;
	bh=iHj72PIXaY5QZzREevzpZ62CF71Vb1odB6qwn4np7I4=;
	h=Date:From:To:Cc:Subject:In-Reply-To:From;
	b=TDXyeVUtHfXl/prEP/fEB7EJWGymFdwW4AB5droEXIKV9kr2uACfuT9nwgYtOC7hb
	 ipUc3P8p7rpyy3Gozsy94pcVydcGS9WKu2Kt8JBnGFueAdccfH/SJeIl59Nbbk++8G
	 wRtTrQHjjzevG9a4ygiPSi3pFV7Pe3+dJ19DmsmU=
Date: Sun, 20 Dec 2026 15:06:13 +0300
From: Fedor Pchelkin <pchelkin@ispras.ru>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: Ziheng Wei <zihengw03@163.com>, Jose Abreu <Jose.Abreu@synopsys.com>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v2] net: dwc-xlgmac: clear skb after freeing on RX
 error path
Message-ID: <20261220144220-ed0899e97d42da569ede0a6c-pchelkin@ispras>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <2d91c185-1b1d-4216-8e13-78fbbbc479be@bootlin.com>

> Hi,
> 
> On 12/14/26 14:29, Ziheng Wei wrote:
> > In xlgmac_rx_poll(), when error or pkt_info->errors is set, the driver
> > frees skb with dev_kfree_skb(skb) and jumps to next_packet without
> > clearing skb.
> > 
> > If the same descriptor also has CONTEXT_NEXT set (CDA=1) and the NAPI
> > budget is exhausted on that iteration, the post-loop check
> > "if (received && (incomplete || context_next))" saves the freed skb
> > pointer into desc_data->state.skb of the next ring slot.  On the next
> > xlgmac_rx_poll() call, that dangling skb pointer is restored and freed a
> > second time.
> > 
> > Clear skb to NULL after dev_kfree_skb(skb) on the error path so any
> > saved state across poll boundaries holds NULL while still preserving
> > state.error and state.len for draining multi-descriptor frames.
> > 
> > Found by LLM-assisted static analysis. v1 was reproduced with KASAN in
> > QEMU; v2 drops the extra state-save guard (v2 compile-tested with clang on
> > x86_64; runtime verification pending).
> > 
> > Fixes: 65e0ace2c5cd ("net: dwc-xlgmac: Initial driver for DesignWare Enterprise Ethernet")
> > Signed-off-by: Ziheng Wei <zihengw03@163.com>
> 
> Is this driver even used ? It has no in-tree user, zero activity besides
> the LLM fixes and broad API conversion, and overlaps with stmmac (although
> the XLGMAC path in stmmac doesn't seem to be used too)
> 
> from the few LLM generated commits that test it with Qemu [1], it seems that
> just bringing the interface down then up again is enough to crash it, so
> I guess no-one uses it ?
> 
> [1]: https://lore.kernel.org/r/20260523104740.295650-1-pchelkin@ispras.ru
> 
> Maybe folks from Synopsys can shed some light on this ?

And [1] was met by a bunch of pre-existing issues [2] found in the driver
so I decided to move away from doing anything with it at that moment as
didn't have time to dig through them properly.

I experimented with a hand-written very basic Qemu model of the device
though (as ironic it may sound in today's AI-era)..  For the interface
bring up/down bug, yeah, I'm quite sure it's the driver's problem, not the
model's implementation.


Maybe nobody really uses it as you say.  A potential target for removal
then (?), if Synopsys won't reply in the foreseeable future.

[2]: https://sashiko.dev/#/patchset/20260523104740.295650-1-pchelkin%40ispras.ru
