Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655454;
	b=zACuFsVVozxtMuqUXXLyrOGXc31cT0qwKr3DYQmRZ+zpK95nWnRe0XnodVWo3f7WVEGw
	 pDWSSsu9D6qyzUxxueg2skfM9u59UxeDR8S1SWQDcHeiqlsEag038zJPYKXHJEKb6AUBA
	 qPoTXsSQ32NZh1XYX/MgSOo/lzJKDW4XUZc5uoEfWARwsg68nZDWYFKfqtLX0gVCv+rIl
	 6sUjPMkJOFNzRd/1OcrX0Egn7CQaohM5y0BcyQHOIrf8RJXc/dHawbkrM4xtqlriMGpgQ
	 CS+WI6M/nYvK2rm1AkGnYWZ+PCwBSwB5qPFsSYqsVDozDmlsyyCc1QpDCMLOeUpUNJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655454;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Tmy4lBO5PhTEVv/TZbFwm71gAxasGq6uqjgwmvwGtBo=;
	b=tQK08C1+rj2CD35Qj5mK2VpVc8JfzKK2mEw63o12JnvyScOWZbkGJWtoDabGMj2IjgOk
	 ITwioDJxgCxlGxeFx+/Tr0thOrBAEhcGdGt+SZQmiNrYSUwtciBL9eigWLTpzsxvt++5e
	 h/o2WRwQ9Mfhe7q/nbgQkPYGvi+++ZHAewcuKorVNLjo5PEBgpuHh9hrc90Qj+Onw7YBb
	 Mjjz/YK5feAKrRVTlsjkN6pFZT2p4NaZu2rObZuTw+ycTaX+WqmReroqVJqnXdGkevxVJ
	 P42miSDdmZsDxw/ZgkDbL2tqxS7YksTWSJWbQgnO8fG5wKt2HYYbC8XaTDeBfhtvAJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b="Zj/I9ciD";
	arc=none smtp.remote-ip=185.70.43.101
Received: from mail-43101.protonmail.ch (mail-43101.protonmail.ch [185.70.43.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9566E606A692
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 14:57:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9566E606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=Zj/I9ciD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1796655450; x=1796914650;
	bh=Tmy4lBO5PhTEVv/TZbFwm71gAxasGq6uqjgwmvwGtBo=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=Zj/I9ciDGRVJSOeTwcAa72pH+7c9uwysWXSAjLo6FL0dwMyfiUgyMRwx1MN4u/5qc
	 NA/Lm2thanBhPQGv1W1REYqT95TrUtg791rhsiyvu+ZGa/p1rUo5qGq3CULusptq+C
	 dI1ttQJUB41aDKQbOzSKubK3k+i7aicPtpbrs3naLdWWR0WYBT7FUx9B+ZJV/GQaAH
	 GKuSoh//+MIfgEEI/x6YEYlmwt1eZo0KVkH8VYT38X2ICHSIWlZpU57lQTjNo2np2h
	 gCdXiIYKzFpkBcn0+Yc6hfFa30Qw+tPuAm6JMOXww2B7Dxn3PuLWsL4rQGI63/f8al
	 WQhVsTioDhJXg==
Date: Mon, 07 Dec 2026 14:57:22 +0000
To: Herbert Xu <herbert@gondor.apana.org.au>
From: Ryan Prinz <rc4d5a@protonmail.com>
Cc: "David S . Miller" <davem@davemloft.net>, linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org, Ryan Prinz <rc4d5a@protonmail.com>
Subject: [PATCH] crypto: jitter - fix permanent health failure flag using &= instead of |=
Message-ID: <20261207145701.961925-1-rc4d5a@protonmail.com>
Feedback-ID: 190731814:user:proton
X-Pm-Message-ID: bb42a1705f064793038428adebb675f9e28c0d08
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

jent_read_entropy() is supposed to permanently retire a jitter RNG
instance once its startup retest confirms a health-test failure
wasn't transient. The line meant to record that uses &=3D instead of
|=3D. &=3D can only clear bits already present in health_failure; it
can't set the permanent bit on its own, which is backward from what
"mark the permanent error" needs.

In the common case this line runs with only an intermittent bit set,
so the &=3D clears health_failure to 0 instead of setting the
permanent bit.

The function still returns -3 for that call, but the next read on
the same instance sees health_failure =3D=3D 0 and proceeds normally,
resuming entropy generation from a source that just failed its
health test twice. That's the opposite of the guarantee this code
exists to provide: SP800-90B requires a source that fails its health
test to be permanently excluded, not forgiven on the next call.

In this tree jitterentropy_rng is only ever used as drbg_seed()'s
secondary entropy input, with get_random_bytes() already providing
the primary entropy unconditionally, so this doesn't look like it
weakens DRBG output in practice. It does break the health-test
guarantee itself, independent of that.

Fixed by using |=3D to set the permanent-failure bits instead of
clearing everything else.

Fixes: cf27d9475f37 ("crypto: jitter - use permanent health test storage")
Signed-off-by: Ryan Prinz <rc4d5a@protonmail.com>
---
Verified with a standalone check mirroring the exact bit values
(JENT_RCT_FAILURE =3D 1, JENT_RCT_FAILURE_PERMANENT =3D 1 << 16, etc.):
the unpatched line reduces health_failure to 0 starting from an
intermittent failure; the patched line correctly preserves and sets
the permanent bits.

AI Disclosure: An AI assistant was used to assist with the
analysis and testing. I have verified the issue, the fix, and the
test results myself and take responsibility for this contribution,
per Documentation/process/coding-assistants.rst.

 crypto/jitterentropy.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/crypto/jitterentropy.c b/crypto/jitterentropy.c
index b024bff7024a..3f2fe61c25f4 100644
--- a/crypto/jitterentropy.c
+++ b/crypto/jitterentropy.c
@@ -628,7 +628,7 @@ int jent_read_entropy(struct rand_data *ec, unsigned ch=
ar *data,
 =09=09=09 */
 =09=09=09if (jent_entropy_init(0, 0, NULL, ec)) {
 =09=09=09=09/* Mark the permanent error */
-=09=09=09=09ec->health_failure &=3D
+=09=09=09=09ec->health_failure |=3D
 =09=09=09=09=09JENT_RCT_FAILURE_PERMANENT |
 =09=09=09=09=09JENT_APT_FAILURE_PERMANENT;
 =09=09=09=09return -3;
--=20
2.51.2

