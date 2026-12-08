Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701119;
	b=l10i24i+l54ZtSsXm78vNZn8ZfishYyafOd7ISFko+kM1kszt/IEI5BddGRVjS5Cux+f
	 oOsA/1Uoy7T+iIO2v8w0aSAn8Adng2aJbR3+UQKEASz4N034UIpfKnaWNrz/cDNUnQObl
	 b8p/Igwkh0r4gZC66ccQl4BkCprujC/H2MNntMPco5m2DMKeAyWIveqpuRcSbVgX2HXo+
	 c/zSdzC1qjB9CZPrrz7dt2vsfTTT3HH2qduxESVy5DY/dnLLNIUZ43u14eF9USn91lRq4
	 MwehlB7AYc3qN5Uc1sskhZcir3wRZcf+Jm9UtdBcKeuyk0tcDjDvz83x1xj1e+meRTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701119;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=luKM12XEiXlGQP6VCR9yUqeoIGonpZdCwPTlX6CK12c=;
	b=OQ8foz8SAwYR/7NWjPxwUc17aElt1YI34SzHPd78/4ppCjP+zHaJNOLEddQgQuHj7LLP
	 hon7VUbs2yre70GCh8TBPBA3w9fnPpydyGYhqXm01kVYL0iGU2QEp9tRofOIqOPDgB6PG
	 5oZtV28Nb6edZjh2+GAR+bmzx01APcr8nFIIMG3gJiuwOxnGs1F8ZKR96Cs3ht9PCA1Zv
	 CrhxVMyGwbSpbmpuoQlu/GT927C+DkVpfIkay/5FlIrFZuOiinvVXKu2tAxmkehs9wqXK
	 il57BDNnM0B3MKhw3F68aFh6KddTyTF1zRLtmAw5GXCJnrFZES6OkmU17+d/gnJWFMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y8EnDrEP;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBC08606A33A
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 03:38:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBC08606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y8EnDrEP
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c55429585ecso64679266b.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 19:38:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796701117; x=1797305917; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=luKM12XEiXlGQP6VCR9yUqeoIGonpZdCwPTlX6CK12c=;
        b=y8EnDrEPC5Ds9U4k6Pv0WWoqp6WixASjbMHPDet+apGuKTPfLw6w/QWWFMt33E0i1Z
         sSadLvKIhHdOZto5XM5nMXHpOEDF4nniaSNc8Y0OOIAlBV2gkajPAyKzIPuLzVx6OEVO
         FkubL+nEuhSatF0HVOSusdTbT8FgF5G6bEqvroLtmjkHwZUQ1KhAjr8o1zWv/bjrwvrG
         yrgZ4qx7nyXKtWZy6pXLP/31PoNs0S3DddxbrweDxTCrpmbNBlJvTXWdwn73sDtR0Qkf
         wCIp3VuOlDxuLJhke+GRNvb/yrJSfOuTmFADiaYjgE6FvYbjokL4uBam1qF4EscQaV/l
         ewRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701117; x=1797305917;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=luKM12XEiXlGQP6VCR9yUqeoIGonpZdCwPTlX6CK12c=;
        b=UXuMXjw8UWvRni78HuzwtLlo7u391tbeRR/NECJZVDxOVyDbH4dDxvgMdm8h23+69L
         FRztA0leiRgvqP+D9f4q3G30tygma29+Mb8YNI7asUu8naHR0zrFgED8ofXgLWZTfixk
         lNNswH8opatS4QVQVCZk7yEp/y7ezE9diarYo66m3LGyAHlod6h/Y5kG4pRsR5Vu13JL
         9xkvivT+d2mVKB6Bp2XD4PYiokOd4iXxC5nOlm21dzHFWDp7gzEsixSmyWYfJ7dNhwvm
         6jhjDDtKPwguF5ui9OKlB4/Ljh4iEcayNGIEX7ABq5ZO9XZYfikY0xi/qAYuONJ7geWJ
         WmFg==
X-Forwarded-Encrypted: i=1; AL+hErEm7WddVt1cIfZYJmDdojPwNKDdLCMGZSG6kLv+j8vO+lIBy0etBaT0B7py2jb27OUOVReU5sbjYPZ5BmM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8PPMZOfj2yp+kaJCyaQcSCGxbcwrAk1MraPDlRBeIROee7XIHH
	fKSE3dbGlPGwd3pP48aI9/i/3ntIa+W1E34FiJP0zd7WC9KStv9J69uA
X-Gm-Gg: AZFdTZeG2Ja/o1elLcVDHKHinRVKbY6RvZyMBBn/jkZ2ZC8j3FN0+YmAuuMFFagykeY
	NlWIIuKJuR2EZBHGnmsd0yCP26Gu0Mr4xgU39AN19fcgskN2ocVbNj1VpCVf2JMlNWkJIEnKfTZ
	sgKjJ6Nr0cm2ATe3m5u7rp92/r/9nKw9IJet0+u+YJS6aM3jx3lFif5Ha+4Tp7vgzMP6Z7+/UWF
	YjD9fGzE/PssHgoYAVbBjE09VAhePlGbWnsi879WwTB0yQ+AL/qiJn151HP65UlOmVLJwxTYs0Z
	9GoMmhWwT/yhYVqB251xmsiK/zaGMr3TU/3ORNhb2L07Lrmq1mNu682/TTAVXTCUK5jMO+PVfVP
	P0VscX3tbX8shOiR9erLki84l57QCOFkyilDI2YELPGSmQQeLTUmX/dmmAqndFEoI1t3/uxKTtl
	6Q+l4r8z9OI9Jr3XE7II5Lbt598YBZ42l6Ua7RIgXsNtQ646pUnXtGNObngpyPO1vkKFdry4BHk
	05m1kWUbpqjxpPyTmePf/BHy2B1J8WKEza5YfnXUFpok6dRalNxc7mUshkg0ZEes73F1dj3J2Ob
	vDhbLg2U5rquSxnQsJY4Ev3S9vekpMFSME9BRUz6+MhCxP0LtXDlgzL/Sn25uoM8FHIaBt+zHg=
	=
X-Received: by 2002:a17:907:841:b0:c51:f492:3396 with SMTP id a640c23a62f3a-c52624cea91mr749033066b.19.1796701117212;
        Mon, 07 Dec 2026 19:38:37 -0800 (PST)
Received: from dau-home-pc.. ([95.139.238.191])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b381f73sm483469066b.22.2026.12.07.19.38.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:38:35 -0800 (PST)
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
Subject: [PATCH net-next v9 0/5] ip6_gre, erspan: fix inner header handling for VLAN-tagged and short frames
Date: Tue,  8 Dec 2026 06:38:19 +0300
Message-ID: <20261208033824.215908-1-littlesmilingcloud@gmail.com>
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
from the mirrored frame. Patch 3 classifies the payload before
encapsulation and uses the result for ip6gre dispatch and hop limit
inheritance. Patch 4 applies it to the remaining ip6erspan decisions
and the minimum MTU in ip6_tnl_xmit(), including for ip6gretap.
Patch 5 extends l2_tos_ttl_inherit.sh with keyed ip6gretap and ERSPAN
v1/v2 over IPv4 and IPv6, including checks of the ERSPAN COS.

The VLAN version-nibble heuristic in patch 2 can give nonzero COS for
non-IP payloads such as MPLS. QinQ mirrored from tc ingress on a lower
device can also leave the network header on the inner TCI. In the VM,
IPv4 erspan still derived COS from that tag with the series applied.
The later classification in ip6erspan gave the expected COS.

A separate PMTU issue remains on ip6erspan. With native v1, underlay MTU
1400 and encaplimit none, the tested base (3a3cf3118f1f) and v8
delivered inner IP packets up to 1330 bytes untagged and 1326 with one
802.1Q tag. The advertised MTU was 1338. With v8, tagged IPv4 gained a
Frag Needed reply, but retrying at 1338 produced the same error again.

The extended selftest was run in QEMU on the tested base (3a3cf3118f1f)
and v8 kernels.
The original 72 checks passed on both. Of the 28 additional checks,
the tested base failed the same ten cases as the previous standalone test
and four COS cases for IPv6 inside IPv4 erspan. With v8, all 100
checks passed. The kernel changes in v9 differ from v8 only in the
comment above ip6gre_xmit_classify().

The earlier v8 KVM runs passed 16 existing selftests, and the 264-case
functional matrix matched the previous results. An iperf3 check passed
BIG TCP over gre, gretap, ip6gre and ip6gretap. The upstream BIG TCP
selftest skipped for lack of netperf. All five v8 intermediate kernels
and the final CONFIG_INET=n kernel built. The earlier KMSAN results
are from 5eb53a1fbf80.

On net-next d61ae230f2f0, the base and all five intermediate kernels
built without compiler warnings, including W=1 on the changed
networking objects. In QEMU without an external network, the
extended selftest gave 86/100 on the base and 100/100 on v9; all
72 original cases passed on both. Fifteen existing selftest
scripts passed on v9. big_tcp_tunnels.sh skipped without netperf.
The QinQ COS capture matched the earlier 64-copy matrix on each
kernel. The native ip6erspan v1 PMTU boundary was unchanged: 1330
plain and 1326 with one tag; the advertised MTU remained 1338.

I used Claude Code, Codex, and Gemini via OpenCode for development,
testing and review, and take responsibility for the submission.

Changes since v8

 - Rebase onto net-next d61ae230f2f0; rerun builds, selftests, QinQ
   capture and PMTU checks.
 - Patch 2 adds Fixes tags and documents the QinQ COS limitation.
 - Patch 3 narrows the helper comment and clarifies patch 4's role.
 - Patch 4 documents tagged traffic, the shared MTU floor and the
   measured PMTU boundary.
 - Per Matthias May, patch 5 extends l2_tos_ttl_inherit.sh with keyed
   ip6gretap inheritance and ERSPAN inheritance/COS checks; it also
   adapts capture filters and bounds waits.

Changes since v7 (introduced in v8)
 - Rebase onto net-next 3a3cf3118f1f (BIG TCP on GRE devices).
 - Per Sashiko, patch 4 sends ICMPv6 Packet Too Big only for IPv6.
   KVM confirms ARP drops without ICMP and IP MTU feedback remains.

Changes since v6 (introduced in v7)
 - Split the net patch into five net-next patches after [1].
 - Replace skb_vlan_inet_prepare() on IPv6 GRE transmit, preserving an
   existing network header, including with VLAN reorder_hdr off.
 - For Ethernet VLAN packets, walk tags from the frame EtherType and
   move the network header only when they lead to IPv4 or IPv6.
 - Pass the classified protocol to ip6_tnl_xmit() across the GRE push.
 - Put ERSPAN header fixes first, use the classification in ip6erspan,
   and add tagged and untagged selftests.

[1] https://lore.kernel.org/netdev/20261014005308.1606362-1-littlesmilingcloud@gmail.com/

v8: https://lore.kernel.org/netdev/20261202123613.1708463-1-littlesmilingcloud@gmail.com/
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
  ip6_gre: use the inner protocol for ip6erspan xmit and the MTU floor
  selftests: net: extend l2_tos_ttl_inherit to cover ERSPAN and keyed
    ip6gretap

 include/net/erspan.h                          |  68 ++-
 include/net/ip6_tunnel.h                      |   3 +-
 net/ipv4/ip_gre.c                             |  13 +-
 net/ipv6/ip6_gre.c                            |  87 +++-
 net/ipv6/ip6_tunnel.c                         |  11 +-
 .../selftests/net/l2_tos_ttl_inherit.sh       | 438 ++++++++++--------
 6 files changed, 360 insertions(+), 260 deletions(-)


base-commit: d61ae230f2f0abf745283676f206950e8e545bf8
