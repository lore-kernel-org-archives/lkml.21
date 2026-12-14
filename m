Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214259;
	b=2qni3WIJX5LuEScTj8q4N6UxviRLqdMJH0a84ob0F4XjNkXsHDH0tJwVpgBzWGPvLBEB
	 InerGdNXTd8FtNkih581qYkcbn5ZdltSYsBrsfYlGMCzrs9F4L1JkK+9HaMz7zxsoGYs4
	 dmmfXsRQBuoY/Kv+w8ykYdVQe22ETjuTDnIj5cQHFd9lMOZ4Pf+eq012rjGrRZaqvs5Vo
	 aYheSJTv5zlAZwNzVIq5PK1Odbjh4yEZ70jLMl5TFYAg7hr3wdrHMP+icL3OgnE9qBVwU
	 t6df7BwGubGelOup9hN8U3V7BWocfm7GAuRPWx2nJ0erQj4dACIlk+HBKad1GtibHJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214259;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=thYM9yHLAUHzR+dyHROQbkB35UNwsawbwpriJV6j7uY=;
	b=ULOO4f7mBS9pVJ+zvjN8ZXajXqKDAl8WTkk5/99Bp/PhSyn8ogGtdUnovq8Dbu/A3ahE
	 Y6k9H0tObrKuP/MbPXeQVB0GT22wR9WApyjl+g2+yx1utUFfs7LUHI6lh9pK6E27pBZGF
	 k/Rfw30ZllChsLyaHwNPuUYgEwVTI0qcnJKoIsSalPXCE8ZGANucpE/Hr/WjLa5Th4Jo4
	 VAZdZJ5g4B/FwDA0PgRzdOBZWNXGOkcCe/aEZpub5Zb+XPc7FJ5lxN5KdwVO00oguwIsr
	 sPRzTlyTiYzwQKjZXkPTa/GS6IBfPJsrP1u/xuIEp5NtVpbmKA0P10TTpeKb8OttlKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="T9bz/0q2";
	arc=none smtp.remote-ip=91.218.175.25
Received: from mta0.migadu.com (out-25.mta0.migadu.com [91.218.175.25])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78A00606A330
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 02:10:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78A00606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=T9bz/0q2
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=zBGtPs3WVtc9bPA08DYQxfLpB0hGV/4qspZNY/CO8xU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797214255; v=1; x=1797819055;
 b=T9bz/0q2xLipmH9cFNTs5lFwS1GthYCqwB8upWt7VbtzCK8vym24+6zdnoNjZdrtPM5eru3n
 UwUoTiB3GZKjxhqt4YqgwTBblGxj0SAIuGj0HLBrY1389JcFpeTiru0XbsAy2xTNmnRbflvqLou
 2bVS9+3ScEXx4Idk6Jz0EaIg=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id 1c00182fd41b46ae;
	Mon, 14 Dec 2026 02:10:55 +0000
X-Mizu-Trace-ID: 1c00182fd41b46ae
X-Migadu-Flow: FLOW_OUT
Date: Mon, 14 Dec 2026 10:10:41 +0800
From: Hangbin Liu <hangbin.liu@linux.dev>
To: Eric Hagberg <ehagberg@janestreet.com>
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>,
	Simon Horman <horms@kernel.org>, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org,
	James Hageman <jhageman@janestreet.com>
Subject: Re: [PATCH net 0/2] igmp, mld: do not send empty MODE_IS_INCLUDE
 records
Message-ID: <ax9QIYh1x-wosIYr@fedora>
References: <20261211192103.207547-1-ehagberg@janestreet.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211192103.207547-1-ehagberg@janestreet.com>

On Fri, Dec 11, 2026 at 02:21:01PM -0500, Eric Hagberg wrote:
> Linux can answer a Group-and-Source-Specific Query with a
> MODE_IS_INCLUDE record that has no sources. RFC 3376 section 5.2 and
> RFC 3810 section 6.3 say that no response is sent in that case.
> 
> It happens when a socket drops the queried source while the response
> is pending. The other sources of the group are not marked for the
> response, so add_grec() finds nothing to report, but it still emits the
> record header.
> 
> A querier that follows the RFCs ignores such a record. Some snooping
> switches do not. We found the IGMP case on a network where several
> hosts drop the same source of an SSM group within about a second of
> each other. After the empty record the switch (Arista EOS 4.35.4M)
> stopped forwarding the other sources of the group to the host until
> the next General Query. The MLD code has the same logic. I found that
> by reading it, and it has not been seen on a real network.
> 
> Patch 1 fixes IGMPv3 and patch 2 fixes MLDv2.
> 
> Testing:
> 
>  - Patch 1 on 6.12.117, on hosts behind that switch: 0 of 76 staggered
>    leaves lost traffic on two patched hosts, against 8 of 38 on an
>    unpatched host that ran next to them.
> 
>  - Both patches on 7.3.7 (UML), with a veth pair and a Python script
>    that plays the querier with raw sockets. It sends Q(G, {S2}), drops
>    (S2, G) on the host while the response is pending, and then sends a
>    General Query. Without the patches the host answers the first query
>    with IS_IN(G, {}), for IGMPv3 and for MLDv2. With them it sends
>    nothing, and it answers the General Query with IS_IN(G, {S1}).
> 
> The script needs only python3 and iproute2. I can send it as a selftest
> for net-next if that is useful.
> 
> Disclosure: the patches, the changelogs and the test script were
> written with an AI coding assistant, which also made the 7.3.7 UML
> runs. James Hageman ran the 6.12.117 test on real hardware. I have
> reviewed the code and the changelogs.
> 
> Eric Hagberg (2):
>   ipv4: igmp: do not send empty MODE_IS_INCLUDE records
>   ipv6: mcast: do not send empty MODE_IS_INCLUDE records
> 
>  net/ipv4/igmp.c  | 3 ++-
>  net/ipv6/mcast.c | 3 ++-
>  2 files changed, 4 insertions(+), 2 deletions(-)
> 
> -- 
> 2.43.7
> 

Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
