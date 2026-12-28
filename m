Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798431917;
	b=i7NqKXKZZH0HiJP+yZmDUgQ2JvpszubTAQ+m/utS33+xTm08ulBQC13saCvpSw0jyFsc
	 6encDwo3dzm5cp+JUxoUz+IEJMve2Lhu1KgtD3Wz+6uvo8ufh2OqC3MDz7pTHI8Z0X4CA
	 oW+eWqkjgg3FU9qgF9vO25akbx8hZNd5XjGppJvOCF2vW37sTXv4gdQ586g2R7jZJ8wCR
	 jr2GZO1/VI7wXJTajHYfuMVdcJaVayR5kCFw3pE4VjcLGzJxPlVD7ntISQMDa9quvc3Sr
	 U9x4vFAI1MQmh9sVwHU3RTEiP1s13KfDtDTz+xXpmnSKGODRK7/q3lsE5mePvXsR+Ag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798431917;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Content-Type;
	bh=ooFJnV+q4FoyoCQwv7R7+fAJmcGJrUImrVxRtCS++cA=;
	b=qJLEXF5FDJAWrlzdIJ/0AvFSPR4FzUjhtSrQ89An+rSv30LN7B6hdFHXUEgO9Zm+zrJD
	 6ICj+HbJS191yODuyVhyMdLasfw+ljx01lItCE8fwSFe4IJUo5vEUja2RNND36eIWWZPn
	 povmP0jJxVEB3ioBP23sU47dhVqaE5EM1Be6b8BnwIKJWXDgR9JHSd2OBUJfm2lF2V7XS
	 +pXTFxdtTg9seSGn/eXVUYirvFIVG4I/F6ShQ+6+Ctr2ZgP5UmUkgpzPFIeFn0RAzMN7p
	 4onMXV6gbqXfXJkJXId33v8Rkysyoa82gIUTIYwc1VzGVWpHn197zqSXZG2okrYdlFg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DS1BMFxH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD22D606A683
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 04:25:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD22D606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DS1BMFxH
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-68226988f6cso2713980d50.2
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 20:25:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798431916; cv=none;
        d=google.com; s=arc-20260327;
        b=LKqioO8hbwvpneuaNNeLxEx/Or8yFW12UwMC0r3tbqJ80LEvWlFg5QXa+qdozi7lKL
         9HWHpjvpgDp+bmBszAm6rVbpK+QpqCo9xXg97ufQ3O1e9jetlltzEJc6seLQr7W0Mpmm
         RIofNzNFi9B/ZNYRP6cQVAIkAi2huZr960nLg7PwjFc3x50OiJ34Tujyt7/NexT29dP9
         9HXSFrgZLQopxgurkFgUw9UgqymC/RYkKbbwxSdPXWpYdrKaVTLP5ObAupSA2hj9WQjD
         7S66tCySQRF/Sr4FHy9CATaNKdd2SSDW3dAokvdr102yI2uvmCOcOWT6SYsGMUcPamlz
         chiA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:references:in-reply-to
         :dkim-signature;
        bh=ooFJnV+q4FoyoCQwv7R7+fAJmcGJrUImrVxRtCS++cA=;
        fh=CBEsmv6h0YKvrpT+T4Yw+2EMG1f90X3EQoBa94LTGAY=;
        b=mv127NQMmsTrd6wkcgSx5IY1KRN7RCKc3Ng456k8QnVA8sAXtFJlqYI9PS1a+twLcG
         sLbOZHodsaynLCod7J8hdoQq4s7ApXwyfpeD4q+Z59Ts/is1N4fGOqlCWWK1OCQISgmo
         X/0fEV/zsOzRj+Qg1k2bOw14BpqBzeDbQiXCqDMYMCO9AK/R9edNGpWMDvRQZLzSUFg4
         KGvghUEm9aQCDV7803EyA8O6luNJT+iZdb1rzmov5I5AYKvkjfE6Gjjldoo8Z5ZWXxaJ
         Jrl4bvgCeVQMBE/GsV9BUAdnWv68H/OOvlT+XjdRidiBZxv4nnacNSG3EuGBzcoIX174
         Gn4Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798431916; x=1799036716; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ooFJnV+q4FoyoCQwv7R7+fAJmcGJrUImrVxRtCS++cA=;
        b=DS1BMFxHOtqJZ4l8Mh1TyhQ+3A+dSPRKS9dvfVOPdmHUkHkfGpte+c1CufZ2PeYuXp
         1GNDtC2ZDuQNdmMxjZq5cBUGcMI5c8/+H92VHR9ctIZkfwV5qCpJUh/HWHGLDEfIU08T
         1uuVQgWjLs4+wE46MwwdnsJKY1TnBncI/Bd9DBpL8VV3+L7sV9tT9rKqSrMd+QUEXuIi
         abKYa5yeXB1LjDbIuasTTGQd27DPrmwznHOgVQQTNrebHydrmol4Dvz2BLOvCUa082Yh
         YP1q7ZtdKEXQtMQMyEOunykej45kioBOUpib2XmbNEerX5tt1UZl9bcwiMSGJUg3gOrP
         GkSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798431916; x=1799036716;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ooFJnV+q4FoyoCQwv7R7+fAJmcGJrUImrVxRtCS++cA=;
        b=PAtzFM1X4MQUX2erG5K5uYrnViZzfskz/OUmg+48/cEgx/MCuVVFB/I62/AfE/SG0x
         O/DfRFikbvKb499Do+xWnWVDr2GZu1pCMJs5wvXJQfOp0lOyO462a/PIj8rSlm3/cXXg
         PF8NAmtpp2EJQV6OhuvHM0tcLORfwjc0U5Pa5ffJvMOVTrchAKryD6ec5QlakJVpS2s4
         lj9dgeZ41VvTqiHtxw1WUic5TQXCh7EkzRn+FrnmBeEmy0hcD4b3a+QUjzbmhMQ/PF5t
         UuHfXmqWQzYL0CYInXUwWAvkX07nI+kJU8RABt7QMHMHZZkLDNaBODv0nRYaDEd0pLvf
         NVfw==
X-Forwarded-Encrypted: i=1; AL+hErEdEFjx/s3KBZ3zmk5cQrDeaEv7TMvo3pCd9wQFJp3sdmGq//RS+IyiT7sOdvTBb9h1Z8rXPBm2xTlT4iQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGA64rLiqSGqFjVbJn/HgnE2uCliyfLGd1guQlYC0IpLGJ1/gDM
	UfkkaPqbSXwwxTZyqfBd4f6/hxQ1RUw7XW9gyc04TX4qT86aCyDQoIUCKZc6Tvie2PHCQN6kbkD
	Kn6v7+yeq08BaQI/0EkxH6f5f2qaaGnQ=
X-Gm-Gg: AZFdTZeMKTE/Q7ehoRGcDmn7ESRRDJPjiaf/vJczwHp2aCuV30nVithk8YEFEHqKbDx
	UiKKCIaBU0+frj0ISbg4+GMDJhfr0OZmT0DaDzc6kw2+6S7HWAXe/99oqYuEutrankk6FMWYfKu
	18HB1WLsoA7IC6mBQupJQimuL1lLltf+5TaerUGpcAXsWu/+otDyfUSXsYK7Xrmbw8afEBHvsq/
	gkj4eqzz0uFnyo8wmDDYw8V0lGFK+fYX+TNbhUXAN4F8nfN0SDU4iQFC7mC1Luhi6szq21xgyPT
	74qtPI+HxAGOJL6MJ62zSIwz+DJ7VlHIBpnKEsmkcspvqnkEWnMMftb3XYx3BVdoyZIXKRkBP90
	Z+RqX7DkTDkYqGKs/VqyyDndq9/yXmKZZ7T9yZvUjnPrAo+C83XqVUf/aSLie/VTTKo7YC8R/0r
	craoYFKjCT6VTTNkEKUGXkSfmyIVI9EeyOecmhcb24i0IWI0415j+q4lzJ7FdK05WLBmVItrpey
	fmkltaJUcl2d3jQSPugFvJvQ2xPaepQRemjSb9hRIM=
X-Received: by 2002:a05:690e:a43:b0:682:565d:f584 with SMTP id
 956f58d0204a3-682565dfd5amr1026162d50.95.1798431915534; Sun, 27 Dec 2026
 20:25:15 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 28 Dec 2026 05:25:14 +0100
In-Reply-To: <179828493221.3287.13577670663713795617@kernel.org>
References: <179828446712.377.14245712116673847307.ovpn-tcp-ulp-v1@b4> <179828493221.3287.13577670663713795617@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: bin luo <luob87709@gmail.com>
Date: Mon, 28 Dec 2026 05:25:14 +0100
X-Gm-Features: Aa3M54porLGR-hpOUokpvUStOv9_WETTPYkJUhQ-tbkCQ21fMz7ZUmZnMBVO70U
Message-ID: <CALa7h7G4EGGL-VdRORkyUebHD=jb7Qm_yBCUUNr6d0x-5XXupQ@mail.gmail.com>
Subject: Re: [PATCH net] ovpn: disallow TCP ULP stacking on ovpn sockets
To: netdev-bot+sinfo@kernel.org, Bin Luo <luob87709@gmail.com>, 
	Antonio Quartulli <antonio@openvpn.net>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Neal Cardwell <ncardwell@google.com>, Ralf Lici <ralf@mandelbit.com>, 
	Sabrina Dubroca <sd@queasysnail.net>, Kuniyuki Iwashima <kuniyu@google.com>, Simon Horman <horms@kernel.org>, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

This issue was found through static analysis and manual code review of
ovpn's sk->sk_prot swap/restore lifecycle against TCP ULPs.

It was reproduced at runtime on v7.4-rc4 in a KVM guest over loopback
by attaching an established TCP socket to an ovpn peer, installing kTLS
via setsockopt(SOL_TCP, TCP_ULP, "tls") with TLS_TX/TLS_RX keys,
sending a payload with MSG_MORE to leave an open TLS TX record,
deleting the peer via OVPN_CMD_PEER_DEL (which restores sk->sk_prot to
tcp_prot), and closing the socket.

This bypasses tls_sk_proto_close(), leaks tls_context, and reliably
triggers WARN_ON_ONCE(sk->sk_forward_alloc) in inet_sock_destruct():

  ovpn0: deleting peer with id 1, reason 1
  ------------[ cut here ]------------
  WARNING: net/ipv4/af_inet.c:162 at inet_sock_destruct+0x5d8/0x7e0,
CPU#0: ovpn_tls_qa/95
  Modules linked in: ovpn
  RIP: 0010:inet_sock_destruct+0x5d8/0x7e0
  Call Trace:
   <IRQ>
   __sk_destruct+0x76/0x6d0
   tcp_v4_rcv+0x333b/0x3d00
   ...

With the patch applied, both stacking orders (ovpn->kTLS and
kTLS->ovpn) and concurrent attach vs setsockopt(TCP_ULP) races are
rejected, and closing the socket produces no warnings.

Thanks,
Bin
