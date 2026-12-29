Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798573156;
	b=J47G/tSbUk0dZkU9NpTjLrEYcpZIc5089QCTn+mY+RDgpIWokwToy/RIHOUkzEQ9HbAz
	 g5MeTmyyiXu9D8zyMo/EtB+fNmTvQ3RT1ZjU0BkI+dxybqE9YSeR4Vc1ai1c8MvmdCGaI
	 Qj0WS7tCaJlAMDPcgzuOxhU55ykSZJ5RtuoDGR5oD9VsTl5hJ6bYi06pISNhWDphpgC4b
	 39BV2D5pd5KhmAFURmZnIJAj/fZmJ59TWufZqDi/F7vV1+uoWaAw1+6DkszCMnLh43QMe
	 bs9ltW8zrBPSoOSYfVZK4VTkdwLecJ6yuskGKT2tWMhYMNyRwx5mhA4q6DvTV6d6/Ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798573156;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=soQUniZ7SnswCLOFKdMKXppL7ED0R73bcEB8gmpja58=;
	b=ykQnUVtsYUajmJV3bLyIh+UA2lg72E1Ety8JHkhhhG5z12IHyN8I8oszh81ylrDx8tVB
	 xGKAd5DhgCdf8WElL1cfv//pysB+CJizeNJpwE/6silDh2A3Z9LbpfAIEAtdQAfvZ7aQT
	 xWCGY5k6O3Wz8YGrV9wNtndPYPE/RIVAhOdV0Ob5VVYUgVC2Zv5etNTT2Gnvd7cHkQ1Lz
	 WuZFPlZ0y8XajaAphrr3MiS0HdTjOhSPi38m4hEKlimbmaE+RBXudRnaLjyYK9Xuxr1w3
	 BZzMuMmxYVr+Pw30yzNj2ukOf5nK/6iicYCDdFiJhNZQmZt+iVruufns2UxLSK2WyFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=pass smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene.com header.i=@stellman-greene.com header.a=rsa-sha256 header.s=google header.b=mZaZ6PcJ;
	arc=none smtp.remote-ip=209.85.219.51
Received: from mail-qv1-f51.google.com (mail-qv1-f51.google.com [209.85.219.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1174D606A68D
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 19:39:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1174D606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene.com header.i=@stellman-greene.com header.a=rsa-sha256 header.s=google header.b=mZaZ6PcJ
Received: by mail-qv1-f51.google.com with SMTP id 6a1803df08f44-924824cbf5eso71903226d6.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 11:39:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene.com; s=google; t=1798573155; x=1799177955; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=soQUniZ7SnswCLOFKdMKXppL7ED0R73bcEB8gmpja58=;
        b=mZaZ6PcJfmM2wZE8aQiteNnQTrSgF+pTqYe3GadVPlwv6NCaqD83XjUiQikj1LJSox
         t5XpUX5aPUcUH7vl85OLaL0XCjHt5BrpJck9bTEPuQoI6J2vrMNNwBM/XDtU1xlFVYlH
         T/EKmxA3dwQwQxV5Co0TRC4wIG04EizzL4KgPnSuXmB4LcWBq+NydVVSvgVQCszk913e
         eVpYkRZ0MsIXOmMztklbwv+ViFq5pLvsXZlEtEt6WJdFTtAkZCTC7bkUal2VW00ZPTZP
         y28+fU2QZzU5ac4LyNEm7TP1tvZ8W3UdDFY6JW+BueezaUV+B1Ic7YUYzEzCxquJMK8q
         uW6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798573155; x=1799177955;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=soQUniZ7SnswCLOFKdMKXppL7ED0R73bcEB8gmpja58=;
        b=xNjwgP9tkQeVBC6H23a71z8wZRt46/CC6Tol3yRCDA7flPGAEfSjKq3ntcGBzEXLwg
         /q4T4KLnT3dyfVtSoSwGaZBQ8BvVJeJdm8WI+YGBKkPbDuoRxg6H/CussBSWFLibCSIM
         CEdig2wsWeySMiReQjse2nXFd4uCRar1BkSDgoSwddpktFsBNuqdXm3Q6gnURmR8512t
         Ku1FlLTs6VtSjGca0M9Ouj273G5GJ93CLj1Al2o5beiRgl+090eetJRIJgY2IfIN55ul
         G7qWnBTA+TEEmyFDBv42ngVo1pncyaWqLbHWWjArpjU4X7HJIiOx6HV0LBloqDcHb0h7
         vrdA==
X-Forwarded-Encrypted: i=1; AL+hErFbdX5MlgOMn2huUvCDZmwp1XeDb+0xwZAqfPLB6u55V/+Ii+5y31zPwyMnJ4u6VLlAl/NlujUdEEZBaco=@vger.kernel.org
X-Gm-Message-State: AB4q+uH6ul5xGVcvBypPC+Qb4mvmLsPljJMhaSG4LlRU0e5ULS/FfZUI
	sZy7puamQ2RVf5n3iz0l2PomPDId3F3jMo3LhDJ+6srveN/kjaqqlG59Of3E20fL4t8=
X-Gm-Gg: AZFdTZcvQNItcLE9k+Wvn7Wk1np4SGQZLWf8J50zpwQ9x3KImtFD/mimcCjJxj/U96x
	sAOjq1xMupbs/G5oPIq+wL8OzRG7r05eJz1WYtqQZQUoZ5lZ3gLrOfq5X2xD15F1Kc5CB8Hfxr/
	YFRuYbMmiIhYuIYrLRPuW36kX+goe0rCRNcvCLscTs3y03zm8//piUIZZ+UDOwHhoM+9CksCnAn
	KCFhZFcpgapJLyAuKSIV4j0FWWOxYpF1GgNvLU+uHjq3wQPQCa2yHGJxqPwntv0Bq3BiZI5msto
	zkarOnfm/bnzyfq6ZT0zoXLXkJflOAfnoRBTpQ7cxj7UCiRM30hOkuoh9KtdlwA/q2iL/YkKizy
	bolkbH2ttbS6HfaLC05ZN1bZKHt01Jng3O2EBHjSBQCaROea/XY/d3CPAav3dc9qJb6S52GkEGi
	rQuR17tq+aYkc4C1OkuaHxxosCkGXBX/w7of4+wQ7MRt7jcf+NXC92dgvkJpBpRtKhDIXZ0tM7L
	g2FNtrlCSYAZOta0/AasSrhP2ymR4GQM9N/ZF5coszMhB+2dWNc02qC3BsK36JLpECvkIBWI9lO
	O9GogcFasNbFtg5E8picJ2usR2TGdzDwrf6Yw54hBXOQdkXaJLEhpW6o9V1sTSoJjfBMDxc7Jop
	eiKmKxBNjoJBc9QZx3zRKNIgNSti8qjYeUhGv3/drhdP5mg==
X-Received: by 2002:a05:6214:20ef:b0:924:7d82:f1a2 with SMTP id 6a1803df08f44-9249fe0246fmr421480556d6.19.1798573155065;
        Tue, 29 Dec 2026 11:39:15 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:293d:1bd9:c315:80d9])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef40935sm261883366d6.40.2026.12.29.11.39.14
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 29 Dec 2026 11:39:14 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Sabrina Dubroca <sd@queasysnail.net>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH ipsec] xfrm: espintcp: avoid blocking when flushing pending IKE data
Date: Tue, 29 Dec 2026 14:39:13 -0500
Message-ID: <20261229193913.71776-1-bugs@stellman-greene.com>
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

espintcp_push_skb() flushes a pending IKE message with flags 0 while the
TCP socket spinlock is held. If the send buffer is full,
sk_stream_wait_memory() calls release_sock() and deadlocks on that lock.
Pass MSG_DONTWAIT to that flush. If the message still can't be sent, the
ESP packet is dropped with -ENOBUFS.

The issue was found by Claude Opus 5.5 running Quality Playbook, an
LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex), and this changelog with
OpenAI GPT-6 (Codex) and Claude Sonnet 5.6; I reviewed both of them.

Fixes: e27cca96cd68 ("xfrm: add espintcp (RFC 8229)")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
Tested on mainline a79543c10b20, arm64 QEMU, KASAN, DEBUG_ATOMIC_SLEEP,
SO_SNDBUF=65536: a stalled peer gave an RCU stall, none with this patch.
A reproducer is available on request.

 net/xfrm/espintcp.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/xfrm/espintcp.c b/net/xfrm/espintcp.c
index 8412dc8eeed7..ab1c4a733d8e 100644
--- a/net/xfrm/espintcp.c
+++ b/net/xfrm/espintcp.c
@@ -292,7 +292,7 @@ int espintcp_push_skb(struct sock *sk, struct sk_buff *skb)
 	offset = skb_transport_offset(skb);
 	len = skb->len - offset;
 
-	espintcp_push_msgs(sk, 0);
+	espintcp_push_msgs(sk, MSG_DONTWAIT);
 
 	if (emsg->len) {
 		kfree_skb(skb);
-- 
2.53.0

