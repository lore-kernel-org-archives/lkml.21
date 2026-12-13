Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797172947;
	b=CYWJOg0DuCx+gzL1XHHWqWT/c5/231xOry2QDIHECo4TPGhEdfh6jW3q2WH7ORejHLBu
	 msmrVmLlMr6RvzPdltVrXAw9wgCH/U8YsDVJgmDvhFwdqVFVDVK20quEUn+KiT0XCbTvL
	 txZG6sOUdzWrfNYRw/S01B2Pp4VCx2YVY6pHvWvy8p8CeX5CAFLoqkxFkzwsQaEzG7u+S
	 QD4tN585gGZK4jap/tsCaG9c4IIf/LxRJwBWatO1rZCpjrRaB/1PJafQprS9IxP08Dzkf
	 VLumllU1xIOKlhc/B6if0peom2eofQtQgNA9tySgByV7PcGIWE5EVrjHjwzwFrhfxEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797172947;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=XlSwqBNBLzUitdmdjW2D1Bw+Gmfkfec/9ye7x4GOmZg=;
	b=fJatwFZ5onLiM688cljVTqO916D2bMBTIbWUA9uGI4/2s7hh80/TbmXOMGbP0qlb+Z46
	 eypmwzcVUfrK7J/owiL3VSaW7oSeypeP8yDtHhUAXAFR4Xb8BXFOxdln4OFbAeWfKwMP3
	 JPQFsSF4hmFZ9k9+rl0nYFtg8GYrLdrdYtRSViaPCY9IWnzcnsIy1OWhp6KS2NhwwxzeQ
	 vWzeHn7Sbx6XenbHJUuMhRTDrYShgSMEL9OZtD+WHtj7jcO8HI5npPQiqlU+Dgf2IdP+U
	 gXPQNlOGlqUqPWZabqtNg5ClP2XV+VlLdxqKOjab1fkYahbBWTUv2iAICoGnDHhIA8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xUnLtLQA;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D991C606A327
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 14:42:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D991C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xUnLtLQA
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc2ca6bc6eso13100255e9.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 06:42:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797172945; x=1797777745; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XlSwqBNBLzUitdmdjW2D1Bw+Gmfkfec/9ye7x4GOmZg=;
        b=xUnLtLQAVQ+DW7f2UEUAnqnoE1A7kfyjMkze+OhHn8dj7jW2ns+AlL3mM2/MbJTGT3
         mZXiM2Fic/EVsdZbK58capaLelncjedsQTor1em9g6X5cCsotCvILyhJBywyV5DzdJYe
         ye42eoN9iWYGgUnzEf3e1KKeUeH7HrIheg68jOxfzQ/iz8DQJDJEGfMgxVfGgR/1lQD3
         1bQS7bzV12pmzqcVz8ITtiQP0G8dOR3rEameSPLEbAdrQI8M5rB54//mYsvTh99NFoxF
         WIcGjdClMBN7kk7Z3jP8BcpZh3ZiEkIqVNGorSZjiDQ5n+PrMIZD3mvqnDU53L+sItlY
         W4wA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797172945; x=1797777745;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XlSwqBNBLzUitdmdjW2D1Bw+Gmfkfec/9ye7x4GOmZg=;
        b=nZoUqNzjw6pL7VNPa+OAOaOdlTyT/Ng0l7XpF9+cmWlYE7CbfQBq7r94q1ALuPJHct
         j1nBzVQ1CpOa/Q5m+rLy/N+HEk8Y1H552z4265Pacb/F+nw7tYmAJiXlLvLGqGb5JXzM
         bhOIFdz/GJWSr9wIGDb72+OopjLtwrQKQGtmU7UGr2fY5/9hinEeKLJAY9uMgusvGIQq
         +plWyFkfw6a+OvP+Op1eOhFped1yhSqpHKMXCnloEiqrThnZvNUpHUhbbo+CzQj557Rs
         /TH/vU7dYTbwCzQhUC+OmicQ8o/atN6xzomoA4u2ZOVciWyMWiCRFN8DkDDUItHnBTKK
         4YMw==
X-Forwarded-Encrypted: i=1; AL+hErHIyvYgt3hr1QtdCKuderLK7jz/6Nb5/WNP4rKfkpT5nihmF/dW9QGdOIocTtx8FeYsV4/09DLJoUVjjOs=@vger.kernel.org
X-Gm-Message-State: APuU4Z/s5qEM+b2N7cJQu4PHGkzg3eBaiOWgdlVJp1IXjplic4Olc7hZ
	lZoBi6lTGN6/LeZXN0MTF44bmEOJ+nLbTU7qcFKr/udlnuhOpgAWVaFx
X-Gm-Gg: AZFdTZc4VuOl5l3/HShjb62jHDzY7kGKWztngJ7yj0nVTwbo9tAVNvrFJ76OoWGlDUZ
	TsUOLjXns/CU6d+wE0zYXw/YKoK5kGK1WNnErrfePbgd2KJZBxEGC5ryNDFdSmClM5lcWSq/OOw
	Rh79k5XCuK6hxG6g3w5zWsWVzAnusm6V3tqd4iW95ZaeOYmhUHn1g9UmN6jUMj9P3wZZwEfyJwg
	EZHCwkUN8yw2CYQ9fNUw12ixN1T/sWCLLuf6//cVSdV95mpBOYWJL6HGtsNZaF/HxS8sxaWCsEU
	KNiyIBTcCq5CzPezusJJOghkcgUfra73BKSnerm48sHOY6FpN8/Jvmyf3efYijK8cru8hwLqznE
	bLf8Ig/BKunLKVbI7aX2fuKLOpepdandcIqazv1WULCQqvaLwxyrqEmDZXqdmLa4SqUttzafQR7
	AW8cyITh7QGA5FErMZFPwxGpwPg8gC7bss5Nsa8dxQc4N3UrJ4Qxxq6cKs87GunbbezXhEkaEGn
	FCOViV0vg6ruv7G7s37U8c9ZamCsY1KB3WPC/AovSENfWbZ4rettsLhDYC5VkD6rhYmHEKoLnDr
	B1vAx6yCRXp3DzTt8V5q0oxq67YZ/qIh6qAvFZmvYbY9gcO/jB84GDt5kNLtV6ZyOw==
X-Received: by 2002:a05:600c:a5a6:b0:4bb:643e:3b8a with SMTP id 5b1f17b1804b1-4bc31993405mr67922795e9.17.1797172944969;
        Sun, 13 Dec 2026 06:42:24 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d82f1a9sm3859182f8f.59.2026.12.13.06.42.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 06:42:24 -0800 (PST)
Date: Sun, 13 Dec 2026 14:42:23 +0000
From: David Laight <david.laight.linux@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: 163wangjack@gmail.com, netdev@vger.kernel.org,
 andriy.shevchenko@linux.intel.com, davem@davemloft.net,
 edumazet@google.com, esalomatkina@ispras.ru, horms@kernel.org,
 jesus.sanchez-palencia@intel.com, jhs@mojatatu.com, jiri@resnulli.us,
 kuba@kernel.org, linux-kernel@vger.kernel.org, pabeni@redhat.com,
 victor@mojatatu.com, vinicius.gomes@intel.com
Subject: Re: [PATCH net v6 1/2] net/sched: cbs: use signed 64-bit math for
 BYTES_PER_KBIT conversions
Message-ID: <20261213144223.35f68547@pumpkin>
In-Reply-To: <179716596537.3136.4026353927045629898@kernel.org>
References: <20261209121301.66308-2-163wangjack@gmail.com>
	<179716596537.3136.4026353927045629898@kernel.org>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Sun, 13 Dec 2026 12:46:05 +0000
netdev-bot+sashiko@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
>=20
> Critical: 0 =C2=B7 High: 0 (1) =C2=B7 Medium: 1 =C2=B7 Low: 0 (1)
>=20
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
>=20
> - [Medium] This patch does not finish making software CBS correct on
>   ILP32.
>=20
> Pre-existing issues:
> - [High] cbs_change() in net/sched/sch_cbs.c (lines 406-409) stores the
>   user-supplied idleslope, sendslope, locredit and hicredit from=E2=80=A6
> - [Low] After this patch alone, cbs_change() writes the s64 fields
>   q->idleslope and q->sendslope with WRITE_ONCE() under RTNL only.
>=20
> --
>=20
> net/sched: cbs: use signed 64-bit math for BYTES_PER_KBIT conversions
>=20
> This patch casts speed in cbs_set_port_rate(), and qopt->idleslope and
> qopt->sendslope in cbs_change(), to s64. That makes the BYTES_PER_KBIT
> multiplications use signed 64-bit arithmetic on ILP32. Before this, on
> 32-bit kernels negative sendslope values turned positive and large
> idleslope and port_rate values overflowed.
>=20
> > diff --git a/net/sched/sch_cbs.c b/net/sched/sch_cbs.c
> > index 1c93469c56e3d..9ef31ecdaa058 100644
> > --- a/net/sched/sch_cbs.c
> > +++ b/net/sched/sch_cbs.c
> > @@ -335,7 +335,7 @@ static void cbs_set_port_rate(struct net_device *de=
v, struct cbs_sched_data *q)
> >  		speed =3D ecmd.base.speed;
> > =20
> >  skip:
> > -	port_rate =3D speed * 1000 * BYTES_PER_KBIT;
> > +	port_rate =3D (s64)speed * 1000 * BYTES_PER_KBIT; =20
>=20
> [Severity: Medium]
> The commit message says the 32-bit math breaks software CBS on ILP32. It
> also says the fix was verified on i386. Is the software path fully fixed,
> though?
>=20
> cbs_dequeue_soft() still computes the transmit time estimate with a narrow
> multiply:
>=20
> net/sched/sch_cbs.c:cbs_dequeue_soft() {
>     ...
> 	int len;
>     ...
> 	else
> 		q->last =3D now + div64_s64(len * NSEC_PER_SEC,
> 					  atomic64_read(&q->port_rate));
>     ...
> }
>=20
> len is an int and NSEC_PER_SEC is 1000000000L. On ILP32 this is a 32-bit
> signed multiply, and it wraps for len >=3D 3 before div64_s64() sees it.

NSEC_PER_SEC probably ought to be 64bit (aka LL).
Pretty much every use is going to involve a 64bit value.

David

>=20
> At 1 Gb/s with len =3D 1500, the product wraps to 1,056,413,696. That puts
> q->last about 8 ns after now instead of 12,000 ns. For small packets such
> as len =3D 64, the product goes negative and q->last lands before now.
>=20
> q->last is used for the "previous packet is still being sent" check. It is
> also where idle credit accrual starts (now - q->last). So idleslope credi=
ts
> would accrue during transmission, and the class would get more bandwidth
> than configured.
>=20
> Is (s64)len * NSEC_PER_SEC needed here too, to match the casts in this
> patch? The follow-up patch "net/sched: cbs: use atomic64_t for idleslope
> and sendslope" does not touch this line.
>=20
> [ ... ]
>=20
> > @@ -405,8 +405,8 @@ static int cbs_change(struct Qdisc *sch, struct nla=
ttr *opt,
> >  	/* Everything went OK, save the parameters used. */
> >  	WRITE_ONCE(q->hicredit, qopt->hicredit);
> >  	WRITE_ONCE(q->locredit, qopt->locredit);
> > -	WRITE_ONCE(q->idleslope, qopt->idleslope * BYTES_PER_KBIT);
> > -	WRITE_ONCE(q->sendslope, qopt->sendslope * BYTES_PER_KBIT);
> > +	WRITE_ONCE(q->idleslope, (s64)qopt->idleslope * BYTES_PER_KBIT);
> > +	WRITE_ONCE(q->sendslope, (s64)qopt->sendslope * BYTES_PER_KBIT); =20
>=20
> [Severity: High]
> This is a pre-existing issue, but cbs_change() stores the user-supplied
> idleslope, sendslope, hicredit and locredit from TCA_CBS_PARMS without any
> sign or range check. cbs_policy only checks the attribute length.
>=20
> Take idleslope =3D=3D 0 with a negative sendslope and a negative locredit=
. The
> first dequeue makes q->credits negative. On the next dequeue,
> delay_from_credits() returns S64_MAX:
>=20
> net/sched/sch_cbs.c:delay_from_credits() {
> 	if (unlikely(slope =3D=3D 0))
> 		return S64_MAX;
>     ...
> }
>=20
> cbs_dequeue_soft() then does:
>=20
> 	qdisc_watchdog_schedule_ns(&q->watchdog, now + delay);
>=20
> now + S64_MAX wraps negative. qdisc_watchdog_schedule_range_ns() arms an
> absolute hrtimer with that expiry and does not check whether it is in the
> past. The timer then fires immediately and the cycle repeats:
>=20
> qdisc_watchdog()
>   __netif_schedule()
> ...
> net_tx_action()
>   qdisc_run()
>     ...
>       cbs_dequeue_soft()
>         qdisc_watchdog_schedule_ns(&q->watchdog, now + delay) /* past */
>=20
> Can this loop forever and pin a CPU? A negative idleslope seems to behave
> the same way. In that case delay_from_credits() returns a negative delay
> and q->credits keeps falling with no lower bound.
>=20
> Changing the qdisc only needs CAP_NET_ADMIN in the device's netns, which
> an unprivileged user can get through user namespaces. This has been
> reachable on 64-bit since CBS was added. This patch restores signed math
> on ILP32, so it becomes reachable there again.
>=20
> Would it make sense to reject idleslope <=3D 0 and sendslope >=3D 0 in
> cbs_change(), and to bound hicredit and locredit, using
> NL_SET_ERR_MSG_ATTR()? Saturating now + delay is another option.
>=20
> [Severity: Low]
> This isn't a bug introduced by this patch, but q->idleslope and
> q->sendslope are s64 fields written here with WRITE_ONCE() under RTNL
> only. qdisc_change() calls ops->change without the qdisc lock, and
> cbs_dequeue_soft() reads the fields with plain loads:
>=20
> 	credits =3D timediff_to_credits(now - q->last, q->idleslope);
>=20
> On 32-bit, WRITE_ONCE() on an s64 is two 32-bit stores. With this patch
> the upper word is non-zero for a negative sendslope or a large idleslope.
> Could a concurrent dequeue see a torn slope value?
>=20
> The next patch in the series, "net/sched: cbs: use atomic64_t for
> idleslope and sendslope", appears to fix this. It converts both fields to
> atomic64_t and uses atomic64_set() and atomic64_read() for every access.
> hicredit, locredit and the slopes are still updated together without a
> lock, but that is minor.
>=20

