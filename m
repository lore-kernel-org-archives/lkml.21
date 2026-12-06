Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796596920;
	b=TndxHL2+kM0hDYcafKzaMidYPhHuUBE8ESAIcqjk/17CeRIuj2QbAVK7uGKD8nGEtfUu
	 kegj6qI6I7NY5o3Y2ETsEhiNSSANR3BeMXGWhrhRfKN9oLlUu/vB1qPd2w/nIJUa5eYi/
	 Ui5vXwbX9Xe+8w+t3po2D+GaVEnu6FmII1jKAtiugnAELbIUAizV8JU50ewlVrh/uXx56
	 lsX0r9xVXb0h+K2b4Ga38azvJJIUW4AVOsUeE7/A+hcoRhvDC/SjIKqHDRlSNVKtiAp1S
	 y2ZM4wUtYwOCli5bUeZhYkagwuaTFMhIiyh3H8EQ/f/RtBUoL0YEt4Kbn5hIcu7EENA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796596920;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=G3JfIgdwTeNi2gQBaMiLt655t0GgklIVk7PtPTGUvKA=;
	b=ZxTJiWM2PbC2srEC+6hYXSZlngSkNusf7oL+/gJhRXv6SCL+QtmbxWQF/TnLu6Xdcd0t
	 OBwRYYxHLjRG11zVUfqTyl4ZFhyxr/svmz6Hsk/tsi9UENpwv814thl6RPXff+bgIEIYG
	 enGyBkhMw0wC3EcjNy2Q24tuzmqcIgz6p9ZQ9jGyAgKqUwLhTlZCo/T9Vbsj2XILwR6PR
	 IJz/aaQW6N0y0P82YRyNKgxHgnHjfqOtSiAubC67Sq3dJpod9BYVVra9cC+QGdT+inZSq
	 6C2GR//IfYtthtVuZyWlLFznByssQtKX4RBFaPvZMwi3AZ736SEtbT8OHir+FwLPpzQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fGb78Bzl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6AE4606A321
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 22:41:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6AE4606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fGb78Bzl
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-67db3a48dc6so2430232d50.3
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 14:41:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796596919; cv=none;
        d=google.com; s=arc-20260327;
        b=EiyJC9VWX4oNt7TFxS4CoTu/cEfaViJXMup8Xqyz3fZECiL/dsULWv8hPwJxo5d3j/
         zI6nL0Rr+ZlxnDJRpex9ML22O4WjBZDkfnnshu4IFVKmSLgHXBazX7ZczPpfeein8Av1
         ZE+fbFKH2+Clmk3dHu+xuoNf0Xg5hBNLNQg2qRo+zcBB1I1tvroofWHkNG16d1Bxh8tl
         D3OhQxGCajb3ZS2CmFiQEE4vm/9fwTxBG1eBchVpsGxAtzuBQbEHdknL9JqOVTu6VR6D
         AFPLamtb6xnUnfSKyT7ihNQoUfY9ockeODYrDcPDH51GhQNM6pVloYYOj18al8MKXo8N
         YXUA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=G3JfIgdwTeNi2gQBaMiLt655t0GgklIVk7PtPTGUvKA=;
        fh=MU9gmOYQbdaw6laYIeGH4BFx4sCjHQ6hRHY0Zvfny9M=;
        b=Ri2WuagraquHcLiLqJAy8PmYOSb17jbIrf/0YKpXV7sUQdv1t2NNdSthBvxllkrUyl
         Fxdw568YYttML6SYwHtsQ0DxOCn+6toDbg0yuycemUje0eMdo/49h+DzPdQ330NHFmwm
         bBmS9MJBjXWeenWxgpWZit4v6F0k8uC1DOZj3Re+RGQwdJsM3mlLgSiW+RqJ/zSbZoo6
         B39HEt6B34YcaDdlovUuwhkuvgTtwPSt0RTT0vLFXzHpOa+o2wEjPyfniTDU44bzPqUB
         i/ZSTL7VfC38CZHrj0tCAnbzSiM27SC8OqW0R6oe48PDkJ81k5JEeATxb9TgAiU+BSUx
         aIJg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796596919; x=1797201719; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=G3JfIgdwTeNi2gQBaMiLt655t0GgklIVk7PtPTGUvKA=;
        b=fGb78BzlfykuBbReO3CFogM3MWqbjtCTeD32WBf8TtUg9unWy7WZpCFvWsf69/nEut
         7bdbxX0TEYVBYETdPoAi9HYUc3SBhv4orqmiW/ZC2EDMcANXTnlzttDIWbsZmGMBK4qY
         eouFLR6hS/A9QqvUW3WrVw/QlBWGu22z6LcMuzvnhrh12h+7duMYZCnB6/cy/dhfGMVk
         JH47gKN3h2Owaew8gTCvjaySmFAbW7+3zsQ1Vl7l1ZJYt9oDj8goK65pBC0ira98H+Us
         maZgIu4TMMn8xRyto+MRl0Jjg27A7GnvKqzdHngOBh3kZbm9O2vjS/SxD1kXDk1e5MqR
         3VSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796596919; x=1797201719;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G3JfIgdwTeNi2gQBaMiLt655t0GgklIVk7PtPTGUvKA=;
        b=GvkdrbwB/WCAMYB6DV4KdJAzaIR0tEQyYxzlftQMtkvyJ95egpvD3InIBs+wCSl6h/
         7Dit5Ifj4/aJKB7mhG15sH5/TVici/iBTOepqlC3HraKC/nfhbEH+WyF1JRete57xvlI
         hlFjBL7wRE633QnzZn3qV8bTMhLZi56zbkqhDMr1xKovgUByu8Hm2ZPtIGYAt8OD5Fqj
         ZGAdtksGOjVXG7ZqHpyK65xxHIXcEgb0ik6h7Oz5ZJVpt2V4Uoc6H7w+Vss1C3Qo4Se+
         fwlQ4fiXegArzAe2pBclgz+kw6Gs8QJO51dfEq6sHpJCxahVI1Vdma3CWosbreKAN9DZ
         QZ6g==
X-Forwarded-Encrypted: i=1; AL+hErEkKLtNKN0v5t188Vw6YIhIOa2Wfn6FtgF2uNdU70rwMhgSTO2fLD+eDkqDc5MsV3btQrTMwfJ8rz1P064=@vger.kernel.org
X-Gm-Message-State: AB4q+uEPJSq4yXlUhZOSoaJ4jRcfOXsuFMxjNQAlRugSL5sleWdxiZec
	vdz++GirTG2fkRzD947oMluNjkRvcQrdI+f6fvkxLBQs4Oe0JBHL8ZTr1wILzWQS6D1LvGwIsFA
	YtIBCdYWukujm4XXeQXMm7V1yqu3nk5Y=
X-Gm-Gg: AZFdTZeBKVIykhrgQjhGhW05AmKCil5K7jAmp87uyJ+PqVoJCkaHM5vuXCZp4PEM9nj
	4UWTDYveTs3KC/sjT4PjEPF4f8jI0pYV9fEqqnRwZpP+5Ygwt+2HQFuy+/C0QmCmcG50deuqoyY
	fxM6+KFid9n/FfSw8tiQIxYJvd0MMJ5VJ0bkiw8w1aLvcQPyiL8GVnDU+atf89gTFehoDa76G6a
	FsPKiAaxs0t3CMpeBu6pEl8k+0ISqJkLpYDOQzC7tsla9xKOayo1sO6zMZSu2IiolE8Y6TztEAK
	C7YSDhsKUKvR7M98T5Mr0XtPL5qGKFzO6gN2JDhV2qjhRPmtmOPzhhU5JcDVqMv8s7PRyYIDIvp
	Bnfy6NhLBilD+ZdRbJnSlTq2aWIZe0pWTIms7eA==
X-Received: by 2002:a05:690e:419a:b0:67c:295b:a0a2 with SMTP id
 956f58d0204a3-67f724690d7mr2351433d50.127.1796596918972; Sun, 06 Dec 2026
 14:41:58 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAL57YxZDQFH4cuv+dRbWwN5rv9K-45XbaznSQTQd9xBZLP9Dew@mail.gmail.com>
 <CAL57YxZ5eVuKC6u0uRN96vx7Hr6Pa+2HgE2mLoj4H087ARoOEQ@mail.gmail.com> <axPJa1vWTn0MDFPd@google.com>
In-Reply-To: <axPJa1vWTn0MDFPd@google.com>
From: Tabby <nyanpasu256@gmail.com>
Date: Sun, 6 Dec 2026 14:41:48 -0800
X-Gm-Features: Aa3M54r5sN2K6XkhIy6TgZuvI1vOBVHt3gxf50an5Y3NqpglLEz2vHvMXhc2V3Y
Message-ID: <CAL57YxYkFtsW7adC3WSi5pfLz2FWmsHH4newpmdQ5O-=hwbB9Q@mail.gmail.com>
Subject: Re: Fwd: Inaccurate unwinding/symbol resolution in `perf report/script`?
To: Namhyung Kim <namhyung@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Not directly related, but `perf record --off-cpu -g` followed by `perf
script` outputs indirect samples at time 2^64. These resolve *all*
stack frames as [unknown] ([unknown]) (missing both symbol and
object), including the same address as `55b121bb0075 _start+0x25
(/usr/bin/htop)` which is resolved normally in all `cpu/cycles/P` and
direct offcpu-time samples. I wonder if `perf script` won't resolve
symbols at a timestamp the object has already been unloaded from
memory.

On Sat, Dec 5, 2026 at 12:21=E2=80=AFAM Namhyung Kim <namhyung@kernel.org> =
wrote:
> IIUC you used frame-pointer based callchains then debug info won't help
> the unwinding itself (it's already done in the kernel) but perf may add
> inlined functions in the middle using the debug info.
>
> I don't know what samply does but I guess it reads samples from the data
> file.  Then it's strange it sees different call stacks.

I could look into Samply and perf report/script's stack resolution
using a LLM (don't have the energy to do it by hand). Would you be
able to make use of any findings (to justify the resources spent)?

> >
> > Kernel: 7.3.5-arch1-1 (64-bit)
>
> Can you please share your perf version as well?  Is it the same when you
> run the latest version (in perf-tools-next)?

I'm currently running `perf version 7.3.7-1` after a system update,
but I booted with kernel 7.3.5-1 and don't know what userspace I
performed testing on..

I haven't really worked on perf-tools-next before. Looking at
https://perfwiki.github.io/main/development/, cloning
https://git.kernel.org/pub/scm/linux/kernel/git/perf/perf-tools-next.git,
it seems the HEAD branch is master which is 6 months old. I'll be
checking out perf-tools-next instead.

After installing `perf-tools-next` userspace on commit
0c5b14dd4501568d92fe5b61402f2f4b7089f35c (on top of kernel
v7.3.7-arch1) and rebooting, I get somewhat different results:

- _start >__libc_start_main > call_init (inlined) >
__libc_start_call_main (well this is one more function resolved than
before)

-> CommandLine_run > Platform_done (inlined) > LibSensors_cleanup
(inlined): The inlined stack frames do not exist in the source code
text.

-> ScreenManager_run > wgetch > [unknown] > __poll > syscall_cancel >
internal_syscall_cancel: The same unresolved stack frames.
