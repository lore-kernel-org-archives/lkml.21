Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797171204;
	b=EVMKzm6fInbBpW4g/t+Z3uM8WMVFaFTMHct7yuu2zXLwIjQ+TAjZ4rX92Wj9Y0AGMRg8
	 OEHz0fx2z9s2brjqgL3sD9NE0Is+a+WSkT7zqU05mfJDPlkCnTlCN5PpSq4CTu5CYnItK
	 cwp9sbHDtK0DLiMAw1nykujnwAEq36nSdOO6WlNVXmJ864JhbekmCTJ2aS6P4hTEQmWwy
	 +WVu0KBncYZpSAWERxURidAIFnLb9jJiZnv1K/XmON3BtV1PtH7Bj/569iSOc3n9T/Q6q
	 E5NSFlTMHw7ClkFP9I761W64KV4CF104ecaFNca1/QPqB2xLq97HgeLJbJkwaAxhhcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797171204;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KjF/iYjGVbYZXLJBYdLW1nJ7+luXB6Da5YZv/h6m1NE=;
	b=Tkv1DLgIuwi81wfdEP70yut+EXLPwuOMxxPD/J3qyLH2ghLjI5tNX8JESo9AuX2VmBfm
	 PHrcbEXcD8I2v6GYw2zBohjYRjbrj2O4vTMgWGdaQKLTnrtn3jYLtazQowrypBxDH6Ncy
	 X08oozqA0T3nlC4muvfoW2pufZDoXPLCkPhiqDwxBePpiWNfePqgReibC8JTQW+By93vN
	 2gDBRvKxsMHawml3Vm6tZr47/yfrB70HvQIS042Jj+vh1ez4i/wmCscOuugIHL7sP6rdx
	 mB+N2UPkl1mHvo8NFDQrrkmRyLKHgAEUIKoHkmdJ2xclT2USJhFlyg+ktauqtvrj+OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=lcniYZWK;
	arc=none smtp.remote-ip=209.85.219.47
Received: from mail-qv1-f47.google.com (mail-qv1-f47.google.com [209.85.219.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F33E7606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 14:13:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F33E7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=lcniYZWK
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-921df8ee95bso27406246d6.3
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 06:13:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1797171203; x=1797776003; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KjF/iYjGVbYZXLJBYdLW1nJ7+luXB6Da5YZv/h6m1NE=;
        b=lcniYZWKAh0k17qAUxaqYPzXG8bjTBjrXlJWrdm7JuPWg3jwL/HmztnG9hr2cyhvlA
         r4XDAb34+lgpFSjLT5YqfyRB8F7Nc6II0APifVWkUEIWdRdpYid4XB1yQ36+z940A4c7
         pkqfNHpjyR0eNUTNgNo+q996pTMMvX267rvXqebBtzgRR6K+tPyDxqHq3fFkd3b8/Mm6
         Xk3CSGCU+nC7Vb84ZSlEywWxhKcrDtRLZMB8EU84PVvmT1iAkvTP4bI9t/H4ATjjhD7X
         aZwB1b8l4XYVYlgGVPpRwnBlKHJ6mD8gmWi8oVRtVntdks8k3vLsSYoljeLP4XPoO4kd
         wdOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797171203; x=1797776003;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KjF/iYjGVbYZXLJBYdLW1nJ7+luXB6Da5YZv/h6m1NE=;
        b=ADZG9nxyC0r/KuUAUzITzYfCqn2Tbc16nOLtMrIYm4DTo5CTf/NXAo0lrMQnFIHPEm
         XdSHWtiJRSl6MJheXVWwo5aEbvR3gyVe/F9AXE8mXtPcgytzE2/NtxhEQggNJi79g7FS
         nxosf2n/s6YV+sLiA7J/zTvagxYv/4YASOrvE2BXFI7inYLPbYi66fZPJye6E2uQ+IH7
         221BslILB6OZp2j3L07uBne5XwdCLo4KXYUjJtQPVE1D1utyl7JMvg667Y86Yg3klKEu
         5aEuo4kv7JMAh3Dpw16vlPsNKj5py9B24pSHCVEZY9DH+34w9313nNTW8G5ECEreEYvv
         fchA==
X-Forwarded-Encrypted: i=1; AL+hErGupJXipGnT6OcFMGHDYQcKcs6Td6BA9C3fh/huWcDdmwtgRFmkGEOG43bEmu97wbi1YHtx1t6IzdhgaxE=@vger.kernel.org
X-Gm-Message-State: AB4q+uH8Uw3XbFecrGsKbgvqvKRBieHTh1Zz+l/W04atgMvFdPspnTP1
	1WmfiG7MnbEKwMOpBmRc55u0wWtsssXh5RqFRt29nqx4J9Lf3fyPLdp9wa7xdWeprVs=
X-Gm-Gg: AZFdTZebZUOGnaKaXi1fgDyPBeEMjnw5+84CN3oADARj5p1ilvaIPpb5jrkMhXuTzeq
	bG6oIOgsmdeAkKEsJtyWCwWG2aOi9GSFMJqZ34zvfg+7NkOoXrWSgZc/vkntj12xen0A8q40WN9
	7h2IkjJ0LKtqcRQAsDMDdyX04jMXfdH0rO4XHpkqfMp6gSU8TaEnrZQz0opNUJ9C9IbpDkUYQ/3
	jvcPRgULm3iVY/lPdc0CRAAHk9SYA1bJHk4i8rxkipKv+8rDwV0FwuMpxee7MImO2jI6qbGU1uC
	VeuIj6sPM58ZYiccsSFDHqEIGlUXGqU8YaaJfzUJEoAEPFTu5CG3aJMsou07wmXv6rrOg3lhlQp
	qX+9UIKXmVA5HSlXFz8qVWCEnuiOh2L8j55QETynIEsEVFiOBlH0NaZwxPN5OdMy3GNTZTbtYx0
	dDO8bYNGhI2dgcCEfWJbOpNfS05erj6VR/tOwOKa5WPBA0Boy0dJ43RwAtPC+Ci+rDWoahb6x7x
	lvm+8gtAke1vxHu6mHXujMmvJFHxFRDjTLkjHNAZRKpxj9ilczxCZrbY6jafaOsayF8PzunGwZb
	LSLiklon7TPBd+lLdYLLIq5KLf4eOEVZsTfvm9CePR/vEwCApvo7gwVcyW8SgVBcKw82rjeRhPi
	unjwVLL4Z1FKs5/Kxwl2TEhU=
X-Received: by 2002:a05:6214:2a4c:b0:923:e24f:44de with SMTP id 6a1803df08f44-923fc1b7cb6mr70970926d6.31.1797171202877;
        Sun, 13 Dec 2026 06:13:22 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:296d:bead:b9ad:301b])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92407c20773sm14203616d6.24.2026.12.13.06.13.21
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 13 Dec 2026 06:13:22 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>
Cc: NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>,
	linux-nfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>
Subject: [PATCH nfsd-next] SUNRPC: Consume the integrity header on deferred GSS Calls
Date: Sun, 13 Dec 2026 09:13:21 -0500
Message-ID: <20261213141321.97279-1-bugs@stellman-greene.com>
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

Commit 2192a56b0686 ("SUNRPC: Copy the deferred RPC Call from the head
buffer") changed deferred RPC Calls to replay from the beginning of the
Call. When svcauth_gss_unwrap_integ() returns early on replay, it leaves
the integrity length and sequence number undecoded, so the NFS argument
decoder starts at the length word. Decode both words on replay and fail
the Call if the sequence number doesn't match.

The issue was found by Claude Opus 5.5 running Quality Playbook, an
LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex); I wrote this changelog.

Fixes: 4c190e2f913f ("sunrpc: trim off trailing checksum before returning decrypted or integrity authenticated buffer")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
Tested on nfsd-next 73e7992fe523, deferred krb5i ACCESS: decoder at
offset 92 before the fix, 100 after (test-only trace).

A reproducer is available on request.

 net/sunrpc/auth_gss/svcauth_gss.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/net/sunrpc/auth_gss/svcauth_gss.c b/net/sunrpc/auth_gss/svcauth_gss.c
index aa4fff803843..691115feee03 100644
--- a/net/sunrpc/auth_gss/svcauth_gss.c
+++ b/net/sunrpc/auth_gss/svcauth_gss.c
@@ -872,12 +872,16 @@ svcauth_gss_unwrap_integ(struct svc_rqst *rqstp, u32 seq, struct gss_ctx *ctx)
 	struct xdr_buf databody_integ;
 	struct xdr_netobj checksum;
 
-	/* Did we already verify the signature on the original pass through? */
-	if (rqstp->rq_deferred)
-		return 0;
-
 	if (xdr_stream_decode_u32(xdr, &len) < 0)
 		goto unwrap_failed;
+	if (rqstp->rq_deferred) {
+		/* The original pass verified and trimmed the checksum. */
+		if (xdr_stream_decode_u32(xdr, &seq_num) < 0)
+			goto unwrap_failed;
+		if (seq_num != seq)
+			goto bad_seqno;
+		return 0;
+	}
 	if (len & 3)
 		goto unwrap_failed;
 	offset = xdr_stream_pos(xdr);
-- 
2.53.0

