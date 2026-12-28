Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798480816;
	b=nXGpZISNvWVjTm/fCCLolsy8cDrKyobl+CP6gpuhUdkqmOzL9k8dAKa76jgDUzTs3ne3
	 DEWKcWuwL6MjJqeSJsC6DBz9mj+K86QhXokW4ls6r/HeYSQ+K1uV0ZRDRHs3YhfUUjMtk
	 FdPu+nEdSfGHh2Bvc7+H+1efEKni1EnWjvP+GSst8zsRIjOlyl24XLWaZNnT1skSX2dcl
	 ZDIPqsQukYA7Oo3mtgodCQ1hyPpuMdbRk3+/+Oy7RdoJMwLg93vn8g4DMYMHdEvuqdqAy
	 RJ5iaCQhhMxgR7UOs0eetaX82vAV9M38gK1UfAS1z1bjVEb71fJszvSj4wJ9xwPf2Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798480816;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=y/12x//+iDdmGtJDOhzdDmov+Kiw9qi6V/cbqvHReqA=;
	b=goFfV8JTcHz5zr0VHxtdiIMRUXX6eCCLHzYIc1vaeWLHIhkODJq6yhjpe0tsDSxzdNnk
	 u6/pvtobNOvnOOwda+wLKVV3UoP05S3ELGev1i9rTryR4ASHPxAPSnK01/nIVN6SJiVJu
	 EELTQeJ8E9M1eaRSwT+lpkLXR9um5/U0DdTl/7FbggGTbIWo4tYlRi/WZ7ycErI+xH/3b
	 D4n9g2ztaEgzsU/QI7SG2prNBAYC9YuFxVYm3g8/Y9DIjQiCzrLda0dRI6wLKDBmujIwC
	 pTzysmy6CFGpf+HHXMLZs1ek2lVVV6s96y4h1UH/qjbxBVoeqQ0J8yrPmD2YWsoHlYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bn4tmCwV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12703606A31F;
	Mon, 28 Dec 2026 18:00:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bn4tmCwV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E74511F000D9;
	Mon, 28 Dec 2026 18:00:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798480815;
	bh=y/12x//+iDdmGtJDOhzdDmov+Kiw9qi6V/cbqvHReqA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=bn4tmCwVf1CDZe1o1IiH1FchzOdfKMbFHmxIopTHsRbBDWiToBtNnwaoPh9O+xAIN
	 k29lN5/2/jun8hSyjqmitMtDA352JU50l2zs/8ZnN4KB1Gzr1zqYOX6rRCS9JfhJt9
	 ZVlICPuW9wk6dTzFyOyQcxeMcDm0vUyJAoaJXceVko4sEm/m/7vCGiOjto1QS2PG0V
	 91tvghviXzrrtaV2H187PXyUutjSQnlhcGfnlTL4S2fZuKusDgKweDTlhCcph2aZNJ
	 QOdssSFidUTDar9lgLftuJijLsZRkpD6KepCT5J93myRjoGOEgHKJ18XtB295om+4m
	 EkCos61I11yaA==
Subject: Re: [PATCH net] net: airoha: ppe: filter shared GDM port MTU by PPE
From: netdev-bot+sashiko@kernel.org
To: yyh94306@gmail.com
Cc: lorenzo@kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org
Date: Mon, 28 Dec 2026 18:00:14 +0000
Message-ID: <179848081444.179043.8055272419892769938@kernel.org>
In-Reply-To: <20261225025717.103336-1-yyh94306@gmail.com>
References: <20261225025717.103336-1-yyh94306@gmail.com>
X-sashiko-severity: High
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

Critical: 0 · High: 2 · Medium: 1 (1) · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] airoha_ppe_set_xmit_frame_size() buckets each device's MTU by
  that egress device's own LAN/WAN role, then writes every enabled PPE…
- [High] The patch assumes that on a GDM port shared by LAN and WAN
  net_devices, 'LAN devices use PPE0 while WAN devices use PPE1'.
- [Medium] The commit message does not describe the patch's full effect,
  and its test evidence does not support the claimed fix.

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but
  airoha_ppe_set_xmit_frame_size() has no lock common to all its callers.

--

net: airoha: ppe: filter shared GDM port MTU by PPE

This commit changes airoha_ppe_set_xmit_frame_size() to track the maximum
running MTU separately for each PPE instance, based on the LAN/WAN role of
each net_device on the GDM port. It then writes the MTU register of every
enabled PPE instance for that port, instead of only the instance mapped to
the calling device.

> When a single GDM
> port hosts both LAN and WAN net_devices and PPE1 is enabled, LAN
> devices use PPE0 while WAN devices use PPE1, so aggregating across all
> port->devs[] leaks a WAN interface's MTU into PPE0 (or vice versa)

[ ... ]

> hardware-verified on an Airoha AN7581 board (Gemtek XR1710G, Linux
> 6.18.68) by reading REG_PPE_MTU(0/1, index) across GDM1/GDM2/GDM4 MTU
> updates, confirming both PPE0 and PPE1 registers stay initialized and
> isolated.

[Severity: Medium]
Could the commit message describe the effect on ports that are not shared?

With PPE1 enabled, airoha_ppe_set_xmit_frame_size() in
drivers/net/ethernet/airoha/airoha_ppe.c now also writes the other PPE
instance's entry for a LAN-only GDM1 or a WAN-only GDM2. That entry becomes
0 + VLAN_ETH_HLEN, which is 18 bytes. Before this patch it was left
untouched.

An entry holding 18 would also read back as "initialized and isolated".
What values were observed in the registers?

Could the tested setup reach the case being fixed? The message lists GDM2
MTU updates. If GDM2 has a netdev, airoha_dev_init() in
drivers/net/ethernet/airoha/airoha_eth.c always makes it the WAN device, and
GDM3/GDM4 devices stay LAN:

	case AIROHA_GDM3_IDX:
	case AIROHA_GDM4_IDX:
		if (airoha_get_wan_gdm_dev(dev->eth))
			break;
		fallthrough;
	case AIROHA_GDM2_IDX:
		/* GDM2 is always used as wan */
		set_bit(AIROHA_DEV_F_WAN, &dev->flags);

airoha_enable_qos_for_gdm34() then rejects the role swap with -EBUSY when
the WAN device is on GDM2, so no port would host both roles.

The test ran on 6.18.68, while the patch was only compile-tested against
net. The port->devs[] and port->users code dates from June 2026. Which
backports did the tested tree contain?

The patch has a Fixes: tag and targets net, but the message does not name a
user-visible symptom or say why a port-wide maximum is wrong for the
hardware.

Could the message include the user-visible impact, register values before
and after, the tested tree and topology, and full-MTU LAN->WAN and WAN->LAN
offload results?

> diff --git a/drivers/net/ethernet/airoha/airoha_ppe.c b/drivers/net/ethernet/airoha/airoha_ppe.c
> index e1f7a90ec5607..f055df7337e83 100644
> --- a/drivers/net/ethernet/airoha/airoha_ppe.c
> +++ b/drivers/net/ethernet/airoha/airoha_ppe.c

[ ... ]

> @@ -115,16 +117,18 @@ void airoha_ppe_set_xmit_frame_size(struct airoha_gdm_dev *dev)
>  			continue;
>  
>  		netdev = netdev_from_priv(d);
> -		if (netif_running(netdev))
> -			len = max_t(u32, len, netdev->mtu);
> +		if (!netif_running(netdev))
> +			continue;
> +
> +		ppe_id = !airoha_is_lan_gdm_dev(d) && ppe1_en;
> +		len[ppe_id] = max_t(u32, len[ppe_id], netdev->mtu);

[Severity: High]
Does this per-device mapping match how the driver steers traffic on a shared
port?

The ingress PPE is selected by REG_GDM_FWD_CFG(port->id), which is one
register per GDM port with no per-net_device selector. In
drivers/net/ethernet/airoha/airoha_eth.c, airoha_dev_open(),
airoha_enable_qos_for_gdm34() and airoha_disable_qos_for_gdm34() each
overwrite it for the whole port:

	airoha_set_gdm_port_fwd_cfg(qdma->eth, REG_GDM_FWD_CFG(port->id),
				    pse_port);

So the last writer appears to decide the PPE for both the LAN and the WAN
device.

Can this also regress the stop path? With PPE1 enabled and no GDM2 netdev
registered, take a GDM3 or GDM4 port with one LAN and one WAN device:

  open LAN device, MTU 1500
  open WAN device             port now forwards to FE_PSE_PORT_PPE2
  close WAN device            port->users is still non-zero

airoha_dev_stop() then only recomputes the MTUs and leaves the forward
configuration alone:

	if (--port->users)
		airoha_ppe_set_xmit_frame_size(dev);
	else
		airoha_set_gdm_port_fwd_cfg(dev->eth,
					    REG_GDM_FWD_CFG(port->id),
					    FE_PSE_PORT_DROP);

The closing WAN device is no longer running, so len[1] stays 0. PPE0 gets
1518 and PPE1 gets 18, while the port still points at PPE1. The old code
wrote the remaining LAN device's 1518 to PPE1 here, because the closing WAN
device was the caller.

Should the MTU programming follow the per-port forward configuration, or use
a port-wide maximum in every enabled PPE?

>  	}
> -	len += VLAN_ETH_HLEN;
>  
> -	ppe_id = !airoha_is_lan_gdm_dev(dev) && airoha_ppe_is_enabled(eth, 1);
> -	index = port->id == AIROHA_GDM4_IDX ? 7 : port->id;
> -	airoha_fe_rmw(eth, REG_PPE_MTU(ppe_id, index),
> -		      FP_EGRESS_MTU_MASK(index),
> -		      __field_prep(FP_EGRESS_MTU_MASK(index), len));
> +	for (ppe_id = 0; ppe_id <= ppe1_en; ppe_id++)
> +		airoha_fe_rmw(eth, REG_PPE_MTU(ppe_id, index),
> +			      FP_EGRESS_MTU_MASK(index),
> +			      __field_prep(FP_EGRESS_MTU_MASK(index),
> +					   len[ppe_id] + VLAN_ETH_HLEN));

[Severity: High]
Can this loop in airoha_ppe_set_xmit_frame_size()
(drivers/net/ethernet/airoha/airoha_ppe.c) program an 18-byte egress limit
for routed LAN<->WAN traffic?

len[] starts at 0 and nothing checks whether a running device contributed to
an entry. When PPE1 is enabled and the port has no running device of the
matching role, the value written is 0 + VLAN_ETH_HLEN.

With GDM1 LAN-only and GDM2 WAN-only, both at MTU 1500, the result is:

  PPE0, port 1: 1518        PPE1, port 1: 18
  PPE0, port 2: 18          PPE1, port 2: 1518

The PPE that handles a frame is chosen by the ingress GDM port, through
REG_GDM_FWD_CFG in airoha_dev_open(). The register field name,
FP_EGRESS_MTU_MASK, suggests that the limit is indexed by the egress forward
port, and airoha_ppe_foe_entry_prepare() takes that port from the
destination netdev:

	if (dsa_port >= 0 || airoha_is_lan_gdm_dev(dev))
		pse_port = port->id == 4 ? FE_PSE_PORT_GDM4
					 : port->id;
	else
		pse_port = 2; /* uplink relies on GDM2
			       * loopback
			       */

If that reading is right, the flows use these entries:

  LAN->WAN: ingress PPE0, egress port 2, limit 18
  WAN->LAN: ingress PPE1, egress port 1, limit 18

Would hardware forwarding then drop these frames or punt them to the CPU?

airoha_ppe_hw_init() calls this helper for every device when the first flow
is offloaded, so these values would be written during normal bring-up.
Before a7c6debfec17, airoha_ppe_hw_init() programmed AIROHA_MAX_MTU for all
ports in every PPE instance.

Could the maximum MTU of all running devices on the GDM port be written to
every enabled PPE instance instead? At minimum, could the 18-byte value be
avoided for an instance with no contributing device?

[Severity: Medium]
This is a pre-existing issue, not introduced by this patch, but can this
airoha_fe_rmw() in airoha_ppe_set_xmit_frame_size()
(drivers/net/ethernet/airoha/airoha_ppe.c) race with another caller?

There is no lock common to all the callers:

  RTNL, without flow_offload_mutex:
    airoha_dev_open()
    airoha_dev_stop()
    airoha_dev_change_mtu()

  flow_offload_mutex, without RTNL (flowtable offload worker):
    airoha_ppe_setup_tc_block_cb()
      airoha_ppe_offload_setup()
        airoha_ppe_hw_init()
          airoha_ppe_set_xmit_frame_size()

airoha_rmw() is a plain read, modify and write:

	val |= (airoha_rr(base, offset) & ~mask);
	airoha_wr(base, offset, val);

Ports 2 and 3 share one REG_PPE_MTU register. If a GDM2 MTU change overlaps
the worker's update for GDM3, can the GDM2 value be lost?

The worker can also read the old netdev->mtu, and then write the old limit
back after airoha_dev_change_mtu() has written the new one. In both cases
the register stays wrong until the next open, stop or MTU change that
recomputes that port.

The patch does widen the exposure. With PPE1 enabled, a WAN GDM2 previously
wrote only PPE1 and a LAN GDM3 wrote only PPE0, while now every call writes
both instances. The ppe1_en snapshot could also go stale if PPE1 is enabled
concurrently during NPU initialisation.

Would taking flow_offload_mutex around the helper in the RTNL-only callers
close this? airoha_enable_qos_for_gdm34() already nests flow_offload_mutex
inside RTNL.

>  }

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261225025717.103336-1-yyh94306%40gmail.com
