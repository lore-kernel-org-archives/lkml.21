Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797229025;
	b=HdOpH+2tZFk34OVAi95Ca2HXU+Cxuc7QdURdLim3GZDM5ZL9NkpTjMT6j6ryf4gg2OT5
	 hqZS6m3n1JJevuUqaNrt8yI9Dj/Yf0l5vZ5dSgVrg8u98BvfKqYYE++057LHzfI//VGrt
	 ELQ51S/+CZKcqf+phZlDWYdF1rv3NsCQcfuReiOzSXWnnW8R6GyPDqzVcYHWHRxfpvZcK
	 2dikv9B2y2wZkNLRn4nDpmfAj/eKHvibQrZQHxmZ0e356peReenEOu9F/fUOeiMjOq4Ym
	 w6f/iNwD3nEUVlq3ejrtfhiLz8Z6kGp5xTkqbi0m0MUsEj+cbuLB/KmLnwKnH/wg+rQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797229025;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=YftcfzRXl95h3DlO6gmBsZhN/FlLZjYAncDRC5nu6r8=;
	b=YQkW5Dwpp8DRxsj4G90Nl43bbKMwEabA2Cx8PyWlCNZsQvXgCsj3JLu5/U1lYZtKVuM3
	 xbB4+GbR8xP6TWcF6oQ5BztrHca1h2xtps5m69TKynr8xnMbQcodfuGTU6btLu5pT4IN1
	 xVll4KOziL/J2ij90imTQAqcWI+LNsmR0r3DkYzR6XUbIkhrUsMEdYeT0RzmMGM7UCJB5
	 07Drxj4PH5H8OuZ+yGKFo1NQ1OHESTOL49WqTaLKW0sCmcnyyViMT2/uGLZW7pR1fxxt7
	 dr9+DrZfi9aaw9ozQZpvVxFSl38ZoX4F2TiVu71Oh2Aw9vHOLXrZfkmoW1BBuwd4v/Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LMk0a5Sc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0454606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:17:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0454606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LMk0a5Sc
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc39f8eb98so8742385e9.3
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 22:17:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797229023; cv=none;
        d=google.com; s=arc-20260327;
        b=eWm57juvfa8c+xSuMcJU3muR1gPzT1EuAkQeaK7dLMjL4gmeWUZclbIvWhgZxzuPRv
         9Cd62lNdELDGlQKzyIRd+WcEHSjLn3iYbPg/hmC68N9fEpe+8ZaVX3RxkKU8gtulTi+3
         EPXyxLf17T0S3P+5ZyxuJs0wtiwzcV2VXP1dxJjMBttSwqfq/JyBL4lWWnggqCDa1QzT
         68p5N9Yf95rl0bHiO4pWHvMFcQSZ3nCw02ixuHlYBpwKnQwYJ95sqDRacv0qPRNpl1mE
         htViKw7vimzmoeqjUosNX63BkN1GOagNMy470d7C+YXSD3CjD+rJCfpMpj/rYKVwu1Qt
         FlFg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=YftcfzRXl95h3DlO6gmBsZhN/FlLZjYAncDRC5nu6r8=;
        fh=1KsxgAu9mjgXeTx43nPtKraZvSBnQmUg5YH43gkuGwg=;
        b=hv5BrdaabH+brxl51801fSC7r8LW/rGaMpPR2ulhK9UCGkgwjjmjntGJAP5F3JYuCp
         ENxongn8aq1Q+YlqxaWbN2h/5uBHmKHhyBgk+JxpkvCzqnbIf99rjowRE48Ea/p67RpC
         aSNUQUCqvfFDJvmu1vKNVZtO36Pnv9NcSCjIvhzSgoQnHOo87mbSmtlBEf1s5KwDMwyf
         3eLcGmMAg3NRiJfPKAonWZ8wGHXqWPgg+v29PIFkF4QC3qZ1cU8PrIuLzyqpTJQioRvv
         0rzCim0y4AF9sAAg6B0EOj35WN/fvQFlrbiBZ9ZHvY5kCOCJdtlK6BuOQynI9Fi/MHZT
         +xww==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797229023; x=1797833823; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YftcfzRXl95h3DlO6gmBsZhN/FlLZjYAncDRC5nu6r8=;
        b=LMk0a5Sc9wwrdJ1v6uWJyXW0G8Dj04wxnkS81vbiCsiH+QxG/NXEy8KeJJ44FG14Nf
         +rG482aoTxquuoehEeKvWmMDfVgJ8PQesVSDFlyOw5ym1vPxP0c8NXKvRGZjvp/RArwb
         Cdju9X8PWaX6J8QnQki6NFRr3pd2EwxB5KvpeuVMEUB571Y4HoRhjj+BO0RaZe13pbeZ
         bFI7xQ1bET77yitKYg4TtEPcVm2Y41b79fHcC/dY04Xl15//ZmAOrQnUglWvIhgIYIAB
         lPW7/Lxs7xugptUt5/FDfxU6LAjFvqO4IQLbgLmGZbP8Pn2DCr3qKD43AiF0sc2o4q4k
         tBQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797229023; x=1797833823;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YftcfzRXl95h3DlO6gmBsZhN/FlLZjYAncDRC5nu6r8=;
        b=TOnMBx2JVyQYFcD7jIYBly42SkOT5LapeHeAx+hMQu6sQmwMPQV5i1+iJ8TTnAXYBJ
         gsq4/DIHPl4RUmrbm4KeEariB+Zqja4kyr2kc1i2V+yEuR31J6ZTtZZ2JIrtiRtT8KZ7
         y+pacFcCLxkM1QJdcF7gxKrgxsorAgpczaxokhXAaSfa89LJw3I/L/X2lYOpeboY1zwA
         Q9yafhbTHfnp0hy145DB9HRJJSPSIh9FcUqeI4xw5nZeNL936aBl3trVQxPIFmPz5z3n
         Di2yFVZ/h048lfMokt/P4pJOP6MFC15rp+5xgo4CYY2gEnThRsJH5ZOVdN9X+6vNr4gJ
         l3/Q==
X-Forwarded-Encrypted: i=1; AL+hErF/Jdjawl9LzCr6X62Kqg2iAP5k9xBHo4hEA1HIno8qDtJ8MmpgC7GrgFPqAbP9EulerrbcgM1iPO2FDkU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9u8lj79muQKGCNVV1vaTGYgf1Qy4vQrSC0m9XqnrwKiwRTABap
	nj3/gY6I97nULjpqnPRqgMbjz0TEcThQxLUkLQbQE3QtEiaJNidx3opDcsx6BmTYyb74zDw5QT8
	1zaDYjjx6wyG/ATat+1WueMMEbgb/HDo=
X-Gm-Gg: AZFdTZf4GQi2IeviXJcxW0JrLcMSYslGfusV2BbnFMllckGcbeNq1PnGo4gf4tk1yOW
	sbXSIMOPALHgfaSTI+x4b+nVb0u8kwPAIyLR/glDGPVfYtv09iJNchhtmmzGfyYz7IWDCQ8SJHo
	GXMc+lVE1aQNbJ+VQRYB49O77ywlyg5X9BHoEY1XOzgitBnoJ5vEoZgBKKG5ImlMvFTLb94jMui
	fzkAQH+Hfi5Sooo8tlIAEdBvoxBcT4eeDShmdBcshPO7NSXC7osNgmRzU5Owi3VU0Whp/4oFYSt
	I3fwCsxLMtap+3HcOSr/aThK6AbQemQnN6uUxQXlc6oFOvwlScOVBQZTh5JIKkv1Y/ws7yDXpPW
	WQxAzkD83X7sVWb7zeH4fXi33dRkD57zkJbIF/2lmsNRJlimufHLU6OAPh4vGJgAys4lHg6AN8S
	oWT8YIt5D8chiVSZYUP/k7WisfN8WK+UHKIQBm178j0uBkyGyKM+9AhZa0oIHRq8z8CNTw81uE8
	SBHU48E1G2O4GPKb7nxZ+SyzO8sMJz2JzVGk+g=
X-Received: by 2002:a05:600c:310f:b0:4bb:d58e:eaa8 with SMTP id
 5b1f17b1804b1-4bc34cb7b7cmr106644835e9.1.1797229023061; Sun, 13 Dec 2026
 22:17:03 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211135630.1294602-1-kunwu.chan@gmail.com>
 <20261211135630.1294602-4-kunwu.chan@gmail.com> <2faeb458ba11ed1e4434eb2d26bd946b3a81ce51@linux.dev>
 <CAN_Opa8iGu-LY+-u8HC-9ub0YKkCitR=ZTj0qfd-ZAL4UU6-Qw@mail.gmail.com> <9b10384c-21c3-420e-b1de-4f2697188c19@paulmck-laptop>
In-Reply-To: <9b10384c-21c3-420e-b1de-4f2697188c19@paulmck-laptop>
From: KunWu Chan <kunwu.chan@gmail.com>
Date: Mon, 14 Dec 2026 14:16:52 +0800
X-Gm-Features: Aa3M54ohPTzxIKiIn19jWN32gvDg5zcsQ_TJp45gZqGprvdVQXKb0DwIy6Km2Zw
Message-ID: <CAN_Opa9atQrSWXwNgAhehtbFjm8=tHKrTqXK6+HkhLujYmffog@mail.gmail.com>
Subject: Re: [PATCH v2 03/17] srcu: Try idle expedited GPs in the caller
To: paulmck@kernel.org
Cc: Zqiang <qiang.zhang@linux.dev>, dave@stgolabs.net, josh@joshtriplett.org, 
	frederic@kernel.org, neeraj.upadhyay@kernel.org, joelagnelf@nvidia.com, 
	boqun@kernel.org, urezki@gmail.com, rostedt@goodmis.org, 
	mathieu.desnoyers@efficios.com, jiangshanlai@gmail.com, 
	linux-kernel@vger.kernel.org, rcu@vger.kernel.org, dwmw2@infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 11:59=E2=80=AFAM Paul E. McKenney <paulmck@kernel.o=
rg> wrote:
>
> On Mon, Dec 14, 2026 at 10:28:14AM +0800, KunWu Chan wrote:
> > On Sat, Dec 12, 2026 at 11:15=E2=80=AFAM Zqiang <qiang.zhang@linux.dev>=
 wrote:
>
> [ . . . ]
>
> > > > +out_reschedule:
> > > > + /* Only the caller that started this GP can register here. */
> > > > + init_completion(completion);
> > > > + sup->srcu_gp_waiter =3D completion;
> > > > + /*
> > > > + * Queue the work after dropping the domain's raw spinlock. Both
> > > > + * mutexes still protect the handoff. This avoids the irq_work
> > > > + * relay, which can wait for a tick on systems without a self-IPI.
> > > > + */
> > > > + raw_spin_lock_irqsave_rcu_node(sup, flags);
> > > > + delay =3D srcu_get_delay(ssp);
> > > > + raw_spin_unlock_irqrestore_rcu_node(sup, flags);
> > > > + queue_delayed_work(rcu_gp_wq, &sup->work, !!delay);
> > > > + mutex_unlock(&sup->srcu_cb_mutex);
> > > > + mutex_unlock(&sup->srcu_gp_mutex);
> > > > + preempt_enable();
> > > > + wait_for_completion(completion);
> > > > + return poll_state_synchronize_srcu(ssp, cookie);
> > > > +
> > > > +out_cb:
> > > > + mutex_unlock(&sup->srcu_cb_mutex);
> > > > +out_gp:
> > > > + mutex_unlock(&sup->srcu_gp_mutex);
> > > > +out_preempt:
> > > > + preempt_enable();
> > > > + return false;
> > >
> > > Do we also use 'return poll_state_synchronize_srcu(ssp, cookie)' inst=
ead of 'return false' here ?
> >
> > Thanks Zqiang.
>
> What Kunwu said, nice catch!!!
>
> > Paul, could you please fold this into 03/17 on your dev branch
> > and add Zqiang's Suggested-by tag? I can send a fixup if that's
> > easier.
> >
> > Suggested-by: Zqiang <qiang.zhang@linux.dev>
> >
> >  out_preempt:
> >         preempt_enable();
> > -       return false;
> > +       return poll_state_synchronize_srcu(ssp, cookie);
> >  }
>
> I am curious to see if my testing will cause Zqiang's bug to happen,
> so please fold it in and send it in a new version of the full series,
> along with whatever else shows up in the meantime.
>
> We have plenty of time, given that Joel has already sent the pull
> request for the upcoming merge window.
>

Thanks, Paul. I'll leave some time for testing before sending
the full v3 series.

In the meantime, I'll fold the cookie recheck into 03/17 with
Zqiang's Suggested-by, test the change here, and address any
other issues that come up.

Thanks , Kunwu

>                                                         Thanx, Paul
>
> > Thanks,
> > Kunwu
> >
> > > Thanks
> > > Zqiang
> > >
> > >
> > > > +}
> > > > +
> > > >  static void __synchronize_srcu(struct srcu_struct *ssp, bool do_no=
rm)
> > > >  {
> > > >  struct rcu_synchronize rcu;
> > > > @@ -1716,6 +1856,10 @@ static void __synchronize_srcu(struct srcu_s=
truct *ssp, bool do_norm)
> > > >  }
> > > >  might_sleep();
> > > >  check_init_srcu_struct(ssp, false);
> > > > +
> > > > + if (!do_norm && srcu_expedited_fastpath(ssp, &rcu.completion))
> > > > + return;
> > > > +
> > > >  init_completion(&rcu.completion);
> > > >  init_rcu_head_on_stack(&rcu.head);
> > > >  __call_srcu(ssp, &rcu.head, wakeme_after_rcu, do_norm);
> > > > --
> > > > 2.43.0
> > > >
