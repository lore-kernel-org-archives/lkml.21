Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.85
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798295251;
	b=M1lHbgwZGvegoShoad3c0NYTfHZPFxRobuof+eZo3JBAAFOANgKqrCdCc7KnGNZS1st/
	 xPjHKZkrc0Fnj/XHujPsqBS6lnQ3glhgGl/wrT/IP8CskG39vzIFMk2mu1K6P2a9EJV0s
	 HDJujsEv9DSOMteFXdcdC+9MbgqPP7dGBIoj0OxcTJMBHbACdRtPHXpUxvIE2lEwPOnCf
	 iV57pjf0+DvRNXBvWAcIv8k5hTORIBjsIBA21dmmjnqQlMLmCxuUOOolqji+2ymzTU5xc
	 UflNEfC/BxbNIhQ2N8ikkQb8HSmro82S8QUPIOdGOGDOrlRqbakij9uKPDRqNPBv6Ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798295251;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=zHcWAQogbQX9FHJ9nlA///mzONFGt1ql4BKJGYXa9O4=;
	b=WluFyJp7nqXzEn5FvfE+txNzz9x1YMZn93xrLfq0+xze7Xx9Y1VTUk6Qe8aL6OGcMKhC
	 cEJMBEuoiT74Cyg7EERNPlSi+2rmpQRBDCB6ua4z5yrbg9j27R5px3YT8evf9Dp6Oec0l
	 b/pqavWyFHNNyPM8AlwxXK0nhIRtCkJq+kUydCaJXo3cFj0H0yIFtiRsTAtF9YVXmxXnJ
	 ZO4wPnCG7ZffRS1Slr/t7O1zjHDVvFX/19zTTCAhPV6/+VQREqBRdQ9gm2rZ6Oih8EwUM
	 9lBSTU8KUpj3Jr6yIKlHFwuMmvILmh6I5lfMdeknigkeKeKC7B2VNY2XLA+LEzlBeQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=rainchan.win;
	spf=pass smtp.mailfrom=rainchan.win;
	arc=none smtp.remote-ip=115.124.28.85
Received: from out28-85.mail.aliyun.com (out28-85.mail.aliyun.com [115.124.28.85])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3F29606A31A;
	Sat, 26 Dec 2026 14:27:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3F29606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=rainchan.win
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rainchan.win
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07436287|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.201502-0.00432322-0.794175;FP=17189731708520435362|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033045005058;MF=i@rainchan.win;NM=1;PH=DS;RN=10;RT=10;SR=0;TI=SMTPD_---.kWbbb7L_1798295232;
Received: from legato-dev-debian13.java-acrux.ts.net(mailfrom:i@rainchan.win fp:SMTPD_---.kWbbb7L_1798295232 cluster:ay29)
          by smtp.aliyun-inc.com;
          Sat, 26 Dec 2026 22:27:19 +0800
From: Guoping Luo <i@rainchan.win>
To: Eric Dumazet <edumazet@kernel.org>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	"David S . Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>
Cc: Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Guoping Luo <i@rainchan.win>
Subject: [PATCH net] net: use a bounce buffer for copying SO_RXQ_OVFL dropcount
Date: Sat, 26 Dec 2026 14:26:01 +0000
Message-ID: <20261226142601.2162702-1-i@rainchan.win>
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

skbuff_fclone_cache is created via kmem_cache_create() without a
usercopy whitelist, unlike skbuff_head_cache which whitelists the cb[]
field in commit 79a8a642bf05 ("net: Whitelist the skbuff_head_cache
"cb" field").

When an skb allocated from skbuff_fclone_cache (for example, a fast-
cloned TCP skb encapsulated into UDP over a virtual interface) is
queued onto a UDP socket with SO_RXQ_OVFL enabled and a non-zero
dropcount, sock_recv_drops() passes &SOCK_SKB_CB(skb)->dropcount
directly to put_cmsg().  Under CONFIG_HARDENED_USERCOPY=y this fails
__check_heap_object() and triggers usercopy_abort() / BUG():

[   16.092324] usercopy: Kernel memory exposure attempt detected from SLUB object 'skbuff_fclone_cache' (offset 316, size 4)!
[   16.093004] kernel BUG at mm/usercopy.c:102!
[   16.096883] Oops: invalid opcode: 0000 [#1] SMP NOPTI
[   16.097609] CPU: 0 UID: 0 PID: 184 Comm: tailscaled Not tainted 7.4.0-g4fce10a18a46 #3 PREEMPT(lazy)
[   16.098949] RIP: 0010:usercopy_abort+0x74/0x76
[   16.104559] Call Trace:
[   16.105210]  <TASK>
[   16.105605]  __check_heap_object+0xa8/0xc0
[   16.105968]  __check_object_size+0x1cc/0x1f0
[   16.106246]  put_cmsg+0x80/0x1b0
[   16.106456]  __sock_recv_cmsgs+0x113/0x1d0
[   16.106715]  udp_recvmsg+0x257/0x4c0
[   16.106934]  ____sys_recvmsg+0x191/0x1a0
[   16.107180]  ___sys_recvmsg+0xc2/0xe0
[   16.107459]  do_recvmmsg+0xfc/0x2d0
[   16.107677]  __x64_sys_recvmmsg+0xbd/0xe0
[   16.107911]  do_syscall_64+0xdf/0x4b0

Offset 316 corresponds to skb2.cb + SOCK_SKB_CB_OFFSET within
struct sk_buff_fclones (sizeof(struct sk_buff) 232 + offsetof(cb) 40 +
SOCK_SKB_CB_OFFSET 44 = 316, size 4).  Without slab_nomerge, SLUB
merges skbuff_fclone_cache into pool_workqueue (same 512-byte object
size), masking the true cache name in default crash logs.

Copy SOCK_SKB_CB(skb)->dropcount into a stack bounce buffer before
calling put_cmsg(), matching sock_recv_mark() and commit
2a71a1a8d0ed ("net: sock: fix hardened usercopy panic in
sock_recv_errqueue").

The crash was initially observed during WireGuard/Tailscale testing;
AI assistants were used to analyze the trace, run QEMU verification
on net.git, and help draft this patch and commit message.

Fixes: 6d07d1cd300f ("usercopy: Restrict non-usercopy caches to size 0")
Signed-off-by: Guoping Luo <i@rainchan.win>
---
Notes for reviewers (not part of the commit message):

- Verification (net.git 4fce10a18a46, CONFIG_HARDENED_USERCOPY=y,
  QEMU x86_64 with slab_nomerge oops=panic):
  - Unpatched: deterministically triggers usercopy_abort() / BUG() on
    SLUB object 'skbuff_fclone_cache' (offset 316, size 4) as shown
    above (also reproduced on Debian 6.12.122-1 / Linux 6.12.122).
  - Patched: builds cleanly with W=1 on net/socket.o (0 warnings) and
    completes the same 64-stream workload across 12,076 UDP receive
    buffer drops (UdpRcvbufErrors) with 0 oopses and 0 warnings.
  - Selftests (tools/testing/selftests/net on patched net.git in QEMU
    with CONFIG_HARDENED_USERCOPY=y slab_nomerge oops=panic):
    test_so_rcv.sh, run_netsocktests, rxtimestamp.sh, cmsg_so_mark.sh,
    cmsg_so_priority.sh, cmsg_time.sh, cmsg_ip.sh, udpgso.sh,
    udpgro.sh, so_incoming_cpu, so_netns_cookie, so_reserve_mem all
    passed (12/12, 0 skipped, 0 oopses/warnings), plus a local
    SO_RXQ_OVFL cmsg delivery check confirmed dropcount reporting.
- Reproducer:
  - Per Documentation/process/security-bugs.rst and threat-model.rst,
    the reproducer is not posted publicly and can be shared privately
    with maintainers on request.
- Tool disclosure (Documentation/process/generated-content.rst):
  - AI coding assistants were used to analyze the crash trace, confirm
    the SLUB alias with slab_nomerge, verify the call site in
    net/socket.c, build/test in QEMU, and draft this patch and
    changelog.

 net/socket.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/net/socket.c b/net/socket.c
index d32eb37e1..2f2c89abd 100644
--- a/net/socket.c
+++ b/net/socket.c
@@ -1100,9 +1100,14 @@ EXPORT_SYMBOL_GPL(__sock_recv_wifi_status);
 static inline void sock_recv_drops(struct msghdr *msg, struct sock *sk,
 				   struct sk_buff *skb)
 {
-	if (sock_flag(sk, SOCK_RXQ_OVFL) && skb && SOCK_SKB_CB(skb)->dropcount)
-		put_cmsg(msg, SOL_SOCKET, SO_RXQ_OVFL,
-			sizeof(__u32), &SOCK_SKB_CB(skb)->dropcount);
+	if (sock_flag(sk, SOCK_RXQ_OVFL) && skb) {
+		/* We must use a bounce buffer for CONFIG_HARDENED_USERCOPY=y */
+		__u32 dropcount = SOCK_SKB_CB(skb)->dropcount;
+
+		if (dropcount)
+			put_cmsg(msg, SOL_SOCKET, SO_RXQ_OVFL,
+				 sizeof(__u32), &dropcount);
+	}
 }
 
 static void sock_recv_mark(struct msghdr *msg, struct sock *sk,
-- 
2.47.0
