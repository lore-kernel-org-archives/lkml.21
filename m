Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797576087;
	b=e99EVeP7QQZ9RnTfJKBeAHWtN7oTbevQLdYpK6yqMKT3oC0u+JAQ88lQchfa+yBhS1lF
	 7iUHLyEeenDhcTO9+m+PW9yyL9sV3wwNkWcoWRf6opOmhuAlSbTIDBHwsQ6LBeCq0KFci
	 E2YzWO4gWxwiMwe6aJo2xEOohJLbCmpfdYV28Cf6ZiklicdfW5rmF9WNDhSnZPPx8L5LK
	 ONjGB9ZqFLLeBtWj/YcsaDv1LCIE/I+ajPjT24gzVivzNi5FF/iS/F1YxirexMRJugBEm
	 c2kFbAk9g2MYIWg3EJAufNgNvS5Hs8230IAA9sqQDTVzuPuGMKVjBZYmcdCS5aih24g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576087;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=4u4gopnNMs5Q0ltRrrOtKLxwSR2Sy5XMQG4KzYQfkow=;
	b=ovZo76ecFeA1xXHJqr4/K8H2oBCHYo+B9BtgyS1vcpsVqgm5KT0qgzod7NaW5Ngx3IkV
	 vWapb7Gjfn34Q5NX/m0OGUEKp8NtMKaA2lgvB1nIMLFVP6GkmBOBvNawpDavFd/vz3pYI
	 F7nxg47N3xKOOv2U2HDv+MLmUl+ImD5Wb7FqXpH4yJDNzkL//kIMKujRfxMkRmC/F+pke
	 KDRbSjEoImZUz3MXcCnE4re49/ifmslht3nVAcqDspd3JrWnXe85ThjkfRier8W7awoDS
	 ksJTM1FzjnvJ2PewchNWd6CU56XvI1ky6J0iGaCKGs9M1jTSzVZGd4zoj2Kzf1GJezg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="DuAi/Hhc";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9679606A69D;
	Fri, 18 Dec 2026 06:41:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DuAi/Hhc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 372901F000DB;
	Fri, 18 Dec 2026 06:41:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797576087;
	bh=4u4gopnNMs5Q0ltRrrOtKLxwSR2Sy5XMQG4KzYQfkow=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=DuAi/HhcwfLmo/Nc4Kw1rLBpTWDDmKgPpvLSvvxyHQremQu9N7TlR/Oxg3UtbFO1N
	 vpsTZYg+d/lfisbJqi/mlQtX8KLAqdm82FkQP+0h3ytfpsGazP5D1qohwTNK9FHY09
	 a7aRxcw3J6UmKPmcIJPoRMw0ZiCk5HVy+UwsZFkUW/3Sbqwp0KrEudD/oV3j4cOcKY
	 cFhql8/0EQZNJXgAtkkhdD6j3Ja9x7lS0bd//YDS+gfJJ1ZkBGgKxCVZptM8F0FSrR
	 7DlHVighn0WxT/5evWJZmCZLcAi+vBQvtS4OSnMb1P/3cZCAp0+X/xe1hn8Qmt5DZf
	 6wOqLhP0r/vHw==
Subject: Re: [PATCH net-next v19 5/6] net: dsa: tag_yt922x: add support for
 Motorcomm YT922x tags
From: netdev-bot+sashiko@kernel.org
To: kyle.switch@motor-comm.com
Cc: andrew@lunn.ch, olteanv@gmail.com, davem@davemloft.net,
 edumazet@google.com, kuba@kernel.org, pabeni@redhat.com, mmyangfl@gmail.com,
 horms@kernel.org, linux@armlinux.org.uk, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, david.laight.linux@gmail.com, ming.xu@motor-comm.com,
 xiaolin.xu@motor-comm.com, jianmin.wang@motor-comm.com, wei.zhang@gl-inet.com,
 sijia.huang@gl-inet.com, robh@kernel.org, willemb@google.com, mail@tioan.org
Date: Fri, 18 Dec 2026 06:41:25 +0000
Message-ID: <179757608580.3147.600031510138379430@kernel.org>
In-Reply-To: <20261215064004.2133749-6-kyle.switch@motor-comm.com>
References: <20261215064004.2133749-6-kyle.switch@motor-comm.com>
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

- [Low] yt922x_tag_rcv() (net/dsa/tag_yt922x.c:77-114) never sets
  skb->offload_fwd_mark.
- [Low] This patch adds 'M: Kyle Switch <kyle.switch@motor-comm.com>' to
  the existing 'MOTORCOMM YT921X ETHERNET SWITCH DRIVER' MAINTAINERS…
- [Low] yt922x_tag_xmit() (net/dsa/tag_yt922x.c:61-62) always sets
  YT922X_TAG_PRIO_EN (bit 13, documented as 'Inter priority valid').
- [Low] The tag-layout header comment in net/dsa/tag_yt922x.c contradicts
  itself and only partly covers the To-CPU format.
- [Low] The concern makes two claims.

--

net: dsa: tag_yt922x: add support for Motorcomm YT922x tags

This adds a new DSA tag driver for Motorcomm YT922x switches. They use the
same ETH_P_YT921X EtherType and 8-byte tag length as YT921x, but a
different tag layout. The patch also adds Kyle Switch as a co-maintainer
of the Motorcomm YT921x switch driver entry in MAINTAINERS.

> diff --git a/MAINTAINERS b/MAINTAINERS
> index 30c7b27869eb8..f9ed51b9a4489 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -18938,6 +18938,7 @@ F:	drivers/net/phy/motorcomm.c
>  
>  MOTORCOMM YT921X ETHERNET SWITCH DRIVER
>  M:	David Yang <mmyangfl@gmail.com>
> +M:	Kyle Switch <kyle.switch@motor-comm.com>

[Severity: Low]
This adds a second maintainer to an entry that David Yang currently
maintains. The only trailers are a Reviewed-by from Andrew Lunn and the
author's Signed-off-by.

Could David add an Acked-by for this? Could the MAINTAINERS change also go
in its own patch instead of being bundled with the tag driver?

>  L:	netdev@vger.kernel.org
>  S:	Maintained
>  F:	Documentation/devicetree/bindings/net/dsa/motorcomm,yt921x.yaml

[ ... ]

> diff --git a/net/dsa/tag_yt922x.c b/net/dsa/tag_yt922x.c
> new file mode 100644
> index 0000000000000..f4dd736cb7f54
> --- /dev/null
> +++ b/net/dsa/tag_yt922x.c
> @@ -0,0 +1,128 @@

[ ... ]

> +/*
> + * To define the from cpu tag format 8 bytes.
> + *
> + * To-CPU (RX) tag format, 8 bytes:
> + *
> + *   tag[0]: TPID (default: 0x9988)
> + *   tag[1]: VID lookup
> + *   tag[2]: bit 5:2  - RX source port
> + *   tag[3]: reserved (set to 0)

[Severity: Low]
This isn't a bug, but the first line says the block defines the from cpu
tag format. The block actually describes both the To-CPU and From-CPU
layouts.

For the To-CPU layout, only bits 5:2 of tag[2] are documented, yet the
commit message says:

    The new driver documents both the to-CPU and from-CPU tag layouts.

Are the other bits of tag[2] reserved? Or do they carry something like a
source port valid bit or a forward/trap reason code, as the YT921x tag
does? Documenting them would make it easier to check what
yt922x_tag_rcv() should validate.

> + *
> + * From-CPU (TX) tag format, 8 bytes:

[ ... ]

> +#define YT922X_TAG_PRIO_M	GENMASK(12, 10)
> +#define YT922X_TAG_PRIO_EN	BIT(13)
> +#define  YT922X_TAG_PRIO(x)	(FIELD_PREP(YT922X_TAG_PRIO_M, (x)) | YT922X_TAG_PRIO_EN)
> +#define YT922X_TAG_RX_PORT_M	GENMASK(5, 2)
> +
> +static struct sk_buff *
> +yt922x_tag_xmit(struct sk_buff *skb, struct net_device *netdev)
> +{

[ ... ]

> +	tag[0] = htons(ETH_P_YT921X);
> +	ports = dsa_xmit_port_mask(skb, netdev);
> +	/*To fill in the case where the port index is not 0 */
> +	ctrl = YT922X_TAG_PRIO(skb->priority) | YT922X_TAG_FORCE_DST |
> +	       YT922X_TAG_PORTS(ports >> 1);

[Severity: Low]
skb->priority is a 32-bit value, but YT922X_TAG_PRIO() puts it into the
3-bit field at bits 12:10. When the argument is not a constant,
FIELD_PREP() only masks it at runtime, so the priority wraps modulo 8
instead of being clamped. 8 becomes 0, 9 becomes 1, and a classid-style
value such as 0x10010 becomes 0.

YT922X_TAG_PRIO_EN is always set, so every frame sent from the CPU forces
this wrapped value as its internal priority.

Should this use something like min(skb->priority, 7), or take the
priority from the netdev prio_tc map or the queue mapping? The existing
tag_yt921x.c masks skb->priority the same way.

> +	tag[1] = htons(ctrl);

[ ... ]

> +static struct sk_buff *
> +yt922x_tag_rcv(struct sk_buff *skb, struct net_device *netdev)
> +{

[ ... ]

> +	/* Locate which port this is coming from */
> +	rx = ntohs(tag[2]);
> +	port = FIELD_GET(YT922X_TAG_RX_PORT_M, rx);
> +	skb->dev = dsa_conduit_find_user(netdev, 0, port);

[Severity: Low]
tag_yt921x.c checks YT921X_TAG_PORT_EN before it trusts the source port
field. Here, bits 5:2 of tag[2] are used without any check.

dsa_conduit_find_user() already drops out-of-range values and CPU or
unused ports. So this only matters if the switch can send a to-CPU frame
without a valid source port.

Does the YT922x to-CPU tag have a validity indication that should be
checked here? Or does the hardware always fill in a valid source port?

[ ... ]

> +	/* Remove tag and update checksum */
> +	skb_pull_rcsum(skb, YT922X_TAG_LEN);
> +	dsa_strip_etype_header(skb, YT922X_TAG_LEN);
> +
> +	return skb;
> +}

[Severity: Low]
Unlike tag_yt921x.c, yt922x_tag_rcv() never sets skb->offload_fwd_mark.

In the rest of the series, yt922x_dsa_switch_ops in
drivers/net/dsa/motorcomm/chip.c has no .port_bridge_join.
yt922x_port_setup() also isolates each user port so it can reach only the
CPU ports. Bridging therefore happens in software, and leaving the mark
unset looks correct for now.

Is that intended? If bridge offload is added for YT922x later, will this
tagger need to set offload_fwd_mark for frames the switch has already
forwarded?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215064004.2133749-1-kyle.switch%40motor-comm.com
