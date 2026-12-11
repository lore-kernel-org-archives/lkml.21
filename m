Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.189.121.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797016788;
	b=lieJEphKpQgrXv4PeDK2vaLe56HlflsP3GhFaGR7tIoBL33r6jdEUTbXGDkOgUoZB141
	 +W9ipjxOOS3l1Nkwpa4IsOjk+ma0yDSbxbjxSMyEf9HKuB1bcrd9NTxNHXom8rGqlbeVS
	 D3TjHi7BJKlNFxMxpTcIxr9Fn4Jc3B6+NVS7dAdmqShS6WMiKB/Ego4hYqzTljs+M7tv3
	 eWK0HcLKG7OuIWHxqcBkiS5A4wJEl5iDWMF0t1+Wb8+TMLBM0jfH12NTW/JEmkPfDqmrX
	 izCdLkmXEypRQWOYJgF9IBTePBEu2LfGk4/tjqehDT3AywoCRLX+l6ydnLr5+bzktZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797016788;
	h=DMARC-Filter:Message-ID:DKIM-Signature:Subject:From:To:Date:
	 In-Reply-To:References:Content-Type:MIME-Version;
	bh=3GPUrLcJGRp2RGYPczNmY510pl7yGwsIPeo8A/0IWUQ=;
	b=J4OZSh+v4E4oYeQqk6w8YfR+1S7boFHHISgTM36aHRigQmiYaUhU402FBbyCmQArysFR
	 TvKdiyihmWOgjQ2Bab0DTpvu4TGiQ/RxNV5U/97/SjLHOR5Fc4xYHfIPgMv7J/8S5Uv+s
	 YYvo3/JU8wsQOHEzDbnKmTKPA9blDKhg2IFFn8rH0XBq+Ke8MOwIKAJzss+ZCy1f6bKWT
	 Kc36Y6lsCGV5zKEDt7L8iZx4o4HYS3J0NcGry+EwwgTDdxPiumwNzgYxkdPh60FNNwdTW
	 yzx7gpgAOprqryz5emD1ifsmJTjAJ0oQUxrzypeZq3GrlZtbcCqR+ult93w8hsIRbvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=itx.no;
	spf=pass smtp.mailfrom=itx.no;
	dkim=pass header.d=itx.no header.i=@itx.no header.a=rsa-sha256 header.s=mx.itx.no header.b=lieqYEXk;
	arc=none smtp.remote-ip=91.189.121.228
Received: from mx.itxnorge.no (itx-kvm-14.itxnorge.no [91.189.121.228])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DB59606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 19:19:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DB59606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=itx.no
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=itx.no
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=itx.no header.i=@itx.no header.a=rsa-sha256 header.s=mx.itx.no header.b=lieqYEXk
Message-ID: <d373aedf05fecd2148a1d0905509b0b51bdf402c.camel@itx.no>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=itx.no; s=mx.itx.no;
	t=1797016779;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=3GPUrLcJGRp2RGYPczNmY510pl7yGwsIPeo8A/0IWUQ=;
	b=lieqYEXkCPPu5ipyK//rt54L5k+ICT8srWzsdMo2/LMB2g8RvgNEO6Qli6YMJIWp4jMhtn
	BCs5jqmkYRGoI4O5xQHjoFO8Ne3OQb2rW/u6JywnK51i/hwGK93HvZ//ngPIM+xlOndOGg
	yAcdUUvOIWu5WVjA5IiKI1KyTZhLq4I=
Subject: Re: [RFC PATCH 1/2] sched/cputime: Account the whole tick to the
 task it hits
From: Stian Halseth <stian@itx.no>
To: Keisuke Nishimura <keisuke.nishimura@inria.fr>, Ingo Molnar
 <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, Juri Lelli
 <juri.lelli@redhat.com>, Vincent Guittot <vincent.guittot@linaro.org>, 
 Dietmar Eggemann <dietmar.eggemann@arm.com>, Steven Rostedt
 <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>,  Mel Gorman
 <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, K Prateek
 Nayak <kprateek.nayak@amd.com>, Anna-Maria Behnsen
 <anna-maria@linutronix.de>,  Frederic Weisbecker <frederic@kernel.org>,
 Thomas Gleixner <tglx@kernel.org>, Shrikanth Hegde <sshegde@linux.ibm.com>,
 Alexander Gordeev <agordeev@linux.ibm.com>, Heiko Carstens
 <hca@linux.ibm.com>, linux-kernel@vger.kernel.org
Date: Fri, 11 Dec 2026 20:19:37 +0100
In-Reply-To: <a37a6e6bbffa4b57725296d12c47967d423de5d9.1797003454.git.keisuke.nishimura@inria.fr>
References: 
	<a37a6e6bbffa4b57725296d12c47967d423de5d9.1797003454.git.keisuke.nishimura@inria.fr>
Content-Type: multipart/signed; micalg="pgp-sha512";
	protocol="application/pgp-signature"; boundary="=-KXnLkhdj3NNdZFUoBcpe"
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0


--=-KXnLkhdj3NNdZFUoBcpe
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable

Hi Keisuke,

On Fri, 2026-12-11 at 16:44 +0100, Keisuke Nishimura wrote:
> On CPUs using tick-based CPU time accounting, the tick accounts its
> whole period to the task it hits. Since commit 96a494c9cfd8
> ("sched/cputime: Don't account idle time twice after dyntick-idle"),
> the first tick after dyntick-idle leaves out the part of its period
> that the precise idle accounting during dyntick-idle has already
> accounted. This is needed for the CPU time in /proc/stat, but the task
> loses that part as well.

You're right, I missed that. I only looked at /proc/stat.=A0
Thanks for finding it.

I tested this patch alone, on 7.3.8. It applies with an offset.

- SPARC T4-1, sparc64, HZ=3D100, NO_HZ_IDLE, tick accounting.
- x86 KVM guest, HZ=3D250, with and without IRQ_TIME_ACCOUNTING, with
  paravirt steal time and with lockdep.

The test pins a task that runs short bursts with random sleeps in
between. It compares the process CPUCLOCK_PROF clock with
CLOCK_PROCESS_CPUTIME_ID. On the T4, 30 seconds per run, two runs:

  burst     7.3.8    patched
  0.5 ms     0.94       1.00
  2 ms       0.90       1.00
  5 ms       0.66       1.01
  9 ms       0.53       1.01
  15 ms      0.67       1.00
  25 ms      0.80       0.99

ITIMER_PROF gives the same ratios. In the guest, for 0.5 to 5 ms
bursts, so does BSD accounting, and the ratio goes from 0.60-0.81 to
0.96-1.02.

The idle time is not counted twice again. The sum of all fields in
/proc/stat stays within 0.1% of wall time on the T4 in every run, also
in the two tests I used for 96a494c9cfd8. No warnings.

Some comments on the code below.

>  static void irqtime_account_process_tick(struct task_struct *p, int user=
_tick,
>  					 u64 cputime)
>  {
> -	u64 other;

The comment above this function still describes the steps that move
out of it here.

> +static void account_task_tick_overlap(struct task_struct *p, int user_ti=
ck, u64 overlap)
[...]
> +	} else if (is_idle_task(p)) {
> +		return;

The rest of the tick uses p =3D=3D this_rq()->idle, here and in
irqtime_account_process_tick(). is_idle_task() is also true for a
kthread in play_idle_precise(). Can this use the same test?

> +	} else if ((p->flags & PF_VCPU) && irq_count() =3D=3D HARDIRQ_OFFSET) {

This matches account_system_time(). irqtime_account_process_tick()
only tests PF_VCPU. With irqtime, a tick in softirq on a vCPU task
then puts the overlap in stime and the rest in utime and gtime.

Both points come from repeating the task half of account_user_time(),
account_guest_time() and account_system_index_time() in this function.

I tried it the other way around: account the whole tick as before, and
leave the overlap out where kernel_cpustat is updated, in
task_group_account_field() and account_idle_time(). The tick sets a
per-CPU value before and clears it after. It gives the same numbers in
the tests above. It is not smaller, and the per-CPU value is hidden
state, so I am not sure it is better. I can send it if you or the
maintainers want to compare.

> +     other =3D account_other_time(ULONG_MAX);
> +     if (other >=3D TICK_NSEC)
>               return;

Without irqtime this was steal_account_process_time(). Now it also
takes what is left in irqtime->tick_delta after irqtime got disabled
at runtime. That happens once and I think it is fine. It may be worth
a line in the changelog.

Tested-by: Stian Halseth <stian@itx.no> # sparc64, x86 KVM guest

I have not tested 2/2.

/Stian



--=-KXnLkhdj3NNdZFUoBcpe
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTK1ph9OaYoND1R57zoeAEuJe36VgUCaxxMygAKCRDoeAEuJe36
VrIVAP9wkB/rsRtXNaXGhv7Vm1XaimunOyppqGbPY7y0P8RQ2wD9GpqSuT5M2lWw
1sIe10KYVC+m8REnGVGZQD1RJ3Hbngc=
=34Na
-----END PGP SIGNATURE-----

--=-KXnLkhdj3NNdZFUoBcpe--
