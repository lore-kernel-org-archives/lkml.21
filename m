Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796668626;
	b=CAHsEoHcm4wlTlvUCbJvgk9GHcx9QiQH7ZDOWUYkRejZU/YgHyaG+WzIyNmcNTb2eLiP
	 Xx7gqCjXIkhDEJCSH3P+YQAXAKQfYnmlLqfVPKDvpIsJFeWb/NzldZxDIddExwsrtlA/w
	 +pf3Eyco7v55tlk9bxse0neKQQwtcQHt1v5R7zDbNKZxg9Mc1MXnaFJh0fRRgZcHmRCg3
	 hnqhsJj7UOqjOT92+4VbMhT2Nfd1DEv6m/dTosb7745geKG4bVEmnZqsU1u+ozXAk7ZLk
	 TPw39RfqQ8IEHr7Agc283uMEbE2yOfpkkR75kZukyKXCqzlL/Zg8EFjMfqHae3NH3nA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796668626;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=GiSy/vZExnZnluY5WZOAZn23bEulpPdVpjV2K8jYqPY=;
	b=lgKpC4XWGrCxErBhi9I8Yu2XY1apWrRIXHlqc7emLl7GqWFDnYCHfyW2lRkeV3z6hUyK
	 p6+FD49j3UOTfB9eRvu1GTj3Y/NxDTDQMx1Aqsy8AIv41EqDuV9HAadsZq/FpUBs+dawE
	 dvvmsSdCk5ADrUcuzjXCU3hKb9lxFRLrSNkF3q7ioJ7KH0Z1YkL3LACKcb4UV2P8RAK1L
	 KD5ftuQEM+jJkzuwZVSPqydaUAa9+tN0UOyIpbl8IsW3su1LUy1qJjCk1aqhD8Mqs+QE6
	 d/IL7w1LBuMSxIVNH/r1mota8vM0RvmAxDkUQSkW/mETuvnFlYtQjk+tBFewM727H/Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="p7/GXqPZ";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 444AA606A33E
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 18:37:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 444AA606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=p7/GXqPZ
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-48e20ed3b9dso3423901f8f.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 10:37:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796668625; cv=none;
        d=google.com; s=arc-20260327;
        b=aPJo6awEVffSqljVjyLNNAzu39N+JGd6RPZDt3mOvutMuwUtdvr74ZUeCou1jSFHLw
         nIv89AvnO5EK0pbtC54mhWzwFFWkJW6qHcEXJbc/FxEoGKGYkpZxNr5ChND54fc3TVkn
         wR5vGuNE7EaI9Nilg6pC6I0/w5gBfDIqew/7sXtbKCPmvlGDJXjSk4fPuX+De4CPjCCQ
         koFJ3XZ9klKMG12u/in7tQQiKsuCXXPwJ8K1u0L9x/Z5lh5nqU8vLJhzlMSj6cwrAZL5
         g2Md2PFdt2qdtK4BfYxPU+baX6gN6ejY06PC4320iOLJwSQNQNsYtSLrnRbrchbFzCFn
         Afjw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=GiSy/vZExnZnluY5WZOAZn23bEulpPdVpjV2K8jYqPY=;
        fh=u5F73D87aIfZhJtE/eX0Q9ZunbpJi/Dgx8yc6rP36SA=;
        b=HyeDcIwnX4vtfQLLKFlbfQWrhLjlYtvoDUY897krWXnVS/Vg2kUu6IHTM1tIJ0cyxr
         MI/8rBIygKLFists1G6tqLT0/sN4Ryq/r0gMtUQgxhRpGWFmPhRb+SNHQpecR/39+zYa
         k9rHBQZh0JDuEAIgU7xYEz0+MFpvXb0eEAMiN5sR9fSLZjlluQ0FyIoSts4vhLTrNv1y
         CNHMf+xzyHh05ynQWnfe+XHhue2oAYDGmLRR+xpMpwBTk2iBzyGco1O0MAZ1iF1zGe2u
         RiXkIr2i3GwCnSaskUNe+w21BFuOinfP9RXTcHYFfPFO5NoAXOVdoqSrsBRUD74ofJmu
         jNhg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796668625; x=1797273425; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GiSy/vZExnZnluY5WZOAZn23bEulpPdVpjV2K8jYqPY=;
        b=p7/GXqPZdIvvle41gmRUVuIXTAN/TwWrRfVVqpYLLPIIqQxjhemqbLCO8GyqVKCeDY
         ieoa6BD1FjIjDInzwhvZnzSyef94e3ZsSu6vu8ni3Ff18cLqUPe2rd4Lb59cCtNcUPXr
         EfgHBwEMMMM5+KZoedxf0AwQ/YnT6NPKZ1vqgKTabMgMJjmP8ekcwepD2bQ7xDWV5q57
         6Ew6YXYtvXQJG0imo7pD2eXQ1oETTGgaB99qztFA/Hf4yFYwbdKry2Eh7ERu0zslgPVs
         7km0nU3/yE6jwyEmc1dPPVdjWObdEaGeOCWzMzc/Y8lwZodFuzgYO42zbUWTWNKKTDH4
         uSnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796668625; x=1797273425;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GiSy/vZExnZnluY5WZOAZn23bEulpPdVpjV2K8jYqPY=;
        b=o/GYVnzkcac7kaa86Jplmtr0C5XATNiJg7AkOLnXAX/0MJv58RhPkIZkwwvlzBP8RQ
         lzAxLYzDTVLxn5A0ZvabCCa8RL7bTda3OMhkngUbKPi4K/0H8Ky6LUMETTVN/K3wKyYD
         ljp84wHb1ac5xJGd4KMJo18nhjLDiJfDRkXk8kKbEr9qTY9qOXJxfWhfWnXAIcVLJBQS
         x+xzTFRfORDDa/G19/Dpv6JKMuZUo8sJ7e4gjtsjDEydPjHA0TFNn2tyeQL4GeEuewa6
         XmbyGcoM11SYREuh4QUF3p+zKeQUIaMUEX8InQdDMKr6mGX2s/efkDS2TSxCu+Rugaba
         AnMA==
X-Forwarded-Encrypted: i=1; AL+hErEPwWgpYLU/ZQpOj89bJK5wR/su8YFKT7+EYhWsGXQ0uhO/HoUo0Vp5pO3ln5MhnMh084nw+wQijcqkEQU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFNNT9X075mE8sNgb54KE5ruIe11Tbd3ftBx6VoK+42zRMs62la
	0Ecy5ove1E8TQ/+Nx2VY505OaVyn5KBQEYJPHxs4PsEE7rdVX2ugfqCTmvEgrlVduVdsJ4ps+SR
	WSr67j+tCVugXl2fKDEFVVlwTkwBMgea2sgfHkS0M
X-Gm-Gg: AZFdTZfS2LgxgnGvOKf6dHESRy7owM0EhQZ3onbcbFVK65OW3YT4PdX97QNVluxa4Aw
	trJfY0eEjSqQYBO/mEyv+xeCMF21ZWYJOqnwT2CpIRcFMwReXFtNVN1LOMltQpKcUHzu/eYx5l8
	Bl4ytUN+Dn0RLyjdU7NbF5cGPiKtvwG+/OJYcFId6fOlOz8U4ZO6NpRj+HTokGvcZu5gZJrvbaR
	Fw8hBdUKQxvqqW6fEV5z36Bac1tJ+KBnUu5noS1LezEh3oEJEsNc2crDfPLab409jeyNQ8KNbG5
	fT1IAl1d8p0HEl54ONZ50UCAtN6udya2AoDH9JsmuhKhTCjygClXq49h84tXo/NortYc9sj13lQ
	NiokedDRIilZ3L0s+cTXJpv9fgzGW6K6/sN5JsQ==
X-Received: by 2002:adf:e185:0:b0:48c:4a62:9af7 with SMTP id
 ffacd0b85a97d-4d1e974dfa8mr24598632f8f.28.1796668624165; Mon, 07 Dec 2026
 10:37:04 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202210415.517651-1-bgardon@google.com> <axXpDb8UmPWEXZAm@linux.dev>
In-Reply-To: <axXpDb8UmPWEXZAm@linux.dev>
From: Ben Gardon <bgardon@google.com>
Date: Mon, 7 Dec 2026 10:36:53 -0800
X-Gm-Features: Aa3M54rRGTSnjRSr_ScHrjXtZMwTO6pB5Z1ge9yfE5hLX6lBK9X51FhfhEDPJbQ
Message-ID: <CANgfPd9unRjJ1et84_rr_W_ELVh1DJhfETBROwV43chTPfjTPQ@mail.gmail.com>
Subject: Re: [PATCH bpf-next v4 00/17] mm: BPF OOM
To: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Tejun Heo <tj@kernel.org>, 
	JP Kobryn <jp.kobryn@linux.dev>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	David Rientjes <rientjes@google.com>, Suren Baghdasaryan <surenb@google.com>, Josh Don <joshdon@google.com>, 
	Sweet Tea Dorminy <sweettea-kernel@dorminy.me>, Chuyi Zhou <zhouchuyi@bytedance.com>, 
	Yafang Shao <laoar.shao@gmail.com>, benbwgardon@gmail.com, bpf@vger.kernel.org, 
	linux-mm@kvack.org, cgroups@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 6, 2026 at 3:37=E2=80=AFPM Shakeel Butt <shakeel.butt@linux.dev=
> wrote:
>
> With the push for aggressive overcommit, they are reaching a breaking
> point. At Meta, we see oomd stuck in memory reclaim in syscalls and heap
> allocations, and stuck behind global locks like cgroup_mutex and
> kernfs_rwsem. It gets stuck exactly when it is needed. Today we need a
> reliable OOM killer with the same flexibility and high-level knowledge as
> userspace OOM killers.

Certainly.

>
> More specifically, a reliable OOM killer needs a CPU guarantee and a memo=
ry
> guarantee, and it must never block on sleeping locks or other shared
> resources. Only the kernel can give this; giving it to a userspace daemon
> would be hard and messy. So we think we need to go back to an in-kernel O=
OM
> killer, but a new one:
>
> 1. A dedicated context. Today's OOM killer runs in whatever task hit
>    the OOM, which may be a low-priority or CPU-throttled task. The new
>    killer should have its own context, a kernel thread or maybe a
>    workqueue, with high priority and access to the memory reserves,
>    and it should never block while it decides and kills. Today's OOM
>    killer stays as the last resort.
>
> 2. BPF for the decisions, to keep the flexibility of the userspace
>    killers:
>    - when to act: how aggressive the trigger to kill or release memory
>      should be;
>    - whom to act on: BPF describes the workloads on the system and
>      picks the victim.
>
> 3. Workload-defined actions. A picked workload can say what should
>    happen: a cache can shrink itself, a build or test workload can kill
>    some of its jobs. Killing a process is not the only answer.

This is an interesting idea. Are you suggesting the workload just be
notified and given a grace period to free some memory, or a way for
non-root tasks to register a less privileged BPF policy or some other
mechanism? Or maybe just giving workloads better sysfs controls to
inform OOM decisions would be enough.

>
> This series moves the policy into BPF, but it still runs in the old
> contexts: handle_out_of_memory() runs under oom_lock in the task that
> hit the OOM, and the proactive path runs from PSI's averaging work,
> then from a bpf_wq or task_work callback, and then has to take
> oom_lock. Under heavy pressure these are exactly the contexts that get
> delayed. The watermark policy you mentioned is the kind of policy that
> should run in the dedicated context.
>
> I am working on a prototype of this. The BPF side will most probably rema=
in
> same as this work. I would like us to build this together rather than in
> parallel. Would you be interested?

Absolutely, your motivation is very well put and matches ours exactly.
(Though my cover letter did not convey that as well as you just did.)
I would be happy to work together on this.

>
> thanks,
> Shakeel
