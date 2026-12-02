Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.122
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796202363;
	b=2knP7VdXYW3jxTV6UphY0bTl/mwCJ1ZdNayYQftl65Z+On4LlNp8AneJ18UeJJURrJ+S
	 DMaXS/1GxbGuoYJ2xjWImHzW3zr8OVbZq2qII9OHcg5ZUI3e3HFzZBYZ8pfYRCZLomadR
	 7YshrIMKoCII8aWMKkoDdQldlyThVzU1aa6kuZlNWzW09Oc6O85sXTe6wB+aam7IKgTNR
	 hIs7ToUKZmBm9s/pEH/OhRF7BPnldHw1zrkyR6wibz97Q1ejSrAwtLJZEnx6r4PPazOEy
	 RoI37TOcaLznxOhwpkx4xOf04JZ+x5GomNR8kUesNvOwGLemnPBKGrADUGHwuUu434Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796202363;
	h=DMARC-Filter:Received:DKIM-Signature:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=a7IkbaY1MzuoLs48Ox52e/gAVxDNbxJZUm0r16H2qic=;
	b=m6QWHUHKoOuTtbKTtZ5jhcyNYntTQabK34F/pzHkcQacooV7wXxPOv9zX37dD9Ypq8Ca
	 3Tt5W+1U/q3xZ3feExk31QM7tfc+/TuMTBrRAMCbF3hTCth1cctVOlQeNGvCRla/ax6lV
	 xAo5KZwpFrGqefl7boSxF9iwNyPtwZkHcmH1c5ZKYwrJw/MNcJzSQ/B2QfhLiwo7n9pdz
	 l/4CSZgWtRFpdLKkc93FbBJXKh6XNbvSkdZz+tMxMaOhjRJ89RYBZAREH7aziQ9Z6V5vM
	 hjjyVPhecnABjp/9fbVPGHt6tEexmT2MgPO1V6MAjeM63Cg+PwIWTBDWNTHStDXwJGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=canonical.com;
	spf=pass smtp.mailfrom=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=kAwgov64;
	arc=none smtp.remote-ip=185.125.188.122
Received: from smtp-relay-internal-0.canonical.com (smtp-relay-internal-0.canonical.com [185.125.188.122])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95A8A606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 09:06:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95A8A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=canonical.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=canonical.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=kAwgov64
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com [209.85.128.70])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id 46C4B3F7D0
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 09:06:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1796202361;
	bh=a7IkbaY1MzuoLs48Ox52e/gAVxDNbxJZUm0r16H2qic=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version;
	b=kAwgov64ucUs2iQG7LPWLd1L+ZkHfncTVDJhDE5g4hXjh7EAR2kuaGNcY5WBJuDIE
	 6OjFyJPb1asyrcDvA1O28yOZUPVgGd8e1AkjB4694veSxZnAlJ2AQGHKbT4XfWibZH
	 i4+XRBCs9OU4QSteUYZKh/Xs1IDzzPcIUlV0iiU5BoPRicCOMFqFosmILo1k8H8a2r
	 bap7L4PcF8EnOPgnY5YVYu77A3paB/WjtO5FiYBnM40YoBsjtQia3ArkTR60UZsNOO
	 XIdkhczwlV/mFzcLGDTkg2ttRTNCzLxdU46mt34dYwurQ4kcwfGnqA9Bl0CYvl73dP
	 ECUKycr6lli9KDKdh6faICElbOlaz0XxcXSPbE9hdnshqxtll4rOh/kW9D2C/zGfbi
	 Gfo/2dE2928ClUIYSYStkU2u9O5LoqCXZn6az+ClMvUBRZDpNRvdb9ROEf1jBAcdhr
	 6NyMQD4PMm7dzjoEmkGv/qNXak5cXcJucBfiQ4W3tZ/ds0jpQYR9q2zCwnz02lMWJU
	 0tCwFL0N8oLQSgCQkSZLAVUZ+XMIV/WVkyLQh28+kCv0hktSRt5ceZKAE6MtWGAHCc
	 xlmriBRCd5vBdsTEdmUYEXZFTI5DqOgLUGFBEavI+1vM/a9lSisut69ceRAouX4G9n
	 If2UVvK35F170U5QtRaTz8uQ=
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4bb8ae35aeaso104822315e9.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 01:06:01 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796202361; x=1796807161;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a7IkbaY1MzuoLs48Ox52e/gAVxDNbxJZUm0r16H2qic=;
        b=jAX/fkbSZ7Ud477tDxkVJiLoKYdOkrgX0IecstQDJmdR3m/FmbLj0/24AFou4FnWai
         OH9CwhZem+YlKFlA4ml6oaiGn1spm0G2Oqwpcd++p94gX2aG/jfSRNqeIvUsGYe3hTVn
         2ktPvv3oncQYdUCCs67f3xXLLdPy/H/jgq1W5PC1QS354xW/j0/wQkb1UCpO3sAFz0ZG
         Txv/DnohmDCHTn6OldUk2J5jApKD18P8NUVBKHtqaVa6tXr0+R1hBXPeHTSjWv9Pbzm3
         2XVgt4edF8nBOpE2hFuPGZkpA8lfhEPrbe4zE5416OPO09xTPYRQoaRx2KHm/DIodsvF
         pTHA==
X-Forwarded-Encrypted: i=1; AL+hErHsEl921CVT2EOqdCc/WdAAjzQVXeCmd8WL1Fd+wyCvHqbjG/5QV4fvP+qlQMwCm7XG52PI/qxHdTmdc2c=@vger.kernel.org
X-Gm-Message-State: APuU4Z9VCF3bCrlRgLgD4nyfgT+6kdWLrV06SQPax1UCz4eErJZcsbIp
	EsOs5SC0HvBQ8XNfV5BmkXyG3vqTXmuNS7j5rzp3ZJ/JAfrm9y/ftnUvrcKcrHVFE0OoQHG0Jvh
	HZuQ2OVZ44lqrfrFkKTGO/R0HVMyaNCtWSeGXizVFl2HqJ80sDc/8FF9rCalisOHB/eWcPt6Z8e
	i9p8ptYQ/uUPA+jaGl
X-Gm-Gg: AZFdTZdE+NU0N3KOp8rE9f3DmamRDy5gzjm5Bdm4RJtuHwNyBnJVd5gRuzDA5ptBSTk
	uyufIEltMy4DQID6s/cRuYhaJNRyJ/RMw+jw9D0B3j0JzAiU7WONkJW5CKAtx6S7HgmK5Va/h+i
	3NAmcIGsPe0KIwsYC9F6L4+NKGcKjN4rPGBD9pMgkQOcgseXVxCvF0ci3GYBOSYx7CLe+MCUqW8
	HxE83NO91gbYuAQH9Jol4LXee3XT8sATtPj8Vx+k5Qri9vrcHQg6LSseD9ML5IeCrBCVKgYXyi/
	4Sm0/qvT/Cb6B5BYmoQuF0pHd5W35hvMdtZbxx+qSBOM92i79EoCJeE42Fbtcz4o5Wetmscdq96
	FiTwO8lSpCZVxKIq9Y/pzzpN2Vdxi0efFNiT/QNJkejf1G0EEe57JQTD8mk4D0I4z/Cq1ItQXZS
	IzUrWQ6y8J9gqMqWQSwxuTWTrpP8LEmVYdVE/9s9Rfb368O6wt5tuTSR1+NQ/bSCtI7RlstQtr
X-Received: by 2002:a05:600c:3511:b0:4ba:73f:ef5 with SMTP id 5b1f17b1804b1-4bb88828304mr837139655e9.34.1796202360652;
        Wed, 02 Dec 2026 01:06:00 -0800 (PST)
X-Received: by 2002:a05:600c:3511:b0:4ba:73f:ef5 with SMTP id 5b1f17b1804b1-4bb88828304mr837139235e9.34.1796202360291;
        Wed, 02 Dec 2026 01:06:00 -0800 (PST)
Received: from t-14 (2a01cb000883230047e89f5bb6ff8494.ipv6.abo.wanadoo.fr. [2a01:cb00:883:2300:47e8:9f5b:b6ff:8494])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8526cbd0sm1436865415e9.0.2026.12.02.01.05.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:05:59 -0800 (PST)
From: Fabrice Derepas <fabrice.derepas@canonical.com>
To: netdev@vger.kernel.org
Cc: Fabrice Derepas <fabrice.derepas@canonical.com>,
	Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] af_key: validate the second sockaddr length in parse_sockaddr_pair()
Date: Wed,  2 Dec 2026 10:05:50 +0100
Message-ID: <20261202090552.3525772-1-fabrice.derepas@canonical.com>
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

parse_sockaddr_pair() first checks that the extension is large enough to
hold two sockaddrs of the first sockaddr's family:

	if (ext_len < 2 || ext_len < pfkey_sockaddr_pair_size(sa->sa_family))
		return -EINVAL;

It then extracts the first address, derives socklen from the first
family, and extracts a second address at offset socklen. The second
pfkey_sockaddr_extract() decides how many bytes to copy from the second
sockaddr's own sa_family field, which is independent attacker-controlled
data, and it copies the address before the caller's "!= af" family-match
check runs. When the first family is AF_INET (socklen 16, guard 32) and
the second sockaddr declares AF_INET6, the sin6_addr copy reads bytes
[24, 40) of the extension, 8 bytes past the 32-byte region the length
guard validated, before the family mismatch is detected and -EINVAL
returned.

On the PF_KEY message path those 8 bytes lie inside the skb head
allocation that holds the message. On the setsockopt path the policy is
an exact-size kmalloc() copy of the user buffer, so when the sockaddr
pair is the last item in the policy, the read runs 8 bytes past the end
of that object. The copied bytes are dropped with the policy on the
-EINVAL return; nothing is written out of bounds or returned to user
space.

The read is reachable from PF_KEY SADB_X_SPDADD (a tunnel-mode
ipsecrequest, via parse_ipsecrequest()), from setsockopt(IP_IPSEC_POLICY
/ IPV6_IPSEC_POLICY) via xfrm_user_policy() -> pfkey_compile_policy(),
and from the MIGRATE path (CONFIG_NET_KEY_MIGRATE). Each requires
CAP_NET_ADMIN in the socket netns' user namespace, which an unprivileged
process can obtain by unshare(CLONE_NEWUSER|CLONE_NEWNET).

Validate that the extension also covers the second sockaddr's declared
family before extracting it, so the second read never exceeds the length
that was checked. Messages whose two families match are unaffected (the
added bound equals the existing pair-size guard); a mismatched, larger
second family is now rejected before the copy instead of after it.

Found with AWP (https://github.com/canonical/awp).

Fixes: 5f95ac9111f7 ("key: Share common code path to extract address from sockaddr{}.")
Signed-off-by: Fabrice Derepas <fabrice.derepas@canonical.com>
---

This was first sent to security@kernel.org, who asked me to post it to
netdev directly, given the limited impact and PF_KEY being deprecated
and disabled by default upstream. It is an 8-byte out-of-bounds read,
reachable by an unprivileged user through a user+network namespace. As
far as I can tell it has no effect beyond the read itself (no write,
nothing returned to user space), so I consider this a hardening fix.

Testing (real kernel runs, v7.4-rc4 b6a9fa34ce41, x86_64 defconfig +
CONFIG_KASAN=y/KASAN_INLINE + CONFIG_NET_KEY=y + CONFIG_IPV6=y +
CONFIG_USER_NS=y, booted under QEMU/TCG):
  - A KUnit case calling parse_sockaddr_pair() with a 32-byte kmalloc
    object (first sockaddr AF_INET, second AF_INET6) gives, unpatched:
      BUG: KASAN: slab-out-of-bounds in parse_sockaddr_pair
      Read of size 16 ... located 24 bytes inside of ... kmalloc-32
    i.e. the sin6_addr copy reads [24,40), 8 bytes past the object.
    Patched: the case returns -EINVAL with no KASAN report.
  - Reachability: an unprivileged process (uid 1000) that does
    unshare(CLONE_NEWUSER|CLONE_NEWNET) reaches the second extract with
    an INET-then-INET6 pair both via a PF_KEY SADB_X_SPDADD tunnel
    ipsecrequest and via setsockopt(IPV6_IPSEC_POLICY) (xfrm_user_policy
    -> pfkey_compile_policy -> parse_ipsecrequests ->
    parse_ipsecrequest); a temporary trace printk confirmed both. The
    pair is rejected with -EINVAL after the copy on every path, and a
    valid AF_INET/AF_INET tunnel policy is accepted before and after
    the patch.

What KASAN did and did not show: the only KASAN report is the KUnit case
above (a tightly sized 32-byte object). Neither live syscall path
produced one. On the PF_KEY sendmsg path that is expected: the 8 bytes
are inside the skb head allocation, which KASAN does not flag. On the
setsockopt path memdup_sockptr() makes an exact-size copy (64 bytes in
my test), so, from reading the source, the copy runs 8 bytes past that
object. 20000 such calls gave no report, but they ran after the KUnit
report in the same boot, which had already consumed KASAN's one-shot
report (kasan_multi_shot was not set), so that run neither confirms nor
refutes KASAN visibility on this path. The read past the allocation is
therefore observed for the KUnit case only, and inferred from the
source for setsockopt.

The read has no further effect: the copied bytes land in daddr, which is
discarded when the containing xfrm_policy is destroyed on the -EINVAL
return.

Note that PF_KEY was marked deprecated in commit 6b3b6e59c4f8 ("pfkey:
Deprecate pfkey") with removal planned for 2027; the code is still built
and reachable where CONFIG_NET_KEY is enabled (common in distros).

The C reproducer and the KUnit harness are available on request.

 net/key/af_key.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/net/key/af_key.c b/net/key/af_key.c
index d215b33b7..ef2c360e6 100644
--- a/net/key/af_key.c
+++ b/net/key/af_key.c
@@ -2491,6 +2491,7 @@ static int parse_sockaddr_pair(struct sockaddr *sa, int ext_len,
 			       xfrm_address_t *saddr, xfrm_address_t *daddr,
 			       u16 *family)
 {
+	struct sockaddr *sa2;
 	int af, socklen;
 
 	if (ext_len < 2 || ext_len < pfkey_sockaddr_pair_size(sa->sa_family))
@@ -2501,8 +2502,10 @@ static int parse_sockaddr_pair(struct sockaddr *sa, int ext_len,
 		return -EINVAL;
 
 	socklen = pfkey_sockaddr_len(af);
-	if (pfkey_sockaddr_extract((struct sockaddr *) (((u8 *)sa) + socklen),
-				   daddr) != af)
+	sa2 = (struct sockaddr *)(((u8 *)sa) + socklen);
+	if (ext_len < socklen + pfkey_sockaddr_len(sa2->sa_family))
+		return -EINVAL;
+	if (pfkey_sockaddr_extract(sa2, daddr) != af)
 		return -EINVAL;
 
 	*family = af;

base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
-- 
2.53.0
