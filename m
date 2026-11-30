Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796035961;
	b=40pALF/O78e7hQlzoq7Fau4c6i+mqnMqOIRsgJmL6O8CalpPF5dYNRl8V0AJ+PAuge4i
	 qJMDS5hea2atOvWWpsYU3/dJkjimS2g6Okli91EhWNpsGEpxbICZbHTYBiQ1h9uIyW8Oe
	 nZ4i7zkt8ybzF5tH7OmO7lyr5j0GFlAEmznFlfh+wtpUoEgtZXsrICwkDei3MP0kxP/ap
	 O4yRj1sCFr59YZD9FCMLucDPL62W8iuZlmVFKKMFalcMuAYSCwrOfg74ZXr89Y/TplETI
	 oCrdgJpQmopn3JHgsWQysowBaQ8qaEFD+vphZxd+JC0MxnMSCjxg7hieV8g4qxJKplw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796035961;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tz3XqB17235jPogabVs69xSitmGlJ7S5OXaue9+eSI0=;
	b=ZUfq9OI50Vb0K1ayVNEZgfRN75loNNR7hMQXV9dXsqMtddkuy35XWRj4g2VVlk4LCaIq
	 fxSrJymXFD+djKnx5ZPbIrFJ4yYlgGXvYhxncVadWzIkzdu/aQpQf5zLQYWjMrjqllUeF
	 zXK7jHoTgF98wwt4Q741Vj+uJ4F7tX/YTMuHZ2mE5hd+GDt+3RsGsY9Hsrc4ZUMdkB6y8
	 paOrupq2sV77nw2CATYx5RQsqwy6JDVpH0uw5TedLQUk+JDlnKdruacN4VwowiCvXktjD
	 mfe6wbH3JmOIkM6bZ4IdnKubd9lwXOIsQyjmfg7BhqHPDpwfNyUn5MZ3zmjqq5pPCsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=F9JVW+JJ;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4E1F606A32E
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:52:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4E1F606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=F9JVW+JJ
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-385c497bf94so13321880eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 02:52:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796035959; x=1796640759; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tz3XqB17235jPogabVs69xSitmGlJ7S5OXaue9+eSI0=;
        b=F9JVW+JJfXVEzvOl78Xbq5ki55Tnq6gfwkdm0iIeQxyMklOlKR0w64EjWsv3X01vfR
         aqL8ihCkV+LICsGGxi7p9cRjPIbnb+KiOKvffK4PSCCrnkWvhnq3V3a3cWqSe+G+f3J8
         awO5k+gvF/h9WkI2lQhsC6Jo4V7Cp3nceniOg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796035959; x=1796640759;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tz3XqB17235jPogabVs69xSitmGlJ7S5OXaue9+eSI0=;
        b=D4Se5hUUsG4yHbT+uYHllI272tBgGlgRiV47oSywaLf0bc1jLHpUGBLatNuU8m+qR5
         zNTNcdbnS7+XInB5bJWlB+P504NIJvfSkIsnDLin8Ue+k2AR0d1qnaqblNDi4PAej4YS
         ZeI11iq3VIDWJ7Zxib0fzID2VVkgZqorzjYxEWcLKNnOhMel6XIOEEODlW3+I93eij2f
         ad16lJ9NlGLqIhDAFu5phyiFBHKhkDV5Cn4zQN83oFmV8KBJ+RW4+Kc6Jj0xXpQhW496
         IJPbA5fjf0IepTlTnpdKxTESqpB4saZ0WMLT2KxvJHQNZWY3f5dqg7hZYdhXGC7O7qNA
         ddBQ==
X-Forwarded-Encrypted: i=1; AL+hErFTC5Bk3rQeX4ic//yY2bom8Tsrtn7UeNXoO+SM6A16iv2MZguaRziK0s5Z4mNZ+SGzeHdJJAWk6BhfhhU=@vger.kernel.org
X-Gm-Message-State: APuU4Z8a1RMElpV+2TqDfgTpVG5YhlSWM0bKAjIiG1gR9Irrm6WV23CJ
	iWe/J+2UCjOzPXhYseyKR1gzxKiiT63WoEkPlM1ywixYxJjG8bTiFdgU+zDCjTAD6wMItZgTxjY
	XlziE4s8QEQ==
X-Gm-Gg: AZFdTZdVtFkEgQdnkaEK2cTiHRiz/XjZHtKntQ4gL6gPqNLNZ1Q90U8GUUuPKmrHUWC
	iJ/e4lq69PuXcpc20Gz4UpW5jz2ur6S1sc0TRyR0nKe247NblS9KUdhA+KdTzvUjTAbR8xOovUj
	Xbiy5s1ebSl/ByxdiiF37bc1xgsy9lVQqnFlg3jB1byw5MeS7Qqutbe1PUZXier1wlPHFgmlKtA
	VL5CvdpcbaroxDirUrKHS2IkCtCOkmxiU+93GqbYNX29cZlqlo2EillrYr0FgmVaqCBLbWgbcaR
	2TFZZrw0kWhATkfw4yoReCZa2bXWPUFLg4PgN0GAlUs+dUQmIn/TifGYNdWvndQG1iSlMY6Ruzw
	mu8KgBOF6fPu8hvcIA37aCefEkJjZSYHB6ctNv6fLWer/M0UCxMZA35HUYSIA86Du98Icv6gySn
	rb0SSn5m+uDjztRIJ/7Sz+uYYF+ZWbIu7zOpRFdbR2MM0+8T1g4s3bYluyInkpo47uzO0EGrUCr
	yHYOcxz1L+AaTRfxW5aOjWDeAl0obzUXshtK0zdVlHOUhQEOPcJM8fi7GXHeLEmkWZIV7nG1zM6
	cPWGWIfo0p20twRPRznEU1CfpsnCfim7AhBP6+e1hsGdQYXlpuUFcuWEIqLne/6NFqIbRRP/VZd
	0B1u4ajENa0Aius9BkB+8dWtcSu+7XHxBZEZ3pToriDL1Xkkk37rVMyA8tdMZWonTOqNy2HEphE
	ahS4sIJRf1Iw==
X-Received: by 2002:a05:7300:ce11:b0:385:774:fb23 with SMTP id 5a478bee46e88-3856e63b5cdmr34471621eec.6.1796035958697;
        Mon, 30 Nov 2026 02:52:38 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385677c371esm98759126eec.23.2026.11.30.02.52.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:52:38 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: Robin van der Gracht <robin@protonic.nl>,
	Oleksij Rempel <o.rempel@pengutronix.de>,
	Oliver Hartkopp <socketcan@hartkopp.net>,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	linux-can@vger.kernel.org
Cc: kernel@pengutronix.de,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: [PATCH can v5] can: j1939: reject an out-of-range data packet offset
Date: Mon, 30 Nov 2026 16:22:33 +0530
Message-Id: <20261130105233.2512536-1-piyus@iiitd.ac.in>
X-Mailer: git-send-email 2.34.1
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

j1939_xtp_rx_dpo_one() takes the peer's data packet offset and stores it
without checking it against the session:

	session->pkt.dpo = j1939_etp_ctl_to_packet(skb->data);

j1939_session_skb_get_by_offset() then looks for a buffered skb at
pkt.dpo * 7, and j1939_xtp_rx_dat_one() copies into the session's skb at
that offset.  An offset past the session's packet count has no skb behind
it, so the lookup returns NULL and the session completes with nothing to
hand to its sockets.

Reject an offset that is not below session->pkt.total and abort the
session, so the peer is told rather than left waiting.

Abort with J1939_XTP_ABORT_BAD_EDPO_OFFSET, which is the J1939-21 reason
for exactly this and reports EPROTO to local sockets.  Earlier revisions
used J1939_XTP_ABORT_FAULT, which puts "retransmit limit reached" on the
bus and ENOTRECOVERABLE on the error queue.

Deactivate the session rather than leave it to its abort timeout.  An ETP
sender does not wait for the abort, so the ETP.DT frames already on their
way arrive next, fail j1939_xtp_rx_dat_one()'s last_cmd check and reach
out_session_cancel, which cancels the timers and then calls
j1939_session_cancel() - a no-op once the state is WAITING_ABORT.  That
leaves the session on the active list with no timers running, holding its
queued skb and its netdev reference for good.
j1939_xtp_rx_rts_session_active() forces deactivation for the receiver for
the same reason.  Deactivating unconditionally also removes the need to
sample session->state before cancelling, which raced with
j1939_tp_rxtimer() setting WAITING_ABORT in between.

Ignore a DPO on a session that is already waiting for its abort.  Without
that, an in-range offset on such a session still resets its timeout and
queues an RX_DPO behind the RX_ABORT already queued, and the data packets
that follow are copied into a session nobody is going to read.

An EOMA can arrive for such a session too.  Completing it then would hand
its data to the receiving sockets and queue a second RX_ABORT, so
j1939_xtp_rx_eoma_one() leaves a cancelled session to the abort path.

Both of those two return without ending the session, so a peer can repeat
them for as long as the abort timeout lasts; their messages are therefore
rate-limited.  The out-of-range message is not, because that path tears the
session down and because its neighbours in j1939_xtp_rx_dat_one() print the
same class of peer-triggered protocol error unconditionally.

Two related fixes are deliberately not in here, so that this one stands on
its own and can be applied in any order:

 - the NULL skb this used to produce is handled as a mitigation for stable
   by "can: j1939: do not pass a NULL skb to the socket layer".
 - j1939_session_completed() still takes the message from the window the
   peer's last DPO named, because j1939_session_skb_get() returns
   j1939_session_skb_get_by_offset(session, session->pkt.dpo * 7).  With
   the check above the offset is in range, so there is an skb there, but
   for a multi-block ETP transfer it is not the start of the message.
   That is its own fix and follows separately.

This patch is the protocol fix and deliberately has no Cc: stable.

Found by AI-driven fuzzing built on top of syzkaller; the analysis was
then checked by hand against the code.

Fixes: 9d71dd0c7009 ("can: add support of SAE J1939 protocol")
Link: https://lore.kernel.org/all/sashiko-outbox-240339@kernel.org/
Co-developed-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
---

This is v4's 2/2 split: the range check, which stands alone, and the
completion-path fix that was bundled with it, which does not.  Only this half
is being sent now.

It no longer depends on "can: j1939: do not pass a NULL skb to the socket
layer" <https://lore.kernel.org/all/20261130101232.2464732-1-piyus@iiitd.ac.in/>.
That patch and this one touch disjoint functions, so they can be applied in
either order.  v4's 2/2 did not apply without it, which is why it was a
series.

Changes in v5:
 - sent on its own instead of as 2/2 of a series, as asked
 - [PATCH can] rather than [PATCH net], as asked
 - the completion-path change (j1939_session_completed() looking the message
   up at offset 0) is split out into its own patch.  It is the only part that
   touched the same lines as the NULL-skb patch, and it is a different bug:
   the lookup is wrong for a multi-block ETP transfer even when the offset is
   in range
 - abort with J1939_XTP_ABORT_BAD_EDPO_OFFSET, not J1939_XTP_ABORT_FAULT
 - deactivate the session unconditionally after the cancel, instead of only
   when it was already dying.  This is what stops the ETP.DT frames that
   follow a rejected DPO from stranding the session, and it also removes the
   sample of session->state that raced with j1939_tp_rxtimer()
 - ignore a DPO on a session that is already waiting for its abort
 - rate-limit the two guard messages, which return without ending the
   session, so a peer cannot use them to flood the log

The last four come from the Sashiko AI review of v4 2/2
<https://lore.kernel.org/all/sashiko-outbox-240339@kernel.org/>, which was
right on all of them.

v4 series: https://lore.kernel.org/all/20261130033422.2143435-1-piyus@iiitd.ac.in/
v4 2/2:    https://lore.kernel.org/all/20261130033422.2143435-3-piyus@iiitd.ac.in/
v3:        https://lore.kernel.org/all/20261124181757.638280-1-piyus@iiitd.ac.in/

 net/can/j1939/transport.c | 51 ++++++++++++++++++++++++++++++++++++++-
 1 file changed, 50 insertions(+), 1 deletion(-)

diff --git a/net/can/j1939/transport.c b/net/can/j1939/transport.c
index 8fcfd13e5e6f..37a253c89232 100644
--- a/net/can/j1939/transport.c
+++ b/net/can/j1939/transport.c
@@ -1418,6 +1418,19 @@ j1939_xtp_rx_eoma_one(struct j1939_session *session, struct sk_buff *skb)
 
 	netdev_dbg(session->priv->ndev, "%s: 0x%p\n", __func__, session);
 
+	if (session->state >= J1939_SESSION_WAITING_ABORT) {
+		/* This session has been cancelled and is waiting for its abort
+		 * to go out.  Completing it here would hand its data to the
+		 * receiving sockets and queue a second RX_ABORT, so leave it to
+		 * the abort path.
+		 */
+		if (net_ratelimit())
+			netdev_info(session->priv->ndev,
+				    "%s: 0x%p: EOMA on a cancelled session\n",
+				    __func__, session);
+		return;
+	}
+
 	session->pkt.tx_acked = session->pkt.total;
 	j1939_session_timers_cancel(session);
 	/* transmitted without problems */
@@ -1823,14 +1836,50 @@ static void j1939_xtp_rx_dpo_one(struct j1939_session *session,
 				 struct sk_buff *skb)
 {
 	const u8 *dat = skb->data;
+	unsigned int dpo;
 
 	if (j1939_xtp_rx_cmd_bad_pgn(session, skb))
 		return;
 
 	netdev_dbg(session->priv->ndev, "%s: 0x%p\n", __func__, session);
 
+	if (session->state >= J1939_SESSION_WAITING_ABORT) {
+		/* This session has been cancelled and is waiting for its abort
+		 * to go out.  Taking a new offset here would reset its timeout
+		 * and queue an RX_DPO behind the RX_ABORT already queued, and
+		 * the data packets that follow would be copied into a session
+		 * nobody is going to read.  Leave it to the abort path.
+		 */
+		if (net_ratelimit())
+			netdev_info(session->priv->ndev,
+				    "%s: 0x%p: DPO on a cancelled session\n",
+				    __func__, session);
+		return;
+	}
+
+	dpo = j1939_etp_ctl_to_packet(dat);
+	if (dpo >= session->pkt.total) {
+		netdev_info(session->priv->ndev,
+			    "%s: 0x%p: data packet offset %u is not below the %u packet(s) of this session\n",
+			    __func__, session, dpo, session->pkt.total);
+		j1939_session_timers_cancel(session);
+		j1939_session_cancel(session, J1939_XTP_ABORT_BAD_EDPO_OFFSET);
+		/* Force deactivation, as j1939_xtp_rx_rts_session_active() does
+		 * for the receiver.  The abort frame has already gone out, and
+		 * an ETP sender does not wait for it: the data packets that
+		 * follow this DPO reach j1939_xtp_rx_dat_one(), whose last_cmd
+		 * check takes them to out_session_cancel, which cancels the
+		 * timers and then calls j1939_session_cancel() - a no-op on a
+		 * session already in WAITING_ABORT.  That would strand this
+		 * session on the active list with no timers, holding its skb
+		 * and netdev references for good.
+		 */
+		j1939_session_deactivate_activate_next(session);
+		return;
+	}
+
 	/* transmitted without problems */
-	session->pkt.dpo = j1939_etp_ctl_to_packet(skb->data);
+	session->pkt.dpo = dpo;
 	session->last_cmd = dat[0];
 	j1939_tp_set_rxtimeout(session, 750);
 

base-commit: 9437ee8b6cf607e883b36e44bd755968daaebd48
-- 
2.34.1

