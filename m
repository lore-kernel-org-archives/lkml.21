Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798252944;
	b=VdFRfKS98bmEMJzmxYFCJVxHYAh9FezU/RN6kV0d4Xwl6JkqZfhrp9QmzvE/FuPxnH0s
	 OJvKm71xPyFIboMLIyX5ADm4ZyoPbpltlxGbt/EhirBsbigDLX/OYVCPB5w1XZ5EujvCv
	 jttaqbsJi1JcdrUTRNrVAbuv/ZiZF8OzkxhwEStsxW+bHXl0lEXEhlhW2+UggGE9duP5P
	 qxKk87JR7xbjon4zAAOBomOEBzzXq9JHucjbRC/6OTKAssEQ/56LEL3ZUXucM8M7Gq27k
	 UsI+nyezLca4suL4c2726+w5NlBU0P7wjKAj9E6K8eKa8rw0ndJzCs88IhWSoPE6czA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798252944;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Message-Id:References:In-Reply-To:Subject:Cc:To:From:
	 Date;
	bh=RrKEXpKWzOqnf4QkGn01GwmADui4bcLMb8jVl/Zxh3Y=;
	b=jKIEkp0c6Lwe1u4b4tgSVA3Sxh3j5uix0+cx/uTDZ6+hCK4ZKhdlelT7sdGtnnVDB9ga
	 NGR45hdKMbOjZAOyZXJBx+BJgpnV0BgFMzfKlWa7l5g3ARvB539NAdYhpJIvAiJz7FEbh
	 QwCvd9bLQTdn37rejaS9nGZRGuwdahE5na0wElNhVxNxBjDmMFno6jtuZFQTsEL5Z5d+h
	 AQ7yrl8NY8nNpNSI32FwFn1h+ghpEEHbGRizdpiiuYlvBTJCgfVeo/LjmdyWOwBoWsXrd
	 oAu/v+B0Mt0IRM2pEzrRlbnPcUifLfr7Yv4KQONEy7aJUBITAN3TlH0N7Amhxplc6Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=X4+sKa4m;
	arc=none smtp.remote-ip=91.218.175.232
Received: from out-232.mta0.migadu.com (out-232.mta0.migadu.com [91.218.175.232])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E608E606A31F
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 02:42:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E608E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=X4+sKa4m
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=5moMnN0niwZO8egYS71LDGHBKvsiZOAt1c1AZuhydKo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798252941; v=1; x=1798857741;
 b=X4+sKa4mKV12YD4URX+MB0XMp2DQVePxKQiBY3UnebFRYCI1Zd8bHXZhwqbpTrHVY3Ci9kUY
 5XlqIfbOuKpmaBRFE5xKA5SitpAIglpZB61Ig4TkUyVfJwQW+T0ym58vgoHrGYDwrRu1bxJkFhP
 cJZ47spU8DqTxC4pQBE4IGcI=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 2918f7851ccf7bcb;
	Sat, 26 Dec 2026 02:42:21 +0000
X-Mizu-Trace-ID: 2918f7851ccf7bcb
X-Migadu-Flow: FLOW_OUT
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=utf-8
Message-Id: <DNUBGSD9YWBB.3T1HLBVY47O0O@alps0.migadu.com>
References: <1ADC64F5-A9F3-40DB-9BB2-284D0F8C9D85@linux.dev>
In-Reply-To: <1ADC64F5-A9F3-40DB-9BB2-284D0F8C9D85@linux.dev>
Subject: Re: [PATCH] rcutorture: Avoid creating the updown kthread for zero
 readers
Cc: <boqun@kernel.org>, <frederic@kernel.org>, <jfern@kernel.org>,
 <linux-kernel@vger.kernel.org>, <neeraj.upadhyay@kernel.org>,
 <paulmck@kernel.org>, <rcu@vger.kernel.org>, <urezki@gmail.com>
To: "Bradley Morgan" <bradley.morgan@linux.dev>
From: <qiang.zhang@linux.dev>
Date: Sat, 26 Dec 2026 02:42:20 +0000



> On 25 December 2026 09:36:08 GMT, Zqiang <qiang.zhang@linux.dev> wrote:
> >The n_up_down module parameter specifies the number of concurrent
> >SRCU updown readers to exercise.  However, rcu_torture_updown_init()
> >only checks for negative values of n_up_down, allowing initialization
> >to proceed even when no readers are requested.
> >
> >When n_up_down is zero, kzalloc_objs() returns ZERO_SIZE_PTR rather
> >than NULL.  The subsequent NULL check therefore does not prevent the
> >creation of the rcu_torture_updown kthread, even though the per-reader
> >initialization loop is skipped. with no readers to process, this kthread
> >repeatedly scans an empty array and sleeps.
> >
> >This commit therefore make rcu_torture_updown_init() early return when
> >"n_up_down <=3D 0", avoiding both the zero-sized allocation request and
> >the creation of an unnecessary kthread.
>=20
> Merry Christmas
>=20
> Reviewed-by: Bradley Morgan <bradley.morgan@linux.dev>


Thank you!  Merry Christmas ;-)=20

>=20
> >
> >Signed-off-by: Zqiang <qiang.zhang@linux.dev>
> >---
> > kernel/rcu/rcutorture.c | 2 +-
> > 1 file changed, 1 insertion(+), 1 deletion(-)
> >
> >diff --git a/kernel/rcu/rcutorture.c b/kernel/rcu/rcutorture.c
> >index 7f1c42e30065..cb4141c8da00 100644
> >--- a/kernel/rcu/rcutorture.c
> >+++ b/kernel/rcu/rcutorture.c
> >@@ -3183,7 +3183,7 @@ static int rcu_torture_updown_init(void)
> > 	struct torture_random_state *rand =3D &rcu_torture_updown_rand;
> > 	int ret;
> >=20
> >-	if (n_up_down < 0)
> >+	if (n_up_down <=3D 0)
> > 		return 0;
> > 	if (!srcu_torture_have_up_down()) {
> > 		VERBOSE_TOROUT_STRING("rcu_torture_updown_init: Disabling up/down rea=
der tests due to lack of primitives");
> >
>=20
> --- Thanks!
>=20
