Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796194418;
	b=kR2563+qnHKrDHRZRUifbHc1Ktxn/148xa5GCSZ1nKf2SY5XAZkcoRjroKZOYE0l13ng
	 Tx9CDE3BO+ffdxOrYgZ541hB0fxQaOvY1uw3fvf3XHHu2t5B6Y3KBa708QR+sDeo5qkmb
	 o9ld9TVNpht4Rn7Mg8yr2lXEOnc8SsGifpEz1VHJvO/d8ivnQRLNCKbK2yBvzXnEi1GXe
	 eYMc9D+YJEJ3fEjTA3A+YxhzaFOOv19m7JoCVuZruxtqU8oENFTNmWmSmjTEqUru2gKk2
	 XBT3u8/GVw0p3VrLTGissHBjhWWYLAEs9AreJ4twshNkAQKk9F6qj4QF6kl+g/Yxjxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796194418;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=AGomIIjks6oy6TNR+N25k/j4yycfQfUGTnKc1Aj5grk=;
	b=oTU7GyqKpOtG0HImhW3yTnA25Y7j3oUcOrVaffAxtjRFSN1pHUB7l5kh9/spUJ5YCmaE
	 kK0TZCP+5Pc/+wDAJjM8ybnBMEadq2GNb7zm4yECAHPZmFotvxJtedJQ1PsU5UcJsNhA9
	 gbNmX6y2jrxbhk9wndSMRJGp8BFg/fYtRKfqVL4xWrbgzbs/WVLTLgiJzMCo8qZg8fD42
	 e9cRsfK3w8cjJe6kXaVLL3w8tfXhq+5uxqxAvj9mxn6VfGage3L1bUAmzwtqx07YTzA4T
	 nU7r66xGhOBp2gO0YO3j5wkXRkgyMMbKC4wWOPhpI0z4Y5484cUXWhkXT5M/9Avn9QA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=multikernel.io;
	spf=pass smtp.mailfrom=multikernel.io;
	dkim=pass header.d=multikernel-io.20260707.gappssmtp.com header.i=@multikernel-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=gW5uOyfd;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A5E0606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 06:53:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A5E0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=multikernel.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=multikernel.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=multikernel-io.20260707.gappssmtp.com header.i=@multikernel-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=gW5uOyfd
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-3866a784546so17650779eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 22:53:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=multikernel-io.20260707.gappssmtp.com; s=20260707; t=1796194417; x=1796799217; darn=vger.kernel.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AGomIIjks6oy6TNR+N25k/j4yycfQfUGTnKc1Aj5grk=;
        b=gW5uOyfdmM1PK88Bkrnsd3iyTbRMikDPOPz2V+56iFNt8QGczZjJsrh3EHF/KehPSC
         MuF9cmDAeIE4DOWjWiaAX35qdjnES2ZSgv1VyqH5shuE0gNhH7HM8LuRs8fbcwxiNPZ8
         ZtnMVlmAg1RyzKG6G+KG83h6hiE0XudHMowj7wF1Hq7+ly71hmByC9RTma3GvhmBmubG
         rofYC8pFJvtl2j5CuKq0vjG3b48M/Hb9kBjoEPWW4Mb5IsTYPtRLd8YaZc4sWzeWjnKw
         bU2PGF3XO/1IBkx2hAMedPcRay8RfTqw7WeMJFc/R0OKNHxRp45b+FNEyjN+JXnIqlYP
         5Hpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796194417; x=1796799217;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AGomIIjks6oy6TNR+N25k/j4yycfQfUGTnKc1Aj5grk=;
        b=18VaFBJVJGp6rA9eNRrNbHayKh9h7Z5yzF+TtvuLUh4VbmpvbTAV3DadakA8phknm+
         yyaIrnEz+6lWZmcSY4ss4FZdzgkvaDDSWMOV10JEu2XBreBtGab4xLxfwsk0A9K5Qe7k
         mNoOPp6w/jg/KwJh/pLbZYhyMtt4bJajRWc/jT2Vpb6fIeTonZyTwxFyGRyvgo61FScJ
         MtTRsd7Q8dVqHsPsNJo2mwNxxWBn+ReFny2eegpaUIz3Kp8GdZLO495dVcT9iJ+gg+l/
         f+zHRoxo42v+RpX2CEsT5E1btAXF5/mSXXxqfCEk3Awoj/PFDRFrenffa08UzjYcPhWK
         1X5w==
X-Gm-Message-State: APuU4Z9oS2lOwXWdrkoS1uzlDrVaMApN1Blp3+EeBQHcyTWEMfwE8547
	14G6hkqHZJlhuWg+l5svgLJc0S8pxB/zPkQz2tgXFSKDQ/JdYRaaPiZSYO9ZM1fdmLmI89ofKfa
	f6bF4yTQ=
X-Gm-Gg: AZFdTZdA0YhEzypsaloigdBYqIEQM2w00MZ/Bbf+m2kENNS1B5zB2rCB0QML5HOnhil
	jAlxmvj0ZXBQRC0JbFHKj/yUG0kwSyLcuFD4qaBX9wZHZAoUjIbicnK5EMiaeMmItEEMFZvkzdl
	AI9lkpuhIYEsxToPHWIs4qUxqvERn7PLy91mygJQSgmW7/qf4RzmRscbFaD6Mvwx0jJN6khT/hZ
	FioduTRf6JQJSadsZw7rcg60qDL6ZYDHiFXKJk6JHzGAadARqtlDtxuJWVcqdUCIiN114vMUREI
	VGgM/ZxJbtcDq5yhfe/G1RkRLx5WHZQdljv86YkVh194BYWxZUhY0LOqVBs1MYc4O5dzCqdxjdw
	KB9ohCD5zEXGXIunTDSpzmR/INhZf7CJAuo/CwoNLvMoZ3KXd6t+U8aG0x9te6JK0y/Pab+WSki
	NHG5zi4fQTSrXZdq6VcSjZemVfu5dgh7ybeb611YZOvxxM2svy7F/M9izdbtX9mT/qs5PGcWacf
	9k8bBRYsJJKNevan0ThzUTmoLrUD7XFB76mIZa8P59rHbig9wekf+nq5NRG+4Lg/tFWWHbnnU+j
	PHSSGWjJBiSCATMYF/Hm18rTRr7zY9CiFd3ww1yBjV2hSioErRBwWHzcr6Jb6DLl34LAna8mmCd
	MYNkRChY=
X-Received: by 2002:a05:7300:c011:20b0:386:b100:467f with SMTP id 5a478bee46e88-386b1004ac7mr33595366eec.11.1796194417104;
        Tue, 01 Dec 2026 22:53:37 -0800 (PST)
Received: from localhost ([2601:647:4080:d44b:ad52:d54f:afd9:833a])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386ffc4ab65sm29263191eec.22.2026.12.01.22.53.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:53:36 -0800 (PST)
Date: Tue, 1 Dec 2026 22:53:35 -0800
From: Cong Wang <cwang@multikernel.io>
To: linux-kernel@vger.kernel.org
Cc: multikernel@lists.linux.dev, linux-riscv@lists.infradead.org
Subject: [ANNOUNCE] mklinux v7.0-mk6: multikernel Linux, now on RISC-V
Message-ID: <aw_Abw7wC_0aQcNM@pop-os.localdomain>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi all,

mklinux v7.0-mk6 is out, together with kerf 0.6.0. mklinux is an
out-of-tree branch of Linux that lets one machine run several Linux
kernels side by side without a hypervisor. A host kernel sets aside a
pool of CPUs, memory and PCI devices, loads another kernel into it with
kexec_file_load() and starts it on those CPUs. Each kernel then runs
natively on its own share of the machine. The kernels talk over
shared-memory rings and IPIs, which carry a console, AF_VSOCK and PCI
config space access, and a kernel can take the whole machine over from
its host, which is what kernel upgrade and crash recovery are built on.
kerf is the user-space tool that drives all of this.

This release is 88 patches on top of v7.0-mk5, and the tree is 419
patches on top of v7.0.

What is new
===========

RISC-V
  Multikernel now runs on RISC-V as well as x86_64 and arm64. Harts
  are started, confirmed stopped and released through SBI HSM, and
  every started hart enters through a fence.i stub. An Image is loaded
  with kexec_file_load() and boots from a device tree the host builds
  for it. The doorbell is an SBI IPI. A spawned kernel takes its MSIs
  in the IMSIC files of its own harts, and the IOMMU of a lent device
  is given those files. A kernel is forced down through an SBI SSE
  software event where firmware has it, which reaches a hart with
  interrupts masked, and with the doorbell otherwise. RISC-V memory
  hot-remove learned to split the linear map leaves a partial removal
  ends in.

Foreign CPUs
  The pool is defined over the machine and not over the host, so it
  can hold CPUs the host kernel has no logical CPU for, such as the
  heterogeneous cores of a SpacemiT K3, and an instance can be started
  on them. They join the pool without being asked for, and the root
  device tree shows them as cpus-unclaimed with one node per kind
  under /cpu-kinds. Every CPU of an instance must be of one kind. On
  RISC-V the harts the device tree leaves out are discovered through
  SBI.

AMD IOMMU
  What VT-d got in v7.0-mk5 now holds on AMD. The host describes its
  IOMMUs to another kernel and writes the remapping entries of a lent
  function, a spawned kernel remaps its interrupts behind the host's
  IOMMUs, and a kernel that took the machine over claims them. On both
  vendors a spawned kernel's interrupts are remapped behind a bridge's
  alias.

Kernel file descriptors
  kexec_file_load() returns a file descriptor for the kernel it
  loads an image for, and KEXEC_FILE_MK_OPEN returns one for any
  instance that exists. An instance is started, halted and inspected
  through ioctls on it. A start can bring its own command line, which
  replaces the loaded one for that run, so boot parameters change
  without loading the image again. A graceful halt waits as long as
  its caller says.

Isolation
  Root in a spawned kernel can no longer reach the rest of the machine
  through /dev/mem, /dev/port, iopl(), ioperm() or TIOCSSERIAL, until
  that kernel has fenced its host and taken the machine over. An
  instance gets a message ring to the host only if it asks for one, so
  a static partition that no kernel can message can be created.

Devices
  The PCI functions of an IOMMU group are lent together, with one
  owner and one domain, and a group that holds a bridge is not lent.
  An instance can read the expansion ROM of a function lent to it,
  which a GPU driver needs for its video BIOS.

Faulty CPUs
  A core that dies of an AMD core parity error is marked in its park
  cells, which every later kernel on the machine inherits. A kernel
  that takes over shows the marked CPUs to user space in a
  multikernel,faults node, so that it can leave them out.

kerf 0.6.0
  Spawned kernels can be locked down. "kerf start --lockdown" boots
  one at either of the kernel's two lockdown levels, and "--deny" adds
  individual confidentiality restrictions on top of integrity,
  enforced inside the spawned kernel by kerf-init with a BPF LSM
  program before the entrypoint runs. Everything that is a boot
  parameter is now chosen per run on "kerf start": lockdown, console,
  network, entrypoint and extra parameters. kerf runs on RISC-V hosts,
  and the new "kerf cpus" lists every CPU with its physical ID, its
  NUMA node and who holds it.

ABI change
==========

The reboot() commands that started and halted an instance are removed,
and so is /proc/kimage. A loader has to use the descriptor that
kexec_file_load() returns and its ioctls: KEXEC_MK_IOC_START,
KEXEC_MK_IOC_HALT, KEXEC_MK_IOC_INFO and KEXEC_MK_IOC_CMDLINE. A
spawned kernel can fence its host, with KEXEC_MK_IOC_FENCE, only when
the host started it with KEXEC_MK_START_MAY_FENCE. A running instance
cannot be unloaded.

kerf 0.6.0 uses the descriptor, so it needs v7.0-mk6, and kerf 0.5.0
does not work on v7.0-mk6. Its command line changed as well: the
network and console options moved from "kerf load" to "kerf start", and
a spawned kernel now powers off when its entrypoint exits, as a
container does. The kerf release page has the full list.

Getting it
==========

  git:      https://github.com/multikernel/linux.git, tag v7.0-mk6
  release:  https://github.com/multikernel/linux/releases/tag/v7.0-mk6
  kerf:     https://github.com/multikernel/kerf/releases/tag/v0.6.0
  docs:     Documentation/multikernel/ in the tree

The release page has the full change list and deb and rpm packages for
x86_64 and arm64, built with the Ubuntu 26.04 generic config plus
CONFIG_MULTIKERNEL=y.

Known limitations
=================

- A RISC-V instance gets PCI devices only, no platform devices, as on
  arm64.
- There are no prebuilt packages for RISC-V yet; the kernel has to be
  built from the tag.
- The prebuilt packages have no debug info, hence no BTF, and are not
  Secure Boot signed. "kerf start --deny" needs BPF LSM and BTF in the
  spawned kernel, so it needs a kernel built with them.
- The in-tree DAXFS is removed; it is maintained as an out-of-tree
  module.

Testing, bug reports and review are all welcome, on the list or in the
issue tracker at https://github.com/multikernel/linux/issues.

Thanks,
Cong
