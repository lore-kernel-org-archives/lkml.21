Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342920;
	b=swCQBTqprNFoUCA8hSiBY1tDYjH2zbt7NcAww8IBsG1lC+X3+ucK3DkZyOrdkn7leXfN
	 AMzT3JLm5pT7hyjFz2ElIezbPgetFO2ZxdYE6O64PmpEwSUP+Bxmr+XFgIFFzxbEtmQTv
	 dC1WtEpRPr7DB0zEPR7DF7WtFg8LQn1fDDWNUSbdhrooWSENU6zzVprx7IuzHkhoxQp2+
	 sA07Z7UjCOQBqw29HeUEmERq1sDj35sc5HRKFyNDuUj8pl3ISP+BNwoygpZHvuG3zHyHw
	 gGQb29Q6lEKItsisaDs7PJU7Qztyvl43uhYr0DJ+j0MjvaRpEqLfZs1BPZeNPVV3hsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342920;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=2zzVXHAtmiC0TuUaI58HobYfkDrADsrzXU0CprKfLl0=;
	b=GGvKgGE2qqBMjlYbnBHnnTD0sIMMPmM91ZS8psMv3bW4zYM9vThn0OIRZ2qgR9cWaaRj
	 OZBdAXIoOGWbBYNYm09GXjDp/eP91UqFXk7J8LXW+2OvZn1F24MInXH8owEg8AU3M2E63
	 lrrtJHR5cyzGYcgJLaS+OnTOHhrr9e+OP7g7Ax6NV26JqU6pX47l5KRRsnqPV1DUQS0EL
	 3pARbuwxmeFYrSyOsqeeeAI1Y8Rugk8CIcFG+J+EcDwA5MscPLGq+XeckrPaffL6KkQJP
	 /PCA8X3liDUZucKC3vL/DlSMeGdN1a5qd6kGAV6FFzexQblsK74D/bZgmb6bX20Cgvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m4rKURdA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BC9E606A332;
	Tue, 15 Dec 2026 13:55:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m4rKURdA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1CE1D1F00936;
	Tue, 15 Dec 2026 13:55:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797342920;
	bh=2zzVXHAtmiC0TuUaI58HobYfkDrADsrzXU0CprKfLl0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=m4rKURdA1PVtcsvwjjfrARMcKm9N6yF+ord+i8JdD6tH9spP9SKPlBqJrZMc8pUAz
	 nd+dYCVhuku+NR4ncyael3p3LkV8AnN7YCS6W1Rs95jIu4OJ0mTnW5XusB0io7YYl9
	 Vu152NgUqoytPM1no/iwjid9ISYMQzKsC/pJulEXZ/c5GqDRD4CQdb57RhYih2OY4G
	 xBgllwDscyJD1bMmXDgTFQHtfPk3D6IdyVk6zEV9dMowZ3/dPDn6JTH5uOM78yjo/C
	 Wdrdvp+A24CUx1k9WPD8wbew74akmWfkBOzlUCms/RE0DNwOvtFrLnWAKKoXYn1N9Y
	 S5cFRjuN/oYDA==
Subject:
 Re: [PATCH net-next v14 2/3] net: cortina: Add CS7542 CPU network datapath
From: netdev-bot+sashiko@kernel.org
To: filipp.dunsky@gmail.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, linusw@kernel.org, p.zabel@pengutronix.de,
 ulli.kroll@googlemail.com, linux@armlinux.org.uk, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, willemb@google.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Tue, 15 Dec 2026 13:55:18 +0000
Message-ID: <179734291867.3136.3233654742774965226@kernel.org>
In-Reply-To: <20261211-b4-cs7542-ethernet-v14-2-2952383cd640@gmail.com>
References: <20261211-b4-cs7542-ethernet-v14-2-2952383cd640@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 7 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 · Low: 5

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] CS7542_ETHERNET in drivers/net/ethernet/cortina/Kconfig has
  `depends on ARCH_CORTINA_ACCESS || COMPILE_TEST`, but no Kconfig file…
- [Medium] The driver bypasses phylink's pause resolution.
- [Low] Concern: the driver patch adds
  drivers/net/ethernet/cortina/cs752x_* but no MAINTAINERS entry, so…
- [Low] The binding added earlier in this series (commit "dt-bindings:
  net: Add Cortina CS7542 network engine") describes `memory-region`…
- [Low] The binding example (added by commit "dt-bindings: net: Add
  Cortina CS7542 network engine" in this series) has `#include <dt-…
- [Low] Concern: ndo_stop doesn't free the closed port's TX skbs or DMA
  mappings, so they stay held until hardware RPTR progress or unbind.
- [Low] Concern: RX pages are not zeroed (alloc_page(GFP_KERNEL)), and
  cs_ne_rx_packet() copies `total` bytes based on the hardware…

--

net: cortina: Add CS7542 CPU network datapath

This adds a driver for the Cortina CS7542 three-GMAC network engine. It
uses phylink, per-port RX NAPI and a shared coherent TX ring. It sets up
the NI, QM, DMA, SCH, TM and FE blocks to send traffic to the CPU by
ingress port, and it needs a reset provider from an external
global-controls series and a fixed 64 MiB QM DDR reservation.

Link: https://patch.msgid.link/179689732872.3148.17122942525698617707@kernel.org
Link: https://patch.msgid.link/sashiko-outbox-260827@kernel.org
Link: https://lore.kernel.org/netdev/c6ff9d655a384d2d8d0a1932fbf45306656f4f8f.camel@pengutronix.de/

> diff --git a/drivers/net/ethernet/cortina/Kconfig b/drivers/net/ethernet/cortina/Kconfig
> index aaf9e294b70b9..b933adf608ad2 100644
> --- a/drivers/net/ethernet/cortina/Kconfig
> +++ b/drivers/net/ethernet/cortina/Kconfig
> @@ -20,4 +20,18 @@ config GEMINI_ETHERNET
>  	help
>  	  This driver supports StorLink SL351x (Gemini) dual Gigabit Ethernet.
>  
> +config CS7542_ETHERNET
> +	tristate "Cortina CS7542 network engine"
> +	depends on ARCH_CORTINA_ACCESS || COMPILE_TEST

[Severity: Medium]
Is ARCH_CORTINA_ACCESS defined anywhere? A git grep at the end of the
series finds only this line, so the driver can only be enabled through
COMPILE_TEST.

Even with COMPILE_TEST, cs_ne_probe() asks for seven mandatory exclusive
resets ("ni", "fe", "tm", "sch", "qm", "dma", "xram") through
devm_reset_control_bulk_get_exclusive(). There is no CS7542
global-controls reset provider in the tree, and no
include/dt-bindings/reset/cortina,cs7542-reset.h, so probe would always
fail.

The commit message says:

  "Allow compiler coverage on other architectures via COMPILE_TEST."

That reads as if COMPILE_TEST only adds build coverage. Right now it is
the only way to select the driver. Should this wait for the arch symbol
and the global-controls series to land?

> +	depends on OF && OF_RESERVED_MEM && HAS_IOMEM && HAS_DMA
> +	select PHYLINK
> +	select MFD_SYSCON

[ ... ]

> diff --git a/drivers/net/ethernet/cortina/Makefile b/drivers/net/ethernet/cortina/Makefile
> index 4e86d398a89c2..e998ffcc889c4 100644
> --- a/drivers/net/ethernet/cortina/Makefile
> +++ b/drivers/net/ethernet/cortina/Makefile
> @@ -2,3 +2,6 @@
>  # Makefile for the Cortina Gemini network device drivers.
>  
>  obj-$(CONFIG_GEMINI_ETHERNET) += gemini.o
> +
> +obj-$(CONFIG_CS7542_ETHERNET) += cs7542-eth.o
> +cs7542-eth-y := cs752x_ne.o cs752x_fe.o cs752x_sch_tm.o

[Severity: Low]
This patch adds drivers/net/ethernet/cortina/cs752x_* without a
MAINTAINERS entry. At this point in the series, get_maintainer.pl would
send changes to these files to the Gemini maintainers.

The next patch, "MAINTAINERS: Add CS7542 network engine support", adds a
CS7542 CORTINA NETWORK ENGINE entry for these files and the binding, so
the series fixes this by its last patch. Could that entry be folded into
this patch, or moved ahead of it?

[ ... ]

> diff --git a/drivers/net/ethernet/cortina/cs752x_ne.c b/drivers/net/ethernet/cortina/cs752x_ne.c
> new file mode 100644
> index 0000000000000..b7856dd174b5d
> --- /dev/null
> +++ b/drivers/net/ethernet/cortina/cs752x_ne.c
> @@ -0,0 +1,2109 @@

[ ... ]

> +static int cs_ne_check_reserved_memory(struct cs_ne *ne)
> +{
> +	struct device_node *np;
> +	struct reserved_mem *rmem;
> +	bool no_map;
> +
> +	np = of_parse_phandle(ne->dev->of_node, "memory-region", 0);
> +	if (!np)
> +		return dev_err_probe(ne->dev, -EINVAL, "QM reserved memory is required\n");
> +	rmem = of_reserved_mem_lookup(np);
> +	no_map = of_property_read_bool(np, "no-map");
> +	of_node_put(np);
> +	/* Only the 512 MiB DDR layout is currently verified on CS7542. */
> +	if (!rmem || !no_map || rmem->base != 0x1c000000 || rmem->size != SZ_64M)
> +		return dev_err_probe(ne->dev, -EINVAL, "unsupported QM DDR reservation\n");

[Severity: Low]
The binding added earlier in this series, cortina,cs7542-ethernet.yaml,
describes memory-region only as:

  "Reserved no-map DDR region used by the packet queue manager."

It has maxItems: 1 and no fixed base or size. This check rejects anything
except a no-map region of exactly 64 MiB at 0x1c000000. Can a DT that
passes dt_binding_check still fail probe here with -EINVAL?

The base and size also never seem to reach the QM. cs_ne_qm_init_cfg()
only writes QM_MEM_CONFIG, QM_CPU_BANKS and QM_PAGING_SIZE. Should the
binding document the fixed placement? Alternatively, could the QM
configuration be derived from rmem->base and rmem->size?

> +	return 0;
> +}

[ ... ]

> +static bool cs_ne_rx_packet(struct cs_ne_port *port, void __iomem *desc,
> +			    u32 w1, u32 desc_len, struct list_head *recycled)
> +{

[ ... ]

> +	pkt_size = FIELD_GET(HDRE_PKT_SIZE, hdre_lo);
> +	off = CS_NE_BUF_HDR_OFF + 8 + 16 + 2;
> +	dma_bytes = pkt_size > 16 ? pkt_size - 16 : 0;
> +	total = dma_bytes > ETH_FCS_LEN ? dma_bytes - ETH_FCS_LEN : 0;
> +	valid = total >= ETH_HLEN && total <= CS_NE_MAX_PKT_LEN;

[Severity: Low]
cs_ne_rx_refill() gets the RX pages from alloc_page(GFP_KERNEL) and does
not zero them, and total here comes from the hardware HDRE_PKT_SIZE
field. If the engine reported more bytes than it wrote, would stale page
contents be copied into the skb?

This needs misbehaving hardware. total is limited to
ETH_HLEN..CS_NE_MAX_PKT_LEN, each segment is checked by
cs_ne_rx_range_valid(), and every buffer is claimed before the copy.
Most RX drivers trust the device length the same way, so this is a
hardening question only.

[ ... ]

> +static void cs_ne_mac_link_up(struct phylink_config *config,
> +			      struct phy_device *phy, unsigned int mode,
> +			      phy_interface_t interface, int speed, int duplex,
> +			      bool tx_pause, bool rx_pause)
> +{

[ ... ]

> +	/* Honor the fixed partner's asymmetric PAUSE policy without generating
> +	 * PAUSE. All MACs share the address prefix used for TX PAUSE.
> +	 */
> +	val |= NI_MAC_TX_FLOW_DISABLE;
> +	if (mode != MLO_AN_FIXED || duplex != DUPLEX_FULL || !port->fixed_rx_pause)
> +		val |= NI_MAC_RX_FLOW_DISABLE;

[Severity: Medium]
Does this bypass phylink's pause resolution? phylink passes in tx_pause
and rx_pause, but they are not used. RX flow control comes from
port->fixed_rx_pause, which cs_ne_fixed_rx_pause() parses from the DT
itself.

cs_ne_probe_port() leaves pause out of the MAC capabilities:

    port->phylink_config.mac_capabilities = MAC_10 | MAC_100 | MAC_1000FD;

phylink_parse_fixedlink() treats the fixed-link "pause" and "asym-pause"
properties as link partner abilities. Without MAC_SYM_PAUSE and
MAC_ASYM_PAUSE, phylink_validate() removes Pause and Asym_Pause from the
local masks. phylink then always resolves pause off and logs "flow
control off", while this code turns RX flow control on in the MAC.

cs_ne_get_pauseparam() reads NI_ETH_MAC_CONFIG0 directly. So ethtool -a
would show rx_pause on while phylink treats pause as off, and there is
no set_pauseparam to bring the two back in line.

linkmode_resolve_pause() gives rx_pause only for an Asym-only partner
when the local side has Pause and Asym_Pause. Would advertising
MAC_SYM_PAUSE | MAC_ASYM_PAUSE and using rx_pause here get the intended
behaviour through phylink?

> +	ni_rmw(ne, NI_ETH_MAC_CONFIG0(p),
> +	       NI_MAC_SPEED_10 | NI_MAC_HALF_DUPLEX | NI_MAC_RX_FLOW_DISABLE |
> +	       NI_MAC_TX_FLOW_DISABLE, val);

[ ... ]

> +static int cs_ne_stop(struct net_device *ndev)
> +{

[ ... ]

> +	if (last) {
> +		struct sk_buff_head completed;
> +
> +		__skb_queue_head_init(&completed);
> +		/* DMA may complete after NAPI is disabled. Reap only confirmed
> +		 * completions and retain polling until the shared ring is empty.
> +		 * Hardware-owned mappings remain live until completion or reset.
> +		 */
> +		spin_lock_bh(&ne->txq.lock);
> +		cs_ne_tx_complete(ne, &completed);
> +		cs_ne_tx_arm_timer(&ne->txq);
> +		spin_unlock_bh(&ne->txq.lock);
> +		cs_ne_tx_consume(&completed);
> +	}

[Severity: Low]
When the last port closes, only descriptors already retired through RPTR
are reaped. The closed port's skbs and TX DMA mappings stay held until
the hardware makes progress or the device is unbound. Is that intended?

The comment above says it is, for DMA safety, because the ring is shared
and owned by the hardware. cs_ne_tx_arm_timer() keeps the slow
completion poll running while tail != head, so the hold is bounded in
normal operation.

After a TX fault, cs_ne_tx_complete() returns early and nothing is freed
until unbind. That case belongs with the terminal TX fault handling.

> +	return 0;
> +}

[ ... ]

> +static int cs_ne_probe(struct platform_device *pdev)
> +{

[ ... ]

> +	for (i = 0; i < CS_NE_NUM_RESETS; i++)
> +		ne->resets[i].id = cs_ne_reset_names[i];
> +	ret = devm_reset_control_bulk_get_exclusive(dev, CS_NE_NUM_RESETS, ne->resets);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "exclusive engine resets\n");

[Severity: Low]
The binding example in cortina,cs7542-ethernet.yaml, added earlier in
this series, has:

  #include <dt-bindings/reset/cortina,cs7542-reset.h>

It also uses CS7542_RESET_NI, CS7542_RESET_FE, CS7542_RESET_TM,
CS7542_RESET_SCH, CS7542_RESET_QM, CS7542_RESET_DMA and
CS7542_RESET_NI_XRAM. At the end of the series that header does not
exist; the only cortina reset header is cortina,gemini-reset.h. Won't
make dt_binding_check fail to compile the example?

The resets requested here and the cortina,global-syscon provider are
also not in the tree. Should the global-controls series be a stated hard
dependency, or be merged before this one?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261211-b4-cs7542-ethernet-v14-0-2952383cd640%40gmail.com
