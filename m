Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798281198;
	b=hBNZJiXpzOzVmUW5CmGhvF696/4TYoatvpDbEIWjMp/a18RMSyf3Y73wFOvkB9+ROReb
	 oBuU/X6hCOLEOuDQNjEgFzrUpgksTieE4r29aaaH+NAiRefxOg5lNUewEYHJ19DNUTIwJ
	 ULBS5sSSt3EPntrfeCU3AXZSwWTF4RyEca8DpwxpQ38hpu9RKcZHOxeRXx/zNRFsnn8g8
	 s26uZQnGXLoYDNuGXU0WwPKy9vx1EXpmKc3aIdYFiri8WpRJjPw1Gt1cjO2YVKl3gGu/j
	 +rraql1lOJq7pf5aEASbBPhI0VRiklxWV8OE0vvFJpe26NUAt4vJpmh3puS3LZs13Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798281198;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zOZaKJNtzpAKRcvH30im9o5kpRZTsfm1tUzWzQDnB2k=;
	b=ztao9TVey33JHAbmHkgodnZ208bPCmlbVy2x1nTzidfa9xF/BERm4sKiM9VTYoFz1kb4
	 06CzccE/KrOtzQUOS76L8v2bqSm+jPrKPioqosuO6yrdnzzNYjHlHI/qYEyWiZ822mdjE
	 XiFb+BYcrO7GAxCcrDOZ/Y0W4uwjEel1svr0x2mijORRZugbgwKTyxJlvOI2NoJSmdxD8
	 XYodWXoB32fnKKXtO7MENFsunQrpwr34rSCshCab/I1ewEpa9Br1poh8RtaaJ2Zqm3ZKv
	 Y8J7WAleSZdlXXoUYmsdEou2HO3uJw8eaec8YFvuiyJWJoBBnscb4yVJKKzgqxcjsvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZUbWjhNu;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BE9C606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 10:33:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BE9C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZUbWjhNu
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38acbc73b74so3964368eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 02:33:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798281197; x=1798885997; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zOZaKJNtzpAKRcvH30im9o5kpRZTsfm1tUzWzQDnB2k=;
        b=ZUbWjhNuK/eUPNVmPjuJE2eut6ejMOo0hGoc1DpmfjMWtmGr3tmcmq4Yr0vrDcBqDQ
         v9nr0blTknWebQPLkm0bop/S/lXVIEKGgdNuS19HpPMKr1ptuM4F79CFqDJIo4cVQGsx
         SlJIX2k68JjC0CeUi/faI5CVjRpJuKZ7VhwZq6ZhNbAg1Jum7IajBXPwCJyZu/8x5L1H
         Nqa4uBlNnNxPPbWjpJS9VzNRnBNajXXXHj6LdGuexEeTJmwqy9pHz+udztiSxBVTp1zr
         vl70MP9CGIHkfrRYD5JoIw6zpX1VGXx56Y+Y/kqQusdUnCCZs4WQ1hoBacTb/T9ax2st
         2+Tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798281197; x=1798885997;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zOZaKJNtzpAKRcvH30im9o5kpRZTsfm1tUzWzQDnB2k=;
        b=QxehGSswYPthd18HtY89mlP6n7o5SvOR2lLaxzmx9jYn3bxXxQfRKcYY1wHfzM7r4r
         GoxlNu/4oDvA6g8wjo5qqCMdHdrbXAD5ZVXlqqrh76+U+Xsy4yM2sKKVchEPYO7LIAnz
         2WwjzFFRaAYzYroKx+68SJ3z4XPhIN4E9YAmqeSOunn4EzyV3Hdl2iV/8dcIzuDuoQ6H
         Fcu1XwHkRsl2ByZvyyBaGgRp3tYCwXINomJ1iQYnvRmxVI0RZReHWmaPgtV/VFHbXZSv
         2YmUDwutNDl+ZKQkKQpTh4XIQXSWBn/FyPE5X1jdgZnUbo3iBAv3Z71IsiAgVJKAUgKE
         +5Zg==
X-Forwarded-Encrypted: i=1; AL+hErGmsi/TkE/y28qLjXgZdXiqcJiaPAWGJcZpdzFokBl+ma4/Xb+i4MfcUzWCUGB0HQ5/qQ5xjiyGrAI7iZU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFRtQIuhT2eXsUK4J8IFjPKlQSCfpkpGN5V2mwDk8GfpjiFdqdb
	J9bNAhYe0rt+aEQ6NNT9nLAbKm/S63BPH1LdqL6pvdZ+0UfTeoWf48aL
X-Gm-Gg: AZFdTZe12iGpPMgcuTVR7/Dk0uhc6YPGJtCa04wafi2d/zoyCgAycmRhE1kzIevE7gV
	JySxAccvhXgusqVLHuA78E+vdYuGIv6HGmq2lmmGGVJn898srUGJY/opuR3/R/3qDgMZPH3d8g0
	9aizxyofnfXz+vawe2r9depC6nQCF5vsvHuPkys7svYmZMl/1wXmFl/W1F8jAY3iLuuoc7SJPCN
	Ob7o7Fpb1sowjJBFjkLILjQGaO3+n4UqVXC0p5r5XsKZU0i45uoqtNv9Ynmy0WE0Pj+J7uUSGx1
	xsE16Dx47fsI45gm79E0NmyJwh0btn6/Y96eFdvyHYEPp6xCBEplIoyhxtBK8Z5bLyI86fgJCGh
	0SJXUuOTa2gi72KyeupANf0voePiXj10eIRkdhDMFeeGOdbXOsrfNv0WA6lut/oMzLNrPIogCAJ
	07L5ZoNnOOwv3LxZacoOp7YPDy3syLX98RV5mR0kST/u62n9BySI5wJ/aph45Nq2E89DzEqSZ3Y
	WhrrS8cU1YlNnmBsd1PxRJePuxLQG+lFsDL/r7jzZlwZkDKvQqMoymW+5448/mdCeSuVMLC5TP3
	JzQn9/XOLz7cCvIS1ZI1VUz3idOQI2UB7hT8EqdToTeRMyy55b84RAetujgICTQcD5LJFoXA9nx
	QGtzgUIi01PnPtTVkftHO0UQ=
X-Received: by 2002:a05:7300:f409:b0:38b:7ca7:3a33 with SMTP id 5a478bee46e88-38b7ca7480emr14047833eec.14.1798281196602;
        Sat, 26 Dec 2026 02:33:16 -0800 (PST)
Received: from Terra.tail0ac356.ts.net ([198.176.50.208])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2cc2384esm16635255eec.9.2026.12.26.02.33.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 02:33:16 -0800 (PST)
From: Weiming Shi <bestswngs@gmail.com>
To: David Howells <dhowells@redhat.com>,
	Marc Dionne <marc.dionne@auristor.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>
Cc: linux-afs@lists.infradead.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	co+c09f7e87f6209a56@bugs.sh,
	Xiang Mei <xmei5@asu.edu>,
	Weiming Shi <bestswngs@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net RESEND] rxrpc: rxgk: Initialize challenge control message
Date: Sat, 26 Dec 2026 02:23:05 -0800
Message-ID: <20261226102304.261699-2-bestswngs@gmail.com>
X-Mailer: git-send-email 2.56.1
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

rxgk_challenge_to_recvmsg() copies the complete rxgk_challenge structure
into an RXRPC_CHALLENGED control message.  The pad member of the embedded
rxrpc_challenge is not assigned, so the copy can disclose one byte of
kernel stack memory to userspace.

Initialize the whole structure before filling its meaningful fields so
that the reserved byte is always zero.

Cc: stable@vger.kernel.org
Fixes: 9d1d2b59341f ("rxrpc: rxgk: Implement the yfs-rxgk security class (GSSAPI)")
Reported-by: <co+c09f7e87f6209a56@bugs.sh>
Assisted-by: LLM
Signed-off-by: Weiming Shi <bestswngs@gmail.com>
Reviewed-by: Simon Horman <horms@kernel.org>
---
Resending rebased onto latest net/main with Simon's Reviewed-by collected
(no code changes). Originally posted in Sep 2026 and currently sitting in
awaiting-upstream:
https://lore.kernel.org/r/20260918145705.1511737-3-bestswngs@gmail.com

 net/rxrpc/rxgk.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/rxrpc/rxgk.c b/net/rxrpc/rxgk.c
index 77a67ace1d24..799772b0d847 100644
--- a/net/rxrpc/rxgk.c
+++ b/net/rxrpc/rxgk.c
@@ -756,7 +756,7 @@ static int rxgk_challenge_to_recvmsg(struct rxrpc_connection *conn,
 				     struct sk_buff *challenge,
 				     struct msghdr *msg)
 {
-	struct rxgk_challenge chall;
+	struct rxgk_challenge chall = {};
 
 	chall.base.service_id		= conn->service_id;
 	chall.base.security_index	= conn->security_ix;

base-commit: 4fce10a18a46651e1994b112e8fb44038d1c02b3
-- 
2.56.1

