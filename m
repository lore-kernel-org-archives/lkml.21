Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796009670;
	b=SWYTDx5r66v8rV8LBQxaMMG7NLLr5Opmqz5kXZgY1kAWc4N8pxrcWiQ6qJDGRcF+HX1s
	 k2E1JbLgNUCIwoGI+K8sr+CXKLjncgVmW5bQTbhNoVXkvFDm12QrPUPGMfQEtopYos0ft
	 Td84MBdAxOMe9HrKS2BQRYdKeKt33+mB3UswlBOKQ3wM3E1d8C88HdpJHWb1O47RafRP+
	 8dpDCXyjEJwJCRiGR0yDlXsfug7k6ZtQ9Mp/r6NbUCvNgsPrMW1BPGBdSoMPEpwiUuj9g
	 TKWt49nftA3XWfWy22SaBt7tlUkMjXqM2pHfhTdvhHqj1OfAwGbkqIRnxFlOyLp2v0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796009670;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dhCSF8dpqMO+a366hX8qBJvwvXna06ArJtEl7ErLkXc=;
	b=YAwnBc7GGAgVb5bU/EHkZuQ/RyhkE5yCBXO2TxLCsNnyLFDpsqzSk+PJAwq/OP/D37wy
	 wN4vvoKBQSDdgVGfZHzEvQuxLcAvvO747zPWjD71GsZG0Ud20vZPf+0huRQfge/GR73AF
	 wFsdscmgTgwHZSQlT7IzLZoG4tA8P/OkkMUN/aYWV+tNhE/TJ8siiznc/3FpfMBWD1nUy
	 6a/+QHMbxaufxvLI1scyBwEmQxcepaWupUNeOtgPiyaKDiA8+RjGejXJwebn3LwQGmE3d
	 /LdwpUbJRfaN+v5BNtuhe5nbvTYtTvnvwqMs0tpPocnKF/hPTwVTgolcJ675PirsPGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=BEzBTMCY;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0779B606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 03:34:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0779B606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=BEzBTMCY
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b567ae3d54so419132a91.0
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 19:34:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796009668; x=1796614468; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dhCSF8dpqMO+a366hX8qBJvwvXna06ArJtEl7ErLkXc=;
        b=BEzBTMCY/DKZBqzvnuiPdHey/1FSz9O1DI1OfireMJoWuPuXVJrlkLQrG/+eczlliU
         /Ps8f+bbQtBqD4Dl3sST/2vymUg6e4sIYcocAI+AVeoXss3jCofkLra7QWoyA44f7Kvw
         Cruej7HQHM1wc4Wb44Cm9LkznQ9sljYBr6kls=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796009668; x=1796614468;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dhCSF8dpqMO+a366hX8qBJvwvXna06ArJtEl7ErLkXc=;
        b=U6ge0rPbscO6WjYk6Jf5rFP9s/J/itwh3KE0AyZhQnlCpYzNlJm4xGL3SMsQRdslOK
         X3ZUBXgOGEVXfrWczHOXZD0bhpwWLcrOvQBVF6otaleMM1xvr/jWbMy4i9Td41VcyZMe
         qGa34FvbdbshPhHW4adsKhxMF8FL+lg8RVU8mQIBProGKEM46iykRUikeSPUFqBmjKFo
         LnDXPWe0edHKHz1U1LN1l+1TZFXyi2g+f+/0FH6Tb4EPSPgra43vrNYGJYiaJBUNAcKb
         GKv/HMCM+89miVEJa8iOsfyjrJ2Me8uV29qUSHxlNEg+yM9eSKrCdPLAUUkcV4Axa4zc
         XcXQ==
X-Forwarded-Encrypted: i=1; AL+hErHqVCC74Ch7myFIhaGa5S1pc2oDGbeVC1DF1yIt4tSUTtihx4lVfwHgSPn4VI0xOJUnlbFwZ1ME1UOjsV0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+8lPc7a4WNJ0tKrMkgjgoZsSuqOBq+tvZwCqzqAOZ5eeSx5RvK
	qFlhtM7+LOpym9HxVdZmB3cZaoLOdmv9LNTHASMzKUHWfWRveSxBFJTCux1BimCqsj4=
X-Gm-Gg: AZFdTZfiO9TXzl2ehtSFEof9v1QqKwgFnAAA4hWGiHFUXtmzhA8hZrpvvggzOwgGktq
	Mgtl4hHfLfxiyBYhgAI2ozOjBruKq5NjwIN2qZdkd82ZvDXZEVvWH4ksDIiae0pU3rTuqMk6b/m
	ip/A7pYnkUlTF6P8gPXc5owKhB5n59AhYj34RDa0Y/nyd7Z9fo8U6aTpxJfXtjB1RYhapokX7+P
	HXCEIfzgze1egJ1SLcUnnO9zUH9EO00kbyyhP/J+Xrhx5Kz93mql2WkQbVLNVWMDwQrxUDuPToL
	LBd/t55vIR2v/DriGO7k8OEvkOj/DC0bQCOuSPDXsGCdU2mNjcIAsJT5V6gRxOlAgrZbbnyu3QI
	oSlIEl/gyQeIqdNU5efephwNtbNklqiiAKub/H3RxrOoM0sf619jRz/ywus4vpBwYVGUNz3LdT1
	uK1RVD8amFncip49UU+7Ln5JJWmYzTHNO5XGDO7Yx1eQQljdwThssg32pR3J4Vi9rgctrD9rlcl
	X9s67seeUAGSWKsdZ8vPrUlB8vnXCTYFnLg1shHVH5eh0uwj3lWf/cz1Z8Caunt3zdoBreZ0qSf
	ZUAKNBw7Ulz28dzkK9lxcqVBRWbyQoa4zjtuEcOD308SUQeKrTJfhFJAUcUNx91mUPcDzUMj69a
	VIMc3yzGhZx+Ax+1edGZL2JZQbfLmcwY8qwAv8LR4eQc7GeQar68kyYpHsFBAlUOL
X-Received: by 2002:a17:90a:d2cf:b0:3b3:b595:2473 with SMTP id 98e67ed59e1d1-3b41c906b61mr29755603a91.24.1796009668379;
        Sun, 29 Nov 2026 19:34:28 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b4b0f482bdsm34714519a91.14.2026.11.29.19.34.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 19:34:27 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: Robin van der Gracht <robin@protonic.nl>,
	Oleksij Rempel <o.rempel@pengutronix.de>,
	Oliver Hartkopp <socketcan@hartkopp.net>,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	linux-can@vger.kernel.org
Cc: kernel@pengutronix.de,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: [PATCH net v4 0/2] can: j1939: the NULL session skb, split in two
Date: Mon, 30 Nov 2026 09:04:20 +0530
Message-Id: <20261130033422.2143435-1-piyus@iiitd.ac.in>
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

v3 was one patch doing both halves.  Oleksij asked for the NULL check to
go out on its own, small, for stable, with the DPO range check following
as its own patch, so here they are as 1/2 and 2/2.

1/2 is the stable fix and carries the only Cc: stable.  It is Oleksij's
own hunk, with the netdev_warn() rewrapped to fit; it says in the message
that it is only a mitigation and leaves the protocol alone, so there is no
reason to ask it for the checks that 2/2 adds.

2/2 is the protocol fix: refuse a data packet offset that is not below
session->pkt.total, abort the session so the peer is told, and complete a
receive session from offset 0.  No Cc: stable.

Posted as a series rather than as two independent patches because 2/2 does
not apply without 1/2 - sent separately, the second one fails to apply for
everyone and for the bots.  If you would rather have 1/2 alone first and
2/2 after it lands, say so and I will resend that way.

Measured on current net.git main with KASAN and kasan_multi_shot=1, over
one vcan pair, the same reproducer each time:

  unpatched   null-ptr-deref in j1939_sk_recv() in the receive softirq,
              then "Kernel panic - not syncing: Fatal exception in
              interrupt" - which is also why only one report prints
              despite kasan_multi_shot.
  1/2 only    no report, no panic, and the new warning once per round
              of the reproducer, so the path is still reached and is now
              handled.
  1/2 + 2/2   no report, no panic, the offset refused when it arrives, and
              1/2's warning never fires at all - the range check stops the
              NULL skb existing.  The EOMA guard in 2/2 fires in that run,
              so it is not speculative.

Found by AI-driven fuzzing built on top of syzkaller; every analysis was
checked by hand against the code, as each patch records.  The reproducer
is not posted - it goes to anyone who asks.
Changes in v4:
 - split into the stable mitigation (1/2) and the protocol fix (2/2), as
   asked; 1/2 is Oleksij's hunk and credits him with Suggested-by
 - 1/2 carries the KASAN report and the panic line, and says it is only a
   mitigation
 - 2/2 keeps the EOMA-on-a-cancelled-session guard and the deactivate on a
   second out-of-range DPO, and explains why each is needed
 - recipients are get_maintainer.pl for net/can/j1939/transport.c:
   linux-can and the CAN maintainers, no netdev
 - stable@vger.kernel.org dropped from the recipient list; the Cc: stable
   tag on 1/2 is the mechanism

v3: https://lore.kernel.org/all/20261124181757.638280-1-piyus@iiitd.ac.in/
The review:
  https://lore.kernel.org/all/awxMr_bAtgqEwbrf@pengutronix.de/

Piyus Kedia (2):
  can: j1939: do not pass a NULL skb to the socket layer
  can: j1939: reject an out-of-range data packet offset

 net/can/j1939/transport.c | 55 +++++++++++++++++++++++++++++++++++----
 1 file changed, 50 insertions(+), 5 deletions(-)


base-commit: 9437ee8b6cf607e883b36e44bd755968daaebd48
-- 
2.34.1

