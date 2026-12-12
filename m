Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.237
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797040122;
	b=Y1Ub+kgboTsos8oi1RUUJCWIzK3N/7Cw6X/1+wI709gLziVZenWy63awITz600Fck/NA
	 uj+oyrJJZH8exIFXCGGPGDtniPmA8h0JPN7upcVdSKxVxsGCM2wZIWJLiLqPQB9w8Zrgi
	 oiQF8Zy9kkkRf4PDWe346efQ6vZGBEiz11f6ng4QwibHUSj+xe0v0rA3NbpLLm/Y5R60M
	 C41EBHjsoaA5/OpGktd5e5IRR85rle8mgS/Tgww2LRGj8OqfdVihvk+K8rnistoAFM0Jt
	 UjmttjvRxCdABNGdMqCXBR1XYOM7tUrxbDpyyFZBynxogxjHhK2oUpbFe0EI7JAUahA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797040122;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:MIME-Version:Date:Content-Type:
	 Content-Transfer-Encoding:From:Message-ID:TLS-Required:Subject:To:Cc:
	 In-Reply-To:References;
	bh=GdVtu4GI4iyHYh0ymuxkasVrZlzYQnTqiKQxsVO6NyA=;
	b=EI2FASydaCiLfOkh3RWS2C5WeqeQ6/g3RPLaCw2UhlRG9h+XcTAiHEkGP2ZKzVwVHeMA
	 WQyaVYHdy9QAqjsKMUEc8/YVRHz1OBCMAAJtIUJZvBiu6Ia2zdXAhZh71d1W0JTxmQdm6
	 fWywppEAKaZm6pcqOmo+YgMDFfRzQjmyPfyYUhAB4J/W+rM1LElTQaI4aE1cQBJ8cnAW9
	 p2S+OsNJf6KJXvRxWr6M0Tm7UftH4/M49hliGNb2uuqj+zUOeEizHrFv832/I6nSnTCfs
	 FPIsEaqNRmogYlbswpyuu7BIP6BGn1QYOBDdTk8qc3kEQ/9K9xQDv1GmhroJCCxSXuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=K9QIh43B;
	arc=none smtp.remote-ip=95.215.58.237
Received: from mta1.migadu.com (out-237.mta1.migadu.com [95.215.58.237])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18A51606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 01:48:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18A51606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=K9QIh43B
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=0Kq/xKkJyi1TqNcQLiSGMfLsTU/zSl3ATr6AYoC8wpc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797040119; v=1; x=1797644919;
 b=K9QIh43BO6bSbl97SqWLSgLSxeZ9b+GoJlmq28hh0y4YRZsVon/jo/uKneMyF1OwT0rPrD8i
 u14A5DVjiyhHCuNTMiuQN+8Chbnyg0vCMasGvgVd23p3aCun9QvLd7r04JRN++0LU6MM0Up2PqS
 UzbEF62F4FtH50zCTLeZQwbQ=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id c588c2420efffb2f;
	Sat, 12 Dec 2026 01:48:39 +0000
X-Mizu-Trace-ID: c588c2420efffb2f
X-Migadu-Flow: FLOW_OUT
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 01:48:39 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
From: "Zqiang" <qiang.zhang@linux.dev>
Message-ID: <b4b16194aff074a5f99f2eef42f572babe486111@linux.dev>
TLS-Required: No
Subject: Re: [PATCH] rcutorture: Remove redundant fwd_prog_tasks NULL check
 in cleanup
To: paulmck@kernel.org
Cc: frederic@kernel.org, neeraj.upadhyay@kernel.org, jfern@kernel.org,
 boqun@kernel.org, rcu@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <88e4e3c1-1e87-4187-b941-d74de80569a8@paulmck-laptop>
References: <20261211152302.140098-1-qiang.zhang@linux.dev>
 <88e4e3c1-1e87-4187-b941-d74de80569a8@paulmck-laptop>

>=20
>=20On Fri, Dec 11, 2026 at 11:23:02PM +0800, Zqiang wrote:
>=20
>=20>=20
>=20> The rcu_torture_fwd_prog_cleanup() checks "!rcu_fwds || !fwd_prog_t=
asks"
> >  before stopping the forward-progress kthreads. however, the
> >  forward-progress initialization assigns rcu_fwds only after both
> >  rfp and fwd_prog_tasks have been successfully allocated, if either
> >  allocation fails, fwd_progress is reset to 0 and rcu_fwds is not
> >  published. therefore, whenever rcu_fwds is non-NULL, the fwd_prog_ta=
sks
> >  must also be non-NULL.
> >=20=20
>=20>  This commit therefore remove fwd_prog_tasks NULL check.
> >=20=20
>=20>  Signed-off-by: Zqiang <qiang.zhang@linux.dev>
> >=20
>=20This added overhead only happens once per run of a stress test, far f=
rom
> anything resembling a fastpath. Might it be better to retain the extra
> test in order to be more robust with respect to possible future changes
> to the initialization code?

Ok, got it. I only made this modification from a logical perspective ;-) =
.

Thanks
Zqiang

>=20
>=20 Thanx, Paul
>=20
>=20>=20
>=20> ---
> >  kernel/rcu/rcutorture.c | 2 +-
> >  1 file changed, 1 insertion(+), 1 deletion(-)
> >=20=20
>=20>  diff --git a/kernel/rcu/rcutorture.c b/kernel/rcu/rcutorture.c
> >  index d56f168e7faa..40d164aaac83 100644
> >  --- a/kernel/rcu/rcutorture.c
> >  +++ b/kernel/rcu/rcutorture.c
> >  @@ -4297,7 +4297,7 @@ static void rcu_torture_fwd_prog_cleanup(void)
> >  int i;
> >  struct rcu_fwd *rfp;
> >=20=20
>=20>  - if (!rcu_fwds || !fwd_prog_tasks)
> >  + if (!rcu_fwds)
> >  return;
> >  for (i =3D 0; i < fwd_progress; i++)
> >  torture_stop_kthread(rcu_torture_fwd_prog, fwd_prog_tasks[i]);
> >  --=20
>=20>  2.48.1
> >
>
