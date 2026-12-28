Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798447832;
	b=1b8m3U+WhOz634Ae0zFPXSbG5XoYNtwf63ylBQ/ejapU6S7RcqlXKyKWTKYcqO3ziE51
	 HUkkZhfD3AgBiWhQBtWsjzPUUDq73eyvgKFGn4+B/kedtwrAK8lSeFGBnTKLE7eVGYvfY
	 LPl/AuPejxtwMcVTPgjowW+/XMjwm/2wR1YtMYaJqXKt5G1gFjTddA+cvtqA5ItD1J0KN
	 kY0GFN0N1DXqd93e4x+Jm3F1FJcuJbgENfpHj8HhNbtuJtKENjrAWDWaQ2woHJGuBmYwI
	 6yFPIOCU0yxmcAfXzZ8HqyoDTqgsE0ESpDr//ZV65MV1dR2qH1gtCOpctxIbNVAdYEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798447832;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Sjj/k0tNfJUUXRIFlvY41S9JUzV7owYbBsr9NdsGtws=;
	b=GBYIn7llYhDaCsKRHJGVMuctzA6Rp9mJ9yCJZGbSW2zHtiRpGqoKdjzV5tDk1wDgvY2V
	 w5ES0N2yzYET9rG96zB4iyAd2NStnlLePDcyX5lOCz9TLGi9N9CPrQJ1C0bYXcUCr2fKw
	 aF3zca1k5KakvCNiG3id66HGQt3V6UbarTxlJ/YCbNIVhvuwkhAHCsDPG0kvhLa25p9Dc
	 M3nuFvvK1wfSngHRwLwB6lbII4vZWCH8TI8YtGnYk/F5hagDzbC2rr42GWFOFAvU6kvOo
	 AICpNpTxVr6m3XKgs2lm5CgxqEufvGcGiBtRpj7KwjDee/1cxKx1IBVb0Z7ZgngXdtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=boXBWNH4;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2185A606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 08:50:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2185A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=boXBWNH4
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-ce46f965939so575857a12.2
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 00:50:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798447830; x=1799052630; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Sjj/k0tNfJUUXRIFlvY41S9JUzV7owYbBsr9NdsGtws=;
        b=boXBWNH4L85UByQEzbI4Oi+Qpix7KPFDBZm4UOnHrZ4roHitgdXUvVwHoYVyzhFGgz
         je26fblxi/iWNojGmcfh3sjCMgYWjY+bo+DdfV4N+unG95XyWSRnI3izKMjJa1EBTTmv
         GHERM2F6qeoRP7icyI1RmKnI1ebiJf1OqWgA8AVP17OyeoYT06OvjcBkzd5OidVkrBi1
         cMoeOrmxQ+JdTkQPjZGxTm7+MI9TiBdIpo7Uc40Hr/8mf61y6pFqk92MxKwP/k4dOFbV
         zwnuRAYS3fTqtK0gWUBWXWuYLKuemQZ2ax6zCq2AJFQrOMfF1npGcijbncx3IKBhE319
         RPlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798447830; x=1799052630;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Sjj/k0tNfJUUXRIFlvY41S9JUzV7owYbBsr9NdsGtws=;
        b=it2s5hvrHjCsKc/qZRvk4P+rP1GsHzKwNqgb6dohKTTOClNruut9TQzWzJLXN+7be8
         I5LpPynj5bcAnUNFyvQQ+QnTF4bqAouhnqNWB6nUvDe9ZZNJKHqTmsG2mO8hUDDuEkt2
         dnMaNAligMIj37vtbzIaP4QFZESPEpK9oeUR1Y2w6exhLkN40POthYtGfriXwzWC2V3k
         BmsccB8KR0z2tAilCIHymQo4uGheke5v2ZAdKI4j3bwYmxysqxx7u/MQmfdAMxwlG/gu
         KVNqFM4uQUVKT1VS/7qVgkndpo2NSvb6aqLpawY7fEGQCpZHTCvEgLojBApRKjX2JlHl
         OU5w==
X-Forwarded-Encrypted: i=1; AL+hErEjyTqivlCpnTQsAnBpBgRBhhM7CTKtT7eohHl73HIv0OHM0xoQ1qPCrhpHOjnxQy/TPpioy/o4h2DIF/c=@vger.kernel.org
X-Gm-Message-State: AB4q+uFtlL6m7vJenBdTHNRh84ZTvJLm62mR7Oeu2xcxVyeX8m9UBAiU
	rEJ5JlGHERJ1bIHkzLSd57bqLFe+q7b0U2gCd8PQLsLyK9pfpiauObzWjwAGfRw3dj8yNNgP1w0
	gg/1r
X-Gm-Gg: AZFdTZfw9bijgfO5I+19Qx2ol/YDD93XO8pvN7TGAAhbvPKRs55ITSpjHICh2NJCMOW
	9FjWO5sxIDReCraoNGgN5lYtI5v+CRq59bKfgCN5BrDn5gt06k4Tc4fIR9zc82cx070riduxKpd
	1AtIAqOVunUjnDbACCVbSMMpiAp4prCPOGhYTlobWCdGaL57v56crRxlFOsVmx9Ro74MGVCJAP3
	Ag1XW5LDAQgPKR7CT6iSahDmcg0TTwfqf9r4QDlb/MYMum6zYi1zkZUDuPjdPWYx1uL0eL3IPfO
	bdJ+5PgJTWSHy6uWG+GAm4SL9um+TblVjD7g7gMS6yroQPswUIKBQJQx99D4BOpnOSgJtP55e0b
	78ktnmJz1jQnCF5Kuv4LEFv87PQa9zVp6GvGrjvkM17fG5pm3KpfydDube461EjQC1NdnJxGkTz
	KwXFAo4kem3Yk91H7iNiUQPhwuVkKNVZB5KkEB0scWC7J6Wl9Khf3RbKtz9ue1KkWw+nc4McmfO
	CU4iBA8i82RPy1RkZ8ztRyGxmHu63T0eQJRqF8TyN2ablXplysdoGgOc4EkB9GSppXJYnRlFAD6
	bbPXhqPO6a/YySLTdkwjP2qfUga03Ql2uFVOHZO5a4tXN0RaL4uejeK0CREjdSSRjWkUA8KUFAc
	0SZuaF/WP3P7af7XL1b8nG1Ea2w==
X-Received: by 2002:a05:6300:210b:b0:42d:9fd6:6e84 with SMTP id adf61e73a8af0-430dd41b95cmr17248708637.50.1798447830290;
        Mon, 28 Dec 2026 00:50:30 -0800 (PST)
Received: from FJ7FR2JRQ3.ramaxel.com ([63.216.146.178])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce4533f8d57sm10190731a12.25.2026.12.28.00.50.24
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 28 Dec 2026 00:50:29 -0800 (PST)
From: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
To: linux-crypto@vger.kernel.org,
	ebiggers@kernel.org,
	Jason@zx2c4.com,
	ardb@kernel.org
Cc: linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	tytso@mit.edu,
	herbert@gondor.apana.org.au,
	yuanzhu@bytedance.com,
	cuiyunhui@bytedance.com,
	davem@davemloft.net
Subject: [RFC PATCH 0/5] riscv: Use Zbb and carry-less multiply in scalar crypto paths
Date: Mon, 28 Dec 2026 16:50:17 +0800
Message-ID: <20261228085016.2822-7-zhangzhanpeng.jasper@bytedance.com>
X-Mailer: git-send-email 2.50.1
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

Motivation
----------

RV64 CPUs can support the vector extension without providing the
vector crypto instructions for GHASH or SHA-256. RVA23, for example,
requires V but leaves those instructions optional. Without them,
the kernel falls back to generic code even on CPUs that can perform
carry-less multiplication or word rotates in scalar registers.

The RV64 defconfig also uses these generic paths. Both vector
implementations require a build that assumes fast unaligned vector
accesses. The default configuration probes their speed at boot and
omits both implementations.

Scalar instructions can also help where the vector code never runs.
For example, the vDSO and the kernel RNG each use a ChaCha20 helper
that bypasses the stream cipher implementation.

Implementation
--------------

Patch 1 uses roriw in the vDSO getrandom() loop and can be taken
independently. Patch 2 uses Zbb in chacha20_block(), which the
kernel RNG calls even when the ChaCha stream cipher is disabled.

Patch 3 uses clmul and clmulh for the field products shared by GHASH
and POLYVAL in AES-GCM and HCTR2. Patches 4 and 5 use Zbb in Keccak-f
and SHA-256 compression. The Zbb variants reuse the existing C sources
and share the SHA round constant tables with the generic code.

The series adds two internal Kconfig symbols and no new menu options.

  CONFIG_CRYPTO_LIB_RISCV_ZBB (patch 2)
    Build the RNG block variant and, when the corresponding libraries
    are enabled, the Keccak-f and SHA-256 variants. This requires RV64,
    RISCV_ISA_ZBB, TOOLCHAIN_HAS_ZBB and !KMSAN. The vDSO uses the
    existing arch and toolchain checks independently.

  CONFIG_CRYPTO_LIB_RISCV_VECTOR (patch 3)
    Share the existing RV64 build requirements for vector crypto
    across AES, ChaCha, GF128HASH, SHA-256, SHA-512 and SM3. These
    require TOOLCHAIN_HAS_VECTOR_CRYPTO and
    RISCV_EFFICIENT_VECTOR_UNALIGNED_ACCESS. Scalar builds can omit
    the vector objects and the extra raw GHASH key.

For each enabled library on RV64, the second column gives the new
scalar build condition for the existing architecture backend.

  CRYPTO_LIB_GF128HASH_ARCH    RISCV_ISA_ZBC
  CRYPTO_LIB_SHA3_ARCH         CRYPTO_LIB_RISCV_ZBB
  CRYPTO_LIB_SHA256_ARCH       CRYPTO_LIB_RISCV_ZBB

At runtime GHASH and SHA-256 still prefer the vector path when the
caller can use it. The new scalar paths require Zkt plus Zbb for
rotates or Zkt plus either Zbc or Zbkc for field products. All paths
retain their generic fallbacks. Zkt covers individual instructions.
It excludes loads, stores and conditional branches and does not
guarantee constant time for a whole function.

Evaluation
----------

On an RV64 board with Zbb, Zbc and Zkt, userspace prototypes achieved
2.45x the baseline throughput for GHASH and 2.79x for POLYVAL at
4 KiB. AES-256-GCM and AES-256-HCTR2 reached 1.19x and 1.34x,
respectively. Measurements of getrandom() and the kernel Crypto API
on hardware are still pending.

Each run used one thread pinned to one of two cores. Ratios compare
median baseline time with median optimized time across 20 trials
in total, or 40 for the vDSO helper.

  Operation                     Bytes    Baseline    Variant    Ratio
  ChaCha20 vDSO helper              64    136.5 ns    86.8 ns   1.57x
  ChaCha20 C block                  64    165.2 ns   119.1 ns   1.39x

  Throughput in MiB/s
  GHASH                           4096      313.7      768.0    2.45x
  POLYVAL                         4096      338.2      942.9    2.79x
  AES-256-GCM encryption          4096       82.5       97.8    1.19x
  AES-256-HCTR2                   4096       67.2       89.8    1.34x
  SHA3-256                        4096      240.6      366.3    1.52x
  SHA-256                         4096      192.2      253.4    1.32x

The vDSO test called the extracted block helper directly with the
alternative sites set before execution. The C tests used GCC 14.2
and extracted code or prototypes. The ChaCha20 C test compared ISA
flags on the generic block code. Both SHA3-256 builds inlined the
Keccak round. Both field multiply tests kept rev8 and the same
reduction code. The GCM test used empty associated data. The HCTR2
prototype used contiguous buffers in place of scatterlists.

The scalar vDSO grew by 512 bytes and still fits in two 4 KiB pages.
GCC 14.2 built both RV64 kernels. Clang 19 built the affected code.
All eight QEMU configurations passed 84 KUnit tests and three vDSO
selftests each. Hardware timing remains unverified.

I would appreciate feedback on the Zkt requirement and on building
the scalar variants from shared C sources with separate ISA flags.

Zhanpeng Zhang (5):
  riscv: vdso: Use Zbb rotates in the getrandom() ChaCha20 loop
  lib/crypto: riscv/chacha: Use Zbb for single-block ChaCha20
  lib/crypto: riscv/gf128hash: Use clmul for GHASH and POLYVAL
  lib/crypto: riscv/sha3: Use Zbb for the Keccak-f permutation
  lib/crypto: riscv/sha256: Use Zbb when vector SHA-2 is unavailable

 arch/riscv/kernel/vdso/vgetrandom-chacha.S | 47 ++++++++++++----
 include/crypto/chacha.h                    |  5 ++
 include/crypto/gf128hash.h                 |  2 +-
 lib/crypto/Kconfig                         | 27 +++++----
 lib/crypto/Makefile                        | 19 ++++++-
 lib/crypto/chacha-block-generic.c          | 51 +++++++++++++----
 lib/crypto/gf128hash.c                     | 19 +++++--
 lib/crypto/riscv/gf128hash.h               | 65 +++++++++++++++++++++-
 lib/crypto/riscv/sha256.h                  | 20 ++++++-
 lib/crypto/riscv/sha3.h                    | 25 +++++++++
 lib/crypto/riscv/zbb.h                     | 22 ++++++++
 lib/crypto/sha256.c                        | 29 ++++++++--
 lib/crypto/sha3.c                          | 29 ++++++++--
 lib/crypto/tests/chacha_kunit.c            | 19 +++++++
 14 files changed, 319 insertions(+), 60 deletions(-)
 create mode 100644 lib/crypto/riscv/sha3.h
 create mode 100644 lib/crypto/riscv/zbb.h


base-commit: 902b6b938e50b59e47d86d701f9ad36f24d57a48
