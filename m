Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797258829;
	b=bPIbuaUNQmH6Mpjt5sD3brE/BqXzvPPhVmQpGNbYMBr25q6Ue/52L5ERvst21/0CzUQL
	 g9n80gLivoKuwCGjV6zcerP5pnq0U9X56z1UQBovBxIUkP9DzzsLloRe4zIOTyuKsVFoO
	 +L3QIpBoMNS3S5Ek1fT15f7WYNSl5PQAYyIto6urVSbc98yPKATqvfTG0mA1HfVgJkt1c
	 yUwAXpNAKihbAa7cJSW02FohRrgbiLF5oVJBrUcRU7CrmvYiC4EyC1+BLSw0UBc/k9+5t
	 ujaezorc3r7tkf2Fm5bkpF+pSiTYcl3GLYxxBrwb474i2Wl/uTsDN4zwePce7yMxKew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258829;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Z2sZk2uaz0RlZZl62gklf1QLOziu9qTy6TDGBDX4xp0=;
	b=H8187DG+RZB82ggn2aSYSouoAeKmmy/mO338NDmVlKZ0CBGNEm5L9URZwoGVojSn8ABs
	 MjZOsxS4wP6RF9h+JfzbWh8J+uiKVjN9VnHfcmj01vmQ/UqVEWQnepjD7PxqfG6zG26nN
	 HeximBYtZd3s/b0pksN+Ct7Rc+KDCz4soETpbdekmbac+NpkxcT6LDXMhVF0Gpu7sq17s
	 4Di9yKcIOV7J5nbRhfXQpJqn652a8JyLBKrzrd4F2XxXpQOBKCN2i243r4Qny+yI+qc7k
	 Rg6DpXWzdMxHknSrjJUboicrG5v6m5Kw5Yn/O+EQfoepiTCkBghe90xqapvmrMpmf9w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=jnwkDlOI;
	arc=fail smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C87E2606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:33:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C87E2606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=jnwkDlOI
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6bc91681ccbso3778323a12.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:33:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797258827; cv=none;
        d=google.com; s=arc-20260327;
        b=qc92wjV2jJOwDxpmJe1pNETywiv+iS/xbh6sBHWVPS3mCOhm1L7RmEwqxfxomddPYE
         iqcdkGodpxM0TpRYJB1z0nhbTVkIdTGqs0Zz13aaJSOwDS6g3Cs6kkqQ92dXBXH87j4U
         Rrj14rDmH+fPZLhtNRHA8EFTY0GbGkSnLeH2K5fZpmL+ajvl3BeGQR/t4P5cTXNDxoF8
         txjd0PgAQW5Ejg6/4PDCjAex2QfEDuNuPbyABwvwr8hF6OpT+m8DwlopIiWGvhw1O8mD
         ZHbPZyjNIxdSs/y3RuVvpfXoHTAcmGYK/ZSPz5EpraLVc35ZJiJI1qTPdh+tvfMg+zKO
         07rA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Z2sZk2uaz0RlZZl62gklf1QLOziu9qTy6TDGBDX4xp0=;
        fh=o0dzAFK261/wT6BEQMcvDI4iUX6f+YQjhegS+iieiv4=;
        b=SO8N/4YvC28czVc2A7FowbciJQV60GG3lfzLQwuz46yu47XyoNpMTm35LNDLsjFcDF
         dbWt1R1QjimxEbygE4btalqOJalWVPfRXMosnN3tXyP364bCNbgAZ7tGJFl7VDnsP7vV
         MQV7m3xU16hlrw5EkueANsdQQ9clsZjnk0NCeZVlwTmOapNss6mF6HlnqL0bLx7wv5sq
         ATIVHP4fOrrKBDOxxRGHRbAGx1Mh4OSl2j7/fojaBgTH7hw0o9UiDkBIj/j/dZ/6HBGW
         2Ng4ioZZdnXrATfO3drdr2fnwJFSGvYh1LjV4dxyljWlJ7LW261KsOOWiqhZpk09NUZ/
         FAIQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797258827; x=1797863627; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z2sZk2uaz0RlZZl62gklf1QLOziu9qTy6TDGBDX4xp0=;
        b=jnwkDlOIuAJl0pm9bgR9v4LcbseahdT3A7nzv1MmFmiWWnNQUAhjGU2+yGf+LZnGG1
         ph220ezvxqz1GQOxzjRcGkhqxvZ/C+uHgj7yN9wtRfywFxzej+LQYAQMoIQJhhmZYEih
         HrwRBlTSfDs2cfZ47zaHtUA97AfTK9wyfV/puKNv+VGebcglOQkqQ1pfYWyaujjp4DBm
         Z8LS4ASBLQsWldIMIKkrbgaayf0ka1aJUeWd2DL5ENqpeF0wwRmzsKfPpsuLqrY6nIbp
         bNBJgTAok+BWSUuqRlwdOpNwcywrnsYW2GeQY/fYe7XHdWs4YirxsNOPQkBRdvxRGqnc
         +WLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797258827; x=1797863627;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Z2sZk2uaz0RlZZl62gklf1QLOziu9qTy6TDGBDX4xp0=;
        b=VZLZ50tcWwORacelVOoua0rUnv0XMKa6czP9u9DvQrnizacHslBDWUgrBYO2TKD7ov
         Fc1xi3iaw8TAAuIZhZFlODvhyz8TzvS28DxjAMbKmXf2+yrG0535dCEgUbdlMFc1PC6C
         gSAAOfqUeclZDpTs7Kau6kcqERrn1X4+CzJy4kmsuqDZzfG83cmampFzKu6MYb2RB39+
         ygFSAXkQzqZ83MgQT7LffKmWUvwa8iocTDvc7fO/CIiQ+TYRDQMB6TKSFBiqmUdNBcFS
         U9XTWS7DoUFRRDBdCTIXtFV/tYlbgcov24Lp72uTsoXCIgvASnGIsB34gHkOyDOa+Nf+
         ixlQ==
X-Forwarded-Encrypted: i=1; AL+hErGhya4G9mgJVvjn5Gk7WYlCvIfML3c8asNzhhZ5G9G/Q1Sg+EEtQXIhZoYRhldBDbaz1WO7Ul/AZzjGJJQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGDoGklZEvsFafDAQ2idPr8diEd2YeDYNsL2Bt8UKs4sNZie6D6
	IEekY+N0ICFijIlCbJ5wFewYpi/tWOOgsoMVpnoSH6H2+yfIdgAiQvKzxzbBTlPkmxARJVPHgNW
	hBTNbFgs48Oen+lgfUnSENREu4IIpq0bIYmcpHbxBsA==
X-Gm-Gg: AZFdTZfUPQ2vUvEmr+bcF6uZVe6Iqaor8zG45RH189pyVWtdPeszl70Eu0PEdH73J+7
	SQhmx4pvWzPcivWv83Uvz4fNRyD82z+OJlibDEcbv6HiCGH6UYHFUGjIJ8GabelqklY7lIGQ7DT
	sc8jnls2W0gYx0p8kwGHqpHvU9+HboUWv9cbB1lPdnJmrtVVO861x91zeQizs3qxrlPrwoAssY7
	Wmbi2DVjsX+m7nSu3JkJx/QPNK6RiMGYj7LCX+TyYPuyH1RDY1DlpeIWVGbnJoFF+WburdfFHEK
	bpbsCEjDZ90TnBVqWhYmOTz3o7bq4lEzK2f5+30ULhCgGoU/mF0MfrzbyVbVpc3zasFl6E8beUg
	zDERdmBU+Cad/GAW4ovWe0nCdpntU49rTBlRmx+YIBKoYI/JsEP/CwyMP2MoudZMa/GwCvA==
X-Received: by 2002:a05:6402:916:b0:6bb:7b26:d01a with SMTP id
 4fb4d7f45d1cf-6c5c9563ba7mr1692354a12.11.1797258827103; Mon, 14 Dec 2026
 06:33:47 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
 <20261211141119.1442608-4-vincent.guittot@linaro.org> <77d48803-c571-40b9-a3b1-b6ba89356400@amd.com>
In-Reply-To: <77d48803-c571-40b9-a3b1-b6ba89356400@amd.com>
From: Vincent Guittot <vincent.guittot@linaro.org>
Date: Mon, 14 Dec 2026 15:33:35 +0100
X-Gm-Features: Aa3M54q7dQ-Ulq_ZBEjdnTNv7C6FJ1VQL9GenHoolMjXa0dwl9AH3K_ugbpCRJ8
Message-ID: <CAKfTPtDYqfrrphVxGtvbwGkhXMOxPZjxRTuLGtrYEiHOf6B-1A@mail.gmail.com>
Subject: Re: [PATCH 03/20 v4] sched/eevdf: Reset lag at wakeup when prev CPU
 has been idle
To: K Prateek Nayak <kprateek.nayak@amd.com>
Cc: mingo@redhat.com, peterz@infradead.org, juri.lelli@redhat.com, 
	dietmar.eggemann@arm.com, rostedt@goodmis.org, bsegall@google.com, 
	mgorman@suse.de, vschneid@redhat.com, linux-kernel@vger.kernel.org, 
	lukasz.luba@arm.com, rafael@kernel.org, linux-pm@vger.kernel.org, 
	tj@kernel.org, void@manifault.com, arighi@nvidia.com, changwoo@igalia.com, 
	sched-ext@lists.linux.dev, qyousef@layalina.io, christian.loehle@arm.com, 
	pierre.gondois@arm.com, sshegde@linux.ibm.com, kayracizmeci@gmail.com, 
	tim.c.chen@linux.intel.com, elif.topuz@arm.com, qiliang.yuan@linux.dev
Content-Type: text/plain; charset="UTF-8"

On Mon, 14 Dec 2026 at 10:34, K Prateek Nayak <kprateek.nayak@amd.com> wrote:
>
> Hello Vincent,
>
> On 12/11/2026 7:41 PM, Vincent Guittot wrote:
> > +static __always_inline
> > +void clear_entity_local_lag(struct cfs_rq *cfs_rq, struct task_struct *p, int flags)
> > +{
> > +     struct sched_entity *se = &p->se;
> > +
> > +     WARN_ON_ONCE(se->on_rq);
> > +
> > +     if (unlikely(se->vlag == 0))
> > +             return;
> > +
> > +     /* Lag of migrating task is handled during migration */
> > +     if (flags & ENQUEUE_MIGRATED)
> > +             return;
>
> I'm wondering if we should preserve lag for enqueue from
> tg_unthrottle_up() too since otherwise, a throttle event that leaves
> cfs_rq idle will always favor the same set of tasks - the ones with
> shorter deadline - after wakeup if we reset the lag everytime.
>
> This can lead to tasks with longer deadline never running since the
> cfs_rq is throttled before it can run, and on returning, the ones
> with shorter deadlines will be preferred again unless I'm missing
> something.

Fair enough

>
> > +     /* CPU has been idle in between so the lag has been removed */
> > +     if (se->vlag_seq != cfs_rq->idle_seq) {
> > +             se->vlag = 0;
> > +             return;
> > +     }
> > +}
>
> --
> Thanks and Regards,
> Prateek
>
