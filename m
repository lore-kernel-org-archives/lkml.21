Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797783174;
	b=1gYhMngp55hIokOo2FFTFrHpJzRLE8UPc/juNloNc6MrNSQ3wEvH1V/I/EtFMeLzl4Ww
	 GlqPAgGk/E/8/mHxKsG0VZSlZtj3rUNEDSIok/CcuLIyVL9z1XAXsXdVO2rdbYmOr6wm+
	 2Z6XGsSfCKEDHEVDsEwlNlrR9E35ODZ4/Em2dtpfTp7qYnZXis+KQlpyOAIeDV+LB4dNf
	 Mx/VEtvWbKLWqxHPl+JTHwFS3pFNyw7mYbkVtUxvVaoGN2WZ9HUd81+sJ9zjZA3NqaObv
	 n9DaFpczVHI81IEkD4Du3qoraH73DgwkVyN6kyZrl/7032CCsKUcsODQQUWQGNJ6SNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797783174;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dEeRuagjGnx2tPJ353dBfRXFCAiMDAvG3NlnlC4ezN0=;
	b=zK6B0AEfniCwDf1zJiVn3fUYf3j3Nd/k3X+FOANPC3XVDV31+HrIUKuUZ0OeenRUXtgi
	 d0ACuwU3A3QnnooOEf59RYglbFxg0xDvW9tJ/9lWmY+5tRh4hUzdmvji7xtxEMOo1z5pp
	 cmlGlbpA6hMwoEf1D6f+oaY9vHTXjyKQcA9QUBQOzidBrwsQgpptagCF06BYB4EN6WSwN
	 3JY8nDksyO38HdwSHR+P41/kI4GWM1jSStBHA+lc9PuBUPOnO8Bx+YK9ZMeN3jBzLnrAR
	 e28CTxysP31aNYnpaLTGJ7bU2JTRHAgUR+cyPe12ASXwZ++Wrc7ty7durigh0WaM5WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c1Lpefy3;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA90F606A325
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 16:12:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA90F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c1Lpefy3
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b589050416so3787947c88.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 08:12:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797783173; x=1798387973; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dEeRuagjGnx2tPJ353dBfRXFCAiMDAvG3NlnlC4ezN0=;
        b=c1Lpefy3tsu8DOyPunBS4xUrmUt2b1DAO5x+DmMcbfOpYDVmpHOTFdTcl257f9KP7G
         cPX/8d5mXEYoiwmHDYXOgB3FoXsK6DjQb6+V2FJwe4CRHsIo0sxKVv0XzW/3cvjRtmv8
         0n7ZnnUdAg1AMVwZ2SG7QWM/8t3cJMEgEXPswuzhXf0ltFqYMFs0oP9Jl8zqyJKJiuE7
         7Poif5l+y5D6Ql5hVlID/LQ/72XT1P9OyyweLxc3WAApU+ZJW6QWopHhSBtdTuuDpj9t
         Jw6dS4WVPDpNgvXxEgFJlb/ByZLLQK/gBd7db/rXeqxo3Uu+7J3KVh8zgpc+s8pHy8G1
         301Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797783173; x=1798387973;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dEeRuagjGnx2tPJ353dBfRXFCAiMDAvG3NlnlC4ezN0=;
        b=xz7R0cqkk/QKaTibsatt8wxDoQyTPb/hyfaOYNzhlcVtMJeoZ+BRSUyuy2bZ1R8ujq
         i1rt5Erg/EnroJzIwnHOGm1qn5TqAaPLb/4e8p8aL8pgpWqI8pA23J2bZftow4LTQTn+
         HhsGNn82nckMFMDd/q7ejpSTD3pNm6wgBEAqBd4VHeoBo17veusm0uRdrKoGcevdNoui
         D2iisYvMRiHRK4aP+E8U/57rillgcwb5QO/wzuhLG6XgjcdEJJNJbAdPzrc9eDRv+FEA
         TJd4Z0sPcK90pwIK3vC7Yv03TC68a6oglrK9aqz8WNsCQCSs3ZrIGCnxOI2mEoMYSvTc
         zrVg==
X-Forwarded-Encrypted: i=1; AL+hErEGuvSI1AMoghScJphKkKHKaYyFsp5L6h3UE6nAG9oVtX2FguzDBGG/yiI732smA4ygsPHSPLyFX/gJJYg=@vger.kernel.org
X-Gm-Message-State: AB4q+uErKyMwatWy13r0qj6WAxZeJzwWEhlT0/JPfsPUzcgggcYJ4yhd
	dWjHVwqeKilXDRIoGKLpTXnbxAkYNb9fsNc6Qq0Wn1owmBIkF/De8+oB
X-Gm-Gg: AZFdTZd4a9mvtNcDH/AaA5YKgjsSXVroJWruyre/pM88izjWKh17AlbC76DiF98hfSz
	jPQsGrjfPphp15Fyhmxj9OBanwFYV+dpejQPJRxGUPTXCTDVVuiQqIudo76Dvm8E0Gg/5vPGv+D
	Jh+byuvCxvRhHF8dpWi2QWTzdHdTpZ913pkXdNbMmzYHGuvzHvjKECqw0jwqz1yD+rl6MMg6N+z
	rX1YRZA+86k6yLp19cXmyAo2DSVFZJwDfTxDFfc6oZG9RAX38uqLRKey1Q1kqk+C0iOz1lOp4RX
	V49nwdNPXfmAxQNzOJBSgSaH1njR2S1T05KWxo5Cg/ouA4CIZaHc1CMDw1Spnyixau0GlgToal1
	bBo0IY5E79O+mj3lR2+vuH+9zHYT1ZIMQY4/rSSfzimRJJWVO9nfOejI2ojU5iPh6sMe2qKo1Mw
	YkIC/C9xdEyM0YbxiTW26Da/ZpZhJVFwJO8ksX+1TgYg1cPB1nkUrmlNXsXgZ3LorWxfFVdZrO5
	91GajuspdCmL8zhz8qExjG6OlOOi/ibLdVp4zhpu4dXp7XOsPL0BNLppluCTtum5l8GMQqvBegw
	EqSZYBhT4qd/a+iexa7Z8iBVWSIFKJAnPVDTR6yNCAx9l4SvnR1GjNBRNz3cYXoFLyHmTYkB6lY
	jw7I5zdRbVkf/znx3RnPk7N4=
X-Received: by 2002:a05:7022:ea24:b0:1bb:de30:194b with SMTP id a92af1059eb24-1c14ff01c7cmr5900636c88.13.1797783172889;
        Sun, 20 Dec 2026 08:12:52 -0800 (PST)
Received: from Terra.tail0ac356.ts.net ([198.176.50.208])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm15803767c88.12.2026.12.20.08.12.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 08:12:52 -0800 (PST)
From: Weiming Shi <bestswngs@gmail.com>
To: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Xiang Mei <xmei5@asu.edu>,
	Weiming Shi <bestswngs@gmail.com>,
	stable@vger.kernel.org,
	co+388b6aaeaf83499b@bugs.sh
Subject: [PATCH net] net: neighbour: reject invalid skb network offset before __skb_pull()
Date: Sun, 20 Dec 2026 05:27:02 -0800
Message-ID: <20261220132659.75794-4-bestswngs@gmail.com>
X-Mailer: git-send-email 2.56.1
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

neigh_resolve_output() and neigh_connected_output() pass
skb_network_offset(skb), a signed int, directly to __skb_pull(), which
takes an unsigned int length. When LL_RESERVED_SPACE(dev) exceeds
U16_MAX (for example on a netkit device created with
IFLA_NETKIT_HEADROOM = 65535 under userns CAP_NET_ADMIN),
skb_reset_network_header() truncates the 16-bit skb->network_header
offset, leaving skb_network_offset(skb) negative (-65536). __skb_pull()
converts that to 0xffff0000 and moves skb->data ~4 GiB past skb->head
before dev_hard_header() writes the link-layer header out of bounds:

  BUG: unable to handle page fault for address: ffffed1040930001
  Oops: Oops: 0000 [#1] SMP KASAN NOPTI
  RIP: 0010:eth_header (net/ethernet/eth.c:86)
  Call Trace:
   neigh_resolve_output (net/core/neighbour.c:1632)
   ip_finish_output2 (include/net/neighbour.h:554 net/ipv4/ip_output.c:236)
   ip_output (include/linux/netfilter.h:314 net/ipv4/ip_output.c:437)
   ip_send_skb (include/net/dst.h:471 net/ipv4/ip_output.c:131 net/ipv4/ip_output.c:1536)
   udp_send_skb (net/ipv4/udp.c:1212)
   udp_sendmsg (net/ipv4/udp.c:1494)
   __sys_sendto (net/socket.c:798 net/socket.c:816 net/socket.c:2281)
   __x64_sys_sendto (net/socket.c:2288 net/socket.c:2284)
   do_syscall_64 (arch/x86/entry/syscall_64.c:61 arch/x86/entry/syscall_64.c:89)
   entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)
  Kernel panic - not syncing: Fatal exception

Validate that skb_network_header(skb) lies within the linear data region
before pulling in neigh_resolve_output() and neigh_connected_output(),
dropping malformed skbs with -EINVAL and SKB_DROP_REASON_NEIGH_HH_FILLFAIL
(device paths that allow oversized headroom need their own fixes). Found
with LLM-assisted review, reproduced on an unmodified kernel in QEMU, and
tested against IPv4/IPv6 reproducers and tools/testing/selftests/net
neighbour and FIB selftests.

Fixes: 1a37e412a022 ("net: Use 16bits for *_headers fields of struct skbuff")
Cc: stable@vger.kernel.org
Reported-by: <co+388b6aaeaf83499b@bugs.sh>
Signed-off-by: Weiming Shi <bestswngs@gmail.com>
---
 net/core/neighbour.c | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/net/core/neighbour.c b/net/core/neighbour.c
index ae2db3912454..fe6e485f709c 100644
--- a/net/core/neighbour.c
+++ b/net/core/neighbour.c
@@ -1614,10 +1614,22 @@ static void neigh_hh_init(struct neighbour *n)
 
 /* Slow and careful. */
 
+static bool neigh_network_offset_valid(const struct sk_buff *skb)
+{
+	const unsigned char *nh = skb_network_header(skb);
+
+	return skb->data >= skb->head && nh >= skb->data &&
+	       nh <= skb_end_pointer(skb) && skb->len >= skb->data_len &&
+	       (size_t)(nh - skb->data) <= skb_headlen(skb);
+}
+
 int neigh_resolve_output(struct neighbour *neigh, struct sk_buff *skb)
 {
 	int rc = 0;
 
+	if (unlikely(!neigh_network_offset_valid(skb)))
+		goto out_kfree_skb;
+
 	if (!neigh_event_send(neigh, skb)) {
 		int err;
 		struct net_device *dev = neigh->dev;
@@ -1627,6 +1639,8 @@ int neigh_resolve_output(struct neighbour *neigh, struct sk_buff *skb)
 			neigh_hh_init(neigh);
 
 		do {
+			if (unlikely(!neigh_network_offset_valid(skb)))
+				goto out_kfree_skb;
 			__skb_pull(skb, skb_network_offset(skb));
 			seq = read_seqbegin(&neigh->ha_lock);
 			err = dev_hard_header(skb, dev, ntohs(skb->protocol),
@@ -1655,6 +1669,10 @@ int neigh_connected_output(struct neighbour *neigh, struct sk_buff *skb)
 	int err;
 
 	do {
+		if (unlikely(!neigh_network_offset_valid(skb))) {
+			err = -EINVAL;
+			break;
+		}
 		__skb_pull(skb, skb_network_offset(skb));
 		seq = read_seqbegin(&neigh->ha_lock);
 		err = dev_hard_header(skb, dev, ntohs(skb->protocol),

base-commit: a970e67a3d506df5cde346100bfa6a81ff32ca72
-- 
2.56.1

