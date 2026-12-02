Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796214979;
	b=mV+j3wmRBJajk0aWoheco6yI4zmy13nVe8hngsQa0uFTddzZYMTA6h83X4Ld0kOAlevK
	 R+nm7ht1ORCpdFAiX5vMxV3b/FxSC8TKveHUbBC9vApb1S4Y2HaY3VSmimF1BNJFidKkd
	 3eNmNGC2bIUgIqvUllOo3/dvwtpeVk/oHXPm1k2una5J3wgmDa/goD5+pWJlnbptEA7zc
	 QJKxC0vhGjugwgWwoKoLKXQo957oJZ9qcVOSPRSYy2sLg7xCxTFMCX51d8eqyf6vbyyk3
	 /Q3y3LxbbJoD9LR8XL3fshuBGwpwZeY7E04A0GzabyW1VY5k6tcmwZfaDavwcv6d7sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796214979;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1ojoijKTQ/SmFuu4oclOg7BJVv1JPFgS/j/FuFtvPqc=;
	b=lQB36wxtkgozQk6efS1uNsq7OVFMEp8ol2F909jjPQeFboqQkxQaYHVxh51QQZI8FIpa
	 piF3Hg8fjuNnd3Ck4/UA9jpJdToIZ7MMB3yy3yqbt3wSQYLSRU2KVR3LqBcMW4Ump80kj
	 en/9bsLMwYQKiRx7v8+/d1ii0TSiOnVSAzbmMD+zbiygHyk8gtzTjHkOiUuonhTOrjoJn
	 7rfNCERrlucYwlhYR/kxlZCowZqMtUUdEIqCvlau/Y7KPThXwv7bRXuMA7OAOjIGdQ223
	 Lk9e7LtUG0zZDgDxkTRlVUbkYhaWSiWywWZ/6CZ16U7hj5+ICBDkicX+0c3PecoI80Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tPlQk7gi;
	arc=none smtp.remote-ip=209.85.167.46
Received: from mail-lf1-f46.google.com (mail-lf1-f46.google.com [209.85.167.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E53EE606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 12:36:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E53EE606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tPlQk7gi
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c1479a959aso10467497e87.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 04:36:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796214977; x=1796819777; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1ojoijKTQ/SmFuu4oclOg7BJVv1JPFgS/j/FuFtvPqc=;
        b=tPlQk7gi/tvXydRiAY+qf4MJsvYOqoEnYtuPWATSezYGhtE5bPxSquDJYgb44SOCgB
         GgS3Z8cD05YFgETMQQ6DJ6Vv/MQm34hH8XogsMBSNqtut0i4crq4m0x34aLFx9k/t6IM
         Gmdjebk1bfdjCV/FKhOh8m11gVFzwoQHwY4BEuYvXOs+r6OknTixDnK0KBAGJ3ssgAMs
         +JX5eG+apecMQjzwBjhB/jSZrUhT4Pd7Ty2FF2BR3sOzmn0UUIXZFlMcaIP8bwhCG4/C
         ZDHUsmQ/SwcahL2CVerr1DyDZQdsS47NP9IHPxLWYfaaP6YCvpaYo78SV0wDg/B38AR/
         Z5UQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796214977; x=1796819777;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1ojoijKTQ/SmFuu4oclOg7BJVv1JPFgS/j/FuFtvPqc=;
        b=1cmihyx7xqv7SV2uisKxBae9FH4ULPM9OZWGH9rXxGFnEFw50UWyOpqHpH9+zfC/4u
         lFAmXpxWfWX17JbLNjIOm57gAoMf6GODvvJEkm+8wjxpnPIO/BO7qjXC6aemGi/Ihnxb
         ZW78DxzsQhv+geuNC2HYnDT4E8Q7TqDKw0yOSwmxuu9EHqN36DQD+mjmD60HTvCC/UJi
         FueG+a+zo3QYuDV/fBqAexZpXujoxvCgf5HOf9JkKKC6esxEnHPNZMOmXVpdOe3hsBFT
         BPaiezayvcIYjkiw1HVdf/7plV8T6pckLZFWhY2Nj47C2UQS22pFWi4zVPigSDgE6NHF
         Ptsg==
X-Forwarded-Encrypted: i=1; AL+hErHihpAH1vXobKkafIWc4WW41+Ys//pLaASb7EPL8jGf0iG6YvgVRksfKOobv9eFDDClTal8Ko4ZA4YNOGw=@vger.kernel.org
X-Gm-Message-State: APuU4Z94AxlQkIDPteN+gwgXaKPOiPh0dhPyOs4ipcS/m499fVLOxWtN
	Fjn5w+4HAACbVJ/iIYoBvwjYa0DBevNem9N+Rjc/j3yIvUhuGuWi0ACT
X-Gm-Gg: AZFdTZdXnRauisHenYaRVAarNRuGfsC3r5dOYR487EGgLO27ItSHkSzS6Y6uxrawhw0
	mMsBsrueSY4n65MK+XXHdLiknkldx2YD30D9ynJux5EEAwMf3LUcggwCZDRCgMzMYpFLbNRdwux
	MSOxqR5luvGM2AM1/UdJ6OsGul3JaP5ei6g2F+WmBTqzFqtOJhg09dBzpiCf/UMAchNVKHjafJf
	1DjhLVo+r8qYNe5cJtk6BncsUgb9KnPMZ1SWkVW8UiW4pJhVuCTazfM2nlFEeWzSHBkZeiSPvwx
	uzbB7jQB97svA1eAuAYDxdbg22dK7tc3FLH3XhsHYUBI3Get/cax5h4sePhwYqz/aWXVObwMD/M
	97LcLZt3esDauhnroNuTgVTZIsvogNP1TNobla5sknzWinJdwXThPh56UvrMdrAG+BLbBv2LnGC
	XIEQwVrCxSJR4OywHlGu+/TeiUVSpekHKftMp4F3qli5Iw5/Ev6P4/mZohnDVO9dg4GZc/k6pwZ
	tRuLf6LqBq/dObROsFBb1Qy04pTNUjzy/3m9tMAPSDGbxtQp3BqgQQYCkvcZLWC1ElDjmd+CflS
	7fV5GmbIRTIsjU8y0qjx9kBRaUqe5V07wOWYS5lAn4TN280YQB0FVwZt4vc9dce9lbLgxyjnxjP
	rfFzmrDIAxwpCNTI=
X-Received: by 2002:a05:6512:b08:b0:5c1:4cab:2d03 with SMTP id 2adb3069b0e04-5c1bc84a147mr12681833e87.63.1796214976875;
        Wed, 02 Dec 2026 04:36:16 -0800 (PST)
Received: from dau-home-pc.megasoftware.org ([94.28.149.75])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd0171c7sm9529553e87.31.2026.12.02.04.36.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 04:36:14 -0800 (PST)
From: Anton Danilov <littlesmilingcloud@gmail.com>
To: netdev@vger.kernel.org
Cc: Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	Simon Horman <horms@kernel.org>,
	David Ahern <dsahern@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Ido Schimmel <idosch@nvidia.com>,
	Florian Westphal <fw@strlen.de>,
	William Tu <u9012063@gmail.com>,
	Meenakshi Vohra <mvohra@vmware.com>,
	Matthias May <matthias.may@westermo.com>,
	Mazin Al Haddad <mazin@getstate.dev>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next v8 0/5] ip6_gre, erspan: fix inner header handling for VLAN-tagged and short frames
Date: Wed,  2 Dec 2026 15:36:08 +0300
Message-ID: <20261202123613.1708463-1-littlesmilingcloud@gmail.com>
X-Mailer: git-send-email 2.47.3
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

ip6gre can check the length of one header and read another when
transmitting a VLAN-tagged frame. Parsing the frame again after pushing
GRE can also lose the inner protocol. This series extends Eric
Dumazet's original fix and targets net-next because it changes the
ip6_tnl_xmit() interface.

Patches 1 and 2 bound the ERSPAN VLAN and DS-field reads and derive COS
from the mirrored frame. For a VLAN protocol, the IP version nibble is
a heuristic: a non-IP payload such as MPLS can still give nonzero COS.
Patches 3 and 4 classify the payload once, before encapsulation, and
use that result for header inheritance, truncation and PMTU handling.
Patch 5 tests hop limit, traffic class and COS with and without VLAN.
The IPv4 GRE transmit path, tunnel receive paths, ip6gre header_ops
and VXLAN/Geneve remain follow-ups.

In KVM the new selftest passed 24/24 with the series (14/24 on the
base). On both kernels 16 existing selftests passed and the
264-case functional matrix matched the previous results. A separate
iperf3 check passed BIG TCP traffic over gre, gretap, ip6gre and
ip6gretap; the upstream BIG TCP selftest skipped for lack of netperf.
All five intermediate kernels and the final CONFIG_INET=n kernel built.
The earlier KMSAN results are from 5eb53a1fbf80.

I used Claude Code and Codex for development, testing and review and
take responsibility for the submission.

Changes since v7:
 - Rebase onto net-next 3a3cf3118f1f, which enables BIG TCP on GRE
   devices.
 - In patch 4, check for IPv6 before sending ICMPv6 Packet Too Big on
   -EMSGSIZE, as Sashiko suggested. In KVM, oversized ARP frames now
   drop without calling either ICMP handler. IPv4 and IPv6 senders
   still receive the expected MTU errors, with and without an 802.1Q
   tag. Patches 1-3 and 5 are unchanged.

Changes since v6 (introduced in v7):
 - Expand the single patch for net into a five-patch series for
   net-next following the scope discussion [1].
 - Replace skb_vlan_inet_prepare() in the IPv6 GRE transmit path.
   Preserve the network header when skb->protocol already identifies
   the payload, including on VLAN devices with reorder_hdr off.
 - When skb->protocol is a VLAN type on an Ethernet device, read the
   EtherType from the frame and walk the tags. Set the network header
   only if the tags lead to IPv4 or IPv6.
 - Pass the classified protocol to ip6_tnl_xmit() so it can use it
   after the GRE header has been pushed.
 - Put the two ERSPAN header fixes first (patches 1 and 2), use the
   classified protocol in ip6erspan (patch 4), and add a selftest
   for tagged and untagged traffic (patch 5).

[1] https://lore.kernel.org/netdev/20261014005308.1606362-1-littlesmilingcloud@gmail.com/

v7: https://lore.kernel.org/netdev/20261201005941.1536429-1-littlesmilingcloud@gmail.com/
v6: https://lore.kernel.org/netdev/20261008012554.202925-1-littlesmilingcloud@gmail.com/
v5: https://lore.kernel.org/netdev/20261005231414.932997-1-littlesmilingcloud@gmail.com/
v4: https://lore.kernel.org/netdev/20261004145205.226974-1-littlesmilingcloud@gmail.com/
v3: https://lore.kernel.org/netdev/20260119112512.28196-1-fw@strlen.de/
v2: https://lore.kernel.org/netdev/20260106144529.1424886-1-edumazet@google.com/
v1: https://lore.kernel.org/netdev/20260105100330.2258612-1-edumazet@google.com/

Anton Danilov (5):
  erspan: bound the VLAN tag read in erspan_build_header{,_v2}()
  erspan: take the COS from the mirrored frame, not from the tunnel
    family
  ip6_gre: classify the inner packet once on transmit
  ip6_gre: go by the inner protocol behind VLAN tags in ip6erspan
  selftests: net: add a test for ip6gretap and ip6erspan with VLAN tags

 include/net/erspan.h                          |  68 +++++--
 include/net/ip6_tunnel.h                      |   3 +-
 net/ipv4/ip_gre.c                             |  13 +-
 net/ipv6/ip6_gre.c                            |  97 +++++++---
 net/ipv6/ip6_tunnel.c                         |  11 +-
 tools/testing/selftests/net/Makefile          |   1 +
 .../selftests/net/ip6_gre_vlan_inherit.sh     | 172 ++++++++++++++++++
 7 files changed, 309 insertions(+), 56 deletions(-)
 create mode 100755 tools/testing/selftests/net/ip6_gre_vlan_inherit.sh


base-commit: 3a3cf3118f1f4fa3b5a51f5d88b27dd43737c380
-- 
2.47.3

