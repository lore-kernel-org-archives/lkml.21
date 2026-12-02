Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796232560;
	b=lKF0kjgHF4+NMIuK67Y90smqfjGV8NEoSPSZj2+NWPhoP91CjFUhZDprD8OU9NtcyyTN
	 oU8iWisXLjaf8COJlH5YvFHnkSIMzkNly3sr011Dx+9HTRwKoNQmMpO8SsbMgx+h9xVnU
	 DvCyFdJVQDW1w8lq0sttiFyidmpEDYa3TNo5vPmRT1zaHtX1N7NSQJfViFJzoe5IYdAaw
	 LQKDutKIK5Cqw4dc7683zljQCX0MHMU6aXgbzFJIst35FV38pHUE7vCqbNsojgdCd/4Pe
	 9DCfzcQVzrMMqKC8uZ72oeLOyyWk/KEr5C2jVf/TT4wfbREaO3xMU4VAMre0OLw2EsA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796232560;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=lyio50k5/lQ0BMBOrsyU/5zv5pUgQX9/MIwkBN7u+5k=;
	b=4Co7LKKcf5XJ73dGnEUghI3bJXZ2tKKQUBrjCaS/vkfEb6Lgw5Bc6ga+8Jw7trOyciES
	 9dIpve+N0XuXV1LxwJ3RYabwjHfhn2TqMxPbY0EV3b1fbA26p5E6FOVwMHXHyR8PNe52c
	 8tU/K+7wKTOkngkgz9Pyp2LM6fZOljEQaONd8uLZwiIeWtIOmf3spr1O1LIgW6gOioZmb
	 4onODoZ7jGPKmrVXZP0L5K6bnwSTzzmKmwnfR+JTZH7ds8q3oIZnSVShbRLUJFdySFpCu
	 4BoNftzQTT+Y1+ybtfQxmvlfZWfhntF3zsr7p9PjOtkXCtUOQEh3AT2wFXsd50CWVbg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0GpbUUtS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A903606A337
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 17:29:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A903606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0GpbUUtS
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso11720516f8f.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 09:29:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796232558; cv=none;
        d=google.com; s=arc-20260327;
        b=Jlakb+rcC2/1fUtmx0aNYkUXJ0dt1SAtMgMtiCWD1VRrUQam2wLEa9D0eRfr7qBBJV
         tlKOlX/u/ZttP+q5Z0K15SwwTINJqtiaHrun6/IbFIN1XENHNy5e1MPErjKAl9pDVPRT
         DXGffwdyjsIGAOvWw7viegcCSkL/SaPFxgHlI3LEdPgjfBka2xvpxUiXZEFEASWw70lr
         FO0b68tL72Kg/q0ba493r0tNExKSKYZca7Gw5KmEZFyc1tck5UPTdtya+W/AADoz0Bnq
         DiuHmEbjuGzJEMonu6fGSNPTUSoXQpigu26l6UHs0Y9YFHhBXJcdK1HRbqWg+T7dVujm
         Kplw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=lyio50k5/lQ0BMBOrsyU/5zv5pUgQX9/MIwkBN7u+5k=;
        fh=FoAzG81ni92Zuze2UvLxv+k4moicwiMAHNDUAseQyhY=;
        b=WtWZVsznIYsw2b8Y0qymQ3CAi7oloRVsNj+WgATKW3Bwe0hVaXtXNG5zFVZS5HbOES
         3gnpTRNukfmqGPJTLG2WCDG/8fkT45aK+rlBB+4g6GX0DJegR7Q/mpUHpVQgDtgekYBf
         4aPLXNecc1OAEctMtnT+T6Rd0/jm6lGmRe46v8+4PN9nwIN5aHs+T9YxOG8fIQU01+0J
         kdM6s3cCePrez99+L+La1A05EeBIsm2z/AOIr92XesUWDADg2/6pOsMSAAbuyN/46UUt
         c40ykoTgouSuzbSHCmMjTPXDJajpjzboWmoBRMe7m9S++lKFt+kICGL1x++d16yiZYQ8
         2oxg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796232558; x=1796837358; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lyio50k5/lQ0BMBOrsyU/5zv5pUgQX9/MIwkBN7u+5k=;
        b=0GpbUUtS0apjQGDSPBYrHzrhIC2J6OH3QLJx0wBg8eSGitmeC0qF4nDyedXedxRoA3
         0RylEyJXLsd053OOuM/rXVEg5Sgdud9xf5A+qysDp+yj4icX/63u280VoGUG4FU/5U3b
         ixD5scNlOQfj3ZFGv0jtyyCx96UVvggD8lnxlCoyOIBnQh+U+FXTv9ohBVwtNldsALxJ
         GUn1bMVgIA6asBthAevVs6IFIgBGZjAdYSzW82mOKTkJmyAV0zIcN0p+SAunn7Wlz/Ef
         icHnf/PMLanLrTEqmZO1lJLloL+zXWncL4CJs3ItME5wIjffHFZNnMko24j3DCSZcqZX
         enAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796232558; x=1796837358;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lyio50k5/lQ0BMBOrsyU/5zv5pUgQX9/MIwkBN7u+5k=;
        b=MslncALMRflvzL9V5+7pdUIFb2J8zUS9SLWCdlcGdfxHJzlX2t9SJUfXlEk3xhkOq+
         DmEKIy+B2gwHlh+DPTqgOYyOr0nsfBIuRszwNKyavgXTAwPhWYvDVqlulkAZ8G9FFCVg
         ldu1zucexOqcAaBGKYrUlRF5GT+svk2ccDBoUXEKuB0iM6XGUF9y9QoDz+IkZtM5mo02
         bDZP7rQBYp1ntD7SuG4X6OfACqb9v/XrZ2hDDA62Pft8kU3VwjfhstOszMXg71Gk4e5F
         0yHUVdTV1otZXi+xUCFa7AVb1GfTkUgr0uFozhUvxQcSSJqvhoIdhAd78SPIQSVtBwg6
         EhrA==
X-Forwarded-Encrypted: i=1; AL+hErHwn52sGbz0lvt/UAQTpqgTPW/7cJznNl/WXJvERQUuDrkQ7BQlq8cAPqovixJKuI7qBc2LBNL1hxULZ8M=@vger.kernel.org
X-Gm-Message-State: APuU4Z+PCWFybTWjjiO5ImnE3o6ZJx5fgVmmv/GDvGUw9/VTSDne5Qhn
	0QKf93zojLU88wpoolmQADaku7kpsrSyFGiPf2gUBBdOl9JJvQH+p0zSbqUaoYByfeuWiCRhbGj
	xzT9WOyXiwHag5YRct09ZwNdz/WIOP6c=
X-Gm-Gg: AZFdTZcfNHxPzse3Ewm1Fg5l5oNROgrtSA642BHel+d1RisB4rtkK7Mx9fda+/P08T0
	r7irh18Izk9CRXu6IrhfX4DAzsnFGFOPPnj0xrC24jfA+3qbuUQHis9aRX//AZuLgW1SDU1F56n
	YRXyYLNYN5CElBZRC/t3SFwTkqR5HEyj1JvwQ7yjReuPLvKJXLW10U+JLo17pmIszZnaIeSrUEu
	+209adXk0Zahsho2N0+56t6wUCsoe23QOEoAYQX39kSEfnXk8rhLXSMDnUunooJshiF2/ntbiPP
	aprBlH2WFQe112/0KyxtGxZW1dQ0faSJFtYxeL1ZVM3oZ7axsuukqu2todH9YLADXjIM1SPv/Qr
	rhdItk3DNzJYAmDSwunsmkSaJxec6bJFzLNBN0uuwI4erjDN0UcecySpaNbuG6WFuhR53P9TOVa
	n637j+FwdIcbdbGSQCgm2V7JsCtEJwSMjo1w==
X-Received: by 2002:a05:600c:1911:b0:4a1:7c56:d4e2 with SMTP id
 5b1f17b1804b1-4bb8880cf84mr829346725e9.16.1796232557457; Wed, 02 Dec 2026
 09:29:17 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261117-bpf-preempt-v2-r2-v3-0-586376ec3672@sentinelone.com>
 <DN38312WXPDJ.2KLUTCWSDFL3P@gmail.com> <CAEf4BzavErcSOZhGobqEo68d+2bCnJ8vFxxT_vqb+oQw1j1d7g@mail.gmail.com>
 <DN3X5OIRXSWR.2Y70DWFMPDXQF@gmail.com>
In-Reply-To: <DN3X5OIRXSWR.2Y70DWFMPDXQF@gmail.com>
From: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Date: Wed, 2 Dec 2026 10:29:06 -0700
X-Gm-Features: Aa3M54oB36u53Vz_MV6p8bT9gcNgoqx3tSSGcMf65Y73pPWsb-z62ZlOR4E_Q4k
Message-ID: <CAEf4Bza2on4t-L8KnbK0hr5HjRgTJOZxnBY-roD+DMWJHzxOyw@mail.gmail.com>
Subject: Re: [PATCH bpf-next v3 0/4] bpf: Check recursion per task for
 preemptible programs
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: mikeba@sentinelone.com, bpf@vger.kernel.org, 
	Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	John Fastabend <john.fastabend@gmail.com>, Emil Tsalapatis <emil@etsalapatis.com>, 
	Ihor Solodrai <ihor.solodrai@linux.dev>, Steven Rostedt <rostedt@goodmis.org>, 
	Masami Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
	JP Kobryn <jp.kobryn@linux.dev>, linux-trace-kernel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Nov 24, 2026 at 7:00=E2=80=AFPM Alexei Starovoitov
<alexei.starovoitov@gmail.com> wrote:
>
> On Tue, Nov 24, 2026 at 01:47 PM Andrii Nakryiko <andrii.nakryiko@gmail.c=
om> wrote:
> >> +       for (ctx =3D old_ctx; ctx; ctx =3D ctx->saved_run_ctx) {
> >
> > do you mind checking if unlikely() around ctx improves performance?
>
> Mike,
> pls try it on respin.
>
> > So basically to opt out from this behavior BPF program would need to
> > stop using any per-CPU maps and just implement its own poor man's
> > per-CPU storage?
>
> poor mans's per-cpu with bpf_get_smp_processor_id() shouldn't work
> as an opt-out. See section 6.
>
> > And even using SEC(".percpu") would still be detected
> > as per-CPU usage, right?
>
> This one is pretty much brand new, so there is no data to make
> a decision. I can see arguments both ways.
>
> > Should we give a way to opt-out of this protection explicitly while
> > still using per-CPU maps?
>
> After looking at the data, I think we shouldn't allow it.
>
> An opt-out is for a prog that protects its per-cpu data on its own.
> In the v1 thread your example was stack_trace_scratch in wprof.
> It doesn't work. wprof is broken today, without this series.
> An event gets args or a stack of another task. wprof 8dd41e18 on
> bpf-next, corrupt events / all events:
>
>   -U                             what's wrong  lazy      full
>   -----------------------------  ------------  --------  ---------
>   u:func (arg:0, arg:1:str)      args          1928/16M  9111/17M
>   u:func (..., stack)            stack         683/15M   3419/15M
>   raw_tp:sys_enter (arg:id) and  args          3491/48M  16673/44M
>   tp:syscalls:sys_enter_openat
>
> utrace_scratch has no protection.

now it is with the work I mention below

> stack_trace_cur handles nesting, but not preemption:
>
>   task A                task B                task C
>   idx 0, st_cnt =3D 1
>   preempted
>                         idx 1, st_cnt =3D 2
>                         preempted
>   put, st_cnt =3D 1
>                                               idx 1    <- slot of B
>

Took a bit longer with holidays and travel to finalize and polish, but
I've switched this to the bitset-based approach, see
https://github.com/anakryiko/wprof/pull/170/ if you are curious.

The was one bit of interesting "regression" in terms of verification
complexity (from [1]):

  slot =3D (old & 1) ? scratch_slot_get_slow(mask, old, depth) : zero;
  if (slot < 0)
    return NULL;

  hdr =3D bpf_map_lookup_elem(map, &slot);

If I change "zero" above to actual "0", it causes 3x more verification
instructions (which for the task switch handler gets me over 1mln),
because verifier starts tracking zero const value as special branch
everywhere, with eliding NULL check after map lookup, etc. zero global
var mitigates that.

If you get a chance, ask your AI to check if there are still holes in
that logic, thanks!

  [1] https://github.com/anakryiko/wprof/pull/170/changes#diff-8b068f1af394=
25e57cf43ea5f26b4dd320f0ccd1e93990c13cdb9513cfa986b3R592

> With -S offcpu task C is wprof_task_switch. Then the utrace event has
> a record of kind ST_OFFCPU.
> uprobes have no protection. That's what an opt-out gives to raw_tp, tp
> and fentry progs:
>
>   -U, lazy                 today     preempt off  opt-out
>   -----------------------  --------  -----------  --------
>   raw_tp only, args        0         0            2849/45M
>   raw_tp only, stack       0         0            4081/27M
>   raw_tp and tp, args      3491/48M  0            3166/54M
>
> The series doesn't touch uprobes, so wprof needs its own fix for them.
> The default mode of wprof, without -U, is fine.
>

[...]
