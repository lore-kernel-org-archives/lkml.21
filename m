Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797535549;
	b=rU9NzWFbA1tmwrEnQ3m/N5PBUlmNesTOMy6Z+6tARi7Nf9ObT3Yw/qJhH/lWcLrkgyhN
	 bcI66isbP34Gr7VzmcZPlTN/rbHdFK3VlLzRGmU58neQkGUEyvNfE7qyI38khKiBwNdwN
	 7ICNU005W3uz4d64DasklBpSend14yqmEwa9mC8/HlUhXQgzhBurkEEKfyUTqMFbPfFWF
	 zuIHiHkWgOXB9XBYO8kDZH4yoDiHcuBasEx7/JzHGOuKDZF9uZqad0UeHzvywi6o+63iv
	 dv/s1LE0sLZDcoEYas7pD5iKEO3GPD4YipWnsfuuQ6oPDQYHeDxp3DqxPC0U2raCmEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797535549;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=hvmY6Q5iCR1ujk4U6jh20SRPOLQkE4Eb79Dn388TbfM=;
	b=cJ0NgOjrVTptm/Ngrsqcpb7/dJjcDsh2Bji5V4HOQZISNY0ZQv45Oj6tDICYKcEGFIuB
	 hMX2pRTBcaefi6WbaQrf3v8yNy/2W1IxJkevk8VDOpz8cRKXJsi5su9K8hN0sZc2frZ/1
	 PzjgQzuSccc3Wyuak1isgyD2tH7ErUeDR+BNFygd9GPpz1AaaAMF1jvGFCpbf7qukAQaY
	 iyKstX4o+kmwjGsJEiAXinypmeKzj8Gh4YTiWbrg4IGzetHx1UHpyTTf+DKb9rtrztKY7
	 e3UsALAh+jc6SiakLf2NAEo5z//MPuMRk8mBCJ5BuDVHwL0RakxU52e5Ktidk/A7I8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f2aUKcci;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C97360A263E;
	Thu, 17 Dec 2026 19:25:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f2aUKcci
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 62D451F008B4;
	Thu, 17 Dec 2026 19:25:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797535549;
	bh=hvmY6Q5iCR1ujk4U6jh20SRPOLQkE4Eb79Dn388TbfM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=f2aUKcci/mYoSFbOJpu1mXzoZrlQXEJoxccIgeGEkqKWZh/D9gd0jwhGpxHE4kAuu
	 nw39FZ/lEQHRXe4LQs478u3dgabPByGhoVLChx0XWIEx2Zmhlglpg1oRhX7qk0Cz1I
	 hvn/RY3FAnpagjvtWH3VpOsHnPJfb4tClRXcRwGZMcce+Zku8jtCtVNbK9lpD3rXRf
	 PynqNjkdMT2QTOoUy+f+qVPt6L9D0w/EdJ/5TzowS1s78iuDI0rRoI6Ii88y5PqTOY
	 C2dcZACgVhJ9flVBfVV7eO+imPqU5GzEG/rQpSlF6qLc7KQLpkB5PogF8cdFp/PGCB
	 d1xV1V7gnPnsQ==
Subject: Re: [PATCH net-next v5] net: dsa: b53: mirror CPU-bound frames to
 port 5 when port 8 is unused
From: netdev-bot+sashiko@kernel.org
To: joseph@telaak.dev
Cc: florian.fainelli@broadcom.com, jonas.gorski@gmail.com, andrew@lunn.ch,
 olteanv@gmail.com, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, f.fainelli@gmail.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Thu, 17 Dec 2026 19:25:47 +0000
Message-ID: <179753554792.3147.16648920143339976249@kernel.org>
In-Reply-To: <20261216-b53-bpdu-mirror-v5-1-16f673c331fa@telaak.dev>
References: <20261216-b53-bpdu-mirror-v5-1-16f673c331fa@telaak.dev>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] Before this patch, b53_setup() disabled port 8 Tx/Rx through
  b53_disable_port() whenever the DT left port 8 out.
- [Low] The commit message describes a user-visible failure: on a 531x5
  switch with port 5 as the CPU port and port 8 not connected, BPDUs and…
- [Low] The CPU-mirror state has a lifecycle gap: it is not undone on
  error or teardown, and a second setup reads a stale flag.

--

net: dsa: b53: mirror CPU-bound frames to port 5 when port 8 is unused

On 531x5 switches (except the BCM53101) where port 5 is the
Broadcom-tagged CPU port and port 8 is left out of the device tree, this
patch uses the switch's only mirror to copy frames trapped to port 8 in
dual-IMP mode over to port 5. Port 8 gets Tx enabled with its link forced
up, and b53_disable_port() leaves it alone. tc mirror offload is refused
while the CPU mirror is in use.

> On an external switch whose port 8 is not connected these are
> lost, so STP never sees its peers and a loop between two user ports
> takes the host off the network.

[Severity: Low]
Should the commit message still name where the standalone traffic loss
comes from?

v3 and v4 carried a Fixes: tag for 4227ea91e265 ("net: dsa: b53: prevent
standalone from trying to forward to other ports"). That commit added
this to b53_setup_port() for user ports:

    b53_set_eap_mode(dev, port, EAP_MODE_SIMPLIFIED);

That sends the port's ingress to the IMP. In the dual-IMP mode that
b53_brcm_hdr_setup() selects, the IMP is port 8, and port 8 has Tx
disabled.

4227ea91e265 has its own Fixes: ff39c2d68679 tag, so it was picked up for
stable. v5 drops the tags because this patch takes the only mirror and
should not go to stable. That is a fair reason not to backport this
implementation.

Could a Fixes: tag, or at least a mention of 4227ea91e265 in the body, be
kept so that backporters and bisectors can see where the regression came
from? The patch can still target net-next and say it should not be
backported.

> diff --git a/drivers/net/dsa/b53/b53_common.c b/drivers/net/dsa/b53/b53_common.c
> index ee2d27732c0c8..a8ea832e446df 100644
> --- a/drivers/net/dsa/b53/b53_common.c
> +++ b/drivers/net/dsa/b53/b53_common.c

[ ... ]

> @@ -1326,6 +1330,69 @@ int b53_setup_devlink_resources(struct dsa_switch *ds)

[ ... ]

> +static int b53_setup_cpu_mirror(struct dsa_switch *ds)
> +{
> +	struct b53_device *dev = ds->priv;
> +	int ret;
> +
> +	dev->cpu_mirror = false;
> +	/* 531x5 only: SoC switches wire port 8 to a MAC, 539x is untested.
> +	 * Port 8 of the BCM53101 defaults to MII, so it can't send unattached.
> +	 */
> +	if (!is531x5(dev) || dev->chip_id == BCM53101_DEVICE_ID ||
> +	    dev->tag_protocol == DSA_TAG_PROTO_NONE ||
> +	    ds->num_ports <= B53_CPU_PORT ||
> +	    !dsa_is_cpu_port(ds, B53_CPU_PORT_25) ||
> +	    !dsa_is_unused_port(ds, B53_CPU_PORT))
> +		return 0;
> +
> +	/* Tx only, STP disabled, nothing flooded to it: only trapped frames */
> +	ret = b53_write8(dev, B53_CTRL_PAGE, B53_PORT_CTRL(B53_CPU_PORT),
> +			 PORT_CTRL_RX_DISABLE | PORT_CTRL_DIS_STATE);
> +	if (ret)
> +		return ret;
> +
> +	ret = b53_write8(dev, B53_CTRL_PAGE, B53_PORT_OVERRIDE_CTRL,
> +			 PORT_OVERRIDE_EN | PORT_OVERRIDE_SPEED_1000M |
> +			 PORT_OVERRIDE_FULL_DUPLEX | PORT_OVERRIDE_LINK);
> +	if (ret)
> +		return ret;

[Severity: Medium]
Before this patch, b53_disable_port() turned off both Tx and Rx on an
unused port 8. Here PORT_CTRL_TX_DISABLE is cleared, the link is forced up
at 1000/full, and from then on b53_disable_port() returns early for port
8:

	if (port == B53_CPU_PORT && dev->cpu_mirror)
		return;

In dual-IMP mode, port 8 gets BPDUs, the IGMP/MLD copies, and, because of
EAP_MODE_SIMPLIFIED, most ingress traffic of standalone user ports. The
only gate above is the chip ID and port 8 being absent from the device
tree. Nothing checks that port 8 is actually unwired.

Suppose a board wires port 8 to a second host MAC or another device but
leaves it out of the device tree. Would that peer now receive copies of
host-bound traffic from the user ports? Before this patch it received
nothing.

The commit message says this "relies on nothing being wired to port 8
when the device tree leaves it out" and that no documented register
reports the straps. If that assumption is wrong, the setup fails open,
not closed.

The in-tree BCM53125 device trees (lamobo-r1, linksys-panamera) use port 8
as the CPU port, so they are not affected. It is not known whether any
board wires port 8 but leaves it out of the device tree.

> +
> +	/* Select the destination before enabling the sources */
> +	ret = b53_write16(dev, B53_MGMT_PAGE, B53_MIR_CAP_CTL,
> +			  MIRROR_EN | B53_CPU_PORT_25);
> +	if (ret)
> +		return ret;

[Severity: Low]
What happens to port 8 if this write fails, or any of the later writes to
B53_IG_MIR_MAC, B53_IG_MIR_CTL or B53_EG_MIR_CTL?

By that point, the PORT_CTRL write has cleared the PORT_CTRL_TX_DISABLE
that b53_disable_port() had just set, and the link override is on.
Nothing on these error paths restores TX_DISABLE, clears PORT_OVERRIDE_EN
or clears MIRROR_EN. Port 8 is left transmitting with its link forced up,
while dev->cpu_mirror is false.

On unbind, b53_teardown() only does:

static void b53_teardown(struct dsa_switch *ds)
{
	dsa_devlink_resources_unregister(ds);
}

so the forced link, port 8 Tx and the mirror stay active afterwards, and
dev->cpu_mirror stays true.

There is also an ordering question in b53_setup():

	for (port = 0; port < dev->num_ports; port++) {
		if (dsa_is_cpu_port(ds, port))
			b53_enable_cpu_port(dev, port);
		else
			b53_disable_port(ds, port);
	}

	ret = b53_setup_cpu_mirror(ds);

b53_disable_port(ds, 8) reads dev->cpu_mirror before
b53_setup_cpu_mirror() resets it. Setup can run again on the same
b53_device. In a multi-switch tree, for example, removing another member
calls dsa_tree_teardown(), and the tree is set up again when that member
re-registers. Is the port 8 disable skipped in that case because of the
flag left over from the previous setup?

Would it make sense to clear dev->cpu_mirror before the port loop, undo
the port 8 and mirror settings on these error paths, and undo them in
b53_teardown() as well?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261216-b53-bpdu-mirror-v5-1-16f673c331fa%40telaak.dev
