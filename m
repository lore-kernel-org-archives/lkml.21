Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.80.4.32
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796754503;
	b=IrhnketJ0NEYLFPCNTS0IULzFi8bcz1gHUMF7HG89KvFPs+ZjLmbNUEZqDl0xKlSCOBd
	 V+UJuiE9xrAts4vL8usYJO2TRTAl2VjirXb3kQePS9qfSMGAhLcT9He2tdOomYAbS66aC
	 bcM+WlnAB4GraZ61v6t1DkvAqTsM4h4Pi6J1jc6wKAEbRUlHPFYJSR7oNokU5GGtFvmUN
	 Jb6AlDd3g4opsxz56iOGueoIJ1Ujqqt9MyGPlP1KOvfmRH/X1EVL62uWB78KTrTRv+sEm
	 L21TqRHC4Bqan95ZVPSdXFnnZmgD3pJHKaYp7fiaesmcsjIq9pakclJzpsjk046/kxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796754503;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:Date:
	 From:To:Cc:Subject:Message-Id:In-Reply-To:References:X-Mailer:
	 Mime-Version:Content-Type:Content-Transfer-Encoding:X-Virus-Scanned:
	 X-Virus-Status;
	bh=5V+94njK5OlaoNpQfOvrt2m85kXcyCZRaIjvhdsxpgg=;
	b=0v8HaJMgF6u/FMvpnRVTWumaaneTM/KUCnfaZHoDCJ+wv4CxhMDqwVgHiAwU2ZN3ja1c
	 KblxVLP1WemAxVH4y7dmRG7MQ7AcC5qeiCYlJwGtMj3Y//VqztCzZQ66C3g4aTdEgYL5g
	 z6SHuFufJOzAxOg4iufiKS176HmUIdNdmm6nx5EtP3EkGrYieGJCf/bD9CqKEhV/JRcx6
	 SNne8NtuwCvkoDyothrBNvXtqCKbqKE7Ob38krsWdEcsXb4U02Tqar4t7S+f+WRzKZpvW
	 M4dYNcJTEBVPNXPyexPWNMeLnqISFqGLCAeTBb10ZJp3NH/BH0kE1x1CXfAM4Q1qOkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uniroma2.it;
	spf=pass smtp.mailfrom=uniroma2.it;
	dkim=pass header.d=uniroma2.it header.i=@uniroma2.it header.a=ed25519-sha256 header.s=ed201904 header.b=TcpWHkKi;
	dkim=pass header.d=uniroma2.it header.i=@uniroma2.it header.a=rsa-sha256 header.s=rsa201904 header.b="CTq/ZQAN";
	arc=none smtp.remote-ip=160.80.4.32
Received: from smtp.uniroma2.it (smtp-2015.uniroma2.it [160.80.4.32])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 844ED606A32D;
	Tue,  8 Dec 2026 18:28:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 844ED606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uniroma2.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uniroma2.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=uniroma2.it header.i=@uniroma2.it header.a=ed25519-sha256 header.s=ed201904 header.b=TcpWHkKi;
	dkim=pass (2048-bit key, unprotected) header.d=uniroma2.it header.i=@uniroma2.it header.a=rsa-sha256 header.s=rsa201904 header.b=CTq/ZQAN
Received: from smtpauth-2019-1.uniroma2.it (smtpauth.uniroma2.it [160.80.5.46])
	by smtp-2015.uniroma2.it (8.14.4/8.14.4/Debian-8) with ESMTP id 6B8IRQv2024913;
	Tue, 8 Dec 2026 19:27:31 +0100
Received: from lubuntu-18.04 (unknown [160.80.103.126])
	by smtpauth-2019-1.uniroma2.it (Postfix) with ESMTPSA id 0A16A1202CA;
	Tue,  8 Dec 2026 19:27:23 +0100 (CET)
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=uniroma2.it;
	s=ed201904; t=1796754443; h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=5V+94njK5OlaoNpQfOvrt2m85kXcyCZRaIjvhdsxpgg=;
	b=TcpWHkKiir6/bIM0XxUlg5E7t+y4aL/4Qb8nx9gjcu1cQIGZ4DNAKiAzJl+WFIQU8HIwxB
	xF20yygP3b0W+JCQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=uniroma2.it; s=rsa201904;
	t=1796754443; h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=5V+94njK5OlaoNpQfOvrt2m85kXcyCZRaIjvhdsxpgg=;
	b=CTq/ZQANITLNcu+1r9hKZiUDmNaDMIZ8mFmW+cObJz5Icz6O0OnXiIAnawBcnHg5TqtzZb
	89vlVhqKUJh6MRRBICobiNSzXT0YaKJRfYKnBJLxdmX11ZC8WH672/IlT8XgBvp/uGcPyE
	icJ/5wb+F8yaD/JrKmyTU5VyIwskubT6t2DHITvsy1hgnvsgbPd2itYgJJmJNNUQ1b4Upz
	b5OLUA7sdRv3iQhahjZFU+xvWgIeYsXVOkvVTOndLNp6rhGPmn/VeMwn+pQa+LCukPGmzC
	XXldJ3b9c3AMTabYyYwuWHUkn0z2OUYB8L71z1zmIwrkHlSkH9RCWqNYIslQtQ==
Date: Tue, 8 Dec 2026 19:27:22 +0100
From: Andrea Mayer <andrea.mayer@uniroma2.it>
To: Ralf Lici <ralf@mandelbit.com>
Cc: netdev@vger.kernel.org, David Ahern <dsahern@kernel.org>,
        Ido Schimmel
 <idosch@nvidia.com>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet
 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni
 <pabeni@redhat.com>,
        Willem de Bruijn <willemb@google.com>,
        Simon Horman
 <horms@kernel.org>, linux-kernel@vger.kernel.org,
        David Ahern
 <dahern@nvidia.com>,
        Antonio Quartulli <antonio@mandelbit.com>,
        Stefano
 Salsano <stefano.salsano@uniroma2.it>,
        Andrea Mayer
 <andrea@common-net.org>,
        Andrea Mayer <andrea.mayer@uniroma2.it>
Subject: Re: [PATCH net-next 2/2] ipv6: keep a superseded pcpu dst working
 until its holders notice
Message-Id: <20261208192722.f316f07c1d74f17f9424d7d8@uniroma2.it>
In-Reply-To: <f595ecd06c4bb9dedaedaa5205b05bd46702d837.1796382820.git.ralf@mandelbit.com>
References: <cover.1796382820.git.ralf@mandelbit.com>
 <f595ecd06c4bb9dedaedaa5205b05bd46702d837.1796382820.git.ralf@mandelbit.com>
X-Mailer: Sylpheed 3.5.1 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Virus-Scanned: clamav-milter 0.100.0 at smtp-2015
X-Virus-Status: Clean

On Fri,  4 Dec 2026 12:29:28 +0100, Ralf Lici wrote:
> From: David Ahern <dahern@nvidia.com>
>
> When rt6_get_pcpu_route() finds that a pcpu dst of a route using a
> nexthop object has been invalidated, it takes the dst out of its slot
> and calls dst_dev_put() on it. That points the dst at the blackhole
> device and makes its output a discard, although the dst may still be
> held: by a socket, a tunnel dst_cache, an xfrm bundle, or an skb that
> has not reached dst_output() yet (a queued or NFQUEUE reinjected
> packet, async crypto). Those packets are dropped, where the holder
> would have noticed that the dst is stale at its next check and looked
> the route up again.
>
> The dst does have to be detached from its device when the device is
> unregistered: it is no longer reachable from the FIB, and a holder
> such as an idle socket can keep it indefinitely, which would hold the
> device. Put it on the uncached list instead. It keeps working until its
> holders let go, and rt6_uncached_list_flush_dev() detaches it on
> unregister like any other uncached dst.
>
> Drop the slot's reference after a grace period too. A lookup with
> RT6_LOOKUP_F_DST_NOREF may have taken the dst from the slot without a
> reference, and when the only other reference is the child reference of
> an xfrm bundle, dst_destroy releases it with dst_release_immediate and
> frees the dst under that lookup.
>
> A later change to dst validation replaces the per-CPU dsts of all
> routes the same way.
>
> Reported-by: Ralf Lici <ralf@mandelbit.com>
> Closes: https://lore.kernel.org/netdev/20261124204623.45969-1-ralf@mandelbit.com/
> Signed-off-by: David Ahern <dahern@nvidia.com>
> Link: https://lore.kernel.org/netdev/20261201174021.7211-3-dsahern@kernel.org/
> [ralf: drop the slot's reference after a grace period, drop the comment
>  and the Fixes tag]
> Signed-off-by: Ralf Lici <ralf@mandelbit.com>
> ---
>  net/ipv6/route.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/net/ipv6/route.c b/net/ipv6/route.c
> index 39bcfa1ce01b..df4d670bcfa6 100644
> --- a/net/ipv6/route.c
> +++ b/net/ipv6/route.c
> @@ -1499,8 +1499,8 @@ static struct rt6_info *rt6_get_pcpu_route(const struct fib6_result *res)
>  		/* Paired with READ_ONCE() in __fib6_drop_pcpu_from() */
>  		prev = xchg(p, NULL);
>  		if (prev) {
> -			dst_dev_put(&prev->dst);
> -			dst_release(&prev->dst);
> +			rt6_uncached_list_add(prev);
> +			rt6_dst_release_deferred(prev);
>  		}
>  
>  		pcpu_rt = NULL;

Hi Ralf,

The superseded dst keeps its sernum and DST_OBSOLETE_FORCE_CHK. When its
device goes down or is unregistered, rt6_uncached_list_flush_dev()
points it at blackhole_netdev, whose netns is init_net. ip6_dst_check()
then compares that sernum with the fib6_sernum of init_net. When the two
are equal it returns the dst as still valid, and a dst_cache that holds
the dst keeps using it. The Sashiko review of this patch asks about this
too.

I reproduced it with two netns other than init_net, linked by two veth
pairs:

	sender                           receiver
	  s0  fc00:1::1 ------------- fc00:1::2  r0
	  s1  fc00:2::1 ------------- fc00:2::2  r1
	  dummy0

In sender a seg6 encap route keeps the dst of its first SID in its
dst_cache:

	# a nexthop object through s0
	ip -n sender nexthop add id 1 via fc00:1::2 dev s0

	# the route to the SID goes through this nexthop, and its pcpu dst
	# gets a sernum
	ip -n sender -6 route add fc00:5::/64 nhid 1 metric 100

	# the fallback through s1, taken when s0 is down
	ip -n sender -6 route add fc00:5::/64 via fc00:2::2 dev s1 \
		metric 200

	# seg6 encapsulates the packets to fc00:4::1 towards the SID
	# fc00:5::1, and keeps the dst of that lookup in its dst_cache
	ip -n sender -6 route add fc00:4::1/128 encap seg6 mode encap \
		segs fc00:5::1 dev dummy0

In the test, before step 1, the fib6_sernum of init_net was raised on
purpose to the one of sender, by adding routes to init_net. Then, with
the pings pinned to one CPU:

	1. a ping from sender to fc00:4::1, which puts the dst in the
	   dst_cache;
	2. a route added in sender, which makes the dst stale;
	3. a ping from sender to fc00:5::2, which also uses the route
	   through nhid 1. Its lookup finds the dst stale and moves it to
	   the uncached list, and the dst_cache of the seg6 route still
	   holds it;
	4. s0 down.

After step 4 none of the packets from sender to fc00:4::1 reaches the
fallback route via s1. Routes added in sender do not change this. A
route added in init_net does, as it changes the fib6_sernum the dst is
compared with. Without the series, all of them take the fallback route.

As far as I can see, one possible way, also listed in the Sashiko
review, could be to mark the superseded dst DST_OBSOLETE_DEAD when it is
moved to the uncached list. rt6_is_valid() would then reject it, as it
requires DST_OBSOLETE_FORCE_CHK since 86b669b1d3f0 ("ipv6: reject
released nexthop object routes in ip6_dst_check()"). I tried it with
this test, and the packets then take the fallback again.

Ciao,
Andrea
