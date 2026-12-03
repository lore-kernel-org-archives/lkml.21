Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796262103;
	b=d1Y4NQwh5amT5lrhZPJggXUrzYESTtVLGQ1JS1uDEULBVwMF8SwRvd/m3OqVuIowQ1j5
	 Dwj7m+A/kLVngunuyOpx7GKrOO+WauD5vyx+bsjT6Jaentr7ZtGSR6Li1E13hHEcn9iZf
	 1oaXus2SmfTHBlSYMhFmm1BTjbE7/ycjEIEJ8Ii62zk9N/38f3I/lcOjVJKfBXSLMFjMe
	 Jn2gk3DGz9sX9ManiHhnjTQZJOhB5svubKVvO9AAFiiLP7xWc+hjtxqu3Ij5BGqXzPFB3
	 u9Fc/Xc7SxsSipLyA1QH1wT3Zp0JlZur9Vz8FJwYT0v0W7jks2NwjybUYL69CGeF64g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796262103;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=quNn1aNzpI15uf5zTOS+zYnchLCGgTqb8g9zifI/XBc=;
	b=k1RB/rhX+hv5uXgfxiuND2Ny8tEZxm1e/sV1TINIZFrTC6GK5AdaNtEiIwlZa4ow28WE
	 51JooN0ZoDo3KTr1FZp2lKkxE+5fXu/EBOhMmyZqYBI3SgQn/71kuZ3FnijqXGPuwj9is
	 yW1j4f6sZaRQ4clMA3bJMhLYTYwxeJJJ5SCPu7iCjq3/janjJi/H4d7bmY40I0ltbam+b
	 xuHINDBxGDp94gSUPSieHfC27QcqwnVFpkXyMBhrFCvIAqMpixrU1aUpVw3z+7EnKeNmC
	 CRpl503ac1zC8EHqnPmXbC9qKg1STfGAorhuxI4EDmpD9rG2j+se0IEtu9uOW1AEjrQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IW0r2lP9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E8A2606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 01:41:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E8A2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IW0r2lP9
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so127365355e9.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 17:41:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796262102; cv=none;
        d=google.com; s=arc-20260327;
        b=ep6/j4s4hJF8Hm247qoRq70LXFnVtUH1KINqjqvHq/T07GNro2kRYvSP4Uj8Y9mrwf
         CsjgoM6BaJnb9RiM2wZv7PIfxX5SUu8j/JMGJHvpdZEue+FQqHAVAYFX6/1/RKzqbo+C
         pnXpZ3EwIplnvIR6N+nGno5+1WBVeMKC2P3Q3YgQ1r43VRWnxYJNoCHSi+9wDUYyefhm
         39qlE0X/mKrVpsC31vKx/YvJ6fy8bFyE3cP58XgsIVvcO/WaKA5eZFH1SbIuWmjbS1Jc
         GGL/Dhgr08j5nrcRaWOM1Nnhv+yx3HVLO/cmyWSqEPxORyZNBxQjkyzHIjwW8Cm7rrL0
         Q4PA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=quNn1aNzpI15uf5zTOS+zYnchLCGgTqb8g9zifI/XBc=;
        fh=6ASOdg3EZC4oEdnqDizwcEGQdW730xLw83C9TOt8BY8=;
        b=ChCnbdDqU72Tcl4QL/592wPOiKQgiy2wxYXw2zrBAzFnppwFYllF8tekjvi6lKgUj7
         uljoft8HhXVnGPcTmdNtodH+wp7PlAh+Vn1QLWnWpplmTIvDMbES+eJQmzCBANPG8aM/
         7mpiAyZsI0INtjUcAvU6NoQ1i/+mYugNF0rZ7KlKH1SOlrp6yc1mlPkApZQW8vBdK1TN
         AutXSpVYR5HRAgpp57g1eigLwB3k9jN4Wz1RlLbkO0OeDNCVa6pTE0kz4XzLGVqYbKFn
         vBjgygaT7iLoZSPy4RsQR/L6EnnZDRUcihbvorhAaudghU0JZDqcjCjocS9E9KrOuK8a
         KZOw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796262102; x=1796866902; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=quNn1aNzpI15uf5zTOS+zYnchLCGgTqb8g9zifI/XBc=;
        b=IW0r2lP9mIdI2bHeuHcQfJkwh/Vw9fPPzPqdZXF0FZk7P37ba2lCXh9RjLW2cPJdso
         9ohC6DxxxbrtMJO9DHPc60bnArS/YFt847Hsm83f2IULpK2IezE5qmUlqpZiFmTqYGSO
         F7Oo3cIPkFXEpEyG96/c0G8GYZ2xkfT4qzS1HQDRlFr+MmFgebU/ZSgPnqyGJwoJGFbl
         5a2z5MBWGBi6OYdxUCqBr0SCmY13/KuVip7Bp56AskPj7V/iY+er9gWZ9ToeVU0zP+bQ
         RMVSepO2fBCoXu/xd8GdntBYNDG094ztOMfYjIizokKdziKkfXHT5urT7JCKL7g9ekC1
         qZAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796262102; x=1796866902;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=quNn1aNzpI15uf5zTOS+zYnchLCGgTqb8g9zifI/XBc=;
        b=Shej42DGGjEMy/XiIoBtkbBJlTv4XFajjIULE2IXBnhBDNLnezME5Tir56jqLCvKRW
         cIgNvE9VdoBET+XhDcZ3PECvLMTXkj2/717qTIedYQvZ9miea7QhHEJLN60qcRW3htzJ
         mT9zA/F6Qf0p+xComfM9HlZsC3lv84PHXFMGooFKpt8T9+AkMahZTCyjn5/y4I8OnOBQ
         n3d9aCThDm2q8Xmfej+9DLM8WGFzjNswvy/a9ODry7dXkxcRsehQ1f8hrTCfzcfx31nW
         FXnmxnmllI58QEWgTekun75AluDXmMLoZF6OFygF5X77ITniXmLUfF0XV/9OCwrzecLm
         zO1A==
X-Forwarded-Encrypted: i=1; AL+hErG9j0ohG0kOWA4iwnCEWjyjGtsV8YPJOinV3A5xx5Gs4Xo53ahiNIEoBlm0izenRi1MW+lLdYV4ERVAub4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/LCrILnZXYC5rkiXKJ6xddhylp3HlD+L+q7YTN7iBsSpiD723/
	iDmKSpNJbsB6mC1p4xvtYwkTw72f3GrBoW7D4Ujys27qgYabysXNHDDy2JFp0G3lh9Qv/BvleLM
	lMigAryZm5O00c67qZ3ClhFy6aTAF2RVGFOABJ1g=
X-Gm-Gg: AZFdTZfcE5X0TyCi/JYIsv3tCXxBiOA6b8S2ihw50tuwhSEuDY6+FHvkJwfpVn6zeFA
	4sF82dzfW/iBuKX7zRUXQIp5PprV+AV+kAAGXmqV9ck66B1iDox5D+NiFv+qjpEFPznFgYAcqeV
	nVxNJxx2JOEN0/GkHuj8OOEFKVkCPbBWloXwNwD1Es5re519gwDD4jX4PqnG0Vvo23KJwnETxL7
	41v75+eLX3ZO8SEt002LEloJuHANPYVsZqWWSjalbGc/tD9s/FD95WPKudwcqoEiI4ni/4ipCGj
	2Oa9s/JBJyYg2muzx8CVBA9oGJQR70NJkD9UUoDUdIHFStLyix1hDCxVQugXZCho/b0RiLs9Ys5
	vER39SaUew/9Sn5ORi33it7IsRt+2vprrhLuW47YPnxFYLJvV+2n7BG+dmv82OQk+DjuIWh1suH
	Q9a4YLb+ChCGln6PrGqQ==
X-Received: by 2002:a05:600c:4e0e:b0:4a1:da58:1ee with SMTP id
 5b1f17b1804b1-4bb88938dc9mr871632325e9.31.1796262101178; Wed, 02 Dec 2026
 17:41:41 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261128142729.3756679-1-kunwu.chan@gmail.com>
 <20261128142729.3756679-3-kunwu.chan@gmail.com> <f9578a29-46c1-464e-9861-f3967a00275d@paulmck-laptop>
 <20261202174020.GA4092025@joelbox>
In-Reply-To: <20261202174020.GA4092025@joelbox>
From: KunWu Chan <kunwu.chan@gmail.com>
Date: Thu, 3 Dec 2026 09:41:30 +0800
X-Gm-Features: Aa3M54pogr2jllm7FnBzMZ_9GoeaRBFRYRZ6gY07SIARKla4X-qOgZK6xFRmRrI
Message-ID: <CAN_Opa_3pbQ+BLe6szQivqbUPLJ0RuGpCbiRj+_dh6broMJ+3A@mail.gmail.com>
Subject: Re: [PATCH v3 2/7] rcutorture: Require debug_objects flag for
 debug-objects test
To: Joel Fernandes <jfern@kernel.org>, paulmck@kernel.org
Cc: dave@stgolabs.net, josh@joshtriplett.org, frederic@kernel.org, 
	neeraj.upadhyay@kernel.org, joelagnelf@nvidia.com, boqun@kernel.org, 
	urezki@gmail.com, rostedt@goodmis.org, mathieu.desnoyers@efficios.com, 
	jiangshanlai@gmail.com, qiang.zhang@linux.dev, linux-kernel@vger.kernel.org, 
	rcu@vger.kernel.org, Kunwu Chan <chentao@kylinos.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Makes sense. Thanks, Paul and Joel!


On Thu, Dec 3, 2026 at 1:40=E2=80=AFAM Joel Fernandes <jfern@kernel.org> wr=
ote:
>
> On 12/02, "Paul E. McKenney" <paulmck@kernel.org> wrote:
> > On Sat, Nov 28, 2026 at 10:27:24PM +0800, Kunwu Chan wrote:
> > > rcu_test_debug_objects() checks for missing callback and barrier
> > > operations only when ->debug_objects is set.  With the flag clear,
> > > execution falls through to the test even if those operations are
> > > missing.
> > >
> > > With CONFIG_DEBUG_OBJECTS_RCU_HEAD=3Dy and rcutorture.object_debug=3D=
1,
> > > the trivial flavor can therefore call a NULL function pointer.
> > >
> > > Skip the test for flavors that do not set ->debug_objects.
> > >
> > > Signed-off-by: Kunwu Chan <chentao@kylinos.cn>
> >
> > Nice, but one issue below.
> >
> >                                                       Thanx, Paul
> >
> > > ---
> > >  kernel/rcu/rcutorture.c | 9 +++++++--
> > >  1 file changed, 7 insertions(+), 2 deletions(-)
> > >
> > > diff --git a/kernel/rcu/rcutorture.c b/kernel/rcu/rcutorture.c
> > > index 67fc770abc102..1648e6369d809 100644
> > > --- a/kernel/rcu/rcutorture.c
> > > +++ b/kernel/rcu/rcutorture.c
> > > @@ -4774,8 +4774,13 @@ static void rcu_test_debug_objects(void)
> > >             return;
> > >     }
> > >
> > > -   if (WARN_ON_ONCE(cur_ops->debug_objects &&
> > > -                   (!cur_ops->call || !cur_ops->cb_barrier)))
> > > +   if (!cur_ops->debug_objects) {
> >
> > Could you please do something here like a:
> >
> >               WARN_ON_ONCE(IS_BUILTIN(CONFIG_RCU_TORTURE_TEST));
> >
> > This allows us to spot this sort of misconfiguration in things like
> > torture.sh, so that we can fix them.
>
> Paul's suggestion makes sense to me, I have proactively applied this 7 pa=
tch series
> for v7.6 for further review and testing. Thanks!
>
> Don't need to send another iteration if this is the only change for this
> particular patch, here is the final patch:
> https://git.kernel.org/pub/scm/linux/kernel/git/rcu/linux.git/commit/?h=
=3Ddev&id=3D46640c462c609b28547d1f41a40c43640bc4dad7
>
> thanks,
>
> Joel Fernandes
>
> >
> > > +           pr_alert("%s: %s does not support debug-object testing\n"=
,
> > > +                    KBUILD_MODNAME, cur_ops->name);
> > > +           return;
> > > +   }
> > > +
> > > +   if (WARN_ON_ONCE(!cur_ops->call || !cur_ops->cb_barrier))
> > >             return;
> > >
> > >     struct rcu_head *rhp =3D kmalloc_obj(*rhp);
> > > --
> > > 2.43.0
> > >
