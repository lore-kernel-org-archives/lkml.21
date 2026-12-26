Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798271807;
	b=amICQHt8Cg6658ActFETJULCDpkBaN0u9gP4cLjgEvAjoBIRQBoRrPgD6LARGSTr75LD
	 ojkrx8KOGuG5W6+F4TRrKetA5CgoCkRHqH//cU9MSjsbR2X/k2VCzfaoll3G8fB4K7aRA
	 kxdspA0VYmY+j4Ka/oZwEFuW4n1p+kD7jy5Zo9sqh/volN6zsxegUN84F370A7v0A6/Vs
	 Ef+k+enNbnu2eOc/f7N+rW5Mz7YYvXq2/yOpTgSVgbU3xRIO0yIDavd1a4XeDzRztBITN
	 OrtxdBsv0livFRjfYp5yS1lID5SBCxeC6+P9e2Zn21rMTB28BONfr2Rqqqw62+DNWHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798271807;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Kvm+2L5w9FnkQ85vVzfUIuMPypWCRbPXXdXNZ3s+SX4=;
	b=1qSHmn5iRgeGf7xgAbp1QRgT3EWFVAiUNkS755Hig3Ib7DEsjWTWoilrb53+yl0MpAYk
	 wJ2F0n1kzVZAHsQk55zETI1w2hvkpaxTV3E9tKIFoyK+N/AwtuQGhnm14yQlwBQV0ORN4
	 K4Ru9Dozdj2bqa7gNqeKto+VOP/FjaZ8mGLT9NpqKSXRYvCpGT3L2By7LzXKAcgRckn6h
	 LtI7vTOSkX6yhIywxLrY6I4Stl9cnN5Gm4znV/k0bpvMeQKtEoMEnISbq7UziWDGPZSZt
	 999fl2qfivmFEDAyBhxO/zqrFsVROK9LzoLPPBG1qYdgy2+r7TJZrafXC/czFX7lY2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LfziLerV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E290606A322;
	Sat, 26 Dec 2026 07:56:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LfziLerV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D1771F000DA;
	Sat, 26 Dec 2026 07:56:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798271807;
	bh=Kvm+2L5w9FnkQ85vVzfUIuMPypWCRbPXXdXNZ3s+SX4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=LfziLerVrdIe2Rw+Ax9JDQc7JUsGxSNTn/3mm/iscJubLUsgNhw4Ac7MV4v84r9WH
	 koy6ZWDZQbLZKy9MRLwvKdf4J6MeD6MAcsLKjedEuYJMFQpQN4S7k3riCbNSuGuG7w
	 ZHKnt6yBNsoKAfljmgauw3160/hittSgY3q+AE09ZBcCpE1Pds5szhwTFGZ9LAasje
	 pm/rFHLHncoMlnAWpbtLt3xaaDRGGqbOS8FVI1QmRHqCBNR+iw5C4Qp8Fuv1lIy5fU
	 qiTDR1jTamzgfYfUeCh2hkMiCBVC0uqDQEWeEoRyBOrcsJ8sXA3SLzYfo/uOwlOIew
	 VsavCq49+7NCw==
Subject: Re: [PATCH v20 net-next 4/5] net: dsa: tag_yt922x: add support for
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
Date: Sat, 26 Dec 2026 07:56:45 +0000
Message-ID: <179827180515.179043.10119186866490592819@kernel.org>
In-Reply-To: <20261222071251.3430711-5-kyle.switch@motor-comm.com>
References: <20261222071251.3430711-5-kyle.switch@motor-comm.com>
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

- [Low] The tag-format header comment in net/dsa/tag_yt922x.c contradicts
  itself and is incomplete.
- [Low] net: dsa: tag_yt922x: yt922x_tag_xmit() wraps skb->priority >= 8
  modulo 8

--

net: dsa: tag_yt922x: add support for Motorcomm YT922x tags

This adds a new DSA tag driver for Motorcomm YT922x switches. They use
the same ETH_P_YT921X EtherType and 8-byte tag length as YT921x, but
with a different tag layout. It also adds a co-maintainer to the
Motorcomm switch MAINTAINERS entry.

> diff --git a/net/dsa/tag_yt922x.c b/net/dsa/tag_yt922x.c
> new file mode 100644
> index 0000000000000..f4dd736cb7f54
> --- /dev/null
> +++ b/net/dsa/tag_yt922x.c
> @@ -0,0 +1,128 @@
> +// SPDX-License-Identifier: GPL-2.0-or-later
> +/*
> + * Motorcomm YT922x Switch Extended CPU Port Tagging
> + *
> + * Copyright (c) 2026 Kyle switch <kyle.switch@motor-comm.com>
> + *
> + */
> +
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
This isn't a bug, but the header comment seems to contradict itself and
leaves out part of the RX layout.

The commit message says:

  "The new driver documents both the to-CPU and from-CPU tag layouts."

The block opens with "To define the from cpu tag format 8 bytes.", but
the next section is the To-CPU (RX) format. Should that first sentence be
dropped or reworded?

For the RX layout, only bits 5:2 of tag[2] are documented. The sibling
tag_yt921x.c documents its other fields in the same word:

 *     15b: Rx Port Valid
 *     14b-11b: Rx Port
 *     10b-8b: Tx/Rx Priority
 *     7b: Tx/Rx Code Valid
 *     6b-1b: Tx/Rx Code

Does YT922x have any equivalent valid, priority or reason-code bits in
the RX tag[2]? If so, could they be documented? Without that, it is hard
to check whether yt922x_tag_rcv() is right to skip any validity check
before using the port number:

    rx = ntohs(tag[2]);
    port = FIELD_GET(YT922X_TAG_RX_PORT_M, rx);
    skb->dev = dsa_conduit_find_user(netdev, 0, port);

Also, for the RX direction, tag[3] is described as "reserved (set to 0)".
That describes what a sender puts there rather than what the receiver
gets. Would "reserved" alone be more accurate here?

> + *
> + * From-CPU (TX) tag format, 8 bytes:
> + *
> + *   tag[0]: TPID (default: 0x9988)

[ ... ]

> @@ -0,0 +1,128 @@
> +// SPDX-License-Identifier: GPL-2.0-or-later
> +/*
> + * Motorcomm YT922x Switch Extended CPU Port Tagging
> + *
> + * Copyright (c) 2026 Kyle switch <kyle.switch@motor-comm.com>
> + *
> + */
> +
> +/*
> + * To define the from cpu tag format 8 bytes.
> + *
> + * To-CPU (RX) tag format, 8 bytes:
> + *
> + *   tag[0]: TPID (default: 0x9988)
> + *   tag[1]: VID lookup
> + *   tag[2]: bit 5:2  - RX source port
> + *   tag[3]: reserved (set to 0)
> + *
> + * From-CPU (TX) tag format, 8 bytes:
> + *
> + *   tag[0]: TPID (default: 0x9988)
> + *   tag[1]:
> + *	bit 8:0 - Dst port mask (bit n maps to port n+1)
> + *	bit 9 - Force Dst Port mask
> + *	bit 12:10 - Inter priority
> + *	bit 13 - Inter priority valid
> + *   tag[2]: bit 15  - Dst port 0
> + *   tag[3]: reserved (set to 0)
> + *
> + */
> +
> +#include <linux/etherdevice.h>
> +
> +#include "tag.h"
> +
> +#define YT922X_TAG_LEN 8
> +#define YT922X_TAG_NAME		"yt922x"
> +#define YT922X_TAG_PORTMASK_0	BIT(15)
> +#define YT922X_TAG_PORTMASK_M	GENMASK(8, 0)
> +#define  YT922X_TAG_PORTS(x)		FIELD_PREP(YT922X_TAG_PORTMASK_M, (x))
> +#define YT922X_TAG_FORCE_DST	BIT(9)
> +#define YT922X_TAG_PRIO_M	GENMASK(12, 10)
> +#define YT922X_TAG_PRIO_EN	BIT(13)
> +#define  YT922X_TAG_PRIO(x)	(FIELD_PREP(YT922X_TAG_PRIO_M, (x)) | YT922X_TAG_PRIO_EN)
> +#define YT922X_TAG_RX_PORT_M	GENMASK(5, 2)
> +
> +static struct sk_buff *
> +yt922x_tag_xmit(struct sk_buff *skb, struct net_device *netdev)
> +{
> +	unsigned long ports;
> +	__be16 *tag;
> +	u16 ctrl;
> +
> +	skb_push(skb, YT922X_TAG_LEN);
> +	dsa_alloc_etype_header(skb, YT922X_TAG_LEN);
> +	tag = dsa_etype_header_pos_tx(skb);
> +
> +	tag[0] = htons(ETH_P_YT921X);
> +	ports = dsa_xmit_port_mask(skb, netdev);
> +	/*To fill in the case where the port index is not 0 */
> +	ctrl = YT922X_TAG_PRIO(skb->priority) | YT922X_TAG_FORCE_DST |
> +	       YT922X_TAG_PORTS(ports >> 1);
> +	tag[1] = htons(ctrl);
> +	if (ports & BIT(0)) {
> +		/* To fill in the case where the port index is 0 */
> +		ctrl = YT922X_TAG_PORTMASK_0;
> +		tag[2] = htons(ctrl);
> +	} else {
> +		tag[2] = 0;
> +	}
> +	tag[3] = 0;
> +
> +	return skb;
> +}
> +
> +static struct sk_buff *
> +yt922x_tag_rcv(struct sk_buff *skb, struct net_device *netdev)
> +{
> +	unsigned int port;
> +	__be16 *tag;
> +	u16 rx;
> +
> +	if (unlikely(!pskb_may_pull(skb, YT922X_TAG_LEN))) {
> +		kfree_skb(skb);
> +		return NULL;
> +	}
> +
> +	tag = dsa_etype_header_pos_rx(skb);
> +
> +	if (unlikely(tag[0] != htons(ETH_P_YT921X))) {
> +		dev_warn_ratelimited(&netdev->dev,
> +				     "Unexpected EtherType 0x%04x\n",
> +				     ntohs(tag[0]));
> +		kfree_skb(skb);
> +		return NULL;
> +	}
> +
> +	/* Locate which port this is coming from */
> +	rx = ntohs(tag[2]);
> +	port = FIELD_GET(YT922X_TAG_RX_PORT_M, rx);
> +	skb->dev = dsa_conduit_find_user(netdev, 0, port);
> +	if (unlikely(!skb->dev)) {
> +		dev_warn_ratelimited(&netdev->dev,
> +				     "Couldn't decode source port %u\n", port);
> +		kfree_skb(skb);
> +		return NULL;
> +	}
> +
> +	/* Remove tag and update checksum */
> +	skb_pull_rcsum(skb, YT922X_TAG_LEN);
> +	dsa_strip_etype_header(skb, YT922X_TAG_LEN);
> +
> +	return skb;
> +}
> +
> +static const struct dsa_device_ops yt922x_netdev_ops = {
> +	.name = YT922X_TAG_NAME,
> +	.proto = DSA_TAG_PROTO_YT922X,
> +	.xmit = yt922x_tag_xmit,
> +	.rcv = yt922x_tag_rcv,
> +	.needed_headroom = YT922X_TAG_LEN,
> +};
> +
> +MODULE_DESCRIPTION("DSA tag driver for Motorcomm YT922x switches");
> +MODULE_LICENSE("GPL");
> +MODULE_ALIAS_DSA_TAG_DRIVER(DSA_TAG_PROTO_YT922X, YT922X_TAG_NAME);
> +
> +module_dsa_tag_driver(yt922x_netdev_ops);

[Severity: Low]
Can this send high-priority traffic with the wrong hardware priority?

skb->priority is a full 32-bit value, but yt922x_tag_xmit() passes it
straight to YT922X_TAG_PRIO(), and YT922X_TAG_PRIO_M is only 3 bits
wide. FIELD_PREP() masks a non-constant value rather than clamping it,
so anything above 7 is silently reduced modulo 8. The neighbouring
control bits are not affected.

For example, skb->priority == 8, or a TC classid such as 1:0
(0x00010000) set by skbedit or CLASSIFY, ends up as internal priority 0.
Since YT922X_TAG_PRIO_EN is always set, the switch is told that this
priority is valid, and the frame is treated as priority 0 instead of as
high-priority traffic.

Unprivileged SO_PRIORITY is limited to 0..6, so this needs a privileged
socket or a TC/netfilter configuration to trigger.

lan9645x_xmit() in net/dsa/tag_lan9645x.c handles the same case by using
the prio to TC map when TCs are configured, and then clamping to the
field width:

    qos_class = netdev_get_num_tc(ndev) ?
                netdev_get_prio_tc_map(ndev, skb->priority) :
                skb->priority;
    qos_class = min_t(u32, qos_class, GENMASK(IFH_QOS_CLASS_SZ - 1, 0));

Would something similar work here, or is a plain clamp to 7 enough for
this hardware?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261222071251.3430711-1-kyle.switch%40motor-comm.com
