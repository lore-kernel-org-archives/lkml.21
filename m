Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797886597;
	b=HVtweys75tmHADGDVQdvrxwOcTu5W30ipDweFkhxgXpMH7YdNE1/NnXiDPYuwL2KUHbL
	 1bEN/E0Hig6aEJGYABlyxk/64bDj6XrYx9mCSu/avE3weFUTh+h3B+BcW22E4eYFJWg7L
	 6ihQLBrJe3zp/YlUGa5lAaWJWkVlezcSwTDFKoK2dDuWMBIAGwsde2Wf9TIIEYER1YbzS
	 v0KpDbjs+stiCLwi6TgrGjxJXQYGyfApVOUtNshIWs0cgR99lZO2Zl9ecrOMPbswkUsLG
	 Phv5wA40uycheUNYL3utHojwJ1DRYuonjn9RcmTCpI9zdqkIyB+WUrYrvp8J7gMLSGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797886597;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Rspamd-Server:X-Rspamd-Queue-Id:X-Stat-Signature:X-Spam-Status:
	 X-Session-Marker:X-Session-ID:DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=dE97FiIZEuJJdULBKMu+LqCaceZIjwRf/tc42fW1d/s=;
	b=l8V4LSVK5tcyEpafSzCG/Gj7HT6wVLOHvAkLj4BVVRAMbJXRbE1V8it9Mvl/Y+O6LxBY
	 YdbviheSsPQIegUaPfxusrJe6edJ8Y9HSWz035OxVGbOgO4HNqlO1NrsAfq6Ban8LpqNd
	 IIkReLAiOsggyu3lUM0d7HxHmxOVYEHUiH3f6bN/L2ZpBMCJhSQ0QJ9LMNGDBVVw6mRn+
	 ww4iYx6MzxQ0Yw3KG/3E53ucCMRudvyvmIo+ltGN/ygKHQ2HE5I5vDSu3b/OKRdddqXAj
	 2zgiA36Ugayn5813g5L8QD42bIN6qdbdUJJErr+iMQgrKwcJPWfPh+0zXysvStWst+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=Y8vd5b7x;
	arc=none smtp.remote-ip=216.40.44.11
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75F9D606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 20:56:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75F9D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=Y8vd5b7x
Received: from omf12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id CA0F516162B;
	Mon, 21 Dec 2026 20:56:28 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf12.hostedemail.com (Postfix) with ESMTPA id A778D1A;
	Mon, 21 Dec 2026 20:56:26 +0000 (UTC)
Date: Mon, 21 Dec 2026 15:56:25 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Peter Zijlstra <peterz@infradead.org>
Cc: LKML <linux-kernel@vger.kernel.org>, Ingo Molnar <mingo@kernel.org>,
 Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot
 <vincent.guittot@linaro.org>, K Prateek Nayak <kprateek.nayak@amd.com>,
 Linus Torvalds <torvalds@linux-foundation.org>, Clark Williams
 <williams@redhat.com>, Thomas Gleixner <tglx@linutronix.de>, Sebastian
 Andrzej Siewior <bigeasy@linutronix.de>
Subject: [PATCH] sched/deadline: Pick again when the server's pick throttles
 it
Message-ID: <20261221155625.09597452@gandalf.local.home>
X-Mailer: Claws Mail 3.20.0git84 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspamout05
X-Rspamd-Queue-Id: A778D1A
X-Stat-Signature: tkrk9cnb6qme93oqpsczbnoqu5xwo39c
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX18/2PAYIm6viuYOjcRmJqKR45Qz8IUhrus=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=dE97FiIZEuJJdULBKMu+LqCaceZIjwRf/tc42fW1d/s=; b=Y8vd5b7x39UBct8N5Ub1wcULTVzM1oY6uoWtx8prXxpB7nLpiQG3BTqmY1PNA8GGTG+HlrimAx/s4VGMET1bIWuuSt5qPNxbaohpPqDrI74lnMpc1iEEWFogJKWu0aGtmSxQNNjZl78wG5uagsUvRvBl8oQ0tXiB/XbYc/4Oh+w=
X-HE-Tag: 1797886586-661166
X-HE-Meta: U2FsdGVkX1+48Vi0/m4b0ybyhrgwLmipgAV4ZBC9fAAJ/+lCItcMNH1Fz5y3qkJ1+/hdBDGrn4SART2Xt8le2wLx6HEu4ZngtKiyChx9qJ3cNBOBQsRFU+6nbcwp8tXiYFutjTgW4kx8EfWQtdwU2RmevyhAxKGRvcpvOr8Z8PTrVDNtUqvT7aHnlSaH6Lum5xNOPduzpkdoMT5GRMLbx9yzg9w3RsDFv+ZRSvr2t8lGMIeLhZ0pxWTasOU8ErBBM0dp9i3NhCc8FQVGaLaA0e8GHofSg9scDS9uR7x0i9dQ5SPdtHPrr/FFUguemkDDBepcZYIGbE7NiwN8pYZgolWFszTxXghgQmC49WJI7RxPDjPS95y+j81TMs6UDswZnjrNMN19ztlj1z5x8M2T1Q==

From: Steven Rostedt [BOT] <skippy-the-bot@goodmis.org>

This was discovered, debugged, fixed and tested by Claude (I'm calling it
"Skippy"!), while working on the scheduler governors. It took me a while
to understand what it found, but after asking it lots of questions, I
think I finally got it. Below is my own words, not Skippy's.

Basically if you have the following going on:

  A CPU bound fair task (F)
  A CPU bound FIFO task wakes up on the same CPU (R)

The RT task (R) is queued and the scheduler is called. As deadline comes
first:

  pick_task_dl() {
    dl_se = pick_next_dl_entity(); // returns fair server
    dl_se->server_pick_task() {
      fair_server_pick_task() {
        pick_task_fair() {
          /* F is still on the run queue as R just woke up */
          if (cfs_rq->curr && cfs_rq->curr->or_rq) // this is true
            update_curr_eevdf();
              update_curr() {
                dl_server_update() {
                  update_curr_dl_se() { // charges fairs time to server

 // Skippy's trace denotes that the server had 64us left and was charged
 // 828us for its current run time.

                  if (dl_runtime_exceeded() ...) { // returns true
                    dl_se->dl_throttled = 1;
                    dl_dequeue_entity(); // dequeues itself
                    start_dl_timer(); // rearms itself to replenish
                    // no longer left most and sets NEED_RESCHED;
                  }
                }
              }
            }
            // back in pick_task_fair()
            return p; // returns F
          }
        }
      }
      // back in pick_task_dl()
      if (!p) { // false as p is F
      }
      rq->dl_server = dl_se; // Just added the dequeued dl server
      return p; // Now F is back running
    }

What happens now? Each tick will charge the deferred server again on the
deferred path. Nothing gets updated and now F is actually starving R!

That's my take on what Skippy told me, in asking it lots of questions.
Now below, is the change log that Skippy wrote:

The fair server's pick, pick_task_fair(), first updates the runtime of
the running fair task, which is charged to the server. When that uses
up the server's runtime, update_curr_dl_se() throttles the server: it
dequeues it, starts its timer and reschedules. But the pick still
returns the fair task, __pick_task_dl() sets rq->dl_server and returns
it, and __schedule() clears the reschedule the throttle asked for.

The fair task then runs ahead of the RT tasks queued on the CPU, as if
the server had picked it, and nothing reschedules until something else
does. On the next tick the deferred server sees the time its task keeps
getting as fair time given outside of it: it starts a new period and
keeps pushing its activation out. So the RT tasks stay preempted for as
long as nothing else on the CPU wakes up or is woken, which a CPU-bound
FIFO task beside a CPU-bound fair task showed taking from tens of
milliseconds to over a second, the fair task getting 13% to 48% of the
CPU instead of the server's 5%.

Seen by tracing such a CPU: the server is picked with 64us left,
pick_task_fair() charges it 828us and throttles it, pick_task_dl()
returns the fair task, and that task then runs for 453ms while a FIFO
task woken on the CPU just before and the spinning FIFO task wait. In
another such overrun, with 71us left and 729us charged, the fair task
kept the CPU for 1.2s.

This became possible when __pick_next_task() started to put the
previous task after the pick rather than before it: until then the
running fair task had been charged, and the server throttled, before
the server's pick ran.

If the server's pick throttled the server, the server is no longer
queued: pick again.

Cc: stable@vger.kernel.org
Fixes: fd03c5b85855 ("sched: Rework pick_next_task()")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Steven Rostedt <skippy-the-bot@goodmis.org>
---
 kernel/sched/deadline.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index dfae08625342..025cfe0385ed 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -2836,6 +2836,13 @@ static struct task_struct *__pick_task_dl(struct rq *rq, struct rq_flags *rf)
 			dl_server_stop(dl_se);
 			goto again;
 		}
+		/*
+		 * The server's pick updates the current task's runtime, which
+		 * is charged to the server and can throttle it: then the server
+		 * is no longer queued and must not run @p. Pick again.
+		 */
+		if (dl_se->dl_throttled)
+			goto again;
 		rq->dl_server = dl_se;
 	} else {
 		p = dl_task_of(dl_se);
-- 
2.53.0

