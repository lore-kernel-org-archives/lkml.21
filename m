Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797143459;
	b=thKS+h79BDHfQxYkc0bgTVPVZgLVLVpUrU1Jpjdg3J3q5yWi+fFu5RyAtvm5rTeONAUw
	 aOSnYqwdPKACLxhwi5QG0VVPQFoLXgJua4DqrtJxHfaLa9OSjqUjzdyuX5WcXOGq9jSzY
	 JmffsrC4dwag99VOaYKiJ3lKepyvWwPVpU4huzqZp87i1PWArR/m6z+tmsu2JK5DlUZn/
	 0pY3pRxWFAZFogcimdJt33+N9qy9Kuw4utvAIRW0xviZN4TxC4W2fnnEZSIIYXV1ahx9F
	 KfBAixAl6TjdoXY7cQmm/5yePiUei4/avmHdji6Oy+loWLXgwcEJDzv5EOYAE7OrEZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797143459;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=V1c0Xy2DwR0PS2L1/nhIzWSNzf73g+RYdNSG472fF/A=;
	b=uLMgM4cVbq98fIM7nS2nHjnpiR/Ggt8Rb6j/IRtWiMVkUv2vkdREFLiFH9ae/YgiRv6K
	 bJgLZBQrtJlgWtqtFEQwU1GS44yu87MMi6NBFwzqwBzN1CckjiwaCNTrHDQPh0oQQNOAd
	 xdMHmo+lu7lTwN3v5jfGOulKEFz7isRn38KfukST5BN6qcRw5g6fIHkhfkf06DUjSsNkG
	 IHN7AGnNXNkSS3GLPl5/LeASqiBBebxuFQD9X4nZc1bkC+a1HvODGAKgnCjEQ1hvYs0P3
	 reL/hzxTXf8Q8nnFZ25AXzRrj/ZJlbCNAK0hI3Kbvv48fBLRCIx4asiSjEvMzwKgCEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Xa6kYa1a;
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0AE2606A33A
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 06:30:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0AE2606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Xa6kYa1a
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-94959217274so282909785a.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 22:30:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1797143457; x=1797748257; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=V1c0Xy2DwR0PS2L1/nhIzWSNzf73g+RYdNSG472fF/A=;
        b=Xa6kYa1aoFSLripOImkEBKCSFe2nIEvBIVkda+t2PcdBG8I92oJ0+emxZMQEo9XmgS
         5qopmj7kumlrQv0cMGRY7YmsXmhTD5VoC0vSONIQTR4oIuJTTlM5V40AHhmu9X9XGf64
         WQ3/E6975WVB95NcYbLhS29hnrzB28OBrIfri7xcYduNtzWicrNtVyoWIBvho7khMXZn
         pQDVXZ+3udvLTTrGd4NFr2+tB7xrIJbyqje2R1PYGN++0ZOvVt74AHIynwVdkYHGglJm
         Sk25UT+CKALPRT3UCIhGOzXosYWQ9a3IwHaRW/PGsiSXTreMt9XfTNKvCUEuRLxpr2rd
         OfZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797143457; x=1797748257;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V1c0Xy2DwR0PS2L1/nhIzWSNzf73g+RYdNSG472fF/A=;
        b=duA11w9b+nGpEz1ORw0jjmnZu1I8X6i6XmAnb9S6GVrL7ERMZO9yLk+qahgbzxawym
         HUyHTs/mkHEHHzIJAi1Z2zBiCX3M17tuVLqAVlLyQteuHcyGv3McqwejHOcqwjtPUXjp
         UxZfx+4fveznv1jAtN2Wl6oJDKNHPZXkOABd+1OX1FYZe914OwVw7JwGCaW1nksejzCH
         RQJ6YMhOIexaxP4RKM0N0aZ28S/iMhkOEP9OFvtSM7+1K9vx9vea7eaJDfTOJZqGnYwA
         ab2rkKzEq2WSCOqKAFgf/sJ0XLk5TQyvfi5bsxJeBTTLWIb5ixumVftC1NV7KS3NW1Oo
         cqag==
X-Forwarded-Encrypted: i=1; AL+hErGALzNy1uC15EWDHXsUDWakaCE3WDuuvnjpfHaVk8pDSz4qoO2kty2nRM6YV2+3gniBYtu/8B0wxeGofOM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9/CYruoP4DMtwkz4JvXc5ePIRpdWbg2W2Nu80U3bIpbZm5MgUl
	BniURt9VHOLDosKR62IavRaAsys16vBdNej0xVcIguBDshFlC4E+KJLlXnH+6cv027Y=
X-Gm-Gg: AZFdTZcHwShMtXrKn2WNgh9OuSEk/j/cSExLJ2HQxJH1nGz3rxHZwLD+60Nl1z5pj0i
	7W4g7CNl7Au02ItXyvjbWIjLXWhCqMgWvnvdpOcr4Bt03nq2+dzoXIkMiF65oAOo2zP1L1KzyM8
	/AWfLnhBjWMJvL5q0nE+7ktwxQbiKS7/4XC9lsvUbh6mR0BScg+opjDmkwa73hItfeWjO3OyLui
	/0yMJn0Aj5kMijYGgHAfeifauWBqItQQxyFeN343hF+RbQi0R8rtOWh1O4vcqc/FWal8ogk2SaX
	+aRx8ShGFnItL0woLhBA/3cI04UjYEDcO79XEj5GIzIaJq3OxUYW2S/fXz62CkYsvANX+VnpqZV
	8LepIArwrxtAqYvdHMcrJM1PjK5c3GRlZke/CqgG7fryKN/TgsyUEX49zHGMeb8VkUs6vvFHfae
	kQpDBXGtcOTmRinXRkzITMYpetBfHZR8F8lUjcuABiiaBKGWbtR0zrTJ39PhIHUR6QEAVnS8qHw
	Xq8R9rtZW/rGy0pt29QCJOh8sdvt2sftL9WWmLcp0v5uIM6yVpvUAmivRNNSf7PT2KYkw5f2Auk
	U4e/8baDQopbml+ldvZiDmXp2H6b7dVYZ1q2JZuCRS1mfyMf895h8VChvGkxs29Vmt4C1ZOiKCK
	YhB38mkPPkpWvzCsTYn7ua38=
X-Received: by 2002:a05:620a:3181:b0:93e:fa30:f1da with SMTP id af79cd13be357-94b0035c132mr585509985a.45.1797143457512;
        Sat, 12 Dec 2026 22:30:57 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:296d:bead:b9ad:301b])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92407c1efb8sm7384386d6.26.2026.12.12.22.30.56
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 12 Dec 2026 22:30:57 -0800 (PST)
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
Subject: [PATCH] SUNRPC: Advance cache readers past oversized upcalls
Date: Sun, 13 Dec 2026 01:30:56 -0500
Message-ID: <20261213063056.29646-1-bugs@stellman-greene.com>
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

When cache_request() returns -E2BIG for an oversized RPCSEC_GSS INIT
token, cache_read() returns the error without advancing rp->next_seqno.
Subsequent reads keep returning the same error even if there are other
upcalls waiting on the channel. Advance rp->next_seqno before returning
-E2BIG, as cache_read() already does for -EAGAIN.

The issue was found by Claude Opus 5.5 running Quality Playbook, an
LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex); I wrote this changelog.

Fixes: 0c217d5066c8 ("SUNRPC: improve error response to over-size gss credential")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
Tested on nfsd-next 73e7992fe523 in arm64 QEMU with KASAN: after a
2300-byte token, the next read returned E2BIG before the fix and the
queued upcall after it.

A reproducer is available on request.

 net/sunrpc/cache.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/net/sunrpc/cache.c b/net/sunrpc/cache.c
index 871ba9562684..f51eb8485045 100644
--- a/net/sunrpc/cache.c
+++ b/net/sunrpc/cache.c
@@ -867,8 +867,10 @@ static ssize_t cache_read(struct file *filp, char __user *buf, size_t count,
 
 	if (rq->len == 0) {
 		err = cache_request(cd, rq);
-		if (err < 0)
+		if (err < 0) {
+			rp->next_seqno = rq->seqno + 1;
 			goto out;
+		}
 		rq->len = err;
 	}
 
-- 
2.53.0

