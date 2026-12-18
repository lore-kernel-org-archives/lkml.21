Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797600090;
	b=1ob8y6blCHc71Dk5wXqD3w7c0gYoCmUZStdUOEvDGwCp12+WjqpMuiUZweZ3/gvygVVb
	 Sx7H9iADkJ4LjMU8YA505WeAJMvohL6V9wRw16L8TjFWxLi+3iys4ROb0w9XC4eqWbYB8
	 d8uIMIQPOxLN7x6zhytclafGJXOdxdNo91QX21MjC87mi8EnJLfLM4sqsW13YK0EZHlKM
	 sgaPtj9146CUYeThHhKkJUejPBxSDkLlJnoGAKVqhBvqMGwvh7Tu1KUyu9wOsp9913pja
	 z6VKjTTxgY3tfb3Ql4ClEtb78DD5czI5B9w3EQg2VeC5VstHbTr8eUfRsKqWXWV1a5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797600090;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=W4BABEGPf/LSMPECr+F6BeKk8fRL2gleErL4wNHU4Uk=;
	b=FHOxm0D26etLOE1u5/Lpuo15PGv3nPD21DTCU3c6h+OBVTLHsOcE79Yn/8ZPHQuSsQkN
	 V7Xl8OHU+6tD0JnqZ9hFsRFbWQxiTqQH8kHYDHiyFXOJUYVqEh55yS5nzpCk+3x2Byq+l
	 X7mPELklMgtKXrl0K9c2OVg2K8D6UuYJEpHbENqs9eok6fN0IcaSwOsuKEBhCiQwzyf+m
	 TKw+gpLPieSZ5Vdby+0+/rg1kXhoANDm++m4W95X3Q/2jvPRwGuneT3Wb53bk+qFZ3W4j
	 Qf74hIh2Sljtsp5ey9CJGvVrNPd4a5rP3U1dARk68lNyDzhPh6JndddZz0bxYHaLbBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=aP1j1ccM;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E3B2606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 13:21:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E3B2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=aP1j1ccM
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c58be7b3f61so69219066b.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 05:21:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797600089; x=1798204889; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=W4BABEGPf/LSMPECr+F6BeKk8fRL2gleErL4wNHU4Uk=;
        b=aP1j1ccMtKXPMuhhMHr8cp45JK4Sa7zXfa5KMcB9O48Hulc0Xd5BmWdsje6dHIHabP
         eis9kLb3ufXhGjKu4j08Tsd32tpkurjYUk8jNovjymhgyzceGbbj3vkr/9CgAHolRCpK
         Py3At4RDU333CAqPFoSwzUUETfKfrB4zpruBjPLFjXTyfkoM1BeVyXx5tBT4zsZIcdYh
         ng2bp8E/U4Y9GXhVRCDTzV0kM0Tn3BuUQYQr3kmyFC9bqg7/sVABNw9WljHTZFuK1Tkt
         J7JsMCccCQtUyUvyKN4H7LZgfj2DrpSVmH70soEpNrbePzaR76ZW+zvhyAppgJB7voaH
         wgng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797600089; x=1798204889;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W4BABEGPf/LSMPECr+F6BeKk8fRL2gleErL4wNHU4Uk=;
        b=QYWIp9wO68F8MRsmHHHA1g8Tee4rXveJ8on+DImYAQyTVATL8U4QU89KMJA4w4O4pQ
         jimdH5b7mV63IOKY/z/zicCU7yVXY+YSFHszMk+lhUDoFWUzr23LCo5/JR3Blm8XIRge
         e3ctVYjH/9JZKww5HYMEwmuhMV7+/EaKC0IgQkLtu8DB7E1/IPz98YNCHsrN/F6Kr/lv
         YaWq4XOqOV0Z66i4iLpvvmZOttOcgSRzFfuzEetpY2l2yNefnw8cNR9E87I1X6tTdGsm
         lz87H/ohsEhaa7qt75eHG7zpIlvtOCAFV0yEh2q50EvehMc31axfOPkx7VIMRlZhPCk+
         U7dA==
X-Forwarded-Encrypted: i=1; AL+hErFhkXgEb725TmsLIdm/eFEYeEW5ZBuxVTi4glaR/b3uTH9ZyXhNNx2cN4lfB3Jmm4facRYQwXI8xU/gW+E=@vger.kernel.org
X-Gm-Message-State: AB4q+uGWYfGsec9dKsq7L/fmW5pfUbd0eivtRPIQM8VricaAZfG8280I
	sThRPHAOoGd/jfzdNHERq7Mj3fkY5cVzqIxQsLbHc0MwmoPtG+TnuIB7w/Q4APtZFg==
X-Gm-Gg: AZFdTZekgN+xtqhJpGsJnWiSjKp04LX/JDci5CSlw9iA3wVLHCBFJ041NUgFMqT+ZoG
	bwkXQGX5+Z2X7tHSDKrUQSUJOqwLaXmG7vAyoZeUztIupxna7ttBYSkCa7oIqMBURJK2qC+xvhb
	FJ4Neeb1qNSCqFf7FiXrYOxZAOHmjoicsOY5SeeEBYhtLllixI/AvHsrhJ5an1DSXiyZ33wYQW+
	nGxAL5BjaDFmzkkEUn0ckHFpgDWhXj95sDMIIN5UyaRvjXh/9kC4PU2aStsDmB/Jy09l+KbfcU/
	7yrk7hefNxfx/u7Irdn2M/M5BJaanZFnSzp9JTprjA62fwWVcA8tcXLalTQxQ+7QsD48lcYsoHW
	B+lZ+FcfDAr8Ab4BK64ZJI9Wgu6E3AK5qcZqVhsSSY0tQR9hkZM2zFtFoFZ6Lph42rGaGSTabEn
	fI4l2rclZ0uMSh4gI6oH8OLT840I2U4HYfTqQhU5eKif5/Qt1/IjvdV2O0yAw2FViPE4bLrvMk3
	MOK4qSQfxVWdni45VCv9eqJ2tst5NnGwzKpi9TYwhIKniXjYShs6an/8SlHSc69tZyYZ8uaDmYs
	qEQJjLAjpQjFHApsWg11aN2Ol+HHnjG7AuiNUd0IjKGO26PDDcCCsBR3q4PKUCFWxztxf5cXoQ8
	aAXLTRN8Buyw/sHWqYk2h92dwaNw6qA3FcCzNeIVRmnY+g2Tz/0xOG/Yppem6qNqsJtUg1Uhe1B
	achPEEmeySPCjO0m9jB2LDET1hju24BGms6TtxK1L/DXH3bdbfjUetgTl2kpMcOpXXj+KA8Fg6b
	YZOsCa/ltxWo5oGT1lT7Tmp+AuSP/5EqMEKo5ZxrY5lJJzUDI5JK6pTY/SthYq7XC1cAPSsDsMf
	XvSFx3ZIJkkl/lNfxGo5c9qCb45uVnRSpIoQPchLOsb1UknLLFF2g9aiOA56pUA=
X-Received: by 2002:a17:907:d489:b0:c52:5d38:c205 with SMTP id a640c23a62f3a-c56a3713678mr411182066b.35.1797600088772;
        Fri, 18 Dec 2026 05:21:28 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513d69.dip0.t-ipconnect.de. [217.81.61.105])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c569682a870sm160713766b.23.2026.12.18.05.21.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:21:28 -0800 (PST)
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
Subject: [PATCH net 0/2] net: gso: TTL of fraglist segments
Date: Fri, 18 Dec 2026 14:21:23 +0100
Message-ID: <cover.1797599766.git.julius@bairaktaris.de>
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

Forwarding a fraglist GRO packet decrements the TTL or hop limit of its
head only, and the other segments leave with the header they arrived
with. Patch 1 copies the fields that GRO required to be equal from the
head to every segment in inet_gso_segment() and ipv6_gso_segment().
Patch 2 adds a forwarding selftest that checks the TTL or hop limit of
every segment, for UDP and TCP, IPv4 and IPv6, unicast and through a
multicast route.

Eric Dumazet asked about this in his review of the ipmr GSO patch [1].
On an IPQ8074 router running OpenWrt (kernel 7.3) with rx-gro-list on its
LAN port, a UDP_SEGMENT stream of 4000 datagrams with TTL 8,
routed from one LAN host to another, arrived with 37 to 78 datagrams
still at TTL 8 per run (IPv4 and IPv6, 3 runs each); with rx-gro-list off,
none.

In QEMU on net (210f0db78707) and net-next (d3b2e59b37b1), with veth and
rx-gro-list on, 3900 of 4000 UDP datagrams kept the sender's TTL,
unicast and multicast, IPv4 and IPv6, and 12648 to 13240 of about 14000
TCP segments did, in each of 3 runs; with patch 1, none did. With
rx-gro-list off, TCP goes through plain GRO and every segment gets the
new TTL on all three kernels. The new selftest fails all 6 cases on net
in 3 runs and passes them with patch 1.

I used Claude (Anthropic) to help write these patches.

[1] https://lore.kernel.org/netdev/CAL4Wiiq+z9rcCXUWyscc1=EJPaDwvHBNbXRbFunSurVy2wiuew@mail.gmail.com/

Julius Bairaktaris (2):
  net: gso: give every fraglist segment the TTL of the forwarded packet
  selftests: forwarding: add a fraglist GRO forwarding test

 net/ipv4/af_inet.c                            |  18 +-
 net/ipv6/ip6_offload.c                        |  18 +-
 .../testing/selftests/net/forwarding/Makefile |   1 +
 .../net/forwarding/router_fraglist_gro.sh     | 334 ++++++++++++++++++
 4 files changed, 369 insertions(+), 2 deletions(-)
 create mode 100755 tools/testing/selftests/net/forwarding/router_fraglist_gro.sh


base-commit: 210f0db78707eca357ab77be475bb32593532aa6
-- 
2.53.0

