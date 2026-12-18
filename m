Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589370;
	b=pNSOGSLNhEVtNT3p80vMZQqb6O3zWBehZmI3DyHVW6RzMlOFyDWUMHj5YXtrBmbrxPRR
	 q9zvybBb5LRX/MY8OWwMtYO7St2gvCOXy9slQTmBfh97Am/HlYn0X/Awi1GRAm34PxguS
	 +ynA9EKTp/GhkWcVxEnAynLGYetjAs/v9dyqI3BTOqascgK8evCpO1uL1uvIl+t/Fk+dF
	 RvIdHe/mHzrHt/KTF27U7ffnnWNloIyMKwrKZabRe8Wqqzz4l01m5OtijNjEKmZkCjGC/
	 9exqeGe0svaViig/KvuY7A76o25j51XQ9lAy0RoIjSTBUwNX04kEh/VLz6YYhh93QMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589370;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6ua9mwcrvcrgJmi841KPIp+4dZ3dBO6C8ycnoadaUys=;
	b=rKfg2xlAdQsP3Ejx4SOWIN5+ZsxaAvFKQlPJFWdse4bzdHbtZofqO+VJbE+1WycAOYR5
	 Fm1g+/xRH56G247SRtpZGCIV2zrpTrnq45kxJz24JCfHR6QbvE0rrGclou2I3UZVlComn
	 Ybl2iouYptn9wAEBcMALsWwTNmZc0oSk0+eBGku98BrN8IqtgD5czE55jeAw40LXxmDct
	 q7xdrKTq5TBzSBoT4xGiv6fKZVbqXMvvBIvuwBndJgx4UNyKBqOhsOKVfv61P0pVbOmY9
	 hvz/obMClRVjQUnbRXSNDCTN38XwGDrk/nF58dP7oX+siYspp7ZdfdwCDTey18FZXUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=DFAWspZ+;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 060EB606A337
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:22:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 060EB606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=DFAWspZ+
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b8b20b2538so2065629a12.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 02:22:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797589368; x=1798194168; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6ua9mwcrvcrgJmi841KPIp+4dZ3dBO6C8ycnoadaUys=;
        b=DFAWspZ+J0SGFmhzP3m/XIUX6SqvEgHX2DX33iv9E6KbBlJ4RG0bZBeK8qnAzdRoAE
         3lERS3PfgAnoVpkbnT38zFQLVWIQaeLgfqHNk14uK4YjCBxV7vWe6fYwZ4AyDN3uFyvP
         1oDLPArMtokQk6wRjTDS+5p9q9cfBgDzyaCOmJbQcgQ6uKrK2XZzaD9pgt8pXRmRqpkH
         EdCtGnDb8Y/rEaeRypxEwUUYQFHMXVgcsLJ/dfPPyqxMkmw7ULkY0A8L0og6DI6OD26a
         Edq5SFOGAE9OSCg4QRqBXUsmfGx4ia/P51HQfWE9cK1JO+0b21vAHA+WQt9PdC7do0+O
         jexA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589368; x=1798194168;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6ua9mwcrvcrgJmi841KPIp+4dZ3dBO6C8ycnoadaUys=;
        b=mBFRNM830ETUz+N5f2KhQP7n0/8NPF+gYXBAz59+JAzA3bAUioxwUjYMTq37H99p/p
         TfTh2b78ddE0MuPN5CuA+ApowUGlCS8AVL+j1cEmm28fXX2Lep7aLepxy4Ec7rPUyHQi
         ZXYHTlWdcJ1lXAVP4yALd/pv5Wqvk1WpuDd0LBJK+NBVHYmR4i0EGtQZfjQWkUeQo68H
         LR+TLooRagzEOj+x2M9m0TE8aAcwxsMYQRljtcUvldyDKREfb8QA9cDNTKRGknBs6nH1
         cBeLXkzf9e6OC0FjmqcqNVBksYCHkJaLFf//8RS/WGAj68jqZWqfLySLZg9v8gPZPfin
         NpEw==
X-Forwarded-Encrypted: i=1; AL+hErE0Y8lxgAwV6Ej4oJnAhJuZkKiqzeF2oSSon/Q/m/69vvHNylZ8gG4yFI7NJkA5/XOh8tOQRhhXO01fRPg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGPrl7RKuT0KXxmcwtIRS/UjDTlwXX7wPxIM5DS6INZMJ9F9hNE
	t3/e3t8k7IOkY+JelpMNfTCcZ6VyUCH63MANp7rnNymLPV0CXMUnoAQXppOzG5qqdg==
X-Gm-Gg: AZFdTZddUSciAZ2cszGUoLv4JQE37SLDAY4m8SYB83GVFDRFMCzBCMO+eNOsmWZGthk
	Js8DzNIcWUYxuzmyoWWL44Nna2flvQgAwtXFoskZ06/eMuM3tnA3Djg6KYVBvdZFy07yMePgT/j
	+4Vi2GDHCW/vgXLbxfQR8g7Z3xWzvB/BKi31nM4SUJ3nQ5inF1wNk15MvTsKWRN4pddRgOXKgMk
	w99LdXQlVTXQ6XfsY6MdDGVP1G9rhFJL1tXYLZWb3X1XIeVLa0jJUcIBphDWznOmhxbBKVEkA9+
	p1U5Twc2p6N1zz59MULV9bte36UVfTPh9PWd9uBYbXjkZyKNcp3S6kSb9ppzkdDric6iZS60tpL
	QdbREqo00yFBzPxwDoX6IgBB+Z1EN0AcpaiP/2taD185RoPTTRzDZ0nQQW/wdJW5lyxGAsL7VSv
	xBaDRF3zpcd6cEtK3+2Qohq5Twm2Vgf5ASUMW7morU/OJk5yzNNd/N4O8kGkRlFyyLT6gUDq2lA
	RcUxiqZANs0Xrv42oGrMCpV8IA7Vs0/l0My7x/dOoJI0Y/2Q98pRfzug9ALfDQut7GUQ+8gEoko
	L/AdsNMC0HzGUdhujnWnJLaw59U1jR7nZ6+ryyhNkTAKYeqee+zPw9XZMYdS7rLiNJ4hPerh5S6
	6ft70ctF6R/bSjGjtbi3HSWizzLjLk4wGT+2zdcDQOeQkYOA5FfzVw3WagDa7bAvXvw8UHL3V3+
	8d2GtDVq8A2TPs6zT7WL5lU7G9LCS/27n8hbDnu/LyLUaKu8htJ0AXO/sZr4w1569gTOEpVQqwq
	MNh8T3LxIRN8efi9sWl7PQcOceEoZKh9SbM7voZYF+y8+qvCMMGgfweVwTbOwPyZccIkStj89wR
	bOH1sq0ITGVxRXzSSd7uhD+TQjOH8LVj640=
X-Received: by 2002:a05:6402:1e8e:b0:6ba:4a8b:96ca with SMTP id 4fb4d7f45d1cf-6cb349b8491mr2906263a12.8.1797589367794;
        Fri, 18 Dec 2026 02:22:47 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.144.124])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8064d8c37sm3810373a12.33.2026.12.18.02.22.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:22:46 -0800 (PST)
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
	nhudson@akamai.com,
	mboone@akamai.com,
	ameryhung@gmail.com,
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
Subject: [PATCH net-next v8 2/3] net: keep the TCP fixed-ID flags on the header they describe
Date: Fri, 18 Dec 2026 11:22:40 +0100
Message-ID: <20261218102241.3268842-3-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218102241.3268842-1-julius@bairaktaris.de>
References: <20261218102241.3268842-1-julius@bairaktaris.de>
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

Commit 3271f19bf7b9 ("net: gso: restore ids of outer ip headers
correctly") made SKB_GSO_TCP_FIXEDID describe the outermost IPv4 header
and added SKB_GSO_TCP_FIXEDID_INNER for the inner header of an
encapsulated packet. Every path that adds or removes a header then has to
move the flags, and none does. A TCP stream that GRO merged with fixed
IDs and that is forwarded into an IPIP tunnel, or into an ESP tunnel mode
SA with crypto offload, is segmented with one outer ID for all segments
and with incrementing inner IDs. A tunnel that decapsulates such a packet
in iptunnel_pull_offloads() leaves the state of the removed outer header
on the new outer one, and the inner header of a GRE or UDP tunnel, which
segmentation reads at encap_level 0, gets the state of the outer header.

Let SKB_GSO_TCP_FIXEDID describe the innermost IPv4 header again, as it
did before that commit, and replace SKB_GSO_TCP_FIXEDID_INNER with
SKB_GSO_TCP_FIXEDID_OUTER for the outermost header of an encapsulated
packet. Where a header is added in front of a GSO packet, in
iptunnel_handle_offloads() and in the BPF LWT encapsulation, clear the
outer flag, so that the new header gets incrementing IDs as it does on a
packet that was not encapsulated before. Clear it as well where
iptunnel_pull_offloads() and bpf_skb_adjust_room() at the MAC layer
remove the outer header. bpf_skb_adjust_room() at the network layer
keeps the outer header and removes one behind it; once the packet is no
longer encapsulated, the outer flag becomes SKB_GSO_TCP_FIXEDID. ESP
transport mode with crypto offload sets skb->encapsulation but keeps the
IPv4 header and its ID, and BEET mode over IPv4 gives its new header the
ID of the old one, so xfrm_output() copies the inner flag to the outer
one for both. Convert mlx5 and sfc, the two drivers that use the inner
flag.

GRO of an IPv6 TCP stream in an IPv4 tunnel (SIT, or VXLAN over IPv4)
records fixed outer IDs as it does for an IPv4 stream, but
tcp6_gro_complete() never turned that into a flag: set
SKB_GSO_TCP_FIXEDID_OUTER there as tcp4_gro_complete() does. As for an
IPv4 stream, a device without NETIF_F_TSO_MANGLEID then leaves such a
packet to software segmentation.

A tunnel that decapsulates a packet clears skb->encapsulation but leaves
skb->inner_protocol set, and xfrm_output() takes that for an
encapsulated packet. With crypto offload it segments a GSO packet for a
tunnel mode SA before ESP, and segmentation then reads the outer flag
for the only IPv4 header left. The tunnel and transport mode outputs
also keep the inner header offsets they find instead of recording the
packet's own; after fraglist GRO those were never set, and
qdisc_pkt_len_segs_init() drops the ESP packet as SKB_BAD_GSO. Clear
inner_protocol in the crypto offload path for a packet that is not
encapsulated. iptunnel_handle_offloads() leaves the same state on a
packet without offloads, whose inner headers are then also the ones the
mode output records.

Two flags cannot describe a header between the outermost and the
innermost one of a packet with three IPv4 headers: software segmentation
uses SKB_GSO_TCP_FIXEDID for it, as it used SKB_GSO_TCP_FIXEDID_INNER
before. A geneve socket with GRO hints leaves such a nested header
outermost after decapsulation. Its GRO merges only packets whose nested
headers are equal, and segmentation before the decapsulation copies the
nested header into every segment, so geneve sets the outer flag for it
on a TCP packet.

The flowtable's IPIP and IP6IP6 fast path, nf_flow_ip_tunnel_pop(),
removes the outer header without iptunnel_pull_offloads() and keeps the
state of the removed header, with and without this change; that needs a
netfilter fix of its own.

Suggested-by: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v8:
- Copy the inner flag to the outer one in xfrm_output() for BEET mode
  over IPv4 as well: it gives its new header the ID of the old one, and
  segmentation reads the outer flag for that header (Sashiko). The v7
  note that BEET records no inner headers was beside the point.
- geneve sets the outer flag for the nested IPv4 header of a TCP packet
  whatever SKB_GSO_TCP_FIXEDID says: GRO merges only packets with equal nested
  headers, and segmentation before the decapsulation copies the nested
  header into every segment (Sashiko).
- bpf_skb_adjust_room() at the network layer moves the outer flag only
  while skb->encapsulation is set; on a packet that was not
  encapsulated v7 cleared SKB_GSO_TCP_FIXEDID (Sashiko).
- Rebased onto net-next d3b2e59b37b1d.
v7:
- geneve copies SKB_GSO_TCP_FIXEDID to the outer flag instead of setting
  it for every TCP GSO packet, which also reached GSO packets that geneve
  GRO never merged (Sashiko).
- bpf_skb_adjust_room() at the network layer keeps the outer header: move
  the outer flag to SKB_GSO_TCP_FIXEDID once the packet is no longer
  encapsulated, instead of clearing it; the uAPI text says so (Sashiko).
- Copy the inner flag to the outer one in xfrm_output() for transport
  mode only, next to the SKB_GSO_ESP write behind the unclone; BEET mode
  records no inner headers (Sashiko).
- Name the flowtable's tunnel pop in the message (Sashiko).
v6:
- geneve sets the outer flag for the nested IPv4 header that its GRO
  hint decapsulation leaves outermost.
- The comment above the unclone that patch 1 adds names the outer flag
  as well.
v5:
- Clear skb->inner_protocol in the crypto offload path of xfrm_output()
  for a packet that is not encapsulated, so that the tunnel and
  transport mode outputs record its inner headers; v4 only kept such a
  packet out of xfrm_output_gso(), and after fraglist GRO and a
  decapsulation the ESP packet was dropped as SKB_BAD_GSO (Sashiko,
  Willem).
- Rebased onto net-next d5cf954cebe4.
- The flowtable's IPIP and IP6IP6 decapsulation, nf_flow_ip_tunnel_pop(),
  removes the header without iptunnel_pull_offloads() and keeps the
  encapsulation state of the removed header, with and without this
  patch (Sashiko); that is a separate netfilter fix.
v4:
- Set the outer flag in tcp6_gro_complete() for an IPv4 outer header
  with fixed IDs in front of an IPv6 TCP stream (Sashiko).
- Take xfrm_output_gso() for a tunnel mode SA only for a packet that is
  still encapsulated; a decapsulated one kept inner_protocol (Sashiko).
- Target net-next (Paolo), Fixes: tag dropped.
v3:
- Clear SKB_GSO_TCP_FIXEDID_OUTER in iptunnel_handle_offloads() and in
  the BPF LWT encapsulation, where a header goes in front of an
  encapsulated packet (Sashiko).
- Copy the inner flag to the outer one in xfrm_output() for ESP transport
  and BEET mode with crypto offload (Sashiko).
- Name the paths that change the outer flag and the middle-header limit
  in skbuff.h, segmentation-offloads.rst and the message; list the outer
  flag in the bpf_skb_adjust_room() decap flags of the uAPI header
  (Sashiko).
- Wrap lines at 80 columns (NIPA).
v2: https://lore.kernel.org/netdev/f7d096c63c6a0b7a23a4dcea9a3de0915a48ac56.1794139176.git.julius@bairaktaris.de/
v3: https://lore.kernel.org/netdev/7c74b2076dc7dee1d481d39a135e0946d5e04145.1795284858.git.julius@bairaktaris.de/
v4: https://lore.kernel.org/netdev/c9ec995833aac63f552441e4a60bf420a0a52275.1795869698.git.julius@bairaktaris.de/
v6: https://lore.kernel.org/netdev/20261206165742.2696132-3-julius@bairaktaris.de/
v7: https://lore.kernel.org/netdev/20261212162501.3576906-3-julius@bairaktaris.de/
 .../networking/segmentation-offloads.rst      |  8 +++---
 .../net/ethernet/mellanox/mlx5/core/en_rx.c   |  8 ++----
 drivers/net/ethernet/sfc/ef100_tx.c           | 12 +++------
 drivers/net/geneve.c                          |  9 +++++++
 include/linux/netdevice.h                     |  2 +-
 include/linux/skbuff.h                        | 17 +++++++++++-
 include/net/ip_tunnels.h                      |  1 +
 include/uapi/linux/bpf.h                      | 10 +++++++
 net/core/filter.c                             | 27 ++++++++++++++++---
 net/core/lwt_bpf.c                            |  2 ++
 net/ipv4/af_inet.c                            |  9 ++++---
 net/ipv4/ip_tunnel_core.c                     |  2 ++
 net/ipv4/tcp_offload.c                        |  7 +++--
 net/ipv6/tcpv6_offload.c                      |  5 +++-
 net/xfrm/xfrm_output.c                        | 23 ++++++++++++++++
 tools/include/uapi/linux/bpf.h                | 10 +++++++
 16 files changed, 123 insertions(+), 29 deletions(-)

diff --git a/Documentation/networking/segmentation-offloads.rst b/Documentation/networking/segmentation-offloads.rst
index 25a8b7eca847a..45c1703d68b8b 100644
--- a/Documentation/networking/segmentation-offloads.rst
+++ b/Documentation/networking/segmentation-offloads.rst
@@ -49,9 +49,11 @@ The default behavior is to increment the IP ID with every segment.  If the
 GSO type SKB_GSO_TCP_FIXEDID is specified then we will not increment the IP
 ID and all segments will use the same IP ID.
 
-For encapsulated packets, SKB_GSO_TCP_FIXEDID refers only to the outer header.
-SKB_GSO_TCP_FIXEDID_INNER can be used to specify the same for the inner header.
-Any combination of these two GSO types is allowed.
+For encapsulated packets, SKB_GSO_TCP_FIXEDID describes the innermost header
+and SKB_GSO_TCP_FIXEDID_OUTER the outermost header. Any combination of these
+two GSO types is allowed. A header added in front of a packet gets incrementing
+IDs. A header between the outermost and the innermost one has no flag of its
+own; software segmentation uses SKB_GSO_TCP_FIXEDID for it.
 
 If a device has NETIF_F_TSO_MANGLEID set then the IP ID can be ignored when
 performing TSO and we will either increment the IP ID for all frames, or leave
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c b/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c
index d056dca605ce0..04d62909fec10 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c
@@ -1182,12 +1182,8 @@ static void mlx5e_shampo_update_ipv4_tcp_hdr(struct mlx5e_rq *rq, struct iphdr *
 	tcp->check = ~tcp_v4_check(skb->len - tcp_off, ipv4->saddr,
 				   ipv4->daddr, 0);
 	skb_shinfo(skb)->gso_type |= SKB_GSO_TCPV4;
-	if (ntohs(ipv4->id) == rq->hw_gro_data->second_ip_id) {
-		bool encap = rq->hw_gro_data->fk.control.flags & FLOW_DIS_ENCAPSULATION;
-
-		skb_shinfo(skb)->gso_type |= encap ? SKB_GSO_TCP_FIXEDID_INNER :
-						     SKB_GSO_TCP_FIXEDID;
-	}
+	if (ntohs(ipv4->id) == rq->hw_gro_data->second_ip_id)
+		skb_shinfo(skb)->gso_type |= SKB_GSO_TCP_FIXEDID;
 
 	skb->csum_start = (unsigned char *)tcp - skb->head;
 	skb->csum_offset = offsetof(struct tcphdr, check);
diff --git a/drivers/net/ethernet/sfc/ef100_tx.c b/drivers/net/ethernet/sfc/ef100_tx.c
index 03005757c060d..162cfa54f2d04 100644
--- a/drivers/net/ethernet/sfc/ef100_tx.c
+++ b/drivers/net/ethernet/sfc/ef100_tx.c
@@ -201,16 +201,10 @@ static void ef100_make_tso_desc(struct efx_nic *efx,
 	bool outer_csum;
 	u32 paylen;
 
-	if (encap) {
-		if (skb_shinfo(skb)->gso_type & SKB_GSO_TCP_FIXEDID_INNER)
-			mangleid = ESE_GZ_TX_DESC_IP4_ID_NO_OP;
-		if (skb_shinfo(skb)->gso_type & SKB_GSO_TCP_FIXEDID)
-			mangleid_outer = ESE_GZ_TX_DESC_IP4_ID_NO_OP;
-	} else {
-		if (skb_shinfo(skb)->gso_type & SKB_GSO_TCP_FIXEDID)
-			mangleid = ESE_GZ_TX_DESC_IP4_ID_NO_OP;
+	if (skb_shinfo(skb)->gso_type & SKB_GSO_TCP_FIXEDID)
+		mangleid = ESE_GZ_TX_DESC_IP4_ID_NO_OP;
+	if (!encap || (skb_shinfo(skb)->gso_type & SKB_GSO_TCP_FIXEDID_OUTER))
 		mangleid_outer = ESE_GZ_TX_DESC_IP4_ID_NO_OP;
-	}
 
 	if (efx->net_dev->features & NETIF_F_HW_VLAN_CTAG_TX)
 		vlan_enable = skb_vlan_tag_present(skb);
diff --git a/drivers/net/geneve.c b/drivers/net/geneve.c
index 59e22c528b0ed..a9c6a2a00367f 100644
--- a/drivers/net/geneve.c
+++ b/drivers/net/geneve.c
@@ -644,6 +644,15 @@ static int geneve_post_decap_hint(const struct sock *sk, struct sk_buff *skb,
 		/* For IPv4 additionally adjust the nested csum. */
 		csum_replace2(&iph->check, old_len, iph->tot_len);
 		ip_send_check(iph);
+
+		/*
+		 * GRO merges only packets whose nested headers are equal, and
+		 * segmentation before this decapsulation copies the nested
+		 * header into every segment: its ID stays fixed now that it
+		 * is outermost.
+		 */
+		if (skb_shinfo(skb)->gso_type & (SKB_GSO_TCPV4 | SKB_GSO_TCPV6))
+			skb_shinfo(skb)->gso_type |= SKB_GSO_TCP_FIXEDID_OUTER;
 	}
 
 	/* Adjust the nested UDP header len and checksum. */
diff --git a/include/linux/netdevice.h b/include/linux/netdevice.h
index eb88ffa820335..2e060637850a3 100644
--- a/include/linux/netdevice.h
+++ b/include/linux/netdevice.h
@@ -5579,7 +5579,7 @@ static inline bool net_gso_ok(netdev_features_t features, int gso_type)
 {
 	netdev_features_t feature;
 
-	if (gso_type & (SKB_GSO_TCP_FIXEDID | SKB_GSO_TCP_FIXEDID_INNER))
+	if (gso_type & (SKB_GSO_TCP_FIXEDID | SKB_GSO_TCP_FIXEDID_OUTER))
 		gso_type |= __SKB_GSO_TCP_FIXEDID;
 
 	feature = ((netdev_features_t)gso_type << NETIF_F_GSO_SHIFT) & NETIF_F_GSO_MASK;
diff --git a/include/linux/skbuff.h b/include/linux/skbuff.h
index c609cafc7a14e..4ad79de78f03b 100644
--- a/include/linux/skbuff.h
+++ b/include/linux/skbuff.h
@@ -724,9 +724,24 @@ enum {
 
 	/* These indirectly map onto the same netdev feature.
 	 * If NETIF_F_TSO_MANGLEID is set it may mangle both inner and outer IDs.
+	 * SKB_GSO_TCP_FIXEDID describes the innermost IPv4 header and
+	 * SKB_GSO_TCP_FIXEDID_OUTER the outermost one. Adding a header in
+	 * iptunnel_handle_offloads() or with BPF LWT clears the outer flag, and
+	 * so does removing one in iptunnel_pull_offloads() or in
+	 * bpf_skb_adjust_room() with BPF_ADJ_ROOM_MAC and a
+	 * BPF_F_ADJ_ROOM_DECAP_L4_* or BPF_F_ADJ_ROOM_DECAP_IPXIP* flag;
+	 * with BPF_ADJ_ROOM_NET, which keeps the outer header, that moves it
+	 * to SKB_GSO_TCP_FIXEDID once the packet is no longer encapsulated.
+	 * xfrm_output() sets it from the inner flag for ESP transport mode
+	 * offload, which keeps the header, and for BEET mode over IPv4, which
+	 * keeps its ID.
+	 * Software segmentation uses SKB_GSO_TCP_FIXEDID for any header in
+	 * between. geneve sets the outer flag for the nested header that its
+	 * GRO hint decapsulation leaves outermost, whose ID GRO and
+	 * segmentation keep fixed.
 	 */
 	SKB_GSO_TCP_FIXEDID = 1 << 30,
-	SKB_GSO_TCP_FIXEDID_INNER = 1 << 31,
+	SKB_GSO_TCP_FIXEDID_OUTER = 1 << 31,
 };
 
 #if BITS_PER_LONG > 32
diff --git a/include/net/ip_tunnels.h b/include/net/ip_tunnels.h
index 87046ba50d45b..9881fcf57b6c1 100644
--- a/include/net/ip_tunnels.h
+++ b/include/net/ip_tunnels.h
@@ -667,6 +667,7 @@ static inline int iptunnel_pull_offloads(struct sk_buff *skb)
 			return err;
 		skb_shinfo(skb)->gso_type &= ~(NETIF_F_GSO_ENCAP_ALL >>
 					       NETIF_F_GSO_SHIFT);
+		skb_shinfo(skb)->gso_type &= ~SKB_GSO_TCP_FIXEDID_OUTER;
 	}
 
 	skb->encapsulation = 0;
diff --git a/include/uapi/linux/bpf.h b/include/uapi/linux/bpf.h
index 6840ca5b923bf..701cc4d006479 100644
--- a/include/uapi/linux/bpf.h
+++ b/include/uapi/linux/bpf.h
@@ -3120,6 +3120,16 @@ union bpf_attr {
  *		removed from the packet. This handles cases where all tunnel
  *		layers have been decapsulated.
  *
+ *		SKB_GSO_TCP_FIXEDID_OUTER describes the outer IPv4 header.
+ *		**BPF_F_ADJ_ROOM_DECAP_L4_GRE**,
+ *		**BPF_F_ADJ_ROOM_DECAP_L4_UDP**,
+ *		**BPF_F_ADJ_ROOM_DECAP_IPXIP4** and
+ *		**BPF_F_ADJ_ROOM_DECAP_IPXIP6** clear it with
+ *		**BPF_ADJ_ROOM_MAC**, which removes that header.
+ *		**BPF_ADJ_ROOM_NET** keeps it, and once skb->encapsulation is
+ *		cleared it moves to SKB_GSO_TCP_FIXEDID, which then describes
+ *		the outer header.
+ *
  * 		A call to this helper is susceptible to change the underlying
  * 		packet buffer. Therefore, at load time, all checks on pointers
  * 		previously done by the verifier are invalidated and must be
diff --git a/net/core/filter.c b/net/core/filter.c
index 0b53d44f6f26d..fed64b92c2a0e 100644
--- a/net/core/filter.c
+++ b/net/core/filter.c
@@ -3793,7 +3793,7 @@ static void bpf_skb_clear_encap(struct sk_buff *skb, u32 off)
 }
 
 static int bpf_skb_net_shrink(struct sk_buff *skb, u32 off, u32 len_diff,
-			      u64 flags)
+			      u32 mode, u64 flags)
 {
 	bool decap = flags & BPF_F_ADJ_ROOM_DECAP_L3_MASK;
 	int ret;
@@ -3866,14 +3866,35 @@ static int bpf_skb_net_shrink(struct sk_buff *skb, u32 off, u32 len_diff,
 		/* Clear encapsulation flag only when no tunnel GSO flags remain */
 		if (flags & (BPF_F_ADJ_ROOM_DECAP_L4_MASK |
 			     BPF_F_ADJ_ROOM_DECAP_IPXIP_MASK)) {
+			bool outer_fixedid = shinfo->gso_type &
+					     SKB_GSO_TCP_FIXEDID_OUTER;
+
+			/*
+			 * The outer flag describes the outer header, which
+			 * only BPF_ADJ_ROOM_MAC removes. BPF_ADJ_ROOM_NET keeps
+			 * it, and it is the header SKB_GSO_TCP_FIXEDID
+			 * describes once the packet is no longer encapsulated.
+			 */
+			if (mode == BPF_ADJ_ROOM_MAC)
+				shinfo->gso_type &= ~SKB_GSO_TCP_FIXEDID_OUTER;
 			if (!(shinfo->gso_type & (SKB_GSO_UDP_TUNNEL |
 						  SKB_GSO_UDP_TUNNEL_CSUM |
 						  SKB_GSO_GRE |
 						  SKB_GSO_GRE_CSUM |
 						  SKB_GSO_IPXIP4 |
 						  SKB_GSO_IPXIP6 |
-						  SKB_GSO_ESP)))
+						  SKB_GSO_ESP))) {
+				if (mode == BPF_ADJ_ROOM_NET &&
+				    skb->encapsulation) {
+					shinfo->gso_type &=
+						~(SKB_GSO_TCP_FIXEDID |
+						  SKB_GSO_TCP_FIXEDID_OUTER);
+					if (outer_fixedid)
+						shinfo->gso_type |=
+							SKB_GSO_TCP_FIXEDID;
+				}
 				bpf_skb_clear_encap(skb, off);
+			}
 		}
 
 		/* Header must be checked, and gso_segs recomputed. */
@@ -4024,7 +4045,7 @@ BPF_CALL_4(bpf_skb_adjust_room, struct sk_buff *, skb, s32, len_diff,
 			 !skb_is_gso(skb))))
 		return -ENOTSUPP;
 
-	ret = shrink ? bpf_skb_net_shrink(skb, off, len_diff_abs, flags) :
+	ret = shrink ? bpf_skb_net_shrink(skb, off, len_diff_abs, mode, flags) :
 		       bpf_skb_net_grow(skb, off, len_diff_abs, flags);
 	if (!ret && !(flags & BPF_F_ADJ_ROOM_NO_CSUM_RESET))
 		__skb_reset_checksum_unnecessary(skb);
diff --git a/net/core/lwt_bpf.c b/net/core/lwt_bpf.c
index 484cd3b53dead..a7d6fda69f60a 100644
--- a/net/core/lwt_bpf.c
+++ b/net/core/lwt_bpf.c
@@ -585,6 +585,8 @@ static int handle_gso_type(struct sk_buff *skb, unsigned int gso_type,
 	struct skb_shared_info *shinfo = skb_shinfo(skb);
 
 	gso_type |= SKB_GSO_DODGY;
+	/* The outer flag described the header below the new one. */
+	shinfo->gso_type &= ~SKB_GSO_TCP_FIXEDID_OUTER;
 	shinfo->gso_type |= gso_type;
 	skb_decrease_gso_size(shinfo, encap_len);
 	shinfo->gso_segs = 0;
diff --git a/net/ipv4/af_inet.c b/net/ipv4/af_inet.c
index 5d03a9149b40f..c4541c924aafe 100644
--- a/net/ipv4/af_inet.c
+++ b/net/ipv4/af_inet.c
@@ -1404,10 +1404,13 @@ struct sk_buff *inet_gso_segment(struct sk_buff *skb,
 
 	segs = ERR_PTR(-EPROTONOSUPPORT);
 
-	fixedid = !!(skb_shinfo(skb)->gso_type & (SKB_GSO_TCP_FIXEDID << encap));
-
-	if (!skb->encapsulation || encap)
+	if (!skb->encapsulation || encap) {
 		udpfrag = !!(skb_shinfo(skb)->gso_type & SKB_GSO_UDP);
+		fixedid = !!(skb_shinfo(skb)->gso_type & SKB_GSO_TCP_FIXEDID);
+	} else {
+		fixedid = !!(skb_shinfo(skb)->gso_type &
+			     SKB_GSO_TCP_FIXEDID_OUTER);
+	}
 
 	ops = rcu_dereference(inet_offloads[proto]);
 	if (likely(ops && ops->callbacks.gso_segment)) {
diff --git a/net/ipv4/ip_tunnel_core.c b/net/ipv4/ip_tunnel_core.c
index 6c2855adff289..dbf6bbf251143 100644
--- a/net/ipv4/ip_tunnel_core.c
+++ b/net/ipv4/ip_tunnel_core.c
@@ -193,6 +193,8 @@ int iptunnel_handle_offloads(struct sk_buff *skb,
 		err = skb_header_unclone(skb, GFP_ATOMIC);
 		if (unlikely(err))
 			return err;
+		/* The outer flag described the header below the new one. */
+		skb_shinfo(skb)->gso_type &= ~SKB_GSO_TCP_FIXEDID_OUTER;
 		skb_shinfo(skb)->gso_type |= gso_type_mask;
 		return 0;
 	}
diff --git a/net/ipv4/tcp_offload.c b/net/ipv4/tcp_offload.c
index 527313547091a..721ccf3973cae 100644
--- a/net/ipv4/tcp_offload.c
+++ b/net/ipv4/tcp_offload.c
@@ -463,6 +463,8 @@ INDIRECT_CALLABLE_SCOPE int tcp4_gro_complete(struct sk_buff *skb, int thoff)
 {
 	const u16 offset = NAPI_GRO_CB(skb)->network_offsets[skb->encapsulation];
 	const struct iphdr *iph = (struct iphdr *)(skb->data + offset);
+	const u8 fixedid = NAPI_GRO_CB(skb)->ip_fixedid;
+	const u8 encap = skb->encapsulation;
 	struct tcphdr *th = tcp_hdr(skb);
 
 	if (unlikely(NAPI_GRO_CB(skb)->is_flist)) {
@@ -480,9 +482,10 @@ INDIRECT_CALLABLE_SCOPE int tcp4_gro_complete(struct sk_buff *skb, int thoff)
 	th->check = ~tcp_v4_check(skb->len - thoff, iph->saddr,
 				  iph->daddr, 0);
 
-	BUILD_BUG_ON(SKB_GSO_TCP_FIXEDID << 1 != SKB_GSO_TCP_FIXEDID_INNER);
+	/* Bit 0 of ip_fixedid is the outermost header, bit 1 the inner one. */
 	skb_shinfo(skb)->gso_type |= SKB_GSO_TCPV4 |
-			(NAPI_GRO_CB(skb)->ip_fixedid * SKB_GSO_TCP_FIXEDID);
+		(((fixedid >> encap) & 1) * SKB_GSO_TCP_FIXEDID) |
+		((fixedid & encap) * SKB_GSO_TCP_FIXEDID_OUTER);
 
 	tcp_gro_complete(skb);
 	return 0;
diff --git a/net/ipv6/tcpv6_offload.c b/net/ipv6/tcpv6_offload.c
index d1c0b1889d8bc..99810bfc0daf4 100644
--- a/net/ipv6/tcpv6_offload.c
+++ b/net/ipv6/tcpv6_offload.c
@@ -99,7 +99,10 @@ static __always_inline int tcp6_gro_complete(struct sk_buff *skb, int thoff)
 
 	th->check = ~tcp_v6_check(skb->len - thoff, &iph->saddr,
 				  &iph->daddr, 0);
-	skb_shinfo(skb)->gso_type |= SKB_GSO_TCPV6;
+	/* Only an IPv4 outer header sets bit 0 of ip_fixedid. */
+	skb_shinfo(skb)->gso_type |= SKB_GSO_TCPV6 |
+		((NAPI_GRO_CB(skb)->ip_fixedid & skb->encapsulation) *
+		 SKB_GSO_TCP_FIXEDID_OUTER);
 
 	tcp_gro_complete(skb);
 	return 0;
diff --git a/net/xfrm/xfrm_output.c b/net/xfrm/xfrm_output.c
index fc3825b5500a4..63886ceb55b1c 100644
--- a/net/xfrm/xfrm_output.c
+++ b/net/xfrm/xfrm_output.c
@@ -795,6 +795,7 @@ int xfrm_output(struct sock *sk, struct sk_buff *skb)
 	secpath_reset(skb);
 
 	if (xfrm_dev_offload_ok(skb, x)) {
+		bool encap = skb->encapsulation;
 		struct sec_path *sp;
 
 		sp = secpath_set(skb);
@@ -808,6 +809,15 @@ int xfrm_output(struct sock *sk, struct sk_buff *skb)
 		sp->xvec[sp->len++] = x;
 		xfrm_state_hold(x);
 
+		/*
+		 * inner_protocol is only valid on an encapsulated skb: a tunnel
+		 * that decapsulated the packet leaves it set, and so does
+		 * iptunnel_handle_offloads() on a packet without offloads.
+		 * Clear it, so that the tunnel and transport mode outputs
+		 * record this packet's inner headers.
+		 */
+		if (!encap)
+			skb->inner_protocol = 0;
 		xfrm_get_inner_ipproto(skb, x);
 		skb->encapsulation = 1;
 
@@ -823,6 +833,19 @@ int xfrm_output(struct sock *sk, struct sk_buff *skb)
 			err = xfrm_skb_check_space(skb);
 			if (err)
 				goto error;
+			/*
+			 * Transport mode keeps the IPv4 header, and BEET mode
+			 * over IPv4 gives its new header the ID of the old one,
+			 * so the header that SKB_GSO_TCP_FIXEDID describes is
+			 * the outer one as well.
+			 */
+			if (!encap &&
+			    (x->props.mode == XFRM_MODE_TRANSPORT ||
+			     (x->props.mode == XFRM_MODE_BEET &&
+			      x->props.family == AF_INET)) &&
+			    (skb_shinfo(skb)->gso_type & SKB_GSO_TCP_FIXEDID))
+				skb_shinfo(skb)->gso_type |=
+					SKB_GSO_TCP_FIXEDID_OUTER;
 			skb_shinfo(skb)->gso_type |= SKB_GSO_ESP;
 			goto out;
 		}
diff --git a/tools/include/uapi/linux/bpf.h b/tools/include/uapi/linux/bpf.h
index 6840ca5b923bf..701cc4d006479 100644
--- a/tools/include/uapi/linux/bpf.h
+++ b/tools/include/uapi/linux/bpf.h
@@ -3120,6 +3120,16 @@ union bpf_attr {
  *		removed from the packet. This handles cases where all tunnel
  *		layers have been decapsulated.
  *
+ *		SKB_GSO_TCP_FIXEDID_OUTER describes the outer IPv4 header.
+ *		**BPF_F_ADJ_ROOM_DECAP_L4_GRE**,
+ *		**BPF_F_ADJ_ROOM_DECAP_L4_UDP**,
+ *		**BPF_F_ADJ_ROOM_DECAP_IPXIP4** and
+ *		**BPF_F_ADJ_ROOM_DECAP_IPXIP6** clear it with
+ *		**BPF_ADJ_ROOM_MAC**, which removes that header.
+ *		**BPF_ADJ_ROOM_NET** keeps it, and once skb->encapsulation is
+ *		cleared it moves to SKB_GSO_TCP_FIXEDID, which then describes
+ *		the outer header.
+ *
  * 		A call to this helper is susceptible to change the underlying
  * 		packet buffer. Therefore, at load time, all checks on pointers
  * 		previously done by the verifier are invalidated and must be
-- 
2.53.0

