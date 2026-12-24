Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798145757;
	b=yt6OnsaciNesGrknoCdIagnbLZjY3T7SRPSHr1UmzywmmeDVBO9pjjWzqu7AJFLkDY0R
	 D/9T/nLPiLdL3VSl1Sqo6EDSRMmHQOgy6Ea/xiHKlHin6kDCt3jz1wzY/1a9wATcoKIHs
	 xXp4vwB1VYoz40XQtCG6g9iEh35tcwDmfhRMswE7i8ZDeBxLTeu3QlnFbaLJx0kHTBTbN
	 XHUpn126AYlN2I7rrSsWfQ8gSVR+qpvtxiVGlwU/wpZ5gSptombt476xYEqNIh12kTaxL
	 OWDZT7vh7hR/CYrXcTg7oLEUhLEL7FRz7MjlUxlz4egcmj7M65Jue+x2gfLKlRNRuCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798145757;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mSFBN3eumY9dXdvCdbkWpycFj/ZhNRdd5XHBX15IPq4=;
	b=Jlo5JOaOuKfGDZuSVMhcXJi87i9EhDdShGrTHdSGtag9oRIswhiikYiTUMjuL11d8fHN
	 w7p3az4e/3D77TMmQNTqhKyvUta23eybK1ItiqFSUs/PCQ18TCbPdIWG279j8+Z7SkKJ+
	 vzObV4DmznwW9dvB2QQU2ghojsK7Wn/OrKdCQxpJMmYku2ltQ4Xs36E42YPcqQ6rgOF+z
	 TF0pmrpGDViBfYEGLyIyXGJBy1mo3weRE10Dz9c3KpvWDTwuIJHLwqZo8pMMhHs6QvJam
	 BhYI4XMtbQeGnTJ6wNbQJ5owMX5D6Tns2RqV7Qll+9sJgJpMLqA8fDv3ZL3wkWuhmRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="x/Bx3LMS";
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3F65606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 20:55:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3F65606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x/Bx3LMS
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4f152bd44b5so519117f8f.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 12:55:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798145755; x=1798750555; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mSFBN3eumY9dXdvCdbkWpycFj/ZhNRdd5XHBX15IPq4=;
        b=x/Bx3LMSIYiv7GpXTzNekwyTK6HIkQOgaKutwMeGWWS8k+zkhZshxXj0zaJscGtp2U
         /FUe9joYl7pJaWpTmBivebnD88LwJeflpcNHFd/81qxbWqJOXOw6soe/NTbBUaDPzotY
         XN6cmGzuI7dP8FHmmcloaOEgID4ccMWVnlivre2QOT9PLLGa8RbxxhACehnqKinaRb8e
         wbmYB15zTDeU+KaElSSoBhcy020aXAii7iakitzHnAktftPWznScwPa2iaIjBLLOdfwd
         l6zwezthkGCqjzwG9G/b6RnU3fA+YVfEgzxr6YmN/YIR/IBJRGG9BwF/gLowmzpkLdvO
         W1wA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798145755; x=1798750555;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mSFBN3eumY9dXdvCdbkWpycFj/ZhNRdd5XHBX15IPq4=;
        b=UoV97bJaxNeAeI2QNoj7O1kHnMs+duM+9+X2jqQm+PZKdWlqzoXIyy/SF/xr5Fy1+T
         My+3mZ1i11Uh6+FR+5BUX0Vegjn/TYEUdSsE4IvXSdRFeH4JCCmAPoTE8sXz5BHGZlQ7
         bGIrAmnDHbSe8c/HSGVFRJK9DgPX31BqlmRUfC1BbSHJMzBHTDm57DI12a3+zGuW2dnt
         05H0iMSg5m9iaTp5yi1cZNhHRRNQoqpyPlVpAAmP5wJA/PyHDHMG7j40dTxAiO457WNd
         0pJwr5LEOwYKnsSywJ1dp4avqulyOdi4ZOTRRzYlLwiCM3gl6waLhGz2MMcOqIolooJN
         QlIg==
X-Forwarded-Encrypted: i=1; AL+hErFhJtjyE+k7E0EwlRuZ1M4BLOOucGNInbGufp5DyOi0d8amkA2oX2lGnaaKRrm3gzlCrtXV63kJ0XZXMWE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHPtUziVY5OWGhobzgxx3LHKGbz2sXfzxUeUgPUwv4DmFD2FpE0
	tNp07Osf5Giuj2Ul8R3kGZJ6OIB724XyO7rGE+4LcBJe5RQMQeD8qhC3mwJw3Rqh2VQ=
X-Gm-Gg: AZFdTZdlMJZ6iTi1nIi3+QgIZUMgmsHkxgpUzdZ+/O6+VaHUGt5vecfHBSSPF5tRu9o
	CFnxhsCkwWdGSYLIwu2ibLUO1jl7R73k0LS1S1Y9ta/fVPgF81yezwgtTDnBry8bCXIJXUFP07Z
	T3t6HJuFBGbIegLLSo50p1Rfj0U2+QSTIaVWQlxeN24a75OrcK5+fNPYGfrOmMUMRggnPUWYeNM
	j6gCENd4fTZpCOjDxEVogR9yX8l9M4W6/SU+XRemMMYM/sPH1/rmXkzhpMSS9GDEG+s+/DwW/xU
	rHzdJ359qb2N3J8i9wjakVGDMSls55+nlxW/5tR5uCH+kAeJzN3JQjd3GaiuFJOutY4KmEGssnY
	8sMWiXFpz0GxZQar2Rc9TY2FTb6hDhotP3KazXDRnQJgDKYm/hA30TTiPqcnRBDC8f1zVl29O5l
	eWqB0qN6BYEO1LvoB6fWw7P8CddR/QyOu4HO8Elu9JT9vHJDyd5nAzYG9jxFMWWuHlwKwneuKj1
	4s5h8+EtyO9m3+VLp+DfyUSPu40vM3lAechEw+dbQw9J3UvXLTzgQK6Mi+PWVYDIa2e3fJKe15t
	dNpUlZSabAKNSxFGDNYTgHEuzacxcL4U0S9wJTDy3Hmy9Ze4r3EIufIdACB6hbi5syS2bRz1W3T
	udp9Ih06MODWjv9uNUziMzYVAMlW7F4nvo/6P5FLACdkUUDBUnkfhX+Q6SlKkg5uLLjyN5y+qBn
	coMo3rlF5b0O7AzaGJ+cEBIBT5+wciUKxq3vjuuvUfcVPTLaV+NVXuBYONb0z9fUuf0B+ZRqO1X
	dI=
X-Received: by 2002:a05:6000:1868:b0:49f:eb4b:faa3 with SMTP id ffacd0b85a97d-4effe8ba48fmr18077639f8f.9.1798145755069;
        Thu, 24 Dec 2026 12:55:55 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-28cc-b446-46e9-8104.ipv6.o2.cz. [2a00:1028:8388:a84e:28cc:b446:46e9:8104])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effa7a9f11sm19283151f8f.15.2026.12.24.12.55.54
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 12:55:54 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	Christophe Leroy <chleroy@kernel.org>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Anatolij Gustschin <agust@denx.de>,
	David Howells <dhowells@redhat.com>,
	Scott Wood <oss@buserror.net>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	linuxppc-dev@lists.ozlabs.org,
	kvm@vger.kernel.org,
	llvm@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/4] powerpc/85xx: Fix building and running e500 kernels with Clang
Date: Thu, 24 Dec 2026 21:55:48 +0100
Message-ID: <20261224205552.40369-1-pepe.schlehofer@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Building a kernel for e500v1 or e500v2 with Clang fails because Clang
does not recognize -mcpu=8540 and its integrated assembler does not
accept cmpi, cmpli and cmp with three arguments. The first two patches
fix these build failures.

The third patch fixes an early boot crash caused by an lwsync
instruction, which these cores do not have. QEMU executes it anyway, so
the crash only shows up on real hardware. The last patch fixes loading
modules linked with LLD, which marks the .plt section as both writable
and executable.

I tested all four patches on a Turris 1.1 (P2020) running OpenWrt with
Linux 6.18.68, built with Clang 23.1.8 and LLD. The kernel boots, loads
modules, and both networking and the SD card work.

I also tested the series on top of powerpc/next, using
mpc85xx_smp_defconfig with debug info disabled and a few test modules
enabled. Kernels built with Clang and GNU ld, and with GCC 16.2 and GNU
ld, both boot and load modules in QEMU (mpc8544ds, e500v2).

LLD still fails to link vmlinux with this configuration.
CONFIG_CRASH_DUMP selects CONFIG_RELOCATABLE, and LLD rejects the
dynamic text relocations needed by a relocatable 32-bit PowerPC
kernel [1]:

  ld.lld: error: relocation R_PPC_ADDR16_LO cannot be used against local symbol

With both options disabled, the kernel built with Clang and LLD also
boots and loads modules in QEMU.

[1] https://github.com/llvm/llvm-project/issues/255879

Josef Schlehofer (4):
  powerpc/85xx: Use -mcpu=8548 to build for e500 cores
  powerpc: Use cmpwi, cmplwi and cmpw instead of 3-argument forms
  powerpc/barrier: Include asm/synch.h for LWSYNC
  powerpc/module_32: Set the type and the flags of the .plt sections

 arch/powerpc/include/asm/barrier.h           |  1 +
 arch/powerpc/kernel/head_85xx.S              |  2 +-
 arch/powerpc/kernel/head_8xx.S               |  2 +-
 arch/powerpc/kernel/module_32.c              | 20 +++++++++++++++-----
 arch/powerpc/kvm/booke_interrupts.S          |  4 ++--
 arch/powerpc/platforms/52xx/lite5200_sleep.S |  2 +-
 arch/powerpc/platforms/52xx/mpc52xx_sleep.S  |  2 +-
 arch/powerpc/platforms/Kconfig.cputype       |  4 ++--
 8 files changed, 24 insertions(+), 13 deletions(-)


base-commit: 18aa406c518c80e1665c73b7295b7c7a4e296a17
-- 
2.54.0 (Apple Git-157)

