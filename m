Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798472586;
	b=aeo8M1fxtqDb2JMHg0Mmf/iTi/J0srZoAX8El5LFM0xjr4VyaX81Fj7hSA1m66/bidnH
	 nEhg4i20GZ6a06bEcCCO1nr+neAcDJe7HnY2cvUwsJBCMHYnkCnkoJ5J09oYDwHLHIUQo
	 zpuPvDgKPiPqVUKRT7tbflo1nkfUb9sCNn3GLUER/p83WzKZ9m5KY+Hj2PrX1r1SqW0mI
	 6mSpghDFGyZ6i9NkDLC1mKVW4llXg4ttf43P4Crjpo9uoINQbTm6OWwubQRqYPzBK2hMF
	 YT18adwwtnZHN4c+kulJPBqISlbqkjQhlMFuAUulaUNtkJHRfC+zRxytHtFG4Dkr52A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798472586;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Content-Language:To:From:Subject:Content-Type:
	 Content-Transfer-Encoding;
	bh=W0qoYESVuZUtcSxkW/3jSiKLLFuk8AkMr/nnu7UW8RA=;
	b=k1xUjS11TaCNp9iRi5qWjgR8MOwbPh1YwfSBoj/oQFw/FVYhnBfcwlou7GWjx74CbDtk
	 zb3+In/URBxYDlhjHWbvdl1CVI5sjJlN5Aj/qNAuZAsTlkqwFgJqQp45jVMfmaD5QQGEh
	 HPVf+AjOuMJqaxbqobyzXzy89WkE0uD5n+WLmpE1+hbr6Evbdg14pbExBqHyjpp7kwsuI
	 yaGyyTE3L6GnVipLQQiOP4YmlUOWK8bUH3dxPJmUP7yBMzE7zNcO+P8VdmG92p7WTzhmW
	 1rUnkfnlvf0o2mxqtuZpBrGcy9TPSIsF3tV92FGLp3Jn+950aGVkfCtByr/1FKAS6uA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=frpnohPZ;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2327F606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 15:43:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2327F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=frpnohPZ
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f7a7d28898so30287815ad.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 07:43:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798472580; x=1799077380; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:subject:from:to
         :content-language:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=W0qoYESVuZUtcSxkW/3jSiKLLFuk8AkMr/nnu7UW8RA=;
        b=frpnohPZB7VqzGqqil1d2LgeWsVd2z/B0C7/l9i4VDum8aYXBvgTlsfIQLR/z4jRNC
         T949TQ91X1fqy81Vdmx/ECB4bOd+XEeMqRNscGOb0R84nuqWMEN2A/l9jcRsfq+/Q0AF
         oHVfoeXDeU+H9wdsIW2G81I4hBIH0AT07ks6bLWI1R++kL6PYRzCnpF7VF2QsfYNiOjx
         DZYsW03lI6tHvSqBjq0L3fbctyXdaOYb18smo8ZkM3Ynrfze+Z7h3yR66oZUVw0HkqKq
         fDZuBETNfphq7tm4MN17wGDbqlegxbjOrG7svQoW0CNsWeOgBAYkHOTBFY7zFqnTvRxv
         9q0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798472580; x=1799077380;
        h=content-transfer-encoding:content-type:subject:from:to
         :content-language:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W0qoYESVuZUtcSxkW/3jSiKLLFuk8AkMr/nnu7UW8RA=;
        b=tZxdDzDob5KCplb5FTpjU8MEW+QmFFWkzI7D0hcBQHZsLHjzR5yLW6zPSEqUJTNo6v
         wlDK8uSClWbQxGAUscH95esTQhcxG+prXGZFxHG0D17/KA4MJhDa3Zk+GIDb2+x4qFb/
         pMDgn2GatEkmP2qKHCMyZzR+xCNPsOlnMLXdJw6Gci1TqKxrfuD6qr21JGVJlWbtwAPJ
         emaw5x0t6DxAVEYrxbi2ckCnsRtUtgnSQSo//SyaGRCpYw0r3LAU67xwdUmVm1jsjOdH
         hXHXiG6FMHZilyhH7joG5vAVX+a6Npxb3cZDaDeh0tsr47aEq5XRXprApzx6jaY+6oZA
         UTxA==
X-Gm-Message-State: AB4q+uGliBQpSSX7t9wnByrGv/5SSz1V/hy7KB2QSFgVHi+yk1MvS2rx
	91SJUNU09Yv+h5DfrtochuZn4bcme0McgaCDYGtKUcVgVOLg5VPF18WZFhN3Zg==
X-Gm-Gg: AZFdTZfZuqm4Bh4PWlm5Nq7ZZ5Ts2wBh9H/QHY+R0CgJnfOPmrcsIWFEJICfE4eDSNP
	b0qXVN1QCjvdOfIZ1zhwm6k4UXYC+v1ENg5c1pFd91lAZfC8xl+dei9j+H26+HtkgOCzNLdMKpx
	qGaAaA1T+BdFcR0stLGL0aD3Ws+n26q72h/COwEFELozZxkKuqHrrZQdQr9qa73UPA9GxeV5ZA7
	fxmRlXrbJ8qIvgirisxFd5m4svJucEpd2NKg5+IdFhv8oajIBBDw69Ap331GOmKzR6Xqtxiz++q
	jdb0P65aj7caF1B1ZIjYmFP9VXd+LEiabXtvqfxZpnjHKn9VAcW9QjhtcBx/sQucbE4z9GBey6u
	NpG3pmIbGLKSC2VNlsmj73bAabhusYCKQ6gHKcov4QG/VqKEzCSFzERdNS+AvqZzsz+LI2FCWsB
	WH6e3kNuNk6qCGT0lIINE0OCRAJKfOCchFZFpXLWlLslQJQM/nQiNwZlPvXsO9rw4V8Q0EB15qe
	cU1/LB7Y085gVCb2B3sMoDeslHKQWbrTp1S+uD1i7UuoaORGKPLE2TJn+nux2mWetRLYnAswd0v
	QDl+XRr85DnMhHarGBKMw65HyXyFDIIW4QP9GETlOXNm2apDyZIL2KSnkvoqaXzkbyfZcsnjs06
	1gS2g+dBRJx9Dp6p9f01UfhAjmxafOph1dIaQQ7CKVnwrAfANQvx4WvbR3CppPit1qivqdwWViM
	9q7kiv87HlhydbkO1TtkDJv6LY
X-Received: by 2002:a17:902:ce92:b0:2f5:a03b:1c2b with SMTP id d9443c01a7336-2f772161d59mr189555875ad.58.1798472580030;
        Mon, 28 Dec 2026 07:43:00 -0800 (PST)
Received: from [192.168.11.24] (i121-117-206-130.s41.a001.ap.plala.or.jp. [121.117.206.130])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7165f8cd7sm172996515ad.53.2026.12.28.07.42.59
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 07:42:59 -0800 (PST)
Message-ID: <609ee3a6-7de0-4ba1-b138-d6561d76c151@gmail.com>
Date: Tue, 29 Dec 2026 00:42:58 +0900
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: linux-kernel@vger.kernel.org
From: Takehiro Otsu <otu.takehiro@gmail.com>
Subject: [RFC] Experimental kernel-facing verification: open_flags, RCU
 epochs, and eBPF loader boundaries
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Dear Linux Kernel, Systems, and Open-Source Engineering Communities,

I am sharing an experimental prerelease of the Ingridge Kern, Ingridge
Generation OS, and Wolverine repositories for technical criticism,
counterexample hunting, and architectural review. This is NOT a patch
submission and does not request upstream Linux kernel integration. It
does not claim to replace or compete with the Linux kernel; rather, it
builds upon and deeply respects the work of Linux kernel developers,
Mozilla's Gecko engine contributors, and the broader open-source
ecosystem.

========================================================================
1. LICENSING EFFORTS, LEGAL REVIEW STATUS, AND SCOPE DISCLOSURES
========================================================================

As an independent researcher with limited financial resources, I have
made my best efforts to review and document the project's licensing
boundaries, preserve third-party rights, and provide appropriate
attribution. A qualified legal review has not yet been obtained, and I
do not claim that legal compliance has been established.

This RFC seeks technical criticism of the implementation, architectural
boundaries, verification methods, and potential counterexamples. It does
not request legal certification from reviewers.

This is an experimental prerelease. It is not safety-certified or
production-qualified. Known limitations and unverified regions remain
documented.

========================================================================
2. PUBLISHED REPOSITORIES, LICENSE INTENT, AND MIRROR BOUNDARIES
========================================================================

GitHub is the canonical source of truth; Hugging Face repositories serve
strictly as read-only evidence mirrors synchronized one-way from pinned
GitHub commits:

1) Ingridge Kern
    - Canonical GitHub:
      https://github.com/Yamrail/ingridge-kern
      (published commit: aff6c00a08dc53a13f1d76df1949d702acc2056a;
      preserved baseline tag: v0.1.0-pre.3 @
      f0a953e6f940abd2744ebedbaa3a2720a6f95d16)
    - Read-only HF Mirror:
      https://huggingface.co/datasets/YamRail/ingridge-kern-bench
      (synced revision: e8da69b023e8cbb8146cfa344ce40cea96367f69)
    - Kernel-facing harnesses (`harnesses/`): GPL-2.0-only (preserved
      unmodified; intentionally excluded from the HF mirror).
    - Independent userspace verification scripts (12 Python files):
      MIT OR Apache-2.0.
    - Userspace eBPF loader guard
      (`tools/ik_ebpf_single_instance_guard.c`): Apache-2.0, dynamically
      linking system libbpf (LGPL-2.1 / BSD-2-Clause).
    - Known open license-boundary items (HOLD):
      * FIND-002: `harnesses/kunit/r002_5/` integrates MIT-declared
        `atg_open_flags_core.o` into `fs/Makefile` with
        `MODULE_LICENSE("Dual MIT/GPL")`.
      * FIND-006: `core/crates/*/src/ffi_c_bridge.rs` contains
        `extern "C"` and `unsafe` blocks outside
        `#![forbid(unsafe_code)]`.
      * GitHub (155 tracked files verified in `SHA256SUMS.txt`) vs. HF
        mirror (71 files) file counts differ intentionally because
        `harnesses/` (`GPL-2.0-only`) and canonical source trees are not
        bundled into the HF evidence mirror.

2) Ingridge Generation OS
    - Canonical GitHub:
      https://github.com/Yamrail/ingridge-gen-os
      (published commit: 23fdb2e5bc648dfc1f12bced3caddb778891ffd6;
      preserved baseline tag: v0.5.3-rc.1 @
      16db397fc9acff14cb6ef1fbb43b00f6ad0dded4)
    - Read-only HF Mirror:
      https://huggingface.co/datasets/YamRail/ingridge-gen-os
      (synced revision: af5091fe822e2930de455e4dacc733983b283a19)
    - License Intent -- Option 2 (effective R012 RC+, strictly
      non-retroactive; v0.5.2-pre.2 and earlier remain Apache-2.0):
      * `core/yr-gen-supervisor`: AGPL-3.0-only (zero external Cargo
        dependencies; separate commercial option noted in
        COMMERCIAL_LICENSE.md).
      * `crates/`, `prototypes/`, `benchmarks/`, `evidence/`, `docs/`:
        Apache-2.0.
      * Note: GitHub's automated license detector displays only the root
        `LICENSE` (Apache-2.0) and does not surface `core/`
        AGPL-3.0-only.
      * Note: `crates/yr-bandog` (Apache-2.0) is distinct from the
        separate external AGPL-3.0-only repository
        `Yamrail/yr-blind-quarantine-bandog`.
    - Technical separation invariant: `STRICT_ZERO_CROSS_LINK`
      (process/IPC boundary only; 0 Cargo dependencies crossing
      `core/` <-> `crates/` across all 13 manifests). Technical
      separation is NOT claimed as proof of legal independence.

3) Wolverine
    - Canonical GitHub:
      https://github.com/Yamrail/wolverine
      (published commit: 710eba2f3e72be623d7fa55b79653a4b144a11b8;
      preserved baseline tag: v0.5.0-rc.1 @
      4d867848ede17959a25b17c01cbd022aee227673)
    - Read-only HF Mirror:
      https://huggingface.co/datasets/YamRail/wolverine-evidence
      (synced revision: 08d52fd516a530727c08b498061778356ecd8006)
    - License: Official Apache-2.0 full text (11,358 B) restored; SPDX
      headers applied to 20/21 source files (7 Python + 13 Rust).
    - Respect for Mozilla/Gecko: Wolverine acknowledges Mozilla's Gecko
      engine and its contributors as an important source of architectural
      inspiration. No direct incorporation of Gecko source code has been
      confirmed in the current public release. Any identified third-party
      code remains subject to its original copyright and licensing
      requirements.
    - Unresolved provenance (HOLD_EXPLICIT_UNKNOWN / FIND-009):
      `crates/yr-wolverine-web/src/jis_table.rs`
      (SHA-256:
  9bd52dcd8c14e111867688492bd2da7348bf483615ff56a8723fdb7d9371eef6;
      6,962 entries matching 6,879 Python stdlib `euc_jp` + 83 CP932
      ku=13 entries; 6 diffs and 762 missing entries vs. WHATWG
      `index-jis0208.txt`) remains unmodified and excluded from SPDX
      assignment because its original generator script and acquisition
      path are unresolved.

========================================================================
3. TECHNICAL VERIFICATION SCOPE & KNOWN LIMITATIONS
========================================================================

- eBPF hooks (`R002.5`, `R003.5`, `R004`): Strictly `SHADOW_ONLY`
   telemetry observation. They are NOT blocking enforcement points.
- `PQ11_LICENSE_POLICY` (`crates/yr-pub-quarantine`): Status is
   `LIMITED_PASS` (R003 hardening stopped). Known residual gaps remain
   explicitly documented:
   * TOCTOU / build-time object identity requires external immutable
     snapshots + pre/post-build SHA-256 verification (`EXPLICIT_UNKNOWN`).
   * `proc-macro`, `cfg(...)`, and arbitrary `build.rs` code generation
     are not expanded (`EXPLICIT_UNKNOWN`).
   * One low-severity surviving mutant (`M08`, dual-field `license-file`
     check).
   * Note: `tests/r002_structural_verification.rs` uses Unix
     `std::os::unix::fs::symlink` and targets Linux/Unix test
     environments.
- `EXPLICIT_UNKNOWN` register in Ingridge Kern: 8 documented unverified
   regions (including bare-metal PMU, OOM paths, ARM64, live Zone3
   daemon, unprojected `openat2`, `sock_create_kern`, and third-party
   human audit).
- KUnit and eBPF pass/performance counts are intentionally omitted from
   claims here because independent reproduction outside the author's
   environment is pending.

========================================================================
4. SPECIFIC TECHNICAL REVIEW QUESTIONS
========================================================================

We welcome concrete technical criticism and counterexamples on:
1. State-space decomposition and compact LUT parity for `open_flags`
    (`atg_open_flags_core.c`) and RCU policy epoch lifecycle
    (`atg_open_policy_rcu.c`).
2. Failure modes of the dual fail-closed userspace eBPF loader guard
    (`flock` + `bpffs` pin check in
    `tools/ik_ebpf_single_instance_guard.c`).
3. Architectural soundness of process/IPC boundary enforcement in
    `core/yr-gen-supervisor` and blind spots in static Cargo/Rust
    boundary scanners (`yr-pub-quarantine`).
4. Independent reproduction steps or counterexamples for the KUnit/eBPF
    harnesses and `wolverine` circuit-breaker invariants.

Thank you for your time and for the foundational open-source engineering
work in Linux and Mozilla/Gecko that makes this research possible.

-- 
Takehiro Otsu (YamRail)
Independent researcher, Hokkaido, Japan

