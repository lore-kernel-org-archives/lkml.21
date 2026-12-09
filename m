Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796843001;
	b=Qk81Qyy+phxc6UUrElb04GTweI1FCw6HNZ9SSDGeh/aPVv49Z0tpWShXaVAcxhgMz7Ui
	 UWAyRnoPsvaQ7cPgb8P0fmXj4//rTYOuzDhEdl23jBuQyg1mAU0Y7wVjCIjOOXPZuzr0/
	 BUj2Mxxyk3Rzt0Rv8F9wkPNjsUOTo1RhMJR5ek9Azyj9I69FLoctr+jjC00CK2LdoNv/d
	 1USkdbcwbz1DUpAoi1Sjs30aHu9yUlFfQHPaYlrg6fNtNIOQBPjDv1nwxNAErKBNWksnd
	 xrDek0cC4EX2I6DiFQ170foYmNnwe9asF8Zs8td4zUkG2bx1Hcg9ozXiHNc4i3MZ6FQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843001;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=PAvfciefYIedeHM5Olz8f6w+Vrj+W29cImXDu0pYwvQ=;
	b=o4/9NPpDhtcz6uzFCJEw/UTe+WtIzHO7zyFRyawd2UJX5rqvWJbvDqFd/xKausgLaLxf
	 E4CNw/yKlMMMuC3uSEmpteAfo+V1TRclGiyhBChTycLTykj9xZ4JilOUBIdQkXboeqhrK
	 5B2521vUbr8L5rlBBUAoZjW3KyyxpGG1SPe0hH4Qyv/y9iodox191LbIXWv/Pdnnq7fJw
	 CKN0ygXNokVk0ZAD23SUcUpGYlEG/XnPcEWoJKaFFjYNVS8mSNF5lQC5KI8m670flARzl
	 u5d/EMzyfcgedt6cOM6/3NiyV4+Pqlt4eXlVow4u/eLfgZRLk9yyXt7tOf7TiaRS4OA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Tv7abzqW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45998606A688
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 19:03:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45998606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Tv7abzqW
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c5235be7be9so182788466b.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 11:03:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796842999; cv=none;
        d=google.com; s=arc-20260327;
        b=I0neZ3FqmDY5jie9v33xYbX5beSBE1BEUzgBcPuZPfqpsnJL7MAOhGnm/Gyw0nxf4o
         8ATWrOUFWqMcqBtieBXyGIlDvw46qu7XdH1vDSH0Tx+GXl3GfQ8Ur9yy7RoRbcXG4sey
         /D92Cg490xX/u2kl+s5dlS9kCc6tujuPTc9g71l9Y4R11H7FitqcxHC0uSSrLvG1rFFe
         sUNNyrhfhwCsIoMCl3ICN+V2ToSU0uFPqDz1DDu/FasQElwgLcu0YxMi2574OQdWO9uy
         m+KkWpPQdbwzeWnULgUyKxkic7bi/0XRZdl31kZY8zP1HAtC5qzrSVGV/YwRVuaZ9LIW
         fEOg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=PAvfciefYIedeHM5Olz8f6w+Vrj+W29cImXDu0pYwvQ=;
        fh=cEznOXeT2IIUTNwA+gjNWM8yx/oKFE9I+8KCan+BWdU=;
        b=S/8fbUXOkf50eQfkllk6qowyOocwc+Gv42jjb2QSCT+yWPMXlpUB0FBOPIrT4bsSS2
         Iclf/3n4EyCgH1uQtvsxNtQm+m0y+KuOvkwsujYX4HhKPqOo4h7KJqU7aGbQP5CK4XHP
         Sp+tcQfasA5/Mir1XBXy0S7rlSzJzR1f8GIBAjxEShXRKnmt1UKrkRNc87CJRfqFpoqa
         BLkILgsdQzGU6HWVcAFnQEi57RR/VHd63qsf04248gK0oAI1dVqmH6X9u8v4fwx7XOxF
         uW7SykNukjO2ruGjMNIvLI7dqCxgJgBaY8TBKP8Eu49YP4mMTN6b3j/EHngRxASK9IBn
         wR7g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796842999; x=1797447799; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PAvfciefYIedeHM5Olz8f6w+Vrj+W29cImXDu0pYwvQ=;
        b=Tv7abzqW9QSqKfNodX4s5PqblU5qrgN44yzORq2xS1+YMBLLK6/IwX3e+LKCK9rh7i
         1wnuaELYKOTdZ/j/NfooMYJENjKvYsg+e3gsfSjnGLxRyIyd6ZjeaR2KRUGXKZB3BI4t
         opQnUx8bCS9sRIWCa/QQgPg7f0kp/z+hDdqzceu0XimN1SjOT3h7zIawUBPv4wnd/LPv
         VSLfQNKGNWDm0aoz8jsSUWq/aXh/el+jNTyWMQSHk8J6P+G6q/hlmmFQ9j47VlhMMdCA
         jH+7MSetn8vnR8FovM6w1HwVQyPCBiogErBmVXS3gaNqMN1GoC1IDh6Il2FrHYe6XckH
         kflQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796842999; x=1797447799;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PAvfciefYIedeHM5Olz8f6w+Vrj+W29cImXDu0pYwvQ=;
        b=WQFHiqkl8IWEkIpl33eTKq9K8VoJluvGJF1YqLS9k0aZ9MPMKXp8R4Sgs/TpRL4xTx
         +tjhBQrZ/6t4FVyBRmwqGu3R+cc3WMBJo0RGrhsKPhZ9WTGFoFJ6tA4hzZ1gcYCqgnhs
         QVypFvuXh1Iy3mpJnUEdMUJzFgk5ljUY5Yy/jLUDIqDtPjky+8yFRrs5erwoz45Pljkd
         AAzHMP0amxUx0OqA4vbrzidJHUaJ7gOTeU+Zz5lTT7sQqlgn2CaiE9nMUOMV2omGiGJS
         tKvAZe4k9KMSEYWC6071GSqg+WM8U/TZjBCntxei9yQAHA156/kABT7cnTF/zJwiSRkD
         X/gQ==
X-Forwarded-Encrypted: i=1; AL+hErHmApfI0PTlQXUXP7xDIV9hUrldk5eKO7RHGraO0vufAJC/CVp0HnoY78krw8E9YcAr+v+VeeaYMIYwj6E=@vger.kernel.org
X-Gm-Message-State: AB4q+uEhS8QWNxK3tzci7otbqRpqb4YpGSdhKpZn/cj/VKoiLSPu+DKz
	F4riWSp9sEvGsvSNZgJea85/5zbxw/VbqRVgtQfL2mHN87/NzEKGOcaRzMwBEYEhECTZ69gXxXK
	ssen3sWGvDr+FqYSLsjvPWsXKtgS+iXESM0Q0M8Pc
X-Gm-Gg: AZFdTZeMcm6ezPutHsv1l2e1ysSkB2cmni8S8IO2Y0ydZ+go3zRPuk0p85KHZ2Aj90F
	WjqioTbfxJKLJe9ui7cj4NQTSQ+lsDTi3Uy7+sFqCry3yWR3I2xDM0dp5zP1XAe84E3PrJ9ex8z
	GwS+i4Ea31sRuNtm49Daaua7OrTnwOqc6JPAHI8l4+jqIB45jcP2tjwwbb7UFt6atevuElI+01A
	OfNln4Fq1dpOpSPEf2IeJlK464ndcm0vOuDAW7nBwM5LvGb2AH/A1jz9VGklQiggz3Qc8vD/OJ7
	Xzm05pLXFX3JZAYcMlh4XYnYff2C1cc7GH2NO83bjPvhJqqQk65idEPgP2jWYW0xdYUiIzZ83U4
	lofYRBQeBQfoUIhxBPVa0sqr9GLKkHC8Vy5AE1gzVdVs1FB8R4RFg41dfeAawdABfhQGgNOtWRm
	ZL7nMoZ2w3qbA0wkQ+F0F0FGXrGuhwWjj53G8cz8CrOcOnWJzLifANcQhtakK29IAMOr68Ut+JM
	vfyognWLeUAI+RXEF28EVwJFEsotI+6bQ==
X-Received: by 2002:a17:907:b043:20b0:c51:982e:28be with SMTP id
 a640c23a62f3a-c55963df8bemr236530966b.26.1796842998136; Wed, 09 Dec 2026
 11:03:18 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209163830.476066-4-jthoughton@google.com> <bebae30ad1c86873b94ff81f011ae4da1a01773077e26f3f6c1389be73d16dac@mail.kernel.org>
In-Reply-To: <bebae30ad1c86873b94ff81f011ae4da1a01773077e26f3f6c1389be73d16dac@mail.kernel.org>
From: James Houghton <jthoughton@google.com>
Date: Wed, 9 Dec 2026 14:02:40 -0500
X-Gm-Features: Aa3M54oAArMCboOP1iOnHEa9FfWRA8TGj7a28hHROvnQdag5DVkE3eHKrePNavU
Message-ID: <CADrL8HXptMk8uP4CBD2fjOuMXxNxQBx0+9vQ_WuUC1X=UkaAuw@mail.gmail.com>
Subject: Re: [PATCH v3 3/9] bpf: Fail sleepable user copy helpers when
 current->mm is NULL
To: bot+bpf-ci@kernel.org
Cc: akpm@linux-foundation.org, viro@zeniv.linux.org.uk, arnd@arndb.de, 
	seanjc@google.com, pbonzini@redhat.com, jmattson@google.com, axboe@kernel.dk, 
	chleroy@kernel.org, david.laight.linux@gmail.com, david@kernel.org, 
	chris@zankel.net, jcmvbkbc@gmail.com, dinguyen@kernel.org, 
	schuster.simon@siemens-energy.com, dsterba@suse.com, ast@kernel.org, 
	daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, 
	kpsingh@kernel.org, matt@bobrowski.net, peterz@infradead.org, 
	mingo@redhat.com, acme@kernel.org, namhyung@kernel.org, rostedt@goodmis.org, 
	mhiramat@kernel.org, linux-mm@kvack.org, linux-fsdevel@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, kvm@vger.kernel.org, io-uring@vger.kernel.org, 
	stable@vger.kernel.org, martin.lau@kernel.org, yonghong.song@linux.dev, 
	mason@kernel.org, ihor.solodrai@linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 12:17=E2=80=AFPM <bot+bpf-ci@kernel.org> wrote:
>
> > bpf: Fail sleepable user copy helpers when current->mm is NULL
>
> TL;DR: Behaviour question: with current->mm NULL, bpf_copy_from_user() an=
d the
> dynptr variant may now return -EFAULT for zero-length copies instead of 0=
,
> unlike the _str and task variants. Not memory unsafety, but the patch is =
Cc:
> stable.
>
> > diff --git a/kernel/bpf/helpers.c b/kernel/bpf/helpers.c
> > --- a/kernel/bpf/helpers.c
> > +++ b/kernel/bpf/helpers.c
>
> [ ... ]
>
> > @@ -664,7 +664,11 @@ const struct bpf_func_proto bpf_event_output_data_=
proto =3D  {
> >  BPF_CALL_3(bpf_copy_from_user, void *, dst, u32, size,
> >          const void __user *, user_ptr)
> >  {
> > -     int ret =3D copy_from_user(dst, user_ptr, size);
> > +     int ret =3D -EFAULT;
> > +
> > +     /* Sleepable programs may run without an mm, e.g. on kernel threa=
ds. */
> > +     if (likely(current->mm))
> > +             ret =3D copy_from_user(dst, user_ptr, size);
> >
> >       if (unlikely(ret)) {
> >               memset(dst, 0, size);
>
> Does this change the result of a zero-length copy when current->mm is NUL=
L?
>
> bpf_copy_from_user_proto declares the size argument as ARG_MEM_SIZE_OR_ZE=
RO,
> so the verifier accepts size =3D=3D 0.  Before this patch, a call such as
> bpf_copy_from_user(dst, 0, ptr) from a bpf_wq callback running in a kwork=
er
> reached copy_from_user(dst, ptr, 0), which returns 0.  Now ret stays
> -EFAULT and the helper returns -EFAULT.
>
> The dynptr path behaves the same way:
>
> kernel/trace/bpf_trace.c:copy_user_data_sleepable() {
>     if (!tsk) { /* Read from the current task */
>         if (unlikely(!current->mm))
>             return -EFAULT;
>     ...
> }
>
> so bpf_copy_from_user_dynptr(dptr, off, 0, ptr) now returns -EFAULT witho=
ut
> an mm, even though bpf_dynptr_slice_rdwr(dptr, off, NULL, 0) hands back a
> slice and the copy size is 0.
>
> The zero-length result now depends on which variant is called:
>
> - bpf_copy_from_user_str() checks "if (unlikely(!dst__sz)) return 0;"
>   before the new mm check.
> - copy_user_str_sleepable() checks "if (unlikely(size =3D=3D 0)) return 0=
;"
>   before its new branch.
> - bpf_copy_from_user_task() returns 0 for !size before it looks at the mm=
.
> - The tsk branch of copy_user_data_sleepable() returns 0 for size 0
>   without an mm, because access_process_vm() returns 0, which equals
>   size.
>
> This is an edge-case change in the return value, not memory unsafety, but
> the patch is Cc: stable.  Would it make sense to do the size =3D=3D 0 ear=
ly
> return before the mm check in these two places?  That would keep the old
> result for them, and it would also avoid the warning that the later uacce=
ss
> patch in this series would trigger if a zero-length copy reached
> copy_from_user() without an mm:
>
> ba06d4e01a1a ("uaccess: Refuse and warn on user copies when current->mm i=
s NULL")
>
> No later commit in the range 322f85d41002..1efb8e5831e0 changes this.

Thanks, yeah this is a good catch. I'm not sure if changing the return
value in this edge case is a genuine problem, but I'll add `size =3D=3D 0`
checks (two of them) in v4 anyway, unless someone tells me not to.
