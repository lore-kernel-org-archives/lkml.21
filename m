Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.254.200.128
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796711241;
	b=5gdtZhjLiVEzWB9p+Da9RazRV824U3TXzeqMi5y4kuGQWyU5Tg/NS1eT2rAmyD3NZBHJ
	 sCIH0Iab5pmncnty152n4q4BZQJ0ilywMzYakLdpPuuATdvisC3iQ1jbPu6BVfWNrk3Iv
	 7v451UCKsOAoTYwGEjo0BlWYVrfnN0du5iFqNASa+/OTVTwjmc6f6i/BN3tHMbh9fFhgR
	 gsljMn2k6r1KvxG26TZ+jr8BK8wwyR7GRuJgFrJgZPaFWGLOpgBtktKzleTtfLEBfxY24
	 wULdtz54mQ+Sa6ldKuCZCO15KetFItdZ4QHpcXYIXilEGPjtIfWNRK4NhpuHgPI3Jfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796711241;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-QQ-SENDSIZE:Feedback-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=jboafRxvSLZmbIp6jtiTs+ls5x1HbKHhp5MG6IlSicA=;
	b=UJNCQoBqLKQuBRtuttDbzCzBlyRoVq17sw+zczyTN/JpOvvP17vd6qOWvCLROFzwhcir
	 EwiqCCgvRD0GZ+8sHrYNcPHj03AkubXZjK254TCaYtZwEbiWNz7IqjyGhRFxP3kXZy6qb
	 S2Cn8WxdcvK3aIS4xdu9Qr0tWjsdVplHO5nRDxfPfUGa/m/R3uP2oTvyYLO1c5f4eW2ei
	 Wn2436JbneXnw+MYtLJgBI3lW0aVqKGdHPO8B/53cjNq3wztWnL6r8T+Q8U8u7MUFQZT/
	 FGyfSReDSxsI49nwQXjby+/l5iOWcYPRqazxfpRkQUyTePrhUGGIjRkIkyqbj6hagjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mucse.com;
	spf=pass smtp.mailfrom=mucse.com;
	arc=none smtp.remote-ip=54.254.200.128
Received: from smtpbgsg2.qq.com (smtpbgsg2.qq.com [54.254.200.128])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9533606A32F;
	Tue,  8 Dec 2026 06:27:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9533606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mucse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mucse.com
X-QQ-mid: zesmtpsz3t1796711141tb88e7682
X-QQ-Originating-IP: 7Hmp7qVLCoFHgrxp+Ge6aXIA9f0J+Ig4SPaSIr4KhYc=
Received: from localhost ( [203.174.112.180])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Tue, 08 Dec 2026 14:25:38 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 15461428784132253405
EX-QQ-RecipientCnt: 11
Date: Tue, 8 Dec 2026 14:25:38 +0800
From: Yibo Dong <dong100@mucse.com>
To: netdev-bot+sashiko@kernel.org
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@google.com,
	kuba@kernel.org, pabeni@redhat.com, vadim.fedorenko@linux.dev,
	u.kleine-koenig@baylibre.com, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org, yaojun@mucse.com
Subject: Re: [PATCH net-next v4 5/5] net: rnpgbe: Add hardware and queue
 statistics
Message-ID: <90C95B9CA09B41DD+20261208062538.GA6412@nic-Precision-5820-Tower>
References: <4C136E3131AB0607+20261207025148.2204811-1-dong100@mucse.com>
 <179669867371.3148.9488045886494613859@kernel.org>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <179669867371.3148.9488045886494613859@kernel.org>
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpsz:mucse.com:qybglogicsvrgz:qybglogicsvrgz3a-1
X-QQ-XMAILINFO: McGH+6rBwyCC2Lem3BRynmp9EPJQ56eq0LQrHCyqoagqe0bQ6+tF7lK6
	dqFQAThASbiY5PYqOK83FOM34MyBVF+nGPAYyd8OWeye9yzNM+N8rwJj1YuNYmmGzGZpfJy
	vxS4VWphxChAnTt4D41sLTZyWQoVmiTBexTUrua0+7Hz0p+rzJGd1FUsG9kfzlXlhdhtw7c
	DPg9ez9scO6IULxoLvCKha3+n2Aw82LJiXo/nkDM5n/3EtsNB+86sGIKQ2RAt4N9x8j1Ssf
	yQfpd4d7P4Czpw3zij6c7ATTOHhIagb2o1Rb6tlnKZKEtnvMKZdF2+H50IH61cyEdSFujD5
	U/bH5w9JdS73B3HHjxVDWEMOjGvlu46/tPoBO6Q00ztDz4ShX4mJag6CcXVaqo+nli6jBrw
	ZAEuPJKOfIZRhBEO9brwXnX7FpCeBgWyrGeOu4mGCzeV3T6ujpLa6GOcG3dkYi7oZyG0WIi
	lMuz0osML6mjJfIV2Zjzfmfu1jZuAbZ3Eep4wNuBhP/T6uMElcBX8U+CBh/Sod0un7Vtplz
	nECrokY+tCIjqMlr9cZA47tLZK7974vp2L/m3A0JueWV8WpaBfTwinzvmUhu20Oe9zNN46d
	m1b3ok4tqoB9kGK7bKMYjq97qCcadMMjIrmDMzJNsGdxO8k2sSWQU6WYrpuQS6SRhLYsFtG
	GBkIJAktDaVkRlzzlulwABBFn4wJcMtMA/TJCnypRRxoSdPFz/XtrhGtLjyraAOcMlbvFwF
	wfb5N7Znc79gvcBnocby8xtYokhEAQ8zMozwazQEUDuI3jLy8bJ5P0Ra8wixGFp4AmRh4Im
	wtTkeWADlpdOea8r6N4IHiQhPWQHnnx2PN+Fgsr0ncOTakKA2uSsRMyVi2BjDtwzEoj0cIE
	fFchcKAA46rfp6UkEJ9A927vkjpJCk24DjsxJUctgg3n+MGhDnHRnE1ul9+2DBZcVvN212V
	jmNWkXMBF3Sun6bSTEooxCy99KfflUztYrd66/WiaV+2+ZKrdR244xI8XYnMQgjKdIHHgKv
	DjpEx+t2m+7C9qto4eJWBzJKyAa+Ae+/2VeHVrTA4uPtYDzyu2K3lGfzZpwDp/6+LSQnxsm
	cuBSb9VrqFmaswYstJemQ1pmS0+kJ9hTv3yzhOFNqJKH2aXADXvWuGtw258Grj8b241ZKK6
	pf6l
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
X-QQ-RECHKSPAM: 0

On Tue, Dec 08, 2026 at 02:57:53AM +0000, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 1 · Low: 1
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] After this patch, ndo_get_stats64 (rnpgbe_get_stats64) no
>   longer counts good packets that the driver drops itself in…
> - [Low] rnpgbe_update_stats() takes hw_stats.lock with spin_lock_bh() and
>   keeps it held through rnpgbe_read_stats().
> 
> --
> 
> net: rnpgbe: Add hardware and queue statistics
> 
> This commit adds hardware RX CRC-error and multicast counters to
> ndo_get_stats64, sampled from the service task and retained across
> down/up cycles. It also reports per-queue RX/TX packet and byte counters
> through netdev queue stats and exposes TX DMA mapping failures via
> ethtool. RX packet and byte accounting on the driver drop paths is removed
> so that only packets delivered to the stack are counted.
> 
> > diff --git a/drivers/net/ethernet/mucse/rnpgbe/rnpgbe_lib.c b/drivers/net/ethernet/mucse/rnpgbe/rnpgbe_lib.c
> > index b7b0c45a0f664..43f3d6c0b851a 100644
> > --- a/drivers/net/ethernet/mucse/rnpgbe/rnpgbe_lib.c
> > +++ b/drivers/net/ethernet/mucse/rnpgbe/rnpgbe_lib.c
> 
> [ ... ]
> 
> > @@ -536,23 +537,17 @@ static int rnpgbe_clean_rx_irq(struct mucse_q_vector *q_vector,
> >  
> >  		if (unlikely(rx_ring->drop_reason != MUCSE_RX_DROP_NONE)) {
> >  			cleaned_count++;
> > -			if (rx_ring->drop_reason == MUCSE_RX_DROP_RESOURCE)
> > -				rx_ring->drop_bytes += size;
> >  
> >  			/* Count the packet once at EOP, using its final drop
> >  			 * reason even across NAPI polls.
> >  			 */
> >  			if (rnpgbe_test_staterr(rx_desc, M_RXD_STAT_EOP)) {
> >  				if (rx_ring->drop_reason ==
> > -				    MUCSE_RX_DROP_LENGTH) {
> > +				    MUCSE_RX_DROP_LENGTH)
> >  					total_rx_length_errors++;
> > -				} else {
> > -					total_rx_bytes += rx_ring->drop_bytes;
> > -					total_rx_packets++;
> > +				else
> >  					total_rx_dropped++;
> > -				}
> 
> [Severity: Medium]
> Does this change the meaning of rx_packets and rx_bytes reported by
> rnpgbe_get_stats64()?
> 
> Before this patch, rnpgbe_clean_rx_irq() counted good packets that the
> driver dropped itself in total_rx_packets and total_rx_bytes, as well as
> in total_rx_dropped. That happened on three paths:
> 
>   - resource drops at EOP (too many frags via rnpgbe_is_non_eop(), or a
>     mid-frame skb failure), using drop_bytes
>   - an rnpgbe_build_skb() / rnpgbe_add_rx_frag() failure on the EOP
>     descriptor
>   - an rnpgbe_cleanup_headers() failure with size >= ETH_HLEN
> 
> This patch removes the increment on all three paths, so rx_stats[].packets
> and rx_stats[].bytes now count only packets passed to napi_gro_receive().
> rnpgbe_get_stats64() still reports those values as the rtnl rx_packets and
> rx_bytes.
> 
> The uAPI kernel-doc for struct rtnl_link_stats64 in
> include/uapi/linux/if_link.h says:
> 
>  * @rx_packets: Number of good packets received by the interface.
>  *   For hardware interfaces counts all good packets received from the device
>  *   by the host, including packets which host had to drop at various stages
>  *   of processing (even in the driver).
> 
> The new behavior matches the qstats rx-packets definition in
> Documentation/netlink/specs/netdev.yaml ("successfully received and passed
> to the stack"). It also matches the stats.py selftest, which expects the
> rtnl and qstats values to be equal. However, it conflicts with the
> if_link.h definition, and users see the change in ip -s link and
> /proc/net/dev.
Yes, this differs from the wording in if_link.h. This accounting
choice follows the guidance given in the v3 discussion [1]:

> Exclude them from both, and continue reporting them in rx_dropped and
> rx-alloc-fail.

Accordingly, v4 excludes packets dropped by the driver from both rtnl
and qstats RX packet and byte counters. Driver drops remain reported
in rx_dropped, and allocation failures in rx-alloc-fail.

[1] https://lore.kernel.org/netdev/willemb.2dc2ab51f64c6@google.com/
> 
> The commit message says:
> 
>   Count only RX packets delivered to the networking stack in
>   both ndo_get_stats64 and queue statistics, so the totals remain
>   consistent after driver-side drops.
> 
> Should the commit message at least mention that this departs from the
> documented rtnl_link_stats64 semantics? Maintainers may also want to
> decide which of the two definitions should apply here.
> 
