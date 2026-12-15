Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797329924;
	b=fJKbIszDrlde7a0O15EbwZmBUxhBQ7F7s/Fep4pF4X1UcrLlGHmB13rs4noJisJDd29W
	 aO/l4dv/PkJe13+BGm1xUJBTU0hEBcAXCnqgTfH3O8xh6V76UZwokKeeOjpZC/dde0059
	 kd+JlvPxow6NlS3dWgdij4DwNmQiLS4dRDia5JuxNXXFMjqxf3P9MEtIjLT+0270Gd79W
	 UNX78d0Er+FZFuRaJ72q5tQuTQbNgx32OUiBoAOq7e2+Zcaw6EizuY8bQdEfmCFNuG+yQ
	 FhcOOipsTs8xJysbov3GCKqQpmaQe1G9zyyYAxWOIjJtGaksbWspBkeu7t3r0loUi9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797329924;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=twsQbTUjYxk3ZKWoht+4GEKBLR2v7YnkyWccUWiI2+A=;
	b=gAjllqz2dHrBqds+VarMGa4S6IdTkDrRzF4APK1Y8oNiKS/cuvlYW+XK/tMKHS6cSL/L
	 Ew8V84wtgwZn4N9GhiMHmijHlzXANGAzkR9WcZz+bp+9ma7bpEdlmnHyFWugFuk5G3r9d
	 CevtCq/Vq31p7vZKQsKdEIX/oU7khryjKpIF/jMvfQMkt7A8N20IFBHumshHGRwBzYLwK
	 eJb2l9RNcM9efm3H7iAbl8Sw9lZUnhzqGKClQC+9Ry2I5Km54st90hThtRZgw/g+8Jbaw
	 zZzeQ8t3AN4PiQAXq3UlNDB+/LL+6tffUS279J68Iy1JNmABlRX5dOp9TygkREsSqjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qPhCG4OM;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 476F7606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:18:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 476F7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qPhCG4OM
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-49412eb1474so321148f8f.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 02:18:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797329923; x=1797934723; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=twsQbTUjYxk3ZKWoht+4GEKBLR2v7YnkyWccUWiI2+A=;
        b=qPhCG4OMJWYWwakOCYv4K8nS+nv9Wa3aPcu0x+0pdcETdVLxt+6RGZnL7zS29lJIdq
         svVMeU6SJHnsa9VbceFXfbciFu6Ru75aDbnUAXy4aqY6tjYhW0MpSKdUNfYaXGmcpi0f
         lzOHquG7lUZ72jTZWw5AOdd7pd/bno9iVBKu2ckPe72Qc9HkQu/UsII/KaP3kr/EyCd+
         JU5pGkpmej0I+tvaYOIf/YP4T4DZkoF+JWHgAAi0SKhUsnVpjRBU1yt3pg59iHsWf/bj
         M4+a/eHKnqJoAA2X79csRhe4rQTgQkbjKt1Sv356d/DP48fFBtQo7z/5ClUV1rJUzKkJ
         ITDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797329923; x=1797934723;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=twsQbTUjYxk3ZKWoht+4GEKBLR2v7YnkyWccUWiI2+A=;
        b=XuI9qyN45dmt4P+PVWs4PFouIX4M2/y994DBhw46ifimnVKxWeZvRcoXNmVgDe8sW4
         S58e0PLyFwn3gr/8tL+mdpy4557yklAcatgTT2oZA70/ly6e0E0w9bcdSbj4CeuJ31/y
         7RKBkVxQbt17jxWkzTNWb2s7LKveV5b3+8+Gib1NIw7QuRA7cxIbO/f1z6a0KdmoUemy
         8UOGiFzYdyuBvmxCoZRrpZSNBWzY/p/9LWQ9nNTqFqBk6DveMtS4cvgdaA2/4+rwRGEe
         2DT5aeLDgsIqDt3KdQ3zXXG6WC9P4LcwBLWSq5aB2kKqlt5mI1623vY8cVBkpWMc7BxH
         8LuA==
X-Forwarded-Encrypted: i=1; AL+hErEmZhoTFVLFqEmWTBx8WCyMQil0Z85ucDQ9is7qZy1VRt0+6B+Uw2FKbCcaKiPz/QRBRviSBMFLDJg2RJA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGOYPpyw6DAUHbos8FJkCUEHhbqWqk4XwgxmrkiVudJ8j1m1+w5
	eRLEUM88zO8+CmO/phEI+bQSORpnUy46C1rguj9ENx3edFOpxzt1C15M
X-Gm-Gg: AZFdTZfpgj+OJ9Q6BEfGjeN4X0v9ro1CnMgZek5pVSN0fqMDtWELDcVqsTy+bdXvpXV
	Vl6qWIztiX4QgJDC1Zlz10qitRB31tpT0WhwOh02bT9wmMXxOkuLcJKkUp0/uqJ3ea0gR76GA+3
	zNeIR2MxCcmZMUY4RAD2d2JhbJ/WsWl9tcC0aZyt+tAvnJORzRS5uNL4aZBcIkKoqwyb32+TJMa
	FAM9WPDo6vI+L8QvRTZT8w9vasJHOBTJBgd4as18hpuDoDcX3i7GTZIO1h/M+0HTKT74bhfW6LB
	l51gK8BU0zgHr+bl89XFxpyeSoOsrlxa+CqY1BGGBq8dbI+SIiiLzI6KSVdKQLYwQK8YFXGfoCd
	IElYpr0qle1k/ZuxsiVmGcIJhoT5gYRJsXjWm1XNYLw0vS8Xe7/8VjffvPfW5ltnS2Xctf1156j
	ICyhTx2gx2FKetAQEkMKV5Hl2NnLdrJ3EirIZ6tTBP94gNcZO94HlSCw6GzJRXRiO7qGfAviiKu
	zackKlg9RB+ZDaCXpqNbBNJCdQTDLbfxaOaTuAhRexQmZ9KDdmAG09LuPcXufVUz52deUoEFTQp
	W8aw+HvzlsayVDfCl7sonJJvn6GX5icLYtebwE6QF5m7le4sIiRDnjCED3jSTcxYkw==
X-Received: by 2002:a05:6000:40ce:b0:491:3fdd:af42 with SMTP id ffacd0b85a97d-4e9241bd7bdmr2971570f8f.37.1797329922640;
        Tue, 15 Dec 2026 02:18:42 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95f29592asm3609035f8f.52.2026.12.15.02.18.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:18:42 -0800 (PST)
Date: Tue, 15 Dec 2026 10:18:41 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Odin Bjerke <od.bjerke@gmail.com>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon
 <will@kernel.org>, Masami Hiramatsu <mhiramat@kernel.org>, Oleg Nesterov
 <oleg@redhat.com>, Peter Zijlstra <peterz@infradead.org>, Mark Rutland
 <mark.rutland@arm.com>, linux-arm-kernel@lists.infradead.org,
 linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [BUG] arm64: uprobes: a probe between LDXR and STXR makes the
 STXR fail
Message-ID: <20261215101841.4d600bf3@pumpkin>
In-Reply-To: <20261214203940.36943-1-od.bjerke@gmail.com>
References: <20261214203940.36943-1-od.bjerke@gmail.com>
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

On Mon, 14 Dec 2026 21:39:37 +0100
Odin Bjerke <od.bjerke@gmail.com> wrote:

> Hi,
> 
> On arm64, a uprobe on an instruction between a load-exclusive and its
> store-exclusive makes the store-exclusive fail every time the probe is
> hit. A retry loop around the sequence, as compilers emit for atomics
> when targeting Armv8.0, never completes while the probe is set, and a
> single attempt, as in a weak compare-and-swap or a trylock, always
> fails. This has been the case since uprobe support for arm64, in v4.10,
> and reproduces on v7.4-rc7.
> 
> aarch64_insn_is_steppable() rejects the exclusives themselves, for
> kprobes and uprobes alike:
> 
>     Instructions doing an exclusive load/store are not going to
>     complete successfully when single-step exception handling happens
>     in the middle of the sequence.
> 
> kprobes also rejects the instructions in between, with
> is_probed_address_atomic(), since commit 2dd0e8d2d2a1 ("arm64: Kprobes
> with single stepping support"). arch_uprobe_analyze_insn(), since
> commit 9842ceae9fa8 ("arm64: Add uprobe support"), has no such check.
> It has only the probed instruction's bytes, so it would need to read
> the ones before it as well. Without kallsyms to bound the scan, it
> could only err towards refusing too much. I can test a patch.

I'd suggest reading the following instructions looking for the stx.
But it can only check a few instructions (in either direction) so
the error case will be to miss code between ldx and stx.

Note that ldx/stx doesn't scale well, another cpu executing the ldx
breaks the stx, so the more cpu in the system, the more instructions
between the ldx and stx the less likely it is for a contended ldx/stx
to make progress on any cpu.

David


> 
> The reproducer probes the ADD in
> 
>     ldxr    x1, [x0]
>     add     x1, x1, #1      // probed
>     stxr    w2, x1, [x0]
> 
> in a single attempt, try_inc(), and in a retry loop, inc(), and for
> comparison, the instruction after each STXR. It needs root,
> CONFIG_UPROBE_EVENTS, a C compiler and objdump.
> 
> $ cat llsc.c
> /*
>  *   ./llsc try N   N attempts with try_inc(): prints how many failed
>  *   ./llsc loop N  N increments with inc(): prints the counter
>  */
> #include <stdint.h>
> #include <stdio.h>
> #include <stdlib.h>
> #include <string.h>
> 
> uint32_t try_inc(uint64_t *p);
> void inc(uint64_t *p);
> 
> __asm__(
> 	"	.text\n"
> 	"	.globl	try_inc\n"
> 	"	.type	try_inc, %function\n"
> 	"try_inc:\n"
> 	"	ldxr	x1, [x0]\n"
> 	"try_inc_in:\n"
> 	"	add	x1, x1, #1\n"
> 	"	stxr	w2, x1, [x0]\n"
> 	"try_inc_out:\n"
> 	"	mov	w0, w2\n"
> 	"	ret\n"
> 	"	.size	try_inc, . - try_inc\n"
> 	"	.globl	inc\n"
> 	"	.type	inc, %function\n"
> 	"inc:\n"
> 	"	ldxr	x1, [x0]\n"
> 	"inc_in:\n"
> 	"	add	x1, x1, #1\n"
> 	"	stxr	w2, x1, [x0]\n"
> 	"inc_out:\n"
> 	"	cbnz	w2, inc\n"
> 	"	ret\n"
> 	"	.size	inc, . - inc\n");
> 
> static uint64_t counter;
> 
> int main(int argc, char **argv)
> {
> 	int n = argc > 2 ? atoi(argv[2]) : 3;
> 	int failed = 0;
> 
> 	if (argc > 1 && !strcmp(argv[1], "try")) {
> 		for (int i = 0; i < n; i++)
> 			failed += try_inc(&counter) != 0;
> 		printf("%d of %d store-exclusives failed\n", failed, n);
> 	} else {
> 		for (int i = 0; i < n; i++)
> 			inc(&counter);
> 		printf("counter: %lu\n", (unsigned long)counter);
> 	}
> 	return 0;
> }
> $ cat repro.sh
> #!/bin/sh
> # Runs ./llsc without a uprobe, with one after each store-exclusive, then with
> # one between each load- and store-exclusive. Run as root.
> set -eu
> cd "$(dirname "$0")"
> cc -O2 -o llsc llsc.c
> offset() {
> 	objdump -dF llsc |
> 		sed -n "s/^[0-9a-f]* <$1> (File Offset: \(0x[0-9a-f]*\)):\$/\1/p"
> }
> 
> t=/sys/kernel/tracing
> [ -e $t/uprobe_events ] || mount -t tracefs nodev $t
> 
> # Runs the command with a uprobe on the label $1, for at most 5 seconds.
> probed() {
> 	label=$1
> 	shift
> 	echo "with a probe on $label, at file offset $(offset "$label"):"
> 	echo "p:llsc_$label $PWD/llsc:$(offset "$label")" >> $t/uprobe_events
> 	echo 1 > $t/events/uprobes/llsc_$label/enable
> 	status=0
> 	timeout 5 "$@" || status=$?
> 	echo 0 > $t/events/uprobes/llsc_$label/enable
> 	hits=$(awk -v e="llsc_$label" '$2 == e { print $3 }' $t/uprobe_profile)
> 	echo "exit status $status, $hits hits"
> 	echo "-:llsc_$label" >> $t/uprobe_events
> }
> 
> echo "without a probe:"
> ./llsc try 1000
> ./llsc loop 3
> probed try_inc_out ./llsc try 1000
> probed inc_out ./llsc loop 3
> probed try_inc_in ./llsc try 1000
> probed inc_in ./llsc loop 3
> $ sudo ./repro.sh
> without a probe:
> 0 of 1000 store-exclusives failed
> counter: 3
> with a probe on try_inc_out, at file offset 0x86c:
> 0 of 1000 store-exclusives failed
> exit status 0, 1000 hits
> with a probe on inc_out, at file offset 0x880:
> counter: 3
> exit status 0, 3 hits
> with a probe on try_inc_in, at file offset 0x864:
> 1000 of 1000 store-exclusives failed
> exit status 0, 1000 hits
> with a probe on inc_in, at file offset 0x878:
> Terminated
> exit status 143, 7447176 hits
> 
> With the probe on its ADD, inc() hit it about 1.5 million times a
> second without completing, until timeout killed it. The kernel logs
> nothing.
> 
> The output above is from mainline v7.4-rc7, arm64 defconfig plus FTRACE
> and UPROBE_EVENTS, not tainted, in QEMU 11.1.3 (-accel hvf -cpu host)
> on an Apple M3 Pro, which has LSE:
> 
>     $ cat /proc/version
>     Linux version 7.4.0-rc7 (root@619d2a380482) (gcc (Debian 14.2.0-19) 14.2.0, GNU ld (GNU Binutils for Debian) 2.44) #1 SMP PREEMPT_DYNAMIC Mon Dec 14 17:57:21 UTC 2026
>     $ uname -mi
>     aarch64 unknown
> 
> It also reproduces on the same machine, in Docker Desktop's VM
> (7.0.14-linuxkit).
> 
> Thanks
> 

