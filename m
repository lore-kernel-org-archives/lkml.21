Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798446920;
	b=J/wi++M56cqTVVOuCu+FRdi9L8amB629gMpvkrn8LJmR+Jbi85PlQQva3AKe2apTmebc
	 7dYw6bRQmV3EQMsywbd+qNSQhIyJmEvahaj0EYNoaZrXF03kNJZDWQk1Y+8XClPSDb5Fw
	 7Bvl5Nrdrhak6/2S02EDiyOVtDPyPr3hYPE5fsDYYkJTNsWXdg8xx6TuqJURv5wdyk2Bl
	 go/KxTF3Lq7xY5joBnj14jbISb+gfih+ihhPyH8E3mBuKdHhxVqSdi83qVAC1EB1ZZB3l
	 k22M8X7405Su4DMOPgIsX+odCeEAMB14npvGgJwKc0n9QUWZLpKz1X8U9lCeDo9adcw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798446920;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ddBIU4dhBJOSqVt5nQXOFEMojnoy6xeLTVPJTUD5Ikk=;
	b=WJSDI72u/5QM6lMq3GZqow8RrsyvszvWGIwyBitQnfRC6jzrmoni+IZzuHE/n2rOFdD8
	 EIjv3sJ6iMzq74wV4jdK9O1yV9HYX0NAzwxePX7f6aiE+Dqich0EYxIcIoi+VApX1jmb7
	 mBaa9XxwMLkpiNtmdnF6QoneA7Hfbb/VlBh7TMDj+LoxiSf+7EXDUMbBZBGq8iG4gePCb
	 jIM/oyqNgM3x6fu0wCz7WF+gQFWh2dbtkQ+AskCEC2LAfoqihd4f1oTRu7Vd8fzkIYxt2
	 6G7M6aLUKuM7IpzXDKLfxcI5Jp+4SrVWnC+LKqhWmvSIKe8rCex6rHGVzXpWFwsZysg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Q/duNT4N";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.54
Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com [209.85.161.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE2AE606A682
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 08:35:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE2AE606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q/duNT4N
Received: by mail-oo1-f54.google.com with SMTP id 006d021491bc7-72fdbc0d8d6so1739180eaf.3
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 00:35:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798446918; cv=none;
        d=google.com; s=arc-20260327;
        b=Zm1iKWTybPNlFe7B93Z7JRViJbVNfc13dnKqBmRD0asT1AxKZ/0mhNMIPczSYmmVVW
         AX/9IbuT+SJDwB0TuzBXTPav1X+hYBN5YMLzWa9SkKtWapVPhk4d4BbuLt169ma9Abes
         /PIMKfATVDminhpRj84f64GxdluwqzphCL2ATHFHeDtz9I948CvD6AYXzYBKBARzGo68
         AtfCRKezBBrp8gDhRzHBgYVtBPnnU6zrg9AIBwIuAwKMo2K6qDCKnXpP9VArpaHaSgwF
         71IgsgEA+hf+OXW+ndl8L/BzYBWRQN/ds6Wq+ZTtUaRuLqBdRXjl15SYn7aQ2Nl/MCw4
         wC5Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ddBIU4dhBJOSqVt5nQXOFEMojnoy6xeLTVPJTUD5Ikk=;
        fh=6hd9OW3+635KelphUmHA7fRa5kdMTzwyQTnmelAtuxo=;
        b=sbWvmVbwGzFyUxbwvnRpMSUCO1xSSXxkU49S3FqLcz5nQNzjMEQSe2zOtfqj3BEe89
         ZZHfRjCnL6GhD6JWxAzQDYuPihJEsfZGoWaGvi8sn/wbdje2eLbXvlssWSCipq1fEq27
         DW5LEJ7DOzrF93eeDmNLq+sM/KD8e+ZW73WOGGE22Ic+Vr8ASrbb/iCnQf0pDVNCAiET
         VXDzc3shFTAQBK4w374i93tWFFu5SoUoScmVPLGFt4TjCy42aVfokr72PGc4v9S6/sZX
         YGJo4Hx0cQzsbmXT7ErsqKkzZG3UUooblOejSgrhkb2P2qa/Yrmv+JIl9viJ4W/Y5SIs
         m+OQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798446918; x=1799051718; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ddBIU4dhBJOSqVt5nQXOFEMojnoy6xeLTVPJTUD5Ikk=;
        b=Q/duNT4NbkTh3AK13ZNk2dAiygVlFcUV1GpAE/AVfZsPkFXK32s6AFn4UlJMB1O5AN
         b3uKgnZjxRkvKghpuClkzWCWWrp3x2E78OkANfyChGAMoR/miMkyfECCU17JVWRMK52J
         MZjOkFS9w1siYYH34WFbWJr7hW/3Kgnx5NQWj56K36Fh6adh0be7be9BlVjuZY2H+Aet
         95vIE79h5eK8PHb8hgHZ6nypD/krPUdBJikek5uTYYiKrIjC8Ueobcv0ay6+JnbvSPcY
         uB3eyqP4mdsd60YMa43oFeXfWyZqulT6NCre/rZaqTjABaMbUUEpwR07cMPyvWRBXNgW
         ZnvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798446918; x=1799051718;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ddBIU4dhBJOSqVt5nQXOFEMojnoy6xeLTVPJTUD5Ikk=;
        b=FkQZfSWAQctOvvv3GKrDxoxmr3Q8qfIszoDSHLaqv2Ff57RtWSgzoxCX/HtLSf3B1c
         DnF+PLk/+InzK/WAWxy7CkIHJ08VF1udzS+Y+5kqBzM1tvNYuIcLLsMR1MKyXLW8q+63
         bmMGtGiixC0nY7mZJcHheKTxcN4jb3d9LHhg4eGXKzsc7zKfUDoj3QVsk+M8Ro8iUqnj
         qmugnj/CfPf9sVX/qhcjVwcO94ZpvAUbfJ1jU9Avki3vTqn7cdJd76GNlQjiEYavzI34
         Khhfe6IwlEKONFigK8P6qD/+yQ52y7lI4ASxYbrXzPmzHuw5E4HYPtCQyitQ6J7gQLjL
         2+Yw==
X-Forwarded-Encrypted: i=1; AL+hErGz/r2Y5ccQfAOrAqpMeiIn5dymMkzF8BZVBSFrBaGsS1IqaJA7t48Aeu6bcfoGQorAaJH0ndiszu+Cm+Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uH+SLaToyACGVhKUUdlRkhuqw9+qiPsNmCqfGjDJjb2MQzWjFLD
	9JBxVTq/oOAc28uSCri0zPwjz0NDOG+u3nj7rHJ3xR/A/gFcsP3yhTwp8/PbdqQZtSaGcG6tRG6
	08grO/8GwSAJu1QssKkx1OQKsrWITp8c=
X-Gm-Gg: AZFdTZftKctr9i5mkNbbACfNJ9HULfl41MDnPmorJF5mc0h+bIAH517Go4AlIMFuY5N
	ZSrH7tXQK2ShlDGy9nFxOfav6GWVk+eMS3dQD5b7LEywgubd9xf9Epy21Fo+1X86boSRfR4gORt
	Q6aIR3ufOoFkeS9FfuXh/NfwlmK3RZyVhzIkN9edfYOzAisguolcUBaH2fv8CY+SCmSLwiGAesr
	PepevGffqlDjh6eeLPct1wjGxYJ+uXB6csxSRDBKUQ7t1fWR6m4pxFY620nrJPnFAq33OImZ/uA
	b56R4vshhWBTHeacYONx2ra6jRuqSOcjUWDKYqvm+x5He1rJKuqdXfATkoiPoFou7UL8cYpwMS+
	enkpsBM4hwWQAkVNvcbLZrTw5J1k/F0Og6JaJH855LXGbxDTMaxz5tpODH6hNuv5HevWLwcE4H+
	mcFAnU7qWT5HNZ
X-Received: by 2002:a05:6820:2087:b0:729:a250:e546 with SMTP id
 006d021491bc7-73ab4988dabmr12633106eaf.0.1798446918193; Mon, 28 Dec 2026
 00:35:18 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261228092435.5b620084-lkp@intel.com>
In-Reply-To: <20261228092435.5b620084-lkp@intel.com>
From: David CARLIER <devnexen@gmail.com>
Date: Mon, 28 Dec 2026 08:35:06 +0000
X-Gm-Features: Aa3M54opq8ZFa9v4b0Ai35u6S5lNlgcKo8MfRuNlZ1BxhKSmnSZslaYER1HYs1o
Message-ID: <CA+XhMqx=pmUv5ezAh3utO2_udWxD+TAv4u20Ebee5O6=gcH7dg@mail.gmail.com>
Subject: Re: [linus:master] [pidfd] 53185181cd: ltp.pidfd_getfd02.fail
To: "Lai, Yi" <yi1.lai@intel.com>
Cc: oe-lkp@lists.linux.dev, lkp@intel.com, linux-kernel@vger.kernel.org, 
	Christian Brauner <brauner@kernel.org>, Josh Triplett <josh@joshtriplett.org>, 
	Bradley Morgan <bradley.morgan@linux.dev>, ltp@lists.linux.it, 
	Yang Xu <xuyang2018.jy@fujitsu.com>, Petr Vorel <pvorel@suse.cz>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, 28 Dec 2026 at 01:50, Lai, Yi <yi1.lai@intel.com> wrote:
>
>
>
> Hello,
>
> kernel test robot noticed "ltp.pidfd_getfd02.fail" on:
>
> commit: 53185181cd592ed20b709f61d8bc3296e302d011 ("pidfd: add PIDFD_GETFD=
_NO_SHARED_FILES to pidfd_getfd()") https://git.kernel.org/cgit/linux/kerne=
l/git/torvalds/linux.git master
>
> [test failed on linux-next/master 742bc5bf1c12d4ca86de3d45fc3347781332dd5=
4]
>
> in testcase: ltp
> version: ltp-x86_64-d65d0c1f5-1_20261226 with following parameters:
>
>         disk: 1HDD
>         fs: btrfs
>         test: syscalls-01
>
>
> config: x86_64-rhel-9.4-ltp
> compiler: gcc-14
> test machine: 4 threads 1 sockets Intel(R) Core(TM) i3-3220 CPU @ 3.30GHz=
 (Ivy Bridge) with 8G memory
>
> (please refer to attached dmesg/kmsg for entire log/backtrace)
>
>
>
> If you fix the issue in a separate patch/commit (i.e. not just a new vers=
ion of the same patch/commit), kindly add following tags
> | Reported-by: kernel test robot <yi1.lai@intel.com>
> | Closes: https://lore.kernel.org/oe-lkp/20261228092435.5b620084-lkp@inte=
l.com
>
>
> PATH=3D/lkp/benchmarks/ltp:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/=
bin:/lkp/lkp/src/bin
> 2026-12-27 03:58:25 cd /lkp/benchmarks/ltp '/lib/modules/7.4.0-rc1+/build=
' -> '/usr/src/linux-modbuild-x86_64-rhel-9.4-ltp-53185181cd592ed20b709f61d=
8bc3296e302d011'
> 2026-12-27 03:58:25 make -j4 -C /lib/modules/7.4.0-rc1+/build M=3D/lkp/be=
nchmarks/ltp/testcases/kernel/syscalls/delete_module KCFLAGS=3D-Wno-implici=
t-function-declaration -Wno-int-conversion
> make: Entering directory '/usr/src/perf_selftests-x86_64-rhel-9.4-ltp-531=
85181cd592ed20b709f61d8bc3296e302d011'
> make[1]: Entering directory '/opt/rootfs/tmp/keep-initrd/lkp/benchmarks/l=
tp/testcases/kernel/syscalls/delete_module'
> warning: the compiler differs from the one used to build the kernel
>   The kernel was built by: gcc-14 (Debian 14.2.0-19) 14.2.0
>   You are using:           gcc (Debian 14.2.0-19) 14.2.0
> warning: pahole version differs from the one used to build the kernel
>   The kernel was built with: 132
>   You are using:             130
>   CC [M]  dummy_del_mod.o
>   CC [M]  dummy_del_mod_dep.o
> dummy_del_mod.c:20:5: warning: no previous prototype for =E2=80=98dummy_f=
unc_test=E2=80=99 [-Wmissing-prototypes]
>    20 | int dummy_func_test(void)
>       |     ^~~~~~~~~~~~~~~
>   MODPOST Module.symvers
> WARNING: modpost: dummy_del_mod.ko: missing MODULE_DESCRIPTION()
> WARNING: modpost: dummy_del_mod_dep.ko: missing MODULE_DESCRIPTION()
>   CC [M]  dummy_del_mod.mod.o
>   CC [M]  .module-common.o
>   CC [M]  dummy_del_mod_dep.mod.o
>   LD [M]  dummy_del_mod_dep.ko
>   LD [M]  dummy_del_mod.ko
> make[1]: Leaving directory '/opt/rootfs/tmp/keep-initrd/lkp/benchmarks/lt=
p/testcases/kernel/syscalls/delete_module'
> make: Leaving directory '/usr/src/perf_selftests-x86_64-rhel-9.4-ltp-5318=
5181cd592ed20b709f61d8bc3296e302d011'
> build_module delete_module: pass
> 2026-12-27 03:58:27 make -j4 -C /lib/modules/7.4.0-rc1+/build M=3D/lkp/be=
nchmarks/ltp/testcases/kernel/syscalls/finit_module KCFLAGS=3D-Wno-implicit=
-function-declaration -Wno-int-conversion
> make: Entering directory '/usr/src/perf_selftests-x86_64-rhel-9.4-ltp-531=
85181cd592ed20b709f61d8bc3296e302d011'
> make[1]: Entering directory '/opt/rootfs/tmp/keep-initrd/lkp/benchmarks/l=
tp/testcases/kernel/syscalls/finit_module'
> warning: the compiler differs from the one used to build the kernel
>   The kernel was built by: gcc-14 (Debian 14.2.0-19) 14.2.0
>   You are using:           gcc (Debian 14.2.0-19) 14.2.0
> warning: pahole version differs from the one used to build the kernel
>   The kernel was built with: 132
>   You are using:             130
>   CC [M]  finit_module.o
>   MODPOST Module.symvers
> WARNING: modpost: finit_module.ko: missing MODULE_DESCRIPTION()
>   CC [M]  finit_module.mod.o
>   CC [M]  .module-common.o
>   LD [M]  finit_module.ko
> make[1]: Leaving directory '/opt/rootfs/tmp/keep-initrd/lkp/benchmarks/lt=
p/testcases/kernel/syscalls/finit_module'
> make: Leaving directory '/usr/src/perf_selftests-x86_64-rhel-9.4-ltp-5318=
5181cd592ed20b709f61d8bc3296e302d011'
> build_module finit_module: pass
> 2026-12-27 03:58:29 make -j4 -C /lib/modules/7.4.0-rc1+/build M=3D/lkp/be=
nchmarks/ltp/testcases/kernel/syscalls/init_module KCFLAGS=3D-Wno-implicit-=
function-declaration -Wno-int-conversion
> make: Entering directory '/usr/src/perf_selftests-x86_64-rhel-9.4-ltp-531=
85181cd592ed20b709f61d8bc3296e302d011'
> make[1]: Entering directory '/opt/rootfs/tmp/keep-initrd/lkp/benchmarks/l=
tp/testcases/kernel/syscalls/init_module'
> warning: the compiler differs from the one used to build the kernel
>   The kernel was built by: gcc-14 (Debian 14.2.0-19) 14.2.0
>   You are using:           gcc (Debian 14.2.0-19) 14.2.0
> warning: pahole version differs from the one used to build the kernel
>   The kernel was built with: 132
>   You are using:             130
>   CC [M]  init_module.o
>   MODPOST Module.symvers
> WARNING: modpost: init_module.ko: missing MODULE_DESCRIPTION()
>   CC [M]  init_module.mod.o
>   CC [M]  .module-common.o
>   LD [M]  init_module.ko
> make[1]: Leaving directory '/opt/rootfs/tmp/keep-initrd/lkp/benchmarks/lt=
p/testcases/kernel/syscalls/init_module'
> make: Leaving directory '/usr/src/perf_selftests-x86_64-rhel-9.4-ltp-5318=
5181cd592ed20b709f61d8bc3296e302d011'
> build_module init_module: pass
> 2026-12-27 03:58:31 export LTP_RUNTIME_MUL=3D2
> 2026-12-27 03:58:31 export LTPROOT=3D/lkp/benchmarks/ltp
> 2026-12-27 03:58:31 kirk -f syscalls-01 --tmp-dir /fs/sda2/tmpdir Host in=
formation
>         Hostname:   lkp-ivb-d04
>         Python:     3.13.5 (main, Jun 13 2026, 14:18:01) [GCC 14.2.0]
>         Directory:  /fs/sda2/tmpdir/kirk.root/tmpdzz2mlk6
>
> Connecting to SUT: default
>
> Suite: syscalls-01
> =E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=
=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=
=94=80=E2=94=80
> [1;37maccept01: [0m[1;32mpass[0m  (0.029s)
> [1;37maccept4_01: [0m[1;36mskip[0m  (0.033s)
> [1;37maccess04: [0m[1;32mpass[0m  (0.049s)
> [1;37macct01: [0m[1;32mpass[0m  (0.034s)
> [1;37mbind04: [0m[1;32mpass[0m  (0.131s)
> [1;37mbind05: [0m[1;36mskip[0m  (0.041s)
> [1;37mbpf_prog01: [0m[1;32mpass[0m  (0.020s)
> [1;37mcapset01: [0m[1;32mpass[0m  (0.036s)
> [1;37mchown02_16: [0m[1;36mskip[0m  (0.024s)
> [1;37mchroot04: [0m[1;32mpass[0m  (0.027s)
> [1;37mclone06: [0m[1;32mpass[0m  (0.030s)
> [1;37mclone11: [0m[1;32mpass[0m  (0.041s)
> [1;37mdup03: [0m[1;32mpass[0m  (0.033s)
> [1;37mdup05: [0m[1;32mpass[0m  (0.027s)
> [1;37mdup202: [0m[1;32mpass[0m  (0.034s)
> [1;37mdup203: [0m[1;32mpass[0m  (0.034s)
> [1;37mepoll_wait06: [0m[1;32mpass[0m  (0.033s)
> [1;37mepoll_wait14: [0m[1;32mpass[0m  (0.027s)
> [1;37mexeclp01: [0m[1;32mpass[0m  (0.048s)
> [1;37mexecve05: [0m[1;32mpass[0m  (0.374s)
> [1;37mfaccessat01: [0m[1;32mpass[0m  (0.017s)
> [1;37mfaccessat02: [0m[1;32mpass[0m  (0.029s)
> [1;37mposix_fadvise03: [0m[1;32mpass[0m  (0.027s)
> [1;37mfchdir02: [0m[1;32mpass[0m  (0.035s)
> [1;37mfchmod02: [0m[1;32mpass[0m  (0.033s)
> [1;37mfchmodat01: [0m[1;32mpass[0m  (0.040s)
> [1;37mfchown02: [0m[1;32mpass[0m  (0.027s)
> [1;37mfchown05_16: [0m[1;36mskip[0m  (0.028s)
> [1;37mfchroot11: [0m[1;32mpass[0m  (0.034s)
> [1;37mfcntl01_64: [0m[1;32mpass[0m  (0.014s)
> [1;37mfcntl09_64: [0m[1;32mpass[0m  (0.019s)
> [1;37mfcntl15_64: [0m[1;32mpass[0m  (0.035s)
> [1;37mfcntl22_64: [0m[1;32mpass[0m  (0.007s)
> [1;37mfcntl36_64: [0m[1;32mpass[0m  (7.091s)
> [1;37mfdatasync03: [0m[1;32mpass[0m  (15.600s)
> [1;37mflock06: [0m[1;32mpass[0m  (0.039s)
> [1;37mfsmount02: [0m[1;32mpass[0m  (1.066s)
> [1;37mfspick01: [0m[1;32mpass[0m  (1.256s)
> [1;37mfstat03: [0m[1;32mpass[0m  (0.032s)
> [1;37mgetcwd02: [0m[1;32mpass[0m  (0.025s)
> [1;37mgeteuid01: [0m[1;32mpass[0m  (0.030s)
> [1;37mgethostname01: [0m[1;32mpass[0m  (0.025s)
> [1;37mgetpid01: [0m[1;32mpass[0m  (0.162s)
> [1;37mgettid02: [0m[1;32mpass[0m  (0.026s)
> [1;37mgettimeofday01: [0m[1;32mpass[0m  (0.027s)
> [1;37mgetuid01: [0m[1;32mpass[0m  (0.026s)
> [1;37mgetxattr04: [0m[1;32mpass[0m  (0.530s)
> [1;37mioctl_loop06: [0m[1;32mpass[0m  (0.128s)
> [1;37mioctl_ns04: [0m[1;32mpass[0m  (0.030s)
> [1;37mioctl_ficlonerange01: [0m[1;32mpass[0m  (0.802s)
> [1;37minotify03: [0m[1;32mpass[0m  (0.392s)
> [1;37minotify04: [0m[1;32mpass[0m  (0.025s)
> [1;37mfanotify07: [0m[1;32mpass[0m  (0.062s)
> [1;37mfanotify10: [0m[1;36mskip[0m  (7.442s)
> [1;37mfanotify19: [0m[1;32mpass[0m  (0.414s)
> [1;37mfanotify24: [0m[1;36mskip[0m  (13.126s)
> [1;37mioprio_get01: [0m[1;32mpass[0m  (0.657s)
> [1;37mkeyctl03: [0m[1;32mpass[0m  (0.038s)
> [1;37mkeyctl11: [0m[1;32mpass[0m  (0.054s)
> [1;37mkeyctl19: [0m[1;32mpass[0m  (0.035s)
> [1;37mkeyctl27: [0m[1;32mpass[0m  (0.053s)
> [1;37mkill06: [0m[1;32mpass[0m  (0.029s)
> [1;37mkill10: [0m[1;32mpass[0m  (1.044s)
> [1;37mkill11: [0m[1;31mbroken[0m  (10m 0s)
> [1;37mlandlock03: [0m[1;36mskip[0m  (0.693s)
> [1;37mlinkat02: [0m[1;32mpass[0m  (2.254s)
> [1;37mllistxattr01: [0m[1;32mpass[0m  (0.039s)
> [1;37mlstat01_64: [0m[1;32mpass[0m  (0.022s)
> [1;37mmlockall01: [0m[1;32mpass[0m  (0.047s)
> [1;37mmknod03: [0m[1;32mpass[0m  (0.043s)
> [1;37mmknod05: [0m[1;32mpass[0m  (0.045s)
> [1;37mmknod09: [0m[1;32mpass[0m  (0.036s)
> [1;37mmlock03: [0m[1;32mpass[0m  (0.038s)
> [1;37mmlock202: [0m[1;32mpass[0m  (0.046s)
> [1;37mmmap08: [0m[1;32mpass[0m  (0.028s)
> [1;37mmmap09: [0m[1;32mpass[0m  (0.038s)
> [1;37mmmap21_02: [0m[1;32mpass[0m  (0.039s)
> [1;37mmmap24: [0m[1;32mpass[0m  (0.024s)
> [1;37mmodify_ldt01: [0m[1;36mskip[0m  (0.013s)
> [1;37mmount02: [0m[1;32mpass[0m  (0.349s)
> [1;37mmount04: [0m[1;32mpass[0m  (0.326s)
> [1;37mmount08: [0m[1;32mpass[0m  (0.045s)
> [1;37mmremap07: [0m[1;32mpass[0m  (0.046s)
> [1;37mmsgctl01: [0m[1;32mpass[0m  (0.025s)
> [1;37mmsgget04: [0m[1;32mpass[0m  (0.031s)
> [1;37mmsgsnd06: [0m[1;32mpass[0m  (0.052s)
> [1;37mmunlock01: [0m[1;32mpass[0m  (0.050s)
> [1;37mname_to_handle_at03: [0m[1;32mpass[0m  (0.050s)
> [1;37mnftw01: [0m[1;32mpass[0m  (0.049s)
> [1;37mopen06: [0m[1;32mpass[0m  (0.033s)
> [1;37mopen07: [0m[1;32mpass[0m  (0.030s)
> [1;37mopen10: [0m[1;32mpass[0m  (0.032s)
> [1;37mopen11: [0m[1;32mpass[0m  (0.040s)
> [1;37mmadvise11: [0m[1;32mpass[0m  (1.693s)
> [1;37mpidfd_getfd02: [0m[1;31mfail[0m  (0.034s)
> [1;37mpidfd_open04: [0m[1;32mpass[0m  (0.027s)
> [1;37mpidfd_send_signal02: [0m[1;32mpass[0m  (0.031s)
> [1;37mpipe2_02: [0m[1;32mpass[0m  (0.065s)
> [1;37mpipeio_1: [0m[1;32mpass[0m  (0.049s)
> [1;37mpipeio_6: [0m[1;32mpass[0m  (0.009s)
> [1;37mprctl01: [0m[1;32mpass[0m  (0.026s)
> [1;37mprctl07: [0m[1;32mpass[0m  (0.027s)
> [1;37mprctl10: [0m[1;32mpass[0m  (0.031s)
> [1;37mpread01_64: [0m[1;32mpass[0m  (0.025s)
> [1;37mpreadv02: [0m[1;32mpass[0m  (0.039s)
> [1;37mpreadv03_64: [0m[1;32mpass[0m  (12.625s)
> [1;37mdirtyc0w: [0m[1;32mpass[0m  (1.723s)
> [1;37mpselect02: [0m[1;32mpass[0m  (0.035s)
> [1;37mptrace05: [0m[1;32mpass[0m  (0.078s)
> [1;37mquotactl04: [0m[1;32mpass[0m  (0.360s)
> [1;37mread04: [0m[1;32mpass[0m  (0.043s)
> [1;37mreaddir01: [0m[1;32mpass[0m  (11.995s)
> [1;37mrecvmsg02: [0m[1;32mpass[0m  (0.043s)
> [1;37mremovexattr02: [0m[1;32mpass[0m  (0.014s)
> [1;37mrename01: [0m[1;32mpass[0m  (11.943s)
> [1;37mrename09: [0m[1;32mpass[0m  (0.045s)
> [1;37mrename13: [0m[1;32mpass[0m  (12.518s)
> [1;37mrequest_key01: [0m[1;32mpass[0m  (0.037s)
> [1;37mrequest_key05: [0m[1;32mpass[0m  (0.047s)
> [1;37mrt_sigaction01: [0m[1;32mpass[0m  (0.026s)
> [1;37mrt_sigprocmask01: [0m[1;32mpass[0m  (0.035s)
> [1;37msched_getparam01: [0m[1;32mpass[0m  (0.056s)
> [1;37msched_rr_get_interval01: [0m[1;32mpass[0m  (0.039s)
> [1;37msched_setscheduler03: [0m[1;32mpass[0m  (0.034s)
> [1;37msemctl08: [0m[1;36mskip[0m  (0.032s)
> [1;37msemget05: [0m[1;32mpass[0m  (0.272s)
> [1;37msendfile02_64: [0m[1;32mpass[0m  (0.047s)
> [1;37msendfile05: [0m[1;32mpass[0m  (0.030s)
> [1;37msendfile06_64: [0m[1;32mpass[0m  (0.022s)
> [1;37msendmmsg01: [0m[1;32mpass[0m  (0.038s)
> [1;37msendto03: [0m[1;32mpass[0m  (0.080s)
> [1;37msetgid01_16: [0m[1;36mskip[0m  (0.059s)
> [1;37msetgid02_16: [0m[1;36mskip[0m  (0.042s)
> [1;37msetgid03: [0m[1;32mpass[0m  (0.030s)
> [1;37msetgroups02_16: [0m[1;36mskip[0m  (0.040s)
> [1;37msethostname03: [0m[1;32mpass[0m  (0.031s)
> [1;37msetns02: [0m[1;32mpass[0m  (0.033s)
> [1;37msetpgid03: [0m[1;32mpass[0m  (0.057s)
> [1;37msetpriority02: [0m[1;32mpass[0m  (0.030s)
> [1;37msetresuid01: [0m[1;32mpass[0m  (0.044s)
> [1;37msetresuid02: [0m[1;32mpass[0m  (0.028s)
> [1;37msetresuid04: [0m[1;32mpass[0m  (0.030s)
> [1;37msetreuid06: [0m[1;32mpass[0m  (0.030s)
> [1;37msettimeofday01: [0m[1;32mpass[0m  (0.029s)
> [1;37msetuid04_16: [0m[1;36mskip[0m  (0.041s)
> [1;37mshmat03: [0m[1;32mpass[0m  (0.035s)
> [1;37mshmctl01: [0m[1;32mpass[0m  (0.056s)
> [1;37mshmget04: [0m[1;32mpass[0m  (0.028s)
> [1;37msigaction01: [0m[1;32mpass[0m  (0.029s)
> [1;37msigaction02: [0m[1;32mpass[0m  (0.016s)
> [1;37msignal04: [0m[1;32mpass[0m  (0.027s)
> [1;37msigprocmask01: [0m[1;32mpass[0m  (0.016s)
> [1;37msigsuspend01: [0m[1;32mpass[0m  (1.030s)
> [1;37msigwaitinfo01: [0m[1;32mpass[0m  (0.352s)
> [1;37msocketcall02: [0m[1;36mskip[0m  (0.023s)
> [1;37msocketpair01: [0m[1;32mpass[0m  (0.060s)
> [1;37msplice05: [0m[1;32mpass[0m  (0.046s)
> [1;37mtee02: [0m[1;32mpass[0m  (0.048s)
> [1;37msync01: [0m[1;32mpass[0m  (14.300s)
> [1;37mtgkill01: [0m[1;32mpass[0m  (0.659s)
> [1;37mtimes01: [0m[1;32mpass[0m  (0.038s)
> [1;37mtimerfd04: [0m[1;32mpass[0m  (0.193s)
> [1;37mtimer_create03: [0m[1;32mpass[0m  (0.025s)
> [1;37munlink08: [0m[1;32mpass[0m  (0.044s)
> [1;37muserfaultfd03: [0m[1;32mpass[0m  (0.052s)
> [1;37muserfaultfd07: [0m[1;32mpass[0m  (0.052s)
> [1;37mutimensat01: [0m[1;32mpass[0m  (0.356s)
> [1;37mvfork01: [0m[1;32mpass[0m  (0.023s)
> [1;37mvhangup01: [0m[1;32mpass[0m  (0.030s)
> [1;37mwaitpid11: [0m[1;32mpass[0m  (0.053s)
> [1;37mwaitid07: [0m[1;32mpass[0m  (0.044s)
> [1;37mwrite06: [0m[1;32mpass[0m  (0.027s)
> [1;37mperf_event_open02: [0m[1;32mpass[0m  (10.706s)
> [1;37mfutex_wait07: [0m[1;32mpass[0m  (0.650s)
> [1;37mfutex_waitv03: [0m[1;32mpass[0m  (0.040s)
> [1;37mfutex_wake01: [0m[1;32mpass[0m  (0.041s)
> [1;37mmemfd_create02: [0m[1;32mpass[0m  (0.025s)
> [1;37mcopy_file_range02: [0m[1;36mskip[0m  (0.467s)
> [1;37mstatx02: [0m[1;32mpass[0m  (0.029s)
> [1;37mstatx04: [0m[1;32mpass[0m  (1.004s)
> [1;37mstatx08: [0m[1;36mskip[0m  (12.123s)
> [1;37mio_uring03: [0m[1;32mpass[0m  (0.062s)
>
> Execution time: 12m 42s
>
> Disconnecting from SUT: default
>
> Target information
> =E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=
=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=
=94=80=E2=94=80
> Kernel:   Linux 7.4.0-rc1+ #1 SMP PREEMPT Fri Dec 25 02:25:37 CST 2026
> Cmdline:  ip=3D::::lkp-ivb-d04::dhcp
>           root=3D/dev/ram0
>           RESULT_ROOT=3D/result/ltp/1HDD-btrfs-syscalls-01/lkp-ivb-d04/de=
bian-13-x86_64-20250902.cgz/x86_64-rhel-9.4-ltp/gcc-14/53185181cd592ed20b70=
9f61d8bc3296e302d011/0
>           BOOT_IMAGE=3D/pkg/linux/x86_64-rhel-9.4-ltp/gcc-14/53185181cd59=
2ed20b709f61d8bc3296e302d011/vmlinuz-7.4.0-rc1+
>           branch=3Dinternal-devel/devel-hourly-20261221-035842
>           job=3D/lkp/jobs/scheduled/lkp-ivb-d04/ltp-1HDD-btrfs-syscalls-0=
1-debian-13-x86_64-20250902.cgz-53185181cd59-20261227-19581-w7ohef-0.yaml
>           user=3Dlkp
>           ARCH=3Dx86_64
>           kconfig=3Dx86_64-rhel-9.4-ltp
>           commit=3D53185181cd592ed20b709f61d8bc3296e302d011
>           intremap=3Dposted_msi
>           max_uptime=3D7200
>           LKP_SERVER=3Dinternal-lkp-server
>           nokaslr
>           selinux=3D0
>           debug
>           apic=3Ddebug
>           sysrq_always_enabled
>           rcupdate.rcu_cpu_stall_timeout=3D100
>           net.ifnames=3D0
>           printk.devkmsg=3Don
>           panic=3D-1
>           softlockup_panic=3D1
>           nmi_watchdog=3Dpanic
>           oops=3Dpanic
>           load_ramdisk=3D2
>           prompt_ramdisk=3D0
>           drbd.minor_count=3D8
>           systemd.log_level=3Derr
>           ignore_loglevel
>           console=3Dtty0
>           earlyprintk=3DttyS0,115200
>           console=3DttyS0,115200
>           vga=3Dnormal
>           rw
>           keep_initrds=3D/osimage/pkg/debian-13-x86_64-20250902.cgz/ltp-x=
86_64-d65d0c1f5-1_20261226.cgz
>           acpi_rsdp=3D0x000f0490
> Machine:  unknown
> Arch:     x86_64
> RAM:      6892044 kB
> Swap:     0 kB
> Distro:   debian 13
>
> =E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=
=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=
=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80
>       TEST SUMMARY
> =E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=
=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=
=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80
> Suite:   syscalls-01
> Runtime: 12m 34s
> Runs:    182
>
> Results:
>     Passed:   2950
>     Failed:   1
>     Broken:   1
>     Skipped:  51
>     Warnings: 0
>
> [1;31mBroken:[0m
>     =E2=80=A2 kill11
>
> [1;31mFailures:[0m
>     =E2=80=A2 pidfd_getfd02
>
> Session stopped
> /tmp/kirk.root/latest is not found
>
>
> The kernel config and materials to reproduce are available at:
> https://download.01.org/0day-ci/archive/20261228/20261228092435.5b620084-=
lkp@intel.com
>
>
> --
> 0-DAY CI Kernel Test Service
> https://github.com/intel/lkp-tests/wiki
>

Hi,

Thanks for the report. This is the test rather than the kernel:
pidfd_getfd02 uses 1 as its invalid flags value, and that bit is now
PIDFD_GETFD_NO_SHARED_FILES. The test targets its own process, so the
call is refused with ELOOP instead of EINVAL. Unknown flags are still
rejected with EINVAL.

I just sent an LTP patch that passes -1 instead.

Cheers
