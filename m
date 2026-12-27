Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798392187;
	b=VcjnEPM3CIKWgbRKD0AeXIcGfDQOsWuVC9vDVhKS7A4HeM5LShEtKmV68fYMMmmIXFkX
	 sB66ylc9UKhYL1i3xZ8sVorrjZb2p34hzw7s0uI3MwkrbII96MACJC+UmqDg4+WytEC+i
	 Ww6J4zntlkDxvrFc04GFfMtY4OTOZPQ07nLDuz+1JxByPEpaCbdSwFeQorNDm9nGOG0Oj
	 Ur4IQpPibKo8WdxUcEu4nTjhf4Ufzgsi9qcbQxmYcpxIQYys92yebmzEiPOwwWKHTp+r+
	 JKMbQ/rFLmPPjbz6rFOAhZaeeWdu1tHS3RIx1QeK4jLVNBcQ9D9PaU3xziF4L7bqqew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798392187;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wXG7SaaIul0tyIJ8N75ZwfHbqi8rOpfxjR7MTtewP8o=;
	b=kx3q8y31Yxit+RdEIWYT+uNveXyjf5Nk2n4newitvb5HTxVH++Ie9m5NQ2NwQxWfTwjb
	 e5B4qcsvyP2xnuB2dJazqhd1tlx5OS/qG2h0oiyulfm6ikz21FEuEytyP+dSr77VwmFdS
	 WTi3Omy+ChUOCdO6xLoYzP4qgIgLNevbifmfZV454RYkmE9PNKUsieMi4O47Tjcx/GTqI
	 S40Jn8qTRmvQoxhtrjx60pDpr8+5aDSWsEsyVIXCzX+CWvCIdIRPhmTOVzQ0N2qDvcIoH
	 vNW3OgsRYTWSBp/qnx5FqZxg9RzQ6ZTdfgdzx+fWUE5zco8KxREQfWLalQMuEtOy0JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p8C5C6ps;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B84A9606A323
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 17:23:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B84A9606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p8C5C6ps
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3bba3afdf60so2526109a91.0
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 09:23:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798392186; x=1798996986; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wXG7SaaIul0tyIJ8N75ZwfHbqi8rOpfxjR7MTtewP8o=;
        b=p8C5C6ps42Gwn4cTiz+GqpDMWWwvX/Sk4gZyc5/B8F+zNartGnYzJgFqMjudD7XhrR
         XGpBVzUT8aT6rNFfOGU/pVgyRGcqyWl+U5NNab+QFmOrYawkO3Y/uspmq7y+8kNghHO/
         8Z4T7DF9edfPwUXKWmx8Jt+tsIo3icPPi8woqtrC6/xayij7cmVPA3OcfgpM7qV0OHk/
         IWLlDy81SJ5JC34Ut+bMAUy4fArDOBWuAJwmIvzAOovcwDLeSpO1mTD/BqU6NVXtubS1
         czFrUvJ3M4l0l/uBv3poX4TyIBvCw2aOzaXOVei1drmJV9/LMhAh3PKNCNLjfd0WT59Y
         FNEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798392186; x=1798996986;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wXG7SaaIul0tyIJ8N75ZwfHbqi8rOpfxjR7MTtewP8o=;
        b=OHJaWu48Su2Xn1wf9T+4TAT4ksmAz41Kf7S7jD18oZTm+fX4NRQUFBBMtlxjNOeFYQ
         OW/MuPM1hoZlmNQePPjlGvKWv3DKLLU+azAxprqYfcw2NiOzFFCzEWGE7ZCN2z3XhvFL
         t1rL0/HulVTe6HWHXJJINAgeKIdOIV2NkT9sVmXAOlssAlzLDuLQ5YAAHhBbM30rq8iT
         3fwNHIGon7fD2t4wYZ2Hfzt9JypG81mTKGZd52O3moftpJdjgzgBirv29+McNFnBES5J
         nsLl4wPIgdsOGoFFLtOLxjSZUfJJYxxiXp2cNdIZQTEzdX6rMDqDMw/Ckst5FIsTcgtu
         k9+g==
X-Forwarded-Encrypted: i=1; AL+hErEiDeSu9Rc6VVP9jFD0zr806vrFKBz/19+InzuhbrUWg/wG+XfzZv/jHc4K2KopZDrLtbpbvKEYJMsnwJs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHZTbTCFvIxkmaCjroA73VhliKz8LDY1zLdnD7WaB3xvBEu1z99
	OyAhoelpZCRw+3p/4JjQHaZy/+RxJE8qf1j2kBabub3fWTCBCV0Ok7aE
X-Gm-Gg: AZFdTZe8xptXLgebJGysR5bTPbmuCalx6v34OvlfLwGx2kHy6xUjIWirvJXgUAn79Hw
	u7BqkMPIcnq/VLDov0CUvOftHMRC/Ls5vvgAwq2zxrYddBKD1vWIldznMX6Ga5eHXYWk5aYmUWg
	7pbQ4IWo9bAmJwXEKft46CwOxPSq8QGwlw+ig2MpB7tuVDCp2CiMFZV2i3m5q2hES4inHst3Cft
	oJ72+tH1sKR33hL+xhRctSsZFPdQk4bc3yqW2aMBOGYU3Tw3PlUsLHYOdGsx3DLRJOdDToFtaxM
	yDbvE//7CGTlGDou29ec1ZDOOIFZE2665fdAV6uHDQ0y731cvfxJBMp1iQqSWHCMZZ2FeQlrExd
	xEZW7ApV3wVks6PGIFduOvXLsk4hdyN6MUpgJV/03a+IDawnMMMBv2sA0OijbzzpKmYcLSnGp6l
	e7WTCZoabALsWhZ3PAVISbXqD5g68PRtbsfR+08sPE7wWZKoNPB0iIAsR7Wwkoa+/ZpHLe9qIiX
	fcMhtHc4UONwWisPrFEINR5lLRh6VT7aj11TjHq84mxxvZgIxER62GjIloxcFjkgpdY3INWJR5z
	8CRS4TeRMDUqgAHK/pisUBxiTCO/fCPihzOq5KPH0D503EmW28wD
X-Received: by 2002:a17:90b:1847:b0:3b5:d94a:fdeb with SMTP id 98e67ed59e1d1-3bbbaeb5620mr13039014a91.6.1798392186017;
        Sun, 27 Dec 2026 09:23:06 -0800 (PST)
Received: from cc-lxf.w453y.xyz ([59.164.88.43])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb971ad0c3sm16252027a91.1.2026.12.27.09.23.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 09:23:05 -0800 (PST)
From: Abdul Wasey <w453y.me@gmail.com>
To: Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>,
	Xin Long <lucien.xin@gmail.com>,
	netdev@vger.kernel.org,
	linux-sctp@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	"Mohit P. Tahiliani" <tahiliani@nitk.edu.in>
Subject: [PATCH net 1/2] sctp: start shutdown on restart in SHUTDOWN-RECEIVED if closed
Date: Sun, 27 Dec 2026 17:22:52 +0000
Message-ID: <20261227172253.4105668-2-w453y.me@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261227172253.4105668-1-w453y.me@gmail.com>
References: <20261227172253.4105668-1-w453y.me@gmail.com>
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

When a peer restarts an association whose socket has been closed,
sctp_sf_do_dupcook_a() starts the shutdown again, so that the
association doesn't go back to ESTABLISHED with nobody to use it. But
this is only done in SHUTDOWN-PENDING and SHUTDOWN-SENT states.

In SHUTDOWN-RECEIVED state, e.g. if the peer's SHUTDOWN came while some
data was still not acknowledged, the association is moved to
ESTABLISHED: the peer can connect to a closed socket, and the
association stays there as long as the peer keeps it. The socket is then
released in the wrong state:

  IPv4: Attempt to release TCP socket in state 8 000000004656e14f

Start the shutdown in this state too. The state of the socket cannot be
used here: the peer's SHUTDOWN moves it to CLOSING, even if it has not
been closed. Check sk_shutdown instead.

Fixes: bdf6fa52f01b ("sctp: handle association restarts when the socket is closed.")
Cc: stable@vger.kernel.org
Signed-off-by: Abdul Wasey <w453y.me@gmail.com>
---
 net/sctp/sm_statefuns.c | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/net/sctp/sm_statefuns.c b/net/sctp/sm_statefuns.c
index a8ec7f975..5b60c96a8 100644
--- a/net/sctp/sm_statefuns.c
+++ b/net/sctp/sm_statefuns.c
@@ -1984,13 +1984,16 @@ static enum sctp_disposition sctp_sf_do_dupcook_a(
 		goto nomem_ev;
 
 	sctp_add_cmd_sf(commands, SCTP_CMD_EVENT_ULP, SCTP_ULPEVENT(ev));
-	if ((sctp_state(asoc, SHUTDOWN_PENDING) ||
-	     sctp_state(asoc, SHUTDOWN_SENT)) &&
-	    (sctp_sstate(asoc->base.sk, CLOSING) ||
-	     sock_flag(asoc->base.sk, SOCK_DEAD))) {
+	if (((sctp_state(asoc, SHUTDOWN_PENDING) ||
+	      sctp_state(asoc, SHUTDOWN_SENT)) &&
+	     (sctp_sstate(asoc->base.sk, CLOSING) ||
+	      sock_flag(asoc->base.sk, SOCK_DEAD))) ||
+	    (sctp_state(asoc, SHUTDOWN_RECEIVED) &&
+	     (asoc->base.sk->sk_shutdown & SEND_SHUTDOWN))) {
 		/* If the socket has been closed by user, don't
 		 * transition to ESTABLISHED. Instead trigger SHUTDOWN
-		 * bundled with COOKIE_ACK.
+		 * bundled with COOKIE_ACK. In SHUTDOWN_RECEIVED state,
+		 * CLOSING can be the peer's doing: check sk_shutdown.
 		 */
 		sctp_add_cmd_sf(commands, SCTP_CMD_REPLY, SCTP_CHUNK(repl));
 		return sctp_sf_do_9_2_start_shutdown(net, ep, asoc,
-- 
2.53.0

