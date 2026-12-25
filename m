Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798227185;
	b=CsEe4kVDMz8ScCccfskOVFzMWENQOKG8i4+Gu1Mv170gyMY2Z+xqnqmlBpZ92OPCvFKM
	 PtUESuSHFOQYQ5J6d25KQlFkgg2nokVmQAVjvdi+sycF9xPX+t/YtkK+GNb1t50+HPX1q
	 bJfLoh+U3ZzxtfocgVD5EoWkyNcZmMF7zedwRyte/EtGsIEr1cVU5+GG2T6uskIAg4FCh
	 ubASo/MD+fQm9fMuzlauSCWsSMuok4zxRFEWqLAAGdJE+JzLonsN1vm1psb2XHzPxK9De
	 37YpFtm14dFYJuSactNeB8AZoqWPYUYYnqskXigYUuTjFb9N+pEubT5VxXLf1Yhj/Pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798227185;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HFE9Wbjp6wMQFYcYSZPqdQByBn8Z2J4rz1y55fis4N4=;
	b=5rwA8t5qiDkTyvlh74CzK08/dLwiVkf4ml2ZGXQly4NqLQv9qt7cDX97aDwdv6oaT4nf
	 HRCCb4Siho+S2liHaBwp5lmtPHM++SfFHn/F2jbojP5308rjTKgjlZf6cC7/9vZHLGXjI
	 V4tfmjny+MctUk9WAme6QgWKeIa+REeeaJIBiRQ8cEp3WF5AWhLXahda+gXmuZpoFHwg+
	 Mcl9pcFQW8AzSfrhycslhfXYIjjq7C6xk7uEXdUis1RDj7K+opG8q1U9UngMWb/eWflGL
	 DpRSzwDQtS2wGovJqeaf1OQNWIMRk2K0UPQRdZt/Kcx6qd9FcMfd0JfydS0ItOCWAig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cca20jfH;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E5E3606A31F
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 19:33:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E5E3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cca20jfH
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38ab58f2d41so8459286eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 11:33:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798227184; x=1798831984; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HFE9Wbjp6wMQFYcYSZPqdQByBn8Z2J4rz1y55fis4N4=;
        b=Cca20jfH87GfzbakQdpoTHDPjjBIC7xGoyEM5FCd8do8w9mE7IVzqaazWssGLNQWeY
         ByrBYZL23jaBl0HDhNeXltMONFf6x5RcOSBK23IJ6ZM0wE+++zGlBLcWky8g2Pu6ixyo
         9AP/TTvf8hK/ivDe6Lsf8knESIejbRL9wR067CBQjVW5I8LiXG3cbHkef+JAx7Vg9YHU
         wIZLNDKInNIh6FJKamslyQomMlfcKsdAGATVBML3zX7CInQEXALWfujl5PxRc5522a8n
         Enq1Dn6ciRkwqJgPUhajKDimCjGlJE7uBzDVpJxN+oHpbwMhwijXfEVUgc0POCroeR0w
         yJow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798227184; x=1798831984;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HFE9Wbjp6wMQFYcYSZPqdQByBn8Z2J4rz1y55fis4N4=;
        b=fcvgepBxhEoB+HjAh2yBNHJzSFwxMJEllV/bLiH1rQqfDQYSBpLKWOjG19WA1HIZv4
         q0Vj0EiBrlS0cKkyMTk10iJslLrhSIR+YcKQh+9k4zc1kQx521zb/hCQOatOUMRWiCl6
         M1A81ZhSxjqHKdpqpZk3wtqAkiZe7YKalommRFsgnab3IlBSp7rOS0ln6ws/OBDPolbG
         qaw7hOvMstpEu76mGJfnmZiKfpQvd2EptxroRsZ6i+bm+frtySkB8UoW8RqgUJn1AQD6
         8hNcHQPewBq6T6gQkW+O7gmsADAuF4QuoPqtvYno109HioWwcgESUO+5f3lLp/6XSeQE
         j75Q==
X-Forwarded-Encrypted: i=1; AL+hErGUD8mqCHEPjM8vUDe7dZ1FW83DtTkqCdKHcnHOIWw75uPJMesnvfPT3AebDfLrzsgKxzlpm8ZBpMaezt8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGHmFf6swPlVJG1k2XK45SypxCEX7HqIiPOWt2pndffioI+NWuM
	DUgFj7X+HPNp2Wo2g0i7QYBxNb/vSP1EQwkvWS2hwI29CcAWcScxDfo=
X-Gm-Gg: AZFdTZdM0s4ynk3m1M70nvTA/4zZDrqSyFrwuxwOmuXNEzqly7LV1JRq/DBBZ/ITmCW
	siSGG6iW4cnOPaTCBoi8ffWthW8fcgTEUcss0NyoCn1Atz9g+2HEESu2C1s/3KyJTJjOZhT/tzW
	2z2YdehrlYbLzmSv+DZhUDCrZcjCIdpvUidw1cOMb0j8/YSwA/D8DfTFYbppci2S9RIGYkKLXtc
	ZdOzYcS5qXuf2hpyFx+9P7tC3YH6oQZYlG4FvYNjvBb9qdqKaFEkaqDuKDKLGVCL0pba1y3tpW3
	jaOUyZvnLUUQXGAvRgvCmhAUOP62l7lhcqiyXYxYr1VzvI1mhJYh5OIwMV1Ah5vdMVdnxpIAAxv
	f8wtYjfyzRdnGSH6oGCQGCoF9PNKxJydmf95V+xMcWjVC2KO2S1xezZP623mSXHCX1W91AWeiI7
	2Ax4AUguJqv3f5WzRUwE7Om7k+G92C4hEZgJMarXG2SUrpq6uPyFIZ3WhJkQAT9vdCn4/rfYWyB
	V7DJFfVRu6wYXywCnVsLnaCD59ttvmJ5avXXSnniQ0Ww2qlbtFNRFqQ3MbB3u0KBAlDud5Vb5aF
	Di0iUpD3zeOcrVlN3pjof/XiWBSvriPr7lPgV6ePAdnjrRW7pESBtQW4jqncKgz/5h/uvGnMt6w
	rFnrlcSnhWzW8
X-Received: by 2002:a05:7300:7244:b0:389:9758:295f with SMTP id 5a478bee46e88-38b27967f12mr17539413eec.29.1798227184120;
        Fri, 25 Dec 2026 11:33:04 -0800 (PST)
Received: from MalHyuk.localdomain ([211.201.32.99])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm17430546eec.27.2026.12.25.11.33.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 11:33:03 -0800 (PST)
From: "JongHyuk Kim(MalHyuk)" <malhyuk97@gmail.com>
To: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] netlink: don't let a socket filter trim broadcasts for other listeners
Date: Sat, 26 Dec 2026 04:32:59 +0900
Message-ID: <20261225193259.969893-1-malhyuk97@gmail.com>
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

do_one_broadcast() can hand the same skb to more than one socket:

 - if nobody else holds a reference, the first listener gets the original
   skb and later listeners get clones of it;
 - if a listener's receive buffer is full, the skb prepared for it is
   reused for the next listener.

sk_filter() runs before that and may trim the skb, so the other listeners
receive a message cut to the length the filter returned. Any user can join
the rtnetlink and uevent groups, so an unprivileged process can truncate
what root daemons receive there. With a filter that returns 20 and a full
receive buffer, a uid 0 listener on RTNLGRP_LINK sees

  recv 20 bytes, nlmsg_len 1496

for every link change, and only 20 bytes of each uevent.

systemd-udevd (v255) drops such uevents ("Invalid message length (20),
ignoring message"). With a uid 1000 process doing this it handled 0 of 6
change events in a VM, and 6 of 6 with this patch.

Always give a listener its own clone, and don't reuse it after a failed
delivery.

Tested on mainline (19ccdec18fd3): with the patch the uid 0 listener gets the
complete messages in both cases. Also reproduced on 6.12.123.

Found with an LLM-assisted code audit.

Fixes: b1153f29ee07 ("netlink: make socket filters work on netlink")
Cc: stable@vger.kernel.org
Signed-off-by: JongHyuk Kim(MalHyuk) <malhyuk97@gmail.com>
---
 net/netlink/af_netlink.c | 18 +++++-------------
 1 file changed, 5 insertions(+), 13 deletions(-)

diff --git a/net/netlink/af_netlink.c b/net/netlink/af_netlink.c
index ee573ba..ad27065 100644
--- a/net/netlink/af_netlink.c
+++ b/net/netlink/af_netlink.c
@@ -1476,18 +1476,9 @@ static void do_one_broadcast(struct sock *sk,
 	}
 
 	sock_hold(sk);
-	if (p->skb2 == NULL) {
-		if (skb_shared(p->skb)) {
-			p->skb2 = skb_clone(p->skb, p->allocation);
-		} else {
-			p->skb2 = skb_get(p->skb);
-			/*
-			 * skb ownership may have been set when
-			 * delivered to a previous socket.
-			 */
-			skb_orphan(p->skb2);
-		}
-	}
+	/* sk_filter() may trim the skb, other sockets must not see that. */
+	if (p->skb2 == NULL)
+		p->skb2 = skb_clone(p->skb, p->allocation);
 	if (p->skb2 == NULL) {
 		netlink_overrun(sk);
 		/* Clone failed. Notify ALL listeners. */
@@ -1523,11 +1514,12 @@ static void do_one_broadcast(struct sock *sk,
 		netlink_overrun(sk);
 		if (nlk_test_bit(BROADCAST_SEND_ERROR, sk))
 			p->delivery_failure = 1;
+		kfree_skb(p->skb2);
 	} else {
 		p->congested |= val;
 		p->delivered = 1;
-		p->skb2 = NULL;
 	}
+	p->skb2 = NULL;
 out:
 	sock_put(sk);
 }
-- 
2.43.0

