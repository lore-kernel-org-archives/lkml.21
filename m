Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916932;
	b=r1pDLEQ3l8vHchuRcYC5OL3Ta/K8hiviH4h7PzCVj82TWFfstcqxH52j4Mdi5kXlZ13n
	 D7OaJTleJCE4FoEmuvS9KQ3WC2XTYlwF53B7rqxko5PQhtIvMfENR91+Nx7Aes3JxuihG
	 7a1+kF4ZqUupCJUDwwCct4xjoCTNPoiYVDslk0xlvqNCqKQt8314epcAD9mp5VF9TLk1v
	 2APiPztoZPnjcylqU54oj9/OpInL493QO8qNK5+FjM7+l9BNVzbPzb/THmG8M1CgIQX0E
	 yCxkhXAZuGoUPXIEUjsAQSy5TWMHdOLYX9NMHVoo0botA3XFndwrzZ0OhymcYzQsy8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916932;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nfUUQRHvRBYy8evvbW4bk9a9VnEsFUgZXfE/s5QPNWk=;
	b=HRxVsfNSoZFjKFxQEYkDcSmUyo7gfxZ4o/Y4v7Is4qvRbQUBARcA55sVJ+8GyHeXZMYu
	 UpRcB+Exyv+MuJWUQeWtDV3RQO5INo1Uv0EvzlWaUoaL0XYkytgdevPRI/xyjrPq3yart
	 LYwOUHAl0xLfnm7b4ka/jPy3+BRAza7LaPV3uOrZGvzQaz10pDPOxwChHYju9dJ9zkLQZ
	 6x/dPMZGwn/dqVNxB23pXkz8uSBkRCTx+Nrt9qAHVpG85pR6/LGyXWnyCRFs1E8+8s3dt
	 XcpL91ivOAP8/yKW14Ctu0yBy9PyYkQX3zsqfnOnjNBXVk405cIYR/UkTxXNlWB0ZQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asu.edu;
	spf=pass smtp.mailfrom=asu.edu;
	dkim=pass header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b="gh/68HR/";
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2DD5606A33A
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 01:48:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2DD5606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=gh/68HR/
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38692f62b22so13295086eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 17:48:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=asu.edu; s=google; t=1795916931; x=1796521731; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nfUUQRHvRBYy8evvbW4bk9a9VnEsFUgZXfE/s5QPNWk=;
        b=gh/68HR/HU6jvD7WABWGjIwRPHdbX1U67jEQk/RdSBSHuMbK/zwQK6yli0zYCRRIeN
         ZrSgjLeztANTC4hSg1/krHmBFyB1OEoDW+EFsJawnNCiJZDDW5vzMu0sV1JxYCWF1SCi
         7+buCLAriyENTRjbFFd8G8Evyv7E4HLSIbrSQvpCTiny/GGC9KFWbGemP4hkLSjnLOXK
         6R1MU4OMeMSLyFerELoDIGP6FPff25sAYvjQiKuavLf+R/rffDkQY8ZuWxKeiizOeIG0
         Kx9sgi+mLOe2WbiS7DfSpOu9lNL5IrpmE3ETcUnQoKwNajM4waZJJmVN+t/XTu5Csngp
         wKxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916931; x=1796521731;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nfUUQRHvRBYy8evvbW4bk9a9VnEsFUgZXfE/s5QPNWk=;
        b=vz03X7g7dddC+HPFKGCLWpr5Pqp+weyxyO1cJNpJlEb6DUiHzLRB4qA3Vp6ldCZQk9
         /HRKdyVs3l/HramoZd1UPq5vJO5ZYRosRW9p6G3khnCEysqYnwZAcep89wDF141kVx+L
         o/+YM7clCS3+LoGiXGS7kZg8fTa5ucdE91LqS4+pkeDaBKfPaiJE178e9wkSOepkF3HR
         ktUpGISu9GS+m6Gt9s/z30xnKnyCiKJtO7Poh5wXJhVUWqFz8cHQSYn75EKdS8XrIzKo
         eL5bqtvaUqDwkDVhv3WukseGbYMAQ8FOAdbd3ACUt1DwCixBaUWA2N0nr0hGMR5Yd9a6
         WnWA==
X-Forwarded-Encrypted: i=1; AL+hErHL6Tq0nzZ3PeWYO/E/EIsPzs7WyoA/q06eoTmjpjWQqEQPGihtPoRiC/D/fG+D9l0/aDJi7F3ZzqGkcfk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+3Edd3kGfAE09nnvW92Xrc5RWv3PuhX2Fkab2w2cSf9d664+2c
	gH4nvKuu2J7N9hp7zKn/Ff0pFHfLJECK/EzC+dYPFYSN0pA8GtjCQhDBR5TlGmFPnA==
X-Gm-Gg: AZFdTZdOi0tymjfr+lx1PFP4Sq7dO+UA2z/mEp3Hcd/9QCwSZiJjUFZTY9Uk9YtCzEs
	/QHP2O9YPPk6ZDF7FiVuVALeA/8PI+K3NBa0QuSYTulKGNpoYYTb2qoxSmXL6952pyCIdj33bLr
	lQnFXVMunt3eAjUUpwfcABIGhPgraC8P3ovPhq9Yr5vYz7d6PrplQVVcoXN/Ixyc16HHTxMNm55
	1CwHQ9mDw+Ozw4XuxGXtKKxLcotO/8x08NmEtYX38S3Bz6G39zuIQcV15naZZW+xS9UPOW1gfWS
	QZttQMceofn9MsQoN5DFL51Bo9ItoWFF7XLDra9gY6wzbwxuY94qEBZPBX6cuFn5orgnYVQmslw
	guba/ygVte89NkFMv1F4jBnQUQbxW/tKvWo7PdlSzULRU8DP4sk059qc03RARB4dx+CWIBHa4l/
	C+Y2g3rZ4GqhhG8VSIBq4oe6o5GQ4Oiaqj7ukxh0Stz6wH4kYW6choo87/kujpezhQdDxcfeY6w
	EfIHSoA5uetkcIrznwinLaKG1YO0Mgk58ngjE2Ib+JIrxBwUye+m2E02Ouj/BUqdtxJd9ZVZ0Dc
	oiHwDrCD6zO7n97SZXLllAGfHeeXIzYUcYYPIfD/SfeikpZIMyFGh146wGMR3ZmCwbDT
X-Received: by 2002:a05:693c:61cc:b0:386:98bf:c6c1 with SMTP id 5a478bee46e88-38698bfddfemr27288325eec.26.1795916931009;
        Sat, 28 Nov 2026 17:48:51 -0800 (PST)
Received: from p1.. (209-147-138-4.nat.asu.edu. [209.147.138.4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567ea2cc5sm78104349eec.29.2026.11.28.17.48.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:48:50 -0800 (PST)
From: Xiang Mei <xmei5@asu.edu>
To: Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	co+24977a105aa177de@bugs.sh,
	Xiang Mei <xmei5@asu.edu>
Subject: [PATCH net] udp: unlink GSO segments before per-segment receive
Date: Sat, 28 Nov 2026 18:48:48 -0700
Message-ID: <20261129014848.3203646-1-xmei5@asu.edu>
X-Mailer: git-send-email 2.43.0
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

udp_queue_rcv_skb() and udpv6_queue_rcv_skb() split a GSO packet into
segments and pass them on one by one, but each segment still points to
the next one via skb->next.  If the receiver sends the skb back out (the
GTP echo responder does), the transmit path sends the whole chain, and
the loop then uses segments it no longer owns:

  Oops: general protection fault, ... address 0xdffffc0000000021: ...
  KASAN: null-ptr-deref in range [0x0000000000000108-0x000000000000010f]
  RIP: 0010:__xfrm_policy_check2.constprop.0 (./include/net/xfrm.h:1311)
  Call Trace:
   <IRQ>
   udpv6_queue_rcv_one_skb (./include/net/xfrm.h:1353 net/ipv6/udp.c:820)
   udpv6_queue_rcv_skb (net/ipv6/udp.c:899 net/ipv6/udp.c:885)
   udp6_unicast_rcv_skb (net/ipv6/udp.c:1037)
   ip6_protocol_deliver_rcu (net/ipv6/ip6_input.c:479)
   ip6_input_finish (net/ipv6/ip6_input.c:538)
   ip6_input (... net/ipv6/ip6_input.c:549)
   ipv6_rcv (... net/ipv6/ip6_input.c:351)
   __netif_receive_skb_one_core (net/core/dev.c:6451)
   process_backlog (net/core/dev.c:6564 net/core/dev.c:6915)
   __napi_poll (net/core/dev.c:8001)
   net_rx_action (net/core/dev.c:8064 net/core/dev.c:8221)
   handle_softirqs (kernel/softirq.c:669)
   do_softirq.part.0 (kernel/softirq.c:569)
   </IRQ>
   ...
   __local_bh_enable_ip (kernel/softirq.c:561 kernel/softirq.c:473)
   __dev_queue_xmit (... net/core/dev.c:5135)
   packet_sendmsg (net/packet/af_packet.c:3177 net/packet/af_packet.c:3209)
   __sock_sendmsg (net/socket.c:800 net/socket.c:818)
   __sys_sendto (net/socket.c:2283)
   __x64_sys_sendto (net/socket.c:2290 net/socket.c:2286)
   do_syscall_64 (arch/x86/entry/syscall_64.c:61 arch/x86/entry/syscall_64.c:89)
   entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)
  Kernel panic - not syncing: Fatal exception in interrupt

Clear skb->next before passing each segment on, as the similar segment
loops in ip_finish_output_gso() and ip6_finish_output_gso_slowpath_drop()
already do.

Cc: stable@vger.kernel.org
Fixes: cf329aa42b66 ("udp: cope with UDP GRO packet misdirection")
Reported-by: co+24977a105aa177de@bugs.sh
Signed-off-by: Xiang Mei <xmei5@asu.edu>
---
 net/ipv4/udp.c | 1 +
 net/ipv6/udp.c | 1 +
 2 files changed, 2 insertions(+)

diff --git a/net/ipv4/udp.c b/net/ipv4/udp.c
index 2e5562f353f8..a4cd085e3855 100644
--- a/net/ipv4/udp.c
+++ b/net/ipv4/udp.c
@@ -2476,6 +2476,7 @@ static int udp_queue_rcv_skb(struct sock *sk, struct sk_buff *skb)
 	__skb_push(skb, -skb_mac_offset(skb));
 	segs = udp_rcv_segment(sk, skb, true);
 	skb_list_walk_safe(segs, skb, next) {
+		skb_mark_not_on_list(skb);
 		__skb_pull(skb, skb_transport_offset(skb));
 
 		udp_post_segment_fix_csum(skb);
diff --git a/net/ipv6/udp.c b/net/ipv6/udp.c
index a6886a0432f9..fabd097f6a32 100644
--- a/net/ipv6/udp.c
+++ b/net/ipv6/udp.c
@@ -893,6 +893,7 @@ static int udpv6_queue_rcv_skb(struct sock *sk, struct sk_buff *skb)
 	__skb_push(skb, -skb_mac_offset(skb));
 	segs = udp_rcv_segment(sk, skb, false);
 	skb_list_walk_safe(segs, skb, next) {
+		skb_mark_not_on_list(skb);
 		__skb_pull(skb, skb_transport_offset(skb));
 
 		udp_post_segment_fix_csum(skb);
-- 
2.43.0

