Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796282121;
	b=xJn2oPF7gYo2wDXtdK3tvMgeAYzxNIBHEToWioeef4m4dJCyPVlTlymmgc/VHd6eHnFq
	 9G4ary6Ianx+skcxO2CUcwbvQ0cNqXX3GkpwSfA0WnOBSn1x1G4HZPDX8N6jmOiS94L4K
	 AICcO5MZNSmebOBAAUXvTxs/82fkdKs02qByekR9h/VuDwxLo+6AcOrRVVeRL2CewW/IW
	 dmcj0YFzfOsQbSesI9s//+4M/V8DjJlL96mdPVioM5C01gyfGK+HP6Cjgmt05fr2KxKFc
	 1IXKAke0J6q7jPu8px6dkjlDRbQLRwHul7rzSM9ghLlpR9HcyIZXdRq5XmdCfwjEeHw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796282121;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=4c7Mr/cx8vB8LFC0nU8jPl4Rta6IB3wnTp825IBHo+E=;
	b=IRTqSbl3kmq5qCaZ0vy1CKAW9mNDw9nWU67E8RglaJOtrSxhGGN0WDRzRa/ncr2OCeyI
	 tyx5yoQhG92dXG8HEXIrbCnqb1ipEqRZ/sSSLH+ug+Gb+GB23c6jLmNaa94cKoo5IpzPR
	 NuyW16cHrf7gEeM/RdwVywBK9VJSD20Yq7I9gZvoNbVtz3N7EHrTdcjKrbteK2qAKiOAh
	 2sxpLa8n8qKiSpu8bTK17adN7v0BbBueH36yVRTZDSK7ruTvNr9Q/EsIOncIM2solGy5o
	 vzxOP5sBCdFRfNKjvBvdddrx+Fovtcr5S+zzwsu9fNAbVbJr2V3jNBsd+Qu3GHF6YxA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L+9YznAa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.176
Received: from mail-lj1-f176.google.com (mail-lj1-f176.google.com [209.85.208.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F842606A339
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 07:15:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F842606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L+9YznAa
Received: by mail-lj1-f176.google.com with SMTP id 38308e7fff4ca-3ae85add4dcso96003321fa.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 23:15:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796282119; cv=none;
        d=google.com; s=arc-20260327;
        b=sVrzrMuC69aGy4frIOJv0l4vIKCbCeNofqfb4DfeiCFbxMUNF0q9l6lZv4dPDZye97
         tgwHgYsMtziIW5p5rb4bDeC/fMjYZPdGyLo5S3KhxJtEi+Z7i80hvya+Gw/J7UY0R+39
         Ooz1Kjn3X3b9f1PoO9Kgu3nvCRzjgoLdEorZ2bxEEy2+xskOKYdp7sGZnBzvrq6uwnfB
         WDyrpHASkGMoN4f75huau3aDxp7VWxZLYXx6+3kDAyfQ53FgBA5C9Nx0iZMSffIF7REH
         So82hesoLDkORlAAiWLYO41eRgBp+jnw8/gwED+24jr/dT3mZh5IJCw/ehstGjyoVnAX
         j5yQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=4c7Mr/cx8vB8LFC0nU8jPl4Rta6IB3wnTp825IBHo+E=;
        fh=BwwRM8AC5LvooMW8mJUs2tMCnGV1/779Mg+76pEDGpM=;
        b=Q7YucOL4UYCNbEAB1jhXZ+gv3Fy9YdOpm54QanrP249CGcCU/BXampAj9TlTuEhGZF
         vlLp71wtxneX5DY9GYwOyzyTgfv9yzl1pzyZsgfeDS7ld7E+h8KtzRgXiCivYvcMaXZu
         0IhNMM+eb9MX08lTy7BgRXwr0BlqwTKhpnK/nrUIKzcOC1qpZFhk8ZooA6PxbK3H1IMc
         odQ2wEFAY20gZXHvPkZkwyBxMv2MxsgSPrduwSeMHSkAjFQh7pEAUFbf2IvHN5pKpeKa
         0DDsFL0LsLZCNyOV4VA8i6v41W4M/W3VG98N/dEFOl3ope5bhn9EMJ1IBsM05vpXNOft
         PCsg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796282119; x=1796886919; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4c7Mr/cx8vB8LFC0nU8jPl4Rta6IB3wnTp825IBHo+E=;
        b=L+9YznAa4EIVk+1Di2VuBuybwwM+gGFWuOYSkngV9WG8R9v1GB9AupiCy+l5bKi3ZP
         dnjSyOlfkVj+Y98zYYJ6Q5rfZa4FLSB/Zr8lmGEZ9l6IoUwQd/eFWOt3tNQrFHL5hecn
         tO+RhmLpCyvKqOCVKEMkSi34m1dY43IJVIwklnXPcRv0UhJu9ksQDYYxBPJWVfNarkVA
         hJU63a89Cqy7C4eUbFQUcrQuqr83d/C/SLkIwa2TwuJb71aLYkmjpm97MGgbmqhj76j6
         VsFwWEZa0KWr+fL2/yYcr9v8X80W8is7ioRAz4Co2Is+i8eKGNHIa/iOQXfpBHJ5cZvB
         HEqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796282119; x=1796886919;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4c7Mr/cx8vB8LFC0nU8jPl4Rta6IB3wnTp825IBHo+E=;
        b=T+efGVLYqtC9Rsi/YD+vgSfeg7ChxBwD7HZkRKMHwOGYapyQGfbZvj+59YbTLEYMEw
         Az/6yJxtNj0UTJJmjneXNSk0rDtt0HzTI6HoKo3E/2HAEYcl/5MWlyXV9iHodupu3ubQ
         XTBA6i3AUYkJuRrrDMTGAT2mre/UwG01yoZBqlCSSCIBjLdoD2PWSFV8J96KeWqFZynM
         MZZwVGFAkiYo6AjvuvwRowJJaolyLdC+If6rAdpg00r81Fhakg3TIK9YPE8Ge/fz86Dt
         DR790mPJVZRyNyzsSvxRSB8Jnbhm+UWnJ+VJ0uXQyWs9kdUqxLb3I9WQBkbBVes2QJGZ
         8dfQ==
X-Forwarded-Encrypted: i=1; AL+hErFAIkV/DPwHfN6/HwXwnrGdQuvvO855Wb6MB22KL6/+PpMBI1EiHHIavq2JkwXe6MBbnznpAM60tOQ/bMQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/p4rhv88k5vWGJwzcIM41lLDxJxnvGa4DT/Vsfk9BASNl0BlGE
	qA7mbfXRz/oxTB2wCXJ1ntzkFvmbbkRj/DTsp5pyYuApYKnAG4NZWtIBcEbCkTA/PVf+suQx2WI
	fkfJoYaUuD/ifofiisVEFEMrPXSARwqc=
X-Gm-Gg: AZFdTZfsB7UeDS637EcnUspTxlDIKQqW0z8galdOwIbJDBnPbqN+ZZvdWbw1mK1gETj
	HSnDSz2jnJ/BqsGesmZc2Xc63+chH7FFGnPwkeIUGuicrfdhXmyhGqcAEHlm+hoqIVkzSsZWrbt
	s0LG5/2KwYBo+rSEiilAzP8V+ZJ/kKUnwGv4SfohEjk15EXAxW5/SWP48Do6TZANLiXyN+6jQn4
	hipeiinKlWOo2AnEanXBI8S6lU6ewZyZMf+UJPggkgCEW/b1GUhP+tey+Gfibat5XhtRVAXJ/Fr
	VEztyxKU5RNHpQE2MFd9xa1dGk+Pb9P5ig2PSJFg+pM5jY9ta5n+olC43aJHd1cbeGQrkJOYp/g
	90L5PozlCI98RcpXCMxDzi8xfU3OzfeMP/OQ8CttZXUFLgWh/uE/i514aHOIRXwz40683cIFXq2
	5hnLqh3pfTIzj3kxVAv+AzUtHe9/1d7CR6TBB0f8i5s3UNtfOfbV67fJVp8IdxV0xJ+WM+PIqDP
	L6THjV3mHmCyZ3QrlaIgp0=
X-Received: by 2002:a05:651c:2214:b0:3ab:2d6a:1a1c with SMTP id
 38308e7fff4ca-3ae7f9d9643mr127004051fa.12.1796282118377; Wed, 02 Dec 2026
 23:15:18 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 2 Dec 2026 23:15:18 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: bin luo <luob87709@gmail.com>
Date: Wed, 2 Dec 2026 23:15:18 -0800
X-Gm-Features: Aa3M54oCFQiuja05f5t4iSWA9aG1aVoL8hGp_W2qmazhp2TQS5i8lw5sX5D9EZc
Message-ID: <CALa7h7GjO7+8TZsf+RjPy=7joRUWZZw-ybnLxKRcWq09LnMpeA@mail.gmail.com>
Subject: [PATCH net] nfc: llcp: fix work and timer teardown order in local_cleanup()
To: david@ixit.cz, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, 
	pabeni@redhat.com, horms@kernel.org
Cc: oe-linux-nfc@lists.linux.dev, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

From: Bin Luo (University of Electronic Science and Technology of
China) <luob87709@gmail.com>

In net/nfc/llcp_core.c, the LLCP worker and timer dependency chains are:

  1. rx_work -> schedules tx_work -> arms link_timer ->
     schedules timeout_work
  2. sdreq_timer <-> sdreq_timeout_work (mutually re-arming when
     pending_sdreqs is non-empty)

However, local_cleanup() currently deletes link_timer before cancelling
tx_work, purges tx_queue before cancelling tx_work (which can put an
skb back via skb_queue_head() when !llcp_sock->remote_ready), and
cancels tx_work before cancelling rx_work.  Likewise, it calls
timer_delete_sync(&local->sdreq_timer) before cancelling
sdreq_timeout_work, which can re-arm sdreq_timer via mod_timer().

As a result, an in-flight rx_work can re-queue tx_work after
cancel_work_sync(&local->tx_work), tx_work can re-arm link_timer after
timer_delete_sync(&local->link_timer) or leave a re-queued skb in
tx_queue, and sdreq_timeout_work can re-arm sdreq_timer after
timer_delete_sync(&local->sdreq_timer), leaving active works, timers,
or leaked skbs on struct nfc_llcp_local when local_release_work() frees
it.

Tear down the work items and timers in producer-to-consumer order using
disable_work_sync() and timer_shutdown_sync(), which permanently
prevent re-queuing and re-arming once local_cleanup() begins, and purge
tx_queue after tx_work is disabled.

Discovered by static analysis and AI-assisted code review; not triggered
standalone without delay injection, and regression-tested in QEMU KVM
(KASAN, LOCKDEP, DEBUG_OBJECTS_TIMERS, DEBUG_OBJECTS_WORK) across 200
nfcsim module load/unload cycles with active LLCP links and against
tools/testing/selftests/nci/nci_dev (8/8 passed).

Fixes: c7aa12252f51 ("NFC: Take a reference on the LLCP local pointer
when creating a socket")
Fixes: 40213fa8513c ("NFC: llcp: Add cleanup support for unreplied SNL
requests")
Cc: stable@vger.kernel.org
Signed-off-by: Bin Luo (University of Electronic Science and
Technology of China) <luob87709@gmail.com>
---
 net/nfc/llcp_core.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/net/nfc/llcp_core.c b/net/nfc/llcp_core.c
index 74bf817..32530a2 100644
--- a/net/nfc/llcp_core.c
+++ b/net/nfc/llcp_core.c
@@ -173,15 +173,15 @@ static struct nfc_llcp_local
*nfc_llcp_local_get(struct nfc_llcp_local *local)
 static void local_cleanup(struct nfc_llcp_local *local)
 {
 	nfc_llcp_socket_release(local, false, ENXIO);
-	timer_delete_sync(&local->link_timer);
+	disable_work_sync(&local->rx_work);
+	disable_work_sync(&local->tx_work);
 	skb_queue_purge(&local->tx_queue);
-	cancel_work_sync(&local->tx_work);
-	cancel_work_sync(&local->rx_work);
-	cancel_work_sync(&local->timeout_work);
+	timer_shutdown_sync(&local->link_timer);
+	disable_work_sync(&local->timeout_work);
 	kfree_skb(local->rx_pending);
 	local->rx_pending = NULL;
-	timer_delete_sync(&local->sdreq_timer);
-	cancel_work_sync(&local->sdreq_timeout_work);
+	timer_shutdown_sync(&local->sdreq_timer);
+	disable_work_sync(&local->sdreq_timeout_work);
 	nfc_llcp_free_sdp_tlv_list(&local->pending_sdreqs);
 }

-- 
2.43.0
