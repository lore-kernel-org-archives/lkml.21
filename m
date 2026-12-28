Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798455697;
	b=txsjxRn/kIm9rKysjjsUDpINUmknZCpGV0qtp1tu/INAN3YN9c0rlIf2cq6zcMnI2kBW
	 lMcEej6kzbLYXDDfb7rmM1pI86SK7zMbeRi0DNTyWjltPXtPyG6qtkUis6h12w2/HPpqF
	 Q41V9CmZnYE249KYdPwlyX6L/acAblFFYM/RRdKqTz0on8Dijbvt+V++62kdUY4WIT0Gm
	 Njy0EiobIWO8E9wt5uFSwPWu+68kaEJcNHM3t1rEFL2lqi14BHC5qRIYai8pv48UKomof
	 4baRRchMs/M5xZRUOPY3nGyB6IETVJf9pJlz8eVqmCmvvctu3h5XAs1fqurAEXrpN7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798455697;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=RU5Et6cSbWhlSsBw7nRKP9RP+jBOMVx/dNaUsBI8iAA=;
	b=aQVnaUtzzvz7FoDrUw/53vH/cPzF27N2oIz+0NBPWwIpldpr7k/aqxaiS9vE0O1ewqYV
	 7L8mNYYuiEyYvTR7oKDCIOCkxOM1bpBKjjiZV0TAKbmAk4/xP82xgoZ0PW+p6hpIdhibW
	 TVTTslx8I2Hxtvf8tnIFf9SE6pK1zFE36afremOoHWb90pMoug0NpjiParlg/LpqDmgs6
	 4kni3yO9qvIzV5Aos/yDgPAMj9tK2qVMhjQcdLkDZteEjFmPqpvN8uXdb9R5uhaEt5Z5b
	 Mv8yeCI0SCeBjAw6yojeeAvzQ8U1zxJAt/CU/ofj8zSvO3TmqEY7qQhk2xNbbs6Di1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hOZ3V2qC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4E5C606A31F;
	Mon, 28 Dec 2026 11:01:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hOZ3V2qC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 19B7A1F000D9;
	Mon, 28 Dec 2026 11:01:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798455697;
	bh=RU5Et6cSbWhlSsBw7nRKP9RP+jBOMVx/dNaUsBI8iAA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=hOZ3V2qCFNl0zL1tsPPcPUPRfVSXHXZpw/cvrUhGdsbFeny5/2ARm5VmYrDB2aySu
	 JFK9R/y5YYcTS3GC80OYwppy6P6npNHy/4Zuo4NaHNfS5ebpb1P8d6lHEfE/3c7Lyy
	 WBPnbEYjwR4CgcHd0M6nqOWpXj7fLq7bxugdfQBRiGJ6/EVr38B+UGxkXz28MyBrT7
	 QX1U4TGl/FzFPv01vLo4aCQvs7l1137AZ+E+oPUEv+7wbrvXoB7bfgzcz2byhFjK8W
	 LcbmHSDKTTAbLj9QZ66T4E3Rz2pg1q//VUCZFj6rCtTrfV1/EnmF6ysvgaqzyHK03i
	 sWYzCMpdkz3mQ==
Subject:
 Re: [PATCH] xfrm: interface: make the skb head writable before transforming
From: netdev-bot+sashiko@kernel.org
To: malhyuk97@gmail.com
Cc: steffen.klassert@secunet.com, netdev@vger.kernel.org,
 herbert@gondor.apana.org.au, edumazet@google.com, kuba@kernel.org,
 pabeni@redhat.com, horms@kernel.org, linux-kernel@vger.kernel.org
Date: Mon, 28 Dec 2026 11:01:36 +0000
Message-ID: <179845569661.179043.16014374091583388388@kernel.org>
In-Reply-To: <20261224104519.868666-1-malhyuk97@gmail.com>
References: <20261224104519.868666-1-malhyuk97@gmail.com>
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

Critical: 0 · High: 1 (1) · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] xfrm: skb_cow_head() in xfrmi_xmit() leaves XFRM output and VTI
  unfixed
- [Medium] In xfrmi_xmit() (net/xfrm/xfrm_interface_core.c),
  skb_cow_head() at line 590 runs after the IPv4 header has been…
- [Low] The commit message does not connect the reported crash to the bug
  being fixed.

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the same write
  into a shared skb head remains reachable through other devices that…

--

xfrm: interface: make the skb head writable before transforming

This commit calls skb_cow_head() in xfrmi_xmit() before handing the skb to
xfrmi_xmit2(), so that the xfrm output path does not rewrite IP headers in a
head that is shared with another skb. It follows the approach of commit
a45dbf182137 ("ipvlan: make outbound skb headers writable").

> xfrmi_xmit() hands the skb to the transform, which rewrites and can move
> the network header. When the skb is a clone (for example a tc mirred
> redirect into the xfrm interface) its head is shared, so the rewrite
> writes into memory another reference owns. Cow the head before the
> transform, matching commit a45dbf182137 ("ipvlan: make outbound skb
> headers writable").
>
> Reproduced on v6.12.123 with KASAN by redirecting a cloned frame into an
> xfrm interface with a transport-mode SA behind a delaying qdisc; KASAN
> reports an out-of-bounds write on the output path.

[Severity: Low]
This isn't a bug in the code, but could the commit message explain how the
shared head leads to the out-of-bounds write that KASAN reported?

A write into "memory another reference owns" is an in-bounds write to a live
buffer, which KASAN would not flag by itself. The message has no trace and
does not describe the step from the modified header to the out-of-bounds
access.

Did the v6.12.123 kernel used for the reproduction include commit
86de3a1118a1 ("xfrm: interface: validate the IP header on xmit")? That commit
added these checks to xfrmi_xmit() because xfrm4_transport_output() trusts
iph->ihl:

	if (ip_hdr(skb)->version != 4 || ip_hdr(skb)->ihl < 5 ||
	    !pskb_network_may_pull(skb, ip_hdr(skb)->ihl * 4))
		goto tx_err;

If it was missing, could a bad ihl account for some or all of the reported
crash?

The tc mirred redirect example may also need a small clarification, since
tcf_mirred_to_dev() can skip the clone for an ingress redirect:

	dont_clone = skb_at_tc_ingress(skb) && is_redirect &&
		tcf_mirred_can_reinsert(retval);

Would it be possible to add the trimmed KASAN report, the step from the
corrupted header to the out-of-bounds write, and whether the reproducer still
triggers on the current tree with and without this patch?

> diff --git a/net/xfrm/xfrm_interface_core.c b/net/xfrm/xfrm_interface_core.c
> index 52c0dc28ea749..92edf890abbbd 100644
> --- a/net/xfrm/xfrm_interface_core.c
> +++ b/net/xfrm/xfrm_interface_core.c
> @@ -587,6 +587,9 @@ static netdev_tx_t xfrmi_xmit(struct sk_buff *skb, struct net_device *dev)
>  
>  	fl.flowi_oif = xi->p.link;
>  
> +	if (skb_cow_head(skb, 0))
> +		goto tx_err;
> +

[Severity: High]
The underlying problem pre-dates this patch, but is xfrmi_xmit() the
right layer for the fix?

xfrmi_xmit() and xfrmi_xmit2() don't rewrite the packet headers
themselves. They look up an xfrm dst and call dst_output(). The writes
into the shared head happen later, in net/xfrm/xfrm_output.c, and other
callers can still get there with a cloned skb.

xfrm_skb_check_space() returns early when there is already enough room,
without checking skb_header_cloned():

	if (nhead <= 0) {
		if (ntail <= 0)
			return 0;

xfrm_output_one() then calls xfrm_outer_mode_output(), where helpers
such as xfrm4_transport_output() and xfrm4_tunnel_encap_add() move the
IP header or write an outer header into headroom that another skb may
still be using.

The VTI devices look exposed in the same way:

  net/ipv4/ip_vti.c:  vti_tunnel_xmit() -> vti_xmit()
  net/ipv6/ip6_vti.c: vti6_tnl_xmit() -> vti6_xmit()

Both only call pskb_inet_may_pull() before dst_output(), and that does
not unshare a head that is already linear. A clone from tc mirred with
enough headroom and tailroom can therefore still have its outer header
written over data owned by the other skb. This looks reachable under the
same conditions the commit message gives for xfrmi, including from an
unprivileged user namespace.

ip_mc_output() also clones the skb before NF_INET_POST_ROUTING, so a
packet rerouted into xfrm_output() from there may not be covered by a
per-device fix either.

Could the head be unshared centrally instead, for example by having
xfrm_skb_check_space() call pskb_expand_head() when
skb_header_cloned(skb) is true, even if there is enough room?

If so, what should happen for XFRM_DEV_OFFLOAD_PACKET? xfrm_output_one()
skips xfrm_skb_check_space() for those states and the skb goes on to
local_out(), so that path may need its own check.

If you would rather keep the fix in the individual devices, could
ip_vti and ip6_vti get the same treatment in this series?

[Severity: Medium]
Should this skb_cow_head() run before the IP header is validated, rather than
after?

At this point xfrmi_xmit() has already checked version and ihl and called
xfrm_decode_session(), all while the head may still be shared. The private
copy picks up whatever the head contains now, and it is not checked again.

xfrm4_transport_output() in net/xfrm/xfrm_output.c then re-reads ihl from the
copy:

	int ihl = iph->ihl * 4;
	...
	__skb_pull(skb, ihl);
	memmove(skb_network_header(skb), iph, ihl);

If another holder of the shared head changes the version/ihl byte between the
validation and the copy, can an unchecked ihl reach __skb_pull() and
memmove()? An ihl * 4 larger than a short linear packet would wrap skb->len,
and a nonlinear packet with less linear data than that could hit the BUG() in
__skb_pull().

One in-tree path that looks able to do this is a second clone sent to a VRF
device with a matching IPv4 transport-mode policy:

CPU1                                  CPU2
xfrmi_xmit()
  validates ihl in shared head
                                      vrf_process_v4_outbound()
                                        vrf_ip_local_out()
                                          dst_output()
                                            ...
                                            xfrm4_transport_output()
                                              memmove() over shared head
  skb_cow_head()
    copies the modified header
  xfrmi_xmit2()

With an ESP header_len of 16, that memmove() puts destination address bytes
over the first 4 bytes of the shared IPv4 header. For a 10.x.x.x destination
the ihl nibble becomes 10, or 40 bytes. This comes from reading the code and
has not been reproduced.

The commit message says this matches a45dbf182137, but that commit calls
skb_cow_head() directly after the initial pull and before taking any header
pointer:

	if (!pskb_network_may_pull(skb, sizeof(struct iphdr)) ||
	    skb_cow_head(skb, 0))
		goto err;

Would moving the call to just after pskb_inet_may_pull() in xfrmi_xmit() close
the window?

[Severity: High]
This is a pre-existing issue and was not introduced by this patch, but can the
same write into a shared head still happen through the other devices that feed
the xfrm output path?

These paths appear to pass a possibly cloned skb to dst_output() without
unsharing its head:

  net/ipv4/ip_vti.c:  vti_tunnel_xmit() -> vti_xmit()
  net/ipv6/ip6_vti.c: vti6_tnl_xmit() -> vti6_xmit()
  drivers/net/vrf.c:  vrf_process_v4_outbound() -> vrf_ip_local_out()
  drivers/net/vrf.c:  vrf_process_v6_outbound() -> vrf_ip6_local_out()

They only call pskb_inet_may_pull() or pskb_may_pull(), which do not unshare a
head that is already linear.

xfrm_skb_check_space() in net/xfrm/xfrm_output.c then returns success when
there is enough room, without looking at whether the head is shared:

	if (nhead <= 0) {
		if (ntail <= 0)
			return 0;

After that the mode handlers write the headers, before x->type->output() runs,
so a later skb_cow_data() in ESP or AH would be too late.

This would trigger when a clone, for example from a tc mirred mirror action,
is sent to a VTI device, or to a VRF device whose route lookup matches an xfrm
policy, while another reference to the same head is live.

In the VRF case with a transport-mode SA, xfrm4_transport_output() moves the
IP header back by props.header_len. For ESP with an 8-byte IV that is 16
bytes, so a 20-byte header overwrites the other skb's Ethernet header and the
first 4 bytes of its IPv4 header, including version/ihl.

In the VTI case with an IPv4 IPComp tunnel, xfrm4_tunnel_encap_add() writes
the outer header over the other skb's Ethernet header. Below the compression
threshold, ipcomp_output() returns without ever copying the head.

This is also from code reading, with no crash reproduced on these devices.

Could these transmit paths get the same skb_cow_head(skb, 0) call, or could
header-cloned skbs be unshared centrally in the xfrm output path?

>  	ret = xfrmi_xmit2(skb, dev, &fl);
>  	if (ret < 0)
>  		goto tx_err;

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261224104519.868666-1-malhyuk97%40gmail.com
