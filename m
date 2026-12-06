Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796576267;
	b=W9N8nb5gbpwPeAc9ubT0Yb2je+a5v4xq6rVaJS1aoYl7LkkwWDqHZKvSS/zoTHK15Gn8
	 H9tUXy4iHWLZJfeU17XnojVNKBBRE9qnAPJUO6miRj+eT2yoZkHSeggsVlJCqxcsCJnyF
	 U/WUQCCBiHSUnUZoMMWF1aICAVl+aI7nVBoJwuL1TV1NAWdSQ2BtTtjuuMGMVfkELjz32
	 qOkzp4w9Tamw/5sYk3jWswi0b4yGeRty34JkqQ1ZRcPfev7wtgxg38wlmVdE51e/w4Csz
	 5d45jpk6CUZIU2UHbEhsICIjsohdMF/HkIu1p+8LJKjPc7zNjXhqubcyGLnKfiMP//Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796576267;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=P48dlFZo+FbkLXeDWzebrk+U3D2uDtWJmE0EsN38o4Q=;
	b=IqamKROUU1gY/7bzf6sj5GCDmvzAsgGI7ZXA+7keFruYFxQ1MyxL1dk5B/kkg6Jis/zp
	 Ol4AE8Y9BE98q2uWymYDMjp4+tVh1XtBnOQqhLW9WvxYK//MVRDmSP+JUO72RjUIJQjYY
	 6fhhCBJ7fsdgAFILlGQwzLpdCj6VWagdv7llcnF+ris+p9aiVFRUzh8dEoAsdM+83pjqC
	 Fcvj35sNGVMOhHqIruTTkLVoC3DNWKs9uVu1qjMWu9dGEUgpq+u/cYNsUmCDusqEiWOi6
	 +buX7ELFdSuKZoPyXuNBzZ47BfMVhXKZCo9FVHoVSTwbLk0j43rImwPrkVU8TVGWYPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ZABE2Cmn;
	arc=none smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A690606A33B
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 16:57:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A690606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ZABE2Cmn
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6b894a5ce3dso3482401a12.2
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 08:57:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796576265; x=1797181065; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=P48dlFZo+FbkLXeDWzebrk+U3D2uDtWJmE0EsN38o4Q=;
        b=ZABE2CmnTk7fD1uYuYS1O9Lkw8h+nYqdlDT08AqKoIJLn7dgiNuf8aZdm/kGJuOKhP
         xkxm2Tgh9JNrTHSlEU4MRtTPv+xeKHxQ0DDFn+nDEqn/CfzcfKrAsFUwA6EgA0aKksUP
         b+SZqiVnhgGhxQXOMtBFVEVXHze/cqsG/KVSEXUBOTMxuIJHnMAETs/engZHHEFtCg0c
         BWp4s44+rgIwAFY6U00m6d4U0fAMQ0X23deyxqmnhH18AZqIPwIMYtCldO5mwHr11pwZ
         clsgMTJ/SVOB9C6Vjy5GBAM7IhQaEtc1Fwa6IHKUvGBpdyr6qGuBItoybUrvzM+kNdx5
         sRew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796576265; x=1797181065;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P48dlFZo+FbkLXeDWzebrk+U3D2uDtWJmE0EsN38o4Q=;
        b=P4f6b6HnqfSQQJI0cAwzaOHtpnzu0aMvCiSNk6umSuC898ABPajrOpmW2GuqKdIOP+
         +Njmz7D78ZrPZcytUsibv0uEW3iAplIuxINzL9H/FAcKp+obxkaWyh11D8JXklmns20M
         lq59DfqlIdVIJdB9fQ6ZhfZJTmUBnv0WiA1O0bfsPw7RNUSR9hmEWetJoF6+/NzA10eU
         m6RFnB8aizp1TWRZg8HOTLT+fGanv+tqOXZy068GpQbxvVDHRmZR8pWDfSuxMhE2Gj/K
         jsxldBFd7u1EQAhBzQepg0+UGAmte436bRg6qjqzsGaKOzbhjyYjYv9pufmH6VbRtAxE
         wkyA==
X-Forwarded-Encrypted: i=1; AL+hErGKlrqSVDsLspaJCWqonAlIbJvKx8cS9Lpo3qIypyNI4ZHgBktKjc6SgDdjxbwhiqIQH5OuoARJWj9bWa4=@vger.kernel.org
X-Gm-Message-State: AB4q+uH87P20RbJPv3U2AIprsG9+nHVlBR3l1zROXIhAfss2WfvGLoED
	O6DueXLRDqJRjNwk4MoFg8PZIOatVgUdTTQiwC1SGerMsbDVRbLzGZwOFEvGxrrckw==
X-Gm-Gg: AZFdTZf1dkFvZr5tKOYUYwaRddu5/HclDfgrntZ5m0JzvLzjIVCRqPOsYkmoAYGNOV8
	EiC6e4od0gZlrqzYSmRvtSVz3oapakwPlIVoGZna8NMjekOAWqy0dJo5OB5+JOFgD4PaErTLp2t
	tpe+XZlx8Xe4Mj/Nyxqws1jIXWemj8PV45D0e+fOeFVMn8SkGZXHjqTh926ilWefL9fD7v+7/1i
	yLmyL0Z9/cFmW2+lQpU9weUNLv65L8n/gdboCwRrMP6LNZk1S0GSbZRrCQYylUL96pimV897r1b
	Fn2kJ7r55XCz8ErzG2cIUTn+fr7Eh9c1Lu+LLt4t3LnOLp5ToGRyYILDfIe9q0iFbv+jd7mXvSB
	LUStYR7V2c+CAaqBXBz6YJPqNrl5lAPbezA/zbyNKuF6iD3tQca0MuPelDTmPwkTMVri5XdRoyd
	N9duc+IjllYXh+cRYRf/J37y6OsOnb1evQHhnPMmkfDnM0Xu5ijSA3LAfed1bhAQHoo+WJHDqwe
	wuS/UdTnAXZiqteL/0gdsAupldy+QzWv7+/WnVjqJB4I+7NdvCHIXjdvvkwCAbzn2cGPHETvKYY
	lifl8gJ6eL36fvGkHtYQNvqvOasSDuAnVOp0hKOwGJ6DbZsZkWQs5eakJ0m6qe0Qil+1P4OPW6H
	U2yYbLN5VOlipZSPtVXE+QOlWkT1+8tqhL5P98+/Yli0lnzaYFA/fdokwTispUbNmlgbIJ/4Csn
	hDZqDrLv45v6hMYzdNHSuaaz1k8C5axjdjoDQWimWXMzYYLukMQwZg8oYklFg+Yju05WYvuZ0n6
	8qRDJOSCdO3kXLbcL1bh24FwQ2gInzxt88kubyWDvsD8JA8aOHt1qUdWs/kEv4gwsaBeO2rhTLC
	t0qG9zoCy0JjlS54f7m9rB78Y6kwCYqNprVOqYkD/nk=
X-Received: by 2002:a05:6402:4508:b0:6b4:5d8c:95e2 with SMTP id 4fb4d7f45d1cf-6bcc0bf9535mr4018650a12.4.1796576264665;
        Sun, 06 Dec 2026 08:57:44 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbeb3572sm2475166a12.2.2026.12.06.08.57.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:57:44 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	andrew+netdev@lunn.ch,
	dsahern@kernel.org,
	idosch@nvidia.com,
	ncardwell@google.com,
	kuniyu@google.com,
	steffen.klassert@secunet.com,
	herbert@gondor.apana.org.au,
	ecree.xilinx@gmail.com,
	andy.moreton@amd.com,
	alex.austin@amd.com,
	linux-net-drivers@amd.com,
	saeedm@nvidia.com,
	tariqt@nvidia.com,
	mbloch@nvidia.com,
	leon@kernel.org,
	linux-rdma@vger.kernel.org,
	alexei.starovoitov@gmail.com,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	john.fastabend@gmail.com,
	sdf@fomichev.me,
	izaiahsun@gmail.com,
	zirajs7@gmail.com,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	shuah@kernel.org,
	bpf@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next v6 0/3] net: keep the TCP fixed-ID flags on the header they describe
Date: Sun,  6 Dec 2026 17:57:39 +0100
Message-ID: <20261206165742.2696132-1-julius@bairaktaris.de>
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

GRO sets SKB_GSO_TCP_FIXEDID for a TCP packet whose IPv4 IDs do not
change. Since commit 3271f19bf7b9 ("net: gso: restore ids of outer ip
headers correctly") the flag describes the outermost header and
SKB_GSO_TCP_FIXEDID_INNER the inner one, so every path that adds or
removes a header would have to move the flags. None does, and a TCP
stream that GRO merged and that crosses a tunnel boundary is segmented
with the fixed-ID state of the wrong header.

Patch 2 lets SKB_GSO_TCP_FIXEDID describe the innermost header again and
replaces the inner flag with SKB_GSO_TCP_FIXEDID_OUTER, as Alexei
suggested in review of v1. iptunnel_handle_offloads() and the BPF LWT
encapsulation clear the outer flag when they add a header,
iptunnel_pull_offloads() and bpf_skb_net_shrink() when they remove one,
and ESP transport and BEET mode with crypto offload, which keep the IPv4
header, copy the inner flag to the outer one, and geneve sets it for the
nested IPv4 header that its GRO hint decapsulation leaves outermost. GRO
of an IPv6 stream in an IPv4 tunnel sets the outer flag as it does for
an IPv4 stream, and xfrm_output() no longer treats a decapsulated packet
as an encapsulated one. Two flags cannot describe the middle header of a
packet with three IPv4 headers: software segmentation uses
SKB_GSO_TCP_FIXEDID for it, as it used SKB_GSO_TCP_FIXEDID_INNER before.
Patch 3 adds a selftest.

Patch 1 makes xfrm_output() unclone the header of a GSO packet before
its crypto offload path changes gso_type, which it already did for
SKB_GSO_ESP and which patch 2 does for the outer flag as well.

A host with GRO on its ingress device that forwards a TCP stream into or
out of an IPIP, GRE, VXLAN or crypto-offloaded ESP tunnel sends IPv4 IDs
that repeat across the segments of a tunnel's outer header, or that
change on a header whose IDs the sender kept fixed.

The hosted Sashiko AI review of v2 2/3 of my "ipmr: forward GSO multicast
packets" series reported the issue [1], its reviews of the later
versions the IPv6, xfrm_output() and selftest points, and the selftest
in patch 3 reproduces each.

Tested in QEMU (KVM) with the selftest, 27 cases, 400 segments each:
- net-next (d5cf954cebe4), the ESP cases, 1 run: 7 of 8 fail; the ESP
  tunnel mode cases and the transport mode cases after VXLAN
  decapsulation, with fixed inner IDs or fixed VXLAN outer IDs,
  renumber 390 of 400 inner IDs, ESP tunnel mode after
  fraglist GRO increments no outer ID, and ESP transport mode after
  fraglist GRO loses 399 of 400 segments.
- this series with iptunnel_pull_offloads() left without the clear of
  the outer flag, the ESP cases, 1 run: both new cases with fixed VXLAN
  outer IDs fail (no outer ID increments in tunnel mode, 390 inner IDs
  renumbered in transport mode), the rest pass.
- this series, the whole selftest, 3 runs: every case passes.

Changes in v6:
- New patch 1: unclone the header of a GSO packet in the crypto offload
  path of xfrm_output() before gso_type is changed (Sashiko).
- Patch 2: its write of the outer flag in that path now comes after the
  unclone; geneve sets the outer flag for the nested IPv4 header that
  its GRO hint decapsulation leaves outermost.
- Patch 3: compare each inner ID with the one the sender wrote for that
  segment; add ESP cases with fixed IDs in the VXLAN header, which catch
  a decapsulation that keeps the outer flag; give every skip its reason;
  open the packet socket without a protocol and bind the receiver only
  (Sashiko).
- Rebased onto net-next 76c4fde24582.
- v5: https://lore.kernel.org/netdev/cover.1796423662.git.julius@bairaktaris.de/

Changes in v5:
- Patch 1: in xfrm_output(), clear skb->inner_protocol in the crypto
  offload path for a packet that is not encapsulated, so that the tunnel
  and transport mode outputs record its inner headers; after fraglist
  GRO and a decapsulation v4 dropped the ESP packet as SKB_BAD_GSO
  (Sashiko, Willem).
- Patch 2: check the 6in4 outer IDs against the values the sender wrote
  (Sashiko); add ESP cases after VXLAN decapsulation with fraglist GRO
  and in transport mode.
- Rebased onto net-next d5cf954cebe4.
- The flowtable's IPIP and IP6IP6 decapsulation keeps the encapsulation
  state of the removed header, with and without this series (Sashiko);
  that is a separate netfilter fix.
- v4: https://lore.kernel.org/netdev/cover.1795869698.git.julius@bairaktaris.de/
- v3: https://lore.kernel.org/netdev/cover.1795284858.git.julius@bairaktaris.de/
- v2: https://lore.kernel.org/netdev/cover.1794139176.git.julius@bairaktaris.de/
- v1: https://lore.kernel.org/netdev/cover.1792857378.git.julius@bairaktaris.de/

[1] https://lore.kernel.org/netdev/179182559332.434549.18294510093742639467@kernel.org/

I used Claude (Anthropic) to help write these patches.

Julius Bairaktaris (3):
  xfrm: unclone the header before the offload path sets SKB_GSO_ESP
  net: keep the TCP fixed-ID flags on the header they describe
  selftests: net: check TCP IP IDs across tunnels after GRO and GSO

 .../networking/segmentation-offloads.rst      |   8 +-
 .../net/ethernet/mellanox/mlx5/core/en_rx.c   |   8 +-
 drivers/net/ethernet/sfc/ef100_tx.c           |  12 +-
 drivers/net/geneve.c                          |   7 +
 include/linux/netdevice.h                     |   2 +-
 include/linux/skbuff.h                        |  13 +-
 include/net/ip_tunnels.h                      |   1 +
 include/uapi/linux/bpf.h                      |  16 +-
 net/core/filter.c                             |   1 +
 net/core/lwt_bpf.c                            |   2 +
 net/ipv4/af_inet.c                            |   9 +-
 net/ipv4/ip_tunnel_core.c                     |   2 +
 net/ipv4/tcp_offload.c                        |   7 +-
 net/ipv6/tcpv6_offload.c                      |   5 +-
 net/xfrm/xfrm_output.c                        |  27 +
 tools/include/uapi/linux/bpf.h                |  16 +-
 tools/testing/selftests/net/.gitignore        |   1 +
 tools/testing/selftests/net/Makefile          |   2 +
 tools/testing/selftests/net/tcp_fixedid.c     | 555 ++++++++++++++++++
 tools/testing/selftests/net/tcp_fixedid.sh    | 509 ++++++++++++++++
 20 files changed, 1163 insertions(+), 40 deletions(-)
 create mode 100644 tools/testing/selftests/net/tcp_fixedid.c
 create mode 100755 tools/testing/selftests/net/tcp_fixedid.sh


base-commit: 76c4fde2458287eb92924f35fe7888e5fc427ed5
-- 
2.53.0

