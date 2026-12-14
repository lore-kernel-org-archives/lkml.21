Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260486;
	b=FzIcupRd+j2f7QDwAWumR8y3iJJ3UWJP4ID4IaRy9qfz36qbdDxd4YwK8hQjyRvKb2TX
	 8hGKAs/jdRDunWiZNqbEvmzH8mDGh5+nILBNqQ9VW2meGzqTF6OjgHioxGAKpdLTl0fg9
	 XbItFCQfQdfrvT/ZTVFyp6gLsn2Up8MGFsVokmXTXGP3CwNti6IgRr477b+PJy/plWXgR
	 ICYmpZY9NAdqBNMG4y6HxosId1h3rGktP1h3+qFpf9e+8ydEUxUqrejtcf6xu9X/ou670
	 hmJLp6K5skm89tkrhVh28epdyWBSYz3qzDij65HWTX5hiRitO9EOhocMFpjGeHJYphw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260486;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Or1dZtUDDqwy32//xf6/AOUq8KWj4SsEl5aVi4tQE00=;
	b=ny3BJoHMJjK57KuibRdG8EeWL+Jq9cflz2sWRgMTniZJFxz/mOpiUfG2yQWsGs88W20M
	 2SGMLE6uuHBnfcB60yTVV2TMSaa9+Ke5yWL8QwuFbpVm9V2ENmVVPQGb28ZUDL2Et31YQ
	 PmIQ1MNSGid/RWXZ/ShmNkYifRpDnYB7e+bmvVS2fcYDwonrLSBP9zEFIA6X2CkNztqZY
	 FHcAJREDqi24OVs5xdMoeol6NXWVU9hdzE2fLpJCFfoQZXikxKVCx9IRa5MBhJ8oMmNKj
	 q/zw+DoCVKBmu0QQKh1PwWfZxYmnDdfx0oo5B2IzDS97wPsgVVwaqWmsDhsh1Ve3OoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HRyYyblB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20FC3606A31D;
	Mon, 14 Dec 2026 15:01:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HRyYyblB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 515C61F01563;
	Mon, 14 Dec 2026 15:01:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797260486;
	bh=Or1dZtUDDqwy32//xf6/AOUq8KWj4SsEl5aVi4tQE00=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=HRyYyblBcScHTgl1BYOtycnyfXB6lmWCM1sy1zkSXaKHx3mie9KVvPTtgOjTxR1Yw
	 gLP8qVNPXP9pHzqXJTIh/TMZ27NEqs9nBCGzheHlovalFkX4Klc47qY9XHr5vGVCUx
	 lXEakNpjHuXGLlQo4ej4wSx3wFzv0VTT8jOVKt2asKDf56GzkLm4dkUlxQ4DIjC79z
	 ORskFJTRFv1G2XUA9a8aKl5Y5oj2flAf7BCGdodTbssZU5hg5XxJys/IDTZuufMVlw
	 VYBexcYrbMXTnfieYGJ/BCWM7dmdhOkaUfc7TvB3Kk1RtHNpCGMhT3bQdIRt09duq+
	 GfFczasHjZzdQ==
Subject: Re: [PATCH net-next v4] net: dsa: b53: mirror CPU-bound frames to
 port 5 when port 8 is unused
From: netdev-bot+sashiko@kernel.org
To: joseph@telaak.dev
Cc: florian.fainelli@broadcom.com, jonas.gorski@gmail.com, andrew@lunn.ch,
 olteanv@gmail.com, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, f.fainelli@gmail.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Mon, 14 Dec 2026 15:01:24 +0000
Message-ID: <179726048481.3136.10039476545996246912@kernel.org>
In-Reply-To: <20261210-b53-bpdu-mirror-v4-1-5ee022627b10@telaak.dev>
References: <20261210-b53-bpdu-mirror-v4-1-5ee022627b10@telaak.dev>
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 3 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The comment above b53_setup_cpu_mirror() says that, apart from
  frames to the bridge group address, everything the switch traps for…
- [Medium] When the DT marks port 8 unused, b53_setup_cpu_mirror() turns
  on its transmitter: it writes PORT_CTRL(8) = RX_DISABLE | DIS_STATE,…
- [Medium] For bridged ports, the port 8 egress mirror only delivers
  frames the switch actually sends out of port 8, and port 8 is not a…
- [Low] Two Fixes: tags make this net-next patch a stable candidate, but
  it removes tc mirror offload.

--

net: dsa: b53: mirror CPU-bound frames to port 5 when port 8 is unused

This patch covers 531x5 switches that use port 5 as the CPU port with
Broadcom tags while port 8 is unused. In that dual-IMP setup, frames
trapped for the CPU go to port 8. The patch enables Tx on port 8 with a
forced link and mirrors its egress to port 5. It also adds an ingress DA
mirror for the bridge group address and refuses tc mirror offload.

> diff --git a/drivers/net/dsa/b53/b53_common.c b/drivers/net/dsa/b53/b53_common.c
> index ee2d27732c0c8..c341f86da97a9 100644
> --- a/drivers/net/dsa/b53/b53_common.c
> +++ b/drivers/net/dsa/b53/b53_common.c

[ ... ]

> @@ -1326,6 +1330,68 @@ int b53_setup_devlink_resources(struct dsa_switch *ds)
>  }
>  EXPORT_SYMBOL(b53_setup_devlink_resources);
>
> +/* With port 5 as the CPU port and port 8 unused, the switch runs in dual-IMP
> + * mode and still traps frames for the CPU from the user ports to port 8.
> + * Mirror them to port 5: frames to the bridge group address as they enter a
> + * user port, everything else as it leaves port 8, which needs Tx enabled and
> + * its link forced up for that, so b53_disable_port() leaves it alone.
> + * This takes the switch's only mirror.
> + */

[Severity: Medium]
Is this comment accurate for bridged ports? It says that everything except
frames to the bridge group address reaches port 5 as it leaves port 8.

However, the patch needs a separate ingress DA mirror for
01:80:c2:00:00:00 because the port 8 egress mirror does not deliver BPDUs
from a bridged port. The commit message also says that frames to
01:80:c2:00:00:02, 03 and 0d still do not reach the CPU from a bridged
port.

One possible cause is visible in b53_br_join(). It sets the PVLAN mask of
a bridged port to the bridge members, with CPU port 5 already added and
port 8 never included. It also switches the port to EAP_MODE_BASIC.
Standalone ports stay in EAP_MODE_SIMPLIFIED, which redirects frames to
the IMP.

b53_enable_mcast_snooping() runs right after b53_setup_cpu_mirror() and
enables HL_PRTC copy-to-CPU for IGMP/MLD. In dual-IMP mode those copies
go to port 8, and they matter mostly on bridged ports. The only
B53_IG_MIR_MAC filter is already used for eth_stp_addr, so the ingress
mirror cannot cover them.

Can IGMP/MLD copies from a bridged port reach port 5 at all? If they take
the same path as the 02/03/0d frames, the bridge would still miss reports
once a group is offloaded. The commit message notes that the IGMP/MLD
copies were not tested.

> +static int b53_setup_cpu_mirror(struct dsa_switch *ds)
> +{

[ ... ]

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
This turns on the transmitter of a port that the DT marks unused and
forces its link up at 1000/full. The new early return in
b53_disable_port() means that the later dsa_port_setup() ->
dsa_port_disable() call for the unused port no longer sets
PORT_CTRL_TX_DISABLE either.

Before this patch, b53_disable_port() set RX_DISABLE | TX_DISABLE on
port 8, so no frames left that port. Now port 8 sends out everything the
switch traps or redirects to the CPU: BPDUs, IGMP/MLD copies, and all
standalone-port traffic via EAP_MODE_SIMPLIFIED. BRCM_HDR_P8_EN is not
set, so these frames probably leave without a Broadcom tag.

The v4 changelog keeps RX_DISABLE because a MAC can be wired to port 8
but left out of the DT. What about the Tx direction for such a board?
Would a host MAC or a second processor wired to port 8 now receive copies
of host-bound traffic, including standalone-port unicast, that it did not
receive before?

[ ... ]

> +	ret = b53_write16(dev, B53_MGMT_PAGE, B53_EG_MIR_CTL,
> +			  BIT(B53_CPU_PORT));
> +	if (ret)
> +		return ret;

[Severity: Medium]
Does the switch actually send CPU-bound frames in bridge VLANs to port 8,
so that this egress mirror can copy them?

Port 8 is a member only of the default VLAN that b53_setup() creates.
b53_vlan_add() adds only the port that DSA passes in:

    vl->members |= BIT(port);

DSA never calls it for the unused port 8, so port 8 is outside every
bridge VLAN.

b53 sets ds->vlan_filtering_is_global, so with a VLAN-aware bridge the
whole switch runs in 802.1Q mode. CPU-bound copies in a bridge VID, such
as the HL_PRTC IGMP/MLD copies from b53_enable_mcast_snooping(), would
then reach port 8 only if the switch ignores VLAN membership for them.
Even if they do reach it, their egress tagging would follow port 8's VLAN
entry rather than port 5's forced-tagged one.

The driver did not depend on this before, because the IMP port was always
the CPU port and DSA added it to every VLAN. None of the tested bridged
traffic goes through port 8. BPDUs use the ingress DA mirror, and
broadcast and flooded multicast reach port 5 through the flood masks.

On a VLAN-aware bridge, could IGMP/MLD copies be dropped before they
reach port 8, or arrive on port 5 with unexpected tagging?

[ ... ]

> @@ -2688,6 +2758,12 @@ int b53_mirror_add(struct dsa_switch *ds, int port,
>  	u16 cap_port = b53_mirror_capture_port(dev, mirror->to_local_port);
>  	int ret;
>
> +	if (dev->cpu_mirror) {
> +		NL_SET_ERR_MSG_MOD(extack,
> +				   "The mirror carries CPU traffic to port 5");
> +		return -EOPNOTSUPP;
> +	}
> +

[Severity: Low]
The commit carries two Fixes: tags:

    Fixes: 8fab459e69ab ("net: dsa: b53: Enable Broadcom tags for 531x5/539x families")
    Fixes: 4227ea91e265 ("net: dsa: b53: prevent standalone from trying to forward to other ports")

These make it a candidate for stable tooling. The note saying it is meant
only for net-next sits below the '---' line and is dropped when the patch
is applied.

On qualifying BCM53115/53125/53128/53134 boards (port 5 as the CPU port,
Broadcom tags, port 8 left out of the DT), b53_setup_cpu_mirror() always
takes the mirror. Every later b53_mirror_add() then returns -EOPNOTSUPP,
and there is no way to opt out.

A matchall mirred filter with skip_sw would then fail. Without skip_sw it
falls back to software mirroring, which only sees traffic that reaches
the CPU. Would a stable backport count as a user-visible regression for
tc hardware mirroring on these boards?

The hunks also depend on recent code that the commit message does not
mention: b53_mirror_init(), the cap_mask/cap_port rework in
b53_mirror_add(), and b53_enable_mcast_snooping(). Should the commit
message list these prerequisites, or should the Fixes: tags be
reconsidered, given that the patch is meant for net-next?

>  	loc = ingress ? B53_IG_MIR_CTL : B53_EG_MIR_CTL;
>  	other_loc = ingress ? B53_EG_MIR_CTL : B53_IG_MIR_CTL;

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210-b53-bpdu-mirror-v4-1-5ee022627b10%40telaak.dev
