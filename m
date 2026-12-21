Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797855003;
	b=SM0CttdnC1Zb9fVLR0rYkl/0xgioFgSXz7jWtuGOo6VBqYeELyqKdWn+NfHZ6sX3zqRP
	 WarK9nLh2edM1+SLh6kT76JS0uelk8mQWywo29DyH21hyH11jYXF0wEvt5LUZdYQvXSGI
	 q/t5qrEP90otz90bM3fgQGRJHcAJLa42r8tPycHVYeQ4ndE+x8rLJoE46+36FCanATpku
	 Y/CL4Ju5EpvzyYKP7JSgezEYoufeozcgpET+Ys2udcJx2jmXnTBk5SAhwM/or/laEk5Is
	 QENQ816vgET+NDBiGSi/aURL5IXMfj0F8zGCbe8HJtB3OENexFsXTTwXPr2PN3vxT0A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797855003;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Cq3yFXP1W2RTr4k5DkJAhYx13+HtT+YuJYhUcC6ERAM=;
	b=BiUjSE6DNBBzds2aFmGMpI3eHkFovD6XRYxpUcT98dEIq4a+Tz3AiEA9hFygXW4PqX9x
	 7RTr7E+2s5sfnMvoTtbKwf7SpneejUK5LIXiRVdJ83ildcgUEDZUFpNIHIYcARf/YmCEA
	 8zNnvzQ2bIeocl1waQRZ8ubAQZorxd4RI7bAsXaaypy5mlhEkvdv2UMwnvcIK/pZjMSi6
	 2B3V6bLIwBqZPoggS4pUo03uiQJIYTifReVZMN61FrtMbD6UqrhK6oZlg8ji/AxWFvBKa
	 Rg6wRX64dgVxnToxFw3pbFR+Zg3EexuXZlFEWisaLeH8e7uZKMo+K7NIKXnAelqZK2g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OlpWt47c;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E924D606A333
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 12:10:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E924D606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OlpWt47c
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so41005115e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 04:10:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797855001; cv=none;
        d=google.com; s=arc-20260327;
        b=s1qGylsbna2aR3DgZphosmcgvQILIf0KaUiK5iaJRIDmudf/7yT+1r/Dg7IoXKV2+D
         xGPHGiFrApxMVXqnJbmpTbzyH9u/W6OAQ8vmswHTzhJZ5+aFz5tdn+xwOxzip/qBORCL
         JXY9Gv2P20mJCg4C0i4BZBM96GmC7WaDyMYmq2AkQ3AQMmRHdN5IusA5BImKxWyRe7kH
         043+If0tawWTDUboN2vUaSlHoS1Ywl0zmvBNEitm2pGl3m1jSX2eJfabNqJ6L1u7U2xk
         bVw7xG3vy+LsqMyBE3J3FsoFUWqdTKsqgL6M07sfdyjoUuivJ9v9QU3/DjTjNSzH/DcF
         gEAw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Cq3yFXP1W2RTr4k5DkJAhYx13+HtT+YuJYhUcC6ERAM=;
        fh=jnQju+t/Tgg/j14y711G67iJkvB6W253DpaUsfO6obk=;
        b=DmvyCDxCHInsEWViRZFoSukY92VyjMAYMWzPSMkAgNJ3FwnNUATfxLk6GIe5Ii+4+s
         wN2oFsZO4/Go1XtcBfu14ZaxVFlkoJFNT6zCSphhs0gq3RQXUdrTAyblmHihT+l+Ecww
         NPilNNu20swSit1qWLgZp0dDyuVLEezGOFcNncqYC+fe0dCIdUeYLeeZUFWg8DFrlIJ4
         3Wy+JAOeRjpN/wi656CteptfH4Tei3aqghF5onjAZgWAfD34tEtH1r8HccyQ08VCDXWz
         AkjqUrxOgsCsTZRl8atBWAA4rUxBNQ+Pqc+zcBkbejjnRL9qV9OT/7ksyiU4snjFih4P
         1p/A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797855001; x=1798459801; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Cq3yFXP1W2RTr4k5DkJAhYx13+HtT+YuJYhUcC6ERAM=;
        b=OlpWt47c6yUDD2JXRrPU/LL7uriBKFeDZDxLJNRl0vLF3CNc9Z3F4dgli2WR9p5qFU
         wZA7HK9mAIIVHUT8D6YuDVdxznozFNmobiMOWPaY6bWP0tsuvkn4Was7Yroa3MR2J4Dt
         Trhk9oBam+hKYFJZ8rgFqcoacSpgZOLh8qL+uF4sK9yxcSjwTXrZ+xLBeI+avZYBfnrd
         L1M90LmQXMaMP5s8CnaQ74Z53A62j3EhiyPVHdPPu5Rb39dihc2KRRDyN40kVotF5AwJ
         igNMh6FF6pEmgUiEr99mIC9SVBN8Qa9LkGFwfAi2EAJqmYT23mKOIDG1tEqzpdcSbVw5
         QN1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797855001; x=1798459801;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Cq3yFXP1W2RTr4k5DkJAhYx13+HtT+YuJYhUcC6ERAM=;
        b=Uwb05TS2GBN+DZ68mS7GChFlDpUp+i7LQaZJzGZEdNguRGrM64eFrRnOMmNTihpQ9m
         4huJ2szwnV67caC+8/YNo6vQZVz0MtHRLDVCYYG+cJeRO0P35UmX+XE+Pme8d//5mair
         fw1XeC5DW7+ohi9zXevJZNzV2UOieM7kGC6GCDrkgCgdglxmH0fuVXJSHwrULuAMgHYz
         WqBCPY6Ue3omjCpF/eZ+AJP8WoRMCKw62Gt90sM70kStoSLSQGM5dC87ZU/+T7FKDF+H
         GdNDUzuocg4HnaPHR41NFGdJY94tL1fere9wlwQmaSqovpDl20ZRS7LQllpzC4VkztuF
         46tg==
X-Forwarded-Encrypted: i=1; AL+hErHmoJXhe7sNhR2CX52ZxxD8IYfKmp50rZl6wmztHOkGAR23nw8Nf16xUTQGXuc45PTqmWpp1yrWa//5LcA=@vger.kernel.org
X-Gm-Message-State: AB4q+uF1SIM1BfsxlLrpffq5z4/uAOZ+yuIjPjPAd5jaFHcDzyYr7xF7
	GsH2dkHHoBU9lsBlwK3PtuivKu+7u4+e6KbNV6m+t3yG/ECd+bb0LhPcKOzm12aG6iJBguKH7Dq
	I3G+COp1FiFjhwMQti909s8yXLKJAsmc=
X-Gm-Gg: AZFdTZekHPlJGlQNf8KidYoY2z6dyoF9T2iI8mSGjOQXdSdMjvNNylJYR9Il1dZgmNX
	ZbgjkBu6J1tP3BfLspzgKyGyzar1DNV0Zq00yiejBrWZA3a93f6YmpES4cfuEYjSrsC8VR9YRNJ
	0Bximl5Q+ATKK/RgIFsweLA6CblWa4h8cUyOeRI502WrHI9tJh44hWyZstRXLvwVhnmu/s7n+se
	rz6+ITy8mRrl8ZxkJszKzx3jJTd8xzb3N1OxEpL1uMEktnfW/1NM0Oua7dW6AYAF+1IqZhY6x0P
	hNAoSGWsRVJSFcF5x8B8uS36CEdxd4NGCwOkIKPu4pEKuQn2guKiwEuuL4jCwXtBXgn6nV6hzgr
	qaAb0Hcaq6XguslyEV8QBg/rC63uZw3ajwW0Ib7c9QzkQZSQbFzwQHEi4rHEX3mVV2+/mr9kMDu
	LEmaubEayjkmbIWlg2Ni7SsDjNt+S3LWjiM7tbr6dC3Aop9OQtdVsZKRgBKmoMI0D2s0za2r1f0
	Mo=
X-Received: by 2002:a05:600c:4e54:b0:4bd:972f:d351 with SMTP id
 5b1f17b1804b1-4bdb28a93dfmr107526565e9.7.1797855000914; Mon, 21 Dec 2026
 04:10:00 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261112133731.127221-1-mathieu.desnoyers@efficios.com> <20261214144320.764419-1-mathieu.desnoyers@efficios.com>
In-Reply-To: <20261214144320.764419-1-mathieu.desnoyers@efficios.com>
From: KunWu Chan <kunwu.chan@gmail.com>
Date: Mon, 21 Dec 2026 20:09:00 +0800
X-Gm-Features: Aa3M54p8RrRxv4sDQ9wub1YhaKqOSZ128DB8vjvkYkWx73ohpl7P75T9rCO7OOc
Message-ID: <CAN_Opa-yNMR5y29KoxaHEAP0cz+O_hiGk-QdVaaGA3KDZifEVw@mail.gmail.com>
Subject: Re: [PATCH] srcutree: Restrict the updater's non_block annotation to
 task context
To: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: "Paul E. McKenney" <paulmck@kernel.org>, David Woodhouse <dwmw2@infradead.org>, 
	Frederic Weisbecker <frederic@kernel.org>, Neeraj Upadhyay <neeraj.upadhyay@kernel.org>, 
	Joel Fernandes <joelagnelf@nvidia.com>, Josh Triplett <josh@joshtriplett.org>, 
	Boqun Feng <boqun@kernel.org>, Uladzislau Rezki <urezki@gmail.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Lai Jiangshan <jiangshanlai@gmail.com>, 
	Zqiang <qiang.zhang@linux.dev>, rcu@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 10:43=E2=80=AFPM Mathieu Desnoyers
<mathieu.desnoyers@efficios.com> wrote:
>
> synchronize_srcu_atomic() may be called from softirq and hardirq.  In a
> hardirq, or in a softirq run on irq exit, current is the interrupted
> task.  The non_block_start() and non_block_end() of
> synchronize_srcu_atomic() then change the ->non_block_count of that
> task.  They race with the task's own accesses to it.  KCSAN reports it
> when a task runs srcu_read_lock_atomic() in a loop, and IPIs to its CPU
> call synchronize_srcu_atomic() on another srcu_struct:
>
>   BUG: KCSAN: data-race in <reader task> / synchronize_srcu_atomic
>
>   write to 0xff3467efc1a04680 of 4 bytes by interrupt on cpu 1:
>    synchronize_srcu_atomic+0x285/0x520
>    ...
>    asm_sysvec_call_function_single+0x1a/0x20
>
>   read to 0xff3467efc1a04680 of 4 bytes by task 53 on cpu 1:
>    <reader task>
>
> The interrupt undoes its change before it returns.  So the count stays
> correct, and the KCSAN report is the only effect.
>
> Commit cc7287f9ee69 ("srcu: Restrict atomic-SRCU non_block annotation to
> task context") fixed the same race in the readers.  Apply its in_task()
> check to synchronize_srcu_atomic() as well.  Outside task context, the
> annotation is redundant: might_sleep() already warns there.
>
> With this change, the same test gives no KCSAN report.
>
> This change was developed with assistance from an LLM.
>
> Fixes: 60df507b6091 ("srcutree: Add an atomic Tree SRCU")
> Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
> ---
>  kernel/rcu/srcutree.c | 12 +++++++++---
>  1 file changed, 9 insertions(+), 3 deletions(-)
>
> diff --git a/kernel/rcu/srcutree.c b/kernel/rcu/srcutree.c
> index 5125c0b277c1..020ff5302db3 100644
> --- a/kernel/rcu/srcutree.c
> +++ b/kernel/rcu/srcutree.c
> @@ -2369,7 +2369,11 @@ void synchronize_srcu_atomic(struct srcu_struct *s=
sp)
>         }
>
>         // OK, we really have to do it ourselves.  Start the grace period=
.
> -       non_block_start();  // We must not voluntarily block!
> +       // We must not voluntarily block!  As in srcu_read_lock_atomic(),
> +       // annotate this only in task context: elsewhere, current is the
> +       // interrupted task.
> +       if (in_task())
> +               non_block_start();
>         smp_store_release(&sup->srcu_gp_seq_needed, srcu_state); // See s=
rcu_funnel_gp_start().
>         ASSERT_EXCLUSIVE_WRITER(ssp->srcu_sup->srcu_gp_seq);
>         srcu_gp_start(ssp);
> @@ -2417,7 +2421,8 @@ void synchronize_srcu_atomic(struct srcu_struct *ss=
p)
>                 WARN_ON_ONCE(!poll_state_synchronize_srcu(ssp, srcu_state=
));
>                 atomic_set_release(&sup->srcu_atomic_gp_flag, 0);
>                 preempt_enable();
> -               non_block_end();
> +               if (in_task())
> +                       non_block_end();
>                 return;
>         }
>
> @@ -2429,7 +2434,8 @@ void synchronize_srcu_atomic(struct srcu_struct *ss=
p)
>         ASSERT_EXCLUSIVE_WRITER(sup->srcu_atomic_gp_flag);
>         atomic_set_release(&sup->srcu_atomic_gp_flag, 0);
>         preempt_enable();
> -       non_block_end();
> +       if (in_task())
> +               non_block_end();
>  }
>  EXPORT_SYMBOL_GPL(synchronize_srcu_atomic);
>
> --
> 2.47.3
>

Hi Mathieu,

Thanks for catching the updater side!

Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>

Thanks,
Kunwu
