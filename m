Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796703179;
	b=d+t1exIjMpX88zKsL98BqwiJnl334Y4YzAxt5t5H4fZNpdcon0sIq4vAXE50e6l+EDQ3
	 kfgtlGQwtx5vBL5PrqyHhAqpjTnUldc1VoAM1sq+8+UEMZ47ePMq8FmEIe0FyMrCgYK6o
	 2iiV1Y/8DVGiwjUeTUSv4DdvLEpPcNRxrYJQIjetnCYv8NhBEEWFYtOilShTaCtGzdDO8
	 A0sPJHdkE5S/OBSqDIzspq779YpMYtFEAn9N4scqXpYP1gF2/T5VDmKgMCP9BDx7lzH1r
	 TLDdrwwpuYH11F4Q8Ec4lkGQNpZHcGA3GT4f1F5tYKC3756eo+3UYS8sP3kGI8MwZIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796703179;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Subject:From:To:Cc:X-Mailer:References:In-Reply-To;
	bh=eZRqZ01kAbdgzmL+mJr6fU6fUy/PwDWM3MSs60t3rao=;
	b=FSlSFm8rho3QrLUVfxQriEo7tAcsV/XBor6VSrzhBLgC4isLCOAnfR9B8uQ76HqSrwhW
	 3nxEhIzfhzKMFIzXeZEa2Wf3Guzh0Nt4bpYic9TDCyd1cr/8TKqCpDge21ovNx5Anpt6g
	 ZunACd1cm8JzaAinBwXTm6p+IhaOCJj2qSBxg9ZANgCP/K9ugJpes9X1p7aWWgr+DrpWo
	 sXShhoAVm1oLBwjEKqh8vNCvEL9cw1yDLjc/3la+Ya6XK61BFgJAhDTfTHfS44Gfc0YgO
	 2q8Aelap4OdI9KR5Vae/f3t8fWZzZ5hQRjgA/sFbFkWWo1wfNne32j8Jv1q82/bCreA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GL3o2mzf;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE3DD606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 04:12:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE3DD606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GL3o2mzf
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8c20d68c83fso291713b3a.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 20:12:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796703178; x=1797307978; darn=vger.kernel.org;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=eZRqZ01kAbdgzmL+mJr6fU6fUy/PwDWM3MSs60t3rao=;
        b=GL3o2mzfkW9079DmQ1s7V0VVDPnmUj1qp+79y7au9JYi2CnKxSajZt3/GwBP+C1r2I
         u+106DR850zDVIir9SsO/aRvl9PaSikwl7w/VJdDNklk+HI7nsMFZ9Fqjl1OPbRjgEb5
         +nkKvrIyJk4m+il/ikJKLxF02poY05Lk8HPgAjEoUGn4e75Si3exeAHx7FagWNXQulRP
         ZIX44Y88ePrxaU6uJgeKV/heXE5QMRr6IHgZkhwqFpcku0ymobcSlJb88S+KjDtixKXx
         f3JHr8/QNH7SosqjeXrVfC1p1uJ7CEtgaHvcNbM44Otvi2yAaT1zfZ6OaLFyx7n2hZWy
         +t4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796703178; x=1797307978;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eZRqZ01kAbdgzmL+mJr6fU6fUy/PwDWM3MSs60t3rao=;
        b=19ClOdc+SGURVkl3XFzr4qlmpGZnJefWVEQp2mgwXz+aZWaR5qxt79hZ0uzmvc7plX
         q3jx3QaO+sUIBpuXf3qy6cZeQb6f0OQ/BKXdV25/pPOFBIE3/uDN+bUgQxW5qjbs72HB
         7RVS0Uhw4Gbae3gX6wEdyIZkJfB/b2g5vZHiZkNF/IaAD2K+Ya/d6H1fBxwZs3wVVclR
         nCFZ4+/dn0WyPq+isuY8rJtdrNU7lE0LPFlM8TUdSM5FCXeJza0QToldogGEdI/TqtE9
         Jh97jgVMPIPnRfQssYG+s6jDPwEp/fY2j4pCXDcL106+SPcd/WZM0ngUf2qVfzwxv4wd
         b5KA==
X-Forwarded-Encrypted: i=1; AL+hErELV/O6f8VV20Q+R8lJJYcbMMd80306rIUCqTcLPwTE5yq0ltbcXp2pDsXeWkrgjJSBFOdNX8f3EBOdRYE=@vger.kernel.org
X-Gm-Message-State: AB4q+uELfjHJCnn9PFi56jGyk4C+UUmaGGfFTxJg99b7BxlceeREgp8/
	nu/2RreSVupJ+shBVtsCbJnTD+58fobJBnXQi7tcAfUTTST8+iN5yyGq
X-Gm-Gg: AZFdTZd6Dt0BnjeTHJNcGYqTWZ+mDPVX289itRp8eeHKXWwyOtek8x75Qv7HoKxoeEe
	HKE2UxcrN6IOqIzCFXAMMtAPiJQWUYDVFUwCe7P7ugO5YYWwnIIUT+e58qmSPsvZhpFgR8lYmJP
	oyN/8WaB7/ccDS7MgtGC9N7quwPZqUqNfWW9WvSX3ydVZMSk9pM14+ypJmj9d1BEHcfMX1fEKcT
	ERsJOiLCuB9bjuEcMVM7uPoSOX4lHGPj6oYPp2DbMSY7O0j6tnpHr1j+kQW8YKZn7cdqca0yp+U
	b+6y1qVI9qyQFqbF6L3nkLOqBat/k+fRSY5QHFiSE6zPvxIgnWsG139DC+hxKkLobVz81Z3sXUP
	y4NQ1iJ69+hSKQ2/QaZMIeNz/HwjKevNKNCp5jzJAwQK0GmdKDy27GNl5EHeyFc7N8UMk7tmN8P
	nrAlAENRduiIb9s0gQ32lw4kZZUJgGr/F8+9cDL6ggebc2l5qtiaP4d74DXmE7R3jCaShillhOI
	DdZuKuBmgdhzP8TIjBrtojvGbgmlip4Od+iJw9rAdrrBC5Hjax6WQhzjads74kKvoekprqWBRZ0
	kJnShz58QUAkxF25nWmG6Jil86+//+UUpqU5efeU4vPpHROuGWtRKZDP/vkv+NHWq8dT4uW/lUq
	uulC568zltYR9Bkq24rtDfcmsdXh88C418NQ=
X-Received: by 2002:a17:90b:1cc8:b0:3b3:f97d:608c with SMTP id 98e67ed59e1d1-3b84bd6303amr987001a91.7.1796703177816;
        Mon, 07 Dec 2026 20:12:57 -0800 (PST)
Received: from localhost ([153.61.198.240])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8df62c4e1ddsm4970869b3a.25.2026.12.07.20.12.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 20:12:57 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 08 Dec 2026 04:12:56 +0000
Message-Id: <DNF24CNPGA30.LTQN77LZBKR6@gmail.com>
Subject: Re: [PATCH v3 6/7] bpf: don't trust a task's parent and group
 leader
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Chris Mason" <mason@kernel.org>, <brauner@kernel.org>,
 <oleg@redhat.com>, <ast@kernel.org>, <daniel@iogearbox.net>,
 <andrii@kernel.org>, <bpf@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Cc: "Felix Kuehling" <Felix.Kuehling@amd.com>,
 <amd-gfx@lists.freedesktop.org>, <akpm@linux-foundation.org>,
 <peterz@infradead.org>, <mingo@redhat.com>, <kees@kernel.org>,
 <tj@kernel.org>, <bsingharora@gmail.com>, <eddyz87@gmail.com>,
 <memxor@gmail.com>, <yonghong.song@linux.dev>, <martin.lau@linux.dev>,
 <song@kernel.org>, <jolsa@kernel.org>, <emil@etsalapatis.com>,
 <ihor.solodrai@linux.dev>, <jason.wessel@windriver.com>,
 <danielt@kernel.org>, <dianders@chromium.org>,
 <kgdb-bugreport@lists.sourceforge.net>, <sched-ext@lists.linux.dev>,
 <linux-mm@kvack.org>
X-Mailer: aerc 0.20.1-357-ga8fcb8d99360
References: <20261207195925.14861-1-mason@kernel.org>
 <20261207210718.14861-7-mason@kernel.org>
In-Reply-To: <20261207210718.14861-7-mason@kernel.org>

On Mon Dec 7, 2026 at 9:46 PM UTC, Chris Mason wrote:
> +/**
> + * bpf_task_from_pid_rcu - Find a struct task_struct from its pid by loo=
king it
> + * up in the root pid namespace idr. This takes no reference, so the tas=
k is
> + * only valid until the end of the program's RCU read-side critical sect=
ion.
> + * @pid: The pid of the task being looked up.
> + *
> + * Programs can only read through a task's real_parent, parent and group=
_leader.
> + * With this function, they can also pass these tasks to kfuncs and help=
ers. For
> + * example, this checks a task's process and all parents of it::
> + *
> + *	t =3D bpf_task_from_pid_rcu(task->tgid) ?: task;
> + *	bpf_repeat(100) {

this such an old bpf code style :(

> + *		if (!t->pid)
> + *			break;
> + *		p =3D bpf_task_from_pid_rcu(t->tgid);
> + *		if (p)
> + *			check(p);
> + *		t =3D t->real_parent;
> + *	}
> + */
> +__bpf_kfunc struct task_struct *bpf_task_from_pid_rcu(s32 pid)
> +{
> +	/* For lockdep. The program is in an RCU section already. */
> +	guard(rcu)();
> +	return find_task_by_pid_ns(pid, &init_pid_ns);

and with ...

> -	real_parent =3D task->real_parent;
> +	real_parent =3D bpf_task_from_pid_rcu(task->real_parent->tgid);

This is not equivalent.
This would be better:
__bpf_kfunc struct task_struct *bpf_task_real_parent(struct task_struct *p)
{
        guard(rcu)();
        return pid_alive(p) ? rcu_dereference(p->real_parent) : NULL;
}

> +/* These can point to freed tasks, so programs can only read through the=
m. */
> +static const char * const untrusted_task_ptrs[] =3D {
> +	"real_parent",
> +	"parent",
> +	"group_leader",
> +};
> +
>  static bool type_is_rcu(struct bpf_verifier_env *env,
>  			struct bpf_reg_state *reg,
>  			const char *field_name, u32 btf_id)
> @@ -6665,6 +6670,17 @@ static bool type_is_trusted_or_null(struct bpf_ver=
ifier_env *env,
>  					  "__safe_trusted_or_null");
>  }
> =20
> +static bool is_untrusted_task_ptr(const struct btf *btf, const char *tna=
me,
> +				  const char *field_name, u32 btf_id)
> +{
> +	const struct btf_type *t =3D btf_type_by_id(btf, btf_id);
> +
> +	/* Compare names, as a module's BTF can have its own task_struct. */
> +	return !strcmp(tname, "task_struct") &&
> +	       !strcmp(btf_name_by_offset(btf, t->name_off), "task_struct") &&
> +	       match_string(untrusted_task_ptrs, ARRAY_SIZE(untrusted_task_ptrs=
), field_name) >=3D 0;
> +}

drop this part. it's only partially correct.
task->real_name deref will return legacy ptr_to_btf_id.
This is known separate issue. Above hunk doesn't close it.
There is separate effort to fix it.

pw-bot: cr
