Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797157400;
	b=RunMK31eeK9wlaegqVFaKSm8FAio5YYkddqwPlYgJ7y/c1XWID/wt7sRGfRywL/1h5Yw
	 TR/66EplvF4V3hVug93Phiiuk46gALvAf3/b5t7VyBuvmjOxQ5KRSn8G47IBD/3anKhiI
	 Nu/21Tnq9MO/QnGkbD7l346aCJUgRDUYpG5mQ8hEMmMol7VC0jEtQ62jyTZsCVclGuM9I
	 wQ81gEO8NqJy3pXWRItV9hzRuE5+yc0f3n5MkqUh0EOM89YOZuUPsak+S6plP82H/DbT0
	 36whJhgI2DU71hLEWNGCYnjKmmgHRhY3YoEwsNsy6Gp8KvsHC7tKVMORYhnMiEA7sCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797157400;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=/mVcAe+1Wrqtvm51nINUOaip6Dldv+T4lpC0ILvOt2w=;
	b=yo2VSTZ6778WYweaKhjq1PWDQdDL17dsUh3X/xD8utWEA36s/T1U3OoPiiaNXY8vzu+o
	 HgQ2xLbe+MmL24qXkMbGCHj8oT78BQLHISCx3P100mulu7q+td7o77MhXAZ+BVtKplNXl
	 hW9IlZImnbyTtq3MTWMGdFeFPSewQg+rbbeqvDcmMXdvV7tPY4M+Kc79h3DDq/tLEMOzn
	 hN0sGIep87T5wFwDG3RffXqBjqjZZVXhkLlziea/6XGOftQM/7iIuGK2Q5yhbkxwQOX5m
	 foQOpwn0YuLXy93Wa0rkmRmc309L6wLPgEFdolftrLCkmiT0J04qgb6bp6Z2adwVyhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="cTbqX+/S";
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48AAA606A688
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 10:23:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48AAA606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cTbqX+/S
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4c84abcb549so1637281f8f.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 02:23:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797157397; x=1797762197; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/mVcAe+1Wrqtvm51nINUOaip6Dldv+T4lpC0ILvOt2w=;
        b=cTbqX+/SpmGd2LOsbeY3hf/JhA1PpPJuyHfpQybuaSdQcxHS5mxBK8eD8gXb720dfO
         /zIoem0Hbu5XKXoQVrX7+Of27hqMJC9w2oTNg86UZ1nlFg35yOLiAqQETjANff+2ajFg
         PXf/z4jIpuX0goQhjaIhXWl8E4kOHOgX3MYXDT0PWlnmwgSH7vECeCKU94DVSKa0p+Gb
         7os/AAZqRjopWiNpkZeivwqDYPF8ZOa81ix2L4/2+dr8xPz8bukoElMcaRuRRqZsI+6D
         QgHirX6JGznuVUR4fkB/nFBfn5VpdCWnc05rZfeXqGyY3v4SsUPsWxbKptFXZh0vAhF/
         UUOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797157397; x=1797762197;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/mVcAe+1Wrqtvm51nINUOaip6Dldv+T4lpC0ILvOt2w=;
        b=r/E2qxjjSQI7z91ZaQwvERrx63+SYYNv4GRFhWkKmAad/4vHukE/k1z8yNJjv04dco
         6NDssMwcWyd2IM0qpu1r6d4nFOBkXGSbcvKi3Zv42O/5SyG7IrHfRSlYN0A3IGqeLYw6
         SccxLCl4MAmKYxet/23bIj8GXnDsFEPWLiWNiThjNu7BE/xu4KVhFiVcc7mJsUOOrVp1
         0XUIlnF8J/Nhl0JPaD+vPK1DIt7XhQyfLdG2qCbB/P55P+svYHfemIrH1+XGxDIX/1on
         83ofseYnvjtLAlC4yb/xbUuC60v/vgQeGXY4IfD6ZDg1UAIIyHHsHSZQit9TPFAeq0nm
         Iiag==
X-Forwarded-Encrypted: i=1; AL+hErF2Uw9uXwFTJyN3Am12ize72VMyvyw0huJ23U88RxPO/2Xxf9g4C5CdqZIACGsRdgyVRGlgCiZFG4H4wGk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGLYRn5cYvRSVc3VzVQInEUW60A/yH4K6QRPP7cysqccVQtPOI/
	wImG5+IxmoPMe9qjjDI19mqs1rkZYDson5F8znmeG6/0bLSYGeVSGQn7
X-Gm-Gg: AZFdTZf0wQt1Y1RqkBxw7amcZbiZNB7kpKl0BJXWpwTFKtwUJoZFwTRw+4QB/rUZq7s
	sbWnBVeZ1iKn7OEKlMc7uKPFJoTM71tQ5CQLe8492Y8S5W6fEoBMrA6FaeduvPL4eBqY9GnFTix
	rSWWtoJSGMnWftgujciDK8FkX6Vx9NOMsl44yNzpEXKjDfQAbKaSHFubwmQGycb1bgDrjPr4GPC
	EyN4sM9NN+n+jP+GsI9PhXvEcn+0enSfKWzzB1nbTIY9AZb1qYwXfhOroAlyDxur/Mhh3WmKbHC
	xwQ3kx+4ONsW0iJ3YHTjt7eYzBNiTkYail0HsGbFmPlRZbbInLugkIi66hokjhtY8EDz/SHiPw4
	qK+mXeMb5qDr58XAbtUxXgRFAaCJZ1mX5udva/0XUmbjPMwueRL1t7Jii7YOH1bpcggFDvLlfIN
	8Nk3APznlV+qUzQH+vHu+lFIiSGuDuuR0Vx+sXTvhq+A+GwYnlUaWsLBszFpBnE4LC7FGfiDVEJ
	IZBJgNLmIilxC6aDfGsnLlj5bXMiBmkCQBwQLyPSR6tbbr1UgnDhn83H95ooF76iErlmsDdBMEQ
	csQ+u9MNm8EwVAPOidqsfBFMuyTbIDNwvoPPsel5sfObktKCIOoDaft7nJu637sTlP9efjTFLmj
	J4VMhcGJHnR0=
X-Received: by 2002:a05:6000:1a86:b0:4a6:9f2f:4153 with SMTP id ffacd0b85a97d-4e4e23bf784mr6033916f8f.1.1797157397285;
        Sun, 13 Dec 2026 02:23:17 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d261738sm3016075f8f.52.2026.12.13.02.23.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:23:16 -0800 (PST)
Date: Sun, 13 Dec 2026 10:23:15 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Zhengyi Zhang via B4 Relay
 <devnull+zhang.zhengyi.b1.s.mail.nagoya-u.ac.jp@kernel.org>
Cc: zhang.zhengyi.b1@s.mail.nagoya-u.ac.jp, Masami Hiramatsu
 <mhiramat@kernel.org>, Oleg Nesterov <oleg@redhat.com>, Peter Zijlstra
 <peterz@infradead.org>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar
 <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, Dave Hansen
 <dave.hansen@linux.intel.com>, x86@kernel.org, "H. Peter Anvin"
 <hpa@zytor.com>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann
 <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Eduard
 Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>,
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, Emil
 Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>,
 Shuah Khan <shuah@kernel.org>, linux-kernel@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, bpf@vger.kernel.org,
 linux-kselftest@vger.kernel.org
Subject: Re: [PATCH 0/2] uprobes/x86: Emulate ENDBR as NOP
Message-ID: <20261213102315.73cf36b3@pumpkin>
In-Reply-To: <20261213-uprobe-endbr-v1-0-fc7927b91c41@s.mail.nagoya-u.ac.jp>
References: <20261213-uprobe-endbr-v1-0-fc7927b91c41@s.mail.nagoya-u.ac.jp>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Sun, 13 Dec 2026 08:02:18 +0900
Zhengyi Zhang via B4 Relay <devnull+zhang.zhengyi.b1.s.mail.nagoya-u.ac.jp@kernel.org> wrote:

> On distributions that build user space with -fcf-protection (Fedora,
> Ubuntu), almost every function starts with ENDBR64, so a uprobe on a
> function entry single-steps ENDBR64 out of line on every hit. Commit
> e7ed9d9bd037 ("uprobes/x86: Emulate push insns for uprobe on x86")
> emulated push because it was the typical first instruction of a
> function; with ENDBR64 in front, that emulation no longer applies at
> function entries. The uprobe trigger benchmarks do not show the cost,
> because their targets are built with __nocf_check since commit
> af8d27bf15c8 ("selftests/bpf: Mark uprobe trigger functions with
> nocf_check attribute").

Did you consider detecting the ENDBR when adding the uprobe itself?
If there put the actual trap on the following instruction.
That ought to be a lot simpler and will work if/when the kernel supports
user space IBT.

I guess Fedora wants anything it builds to still work if/when the kernel
supports userspace IBT.

David

> 
> Patch 1 emulates ENDBR64 and ENDBR32 like a NOP. This is valid as long
> as the kernel does not support indirect branch tracking for user space;
> the comment in the patch says what has to change if it ever does.
> 
> Patch 2 adds uprobe-endbr and uretprobe-endbr to the trigger benchmarks.
> Patch 1 does not depend on it and can be applied on its own.
> 
> In a KVM guest on an i5-1240P host, uprobe-endbr goes from 0.38 to
> 3.15 M/s and uretprobe-endbr from 0.34 to 2.03 M/s, the same as the
> -nop targets; patch 1 has the table and a bare-metal comparison.
> 
> Other testing, in the same guest:
> - The uprobe-related BPF selftests (attach_probe, uprobe,
>   uprobe_autoattach, uprobe_multi_test, uprobe_syscall, uretprobe_stack,
>   usdt) pass on a lockdep kernel; uretprobe_shadow_stack is skipped
>   because the guest has no CET.
> - A tracefs uprobe on a function starting with ENDBR32 in a 32-bit task,
>   and on one starting with ENDBR64 in a 64-bit task: 2.9-4.6 and
>   2.7-4.5 us per probed call before, 0.42-0.64 and 0.38-0.40 us after.
>   Every hit is counted, and every call, direct or through a function
>   pointer, returns the right value.
> Not tested: the patched kernel on bare metal.
> 
> Of the FUNC symbols in the Ubuntu 24.04 and Fedora 42 base images, 100%
> and 98.6% start with ENDBR64.
> 
> An AI assistant (Claude Opus 5.5) drafted the patches and changelogs and
> ran the tests; I reviewed and revised everything.
> 
> Based on tip/perf/core (9ab83cacdf).
> 
> ---
> Zhengyi Zhang (2):
>       uprobes/x86: Emulate ENDBR as NOP
>       selftests/bpf: Add uprobe trigger benchmarks on ENDBR64
> 
>  arch/x86/kernel/uprobes.c                          | 30 +++++++++++++++++++++-
>  tools/testing/selftests/bpf/bench.c                |  4 +++
>  tools/testing/selftests/bpf/benchs/bench_trigger.c | 30 ++++++++++++++++++++++
>  .../selftests/bpf/benchs/run_bench_uprobes.sh      |  3 ++-
>  4 files changed, 65 insertions(+), 2 deletions(-)
> ---
> base-commit: 9ab83cacdf4ce4e00c2240dd2e748166f6132b89
> change-id: 20261213-uprobe-endbr-6232f24e0596
> 
> Best regards,

