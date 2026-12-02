Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796230203;
	b=JjKrnywv3um5khCohjXvdSTyxW2yCLWtmE68qcZWOqYaRQx/yhOuLMu3bQo/PGrBmn9E
	 3jx0BpGCGnWJJC8Fo5ai+BxTIw6vpnLTgbMAkPsgPT62uUOp3GqgQoSOqFak7EYcW9ASy
	 TF8tITFqcIbmIWOWdMDaEjMki4QxYXHSYq0ykLTvag11CKC7iQ2AwXnJkea3f30FKG+8Y
	 qz74F9T/hSB7zWCswfrD2kZNoJnhmknwyzqIqTQTg7qwf9kblWim11gX98aVT7W+btP3I
	 ZsBJ14JnXi6eUSquzK2NM01J30z3jc2arH35V4U4waIfaC3WLzCKzNw6pvNZGEx7WlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796230203;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=P9k0aDMeCWNuo1hb3GoPPyn41FEhP/NKQYoCbcosVkY=;
	b=0ZBFiHNdGQ62SA6JKQkI/DXXBSVuzJm16D5qm+1Rd3jRHW7T/SWL9WDK6BsqvyVaJA53
	 9fP1VetiegWYzWe5HF8RtyTpOvdJRTz1QQ2hSFk0DlLZoJVt1s2QP/nNu9eManqQhT4VY
	 ZRAyh7VYLouYAnuAkyHreqo5LRSb3o3oKwzk4l7tUF/7Lofx8KQsqCv6F0+gppKllnK9s
	 nDI2mALRkcN1GKsP/7TuYzcDfehc57HO4VyU7LsoxreMUY4dODrS58H8Luqg9mF4ACSEt
	 u9YRUXuP3Lr/x6naQckzUk2d2FoF6r2zR9lmx05YZp787JG5bOJ1Zr11JwiFpZTvBHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=UTRaw6Q1;
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A5F7606A689
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 16:50:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A5F7606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=UTRaw6Q1
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-94961d90b79so1305457085a.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 08:50:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796230201; x=1796835001; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=P9k0aDMeCWNuo1hb3GoPPyn41FEhP/NKQYoCbcosVkY=;
        b=UTRaw6Q1YBJL1xGCAdm1MYH15gdSKpn/haFLI3wjWukTm5qQAYv/6KOOZOLTi+8CQT
         MI+L5GwPpI+fdBP81ibsvBOiDQ8HOc6ySezqxdjtwa4jzv9q8YNmYPvi69Rmoefw0j2V
         +fhgo2wlqwUqEsIOxDroDFyDNjMM1S5oEyuu7Us+/LD14LVX1yFZeM1TYgQ7MQe+msor
         NYC8cjxJd4WRHAl8Y/Fxa094Kq9aBYsoZ/l2UXLw9D0YkV+c2UhNnv3qblGN7LJgZeQ8
         RhU9Bzx7cS4Ky6Kb4/MiP1vQ2MNW5sQfO/UmNjGQVz1VVNRTD+mcl94aXdjNEG/6rCiK
         RnuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796230201; x=1796835001;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P9k0aDMeCWNuo1hb3GoPPyn41FEhP/NKQYoCbcosVkY=;
        b=aUy3QdogI3XhFHizvlzKtrQ/N8dBgFGu3q4HllpzwvUl2jwLVjwfbtOU8yyfaN728q
         46/cteIkIVpaOt9bk1Q3v58lFJEb9EMV4I/ToG+hxzf4E72fIcaJaqVZrqXxXEly23Mx
         gJ0MHwXXx0NuJwR8tlfffldbIvmbT2ETJbdwdaBEBxUtK7B3zdxUmjhQZbA+nmj2M66y
         Ww2E2YABy7VC4fk2R49ZguLLQGQIakvaMH1smvTdViO2LrnKrIbqMQ+UE7kYdgBHlLnU
         sUTXmzstxy84FrEZ38da8mFe5RucGTDllhZ0uw/TcLQ4u3hZkED88/WvrcWRhHO8y/sF
         3U9g==
X-Forwarded-Encrypted: i=1; AL+hErFAgL4IG6Ba3p8dHxp2cuM6/tV1flbSguSx0eIFp1nbkIcYjqH7XuRmtSGCuT0HSMyoPDGom5vDtv3OPX0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8m+hkiAgCF9Bs5rsSazOUFSQ22DI5YeqFJcP4dYUoFkAZv6SeZ
	TbiyxH34lXz8i9j2s30R7XnGdThbiJ4HWpp/jBLyEWAucUU3sh3LneOJer/q3F9Iatg=
X-Gm-Gg: AZFdTZdfyO4G9hEl3mV1ktMqhO6b+P1TdpH+peSPjOe+RXRIRXLmmjKWxZOSNv0fieO
	3JK5M1TN0FbWaWfTv+wAVe6cegk/hAMcTUSwChkawgZKN1zR5cEatifibwI2brmYRdwaKCMz4cF
	maAG0/tiKAd1IY3wbfjKcQaroiMatK/53mm/74H15YTFCMZg1KRCjTbMdYfv4sJR1EJ5ZOGXLS6
	hQyl2fvBCLwI7mEBccqxdsJBnHSemncDuyXnA+IF84IgkQWvfnNsKshk914KSUJE0fklYnT+142
	CtLS/oynvebrYaC1p5ZrH/RFhagSFebNlI+LHdUo8/WsN1xVYGJRqHLRdaj+qDTliJ6AnHsjWp3
	isAr0yRCSpf2+76Jyf/K/do96lpVY5B3WjsPVBhwN8Sp3iqBXpAGHJTsTKnhcBcFd7gu3/er7rG
	MCsplJ6Mgqk5KYLhd/v5arHROwR3DsbaA/T2Alu/d5hvfumwWD4OqBMLdyDXGnxy89FFOP5nQcu
	gCkxCtvg6Rh6J8CUrOzWXEltOJj02u3Z77OkrDPrstXk2fa5nDlfIA5AS6IvXjJNA0MDKXkPND9
	eNh5gsTQBJoXoz9bGnjn9OsNXaUOCtZt6hljZNfFTA5fgGLYt7B9G5Gsnzxvb3wqHTuMsefXdIX
	KsYi5LMMQrOQjYDWb2vuDdg==
X-Received: by 2002:a05:620a:404b:b0:93e:cd74:33b with SMTP id af79cd13be357-949ba95dfadmr7998474985a.27.1796230201583;
        Wed, 02 Dec 2026 08:50:01 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:9fd:9761:5b78:f32c])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb35005dsm3129553085a.11.2026.12.02.08.50.01
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 02 Dec 2026 08:50:01 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Jeremy Kerr <jk@codeconstruct.com.au>,
	Matt Johnston <matt@codeconstruct.com.au>
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] net: mctp: Reject duplicate wildcard-peer binds
Date: Wed,  2 Dec 2026 11:50:00 -0500
Message-ID: <20261202165000.49967-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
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

From: Andrew Stellman <astellman@stellman-greene.com>

mctp_sk_hash() hashes an unconnected socket and one connected to
MCTP_ADDR_ANY into the same bucket, and mctp_lookup_bind_details()
matches both against any source EID. The duplicate check treats them
as different peers, so a second bind() with the same net, local EID
and type succeeds when only one socket is connected to ANY.

Compare effective peers (MCTP_ADDR_ANY if bind_peer_set is clear). A
duplicate bind() now fails with -EADDRINUSE when only one of the two
sockets is connected to ANY; it previously succeeded.

Fixes: 3549eb08e550 ("net: mctp: Allow limiting binds to a peer address")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
Tested on net-next 19c484e12ed2 (7.4.0-rc4) in arm64 QEMU: a duplicate
bind() succeeded in both orders before the fix and returned EADDRINUSE
with it.
Found with Quality Playbook
(https://github.com/andrewstellman/quality-playbook) running Claude Opus
5.5 and Claude Fable 5.2; the fix was drafted with OpenAI GPT-6 (Codex).
A reproducer is available on request.

 net/mctp/af_mctp.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/net/mctp/af_mctp.c b/net/mctp/af_mctp.c
index aa22c0860712..39e966996c54 100644
--- a/net/mctp/af_mctp.c
+++ b/net/mctp/af_mctp.c
@@ -729,9 +729,8 @@ static int mctp_sk_hash(struct sock *sk)
 		struct mctp_sock *mex =
 			container_of(existing, struct mctp_sock, sk);
 
-		bool same_peer = (mex->bind_peer_set && msk->bind_peer_set &&
-				  mex->bind_peer_addr == msk->bind_peer_addr) ||
-				 (!mex->bind_peer_set && !msk->bind_peer_set);
+		bool same_peer = (mex->bind_peer_set ? mex->bind_peer_addr :
+				  MCTP_ADDR_ANY) == remote;
 
 		if (mex->bind_type == msk->bind_type &&
 		    mex->bind_local_addr == msk->bind_local_addr && same_peer &&
-- 
2.53.0

