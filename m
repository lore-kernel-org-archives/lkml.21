Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.42.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798773614;
	b=hTnYOah8MCBaGtAnhTF+W0AyjAMixaK2/CYJj48+dKk8LDuABgpRZU0kHXsz4PG9VOjl
	 m9u1cgWP224nljVCzfJ81KiEdHrtRX49Ye7+ux2iVzJjJiBCsQadmVREOW7KjZLj8PsH7
	 628SYLhEVQ7+V0CrPvErQEqjrOhwhfXVR/4rL8/FSWFukkRGSbZUD5mPiXy6LrRXYYLvO
	 MSx8GzRlcnCBC7QoHxhQly2X5djp21VE2UL6ADR6+ET8YT9x+C7snwJlb60XuFDbLe/0x
	 EtdOI+l5lWG2rNRVXuXVTFRmSmNtl9jugsY06BfBC3dcJ1s3L5O9JHNF0NTHdudaW7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798773614;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=SvmUNu9LQjKPprQO/depGp840pPEwOonpOy3mOjN5cs=;
	b=W0W4wY+lKz6SrO8kon1ffH08FKe5eF1MqXxmCMyd74o4HSn8T4GcjgB86q5MPmVwxCkx
	 ZeYMCwcd2kir8JminMGVq3ITEoTCgrciDtcE9Nv2TBF3toUB0F9Kk+TrXg13wtp1oxEAo
	 Od/p0//CSJ+BdevGP6MdkwJ9ezkS68+NtYKx7Zg+XiwpREv3YmXkuj/tBBUbYhMi0td6Y
	 ScxtIs9GZxWS7Lp3c2uzIJGl93ZIAYmbHbv9I2H8EUN4oO9EKQgEuozRtXWWLz5Qsu/VG
	 BnaMTCuwwyPghyT75Yz9zavCniaA0Zf+9vlWOlqRTSJ2uSVLuOFoe0juPCxg+n9U0wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=free.fr;
	spf=pass smtp.mailfrom=free.fr;
	dkim=pass header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=XO1XeDZ2;
	arc=none smtp.remote-ip=212.27.42.6
Received: from smtp6-g21.free.fr (smtp6-g21.free.fr [212.27.42.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DF10606A31F;
	Fri,  1 Jan 2027 03:20:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DF10606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=XO1XeDZ2
Received: from L30177.local (unknown [IPv6:2a01:e0a:98a:56a0:7cd9:ee8b:a6d0:55c2])
	(Authenticated sender: vjardin@free.fr)
	by smtp6-g21.free.fr (Postfix) with ESMTPSA id 579BC78034D;
	Fri,  1 Jan 2027 04:19:50 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=free.fr;
	s=smtp-20201208; t=1798773605;
	bh=ijgyaW2Qe2qBEGuL8c1kHrHeGKRFtvRpJfmIbTuHmgg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=XO1XeDZ2IW6qBEMWK9yPpSg5L9Ijj0abpR8FH+aDbHjd+SKLwlYxYBHE0DlL4kJTH
	 UrFgLcTsMbeL2V1b5HH1r/kZjEkwhEA9NIRhLHqQTuN2XzsSgB0oV9UsAFK1Kc12Xu
	 Sx4tlpr1x46RQTFxMzg0y3PAh303BUp7HMqC7ddpS+MJxaWp6EosDYXkdjmadDeyLm
	 cWKoLuOteFETgRAZSvcXJHMtyeYXrIIa56DcjYchtgZJn0XBYXG4sgUNEW3DimbHDG
	 fvbvY82o6sXLBBVxzHJ/dupCDoc8UN3lZjjhDZkzOMcMFHhnd2QvQwyvB3Zvv3EqjQ
	 nEf6DczDhySvg==
Date: Fri, 1 Jan 2027 04:19:48 +0100
From: Vincent Jardin <vjardin@free.fr>
To: Andrea Mayer <andrea.mayer@uniroma2.it>
Cc: Stefano Salsano <stefano.salsano@uniroma2.it>,
	Justin Iurman <justin.iurman@6wind.com>,
	Nicolas Dichtel <nicolas.dichtel@6wind.com>,
	Paolo Lungaroni <paolo.lungaroni@uniroma2.it>,
	Ahmed Abdelsalam <ahabdels@cisco.com>,
	Ferenc Fejes <ferenc.fejes@ericsson.com>,
	David Ahern <dsahern@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH net-next 0/3] seg6: SRv6 L2 VPN with End.DT2U and
 srl2 device
Message-ID: <azcbVN53k46B_Cp0@L30177.local>
References: <20260322000557.12559-1-andrea.mayer@uniroma2.it>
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
In-Reply-To: <20260322000557.12559-1-andrea.mayer@uniroma2.it>

On Sun, Mar 22, 2026 at 01:05:54AM +0100, Andrea Mayer wrote:
> Comments are very welcome, especially on:
> - the introduction of srl2 as an internal SRv6 L2 endpoint
> - the choice of constraining End.DT2U targets to bridge ports
>   and srl2 devices
> - the netlink/uAPI exposure
> - the selftest coverage and topology

Hi Andrea, Stefano, Justin, Nicolas,

I am a maintainer of FRRouting, where 2 pull requests are ongoing
for EVPN over SRv6 [1][2]. I'd like to make sure that the FRR and
kernel approaches are properly aligned.

1/ hop limit: srl2_xmit() calls seg6_do_srh_encap(), which copies the
   hop limit of an untagged inner IPv6 packet into the outer header.
   MLD and OSPFv3 packets have a hop limit of 1, so the first router
   between the two PEs would drop them. The selftest cannot show it,
   because rt-1 and rt-2 are directly connected.
   Should the outer hop limit come from ip6_dst_hoplimit(), as
   it does for other frames, and as VXLAN does by default ?

2/ scale: a device has one segment list, so a PE needs one device per
   remote PE in each EVPN instance (EVI). For example, with 50 PEs and
   100 EVIs, each PE needs 49 x 100 = 4,900 devices. They do not fit in
   a single VLAN-aware bridge, which has at most 1,023 ports
   (BR_MAX_PORTS-1). Do you plan the encapsulation per MAC ?

3/ nexthop id: Nicolas suggested FDB entries that point to a nexthop
   id. VXLAN does this with nexthop groups, and FRR uses it for EVPN
   multihoming, where one MAC is behind several PEs. But today the
   kernel refuses an encapsulation on a nexthop with the "fdb" flag.
   Could it be allowed for seg6 ?

4/ flooding: could one device per EVI flood to a list of SIDs, as VXLAN
   does with its all zero FDB entries ? With one device per remote PE,
   the bridge sends a frame flooded by one PE to the other PEs again,
   unless all these ports are isolated.

5/ End.DT2M: per RFC 9252, a PE advertises an End.DT2U SID for unicast
   and an End.DT2M SID for flooded traffic. With one segment list per
   device, this makes two devices per remote PE in each EVI. Do you
   plan End.DT2M, with its Arg.FE2 argument for the split horizon of
   EVPN multihoming ?

6/ tests: could you validate the scalability with iproute2, so that FRR
   can properly use this API ?

Best regards,
  Vincent

[1] https://github.com/FRRouting/frr/pull/22570
[2] https://github.com/FRRouting/frr/pull/24894
