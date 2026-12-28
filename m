Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798466056;
	b=JsA8iY7A/OAYZB626ljQsFaP1X5bZpRqtZLmYsUIidQRPz6w7umo3qvPb/CeUzVJYP4t
	 c22sL79PLZCrNAV1SZ1xNgru1FLvoKwX+KW7aS/4T7kPrYaC7u+7nU3+FNhZ/rToUNFVE
	 1/4hXqyOphUTi6nQKvjjEd06S7E2VE4L6V3h567yzPx5L62KPMleWnE4ProbQF98wq+c9
	 1gmZIWjN13t7KPW8UjiV/MMkm82r0eX/OCKKKyqyXNM/NiWp/kAmAY2Ipy/oteeaYpXUJ
	 QmGCy4gbW2bSsyD7PoP9aVik1QnMOsvRW2gF/5VzTLC7YNITlUnVGAYVBJgX7Ksfifw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798466056;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2kN/pcyEeM3da62ng5J+9qpC+7tqd9mtFmCAwZyMwsI=;
	b=aO/nE3fDKkilkUo0siUhIAzwWDQCR68E+fgM++qQUybOdVqnjkwwen6PXqy/Xkw0Heiu
	 QWqDFW3x+iIEMVDTOCydKa96irolYylt7VcolOk1Kkp9PWhuKasrJd0JwWEfJMmYLZ5Bi
	 XZqiqdHTApyxOI+ORCVOest2T9wAW6hgbinVDL3SjuSATqZrzmiOPnjIhzSMqYN74Pskr
	 RV5r+thMFrkeQ5uAq3Zk+dGe4JlY0pgrayQJ1OE9GDX1/CUzlXJWIa1LfJWp7kBxLQjkG
	 6wNDPRtge1Az4HD41lFSJqfZhRe9MDvnG4hwhmgOHLfHxdZkgjq5wXcp189/02nx+Jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="fjaJwrS/";
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FE24606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 13:54:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FE24606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=fjaJwrS/
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c55e785b41fso830626366b.2
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 05:54:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798466054; x=1799070854; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2kN/pcyEeM3da62ng5J+9qpC+7tqd9mtFmCAwZyMwsI=;
        b=fjaJwrS/zSHEI7w67W9gJs9Pgi8CoH9LdIr22TeNZNaz0vpxzS5YyaKKhcESUh86aA
         MLDbcglmUPfgMUI/wITp7u1vaXi7J4hpyekJfodHi9+XPUfPXTDsBobw1CZONPvQ3nLM
         LEASXjYsP8aychAYazZ289iXZ1zPeJpQms0Ov6PelnvMP4P5nvvc+jbs3aBAHwAHObK9
         M6GJcor++7GrsnJ8TCVZIHH+C9g2CMY0v6P7efAM+CSpO+G5HljuDxigxU+jwrmVINTC
         zdY0xe5nniQOaJsN7Vcn6Ayr/s7KvXGMdcVNxKZFWFVqHof3w4m1dsBdyjGkO7HG6ubr
         rTJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798466054; x=1799070854;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2kN/pcyEeM3da62ng5J+9qpC+7tqd9mtFmCAwZyMwsI=;
        b=kD8LgC8tBIBtk6X1OaR6Ihan95jfLSacQ8kDN0KVmNwH+/DFZbR5Q3Kyqes96G6od1
         Bqr4QswLUrvfFi12lu2w1rgKfDWOvFtn9986Wt0e943XHecV9LKVPaNeQHSkuY1kPI0B
         nfKi6GSysuQffgpWSaGpp8iNVKpVSNd4TAy+0t4cZ5t5mCVXPPmuorJA33fjsJzGW+bD
         ybwzNGHVjKEth0vSpjkLcMkjAmpKHGOV0kJnCAxX19LTA+J6N3BdLHUFZLasft5GpnhP
         gkGQN13ItIRhyG7y4nVlgkG4eKGtDkywRA5gEbYIsJ50vf85Xfdg7dJy6cbJCH0yFC3t
         01DA==
X-Forwarded-Encrypted: i=1; AL+hErE/KmJvJwWUN82dFbrVDD2Mnd9GAKiKeEeOtOrXr2DMw9Ni7mPZualeZ5Q1/X/8mVg4tKzzHc3strMIZ+c=@vger.kernel.org
X-Gm-Message-State: AB4q+uFEAXPA7ieGKwJPF49S202nKbgLVRukI6i2fy6++GcCZZ1X8sPt
	/aVd3oqgQ3f7PKhLMsm/HhOE9UgpbaTaL7wmhwfOLxXboonDq4/IeT3KYDHgMw8LCNIp878KXc5
	AayMe6Bth
X-Gm-Gg: AZFdTZcIgqyPT3YwXhJ0vUINcfggO5ZEA3iVClgcTV3oZT2D9P6kNEIoTNKSe405BKL
	Zq6r2KvxVE5vYODXsySTabN2Y/x2W0UY9r5pcFJ4z7bdlr9Dusbc38XtPWEO0UULlp9bzX+0IKZ
	BiPUyyyuv+ZjwEadHGgzwxzVZ4TNBdOLbo0KUV86fgeSluDg/mVXS1EiUKAkrwPbFCcjM7wFY+6
	s9HAoZvKmyjELct6NOn9JAxmjRKD3zh4rNxOvFAZ9psff6c753QAP9W8JO5daXCJIWGACCak1xX
	3/4gU+f5xAVMfi7GjBrVk7Ul457qDT03iZeD+xBUHUWcy0Ye/tquVlBdZLhIhIX0BkZ7of1Cl8B
	PyGbZfjkDwsmS7Au1hfTTvBJeMqQlRcjivp6uEWJ5w7fwJtZJUx4xgG7yoWJzp/LMgazWL87JJ6
	rY2VXO9cCx7jfK32+Vxx3Hk9Rht+bLRlXUxqAAOd6NJq/c2XaLxsAm9H3U6/Fvmdg/RmiFnZeuP
	OgL0zDIOjD1TevAZAzHI2kyMYfgo45VTPspEi020vB9Qj9oYYoFp6vXOvUmhStiB1tDS/gsTlht
	DoKAM5eQ7mWrbsLBNvzkX5/zjpMHXdCX/2lLh4756NdOjohRvNDN411qsHZMz9lEeJrfL8P+6UN
	RlA5rH5k+/rgUuf9hx9QigRJKcECsJheh717AfDSPaxk8JtTsDHXEXzJtCsR559GiHo6Hl/Pq6R
	kBdt0geUGO16q2ULE6GkHU+UoLepvXz8f3+jFb93tBL/VVZGQ/Rzezgf7iQh/5IwCmMO4aTEMMu
	Dq7P3EI3xGot7vwn15KS2DIJI+/b4fWPdd+Z1BtunN3DbHknFjoeH+ri4qHx2D/v1hmNHCNeB0i
	rkwFGJliAtGCIcUWmfxV3ejHYhah8hxoCMFifhacH8GkrpWF9IegNg//ImhU24Y=
X-Received: by 2002:a17:906:99c2:b0:c59:c1ed:e4e5 with SMTP id a640c23a62f3a-c59ea82506amr1078862866b.38.1798466053766;
        Mon, 28 Dec 2026 05:54:13 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513ab7.dip0.t-ipconnect.de. [217.81.58.183])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a43f789sm781973766b.12.2026.12.28.05.54.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:54:12 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	willemb@google.com,
	willemdebruijn.kernel@gmail.com,
	dsahern@kernel.org,
	idosch@nvidia.com,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	steffen.klassert@secunet.com,
	nbd@nbd.name,
	kuniyu@google.com,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v2 0/2] net: gso: TTL of fraglist segments
Date: Mon, 28 Dec 2026 14:54:08 +0100
Message-ID: <cover.1798465950.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Forwarding decrements the TTL or hop limit only in the first header of a
fraglist GRO packet, and the other segments leave with the one they
arrived with. Patch 1 copies the changed fields to every segment when
the packet is segmented. Patch 2 adds a forwarding selftest for it.

Eric Dumazet asked about this in his review of the ipmr GSO patch [1].
On an IPQ8074 router running OpenWrt (kernel 7.3) with rx-gro-list on
its LAN port, 37 to 78 of 4000 datagrams per run left with the sender's
TTL; with patch 1 none did (IPv4 and IPv6, 3 runs each).

In QEMU, with veth and net at 38541e187605, 3900 of 4000 UDP datagrams
and about 13100 of 14000 TCP segments kept the sender's TTL, over IPv4
and IPv6, and the UDP ones also through a multicast route. With patch 1
none did (3 runs each).

I used Claude (Anthropic) to help write these patches.

[1] https://lore.kernel.org/netdev/CAL4Wiiq+z9rcCXUWyscc1=EJPaDwvHBNbXRbFunSurVy2wiuew@mail.gmail.com/

v2:
 - patch 1: read the fraglist flag where it is declared, so that the
   patch applies next to the pending "net: keep the TCP fixed-ID flags
   on the header they describe" (NIPA)
 - patch 2: skip the test when the hardware forwards the packets, drop
   the TCP cases, which plain TCP GRO passed as well, and fix the other
   findings of the Sashiko review and of shellcheck
v1: https://lore.kernel.org/netdev/cover.1797599766.git.julius@bairaktaris.de/

Julius Bairaktaris (2):
  net: gso: give every fraglist segment the TTL of the forwarded packet
  selftests: forwarding: add a fraglist GRO forwarding test

 net/ipv4/af_inet.c                            |  14 ++
 net/ipv6/ip6_offload.c                        |  13 +
 .../testing/selftests/net/forwarding/Makefile |   1 +
 .../net/forwarding/router_fraglist_gro.sh     | 226 ++++++++++++++++++
 4 files changed, 254 insertions(+)
 create mode 100755 tools/testing/selftests/net/forwarding/router_fraglist_gro.sh


base-commit: 38541e1876059ae879107224d2e9e86d11bb7504
-- 
2.53.0

