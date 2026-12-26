Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798326887;
	b=4R2m2u+PNpdC78XPGY2aZp78Yyo/iPvWs2gw143ss0YeiF+B+mUEZvo+mRpkoVs0D43y
	 slWJxZ/eYaqmRLIoMuxflsz6hNFJZidn49TsmoHEOZn2SH/18FOuKIleu/cW9V5u8nkiw
	 7+TvcRgJv0oVwC8bd1FqzgpIkwVh9qAryDCryhQbYfloYk2OcaWshrf44k3CwKZq3RHmR
	 gf8Nk2q8dsSM2TXqVAw6E7HWZUfQAPj+N8Bj50hpwmO+ZktaV7JGEJI8ImZzFNqWXSWpp
	 AF/FWmEp5Tk8ti4gi+EMIdw54N3lr3AVV6OdxBut0FhqAVh5EyUb7sPF+yOX3pwn7ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798326887;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ESfew9tsPb7WL8V2y1N62OWkIbzIjMjpcWq8Fhj6Xss=;
	b=HRyXU2mx6LrjS+YyME5D3eQaRHtQDkkA7KxRIItVmQAvHGtNyJqThrzf9u2105xLXQnb
	 cagzLJ5N/SZAAGUrarqDIl+usVa9zRXmJKnBEsK5t0HqTIXXnSn4kAFZJ2OAUZ2lybsAD
	 CzWrJ3nMkV1JxF9gbYdkxpcls0KXlJei9BxalK1Sd9ohSomZ8F/w1q/icQc33yXBXFZ2K
	 P4yEju9TR0FvCuzKr9D33Usr+yBKDQyntrXZIld5CrQxmAVGNxAhzab57cj9HBJZqFF6i
	 iyU/SBuxZqDDuJsQ/WOvC2+B7hBy4TMWtgU2axdPdcH6JkT2cYvA3hsNdq3wXrP8/JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UWMJDLlh;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ADA1606A323
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 23:14:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8ADA1606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UWMJDLlh
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-387486ad5abso7854079eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 15:14:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798326887; x=1798931687; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ESfew9tsPb7WL8V2y1N62OWkIbzIjMjpcWq8Fhj6Xss=;
        b=UWMJDLlhLnuiAY2LG7N1GWbwQBAowU9tHM7mOytkVggzEGK40ANdWoZcwza/Byu+Wc
         mtq0NSFH92KOgwJJgXfh8hZgjOeDy6cIYvqYolWeyGGcDUsYHK/lL48ttd+EX9Qkvre0
         Gzr65+eUAdlhnO55lEaWWGSSxgBIcGIS0etDRktlD3jJhF5FQnR+kFjy+Hfo+t5VqLtZ
         a0MpCRZPPJZYVzmI/58rqsZcPzFMHNPRRSAab6/EJxbNhZwOR7rg1cqVt7GfPn0W9bXf
         mh0bhMw+5rvef8fRy6MjyBxd7rugi8G4DJfwKZAeliyZ3uEB2BIQV8AYhkpUXOPW3wls
         hc+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798326887; x=1798931687;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ESfew9tsPb7WL8V2y1N62OWkIbzIjMjpcWq8Fhj6Xss=;
        b=pzc8js7wbSSANnO06hJD5euBdEv6mhkZ1fFA+gwFth61nRxVWbIQdunhaq/G552akD
         LCS9VnJZQ7b6ST/JpQ9r0h+oPRY+WxUcviQChEjWiNKrH4kRaXtkJRlLCz01ZcuIy57v
         OG4PYNZCnfcCZ/CXiFXHeqeGdp1IJr3uEhMmwzAFL8Z9po39CVw6iRij86TT0xCmxJ2H
         0CzQZnzsKeFdBN6yMT/mGWyVmzIhtP2PTD8k4XVza4rYvXZsh65FpHbHaBeOpbt5vDas
         UzUnOIoaGCLIr9Ev6iIBja9ib287Gfn87kX/8DlEZyaqlz8OV+ovIOpZALHGjikND8TX
         rgzA==
X-Forwarded-Encrypted: i=1; AL+hErE+r0d9rCsYw9a0p1TZQ6/iRqQu3j3AkO87JPT2EjJkyxjdpbbqHvZJfQK61/1PX2054WzwAQfBvs30VAg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFCNBKWSSeMnJ04lXuIYCj3j9OwilMjwWvvlMqRt4NW9T0trzFe
	rmlDpzZSbJss9TIfPGw7D0Pp9qK+VBAq587FA97tRv7LM5SdxAEYVAW0
X-Gm-Gg: AZFdTZfYeWwQhdglAL4jYiPuLVWDN0YZwMfh7tu3SF9e7DFSp95+YQS+m9CtyDTA11H
	1+mHU/1/ZK/NkQS6qjE5DORBNRcezkHqHM79MtaL0m2kDI1TZxRmChPe3DEq52Mr/B9S1O4LX2h
	yF88haEzpMZAQzl7rOdSXKJxmcuC4DEKpjfQbHkGR7yYFeT3zyzeGo/KY4Vf84jK5Hri8+UhVzU
	FqsGHKajycFasNMWrhPuX7eKrp/3M/0D9UHdDtGbwVACThO/SRYTjHkDfGd2PbN2NORg8bIG9Ru
	8x2ngJpG5pB9apNs4deErkPdywXo6VzFckIxKW1u33/q8vVoVnS17/CUZqyqvklRNezuN5F2PHs
	mqrHjSg/COwVJ+o5XdvGq6wlTS4UneRbcB5v45RQtNcSfIENlsczYP6GrwY/qe9Z3Rj1iywh3SZ
	h1g25AflkUntOUws1UCRcOlzoOtas5qPI5Pfl8BhsySXYRHphoP7pDkjVUnvd0ULFKumPcwcXS2
	HpkGFC9hiO2RTF5lczGB+WTwLJCOsX5uX4ididRPaPqDwz0hCetwalPMhgXllSlKqt+XpOQdD+R
	S0D43ONAzVWXi+Ov4+OeE8CzZqwYP11fjJWK8pMrRb8Odbcq8HuSMOy1NhaAsjMxRd0zDKKqkLw
	LM+VbPJdz2eNHD8oLTN7T1LNPOLvKXCUb3uUDSuvNsWwvKCrvCLt/PynWQPDJ5+DxWyyoft6sT2
	GQshedFIIedyktiaE3Z2gpt34=
X-Received: by 2002:a05:7300:434b:b0:386:b494:864e with SMTP id 5a478bee46e88-38b277e6304mr22199188eec.15.1798326886765;
        Sat, 26 Dec 2026 15:14:46 -0800 (PST)
Received: from server1868-4.tail96fc24.ts.net ([199.188.91.198])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3ca39f9asm10252859eec.19.2026.12.26.15.14.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 15:14:46 -0800 (PST)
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
	Minghui Zhang <zhangminghui01@kylinos.cn>,
	Austin Schuh <austin.linux@gmail.com>
Subject: [PATCH net v3 06/10] sctp: end partial delivery when the association restarts
Date: Sat, 26 Dec 2026 15:14:33 -0800
Message-ID: <20261226231437.304988-7-austin.linux@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261226231437.304988-1-austin.linux@gmail.com>
References: <20261226231437.304988-1-austin.linux@gmail.com>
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

If the peer restarts the association while a message is in partial
delivery, the kernel stops delivering data to the application, unless
I-DATA is in use.  The association stays up and the kernel keeps
acknowledging new data, but recvmsg() never returns it.

In partial delivery, the kernel gives the application the first part of
a message before the rest has arrived.  Without I-DATA, it holds back
everything else the association receives until that message ends.  A
restart frees the rest of the message, but sctp_assoc_update() leaves
partial delivery on.  The message can then never end, so:
 - Whole messages and notifications, including the one for the restart,
   stay in the partial delivery lobby.  Fragmented messages stay in the
   reassembly queue.
 - With fragment interleave off, the default, messages from every other
   association on the socket are held in the lobby too.
 - The held data uses up the receive window, so in the end the peer
   can't send either.
 - Only a FORWARD TSN ends it, and a peer only sends one if it uses
   PR-SCTP and abandons a message.

With I-DATA, the kernel still delivers new messages.  But it never tells
the application that the rest of the partly delivered message won't
come.

Fix it by ending partial delivery when the restart flushes the queues.
The abort_pd operation does that, and sends the application
SCTP_PARTIAL_DELIVERY_ABORTED.  For I-DATA the event names the message,
so call it before sctp_stream_clear() resets the streams.

Sashiko's review of v2 of this series led to this.  It noticed that
"sctp: only abort the partial delivery a FORWARD TSN skips", later in
this series, stops a FORWARD TSN from ending this state.

The restart_ends_pd and restart_ends_pd_idata cases of sctp_inject.sh,
added later in this series, reproduce this on net/main.  Without this
patch, the kernel delivers nothing after the restart in restart_ends_pd,
and doesn't send SCTP_PARTIAL_DELIVERY_ABORTED in either case.  With it,
both pass.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Austin Schuh <austin.linux@gmail.com>
---
 net/sctp/associola.c | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/net/sctp/associola.c b/net/sctp/associola.c
index c5d520c8d799..0c9e0740bdbc 100644
--- a/net/sctp/associola.c
+++ b/net/sctp/associola.c
@@ -1135,17 +1135,22 @@ int sctp_assoc_update(struct sctp_association *asoc,
 		asoc->ctsn_ack_point = new->ctsn_ack_point;
 		asoc->adv_peer_ack_point = new->adv_peer_ack_point;
 
-		/* Reinitialize SSN for both local streams
-		 * and peer's streams.
-		 */
-		sctp_stream_clear(&asoc->stream);
-
 		/* Flush the ULP reassembly and ordered queue.
 		 * Any data there will now be stale and will
 		 * cause problems.
 		 */
 		sctp_ulpq_flush(&asoc->ulpq);
 
+		/* That frees the rest of a message in partial delivery.
+		 * End it, before the streams forget which message it was.
+		 */
+		asoc->stream.si->abort_pd(&asoc->ulpq, GFP_ATOMIC);
+
+		/* Reinitialize SSN for both local streams
+		 * and peer's streams.
+		 */
+		sctp_stream_clear(&asoc->stream);
+
 		/* reset the overall association error count so
 		 * that the restarted association doesn't get torn
 		 * down on the next retransmission timer.
-- 
2.47.3

