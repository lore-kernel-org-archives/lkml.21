Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796246045;
	b=47luLxFYP08Ry8y2TQ3Js9s3wbCofFVUoeqN4pZxTT0RKi2kIzpKSPIFvMhBTmrpzBIJ
	 af91Mz1Pb7c4LzFOk16D2pwGDhV/DN+ckz0APh1v1bcsNXiTR2faFK/zO/HhkcauHCeno
	 eYUXn1n8a9ulgongO8QoqUWeX+DpV2hvfttfYyruBC/mQAxhkyuh1V5omQvlhJBZdY815
	 w7ChQNjx2I9XIwiQItoKiu6ZI6hLmkes3ImqJG89yDX7zgQLh+8lmp4fpstawixQmf1Gl
	 0YRfyj5uc5QxlRf0/uj5mX6t/QcZ4rlnv7eJ57AgmuKTvs2YuxI9TT3GWKbqKlog8bA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796246045;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=CoWp6rU5ijMhFGxgE4oPGHZTxU56DRhISaVgcyoXhxY=;
	b=uklgLoTgBq7mzX55HPEa5sn4LqFpifE/xqeT1+aqhAFv6m/TTcJL5XzWa4OOTtdaeirp
	 jR7JL2mA9C7yfeMZCYxL6T/EAmlFF2uhFTtEi+3XVcw9n6Mw/kTfh/vzxv9SigrZpRS84
	 jf7ZjYeDZoL7CBHfqoKf8YVQWx+Uyx0+kVDav7IWLvNzLFetAfdSn3X4wTykRyLHir2HW
	 I9Vjopp6uXbz2ZR5dyBrWUfS2JbO4ntmMaoj3ZFayaxz2IqR3E0U5EVuaMpqhVm4xFd3e
	 jp4fy8hJq6/tkjlP486oSV8a1aPxEpvT7/UYm1Sp9yawGaPs8NJPtrebM5R6oFcPZeg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aZkAeuiC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A8C6606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 21:14:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A8C6606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aZkAeuiC
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so108988595e9.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 13:14:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796246044; cv=none;
        d=google.com; s=arc-20260327;
        b=TIiK/uaiYOu88dH74E5zYtPXJqaSkVaNYTDNv/HRtv/J2qOoEHR7Y8E+uyTomGedku
         97Ji0TOVsi5z2MxBfaqwgPEO8Lm90XiZYATn8gslGIvvBG+TT/0mhTtPdmf8JQOPQRHc
         0Ki0ETi4n9Ev2ZlD3isIKhe1POUdeOE2FLR6mFl9NXA5AJtUpiooYIblGk+v3al7mkTM
         2fhlLV/AjBcz6DZxI5q28PQnPzkFBBfA0BQIVEiVX9yOCJsR0XggYDdQfvAuY/yb1vH0
         T3cCOuHS3i8PnJoYiT2fmQhWnz8odFP1lGyzarkusSG4vBbUM1VZD2zdn12Y0l572LmG
         TXlg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=CoWp6rU5ijMhFGxgE4oPGHZTxU56DRhISaVgcyoXhxY=;
        fh=SeDfSWsDNLg5Aeonj80f2Psrv/StKMvkTfF/EO0lmNY=;
        b=CiD4LCChNsUWDXa1AWuv2Oh510sxUeDs8fT6pOzxG+zxJZ+TyspAK0gSPBL0TWd7P8
         M9/q1ur1XBja8ceu9rFbyVZuJCAdwjKuGdp3yMnq1V0ZISvT53sbQ8aNIEwqlavGFSZE
         MRbqSU5r880MTRq1BsexgyTyy+90lK4qXxFYFOXDCUqmQH8juNcE9Ep6I/mluVgT3eap
         xt9nPRO8GgL4V/ujJxLFlnmT0Vv1edSEpFi1kgcZbIKPoz07GHqNa6F8+lvToWQzr+CK
         cKa/LYn0gAocifKhtRXvgMRo9cnDgpQx87g44M1shGI61uSpvht7fqrBGcqs/qr5nP47
         5+sg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796246044; x=1796850844; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CoWp6rU5ijMhFGxgE4oPGHZTxU56DRhISaVgcyoXhxY=;
        b=aZkAeuiCXq2Vy3I7xetsJH8bj7Lv0MAZtkb/6fkrtOkzTeBSzCNn/VOEbLrLf3HF7u
         +dYIlGhlcqXjAQWk5rpaemuThgZ/6Eiy+di8kHj4pmhYl449P2LBuoIiiNL1Yw0zUcM0
         Y5b4ddPknpywS0phpUviWAVoa4wx3D1aUPEiTwtgBypkghuv84AARLniv4oup7ttslbk
         EKukcK7I9TjVdmgGpIvvLTnD+7cCdM9cZnoSwyFAoNBc0lte0dv0wTcFW8H/haF3KNkt
         g3ZYANvnOcF0cREm0H3OLSI4eZRGlDs9vIbYJTsUxhrPNoyshmPUBVCPk0BPvh0criDb
         FRMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796246044; x=1796850844;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CoWp6rU5ijMhFGxgE4oPGHZTxU56DRhISaVgcyoXhxY=;
        b=bC5FtpLudHdrsavQ4fMguO/PveqP7a7OJgVvFNwi4adr0mJitszGlOiv6yk7C2/BFM
         MhWjlo2HP0tF1dcZXw61fZ6uGrdJgXB6AbZwFqorHLc2QnM5nlpD2kpIWIwXZLujyntA
         ChLcjXS1FcJ9FUUPtxKiPGRtAjzH1Q9fVPwn1zjIragn1OQRUmt/WoKsRP5SPcd9JrAa
         Z4M8LVnx855BofXowkxNSDhXsyMydpLdyTCchmloh5t+KaLNU5Sg823SCH16wlSEi8JJ
         421j2+egsSV8kHYsUas98N2lsdfupLUIGUondJM9mJBToFq4vYuC6Xu/nwBHbmOjZB8s
         aEaw==
X-Gm-Message-State: APuU4Z80jASotbTTgw05kiUE6hsnXZV2aDun5uQhSWZdUKNYWruEHoVs
	WVlcfIiThku7Zi844Fa1ohlAyhRV8eaYybMASzP3sZEKWedL/wKDXURmShIsFM0Ei6ElzSNe6ZC
	43izxmIgQAIsSw/ByILVTzRWbLDz+OxsRCi+Y7Lh2yCGvR4IgpZLZZ4g=
X-Gm-Gg: AZFdTZcV73e9SeScWyAuN6q7NrGoF8aSZkHpqu3Sq/NHna11HVSIKX6HXA6a0vo6IWb
	vpPa/Sg3vCWCYJTkkOvrGxTGWPizWbQeVNFMYu//OgQpF2iqXI9HsRcwaghi9CklEzIP+c/a88v
	9K0tjqEVCH7UAHZK2lX62h1cs/ZMZYTHd42NGgTx/maG3ERJp9ebT6BL6bURbJ7R5FAE/MWfduM
	8JtFgLxScvRMC5O/oLXnVwfJzrlv0yrUQyadwdpJ5mjy62H3f7g77A1Ne/kuF66tFIWbZu0K/G+
	81odnTt/tnszm9oEbqmLbit89kRGosj++F9b9JMB/PeG/irsYEjDZQELkVqJs8mFtdtqJFxIESR
	hl+tLdQzHXjGSW+fKWSK/BEVi5us0EtPLA7ojJV/pitSjOmjLuhg7nlmAWda0/QCJJd2GAzf56n
	6zf8ROCNz++P3WgEeyDd5ZR6V8EnBgx29CyXLXDXmg5oTbMch8A6gGSkaOD6K5H4t2QbfzbloWu
	3n2JwgQDV37co5yR14o9sZjs+cWLhZO03lEOa3E6rlU2BzAAMErgQ==
X-Received: by 2002:a05:600c:b90:b0:4a7:76fa:87e9 with SMTP id
 5b1f17b1804b1-4bb8892cb02mr802902205e9.21.1796246043365; Wed, 02 Dec 2026
 13:14:03 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202035248.1210026-1-jstultz@google.com> <20261202035248.1210026-9-jstultz@google.com>
 <40553a43-a60a-45c0-bc36-68f6df72d33a@amd.com>
In-Reply-To: <40553a43-a60a-45c0-bc36-68f6df72d33a@amd.com>
From: John Stultz <jstultz@google.com>
Date: Wed, 2 Dec 2026 13:13:51 -0800
X-Gm-Features: Aa3M54rhdBDpAAplyFLxF__xDDcphqtcSEPPahsjCPqZwWR0bfIP58L9r_StF10
Message-ID: <CANDhNCrWGoHwkhqv7nqD-i04mksJzJFscbV1uaKuh-3=tOd5kg@mail.gmail.com>
Subject: Re: [PATCH v34 08/14] sched/proxy: Invoke migrate_task_rq() on proxy-migration
To: K Prateek Nayak <kprateek.nayak@amd.com>
Cc: LKML <linux-kernel@vger.kernel.org>, Yu-Ting Tseng <yutingtseng@google.com>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Thomas Gleixner <tglx@linutronix.de>, Juri Lelli <juri.lelli@redhat.com>, 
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

On Tue, Dec 1, 2026 at 10:39=E2=80=AFPM K Prateek Nayak <kprateek.nayak@amd=
.com> wrote:
>
> Hello John,
>
> On 12/2/2026 9:22 AM, John Stultz wrote:
> > diff --git a/kernel/sched/core.c b/kernel/sched/core.c
> > index 6a9fec7a26f67..863f4e3a2051f 100644
> > --- a/kernel/sched/core.c
> > +++ b/kernel/sched/core.c
> > @@ -3444,6 +3444,16 @@ void relax_compatible_cpus_allowed_ptr(struct ta=
sk_struct *p)
> >
> >  #ifdef CONFIG_SMP
>
> I think it is more cleaner to take set_task_cpu() out of CONFIG_SMP
> block since UP will just do a redundant __set_task_cpu() ...
>
> >
> > +static void __do_migrate_task_rq(struct task_struct *p, unsigned int n=
ew_cpu)
> > +{
> > +     if (task_cpu(p) !=3D new_cpu) {
> > +             if (p->sched_class->migrate_task_rq)
> > +                     p->sched_class->migrate_task_rq(p, new_cpu);
> > +             p->se.nr_migrations++;
> > +             perf_event_task_migrate(p);
> > +     }
> > +}
> > +
> >  void set_task_cpu(struct task_struct *p, unsigned int new_cpu)
> >  {
> >       unsigned int state =3D READ_ONCE(p->__state);
> > @@ -3493,15 +3503,11 @@ void set_task_cpu(struct task_struct *p, unsign=
ed int new_cpu)
> >
> >       trace_sched_migrate_task(p, new_cpu);
> >
> > -     if (task_cpu(p) !=3D new_cpu) {
> > -             if (p->sched_class->migrate_task_rq)
> > -                     p->sched_class->migrate_task_rq(p, new_cpu);
> > -             p->se.nr_migrations++;
> > -             perf_event_task_migrate(p);
> > -     }
> > -
> > +     __do_migrate_task_rq(p, new_cpu);
> >       __set_task_cpu(p, new_cpu);
> >  }
> > +#else /* CONFIG_SMP */
> > +static inline void __do_migrate_task_rq(struct task_struct *p, unsigne=
d int new_cpu) {}
> >  #endif /* CONFIG_SMP */
> >
> >  #ifdef CONFIG_NUMA_BALANCING
> > @@ -6929,6 +6935,7 @@ static inline void proxy_set_task_cpu(struct task=
_struct *p, int cpu)
> >        * was previously runnable.
> >        */
> >       wake_cpu =3D p->wake_cpu;
> > +     __do_migrate_task_rq(p, cpu);
> >       __set_task_cpu(p, cpu);
>
> ... and just convert this to use set_task_cpu().
>
> We get the consistent sched_migrating traces to follow this task
> and if I'm not mistaken, all the checks in set_task_cpu() should
> be safe when called from all the proxy contexts after Andrea's
> fixes the.

Hrm. I guess my worry there was the trace event might not be wanted on
proxy migrations, as existing tooling may not understand it,
especially all the sleeping owner activations potentially bouncing
things around.

Otherwise, I guess it does look doable.  I'll take a stab at it.

thanks
-john
