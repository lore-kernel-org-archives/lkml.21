Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797263856;
	b=gBeQiM66fkfqXAC2RGSrn4nG9CVL+54VHDZudoxVeSGrW5qDjRRVjbqdHdmOCNF46Cra
	 wGcFyhik/xg7L80l8Af9tQNHyNptssYdV1KVSAPZ7LuLcUmw64WbcKqV5F44gmoD9H3J7
	 DNkNAdBlRRTmmjs3/G0rSXvGweJBtePgtL5pFvu5Jtw8Be7l3As8TfBfDpy/eqrTpCpbL
	 Ra8/4jSFQj7vyAHGKiayDg7TGknhqlCpJpPsB+NJSd8FNfFpygZ+ylMADwFqXRF5T2JiC
	 fWa5AtyIsXr2MPIeKyUtznViAAI5tP1h/xy0mc3ozFN4lVdXQX1x31zdcmiRA27ZHcw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797263856;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=pnw/o/abL2wmokMK2n6YM6Vk2Rjpg1xjJm5HOc0bRQw=;
	b=TgzGrbijmPkbG29JhZ3ZDk8AG+AHXhx/Rj8mMb0U/i+IpnBWHGCybtJD2Y6wbea4p99n
	 Ze36Yq5326pZdt176tj0o6IJFUQcrS85V5Y8ZnYFPIO2pg2AdPd/59idrKoy2S0KKwS0B
	 g/lE8kSbSCqkDtwwjxqNytLhk5k7yj5zoJyua+pqjb7f/78SzOoinlMpgfKTEa2t8zv4e
	 kzgr1RcfIVRHmDEE4jYRfb7hSVaNf4K7I6PDqb6K7tR1S5fTCl7yH4TD5vTod6HCTV1PS
	 eyz+rXqEiBmIM8Wfzy7IN8ZJlX6VJyy0evZ9xzEbrpo3STwRptpR03WTegP/QTSdeLA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=twJA9Sia;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A40A606A32E
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:57:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A40A606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=twJA9Sia
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-94c9138f7edso126325185a.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:57:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797263854; cv=none;
        d=google.com; s=arc-20260327;
        b=Oy11mYHAVmjtGhSwxtdXqCD6SBftCd0U5yy8yTjkKzRu3gsbgYgzyDCcwGiflPCPga
         MNnxhf5tJuix2cDnDwziUixSY+RQ1UPmA+ju6zmJQme7UTujItRB43vXtxBp/GscEOL8
         bxYlLFjJgXtbBsxiM6HoAYjHhMBk+7Io3vrUxorJK1wBX5FfawZd3n3h3f8Nb0+pYb9p
         N3QDwD33+wr1Tv7Prz30AlrQyEf/MsQMLLihhd733Jt51D/DhErkJzHumE5z8Vbd3wrN
         DNvNJIKarEAi3KrPtnpff82fh8Jzga/dY4e4tQWk1/vSHxG47WLHY6Bh7a1KOOugocxl
         firQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pnw/o/abL2wmokMK2n6YM6Vk2Rjpg1xjJm5HOc0bRQw=;
        fh=5hXhGNWrJKCKBpYnpwDbZSrQMM5xhDFiw6hv6u+ySKg=;
        b=AyIaSehEod4UbZS47CwHG54SqJ9kLw2YVADr5GfDLtAUXeCkMNQAA6pOPY+wFmh0H7
         9UH/wyh/aw/+bCe9BqaODLHzJGTlv+eceV5BGgKlN3z+zIlp7q/twJ4YAZXU5jL+uYMa
         BQS3ciMgOGbg8tHYGLB+dsVQO7R5NIejUP+erNeHWm9Jnq4tazThIf+EFSY8GhTRRLBg
         T0/B4vmej80tY+2SmFkG4NZNE5BIRAR1yVbQf+2B1L0fguRrh5hf+hie8GlrQJK2PGfj
         lQVObEPBPqDvl1U4/GrJxYFIx6/Jx4lm4ATf9aovwEXAgMBVis5PnkjkIDEi+3K4Y0O7
         84rA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797263854; x=1797868654; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pnw/o/abL2wmokMK2n6YM6Vk2Rjpg1xjJm5HOc0bRQw=;
        b=twJA9Sia8duk7P8HxrH3iIO9VvA1HQdw+t6AMv84thQ1IRxTczELIk3fiHeB+i41tm
         jVEq+E4inslnLjDIZ4tHkAPhr8uGSugMJKF2qDLS7lCTCH4j04A64kQ4HuTv/XRKxlT8
         +qy5XV0HX/mZMftHhcGKoeC3Ie5oHu30YRCVIPtWDHh1cNf4RSOuSjzbVRE+xtHDC1q2
         oPh8Ms8hkQMzV4AUxF6wK9HlRlYmbp25b3JMFJH1NnH5ShORSx/THijd3zN5zEI8BRJt
         R9IjZGs2iPjGIJ578Ud9Fx5dVHCOVmEc0iE8FjXHDKWxJPkBM6EQhDTaIPzpWQEh1vhU
         rXVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797263854; x=1797868654;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pnw/o/abL2wmokMK2n6YM6Vk2Rjpg1xjJm5HOc0bRQw=;
        b=pFFxMKoTyyXkeLhDry+RGQE9ZHgZx9RQJHBhbGJQo5U1RCppxJn1OYySU0BXcu8/Mh
         CbJNyr4qTLxQ5c+2yrzAIDf0kw15THzcl/GX8aYCZ31YXH2n/QBEhhuPd426NQxnP7Nu
         1fM3ndJSQ7i1ALPyjukdSux4PubB84rrWLBd60RxiizJ9zOV+IdXg0AzfKj1PDp5uxrp
         hKrBACAkEi/354qD01lsGHcmDdLn8K+OK5Vg7HQVE9kg0V7XaFYFPu/mBhWk43QpNjiG
         yOa4skp7BSJPpl17jJjf1UWcC/bKqvfUI3/ILs+yTrV53Judi13ieWpEHhhxEwHLZO6M
         gAPw==
X-Forwarded-Encrypted: i=1; AL+hErHNOGxwmuJymr4X44n2u51A/4p/hx0LQHWCKNdCO0AQUHtPnmFL0L96Rw1Qxl3A1Fzuc/7fQXFByPu5AcI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/sLBSBtZFx+MS4RZ5jkFCyor2WmElCft7h77rIw5dyV2Ub6/sn
	NP4rcBWv47lneZPNeb0fvvY1KZcJiGHY2WdhtsbBlRgHlr3kSiEEUcNR/YBJdShya4EgDzg7Oti
	ytDRugHJYdO0MDak6fZc80S/KRnG3QSM=
X-Gm-Gg: AZFdTZca3r0hKQVJmvr9opiWS1h7q+hFnPW9wAEAG8/tQLHhN66cBe+TsMzBYSbMFbP
	YHHMFMdm0eqdmWoJ+Rs4zXF/WWaKU+bfVomc6w5/6nsUE3eftOeCywJ35tiUpT6rt+/eOLUFHCY
	sUp/dn2FMrEfwPqk4yKZ8BbXEX1/2RNA6n3ZHPZ+ppAIybrivopRTRkh2IBzlHWKegl2c3YYZrV
	9HBFxAUi3MXgK3VSG8NWq0GZBpwef6rgKzZouh3sNmf4bbmuVc/oWSz6vxldRhKJISxtMuqMFCs
	mgSVP1ZskgBeC6aieBGYBdCPtJdMLAJVAk/+JY97PBgLLS6KdSfLB9vTKsQzNgBPH7GuTjGmZn8
	L64Spj0llPoJeinDAgYyI6dOH4fooD+5RvY34mYpcKiLrNOGSzBiYj659xe3QdZsLUtOdGQ==
X-Received: by 2002:a05:620a:d8e:b0:949:b837:fec1 with SMTP id
 af79cd13be357-94b003ddb69mr1242168485a.83.1797263853666; Mon, 14 Dec 2026
 07:57:33 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206113738.2307040-5-bestswngs@gmail.com> <20261209150801.7f35bedf@gandalf.local.home>
In-Reply-To: <20261209150801.7f35bedf@gandalf.local.home>
From: Weiming Shi <bestswngs@gmail.com>
Date: Mon, 14 Dec 2026 07:56:56 -0800
X-Gm-Features: Aa3M54rMtfXxA-7PIki4ygd_6nH-dIfbqW1rhaVF0X668vJvOqiLLJSBKUfY7sc
Message-ID: <CANgPUi1xJOakwnKxni0ybWoCB1ZY7gLUUk6v_zmJvZe4L6Ay3Q@mail.gmail.com>
Subject: Re: [PATCH v5] ftrace: Finish removing subops after a hash update failure
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Masami Hiramatsu <mhiramat@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, linux-kernel@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, co+bba0c6b49150bef3@bugs.sh, 
	Xiang Mei <xmei5@asu.edu>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 12:08=E2=80=AFPM Steven Rostedt <rostedt@goodmis.org=
> wrote:
>
>
> [ Masami, you may want to look at this too. ]
>
> On Sun,  6 Dec 2026 03:37:42 -0800
> Weiming Shi <bestswngs@gmail.com> wrote:
>
>
> > An allocation failure during graph unregistration can leave a removed
> > subop marked FTRACE_OPS_FL_ENABLED. For fprobe, this blocks filter
> > cleanup and can crash a later registration.
> >
> > When another graph user remains, unregister_ftrace_graph() removes the
> > subop from fgraph_array[] and calls ftrace_shutdown_subops() to rebuild
> > the manager hashes. If rebuild_hashes() fails, the subop stays off the
> > manager list. If ftrace_update_ops() fails, it is added back. Either wa=
y,
> > FTRACE_OPS_FL_ENABLED, FTRACE_OPS_FL_SUBOP, and the managed pointer sta=
y
> > set.
> >
> > ftrace_free_filter() then warns and keeps the filter allocated. After t=
he
> > last graph user is removed, enabling the fprobe again follows the stale
> > FTRACE_OPS_FL_SUBOP state and rebuilds the manager hashes for an empty
> > list. rebuild_hashes() leaves both output pointers uninitialized for an
> > empty list, so ops_equal() dereferences one of them and crashes.
> >
> > Using failslab to fail an allocation in ftrace_shutdown_subops():
> >
> >   cd /sys/kernel/tracing
> >   echo tcp_v4_connect > set_ftrace_filter
> >   echo function_graph > current_tracer
> >   echo 'f:poc udp_sendmsg%return' >> dynamic_events
> >   echo 1 > events/fprobes/poc/enable
> >
> >   echo 0 > events/fprobes/poc/enable   # failslab injects -ENOMEM
> >
> >   echo udp_sendmsg > set_ftrace_filter
> >   echo 1 > events/fprobes/poc/enable   # fails with -EBUSY
> >   echo nop > current_tracer
> >   echo 1 > events/fprobes/poc/enable   # crashes in ops_equal()
> >
> > Oops: general protection fault, probably for non-canonical address 0xdf=
fffc0000000802: 0000 [#1] SMP KASAN NOPTI
> > KASAN: probably user-memory-access in range [0x0000000000004010-0x00000=
00000004017]
> > RIP: 0010:ops_equal (kernel/trace/trace.h:1011 kernel/trace/ftrace.c:34=
16)
> > Call Trace:
> >  ftrace_update_ops (kernel/trace/ftrace.c:3464)
> >  ftrace_hash_move_and_update_subops.isra.0 (kernel/trace/ftrace.c:3795)
> >  ftrace_hash_move_and_update_ops (kernel/trace/ftrace.c:5096)
> >  ftrace_set_hash (kernel/trace/ftrace.c:6007)
> >  ftrace_set_filter_ips (kernel/trace/ftrace.c:6021 kernel/trace/ftrace.=
c:6770)
> >  register_fprobe_ips (kernel/trace/fprobe.c:290 kernel/trace/fprobe.c:1=
020)
> >  register_fprobe (kernel/trace/fprobe.c:979)
> >  ...
> > Kernel panic - not syncing: Fatal exception
> >
> > ftrace_shutdown_subops() now detaches the subop on both failures and
> > clears FTRACE_OPS_FL_ENABLED, FTRACE_OPS_FL_SUBOP, and the managed
> > pointer. rebuild_hashes() initializes both output pointers to EMPTY_HAS=
H,
> > so an empty list is safe. A failed manager update may leave old or
> > partially updated hashes, but they still cover the remaining subops.
> > Direct graph calls stay disabled until a removal succeeds and leaves on=
e
> > user or a new first user registers.
> >
> > Clearing FTRACE_OPS_FL_ENABLED lets callers free the filter. Graph
> > callbacks access the operation and filter with preemption disabled, so
> > callers must wait with synchronize_rcu() before clearing saved_func or
> > freeing the filter.
> >
> > unregister_ftrace_graph() is split into start and finish helpers and
> > still calls both synchronously. unregister_fprobe_async() cannot wait f=
or
> > the grace period, so fprobe detaches under fprobe_mutex and queues the
> > finish step and filter cleanup on system_dfl_wq. Graph-backed
> > registration flushes that work outside fprobe_mutex before reusing the
> > shared operation.
> >
> > Fixes: 0ae6b8ce200d ("ftrace: Fix accounting of subop hashes")
> > Reported-by: <co+bba0c6b49150bef3@bugs.sh>
> > Assisted-by: LLM
> > Signed-off-by: Weiming Shi <bestswngs@gmail.com>
> > ---
> > Changes in v5:
> > - Flush fprobe_graph_cleanup_work outside fprobe_mutex in
> >   register_fprobe_ips() and queue it on system_dfl_wq instead of
> >   system_percpu_wq.
> > - v4: https://lore.kernel.org/r/20261203103722.3018885-3-bestswngs@gmai=
l.com
> >
> > Changes in v4:
> > - Rewrite the commit message for clarity and show the reproducer
> >   commands directly.
> > - Rebase onto 0df89587a56e.
> > - v3: https://lore.kernel.org/r/20261201042523.444837-2-bestswngs@gmail=
.com
> >
> > Changes in v3:
> > - Replace the Tasks RCU waits and "RCU not watching" comment in
> >   unregister_ftrace_graph_finish() with synchronize_rcu().
> > - Drop the fprobe_graph_registered check in fprobe_return() and the
> >   WRITE_ONCE()/READ_ONCE() wrappers on fprobe_graph_registered.
> > - State in the changelog that the hash update failure only occurs on
> >   -ENOMEM (triggered with failslab) and drop Cc: stable.
> > - Rebase onto 4dce97c6c265 and refresh the decoded trace.
> > - v2: https://lore.kernel.org/r/20261122155620.319722-1-bestswngs@gmail=
.com
> > - v2 reproducer: https://lore.kernel.org/r/20261122155620.319722-2-best=
swngs@gmail.com
> >
> > Changes in v2:
> > - Merge the dependent teardown and graph-reader fixes.
> > - Defer the fprobe callback wait and filter release to a worker.
> > - v1: https://lore.kernel.org/r/20261103175832.3374540-2-bestswngs@gmai=
l.com
> >
> >  kernel/trace/fgraph.c          | 51 +++++++++++++++++++++++++++++-----
> >  kernel/trace/fprobe.c          | 42 +++++++++++++++++++++++-----
> >  kernel/trace/ftrace.c          | 22 +++++++++------
> >  kernel/trace/ftrace_internal.h |  2 ++
> >  4 files changed, 95 insertions(+), 22 deletions(-)
> >
> > diff --git a/kernel/trace/fgraph.c b/kernel/trace/fgraph.c
> > index d1f79a85ed2e..8dea86a62ff4 100644
> > --- a/kernel/trace/fgraph.c
> > +++ b/kernel/trace/fgraph.c
> > @@ -1407,8 +1407,11 @@ int register_ftrace_graph(struct fgraph_ops *gop=
s)
> >       gops->ops.flags |=3D FTRACE_OPS_FL_GRAPH;
> >
> >       ret =3D ftrace_startup_subops(&graph_ops, &gops->ops, command);
> > -     if (!ret)
> > +     if (!ret) {
> >               fgraph_array[i] =3D gops;
> > +             if (ftrace_graph_active =3D=3D 1)
> > +                     ftrace_graph_enable_direct(true, gops);
> > +     }
> >
> >  error:
> >       if (ret) {
> > @@ -1421,13 +1424,27 @@ int register_ftrace_graph(struct fgraph_ops *go=
ps)
> >       return ret;
> >  }
> >
> > -void unregister_ftrace_graph(struct fgraph_ops *gops)
> > +/**
> > + * unregister_ftrace_graph_start - remove a function graph operation
> > + * @gops: graph operation to remove
> > + *
> > + * Remove @gops from graph dispatch, release its array slot, and updat=
e the
> > + * graph and subop state. Existing graph callbacks may still be using =
@gops
> > + * after this returns.
> > + *
> > + * Return: true if @gops was removed. The caller must then invoke
> > + * unregister_ftrace_graph_finish() exactly once before releasing @gop=
s or its
> > + * filter, even if the subop hash update failed.
> > + */
> > +bool unregister_ftrace_graph_start(struct fgraph_ops *gops)
> >  {
> >       int command =3D 0;
> > +     int ret =3D -EINVAL;
> > +     bool removed =3D false;
> >
> >       if (WARN_ONCE(!(gops->ops.flags & FTRACE_OPS_FL_GRAPH),
> >                     "function graph ops unregistered without registerin=
g"))
> > -             return;
> > +             return false;
> >
> >       guard(mutex)(&ftrace_lock);
> >
> > @@ -1441,16 +1458,17 @@ void unregister_ftrace_graph(struct fgraph_ops =
*gops)
> >       if (fgraph_lru_release_index(gops->idx) < 0)
> >               goto out;
> >
> > -     fgraph_array[gops->idx] =3D &fgraph_stub;
> > +     WRITE_ONCE(fgraph_array[gops->idx], &fgraph_stub);
> > +     removed =3D true;
> >
> >       ftrace_graph_active--;
> >
> >       if (!ftrace_graph_active)
> >               command =3D FTRACE_STOP_FUNC_RET;
> >
> > -     ftrace_shutdown_subops(&graph_ops, &gops->ops, command);
> > +     ret =3D ftrace_shutdown_subops(&graph_ops, &gops->ops, command);
> >
> > -     if (ftrace_graph_active =3D=3D 1)
> > +     if (ftrace_graph_active =3D=3D 1 && !ret)
> >               ftrace_graph_enable_direct(true, NULL);
> >       else if (!ftrace_graph_active)
> >               ftrace_graph_disable_direct(false);
> > @@ -1461,7 +1479,26 @@ void unregister_ftrace_graph(struct fgraph_ops *=
gops)
> >               unregister_pm_notifier(&ftrace_suspend_notifier);
> >               unregister_trace_sched_switch(ftrace_graph_probe_sched_sw=
itch, NULL);
> >       }
> > -     gops->saved_func =3D NULL;
> >   out:
> >       gops->ops.flags &=3D ~FTRACE_OPS_FL_GRAPH;
> > +     return removed;
> > +}
> > +
> > +/**
> > + * unregister_ftrace_graph_finish - wait for callbacks using a removed=
 operation
> > + * @gops: graph operation previously removed by unregister_ftrace_grap=
h_start()
> > + *
> > + * Wait for existing graph readers, then clear the saved callback. Thi=
s may
> > + * sleep. The caller may release @gops and its filter after this retur=
ns.
> > + */
> > +void unregister_ftrace_graph_finish(struct fgraph_ops *gops)
> > +{
> > +     synchronize_rcu();
> > +     gops->saved_func =3D NULL;
> > +}
> > +
> > +void unregister_ftrace_graph(struct fgraph_ops *gops)
> > +{
> > +     if (unregister_ftrace_graph_start(gops))
> > +             unregister_ftrace_graph_finish(gops);
> >  }
> > diff --git a/kernel/trace/fprobe.c b/kernel/trace/fprobe.c
> > index 47d565a1e2c5..9437dcd61b98 100644
> > --- a/kernel/trace/fprobe.c
> > +++ b/kernel/trace/fprobe.c
> > @@ -14,9 +14,11 @@
> >  #include <linux/rhashtable.h>
> >  #include <linux/slab.h>
> >  #include <linux/sort.h>
> > +#include <linux/workqueue.h>
> >
> >  #include <asm/fprobe.h>
> >
> > +#include "ftrace_internal.h"
> >  #include "trace.h"
> >
> >  #define FPROBE_IP_HASH_BITS 8
> > @@ -279,6 +281,25 @@ static struct fgraph_ops fprobe_graph_ops =3D {
> >  static int nr_fgraph_fprobes;
> >  /* Is fprobe_graph_ops registered? */
> >  static bool fprobe_graph_registered;
> > +static void fprobe_graph_cleanup_workfn(struct work_struct *work);
> > +static DECLARE_WORK(fprobe_graph_cleanup_work, fprobe_graph_cleanup_wo=
rkfn);
> > +
> > +static void fprobe_graph_cleanup_workfn(struct work_struct *work)
> > +{
> > +     unregister_ftrace_graph_finish(&fprobe_graph_ops);
> > +     ftrace_free_filter(&fprobe_graph_ops.ops);
> > +}
> > +
>
> Should be a comment that this releases the mutex.
>
> > +static void fprobe_graph_wait_cleanup(void)
> > +{
> > +     lockdep_assert_held(&fprobe_mutex);
> > +
> > +     while (work_busy(&fprobe_graph_cleanup_work)) {
> > +             mutex_unlock(&fprobe_mutex);
> > +             flush_work(&fprobe_graph_cleanup_work);
> > +             mutex_lock(&fprobe_mutex);
> > +     }
> > +}
> >
> >  /* Add @addrs to the ftrace filter and register fgraph if needed. */
> >  static int fprobe_graph_add_ips(unsigned long *addrs, int num)
> > @@ -305,8 +326,8 @@ static int fprobe_graph_add_ips(unsigned long *addr=
s, int num)
> >  static void __fprobe_graph_unregister(void)
> >  {
> >       if (fprobe_graph_registered) {
> > -             unregister_ftrace_graph(&fprobe_graph_ops);
> > -             ftrace_free_filter(&fprobe_graph_ops.ops);
> > +             if (unregister_ftrace_graph_start(&fprobe_graph_ops))
> > +                     queue_work(system_dfl_wq, &fprobe_graph_cleanup_w=
ork);
> >               fprobe_graph_registered =3D false;
> >       }
> >  }
> > @@ -1006,13 +1027,18 @@ int register_fprobe_ips(struct fprobe *fp, unsi=
gned long *addrs, int num)
> >       struct fprobe_hlist *hlist_array;
> >       int ret, i;
> >
> > -     guard(mutex)(&fprobe_mutex);
> > -     if (fprobe_registered(fp))
> > -             return -EEXIST;
> > +     mutex_lock(&fprobe_mutex);
>
> Why did you remove the guard() and add back the mutex_lock()? The guard i=
s
> perfectly fine to keep, even if the mutex gets released and taken again.
>
> Should add a comment here that the mutex does get released.
>
> > +     if (fp && !fprobe_is_ftrace(fp) && !fprobe_registered(fp))
> > +             fprobe_graph_wait_cleanup();
> > +
> > +     if (fprobe_registered(fp)) {
> > +             ret =3D -EEXIST;
> > +             goto out_unlock;
>
> And replace all the return ret; with goto unlock!
>
> > +     }
> >
> >       ret =3D fprobe_init(fp, addrs, num);
> >       if (ret)
> > -             return ret;
> > +             goto out_unlock;
> >
> >       if (fprobe_is_ftrace(fp))
> >               ret =3D fprobe_ftrace_add_ips(addrs, num);
> > @@ -1020,7 +1046,7 @@ int register_fprobe_ips(struct fprobe *fp, unsign=
ed long *addrs, int num)
> >               ret =3D fprobe_graph_add_ips(addrs, num);
> >       if (ret) {
> >               fprobe_fail_cleanup(fp);
> > -             return ret;
> > +             goto out_unlock;
> >       }
> >
> >       hlist_array =3D fp->hlist_array;
> > @@ -1034,6 +1060,8 @@ int register_fprobe_ips(struct fprobe *fp, unsign=
ed long *addrs, int num)
> >               synchronize_rcu();
> >       }
> >
> > +out_unlock:
> > +     mutex_unlock(&fprobe_mutex);
>
> Ug, no, we removed this for a reason!
>
> >       return ret;
> >  }
> >  EXPORT_SYMBOL_GPL(register_fprobe_ips);
> > diff --git a/kernel/trace/ftrace.c b/kernel/trace/ftrace.c
> > index 5b161959e701..0fda24844d01 100644
> > --- a/kernel/trace/ftrace.c
> > +++ b/kernel/trace/ftrace.c
> > @@ -3672,6 +3672,8 @@ static int rebuild_hashes(struct ftrace_hash **fi=
lter_hash, struct ftrace_hash *
> >       bool first =3D true;
> >       int ret;
> >
> > +     *filter_hash =3D EMPTY_HASH;
> > +     *notrace_hash =3D EMPTY_HASH;
> >       temp_hash.filter_hash =3D EMPTY_HASH;
> >       temp_hash.notrace_hash =3D EMPTY_HASH;
> >
> > @@ -3713,7 +3715,13 @@ static int rebuild_hashes(struct ftrace_hash **f=
ilter_hash, struct ftrace_hash *
> >   * will not affect functions that are being traced by other subops tha=
t
> >   * still exist in @ops.
> >   *
> > - * If the last subops is removed from @ops, then @ops is shutdown norm=
ally.
> > + * If @subops is the last subop, @ops is shut down normally. Otherwise=
,
> > + * @subops is detached even if the manager hash update fails. The mana=
ger
> > + * hashes may be partially updated, but still cover all functions requ=
ired by
> > + * the remaining subops.
>
> The above is a useless comment because if the hash fails, what does that
> mean to the caller?
>
> > + *
> > + * Return: 0 on success, or a negative error code on shutdown or hash =
update
> > + * failure.
> >   */
> >  int ftrace_shutdown_subops(struct ftrace_ops *ops, struct ftrace_ops *=
subops, int command)
> >  {
> > @@ -3753,15 +3761,13 @@ int ftrace_shutdown_subops(struct ftrace_ops *o=
ps, struct ftrace_ops *subops, in
> >       /* Rebuild the hashes without subops */
> >       ret =3D rebuild_hashes(&filter_hash, &notrace_hash, ops);
> >       if (ret < 0)
> > -             return ret;
> > +             goto out;
> >
> >       ret =3D ftrace_update_ops(ops, filter_hash, notrace_hash);
> > -     if (ret < 0) {
> > -             list_add(&subops->list, &ops->subop_list);
> > -     } else {
> > -             subops->flags &=3D ~(FTRACE_OPS_FL_ENABLED | FTRACE_OPS_F=
L_SUBOP);
> > -             subops->managed =3D NULL;
> > -     }
> > +
> > +out:
>
> Really? You think that's better than:
>
>
>         /* Rebuild the hashes without subops */
>         ret =3D rebuild_hashes(&filter_hash, &notrace_hash, ops);
>         if (!ret)
>                 ret =3D ftrace_update_ops(ops, filter_hash, notrace_hash)=
;
>
> ?
>
> > +     subops->flags &=3D ~(FTRACE_OPS_FL_ENABLED | FTRACE_OPS_FL_SUBOP)=
;
> > +     subops->managed =3D NULL;
>
> AI is horrible at creating maintainable code :-(
>
> -- Stevwe
>
>
> >       free_ftrace_hash(filter_hash);
> >       free_ftrace_hash(notrace_hash);
> >       return ret;
> > diff --git a/kernel/trace/ftrace_internal.h b/kernel/trace/ftrace_inter=
nal.h
> > index 3235470e61b3..abb7776a247f 100644
> > --- a/kernel/trace/ftrace_internal.h
> > +++ b/kernel/trace/ftrace_internal.h
> > @@ -52,6 +52,8 @@ static inline int ftrace_shutdown_subops(struct ftrac=
e_ops *ops, struct ftrace_o
> >
> >  #ifdef CONFIG_FUNCTION_GRAPH_TRACER
> >  extern int ftrace_graph_active;
> > +bool unregister_ftrace_graph_start(struct fgraph_ops *gops);
> > +void unregister_ftrace_graph_finish(struct fgraph_ops *gops);
> >  # ifdef CONFIG_DYNAMIC_FTRACE
> >  extern void fgraph_update_pid_func(void);
> >  # else
>

Hi Steve,

Thanks for the review, and sorry about undoing the guard(mutex) cleanup.

In v6 I've kept guard(mutex)(&fprobe_mutex) with short comments noting
that fprobe_graph_wait_cleanup() may release fprobe_mutex, dropped the
extra comment on ftrace_shutdown_subops(), and switched the hash rebuild
there to the "if (!ret)" form above. Sending v6 shortly.

Thanks,
Weiming Shi
