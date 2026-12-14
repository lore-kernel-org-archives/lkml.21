Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.189.121.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797264440;
	b=DyCsB/Ya/ibeIDnZH+GjpWexpLoiZgyN8bCdIqIIhQTobgFIHqqsWf1fHQuDzXlh7WeR
	 4V/z7glmFoRJsARpaPfe7mHr1hqp3W0YsD+d1KSqOWUEpc/WUGQQ91lgFlxPGF9kfGBd9
	 CNVIKJUohLLhwzJNn8Eo4Xi5yPaMVT//P59KOUkPnaPWAu1qikn6AxAbsdgGLuDiDNOrT
	 wlOJwG/xHVyBudz4xsg3oG8nvJjAF0DmZggj8gOANBmMJb3Kq5vpOozAwY+a2JsibGtll
	 LO5xNmBSE8C2Saar8c6sS6xmRR3eAVcD1pl3N5wEg5/Wxi5b5rKCqcgYM2VGvSHh47g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797264440;
	h=DMARC-Filter:Message-ID:DKIM-Signature:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:MIME-Version;
	bh=YkMT66jODfaxcPzahRSgC4NGRP/Wc05hxhd0qt+UwXg=;
	b=T+rQj2ygboVS0kS90Z8LrFiTAVQpjUXfu7vmYccytNVEIqDLW34h9iaOIq0IfvbaMNS2
	 2ixde2KYcYtKdqr8xwuVxiGFeUhl1j4c2OJu+COXlZPF66Zt0vnGZI5wcwJmoc1EN4pn4
	 mG8lGuUY06oNH1sD+KpMLD5l8EWpAevLeU6ZHs6Qoh4R7t8Tcrwe5D9BN5ig+M6Z1UR6J
	 OThhTSoEEkIdy1Wzl3fxQRthD44j4l+9g5dCnklJ8kjmfH4lJQMyXKe+gQLXIKB4xDdi5
	 e6XlgKL8qj86tJtoe175EAEBEs8Bpp4jX5wuA3fPRsZz83dNHaobtzrOmd3rObOqJHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=itx.no;
	spf=pass smtp.mailfrom=itx.no;
	dkim=pass header.d=itx.no header.i=@itx.no header.a=rsa-sha256 header.s=mx.itx.no header.b=b9EpVK29;
	arc=none smtp.remote-ip=91.189.121.228
Received: from mx.itxnorge.no (itx-kvm-14.itxnorge.no [91.189.121.228])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FE2B606A329
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 16:07:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FE2B606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=itx.no
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=itx.no
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=itx.no header.i=@itx.no header.a=rsa-sha256 header.s=mx.itx.no header.b=b9EpVK29
Message-ID: <d7da7ae209dfbf88b3519756e9a53ef02d8367df.camel@itx.no>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=itx.no; s=mx.itx.no;
	t=1797264431;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=YkMT66jODfaxcPzahRSgC4NGRP/Wc05hxhd0qt+UwXg=;
	b=b9EpVK29MBWGY2osZWH749gtK7WPEcuMpHJFs9fhI5fOe6nr9E1K9ibQzAeYoC2CJgNJLp
	XYtYoULMrvAoCkyrGM28oKPoxCgyE4CohGrhz5R8HOY+JuilyRIxkTmdL+6//VzJNJQO5T
	CIubU8CvLMg+vldQxr7/W1JmKjbdX84=
Subject: Re: [RFC PATCH 1/2] sched/cputime: Account the whole tick to the
 task it hits
From: Stian Halseth <stian@itx.no>
To: Keisuke Nishimura <keisuke.nishimura@inria.fr>, 
	linux-kernel@vger.kernel.org
Cc: Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, 
 Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot
 <vincent.guittot@linaro.org>, Dietmar Eggemann <dietmar.eggemann@arm.com>,
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel
 Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, K
 Prateek Nayak <kprateek.nayak@amd.com>, Anna-Maria Behnsen
 <anna-maria@linutronix.de>, Frederic Weisbecker <frederic@kernel.org>,
 Thomas Gleixner <tglx@kernel.org>, Shrikanth Hegde <sshegde@linux.ibm.com>,
 Alexander Gordeev <agordeev@linux.ibm.com>, Heiko Carstens
 <hca@linux.ibm.com>
Date: Mon, 14 Dec 2026 17:07:09 +0100
In-Reply-To: <8a2a5d9d-c929-46cd-bc0e-5896cb7954f0@inria.fr>
References: 
	<a37a6e6bbffa4b57725296d12c47967d423de5d9.1797003454.git.keisuke.nishimura@inria.fr>
	 <d373aedf05fecd2148a1d0905509b0b51bdf402c.camel@itx.no>
	 <8a2a5d9d-c929-46cd-bc0e-5896cb7954f0@inria.fr>
Content-Type: multipart/signed; micalg="pgp-sha512";
	protocol="application/pgp-signature"; boundary="=-Or0yFeXTAhh11HW8JQuY"
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0


--=-Or0yFeXTAhh11HW8JQuY
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable

Hi Keisuke,

On Mon, 2026-12-14 at 15:07 +0100, Keisuke Nishimura wrote:
>=20
>=20
> Thank you for the testing (even on the sparc machine)!

Yes, that's where I found the problem with the idle time accounting in
the first place ;-)

>=20
> > Some comments on the code below.
>=20
> I am going through your comments now, and I'm also interested in seeing y=
our=20
> alternative implementation.

Here it is, on 7.4-rc7. It is only for comparison. Take from it what
you find useful.

The tick puts the overlap in a per-CPU variable. The account functions
are unchanged for the task. task_group_account_field() and
account_idle_time() leave the overlap out of kernel_cpustat. The
variable is zero outside the tick, so the other callers see no
difference.

Two things differ from your patch. The idle task and a kthread in
play_idle_precise() get the whole tick again, since nothing tests for
them. Steal and IRQ time are subtracted where they were.

I ran the same tests on it in the x86 guest, with IRQ_TIME_ACCOUNTING
and lockdep. The task gets 0.96 to 1.01 of its runtime. I have not
tested it on a KVM host, so the guest time part is untested.

/Stian

---
 kernel/sched/cputime.c | 61 ++++++++++++++++++++++++++++++++++++----------=
----
 1 file changed, 44 insertions(+), 17 deletions(-)

diff --git a/kernel/sched/cputime.c b/kernel/sched/cputime.c
index 17f3cbd5d..b9d68a3bc 100644
--- a/kernel/sched/cputime.c
+++ b/kernel/sched/cputime.c
@@ -103,18 +103,38 @@ static u64 irqtime_tick_accounted(u64 dummy)
=20
 #endif /* !CONFIG_IRQ_TIME_ACCOUNTING */
=20
-static inline void task_group_account_field(struct task_struct *p, int ind=
ex,
-					    u64 tmp)
+/*
+ * Part of the current tick's period that the dyntick-idle accounting has
+ * already accounted. The task still gets the whole tick. Only kernel_cpus=
tat
+ * leaves this part out.
+ */
+static DEFINE_PER_CPU(u64, cpustat_tick_skip);
+
+static inline u64 cpustat_tick_cputime(u64 cputime)
+{
+	u64 skip =3D min(__this_cpu_read(cpustat_tick_skip), cputime);
+
+	__this_cpu_sub(cpustat_tick_skip, skip);
+	return cputime - skip;
+}
+
+/* Returns the time added to kernel_cpustat. */
+static inline u64 task_group_account_field(struct task_struct *p, int inde=
x,
+					   u64 tmp)
 {
+	u64 stat =3D cpustat_tick_cputime(tmp);
+
 	/*
 	 * Since all updates are sure to touch the root cgroup, we
 	 * get ourselves ahead and touch it first. If the root cgroup
 	 * is the only cgroup, then nothing else should be necessary.
 	 *
 	 */
-	__this_cpu_add(kernel_cpustat.cpustat[index], tmp);
+	__this_cpu_add(kernel_cpustat.cpustat[index], stat);
=20
 	cgroup_account_cputime_field(p, index, tmp);
+
+	return stat;
 }
=20
 /*
@@ -147,6 +167,7 @@ void account_user_time(struct task_struct *p, u64 cputi=
me)
 void account_guest_time(struct task_struct *p, u64 cputime)
 {
 	u64 *cpustat =3D kcpustat_this_cpu->cpustat;
+	u64 stat;
=20
 	/* Add guest time to process. */
 	p->utime +=3D cputime;
@@ -155,11 +176,11 @@ void account_guest_time(struct task_struct *p, u64 cp=
utime)
=20
 	/* Add guest time to cpustat. */
 	if (task_nice(p) > 0) {
-		task_group_account_field(p, CPUTIME_NICE, cputime);
-		cpustat[CPUTIME_GUEST_NICE] +=3D cputime;
+		stat =3D task_group_account_field(p, CPUTIME_NICE, cputime);
+		cpustat[CPUTIME_GUEST_NICE] +=3D stat;
 	} else {
-		task_group_account_field(p, CPUTIME_USER, cputime);
-		cpustat[CPUTIME_GUEST] +=3D cputime;
+		stat =3D task_group_account_field(p, CPUTIME_USER, cputime);
+		cpustat[CPUTIME_GUEST] +=3D stat;
 	}
 }
=20
@@ -227,6 +248,7 @@ void account_idle_time(u64 cputime)
 {
 	u64 *cpustat =3D kcpustat_this_cpu->cpustat;
=20
+	cputime =3D cpustat_tick_cputime(cputime);
 	if (cpu_has_iowait(smp_processor_id()))
 		cpustat[CPUTIME_IOWAIT] +=3D cputime;
 	else
@@ -715,17 +737,9 @@ void thread_group_cputime_adjusted(struct task_struct =
*p, u64 *ut, u64 *st)
  * @p: the process that the CPU time gets accounted to
  * @user_tick: indicates if the tick is a user or a system tick
  */
-void account_process_tick(struct task_struct *p, int user_tick)
+static void __account_process_tick(struct task_struct *p, int user_tick)
 {
-	u64 cputime, steal;
-
-	if (vtime_accounting_enabled_this_cpu())
-		return;
-
-	if (kcpustat_idle_dyntick())
-		return;
-
-	cputime =3D TICK_NSEC - kcpustat_tick_overlap();
+	u64 cputime =3D TICK_NSEC, steal;
=20
 	if (irqtime_enabled()) {
 		irqtime_account_process_tick(p, user_tick, cputime);
@@ -747,6 +761,19 @@ void account_process_tick(struct task_struct *p, int u=
ser_tick)
 		account_idle_time(cputime);
 }
=20
+void account_process_tick(struct task_struct *p, int user_tick)
+{
+	if (vtime_accounting_enabled_this_cpu())
+		return;
+
+	if (kcpustat_idle_dyntick())
+		return;
+
+	__this_cpu_write(cpustat_tick_skip, kcpustat_tick_overlap());
+	__account_process_tick(p, user_tick);
+	__this_cpu_write(cpustat_tick_skip, 0);
+}
+
 /*
  * Adjust tick based cputime random precision against scheduler runtime
  * accounting.



--=-Or0yFeXTAhh11HW8JQuY
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTK1ph9OaYoND1R57zoeAEuJe36VgUCayAULQAKCRDoeAEuJe36
VkH4AQCBze1gPqZSgf+QWyybeVfnwc6cpLfqTrl5fgQ/xY4VrgEA9SpSaFKeZzfP
uZjmeY1I1rwuei1ve7yXgXh8H34HfAY=
=NtMG
-----END PGP SIGNATURE-----

--=-Or0yFeXTAhh11HW8JQuY--
