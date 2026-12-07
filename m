Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659040;
	b=q9ukfPd2AOnjASIMGeUxeCLKSowrWOBwl78q6CsuSBZUxJkDJ7RJpz0x3uf+PQolwtbI
	 jjVOPsjh0PA00EEG/PfOV4EtI0bIZ+HUU6LQTw69ZcjY+dgw66EPsJf3CQ73Xlamk0QL9
	 5qf/4rbXDIGwnz/WQpzXFp6D5Il97LM8P4cbqmDoapQxaehpANEQxrpnE5Vcg/0L0llVJ
	 RO32ulnLDbJJ8raEfZL80T+F8+biedUa/ACH9/VX96JBfX0N0r3+wE40Mog85KzyxW6OV
	 poV0Jjq+CK/rd80V91N1KeDo89P32k8ddrLQ32lZ5MkTWDOQ4eyNUlpwpy/zy+vY0CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659040;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Message-ID:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Priority:
	 Importance:X-Mailer:X-Originating-Client:X-MBO-RS-META:X-MBO-RS-ID;
	bh=BsTD96YZY8eQSlWn/ZOMCtjKtFQWT39Ha9DXlkZ4TPw=;
	b=EUE897rQ3PkCjFW7qllD/Cm1jClx7fO84pzS8AroGrvw87fXkC1e+i5mB3Jn5YFHCvHZ
	 Whglr+eCMmkMqBFu5SYmYLAZHwQ+Yl9NRLUmZBqOM2EjfmlVx8gkk4jKENceN0IgF5p1f
	 qrdExHpvGoE481OI4g1wKEjPKu2p74oUV6tzbmvtNk5ZW4yltqbdiDd1LiWQpErPEyhMr
	 H9iOCJONd96Jlj/cdkdY4ZnXhJzTkTYYL5mZdi3/5Yc5E/X0BncsL7d2k4uRSuWIeNUzA
	 MuYH61YGsCQ39Cia5MiuQUkSoG9SFv9pPaX+PbNWvBOAxMLDUEYquiKMNkgJAyv1QMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=ZzKd+hph;
	arc=none smtp.remote-ip=80.241.56.152
Received: from mout-p-102.mailbox.org (mout-p-102.mailbox.org [80.241.56.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A503C606A31D;
	Mon,  7 Dec 2026 15:57:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A503C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=ZzKd+hph
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-102.mailbox.org (Postfix) with ESMTPS id 4jjmvH4294zKnBR;
	Mon, 07 Dec 2026 16:57:15 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1796659035;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=BsTD96YZY8eQSlWn/ZOMCtjKtFQWT39Ha9DXlkZ4TPw=;
	b=ZzKd+hph2s6dn4lq2AByUg08EsfU+UqaRDgKPkuMiwhpVZky3sOHZrluoXT/UuDrYybVq8
	9ndoLxX6H19aRCpy8x1vcBqRvi+JzgLPu0RI7JwW+TRRCfsidnotRIs/ng8XMcrSiLkVnm
	qKiODuMVG0WewYPIk9eem10VsGKE/iozJr4Qkugj/dZEIp5jildEbdl4ukW6Z03arXy3/c
	rQXuZ9pZf8tjOh9iHJ/Zd8eQazJNns9r8fpf8hllFJqy6ViVfgYNa8hLor+v6qBm/vRhnh
	Clt7FRSAE+ZGsGHGiKsNdUbILX0S6onq6rsB1lIJOK4HgcRA/3nJq+ztMFb/6w==
Date: Mon, 7 Dec 2026 07:57:14 -0800 (PST)
From: vdso@mailbox.org
To: "linux-doc@vger.kernel.org" <linux-doc@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Message-ID: <1822306419.236191.1796659034996@app.mailbox.org>
Subject: Experiment: Build a C compiler to learn what the kernel needs of
 one
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Priority: 3
Importance: Normal
X-Mailer: Open-Xchange Mailer v8.54.538
X-Originating-Client: open-xchange-appsuite
X-MBO-RS-META: iuwdwyqmwtrye95fs6yz1es5454o9zef
X-MBO-RS-ID: 6d69cb85f22c85b8263

Hi all,

Since February, I ran an experiment of building a "from-scratch"
C17 cross-compiler (dubbed badc, with its own preprocessor, assembler
and linker).

Now it can run Linux kernel and modules (7.2 and 7.3 at least) on my
Dell XPS-8930 and macMini M2. Also it passes the Phoronix Test Suite
and self-tests.

Along the way, while making badc compile, assemble, link, and boot
unmodified upstream Linux on x86-64 and arm64, I learned quite a bit of
what the kernel expects from a toolchain. The kernel documentation does say
that in general terms, and I thought folks over here might be interested to
read more. It's hard to say for me if any of these details deserve to be
added to the kernel documentation due to some compiler-building parlance or
arch specifics that would creep in and change all the time, and perhaps
that's not the right place.

One related point - or previous art if you will - would be Claude's C
Compiler (CCC). Its frontend worked well and parsed the GNU extensions the
kernel requires. I bet Claude saw many expositions of C frontends, and that
is not the hard part by any measure. The backend, however, was
underwhelming: CCC's -O2 was reportedly slower than gcc's -O0, and it still
leaned on gcc for the 16-bit real-mode code and on GNU binutils to assemble
and link the kernel. Also it booted only into BusyBox under QEMU from what
I've gathered, i.e. not much stressing thekernel. No wonder here, too, I think -
compiler backends are on a different level of hard when they have to
optimize. The Linux kernel (as any kernel should) requires that, e.g.
making sure spills don't blow past the stack limits, or that frame layouts
in certain places match what the machine expects. The compiler backend is
where theory meets the real machine :)

Anyway, what exactly does the toolchain have to do in the backend when
building the kernel? Could step through/trace gcc or clang, right. Yet in
this new age of "wishing" software into existence there is another way,
which I took to understand for myself the terrors and wonders of the new
world.

The compiler design and milestones were planned by me (I have professional
experience in the field). The CI harness, pre-push gate, and early bring-up
debugging (and some time after, too) were me as well. The bulk of the
compiler implementation and tests were written by coding agents under my
direction. Instead of tuning prompts for single-issue scores, most of the
engineering work went into constructing progressively stronger external
oracles and enforcing worktree governance around the agents. Kernel work
started in July. An all-badc 64-bit C build booted a week later,
a badc-linked image booted in 20 days, and installable Ubuntu/Fedora packages
booted in 6 weeks on real hardware which I had lying around and mostly
collecting dust.

Where it stands on Linux 7.2.9 (unmodified tree)
================================================

On defconfig:
  - x86-64: 2,942 C units, 74 .S units, 11 links by badc (0 fallback,
    0 gas, 0 GNU ld, 0 undefined refs, 0 objtool warnings, 0 badc
    diagnostics); 4/4 boots pass across drawn KASLR offsets under
    badc-built QEMU 11.1.2.
  - arm64:  4,283 C units, 71 .S units, 9 links by badc (0 fallback,
    0 gas, 0 GNU ld, 0 undefined refs); 4/4 boots pass across pinned and
    drawn KASLR seeds.
  - Perf guard: an extra boot unpacks a 250 MB checksummed zstd initramfs
    (2.61 s x86-64, 2.33 s arm64 on local KVM boxes) to catch silent
    codegen regressions like an inliner bug that made the emitted code
    slower and broke systemd once (timeout).

Distro configs:
  - Ubuntu 26.04 (deb) and Fedora 44 (rpm) on both arches
    (102,173 C units, 59,393 links across the four configs) install into
    stock cloud images and boot to systemd multi-user untainted. They
    have also booted on physical hardware.

Correctness:
  - DWARF/ABI parity: a 1-in-8 strided replay against gcc 13.3 across
    904 defconfig units compared 5,466 of 5,517 gcc-emitted structs and
    unions (99.1%) with 0 layout differences and 0 member-type diffs.
  - In-kernel checks: crypto known-answer tests, kunit, and
    lib/test_fortify built and run on the badc-built kernel.

What the kernel actually needed
===============================

Not much of the _hard work_ came from the C language and its extensions
required by the kernel. Across 71 defects cataloged from kernel bring-up,
only 16 (22.5%) failed at compile time. The remaining ones compiled fine
and surfaced only later:

  - Compile:               16 (22.5%)  syntax, attributes, diagnostics, SSA
  - Link / objtool / etc.: 20 (28.2%)  undefined refs, linker scripts, ORC
  - VM boot:               21 (29.6%)  oops, panic, hang, wrong ABI/layout
  - Userspace / HW / test: 14 (19.7%)  systemd, ext4, crypto KAT, double
                                       faults on real hardware

Almost all of the real pain:

1. Linking depends on gcc -O2 optimization.
   Build-time assertions (__compiletime_assert_*, __scoped_seqlock_bug)
   and IS_ENABLED() branches turn dead-code elimination into part of the
   language contract. Reaching 0 undefined references needed a concrete
   set of mid-end (optimization) passes working together:

     * inlining (honoring always_inline, bounded by -fconserve-stack)
     * deferred __builtin_constant_p (evaluated after inlining)
     * SCCP and post-inline dead-branch / unreachable-block elimination
     * dominator-tree range analysis carrying bounds across reloads
     * post-inline interprocedural constant and parameter-range
       propagation
     * SROA (scalar promotion of address-taken aggregates), store-to-load
       forwarding, and load promotion past a later address escape
     * literal string comparison folding and inline constant-size
       memcpy/memset/memmove

   A concrete example from 7.2.8 mm/swap_state.c (with THP off) would be
   eliminating the call to vma_thp_gfp_mask() inside a non-inlined static
   helper. In essence, it required four passes in sequence (inline stubs ->
   post-inline branch fold -> post-inline IPA constant propagation ->
   callee branch fold). What's more fun, over-aggressive folding breaks
   builds as well: folding an out-of-range shift flipped
   __builtin_constant_p inside FIELD_PREP and kept a BUILD_BUG assertion
   alive.

2. A few header extensions gate a lot of the tree.
   As an example from x86-64, __seg_gs per-CPU lvalues stopped 1,624 of
   1,933 units on the first sweep. And qspinlock.h inline-asm constraints
   stopped 1,831/1,933; aligned > 16 stopped 1,257/1,345 arm64 units;
   __label__ stopped 536. Past those choke points, the GNU C surface was
   modest.

3. Downstream consumers expect undocumented binutils/gcc conventions.
   Valid ELF is not enough. objtool required zero data in .text,
   STT_SECTION relocations for local labels (otherwise sorttable fails
   with no ORC tables), never moving the return address in prologues,
   saving callee-saved regs in prologues rather than around inline asm,
   retpolines on indirect branches, and endbr64 on address-taken entries.
   In retpoline.S, vmlinux.lds asserts exact ITS thunk sizes, forcing
   gas-identical branch relaxation.

4. Machine limits turn into correctness invariants.
   Below are some more bugs the project ran into, in the spirit of telling
   war stories:

     * 16 KiB kernel stacks required lots of efforts. Lowering was inflating
       the stack frames, and making the kernel fault and double-fault under
       significant load.
       Graph-coloring register allocation on SSA, stack-slot lifetime
       coalescing across inlined locals, -Wframe-larger-than=,
       -fconserve-stack, and direct register binding for inline asm
       closed that class.
     * Inliner slowdown breaking boot: an arm64 inliner cost bug made the
       emitted kernel 1.5 to 4.4x slower, pushing boot past systemd's unit
       timeouts (which is what motivated the 250 MB zstd unpack check).
     * Section placement: placing string literals in .data instead of
       .rodata passed minimal boots, then corrupted the heap under systemd
       via kfree_const().
     * DWARF and BTF: under CONFIG_DEBUG_INFO_BTF, pahole aborted when
       parameter DIEs were emitted out of declaration order and broke
       sched_ext/io_uring struct_ops when cast-only BTF_TYPE_EMIT() types
       lacked DIEs.
     * FORTIFY_SOURCE: getting __builtin_object_size subobject narrowing
       wrong escaped every VM boot and tainted ath10k on physical hardware.
     * Late hardware, SMP, and crypto surprises: missing 0x66 under .code16
       in verify_cpu.S left 3 of 4 CPUs offline; wrong crc32 REX.W broke
       ext4 superblocks; wrong NEON lowering failed only the AEGIS-128 KAT;
       and arm64 KASLR exposed bugs triggering on roughly 2 boots out of 3.

Caveats / Disclaimer
====================

This isn't compiler research work, just engineering. The compiler uses
well-known algorithms and gets pretty good mileage out of them. Capability-wise,
it's well beyond the hobby compiler space and it is rigorously tested. Yet from
the practical side of things, a curious dude and the relentless Claude
throwing together more than half a million lines of code shouldn't be your
production compiler suppliers.

Current limitations:
  - Requires a thin CC/LD shim: badc advertises __GNUC__ 4.3.0 (below
    scripts/cc-version.sh's 8.1 floor), and host gcc still builds host
    tools and answers Kconfig probes.
  - 28 x86-64 -m16/-m32 C units (boot setup, real-mode wakeup, compat
    vDSO) remain with gcc (badc has no 16-bit and 32-bit C code generator
    but can assemble 16-bit and 32-bit assembly).
  - Builds pass KCFLAGS=-Wno-error.
  - No KASAN, KCSAN, -fzero-call-used-regs=, or -fmacro-prefix-map= yet
    (quite a bit of UBSan is implemented).
  - v3 microarch on x86_64 and ARM64 v8.4

Thanks
======

I put "from-scratch" above in quotes as one can really slice and dice the
definition of that. The project has given me the feeling of standing on the
shoulders of giants who themselves stand on the shoulders of giants, and
the vast distance between calculating a planet's orbit with RK4 on paper by
hand vs running an app on a smartphone and spinning the whole solar system
whichever way you want with a touch. It is both empowering and humbling -
thank you, Everyone.

Links
=====

  Compiler repo:  https://github.com/kromych/badc
  Project site:   https://badc.dev
  Perf tracking:  https://badc.dev/performance
  Playground:     https://badc.dev/playground
  Data on the Phoronix Test Suite:
                  https://github.com/kromych/badc/issues/1376

--
Cheers,
Roman Kisel <vdso@mailbox.org>
