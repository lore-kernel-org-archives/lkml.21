Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796413328;
	b=n/JEr2VAy3t/mctnyVBpESNdUklJquD+JZJYoDYoxUmN5SpIhNXwbupuho89X/SiXMOe
	 5Uc3IBjUxJgdrxyFnTnQQWp0LGjDgpj67jd4eDNwMTurG0cXmHNdonbC946hPQBkkrJDn
	 SkWJXtIxixDEoh06ClLGlFrOoOQz/iIKLoWeMexuGBsNUb0Qk9R0bKGCAQQIr0aObVhnO
	 wDZgy9kHJnx/EZBsB0jzSIf/4j4FquU87lSc3anhDKCGEUl4Puz6FOz4grNETrn1WK97X
	 0wh1gSjazlBpounJALtH1lFEsWXa0RQ0ybnCQZh172RnDSB0uxc2Ym4lbs4l+O5n/Og==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796413328;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=YjoE7Y/CT8LmU6OAVOHLVkNmMUuPZ7PsNjH3xYmxA1Q=;
	b=dyNGoaVmB/PkQ8huHe4h3bRT6BGdjSsGwwznsgD/CXQDc8ZrQSEqdEV3L5kCcADxAYoI
	 iMjv07dU8Yv1hTQWsX4TyRpw3pV57JGEOjLu8Hn4ByQ+ps+1GN4k7Pzjr17gtJWauCqTE
	 cH9BWUbXB6zVQGQ3OaV0dmC+EiTxHhd51lbVcGFL8jXqGijzgCJKX3yTsnstq1fD5rTP8
	 RxCLZnDS5dNjK9vywxh4fbBfPgLK42jiMwlxwNtDdwswKs2bhla93RR2RLjwyRKMX3rog
	 arVY8BqmAs4dlimDE6aeiKD/Pa6MUMedGuuBQR0Mrr/REbU7klV5rLAgY9wBx8z6DTw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="WzD/WXJZ";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B074C606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 19:42:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B074C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WzD/WXJZ
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so1406304f8f.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 11:42:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796413326; cv=none;
        d=google.com; s=arc-20260327;
        b=AMeQgCDHl1X6UFxsSPnVJqrbG8gACrPREIOtdWHrW2ekFZI8QOccd8MUc2+UGmniDR
         J2n5x1t/6+qDyyPbVjx2EapRIuxHAy2z7tPAiHlgE0215RKd9nPPSWhCcT9mVmhxxju1
         rJANuAyUBYd2V0HnMB9E5Tn19MIR5GHcDozWti/iA5mrbWXAwx/WKDWYEkbrMOIHe4Vm
         3UPz5y1bLqikfT/voKt/mgjRRI25WPBXA2xtjJELOJoABllJclqUuH2SZLwQzP3hKxUu
         I2MTcXYXW7FRUpxgDBC67kT5py2HQ/Q0XgUJBgPFzvPgu0MxgLJ16g9QuGdvuOcbKSV+
         lLTw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=YjoE7Y/CT8LmU6OAVOHLVkNmMUuPZ7PsNjH3xYmxA1Q=;
        fh=I++sbu52LWpTfyvQgUxEoA8mqpKc96pc+Xp2a/HCg0Q=;
        b=pZfnx32HKPHvZsD13e5fTtswxjprYJ5FPuOj57FE2PyGv2dEp+B2sG7I7Rw6EFlE/e
         zw5f9gWWpWA0yx5WjOk2npUmlNO+Kbgv+0LvIQNjFDcQ8B7lUFM2tDc8/Z95i1kx4usM
         RRdIhQAIOjMcNRRtKQ5Kj//IAwHq+I5YageBgcIWOZeb/j/lYD3CfS4IExPRN8+k9DO6
         X7sJs4Y9UXXy892v6uHFYgVDBqMc2LK6HF14NA+UPR5MLWHqwdEr9I96kS4aseAjV6fH
         31lSjrKG9gukDarIKLgudfWdIWWZosff++j5oBYErYN9nrVOMuXF6G+GWYgsljQ3a9nZ
         W8xw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796413326; x=1797018126; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YjoE7Y/CT8LmU6OAVOHLVkNmMUuPZ7PsNjH3xYmxA1Q=;
        b=WzD/WXJZw5QlqsKQaJc09gKP3FtMZQfdSc5i8x/Ni4YE6zGoaeDyApASX8ID7tyugU
         8h5ExRxzceIdARUP1FEpc/FMY86cWUcL+OUoGxZZmRRcdf3XAp5JDHoeSjQ1NyCs8B9K
         fMSdCN6sLM8iLSfBhsNqP7YD0rObzU2P6e4ZLFNM9hfS/bV7KiRBeIbMErHN+VLK7dpA
         4WPRMM4EgjeGqSp9KCrLBDxxAbQ6Win931R5IzgJ3FYKWfepK08VRD7uvDC1kEyplcrI
         vlNZcj3PT5ukWtTJHfB4koCcpO8ABdAYb0xrZi9arPb2xrabFGZprBsrQS+NAdKtdoym
         GgPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796413326; x=1797018126;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YjoE7Y/CT8LmU6OAVOHLVkNmMUuPZ7PsNjH3xYmxA1Q=;
        b=pKedXjtmYX2MmEECaBxVPuC6paN4wjvEADJ9B1ndmN7FMvAiRgB1fx0IT80oPHz6DM
         UpiX4sytv6TOLAfKnjeYurrLXL9OBGZy2Cepfz5UtVndLym1yKCvW6DUTChQ7jYoMHWN
         BdTnEdAZE42gYfnAtg1A3nJiEg52sybrJugASOCnSC7o2F+BdHeojz+TrkJm/jLwQhj6
         yTfxrcAKALU8NwrF9RXWVWpOy1EsSth6OT0mH8Ri+3ajY9MCWa7sfdpKAGPh9O6AQgp1
         PG+jkiiFavQzKd9CFsBpIHFVB8V9+SbB/ntxrWVeKwrsk4MY8CVJ7kpV6e03AHt5RMRY
         bREQ==
X-Forwarded-Encrypted: i=1; AL+hErGikYEPC0NNlVYVyM6tiN2bt6KQoLjh/LMrJtZAviJ8Dzlzbcn/RynkE38Wcy/gzqKTKgn0ISE3GtcL9+Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uFFeew/gVgkq3gmweNjJawLrhq1DAlnSC8fhB5F/gJBOhfEb9Ut
	enGJZK/UAerMMU3zwPPZsPtckxpWtQED+cfPzecXnJqeeGO33aFdwd2LskFYhffkrxzuotu0LFE
	HXAqVcrY2TVUJtNVOWnMVq/6Y+UIpxFU=
X-Gm-Gg: AZFdTZey99DumE7USUNfYMkxiNS6yvMLrDc8hpGdIxizlQ8tA8G5ZZzirE/dVffWHbk
	UfOCDDbBynK4d83x7jWjezFdF/+37cbxUsp0TBvqO2M+lZPtPsdT5nKxz/gFypF1q9jGsamKZnm
	F+sxSahxbdakYteab1mWVRsLGy58qUbm5JLwbPCX+Bsse9lcZwIw6qJe1/IEnNVK4LU6NBmc7iK
	O0WyrtvxCwseBJKjjvzVEt2OL6gGH9e8LkEszmlQ3QJwnzAsnfVFzvBCBnesiNFv2pemcsFUcxV
	8kAOUWByn1VA/vbmZqGZ3zxwgOycqdCpDV/oKUOne2RpyW1XsmjkJBJ85dWFGcZZAEaZI33+JeE
	4froEtoIOEu+6Gw5G+dCe/O5Kj+GJMkst36MwBw1d+ewzWujWiEAy03TueeYoi+Jl1q5JGkeF3N
	/jVnJoX5u9go0+T9RzA/+ouP72ED3MkuIIIyoYFAdw4kdVotObNvfIcVg=
X-Received: by 2002:a05:6000:2ac8:b0:499:527f:ce55 with SMTP id
 ffacd0b85a97d-4cf4c4ccc55mr9057977f8f.27.1796413325940; Fri, 04 Dec 2026
 11:42:05 -0800 (PST)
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
 <DN3X5OIRXSWR.2Y70DWFMPDXQF@gmail.com> <CAEf4Bza2on4t-L8KnbK0hr5HjRgTJOZxnBY-roD+DMWJHzxOyw@mail.gmail.com>
 <DNAPUBI5JFNS.I5B7K2RNSXA7@gmail.com> <DNBD7525M49F.10V12YJ4V4JOU@gmail.com>
In-Reply-To: <DNBD7525M49F.10V12YJ4V4JOU@gmail.com>
From: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Date: Fri, 4 Dec 2026 12:41:53 -0700
X-Gm-Features: Aa3M54qhglPxcu_2DmvFBynkMfRu60-cKB23Phj6KvSeJlsJSpeo-0eWnyM4Yxo
Message-ID: <CAEf4BzZQrqVFp+a9E+Skz+muHYjejsOJ84zOxFtuVzuem2bPcw@mail.gmail.com>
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

On Thu, Dec 3, 2026 at 12:03=E2=80=AFPM Alexei Starovoitov
<alexei.starovoitov@gmail.com> wrote:
>
> On Thu Dec 3, 2026 at 1:44 AM UTC, Alexei Starovoitov wrote:
> > On Wed Dec 2, 2026 at 5:29 PM UTC, Andrii Nakryiko wrote:
> > >
> > >   slot =3D (old & 1) ? scratch_slot_get_slow(mask, old, depth) : zero=
;
> > >
> > > If I change "zero" above to actual "0", it causes 3x more verificatio=
n
> > > instructions (which for the task switch handler gets me over 1mln),
> > > because verifier starts tracking zero const value as special branch
> > > everywhere, with eliding NULL check after map lookup, etc. zero globa=
l
> > > var mitigates that.
> >
> > Will check.
>
> I see the growth since 7.1. That line alone doesn't give me 3x and 1M
> together. Processed insns of wprof_task_switch in pull 170, -mcpu=3Dv4,
> default rodata:
>
>                       clang 20       clang 24
>   kernel            zero     0     zero     0
>   ----------------  ----  ----     ----  ----
>   6.18              164K  166K     157K  159K
>   7.1               218K  259K     206K  248K
>   7.3               234K  320K     212K  294K
>   7.4-rc            159K  245K     137K  219K
>   bpf-next          174K  242K     314K  511K
>   bpf-next + [1]     93K   94K     112K  112K
>
> Which kernel, clang and options did you use?
> Did you change only this line?

scrolling back through history, that 3x was a different issue still.
By removing scratch_slot_put() in one of code paths for ut_xxx family
of programs, there was a major change in register allocation and
Meta-internal 6.9 kernel's verifier went crazy. I undid this
"optimization" and that 3x issue went away. Sorry for false alarm.

The "0" vs "zero" effect I was seeing is similar to what you have in
the table above, up to 60%-ish percent increase, not 3x.


>
> The elision is there since 6.14 and costs nothing up to 7.1.
> The growth has two causes. clang 20, each cause removed:
>
>   kernel    zero     0   no spill   same ids   both
>   --------  ----  ----   --------   --------   ----
>   7.1       218K  259K       218K       259K   218K
>   7.3       234K  320K       255K       292K   234K
>   7.4-rc    159K  245K       180K       217K   159K
>   bpf-next  174K  242K       180K       243K   181K
>
> - Spill, since 7.1. With 0 clang keeps 'prev' in r3 instead of r6.
>   One arm of task_id() spills it around bpf_get_smp_processor_id().
>   task_infos_emit() walks items[] with a pointer. Stack liveness takes
>   that as a read of the whole frame. So the dead slot keeps the two arms
>   apart. The value 0 plays no role here.
> - Ids, since 7.2. The NULL check keeps the id, see 06d518a5583f.
>   An elided lookup has no id, so check_ids() fails.
>
> So the gain depends on register allocation. With SCRATCH_DEPTH 4
> 7.3 takes 290K with 'zero' and 243K with 0.
>
> Pls keep 'zero' for released kernels. Without the other 'zero' lines

yep, I'm keeping it even if for latest kernel it won't matter

> 11 wprof_ut_* progs hit 1M on 6.18 to 7.4-rc.
> bpf-next loads all 46 progs without 'zero'.
>
> wprof_task_switch is slow on bpf-next for two more reasons:
>
> - task_state() returns a value of one of two maps. Such states stay
>   apart.

yep, fallback from task local storage to backup hashmap, useful

> - task_infos_emit() loads tis->items[i].task with a variable offset.
>   Pass 0 gets a number and fails, so more passes follow.

and this part is a necessary complexity as well, huge savings in practice

>
> [1] fixes the liveness and the two maps.
> With it 0 and 'zero' cost the same, 135-185 ms instead of 250-750 ms.
>
> [1] https://lore.kernel.org/bpf/20261203195823.4058490-1-alexei.starovoit=
ov@gmail.com/
