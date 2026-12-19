Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.205.69.213
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797641005;
	b=NBAovW42EQ3mRvfQIPvE5z6kdIsnUzx5GxrVgrtwz+4m5ch4SmGn/B+rvVOngSPVZpA6
	 6UF4MK5Vue2YwMBbB/a54Z8bN402b+WMaFXgJ4qQQ39vPID2DoqrZjnnF3dW4Ki3WSAGg
	 Y3dco9hAHiGik1DrBh9uRogqWgRusAvIRKnYHuJrRTG1wiKp3Sjx0S0v0+SPFTxy9I5ok
	 cTfFjXFe4oYJo9s+Pb//yRB8HFoe/1dZWOhzG5VDeMrpp7XhNWtginJ72dGMkR32Dvdkz
	 wUxHX2l/MHdSr+zt3DGB3Rh6wY90Oi2y/Hy9zztTZE8iSf7ZudEI7aBc/ZeMFcytYdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797641005;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Message-ID:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Feedback-ID;
	bh=XRaMq6sbUlmDowpqH5pBEIMoa0OTyPNK7UfvvmxOxpA=;
	b=sA9OtKCKjA8MqtcFvITmBZ6sJsU/85njb+XVmYn/G7DSd7CE9oy7Ahz4uGbFsMSUgBz1
	 DYv2+iGq66eO9Uwe4kw0J4n9JBH5IRQ7nhEKOIJLjoC8/XUAoSkPONNqQ8LwTTvovaomd
	 8iD7khwN7eAq91j3NezJDGiuerH8Jt8mAfcLOHrctg7JUO6kjJvLNnKv+Ur0b0XbzeNUb
	 5IixvGwLn0g4BKLgcGFjnuWMFhyLjWPv1NmU0JDgUigZeow7uciYyUaE+KwqrPtfn2pNe
	 qaqxVFGg2PRMesoI5JD3MlMpHcb2PaqgbX/ckjuLqVeZKbaee8abTH4TRunARyPBKWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tutanota.com;
	spf=pass smtp.mailfrom=tutanota.com;
	dkim=pass header.d=tutanota.com header.i=@tutanota.com header.a=rsa-sha256 header.s=s1 header.b="MJfxAA/t";
	arc=none smtp.remote-ip=185.205.69.213
Received: from mail.w13.tutanota.de (mail.w13.tutanota.de [185.205.69.213])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0054C606A32D
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 00:43:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0054C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=tutanota.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tutanota.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tutanota.com header.i=@tutanota.com header.a=rsa-sha256 header.s=s1 header.b=MJfxAA/t
Received: from tutadb.w10.tutanota.de (w10.api.tuta.com [IPv6:fd:ac::d:10])
	by mail.w13.tutanota.de (Postfix) with ESMTP id 3F16E1BC563F9
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 01:43:23 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; t=1797641003;
	s=s1; d=tutanota.com;
	h=From:From:To:To:Subject:Subject:Content-Description:Content-ID:Content-Type:Content-Type:Content-Transfer-Encoding:Content-Transfer-Encoding:Cc:Date:Date:In-Reply-To:MIME-Version:MIME-Version:Message-ID:Message-ID:Reply-To:References:Sender:Feedback-ID;
	bh=XRaMq6sbUlmDowpqH5pBEIMoa0OTyPNK7UfvvmxOxpA=;
	b=MJfxAA/tBoyc43wt1YC0uJtuoeLe/DKU/tC7Zd4NTu9nyqXRxPTS7JSSwywy0k4m
	t5t4WVPmlRDzoxJ2SPHpI08YeGTo/loOYfQedVQedyWZrbXzFvaVgO7/7agbLDsCd9j
	6BAoEdN6SrtkNi8I+dTE0iuhlhvOq+NoVcc/Tcy9i1VTSW6CCKr8yzj/WXbXFQEmdOx
	HobNWJhBjp0mZA+tJEpCLNt0dDWeG+V1r2+KvYd/Fw7/ocyvPOsa5udHrMjhysr8b/h
	7XB2LoQyZF2qKBxl6H4RVPWtnEQdh2G1uqIEsi36nuGs82F+Jrzuh5L/LYm1WtSf4lN
	g2qgItajjg==
Date: Sat, 19 Dec 2026 01:43:23 +0100 (CET)
From: hack8263@tutanota.com
To: Linux Kernel <linux-kernel@vger.kernel.org>
Message-ID: <P9Ak931--F-9@tutanota.com>
Subject: Key-in-Address: Zero-Hardware Memory Isolation Via VA High Bits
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
Content-Transfer-Encoding: quoted-printable
Feedback-ID: 010fbdd81a6c267895a05d8b6175c435d51693cd034dd28171ee77a156854879e63ff8dcf508d85c33b5d7bef6ced22750556620b59ed41f41edadcabb8760cefb:01a2c3060504e2d04ceaabc4ce3e7d5972983b86b82ff72cd3e6af45ae1f656d56c711a2f3c57347b94657abc28d28204e:tutamail


# Key-in-Address: Zero-Hardware Memory Isolation Via VA High Bits

## The Problem

Memory safety bugs =E2=80=94 out-of-bounds reads/writes, use-after-free, ty=
pe confusion =E2=80=94 account for roughly **70% of
all CVEs** across Linux, Windows, macOS, and every major browser engine. Th=
e root cause is the same every time:

> A pointer carries an address, but not an entitlement. Anyone who can form=
 the address can touch the memory.

Software mitigations (canaries, ASLR, sandboxes, safe languages) each patch=
 a slice of the problem, but none
change the fundamental fact that **the MMU only checks "is this page mapped=
 and permitted?" =E2=80=94 not "is this the
right object?"**

## The Idea

Encode a per-allocation **key** into the **high bits of the virtual address=
**. The MMU doesn't need to know it's a
key. To the MMU, it's just part of the page number.

```
Virtual Address (48 bits, 4 KB pages)

Before:=C2=A0 =E2=94=8C=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80 36-bit page numbe=
r =E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=
=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=AC=E2=94=80=E2=94=80 12-bit offs=
et =E2=94=80=E2=94=80=E2=94=90
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 =E2=94=82=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0 =E2=94=82=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 =E2=94=82
After:=C2=A0=C2=A0 =E2=94=8C=E2=94=80=E2=94=80 8-bit key =E2=94=80=E2=94=80=
=E2=94=AC=E2=94=80=E2=94=80=E2=94=80=E2=94=80 28-bit page number =E2=94=80=
=E2=94=80=E2=94=80=E2=94=80=E2=94=AC=E2=94=80=E2=94=80 12-bit offset =E2=94=
=80=E2=94=80=E2=94=90
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 =E2=94=82=C2=A0=C2=A0 (0x3=
7)=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 =E2=94=82=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0 (0x001A)=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0 =E2=94=82=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 (0x000)=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0 =E2=94=82
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 =E2=94=94=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=
=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=B4=E2=94=80=E2=94=80=E2=
=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=
=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=
=94=80=E2=94=B4=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80
=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=
=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=98
```

The key is simply **baked into the page number**. Each allocation gets a un=
ique key from a small pool (8 bits =E2=86=92
256 active keys, or 4 bits =E2=86=92 16, per-process).

## How It Works

The OS allocator does two extra things. Nothing else changes.

**Allocation:**
```c
void *alloc_page(void) {
=C2=A0=C2=A0=C2=A0 phys_t pa=C2=A0 =3D grab_free_phys_page();
=C2=A0=C2=A0=C2=A0 u8=C2=A0=C2=A0=C2=A0=C2=A0 key =3D pick_key();=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 // e.g. =
0x37
=C2=A0=C2=A0=C2=A0 u64=C2=A0=C2=A0=C2=A0 va=C2=A0 =3D ((u64)key << 44)
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0 | (next_page_id() << 12);
=C2=A0=C2=A0=C2=A0 set_PTE(va, pa, RWX);=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 // one PTE, as=
 usual
=C2=A0=C2=A0=C2=A0 return (void *)va;
}
```

**Free:**
```c
void free_page(void *ptr) {
=C2=A0=C2=A0=C2=A0 u64 va =3D (u64)ptr & PAGE_MASK;
=C2=A0=C2=A0=C2=A0 clear_PTE(va);
}
```

That's it. The key never appears as a separate field. It's part of the addr=
ess.

## Why It Costs Zero Hardware

The MMU's job hasn't changed. It still:

1. Extracts the page number from the VA (now includes the key bits)
2. Walks the page table
3. Finds the PTE =E2=86=92 returns PA =E2=86=92 done
4. Doesn't find the PTE =E2=86=92 **page fault**

It never sees a "key field." It sees a page number. A wrong key is a **diff=
erent page number**, which simply **has
no PTE**. The fault is the same page fault the MMU has always raised.

| Component | Change |
|-----------|--------|
| CPU core | None |
| MMU / page walker | None |
| TLB | None (different key =3D different entry, as usual) |
| L1/L2/L3 cache | None (they tag on PA; the key is in VA and vanishes afte=
r translation) |
| Memory controller | None |
| Instruction set | No new opcodes |
| OS allocator | A few lines |

**Works on any CPU with a MMU.** x86, Arm, RISC-V, MIPS. No new silicon.

## What It Protects Against

```
// Buffer A is allocated with key 0x37 at page 0x001A
void *a =3D alloc();=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 // VA =3D 0x37_000=
0_0001_A000

// Overflow into the next allocation (key 0x5A)
a[1024] =3D 0xDEAD;
// =E2=86=92 VA page number =3D 0x37_0000_0001_A001=C2=A0 (still key 0x37)
// =E2=86=92 PTE for 0x37_..._A001 exists, but it's a different mapping
//=C2=A0=C2=A0 (or doesn't exist) =E2=86=92 page fault. Attack dead.

// Use-after-free
void *p =3D alloc();=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 // key 0x37
free(p);=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 // PTE cleared
*p =3D 0x41;=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0 // VA still has key 0x37, but no PTE =E2=86=92 page fault
```

The stale pointer **still contains the old key bits**. The PTE is gone. The=
 MMU faults. No canary to overflow, no
ASLR to bypass, no sandbox to escape. The chain breaks at the page table lo=
okup.

## What It Does NOT Replace

It operates at **page / allocation granularity**. It does not protect again=
st object-boundary overflows **within
the same page**:

```
Same 4 KB page, same PTE:
=C2=A0 0x...A000=C2=A0 buffer A (16 B)=C2=A0=C2=A0 =E2=86=90 you overflow h=
ere
=C2=A0 0x...A010=C2=A0 buffer B (16 B)=C2=A0=C2=A0 =E2=86=90 VA is contiguo=
us, same PTE, same key
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 =E2=86=92 no fault, still exploi=
table
```

That gap is exactly what **Arm MTE** (4-bit tag per 16 B, hardware tag comp=
arison in the memory controller) and
**Intel MPK/PKEYS** (per-PTE key in a register) are designed to close. The =
key-in-address scheme and MTE are
**complementary layers**:

| Layer | Catches | Hardware cost |
|-------|---------|---------------|
| Key-in-VA (this scheme) | Cross-allocation OOB, UAF | **Zero** |
| Arm MTE / in-page tags | Same-page object boundary | Memory controller ch=
ange |
| PKEYS / MPK | Per-process page-level | CPU register + PTE bits |
| Safe language (Rust, Swift) | Prevents the bug at compile time | None (co=
mpiler) |
| Sandbox (seccomp, V8) | Limits blast radius post-exploit | OS |

## Why This Hasn't Been Proposed (As Far As I Can Tell)

The pieces are all standard:

- High bits of VA are the page number (universal)
- Page table lookup is the MMU's core operation (universal)
- No PTE =E2=86=92 page fault (universal)
- Per-mapping VA ranges are basic OS practice (every OS)

But the **specific combination** =E2=80=94 "put a per-allocation key in the=
 high VA bits so the existing page-table walk
validates it for free" =E2=80=94 doesn't appear as a named scheme in the li=
terature I can find. It's likely been
discussed as an implementation detail inside microkernel capability systems=
 (seL4, Fiasco.OC) and capability-based
OS research (EROS), where each mapping is a capability token. But those sys=
tems carry a full 128=E2=80=93256-bit token
validated in software by the kernel. This scheme collapses the token into a=
 few address bits and lets **hardware
that already exists** do the validation.

The probable reason it hasn't been written up: **it's too simple to be a pa=
per.** It reads like "do `key << 44` in
your allocator." Reviewers would ask "isn't that just `mmap` with a differe=
nt base address?" And technically, it
kind of is. But the reframing matters: the key is **per-allocation, opaque =
to the attacker, and its absence is a
fault**, not just a different address. That semantic shift is the security =
property.

## The One Trade-Off

You spend address space. 8 key bits on a 48-bit VA, 4 KB pages:

```
Before:=C2=A0 2^36 pages =C3=97 4 KB =3D 256 TB
After:=C2=A0=C2=A0 2^28 pages =C3=97 4 KB =3D=C2=A0=C2=A0 1 TB
```

1 TB is fine for most workloads. If not, 4 key bits (16 active keys per pro=
cess) still gives 16 TB. Or make keys
per-process so the pool can be tiny.

## In One Sentence

**The pointer should carry its own permission. Putting a per-allocation key=
 in the high bits of the virtual
address lets the MMU's existing page-table walk enforce it, with no new har=
dware, no new instructions, and no new
exceptions =E2=80=94 just a page fault where there used to be a silent over=
write.**


***************************************************************************=
******************************************
***************************************************************************=
******************************************



# Full-Page Isolation: Expanding a Vulnerable Allocation to Page Granularit=
y

## The Problem

A memory safety bug has been identified in a specific data structure. The b=
ug is an out-of-bounds write: the code
writes past the end of a small allocation into adjacent memory. The root ca=
use is understood, but the fix is
either:

- invasive (requires restructuring the data layout),
- risky (changes invariants that other components depend on),
- or simply not yet ready for production.

You need the vulnerability **neutralised now**, without rewriting the code =
that causes it.

## The Method

Change one allocator parameter. Allocate the vulnerable structure on a **de=
dicated page** instead of sharing a
page with neighbouring objects.

```c
// Before =E2=80=94 64-byte struct packed into a page with 20 other objects
struct foo *f =3D alloc(sizeof(struct foo));=C2=A0=C2=A0 // 64 B, shares pa=
ge

// After =E2=80=94 64-byte struct owns the entire 4 KB page
struct foo *f =3D alloc(sizeof(struct foo), ALLOC_PAGE_ISOLATED);=C2=A0 // =
4 KB, alone
```

The code that contains the bug is **unchanged**. It still writes 64 bytes (=
or 200, or 4 KB =E2=80=94 whatever the
overflow is). The only difference is **what lives next to it**. Before, the=
re were 20 live structures. Now there
are **none**. The overflow lands in 4 KB of uninitialised, unmapped-elsewhe=
re slack. Nothing to corrupt. No
pointers to overwrite. No vtables to hijack.

**The bug is still there. It simply has no target.**

## Why This Works

The threat model for a buffer overflow is:

> Write past the end of allocation A into allocation B, corrupt B's state, =
and redirect control flow.

Full-page isolation removes **B from the equation**:

```
Before:=C2=A0 =E2=94=8C=E2=94=80=E2=94=80=E2=94=80 page =E2=94=80=E2=94=80=
=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=
=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=
=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=
=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=90
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 =E2=94=82 [A: 64B] [B: 32B=
] [C: 48B] [D: 16B] ... [Z: 24B]=C2=A0 =E2=94=82
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 =E2=94=94=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=
=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=
=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=
=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=
=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80
=E2=94=80=E2=94=98
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 A overflows =E2=86=92 hits=
 B =E2=86=92 B's vtable / function pointer =E2=86=92 RCE

After:=C2=A0=C2=A0 =E2=94=8C=E2=94=80=E2=94=80=E2=94=80 page =E2=94=80=E2=
=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=
=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=
=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=
=E2=94=90
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 =E2=94=82 [A: 64B] [ .....=
................ 4032 B slack ... ]=E2=94=82
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 =E2=94=94=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=
=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=
=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=
=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=
=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80
=E2=94=80=E2=94=98
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 A overflows =E2=86=92 hits=
 slack =E2=86=92 nothing to corrupt =E2=86=92 no RCE
```

The overflow still happens. The memory is still written. But the written by=
tes land in a region that **no other
code references**. The exploit chain has a link that is simply absent.

## Cost

| | |
|--|--|
| Extra memory | Up to one page (4 KB) per isolated allocation |
| Performance | Identical. Same cache line. Same TLB entry. One PTE instead=
 of sharing a PTE with 20 other objects
(arguably better TLB behaviour) |
| Code changes | One flag at the call site, or a policy table in the alloca=
tor |
| ABI / API changes | None |
| Reboot / redeploy | Not required (see dynamic mode below) |

For a kernel struct that is 128 bytes, the cost is 3.97 KB. For the price o=
f a single 0-day, that is negligible.

## Pairing with Key-in-Address

Full-page isolation handles the **in-page** overflow. The key-in-address sc=
heme (per-allocation key in the high VA
bits, validated by the existing MMU page-table walk) handles the **cross-pa=
ge** overflow. Together:

```
Page 0x001A=C2=A0=C2=A0 =E2=94=8C=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=
=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=
=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=90
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0 =E2=94=82=C2=A0 [vulnerable struct: 128 B]=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0 =E2=94=82
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0 =E2=94=82=C2=A0 [4032 B slack =E2=80=94 no live data]=C2=A0=C2=A0=
=C2=A0=C2=A0 =E2=94=82=C2=A0 PTE key =3D 0x37
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0 =E2=94=94=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=
=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=
=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=
=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=98

Page 0x001B=C2=A0=C2=A0 =E2=94=8C=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=
=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=
=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=90
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0 =E2=94=82=C2=A0 [another client's data]=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 =E2=94=82=C2=A0 PTE key =3D 0x5A
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0 =E2=94=94=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=
=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=
=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=
=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=98
```

| Overflow direction | What stops it |
|---|---|
| Within the same page (into the 4 KB slack) | **Full-page isolation** =E2=
=80=94 no live objects in the slack |
| Past the page boundary (into page 0x001B) | **Key-in-address** =E2=80=94 =
PTE key 0x37 =E2=89=A0 0x5A =E2=86=92 page fault |
| Backward into the previous page | **Key-in-address** =E2=80=94 same key m=
ismatch =E2=86=92 page fault |

Two layers, two mechanisms, one allocator change per layer. Neither require=
s new hardware.

## Use-After-Free Is Closed Automatically

This is not a separate mechanism. It falls out of the key-in-address design=
:

```
T0=C2=A0 alloc()=C2=A0 =E2=86=92=C2=A0 key =3D 0x37,=C2=A0 page_id =3D 0x00=
1A
=C2=A0=C2=A0=C2=A0=C2=A0 PTE[0x37_001A] =E2=86=92 PA_5, RWX
=C2=A0=C2=A0=C2=A0=C2=A0 pointer p =3D 0x37_0000_0001_A000

T1=C2=A0 free(p)
=C2=A0=C2=A0=C2=A0=C2=A0 PTE[0x37_001A] =3D cleared
=C2=A0=C2=A0=C2=A0=C2=A0 key 0x37 =E2=86=92 returned to key pool
=C2=A0=C2=A0=C2=A0=C2=A0 PA_5=C2=A0=C2=A0=C2=A0=C2=A0 =E2=86=92 returned to=
 free list

T2=C2=A0 alloc()=C2=A0 (unrelated allocation)
=C2=A0=C2=A0=C2=A0=C2=A0 gets PA_5 (same physical frame)
=C2=A0=C2=A0=C2=A0=C2=A0 key =3D 0x5A,=C2=A0 page_id =3D 0x0042
=C2=A0=C2=A0=C2=A0=C2=A0 PTE[0x5A_0042] =E2=86=92 PA_5, RWX

T3=C2=A0 stale pointer p is dereferenced (UAF)
=C2=A0=C2=A0=C2=A0=C2=A0 MMU looks up PTE[0x37_001A]
=C2=A0=C2=A0=C2=A0=C2=A0 =E2=86=92 no entry =E2=86=92 page fault
```

The key and page ID are **frozen in the pointer's bit pattern**. After free=
, that specific PTE entry is gone. The
pointer cannot "re-acquire" a valid mapping because it would need to change=
 its own bits, which are in a CPU
register, not in memory.

No poison fill. No guard page. No `KASAN`. Free is a one-instruction PTE cl=
ear. The UAF becomes a permanent,
non-recoverable page fault.

## Dynamic Deployment

This does not require a reboot, a recompile, or a patch to the vulnerable c=
ode path.

**Static mode** (at boot / image build time):
A policy table lists size classes or specific allocation sites that should =
be page-isolated. The allocator
consults the table.

```
// allocator policy (config file, kernel parameter, or build flag)
isolate:
=C2=A0 - size_class: 64
=C2=A0=C2=A0=C2=A0 caller:=C2=A0=C2=A0=C2=A0=C2=A0 "kernel/sock.c:alloc_soc=
k_buf"
=C2=A0 - size_class: 128
=C2=A0=C2=A0=C2=A0 caller:=C2=A0=C2=A0=C2=A0=C2=A0 "net/ipv4/udp.c:udp_recv=
"
```

**Dynamic mode** (runtime, after a vulnerability is disclosed):
The security team ships a policy update. The allocator re-maps affected obj=
ects to dedicated pages on their next
allocation cycle. Already-allocated objects are migrated on the next free/r=
ealloc. No binary patch. No reboot.

```
# runtime policy update (e.g. via sysctl, /proc, or secure channel)
echo "isolate 64B kernel/sock.c:alloc_sock_buf" > /sys/memory/safety/policy
```

This turns "patch the bug" into "isolate the allocation," which is an **ope=
rational action**, not an engineering
action. The turnaround time drops from weeks (code fix, review, regression =
testing, deploy) to minutes (policy
update, allocator picks it up).

## What This Is Not

It is not a substitute for fixing the root cause. The overflow is still hap=
pening. Bytes are still being written
where they should not be. If the slack region is later repurposed, or if an=
 attacker can influence the allocation
order to place a victim struct in that slack, the vulnerability reactivates=
.

It is a **containment measure**. It buys time for the real fix. It eliminat=
es the immediate exploitability. It is
the security equivalent of moving the explosives out of the room instead of=
 defusing the bomb.

## In One Sentence

**You do not have to fix the overflow to survive it. You only have to make =
sure there is nothing next door to
overflow into.**



--=20
 =E5=B7=B2=E9=80=8F=E9=81=8ETuta Mail=E5=8A=A0=E5=BC=B7=E5=AE=89=E5=85=A8=
=EF=BC=9A=20
 https://tuta.com/free-email

