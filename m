Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797050521;
	b=ZlRc5Qi0AIWIV6xMt9wz0NCY+IkY5Zf/YO1B8w4DF6SdlJ29lrYMP3Mb5JwLZgREpkbU
	 l1o2xgC0vC6DDcSjPz7az0Gh78BrV6pzNWErSIk0JW9tGEhG2aF5B9D3HOiOLH8Zn9ZDs
	 401yqY1RAZbInJ3eQzKLIPwE/5Kz8ne0bf2/3PZW+lDqPgFowALFkixmC2ng6RleJ0uOH
	 au4cHQvPCBxo/KyCrrtvyfpyZAMjLO13FYCv9VT5zq9NfYIuvrQYppoFmgntLGpr/eHe1
	 1Xp7+3EYNxIXaoc5U9tgCjjfJ3hy9NylPkLoAzdImYb1mGdJX1haKx47bPFm6jewnkg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797050521;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=c3Vte8CHlwABAUjjkElhMavuzsnl9ucjl5fETekEusI=;
	b=1o0sIU08J92pbvpBXrnxP/QgXfHVbkZ3YKnkoqDZRVmxL83OtEPs7fqFYuVbq0PNACkh
	 f154SN0moGHXHQac6DZ7rnjXPiO6+hJHF06HGfRh3/rr3yjpfA3psvvq8QrKs0qwVBUtR
	 2RO5pwqxeWgQgo61OtypKQzaUE8QvHZzn8O6ls0BqSvpZiD3+tYZJLTM3j3vhgNPw95QB
	 eQSgXtshtzTv2HEgcBk/bCw14tyo0zJqDT2P2EXhHZHpYxm9r/YfV5ssf3Nswb91FzM9f
	 Y1HmPwO5UymiDlW/RiO1eCAqunHhGsuVej2fklAAtNGQT5aUbLg+5JxDjUYJL7tfL9g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=X1lrKGS5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B38A3606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 04:42:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B38A3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=X1lrKGS5
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bc2f602ac1so6883985e9.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 20:42:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797050519; cv=none;
        d=google.com; s=arc-20260327;
        b=e0Ph55gTqT+cDuICRH6hEw4EIP76od4Fbl2ctthEsVcrD+5U+fhVYco+u5L5dOq/ty
         ax2GrLUV4qwG767iXGbQtLCIOxnWfAyWV2y1ynuZi0HUgpon339YG3gzEy/bjRT0YsPD
         OBQCPdeD9eBMI6jcKUGjwoGIa0FVNXhAj5ksP6GSJQdfLRIxeDi16K4LVmfkQ3NIbBS9
         Xf31tuKTNM6CI6YTX3+G5ElPuxHE110XkzY1BJlNdRUmgFupj15RPbKnnLGQLeg42FpX
         fS8EAYj6oKBdNtLHEA5kON45Sa1OErA8mSq7t9KSOnHAovJUYaQ5/6lwJ7BQwYp6Dl+y
         ppAg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=c3Vte8CHlwABAUjjkElhMavuzsnl9ucjl5fETekEusI=;
        fh=tg2BndR8vFtrjcs3CoWLfWg4Ox9ZmUT4iMoYm9BPvkA=;
        b=IVlQ6eLnJhda3C3zkIFiKKFwxUAX7PmykAbOtjy/GPcXmqmofAjVi0xqYsZy2TrJ7X
         n6z4sc5bX1J8xD1ofiX4Xc4aDOot5tZijdqiJsaRnQ9J0+wEDt8Am3mscft1ObB+Rkj+
         A6Dk75fnmApZ8uSnkPVmodkn1QumVJHIRfG6iSbDlRVKsaiRqIAQYEme1s3AdWUt3vcb
         r67qHrF1ch1Ji3EMJ5YKy/aMF3SQoBMByv22EB3WUlAw6LhluS0Z0idnewMBYd8CBlzT
         7cz93h3ucPKWwCD1JUYiahvW2E4kco7fAV5OUbUoyk1jsrPUbKd8NxlXAdY5uAPLV73S
         QmaQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797050519; x=1797655319; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=c3Vte8CHlwABAUjjkElhMavuzsnl9ucjl5fETekEusI=;
        b=X1lrKGS5PSHfiaGO04vtq5Skutostj/8LXqAaqfBArCWGsndAIAMkFRT5mBos+LPlH
         j+8xtxVXaP6CwYInARCr8vbiVFWoVypnOqK2TXa/VXXBcmWwAs2i1yGkpClHYnkpeGHz
         BsLEgSguIW22HBHMPvZ3UckynL52SObOVCXpq78Vz8vzjSeVmnH1wDJtXPQ85CDYpbVg
         vGqmWdvS10213gNCP4jLMYsnOoj6zdHvFWgZEyPVm3hHpjzwOm4n1GUZkrHvV9ofDeCp
         dEPYC/tQYx2fJrz8pCF1N3PbHd8/ndDYt4g9Vdyv9qi8PSVklLXfxRtYzFpx7Lhgzk7+
         vZkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797050519; x=1797655319;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c3Vte8CHlwABAUjjkElhMavuzsnl9ucjl5fETekEusI=;
        b=GOfyDJixWJQbz0bV94r1geo9EuwjpSoNla2Bfsv8GuYjuh15l371D9cwuldpY6SuoW
         UX6H6f2nzPYtiRw1THq0/JkKKVEBbY8HrDYQ2cX/zs9zIZEgkyDlCWfaKfdnn+k7LpzV
         +86UmGj82S8Qs5RMIXT/OZRLP4xNbvZfXBxGH5jGn4pjy+NbvNgZX1oB4M+zX3Em0QZW
         uhnJF7I4Ao3nXgpFtfxRjEUnwaqkn2XXes4MWAXbM/94A4yt+nYKeT27JTXQFFV2NiDZ
         GAaxFt4ypFGgogaiPrGLAorxmEWGvmaehuZgzy7d38l/KWELy7MOGl4XRVyskTfpfWQT
         RFbw==
X-Gm-Message-State: APuU4Z8mxKadtiEqzgqQ8G3dh8oUf2lNhcR+p79vH9WYN+QQrKpRbhUB
	F/SSW1ExHJX9Ee3MS4cor+RLE8oLst+is1o0vpuI/vjLxia+t/y86EnP9UYXtMSus6mA9GbyGhN
	1rKAUDSPAhfxK9ukw4yB2gLf1YSWCN4GTI4uN9fY=
X-Gm-Gg: AZFdTZdQBhpdFHZpyBD8WkLRuvyX5bnnfpTKEX3FFCLLbPU+tvMDBC158GsnKKP5DXA
	dnaL3tcjTQNqWmtfrIJlPwhOzQ0ZBZnnqOIUJQiRzviUzSOGlnLMJPpcPya/AS9+8U9TqSsyWVS
	HP2VISY7SjRy1m34juE5/WMROuU3pAInZ/FmeRUEd5KXZ0O5cv6AtkFDrNGFrXZJuCzX+KnPY+Q
	6Pt0I1x+uSt2493X4eHaa0DHtnpw+xm83+xHnSCi/SOoVShC8mDEOho5dgKGwsGJ6hh/QPqmRe7
	lzUdkOtaUxkK7Vt/XCOvcAE8XcKLwUiWmUuzCLPv2NWV4gN5ANVI3pdo6SZccZ6oYkviSrQ20EZ
	Gfh6FWQrJW9ox+QjstD6O4XJngsVNUrbPxAy+iy59w2Xrr+bQ80xPv7gM/NJJlIodpmpIFCXKWq
	289urNYqxfDGNkcqfQ6UCvYRLZdV6WMb5z0Yg3er6TEe3NOAPlbfvfmRYOl1p4Zfwqo3mEykFZL
	+CYSAmFU5eMz3OFtbhscwazykWnrausq8QioSA/2JZWGGJQq16a1xaaaR5aBu5U7yV5Z50vQyWK
	qqjC4jMHUrregkN5ndw=
X-Received: by 2002:a05:600c:3e0d:b0:4a1:992f:d0e7 with SMTP id
 5b1f17b1804b1-4bc27a06d60mr108894325e9.16.1797050518871; Fri, 11 Dec 2026
 20:41:58 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202035248.1210026-1-jstultz@google.com> <20261202035248.1210026-15-jstultz@google.com>
 <20261211163400.GF2668804@noisy.programming.kicks-ass.net>
In-Reply-To: <20261211163400.GF2668804@noisy.programming.kicks-ass.net>
From: John Stultz <jstultz@google.com>
Date: Fri, 11 Dec 2026 20:41:46 -0800
X-Gm-Features: Aa3M54oD4GXpTYWBYNAQp-x8T44JPSV6kpdRY-y3DXmiLoRFuedvPMberW6ajHw
Message-ID: <CANDhNCqXDD3XeQdBX+rH5B7vMiBL4VOiwwpdg4SWBcwy1YV6Qg@mail.gmail.com>
Subject: Re: [PATCH v34 14/14] sched/proxy: Add deactivated (sleeping) owner
 handling to find_proxy_task()
To: Peter Zijlstra <peterz@infradead.org>
Cc: LKML <linux-kernel@vger.kernel.org>, Juri Lelli <juri.lelli@redhat.com>, 
	Valentin Schneider <valentin.schneider@arm.com>, Ingo Molnar <mingo@redhat.com>, 
	K Prateek Nayak <kprateek.nayak@amd.com>, Thomas Gleixner <tglx@linutronix.de>, 
	Vincent Guittot <vincent.guittot@linaro.org>, Valentin Schneider <vschneid@redhat.com>, 
	Suleiman Souhlal <suleiman@google.com>, Andrea Righi <arighi@nvidia.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Metin Kaya <Metin.Kaya@arm.com>, 
	Dietmar Eggemann <dietmar.eggemann@arm.com>, Steven Rostedt <rostedt@goodmis.org>, 
	Zimuzo Ezeozue <zezeozue@google.com>, Waiman Long <longman@redhat.com>, 
	Boqun Feng <boqun.feng@gmail.com>, "Paul E. McKenney" <paulmck@kernel.org>, 
	Joel Fernandes <joelagnelf@nvidia.com>, Qais Yousef <qyousef@layalina.io>, 
	Xuewen Yan <xuewen.yan94@gmail.com>, kuyo chang <kuyo.chang@mediatek.com>, 
	hupu <hupu.gm@gmail.com>, Zhan Xusheng <zhanxusheng@xiaomi.com>, 
	"zhidao su (Xiaomi)" <soolaugust@gmail.com>, Hui Su <sh_def@163.com>, 
	"Shubhang Kaushik (Ampere)" <sh@gentwo.org>, kernel-team@android.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 8:34=E2=80=AFAM Peter Zijlstra <peterz@infradead.or=
g> wrote:
> +static void activate_blocked_waiters(struct rq *rq, struct task_struct *=
owner, int wake_flags)
> +{
> +       int en_flags =3D ENQUEUE_WAKEUP | ENQUEUE_NOCLOCK;
> +       struct task_struct *p;
> +       LIST_HEAD(stack);
> +
> +       if (!sched_proxy_exec())
> +               return;
> +
> +       lockdep_assert_rq_held(rq);
> +       lockdep_assert_held(&owner->blocked_lock);
> +
> +       if (list_empty(&owner->blocked_head))
> +               return;
> +
> +       list_splice_tail_init(&owner->blocked_head, &stack);
> +
> +       /*
> +        * Now that owner is on_rq and we've 'stolen' all the waiters, dr=
op
> +        * owner->blocked_lock to recursively wake the whole block graph.
> +        *
> +        * Notably we hold rq->lock over this entire ordeal such that the=
re is
> +        * no concurrent scheduling to see half states and push tasks bac=
k on
> +        * the sleep list.
> +        *
> +        * Furthermore, since the primary @owner; the root of the block t=
ree;
> +        * is now @owner->on_rq, no further sleepers will be enqueued. As
> +        * such, it is safe to drop @owner->blocked_lock.
> +        */
> +       guard(inv_raw_spinlock)(&owner->blocked_lock);
> +
> +       owner =3D NULL;
> +       while ((p =3D list_first_entry_or_null(&stack, struct task_struct=
, blocked_node))) {
> +
> +               if (owner !=3D p->sleeping_owner) {
> +                       if (owner)
> +                               raw_spin_unlock(&owner->blocked_lock);
> +                       owner =3D p->sleeping_owner;
> +                       raw_spin_lock(&owner->blocked_lock);
> +               }
> +
> +               list_splice_tail_init(&p->blocked_head, &stack);
> +               activate_blocked_waiter(rq, p, en_flags);


So, initially I was thinking we need to swap the two above lines, as
otherwise after we clear the blocked_head, a proxy_enqueue_on_owner()
might sneak in on another cpu.
Swapping them better mimics the activaction on the root owner that
happens before we call into activate_blocked_waiters() and the comment
about the being owner->on_rq protecting against sleepers being
enqueued.

Additionally the odd owner->blocked_lock usage here make me a bit
suspicious, since I suspect we should be holding p->blocked_lock when
we call activate_blocked_waiter() on p.

But even then I'm still seeing trouble. It looks like part of the
issue is in the case where we enqueue onto sleeping owners who are
sched_delayed, so the on_rq semantics you need for the lockless ttwu
might get caught up there (as we may well be on_rq prior to the ttwu
call).

Haven't managed to fully chase it down, but I do suspect the lack of
the pi_lock is making this more complex.

I'll continue looking more into it next week as well.

I'm also building up a patch series of just fixes around the upstream
proxy logic that have been found recently. I may send those to you on
top of your sched/proxy branch, minus this sleeping owner enqueuing
patch.
Though, I know Linus wants the for-7.5 trees finished before the
holidays, so if its better for me to send those fixes after the new
year, let me know. I don't want to overload you.

thanks
-john
