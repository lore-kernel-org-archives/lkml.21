Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797229271;
	b=ZL4RSFsa3lGn4/rnz8gZrpBQC3uVBj3O3qzhLRwwCX0xQbe1j9Me/2jQYADIWBSBcx49
	 8E8+S/bnNFgS3XSTd2gfotopMjlE1XE3oZQHptISXVsfpV0+2/kl7upSM5kieOa8U9EOT
	 nYbE70Ql96Jn6Ayy/TSibCax08aYFZuOrefejAF3EiXkSbpJq5BVmtj3pISg6OJq33NpF
	 Q+797q5JMRDKizvbquR8T9a9Rz3oXCii2kh0U4j2XMkXymuLviia7GdH5X4DTmqFZqLN5
	 zureIh4+O/A+k+/HS1Wa2jeQ5ntUqyiEmDtsNsmLRFH2jTEi3Xs8ZDyUmmeAr1i6igw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797229271;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=D4lMsMJt6hgR5tbgOGGbQtNxVmC/bko82mwbwe2Z8Vs=;
	b=FFFhD3Ug6Mtlj/zgVrF6BtYGhxSkt8TmrvrwVyATyKo9LVfeSjE7e+Forec/UcMlj7Y4
	 jb0qLq5t1zk4ppoKUq8UzGh/PWPmsGD7HPtisE12ClyDu1jbS7MwORH8AIxk5qduEiR9P
	 vfOtsrCqNL27Rr4TzT6OzW1xcO2ATT7D7JaasfxW6bQwkC8Y+7Clt77xp9CgfKgkJBMG/
	 jwzwfJqI60oIiHrnOZ7EnrhKv0fALdL9iCCURSGl7XK0ARe5rJYTnOhWuDdSJEj/MW/Ps
	 sF5kgI1NcYhKr/1RxEWqp8zPWtne7cpw8ZzM+FME0kpUqkfi5XVpujNAlNvPzokSmqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=YjfrADTx;
	arc=none smtp.remote-ip=95.215.58.124
Received: from mta1.migadu.com (out-124.mta1.migadu.com [95.215.58.124])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1988606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:21:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1988606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=YjfrADTx
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=eLG8oNJpDgcekt3/4PsX5qrc8IibKp4iiGf31c3TwTk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797229268; v=1; x=1797834068;
 b=YjfrADTxPgjV6n07kM5XmAPQA1IofndRcBlMR5afaSUmca4CmejDJkmPAm6eELazdc+Nr+OS
 bGsaFYsElnU7o3d/yX929KspS1KPV/JbrMGj/vnHnJo/xerRR0yNW+ltOHWR6Fc6I6Hnl6XI4pB
 DeaG0SWyY0pmNw6D4us3+0Fw=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 0bd3ab023c8829d7;
	Mon, 14 Dec 2026 06:21:08 +0000
X-Mizu-Trace-ID: 0bd3ab023c8829d7
X-Migadu-Flow: FLOW_OUT
From: Xuanqiang Luo <xuanqiang.luo@linux.dev>
To: netdev@vger.kernel.org,
	Jiayuan Chen <jiayuan.chen@linux.dev>
Cc: Eric Dumazet <edumazet@kernel.org>,
	Neal Cardwell <ncardwell@google.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	"David S . Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Xuanqiang Luo <luoxuanqiang@kylinos.cn>,
	Sashiko <sashiko-bot@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH net v2 1/2] tcp: do not queue post-FIN segments in tcp_rcv_state_process()
Date: Mon, 14 Dec 2026 15:20:27 +0900
Message-ID: <20261214062028.1840087-1-xuanqiang.luo@linux.dev>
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

From: Xuanqiang Luo <luoxuanqiang@kylinos.cn>

In TCP_CLOSE_WAIT, TCP_CLOSING, and TCP_LAST_ACK, a FIN has already been
received in order, so RCV_SHUTDOWN is set and tp->rcv_nxt has advanced
past it.

tcp_rcv_state_process() currently only ignores segments with
!before(seq, tp->rcv_nxt) in these states and falls through to the
TCP_FIN_WAIT1/TCP_FIN_WAIT2 check:

  after(end_seq - th->fin, tp->rcv_nxt)

An overlapping segment with seq < tp->rcv_nxt whose payload ends at
tp->rcv_nxt and carries FIN (e.g. seq == tp->rcv_nxt - 1, 1 byte of
payload and FIN, so end_seq == tp->rcv_nxt + 1) bypasses both checks.
tcp_data_queue() then treats it as a partial overlap, queues it after
the FIN on sk->sk_receive_queue, and advances tp->rcv_nxt.

Repeated segments keep queueing post-FIN skbs, leaving SIOCINQ/tcp_inq()
non-zero after EOF and causing __tcp_close() to see unread data and send
an RST (LINUX_MIB_TCPABORTONCLOSE).

Per RFC 9293 section 3.10.7.4, also ignore segments with
after(end_seq, tp->rcv_nxt) in these states. Pure retransmissions
(seq < tp->rcv_nxt and end_seq <= tp->rcv_nxt, such as retransmitted
FINs) continue to fall through to TCP_FIN_WAIT1/TCP_FIN_WAIT2, where
after(end_seq - th->fin, tp->rcv_nxt) is always false (given the
tcp_sequence() bounds), and reach tcp_data_queue() to trigger D-SACK and
an immediate ACK.

Note that overlapping segments carrying new payload past tp->rcv_nxt in
these three states previously fell through to the TCP_FIN_WAIT1/2 reset
path (LINUX_MIB_TCPABORTONDATA + RST), and are now ignored just like
seq >= tp->rcv_nxt segments.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/sashiko-outbox-233462@kernel.org/
Closes: https://sashiko.dev/#/bug/linux-ddef83cf-eb5a-48d6-b4ef-687a557a5260
Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Xuanqiang Luo <luoxuanqiang@kylinos.cn>
---
Changes:
v2:
  - Keep the fallthrough to TCP_FIN_WAIT1/TCP_FIN_WAIT2 instead of
    duplicating tcp_data_queue(), and update the commit message
    accordingly. (Suggested by Jiayuan Chen.)

v1: https://lore.kernel.org/all/20261208085242.826100-1-xuanqiang.luo@linux.dev/

This issue was flagged by Sashiko as a pre-existing bug when reviewing
an earlier posting ("tcp: avoid a stack canary in tcp_rcv_established()"):
https://lore.kernel.org/netdev/20261124130631.1886963-6-xuanqiang.luo@linux.dev/

Reproduced on an unmodified kernel and verified fixed with the packetdrill
selftest in patch 2.

 net/ipv4/tcp_input.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/net/ipv4/tcp_input.c b/net/ipv4/tcp_input.c
index 61f42203dd29..deaab2efb6be 100644
--- a/net/ipv4/tcp_input.c
+++ b/net/ipv4/tcp_input.c
@@ -7485,7 +7485,11 @@ tcp_rcv_state_process(struct sock *sk, struct sk_buff *skb)
 	case TCP_CLOSE_WAIT:
 	case TCP_CLOSING:
 	case TCP_LAST_ACK:
-		if (!before(TCP_SKB_CB(skb)->seq, tp->rcv_nxt)) {
+		/* A FIN has already been received; ignore segments at or
+		 * extending past tp->rcv_nxt.
+		 */
+		if (!before(TCP_SKB_CB(skb)->seq, tp->rcv_nxt) ||
+		    after(TCP_SKB_CB(skb)->end_seq, tp->rcv_nxt)) {
 			/* If a subflow has been reset, the packet should not
 			 * continue to be processed, drop the packet.
 			 */

base-commit: 3caa9b7e43fc622e8edefb207a69941472b46570
-- 
2.43.0

