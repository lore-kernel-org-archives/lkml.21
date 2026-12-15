Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342185;
	b=Z98JDjrd2vb/B1s12pewqUuyBmAGXvGyCz7iBNoKOQwLy1nU53cW6RUgZauDKwdzWuGH
	 agqncju/XV5HPZlPaLtxjPNUMCkEPCXEwRd7+Cf61ZZEtThzj66zaJSUPu7ulqlYLmNKW
	 KZy2vi9rR4lyttDevlZ8c+aPbeRD0RU9pkTnkxAyUnVQwrUehonci/5QtGTKssrM9KFZ4
	 GuJuYW01mRAl4BXoLgnFyY5YbYEszDzz7DKg3nTNQuXBDD4RBUto+hoqb6F7QVrBD6o7Q
	 7OWcZMhwnjkpQpVBNTjwuxXJFdD0udeJXegKuTcuSyHYfn2PVS/LzGY/Vm5b5Ph3SOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342185;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0Iq7JK20rgrLZ02Vopnv0TnxDR572FmcT2voiPjjofI=;
	b=rrf4H2QFMt4n9SbaEcDc/S3VPpEsCZwOVTOXwrNL08v3Upm696gHmf5c/DGM26NEsvIn
	 T/dFVpUFWaBCJpjfDsddnkgnTBQZtIstzK3pQ4CVXgJm4FQ8MFKIoCCWGHxpbbBBiQccG
	 5lmH+9UuaLRyLvHVY1Hr1b02yZKaD1ZG7jZJwnuiaOJzjKxOMA7RfnJzqn6J2UHh8GYg4
	 lBpEzY3D3Fyzb+oYy7CTBbh3rYNY5RdpWLtqe2LCwRVyFczU3IyZHsb+SwVMXcZ4uGqGI
	 eCH/QMQOn7+JjfyGhxFFlmezFtmxA/6XhTkmfcS9tz/tYvvDSlXDzLmzgw/huhmURRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudlinux.com;
	spf=pass smtp.mailfrom=cloudlinux.com;
	dkim=pass header.d=cloudlinux.com header.i=@cloudlinux.com header.a=rsa-sha256 header.s=google header.b=ZHJOjtnS;
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AED27606A326
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:43:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AED27606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cloudlinux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudlinux.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cloudlinux.com header.i=@cloudlinux.com header.a=rsa-sha256 header.s=google header.b=ZHJOjtnS
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-ce14e1622d4so318590a12.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 05:43:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudlinux.com; s=google; t=1797342184; x=1797946984; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0Iq7JK20rgrLZ02Vopnv0TnxDR572FmcT2voiPjjofI=;
        b=ZHJOjtnSxtHgHaSewHc9TGsEWxxcz4auQ+MM9MGV5tumY8n/o7U6/QBRsm+dTwh2b4
         qhyEfo4hIAmYcb63HMLc2CKqzkGUruXYQrpXvEZjSehOy7at1R4QbvAuxFN50C5CkYNi
         CeB/mQ6O473xYMNco64PLPappEJzfbvJi6+c9MOjfow8pBvra4Ndrz1Fq23A49mfnaOd
         SSBG0tg1yqzKTpAjXSnqSUovHCdWcX/WY1jSMUmvr1wI7y096zPT1xmM0AytuMNDfuuM
         jksyVMvJSMQJi9ow7yND/K5QpLg/61zHqmA6s8BCIJ+waOsgI6x9QOL8ih5XanKvNsPI
         InfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797342184; x=1797946984;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0Iq7JK20rgrLZ02Vopnv0TnxDR572FmcT2voiPjjofI=;
        b=w94n44b2VkdtWMBvPgpFz/Fa4h8llse3Y49c2/C+cMUoC+C0s5in0qXVqH+45JZRJG
         EKSYlb3Y1hrCKYFH58+Z7Udu/IcUOzq+5r5geq0o4rH9xmQTyY87XVVVzTFr/z+H6Lw8
         AkQhHuZeeJG6chDp16GZ1iVuI/0TZOBkG8F7QJDBgwqVkeXhiVLGej07GDURyUynTZou
         8VEZi81ZYBVqU0nM4Z/MLPL2TIUIhykWNdQECoChpvAAAwnUEehVP+fUw3Fk2hJpLRQC
         tkB3KTt7bsU83Wua/C3iWprFL2kG/x9fCoJwvDKn+g+BONHqFA4XUnrI6cx8g7yWJkhJ
         nPQA==
X-Forwarded-Encrypted: i=1; AL+hErEQ62Ocb55SLEuGjHglnEB3TfVoea6ntvyIjR56Oi6xMwK6zKlNbLW/01LQwtz58zHETSjGUXxhyGO5JdU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGyUfric18/SNQMiz0Hq2VIaTYyJ3Xb7oAFoarGXdp8YvmdegC6
	SkB3GXsXJ3/yHCldwU65EAahzF3he7SkNxhicvr5Wb9Kd+RCIQL44xjzcSdRyNnrB9g=
X-Gm-Gg: AZFdTZcJYFnqnq0GKgAI4m1LmzCLxg8Qq05BnI4sVCied3u3liJ/1+qYG2kh2TVo0hw
	lCxG+tax/kLV1s/YSc/5i/IRhogwI9ZM36QjUzJMdtxjTaQEiMevpoBz1pc18u9Yx2YyB/MsGjD
	wHn7zUsWo4ID/pY4RHFRWLPNCIo1IB/uyf4ohCVNlEFzx1GdSoaJvd7bkzAf5nOQaEC63HISN4/
	a7NlqS399WGg9SoVKjNYGP9odXpmYheI8zIbvm59CP04+MDembIJefGLFXtHDdwFSKof44gUrPe
	aCxBXTMB4bFHNQ4lDiZM87sdwfQM9vR0YHWeiiCRIa569sAN4iJFNLOEDLNCGSgBVmUm3Yq4/PM
	Y/FbvcrsxgkLm3AXzqo9Mxx7eJTbBP/SvKnJcLBiwZK3AcKw8q2LTnpaVXkWd+Gqk6p+tI5Q0R8
	u6ImuLeM0qONJOsc62zNM1OGqUsoNrokE7BVJKPw0R/BvPmVsg+OLUJSc3JFPz5/YUV0TK2EJ7Y
	vRPyUa8xw447V23rtCmHTtOXgTnv3YSg+aKL+QtDeeUj61RNInEAlHFe7oNYomWLUSGPEB9y/Es
	7wevE5yC71hp5dM5bcvZr9CinPULAmf7fI2L3HQaw6DY
X-Received: by 2002:a05:6a21:ed13:b0:3e1:9071:acb6 with SMTP id adf61e73a8af0-42341a253f9mr9329704637.46.1797342184067;
        Tue, 15 Dec 2026 05:43:04 -0800 (PST)
Received: from rmustafin-laptop ([2001:fd8:c304:de00:4b07:c31d:c6c8:dac4])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3c8462575sm1716639a12.23.2026.12.15.05.43.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:43:03 -0800 (PST)
From: Rustam Mustafin <rmustafin@cloudlinux.com>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>
Cc: Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Rustam Mustafin <rmustafin@cloudlinux.com>,
	stable@vger.kernel.org
Subject: [PATCH ipsec v4 1/2] xfrm: use the frame's own socket in the too big checks
Date: Tue, 15 Dec 2026 20:42:55 +0700
Message-ID: <20261215134256.1953484-1-rmustafin@cloudlinux.com>
X-Mailer: git-send-email 2.52.0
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

When a frame is too big for an IPv6 tunnel mode bundle, __xfrm6_output()
checks sk, but xfrm_local_error() then dereferences skb->sk. A UDP tunnel
such as vxlan passes its own socket as sk, while a frame it forwards has
no skb->sk:

  Oops: general protection fault, probably for non-canonical address
  0xdffffc0000000002: 0000 [#1] SMP KASAN NOPTI
  KASAN: null-ptr-deref in range [0x0000000000000010-0x0000000000000017]
  RIP: 0010:xfrm_local_error+0x92/0x190
  Call Trace:
   <IRQ>
   xfrm6_output+0x599/0xae0
   udp_tunnel6_xmit_skb+0x713/0xd90
   vxlan_xmit_one+0x1ebc/0x3490
   vxlan_xmit+0x1369/0x6540
   dev_hard_start_xmit+0xe3/0x5b0
   __dev_queue_xmit+0x18e7/0x3550
   ip6_output+0x360/0xec0
   ip6_forward+0x1573/0x35c0

Call xfrm_local_error() only when the frame has its own socket. A
forwarded frame then reaches ip6_fragment(), which sends an ICMPv6 Packet
Too Big. Callers that pass a NULL sk, such as ip6_tunnel, are not
affected.

Call xfrm6_local_rxpmtu() only when sk is the frame's own socket. Before,
if the tunnel socket had IPV6_DONTFRAG set, a forwarded frame was silently
dropped, and a local sender could get the tunnel endpoint address.

Found by an AI code review agent. Reproduced with KASAN on an unmodified
kernel by forwarding a frame through vxlan over an IPv6 ESP tunnel. With
the fix the reproducer no longer oopses and the xfrm selftests pass.

Fixes: 1620c88887b1 ("xfrm: Fix the usage of skb->sk")
Cc: stable@vger.kernel.org
Signed-off-by: Rustam Mustafin <rmustafin@cloudlinux.com>
---

Notes:
    Assisted by Claude Opus 5.5 (claude-opus-5-5).
    
    v4:
    - take the IPV6_DONTFRAG path only when sk is the frame's own socket. The
      skb_to_full_sk(skb) check in v3 could report the tunnel endpoint address
      to the sender.
    - keep the sk check before xfrm_local_error(). Without it, as in v3, a
      sender through ip6_tunnel could get no error at all.
    - add a selftest for the vxlan case (2/2)
    v3: https://lore.kernel.org/all/20261207141707.927138-1-rmustafin@cloudlinux.com/
    v3: add how the bug was found
    v2: https://lore.kernel.org/all/20261123104236.4179425-1-rmustafin@cloudlinux.com/
    v2: also use skb_to_full_sk(skb) for the IPV6_DONTFRAG test, as the
    review of v1 suggested; drop the code comment.
    v1: https://lore.kernel.org/all/20261114125552.1319352-1-rmustafin@cloudlinux.com/
    
    Tested with KASAN on 36727e33dc6a: a frame forwarded through vxlan over
    IPv6 ESP oopses without the patch and not with it. A too big frame sent
    through ip6ip6 over an IPv6 ESP tunnel gets the same ICMPv6 Packet Too Big
    with and without the patch.
    
    Not touched here:
    - xfrm6_local_error() reports the outer destination when the inner checksum
      was done in software, for example for a UDP sender with MSG_MORE through
      vxlan; the same without the patch.
    - iptfs_is_too_big() has the same mismatch (IPv6 oops, IPv4 silent drop);
      it was pointed out in two reviews:
      https://lore.kernel.org/all/20260908224856.1591189-1-kuba@kernel.org/
      https://lore.kernel.org/all/179369310739.488856.16665150928122536725@kernel.org/
    - skb_to_full_sk() can read a freed listener when a bpf syncookie request
      socket is redirected and queued; the bpf_sk_assign series handles it:
      https://lore.kernel.org/all/20261119142231.2612515-2-razor@blackwall.org/

 net/ipv6/xfrm6_output.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/net/ipv6/xfrm6_output.c b/net/ipv6/xfrm6_output.c
index 44b221a09a0c..0c1359155599 100644
--- a/net/ipv6/xfrm6_output.c
+++ b/net/ipv6/xfrm6_output.c
@@ -88,14 +88,14 @@ static int __xfrm6_output(struct net *net, struct sock *sk, struct sk_buff *skb)
 
 	toobig = skb->len > mtu && !skb_is_gso(skb);
 
-	if (toobig && xfrm6_local_dontfrag(sk)) {
+	if (toobig && sk == skb_to_full_sk(skb) && xfrm6_local_dontfrag(sk)) {
 		xfrm6_local_rxpmtu(skb, mtu);
 		kfree_skb(skb);
 		return -EMSGSIZE;
 	} else if (toobig && xfrm6_noneed_fragment(skb)) {
 		skb->ignore_df = 1;
 		goto skip_frag;
-	} else if (!skb->ignore_df && toobig && sk) {
+	} else if (!skb->ignore_df && toobig && sk && skb_to_full_sk(skb)) {
 		xfrm_local_error(skb, mtu);
 		kfree_skb(skb);
 		return -EMSGSIZE;
-- 
2.52.0

