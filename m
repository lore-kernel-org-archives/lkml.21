Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798875770;
	b=ZeRGDuVckDBeXKkeFN4jRzIZ262KOfPI4v2Ae0iSuLCfwJqr1pTy2qVge5Vvm0fUD75I
	 BrVX6qbPVRoYGZ+WhbAw2ubNu3N5pOmLyZJUo2qSk8xI7v6kjVbhFzIj7wI73bT1v054S
	 DiK2V+O2H2BiaoEnkVxD5ZiCgcaL7qQaHTamMBT1fJEb/vAAdo75C+kh0UvYi5V/aLXF3
	 cgy2gLU0Rlli8qyzTq0ZTWMpPGGuD0v8EMX2YA2F+5qhPnxhreNo+9NPeHw2BdMA57m6B
	 +Ip8vmDGqM1Z2CNopja1BAo7FLE7BjMlsDfZLm+p5RaeAipZH6w+WHMgJIMdKNdBwjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798875770;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cSxgilTbwrqLNKWrQKEOcN717nSVFUhck+Ww50mbkTg=;
	b=WP+ZbjMESept9PKbch/uPq9+8AHPBVsF0ZypJbJtp7ICHJTsymEW8b759EELXXGAkhQ2
	 1aQDBjE0DVrUDSSffFUbHuMwQQGb6nuMGMETml+taaUBPpG+vSMTvAjhKRz7yoqGdfNhm
	 BkY0Ij8AlDoMfEQF+KRNdTJUXOM9E2khC8EaDpI6mJZ1k25r4ENvGlYVs/FXkgzjD8YYX
	 83THYedORQiETD4IDD5ucHnC9KDz+9JUPA/cxPj4wBJzgW8g4j6d9gKMlUsMzQkmB0Ssc
	 L9vj9x1GNM4CtJ78LoNOJCnUZxNBINg+L7dvyXZdnwwc0R/fqWArnUm0eb0XC7ljOHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cNicyq2E;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6B48606A31F
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 07:42:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6B48606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cNicyq2E
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1bd2ee5cfbdso15071010c88.0
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 23:42:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798875769; x=1799480569; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cSxgilTbwrqLNKWrQKEOcN717nSVFUhck+Ww50mbkTg=;
        b=cNicyq2ExzLu4Jq+2W5kHrXh6usluX8udejwN4iyT95V5aUx8wTVgvddqnGK7GIDiX
         jQWH+V9cAGvqlvYnfuTAZ+UZB1Ilmrv/zI5X5rP+f7lUqRtv1Kjfd/at/P0bChOVcTPT
         tly0wq8DyzI2mJU5L3j+M0SwCHdEGFBHSZyc//PCJ9oDIEsoIK/okzpfrOBqtz6jEFbX
         SCUsWVPOx+gQxGvLHw9SDtso5fWxETyNj86lFkXXxd0OKnHaNZH7wqi6tOXMB4slQv8F
         FTAcO9ALCB2lu7Qtqwn0w+/VxTS9sTow3muYcFQhZCCziCbFp0NDwgx7PfR7o0Ktb6Yt
         ARjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798875769; x=1799480569;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cSxgilTbwrqLNKWrQKEOcN717nSVFUhck+Ww50mbkTg=;
        b=xpUxGIZFqon1BV//vWsQ0JWfD1KhdPaYjCcbhJcmP5/dLZxe6ZrPHdami3XtcIaUAG
         sN0NJPHy27dlc+UKpY7AcbFVI70/4TmOiWTEaX8GW4jn4UfELHNdecXTWQ8uyW/QX/Jc
         QyNCrRWmvCkckLZAiTUnUDFXw4KQ3jz+aY69p6GIxW3pAOtkHPBoKRiJxTgUC5DQ1qhI
         OfvWiG/aBD7tCSjzRYp/JiIdusCj/nBdXhcynN1gRgKTscJGy+XlQ3mKeZdW3NeAEUIP
         nbCMGtTPaHiVlVukVKE2k0pAkFbc5R8baiRqltZAGpKKpYUUgtIf4b/MxQ0Fpukp0ZN8
         UMig==
X-Forwarded-Encrypted: i=1; AL+hErH5DSr8SgOOxwYTCdTNkTV6gLukncdgGVf8oQjberm87//mUxPAD3fR6ZG/3QG06DPBAd/Ni/1fSpmsCdo=@vger.kernel.org
X-Gm-Message-State: AB4q+uF4EPowluvQ+qptTa4iTUMpaSajQlH3M3sTive46b2JU44bp2S4
	wZETJCvlOSMLLmxRWjW1caaWF+Gna/ZVjtaU4xEbf0WBunbBT9KFIa/hbUsVLhGxZLk=
X-Gm-Gg: AZFdTZceIIoU588D1PEgzCxiPa2C3W+OZqsOsml45EbYRsCg/ZCIY8gHLl9ev36Wowy
	PxD5VSRcaeZxuC9XC6TRgQ4utB3HrMb+Cpb0Uc6r+e0T0Qi9uX0x2tRnojFExsht88rqw8Ajjpc
	QvQtRJalMv8ZOAk94FCIDDzyMH7MlzhSYLYl0ftUEXG+TG9CAZZsKVfaIGN4dNbCazVjGhrZzjA
	9Kb4tP9ZuK6MJQO/t5F48/RWPs0QdFFmHqxCoNDxxUUWxa7ah6lQDZ/IC2OA/0X1fyDDXXScroh
	TRnGvUBz3n8N9EI9R8zG/wF5371KyZrU2IgrSXHb9TTsrpWSGZJEqbUI4e7CNHENlB8ZGWxVr1r
	/BnwfkZqiptbzaoG9mBdORpUsEu85P9NNXCDQQ+y2+CqCrXzYksVS0M1D2fUDcRhIRaoQrAxXdE
	YkPsqjdV1zrfNWHMBhbXPOTZE88t+DzVB7S7C/T/gxuEpmMQxsMOsFFgtCPYbfmS19zHgTSr0Ao
	RkdQhEvCPq+C4y2minlsxIDRK+PFTFQV5H94OGZjgeiCY5/MgW/ABpQONItxOgFZCzGQIllE/bq
	MNn9ae68tnr0On5G6Qg5pYzSkkNeN9L/l6K03uqZOr+avGI9DEaZ8Qxx0cA=
X-Received: by 2002:a05:693c:2d86:b0:38d:5509:3528 with SMTP id 5a478bee46e88-38d55093983mr27131913eec.24.1798875768629;
        Fri, 01 Jan 2027 23:42:48 -0800 (PST)
Received: from ubuntu-a.localdomain ([39.118.158.168])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d075e9350sm90879143eec.23.2027.01.01.23.42.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 23:42:48 -0800 (PST)
From: Kiwon Lee <kwl3434@gmail.com>
To: Kuniyuki Iwashima <kuniyu@google.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Kiwon Lee <kwl3434@gmail.com>
Subject: [PATCH net] af_unix: enqueue skb under unix_gc_lock in unix_add_edges()
Date: Sat,  2 Jan 2027 16:42:34 +0900
Message-ID: <20270102074234.14481-1-kwl3434@gmail.com>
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

unix_dgram_sendmsg() and unix_stream_sendmsg() call scm_stat_add(),
which adds the inflight edges to the GC graph under unix_gc_lock and
then releases unix_gc_lock before enqueueing the skb onto
other->sk_receive_queue.

If the last external file descriptor of the sent socket is closed and
unix_gc() runs in that window between unix_add_edges() and skb
enqueue:

  CPU 0 (sendmsg)                      CPU 1 (close + unix_gc)
  ---------------                      -----------------------
  scm_stat_add(other, skb)
    unix_add_edges():
      add edge sv1 -> sv1
      unix_graph_state = MAYBE_CYCLIC
      spin_unlock(&unix_gc_lock)
                                       close(sv1) // file_count 2 -> 1
                                       unix_gc() -> unix_walk_scc():
                                         unix_scc_dead({sv1}) == true
                                         unix_collect_skb({sv1}):
                                           sk_receive_queue is empty!
                                         // cyclic_sccs not incremented,
                                         // sv1 stays in graph
  skb_queue_tail(&other->sk_receive_queue, skb)

This breaks the GC graph invariants in two ways:

1. If no other cyclic SCC exists, unix_walk_scc() sets
   unix_graph_state to UNIX_GRAPH_NOT_CYCLIC with cyclic_sccs == 0
   while the dead cyclic SCC remains in unix_unvisited_vertices.
   Future unix_release_sock() calls skip GC, leaking the dead SCC
   until an unrelated SCM_RIGHTS send adds a new edge.

2. If another live cyclic SCC exists (cyclic_sccs == 1),
   unix_walk_scc() leaves unix_graph_state as UNIX_GRAPH_CYCLIC with
   cyclic_sccs == 1 while two cyclic SCCs are present in
   unix_unvisited_vertices. When both later become dead and
   unix_walk_scc_fast() runs, cyclic_sccs is decremented twice
   (1 -> 0 -> U64_MAX), leaving unix_graph_cyclic_sccs wrapped to
   U64_MAX and pinning unix_graph_state at UNIX_GRAPH_CYCLIC even
   after the graph becomes empty.

Fix this by enqueueing the skb (and updating inq_len for stream
sockets) under unix_gc_lock -> sk_receive_queue.lock inside
unix_add_edges(), replacing scm_stat_add() with unix_enqueue_skb().
Set fpl->inflight and splice fpl->vertices onto a stack-local list
before enqueueing the skb so that a concurrent recvmsg() cannot free
fpl before unix_add_edges() finishes freeing unused vertices.

This follows the existing lock hierarchy: unix_state_lock(other) ->
unix_gc_lock (already taken in unix_dgram_sendmsg() and
unix_stream_sendmsg()) -> sk_receive_queue.lock (already taken in
unix_collect_skb()).

Discovery and verification:
Found via LLM-assisted code audit followed by manual inspection of
the AF_UNIX GC state machine and locking. Verified at runtime in a
local QEMU (virtme-ng) VM (CONFIG_UNIX=y, CONFIG_KASAN=y,
CONFIG_PROVE_LOCKING=y, CONFIG_DEBUG_KMEMLEAK=y) running as an
unprivileged user (uid=65534, without user namespaces) using a
temporary mdelay(40) between scm_stat_add() and skb_queue_tail() and
temporary GC diagnostic logging to widen the race window:

- Unpatched:
  * Case 1 (no extra cycle):
    state=0 cyclic_sccs=0 unvisited_empty=0 hitlist_purged=0
    (dead SCC left uncollected while unix_graph_state became
     UNIX_GRAPH_NOT_CYCLIC).
  * Case 2 (with one live cyclic SCC, then closing it):
    fast=1 state=2 cyclic_sccs=18446744073709551615
    unvisited_empty=1 hitlist_purged=2
    (u64 underflow in unix_walk_scc_fast(), pinning UNIX_GRAPH_CYCLIC
     across subsequent socket closes).
- Patched (with the same temporary mdelay(40) after unix_enqueue_skb()):
  * Case 1: state=0 cyclic_sccs=0 unvisited_empty=1 hitlist_purged=1
  * Case 2: fast=1 state=0 cyclic_sccs=0 unvisited_empty=1
    hitlist_purged=1
- Clean patched kernel (without temporary mdelay/logging):
  * 100/100 SOCK_DGRAM/SOCK_STREAM SCM_RIGHTS round-trips (AF_UNIX and
    pipe fds) and 50 dead cyclic SCC cleanups passed with 0 KASAN,
    0 lockdep, and 0 kmemleak reports.

Fixes: 4090fa373f0e ("af_unix: Replace garbage collection algorithm.")
Signed-off-by: Kiwon Lee <kwl3434@gmail.com>
---
 net/unix/af_unix.c | 25 ++++++++++++-------------
 net/unix/af_unix.h |  3 ++-
 net/unix/garbage.c | 25 +++++++++++++++++++------
 3 files changed, 33 insertions(+), 20 deletions(-)

diff --git a/net/unix/af_unix.c b/net/unix/af_unix.c
index 00f4ab6..1768777 100644
--- a/net/unix/af_unix.c
+++ b/net/unix/af_unix.c
@@ -609,15 +609,23 @@ static void unix_write_space(struct sock *sk)
 	rcu_read_unlock();
 }
 
-static void scm_stat_add(struct sock *sk, struct sk_buff *skb)
+static void unix_enqueue_skb(struct sock *sk, struct sk_buff *skb,
+			     bool update_inq_len)
 {
 	struct scm_fp_list *fp = UNIXCB(skb).fp;
 	struct unix_sock *u = unix_sk(sk);
 
 	if (unlikely(fp && fp->count)) {
 		atomic_add(fp->count, &u->scm_stat.nr_fds);
-		unix_add_edges(fp, u);
+		unix_add_edges(fp, u, skb, update_inq_len);
+		return;
 	}
+
+	spin_lock(&sk->sk_receive_queue.lock);
+	if (update_inq_len)
+		WRITE_ONCE(u->inq_len, u->inq_len + skb->len);
+	__skb_queue_tail(&sk->sk_receive_queue, skb);
+	spin_unlock(&sk->sk_receive_queue.lock);
 }
 
 static void scm_stat_del(struct sock *sk, struct sk_buff *skb)
@@ -2302,8 +2310,7 @@ restart_locked:
 	if (sock_flag(other, SOCK_RCVTSTAMP))
 		__net_timestamp(skb);
 
-	scm_stat_add(other, skb);
-	skb_queue_tail(&other->sk_receive_queue, skb);
+	unix_enqueue_skb(other, skb, false);
 	unix_state_unlock(other);
 	READ_ONCE(other->sk_data_ready)(other);
 	sock_put(other);
@@ -2338,7 +2345,6 @@ static int unix_stream_sendmsg(struct socket *sock, struct msghdr *msg,
 	struct sock *sk = sock->sk;
 	struct sk_buff *skb = NULL;
 	struct sock *other = NULL;
-	struct unix_sock *otheru;
 	struct scm_cookie scm;
 	bool fds_sent = false;
 	int err, sent = 0;
@@ -2363,8 +2369,6 @@ static int unix_stream_sendmsg(struct socket *sock, struct msghdr *msg,
 		goto out_err;
 	}
 
-	otheru = unix_sk(other);
-
 	if (READ_ONCE(sk->sk_shutdown) & SEND_SHUTDOWN)
 		goto out_pipe;
 
@@ -2434,12 +2438,7 @@ static int unix_stream_sendmsg(struct socket *sock, struct msghdr *msg,
 			goto out_free;
 		}
 
-		scm_stat_add(other, skb);
-
-		spin_lock(&other->sk_receive_queue.lock);
-		WRITE_ONCE(otheru->inq_len, otheru->inq_len + skb->len);
-		__skb_queue_tail(&other->sk_receive_queue, skb);
-		spin_unlock(&other->sk_receive_queue.lock);
+		unix_enqueue_skb(other, skb, true);
 
 		unix_state_unlock(other);
 		READ_ONCE(other->sk_data_ready)(other);
diff --git a/net/unix/af_unix.h b/net/unix/af_unix.h
index 4027428..a144aae 100644
--- a/net/unix/af_unix.h
+++ b/net/unix/af_unix.h
@@ -25,7 +25,8 @@ struct unix_skb_parms {
 #define UNIXCB(skb)	(*(struct unix_skb_parms *)&((skb)->cb))
 
 /* GC for SCM_RIGHTS */
-void unix_add_edges(struct scm_fp_list *fpl, struct unix_sock *receiver);
+void unix_add_edges(struct scm_fp_list *fpl, struct unix_sock *receiver,
+		    struct sk_buff *skb, bool update_inq_len);
 void unix_del_edges(struct scm_fp_list *fpl);
 void unix_update_edges(struct unix_sock *receiver);
 int unix_prepare_fpl(struct scm_fp_list *fpl);
diff --git a/net/unix/garbage.c b/net/unix/garbage.c
index fbeabfb..ed669e7 100644
--- a/net/unix/garbage.c
+++ b/net/unix/garbage.c
@@ -190,20 +190,27 @@ static void unix_del_edge(struct scm_fp_list *fpl, struct unix_edge *edge)
 	}
 }
 
-static void unix_free_vertices(struct scm_fp_list *fpl)
+static void __unix_free_vertices(struct list_head *vertices)
 {
 	struct unix_vertex *vertex, *next_vertex;
 
-	list_for_each_entry_safe(vertex, next_vertex, &fpl->vertices, entry) {
+	list_for_each_entry_safe(vertex, next_vertex, vertices, entry) {
 		list_del(&vertex->entry);
 		kfree(vertex);
 	}
 }
 
+static void unix_free_vertices(struct scm_fp_list *fpl)
+{
+	__unix_free_vertices(&fpl->vertices);
+}
+
 static __cacheline_aligned_in_smp DEFINE_SPINLOCK(unix_gc_lock);
 
-void unix_add_edges(struct scm_fp_list *fpl, struct unix_sock *receiver)
+void unix_add_edges(struct scm_fp_list *fpl, struct unix_sock *receiver,
+		    struct sk_buff *skb, bool update_inq_len)
 {
+	LIST_HEAD(unused_vertices);
 	int i = 0, j = 0;
 
 	spin_lock(&unix_gc_lock);
@@ -228,12 +235,18 @@ void unix_add_edges(struct scm_fp_list *fpl, struct unix_sock *receiver)
 	receiver->scm_stat.nr_unix_fds += fpl->count_unix;
 out:
 	WRITE_ONCE(fpl->user->unix_inflight, fpl->user->unix_inflight + fpl->count);
+	fpl->inflight = true;
+	list_splice_init(&fpl->vertices, &unused_vertices);
 
-	spin_unlock(&unix_gc_lock);
+	spin_lock(&receiver->sk.sk_receive_queue.lock);
+	if (update_inq_len)
+		WRITE_ONCE(receiver->inq_len, receiver->inq_len + skb->len);
+	__skb_queue_tail(&receiver->sk.sk_receive_queue, skb);
+	spin_unlock(&receiver->sk.sk_receive_queue.lock);
 
-	fpl->inflight = true;
+	spin_unlock(&unix_gc_lock);
 
-	unix_free_vertices(fpl);
+	__unix_free_vertices(&unused_vertices);
 }
 
 void unix_del_edges(struct scm_fp_list *fpl)
-- 
2.43.0

