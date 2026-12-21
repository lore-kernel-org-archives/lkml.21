Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797812162;
	b=tnF+Sjg3bcSdHFjo7raRVs3bFpNqV/jTixjGMwPhDIJuRYegVTcailr1J6L772r9JNra
	 LHbkirZ+ZdOj+iY5pt5ulINk3HbLxBBurm7US8GljihGPYfu5Umz3zgMiAHYFbXInMWq0
	 +lU0oIErdB2UY9/sTzexleUahlW4C7b0bvN07SZmlmApqzfvdqevMgCg8ns0JfRR1ULLi
	 XbTy1dJWoNWxumBewnlCCTUfbOkrhj70zWEFiTKa7jlcWt/KJf3lYBnpb8VI2NWBfxVlX
	 TUXzP9wIEtd/i+3+7O0Nmk68lcHTVas4m0Ag57A4FYlgrOSII5LsIh7JSu+tqeeKmRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797812162;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=22MmI9a8QW5KdK8kaipNWxkjBriCGy7oE8TB16KIndo=;
	b=QfJYpPQLzU8mqpbNd+xQekgoDQD/zT2wP2jQ95+dUkljl1g77GXIMNI7QpCWJcIx7RTY
	 ZHCi7cRwmrcvUoPIEnSz1UxjOXpkMwgMI6cgXQKexY+w6Ha9nagiTHlQOJWHl3rvcjmad
	 hfdSzsgBNDM0jXWyd0DqTDO3iNPgU8LOgNqvXijZwlMHVdZyaM16hpu/vRjwj81zdvF1o
	 BFvhA57/vxjMaVtUdwvKpqOsR/3DV6ls0/LzTeSTpNMl6pC2hYHWVrPvUnjLFav4e052/
	 dMwquHoaQoNAwasvzbt8dVMjl//kFnjgXf2tLbEMmv9wXk8m8cWThKATmPtHig/FXSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TTxJSUiy;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49DBB60A2629
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 00:16:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49DBB60A2629
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TTxJSUiy
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b7839816d1so5619695c88.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 16:16:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797812161; x=1798416961; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=22MmI9a8QW5KdK8kaipNWxkjBriCGy7oE8TB16KIndo=;
        b=TTxJSUiyembcDsaKrjvrqDQqJbBGhJDHkDNaOcz+OZt/cJUgg41SvOKy9vM4yryyD5
         ZGZjLvnB7t8UPsznpsSmmwf7YvwMSVBUH0JKK9TL/XfJxtBP1ZmW/Cc2IcDX6GgAAlOF
         rt6W8jQzf1UJ2Y+ilax8t+T37AkIiLPsPsHpJIijagH80khSYdOlMp42Io7F9J2On0Vd
         GwaomHkx7k2bT7LflMNsUC+sNc+gpX72sNsBLWf11wb/4Uzk6Y3OO7N7U2C8Z8u3jcSi
         XnOmWAEsZFhQC4gU1zzfStQB0+UPivj3V1IjHBcheIM+AqIJK484Eug7djzZ3SrdMNWg
         5sPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797812161; x=1798416961;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=22MmI9a8QW5KdK8kaipNWxkjBriCGy7oE8TB16KIndo=;
        b=WezbRbU1Bc+yRVqTf3BLsY6LaJikk0UAdUYsWalWUil/NUy/qrLCRD/rQIao3EiUfL
         6ApKfQbtOcITEvOmzsHSol4SXZci3y64e7+E7Ah/XqZ9xe1GIpJmDj42fzJJ/NeN+MDS
         czye79yKRxhF0nAFUfuwpBh0j1gQnYWS1+OZ49vBUoO9V5Y5YWDjU3cjXONkdwFvyBYv
         7BiUo+1f651cFiu97hTHcGXxhGmsn+negbekbnhc7GZPxvIa6XM85r3BkYIUcDrPTFL3
         ohHfVnq67J0fO85P3vaO0qNnvEOvygC3h7DiCQeHqreFNNf+X5CU+bK1zMuxGV07ZOhA
         AoMA==
X-Forwarded-Encrypted: i=1; AL+hErFd6uG1R30KuVSHSF8x6B7N0mRJXVdY4CsdXtWqlJjUJEaa7P4hLWL/xXbyryYUKLmIe0MZiM/4HrwWJ+M=@vger.kernel.org
X-Gm-Message-State: AB4q+uEtUb8dNrmgfBdzCtvD1HX7SU4/SR91S99DRe3aQZ0Nex8xNnH5
	Ncgg6KihCbrNj0nR507IqRyXdt0n3Y5KTkuz3gnS1eg9FbQmSTAiRzlV
X-Gm-Gg: AZFdTZclsastW9fFfrgGL5ygm3NqLTVDT5mk7Om3yOFfu/aUpR+Cwv3mvS/jDvgPaRB
	GcYWwBKU17adPCfIxA1Tn8zGjUynqMnTNTAu6chvHC4qbqMOZI4QRuSiUrT13zEOrE5TwDHWYIS
	RPFf4orf36ce2D/vJXua5DOKPGyoSVb/RJwdDGiTIsstCrWhHygAqUnGOWE5f6TmbSYc7uo5cB8
	mDTEz1+8ZQWpBCr82rLyvKHxd1DI+lLk4DV7C+/sOGRcZg8oJuewPpxoADCmsHkjR/ssumyK+74
	SfSA2KtRv2GgJXwQCSLHcNajf1Nqz0beS2d9WHDAA2INpr2VVsVH1TomRuDkuG07DmPKxqtl7FG
	Zf7x89SKric8aqNHu+/+zP4iN/5cyTV0NqoPqcEPkhTWdyfCcxvzGhYATY95lqluhaL6lnsBGXE
	fgpaUwHIj59VkXQBtXc1vo0wc6hcdMbMMEL+rtImqVpfvjXtRd37/mKTc9E1Jc67iSrKHduaTUL
	Wz8Ky9mQT2GdTO83+y++SAadWhciy00ZKHBVqbGlixQC7QFduKxsxpvoJMLm86uy5+C1oHWsVzF
	urNSLwsPfIadC6xFhEG+5bbfJo+Ld2sC46jwiensFbswoJ9wWR+FBI418zVQTFj2wgYmEoHhDH0
	T2UJ30DpG6FGtMbJou8Sa3fcleP3bW3ol03YnoNlOIFFA/jVGMeOii24SrMUPM+j7bhghx7ndlz
	5k0Ng=
X-Received: by 2002:a05:701a:c962:b0:1b3:aee5:20c5 with SMTP id a92af1059eb24-1c14f464045mr5388872c88.22.1797812161215;
        Sun, 20 Dec 2026 16:16:01 -0800 (PST)
Received: from server1868-4.tail96fc24.ts.net ([199.188.91.198])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb451f9sm19239306c88.7.2026.12.20.16.16.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 16:16:00 -0800 (PST)
From: Austin Schuh <austin.linux@gmail.com>
To: Xin Long <lucien.xin@gmail.com>,
	Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>
Cc: linux-sctp@vger.kernel.org,
	netdev@vger.kernel.org,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Austin Schuh <austin.linux@gmail.com>
Subject: [PATCH net v2 6/9] sctp: only abort the partial delivery a FORWARD TSN skips
Date: Sun, 20 Dec 2026 16:15:48 -0800
Message-ID: <20261221001551.3139473-7-austin.linux@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261221001551.3139473-1-austin.linux@gmail.com>
References: <20261221001551.3139473-1-austin.linux@gmail.com>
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

sctp_report_fwdtsn() aborts partial delivery unconditionally, even when
the message being handed over is live and the FORWARD TSN is about an
earlier one, as a retransmitted FORWARD TSN often is.  The application
loses a reliable message, the rest of its fragments are stranded in the
reassembly queue, and the stream stalls until the association dies.

Track which message partial delivery is on and the TSN of its first
fragment, and abort only if the FORWARD TSN skips that message.  The new
cumulative TSN only moves over TSNs that were acked or abandoned, and a
sender assigns the fragments of a message TSNs in sequence (RFC 9260,
Section 6.9), so the message is skipped if the cumulative TSN reaches
its first fragment.  It may stop anywhere in the message: a sender
without "sctp: send a FORWARD TSN for the unsent rest of an abandoned
message" frees the rest without TSNs.  A FORWARD TSN about an earlier
message stays below it.  An ordered message named by a FORWARD TSN is
skipped too, also if the cumulative TSN doesn't reach it, which only a
peer that breaks RFC 3758 sends.  An unordered message can only be
skipped by TSN.

Partial delivery can now go on while sctp_ulpq_skip() releases messages
from the ordering lobby.  A whole message reassembled from fragments
keeps the flags of its first fragment, so sctp_ulpq_tail_event() would
put it on the receive queue as the end of the message in partial
delivery.  Send it to the partial delivery lobby, like a message that
wasn't fragmented.

This needs "sctp: only start partial delivery when the message can
finish", earlier in this series, and should be backported with it.
Without it, partial delivery can start on a message above the
cumulative TSN.  A FORWARD TSN for the messages below it then moves the
cumulative TSN past the fragments already queued, and the partial
delivery this keeps doesn't continue until more fragmented data arrives.

Found with a stress test program we wrote while working on our userspace
SCTP message bridge application.  It sends large messages, some with
PR-SCTP lifetimes, over a link with loss and reordering added by netem
to a receiver with SCTP_PARTIAL_DELIVERY_POINT set.  On an unmodified
distribution 7.1.3 kernel in a VM, a live reliable message was lost in
3 of its 8 cases.  On a stock 6.12.121 kernel on an ARM64 board, one
case lost the association in 2 of 2 passes, though it also needed other
fixes to pass.

The fwdtsn_beside_live_pd case of sctp_inject.sh, added later in this
series, reproduces this on net/main.  Without this patch, the partial
delivery is aborted and the rest of the message is never delivered.
With it, the case passes.  The fwdtsn_skips_unordered_pd and
fwdtsn_skips_ordered_pd cases check that a partial delivery the
FORWARD TSN does skip is still aborted, and only once.
fwdtsn_reaches_unordered_pd and fwdtsn_reaches_pd_start check the same
for a FORWARD TSN that stops at a fragment handed over, the last or the
first, fwdtsn_names_ordered_pd for one that names the message and stops
at its first fragment, and fwdtsn_names_pd_only for one that only names
it.  pd_lobby_reaped checks that a message the FORWARD TSN releases on
another stream waits for the partial delivery to end.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Austin Schuh <austin.linux@gmail.com>
---
 include/net/sctp/ulpqueue.h  |  7 +++++++
 net/sctp/stream_interleave.c | 10 ++++++++--
 net/sctp/ulpqueue.c          | 35 ++++++++++++++++++++++++++++++++---
 3 files changed, 47 insertions(+), 5 deletions(-)

diff --git a/include/net/sctp/ulpqueue.h b/include/net/sctp/ulpqueue.h
index d0ea6e4a713d..fc3eccfe30d7 100644
--- a/include/net/sctp/ulpqueue.h
+++ b/include/net/sctp/ulpqueue.h
@@ -28,6 +28,13 @@
 /* A structure to carry information to the ULP (e.g. Sockets API) */
 struct sctp_ulpq {
 	char pd_mode;
+	/* The message in partial delivery, and the TSN of its first
+	 * fragment.
+	 */
+	__u32 pd_first_tsn;
+	__u16 pd_sid;
+	__u16 pd_ssn;
+	bool pd_unordered;
 	struct sctp_association *asoc;
 	struct sk_buff_head reasm;
 	struct sk_buff_head reasm_uo;
diff --git a/net/sctp/stream_interleave.c b/net/sctp/stream_interleave.c
index 762a8bdeecac..b05ef8f894ed 100644
--- a/net/sctp/stream_interleave.c
+++ b/net/sctp/stream_interleave.c
@@ -1254,8 +1254,14 @@ static void sctp_report_fwdtsn(struct sctp_ulpq *ulpq, __u32 ftsn)
 	sctp_tsnmap_skip(&ulpq->asoc->peer.tsn_map, ftsn);
 	/* purge the fragmentation queue */
 	sctp_ulpq_reasm_flushtsn(ulpq, ftsn);
-	/* Abort any in progress partial delivery. */
-	sctp_ulpq_abort_pd(ulpq, GFP_ATOMIC);
+	/* Only if this skips the message in partial delivery.  ftsn only
+	 * moves over TSNs that were acked or abandoned, and the fragments
+	 * of a message have consecutive TSNs, so reaching its first one is
+	 * enough: a sender may have freed the rest without TSNs.
+	 * sctp_ulpq_skip() catches the message being named past ftsn.
+	 */
+	if (TSN_lte(ulpq->pd_first_tsn, ftsn))
+		sctp_ulpq_abort_pd(ulpq, GFP_ATOMIC);
 }
 
 static void sctp_intl_reasm_flush_mid(struct sk_buff_head *reasm, __u16 sid,
diff --git a/net/sctp/ulpqueue.c b/net/sctp/ulpqueue.c
index 6ad23079f654..143c9b6ed18c 100644
--- a/net/sctp/ulpqueue.c
+++ b/net/sctp/ulpqueue.c
@@ -179,6 +179,16 @@ static void sctp_ulpq_set_pd(struct sctp_ulpq *ulpq)
 	ulpq->pd_mode = 1;
 }
 
+/* Remember which message @event, the start of a partial delivery, is from. */
+static void sctp_ulpq_pd_track(struct sctp_ulpq *ulpq,
+			       struct sctp_ulpevent *event)
+{
+	ulpq->pd_first_tsn = event->tsn;
+	ulpq->pd_sid = event->stream;
+	ulpq->pd_ssn = event->ssn;
+	ulpq->pd_unordered = !!(event->msg_flags & SCTP_DATA_UNORDERED);
+}
+
 /* Clear the pd_mode and restart any pending messages waiting for delivery. */
 static int sctp_ulpq_clear_pd(struct sctp_ulpq *ulpq)
 {
@@ -196,6 +206,17 @@ static int sctp_ulpq_clear_pd(struct sctp_ulpq *ulpq)
 	return sctp_clear_pd(sk, asoc) | ret;
 }
 
+/* A whole message: not fragmented, or reassembled from all its fragments,
+ * which keeps the flags of the first one.
+ */
+static bool sctp_ulpevent_is_whole(const struct sctp_ulpevent *event)
+{
+	__u16 frag = event->msg_flags & SCTP_DATA_FRAG_MASK;
+
+	return frag == SCTP_DATA_NOT_FRAG ||
+	       (frag == SCTP_DATA_FIRST_FRAG && event->msg_flags & MSG_EOR);
+}
+
 int sctp_ulpq_tail_event(struct sctp_ulpq *ulpq, struct sk_buff_head *skb_list)
 {
 	struct sock *sk = ulpq->asoc->base.sk;
@@ -239,8 +260,7 @@ int sctp_ulpq_tail_event(struct sctp_ulpq *ulpq, struct sk_buff_head *skb_list)
 			 * because we don't truly support stream interleaving.
 			 */
 			if ((event->msg_flags & MSG_NOTIFICATION) ||
-			    (SCTP_DATA_NOT_FRAG ==
-				    (event->msg_flags & SCTP_DATA_FRAG_MASK)))
+			    sctp_ulpevent_is_whole(event))
 				queue = &sp->pd_lobby;
 			else {
 				clear_pd = event->msg_flags & MSG_EOR;
@@ -522,8 +542,10 @@ static struct sctp_ulpevent *sctp_ulpq_retrieve_reassembled(struct sctp_ulpq *ul
 			retval = sctp_make_reassembled_event(asoc->base.net,
 							     &ulpq->reasm,
 							     pd_first, pd_last);
-			if (retval)
+			if (retval) {
+				sctp_ulpq_pd_track(ulpq, retval);
 				sctp_ulpq_set_pd(ulpq);
+			}
 		}
 	}
 done:
@@ -698,6 +720,8 @@ static struct sctp_ulpevent *sctp_ulpq_retrieve_first(struct sctp_ulpq *ulpq)
 done:
 	retval = sctp_make_reassembled_event(ulpq->asoc->base.net, &ulpq->reasm,
 					     first_frag, last_frag);
+	if (retval)
+		sctp_ulpq_pd_track(ulpq, retval);
 	return retval;
 }
 
@@ -1012,6 +1036,11 @@ bool sctp_ulpq_skip(struct sctp_ulpq *ulpq, __u16 sid, __u16 ssn)
 	if (SSN_lt(ssn, sctp_ssn_peek(stream, in, sid)))
 		return false;
 
+	/* Its next fragment may be above the ftsn, see sctp_report_fwdtsn(). */
+	if (ulpq->pd_mode && !ulpq->pd_unordered && ulpq->pd_sid == sid &&
+	    !SSN_lt(ssn, ulpq->pd_ssn))
+		sctp_ulpq_abort_pd(ulpq, GFP_ATOMIC);
+
 	/* Mark that we are no longer expecting this SSN or lower. */
 	sctp_ssn_skip(stream, in, sid, ssn);
 	sctp_stream_in(stream, sid)->skip_mid = ssn;
-- 
2.47.3

