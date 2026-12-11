Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797020651;
	b=eaS4wP1UGVHubROvmovq9qS2bkHqppvq+M8zXXlxWjz5a5BmXLaqZfy9skmdrA4HSbRn
	 C/oD9/kYAnjBhrwVwCFZBvsKqWkMBN1hROioNADKq+cfotqBl1MllIxZmgjCR8KBsXZ1+
	 dIC8679yLyMKqhxEHxotfRzElLR7vliLm5C50MKCbQwOfey0R21roH2Za8ATvFsf4Tq6O
	 SnfPPEV752MdpaUtr6aqO16WFqvaaPR3nQ7DTiUyrMYoDj2rsQu2dEoNciI9jJzYZoe73
	 dCtxB7lBCrFOMzOQKFYQficmu1pBRVMAqoipKIqiZRjbQNqP6K7o18iJI5WoF58X9kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797020651;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-B4-Tracking:X-Change-Id:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=UOKsw4sG9utMI4PeR1WmHVzSYzr3bzC87ZWifQJ671o=;
	b=2S/n5AaAP2p1FySzqGiR/4Ri+2QHFIHH35H2DbZPoJNyC1r8j0HNVgRPqobanADgdkzc
	 Bm1n38Y+nDKe058+yiHpk5jy4yNaaNTJ+4NmCDrgCP6REIOw5l7erI2n2n8fxT4mzRHr8
	 VUAFVXEvCDl0m0hS0eA4P8NZFgOlA7YVZ4/uThFDAfovpg7uk1ROIyezcJgeQxuYpk0jv
	 b1UoFQOwETwsy/WtVf/qKJ+2V1tXwmptqCLthZabT7hhpHeWjExHGF2k68R+raRVHrtec
	 vw02Jfnlhxl2rIR12iUOKLaofxcHiw5rUOpB3Bs+8ivKZA22LlQWB5RnKkheRHf4e3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LSlK6JRf;
	arc=none smtp.remote-ip=209.85.218.71
Received: from mail-ej1-f71.google.com (mail-ej1-f71.google.com [209.85.218.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE369606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 20:24:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE369606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LSlK6JRf
Received: by mail-ej1-f71.google.com with SMTP id a640c23a62f3a-c5276e8e301so75570866b.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 12:24:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797020649; x=1797625449; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=UOKsw4sG9utMI4PeR1WmHVzSYzr3bzC87ZWifQJ671o=;
        b=LSlK6JRfuUj724Z6J8idvdsKS8aT3g0Krty+HkyrV054v4dcM3CWTqw71YNgGx5b0C
         pswEVWWdtB4LpZnljxOFLmqPELQs/HUMR5v4pF2HEcxrq2bvd4nWk19pRf/RxcSBkeF7
         5UEdMHRcFGG5l0854vUM7fdMlzfsZmf1PWJINpj1vear9JhvuSlTa+n95jI2shXrCULZ
         LTHRbl30Hpqe1vR/1QKGzFPYvGX4C9QVRSVqknfhi52tIsDpnJHKwc6cYLlkLpXBmPxR
         39+GD5jf9wsgecYksJ8YzEWCKAWd+3ZnLoOsCmMOBD2J8pJyky1yFVBtJIj18op05W04
         1Y5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797020649; x=1797625449;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UOKsw4sG9utMI4PeR1WmHVzSYzr3bzC87ZWifQJ671o=;
        b=bkGdIuUcaA2hTTdw0tF07Yn+NDsNfkuvFakrlJ6VEemaeMVdX14kCrhJTkBCchLtv8
         WZgRZ8GnUpyU6gfq3PFw1xatwa9NSa4K2vrfBGVJgd7TAmQJ5iI3Xh0arFC8Mis1LDOz
         bMds1XuALbLBMVpTGrjDQbVbgIOCS3YP8R3aFQJiCaRxdgwtoQuepgN1mLUbteBT9Lie
         Dip9d9JL9KWOMfgpBvKEpHFjbVgGZ/MG6jNH8wPq1vpd4ZRPukzIiM3OqE1q/0144yAk
         YzSzjgkV/JrEAGomc6LIiD6+wZc0pm4YC/0DFaANdSwBDHKRduUOk3iXAIkmUslB6+u+
         +Jbg==
X-Forwarded-Encrypted: i=1; AL+hErEotWxrmGAXA3zFWia5aViCw4xQQvLkGDfRforTO/d6E72UMfxsve5oiyLrv8c5x8h4hSCZ+sCfbrvXcV4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHig1Fq6EjuqZpv785dr1j14da6URoSbKh1Uj9lCXag8fpDcNFX
	VUfD+lqhNXGv2NbvL0QjB/SmbbOjiBlAg0f2+wfQN4w+Eh1kA2D8r6wQyCWZezWptB90/a9IsWg
	bKg==
X-Received: from ejbhb8.prod.google.com ([2002:a17:906:b888:b0:c55:9021:cc3d])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a17:907:80d:b0:c55:7123:77e3
 with SMTP id a640c23a62f3a-c55d1130236mr327826766b.22.1797020649112; Fri, 11
 Dec 2026 12:24:09 -0800 (PST)
Date: Fri, 11 Dec 2026 21:20:45 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAB5bHGsC/02O0WrEIBBFfyX43AHHxCTmV8o+6Dg2QrKxapfCs
 v9eyS5sH8+Fc7h3UThHLmLp7iLzLZZ4XBvgRydotdcvhugbCyXViErOsFcGZyutUNcEdtsOAjk
 PKpDRGIIRzUyZQ/w9q5+XJ2f+/mnx+hzf7aU7y6jMWU62rTZFCGrWVuMQ0PrlhuL/n5ejJL6dl
 bfEuYAPo/NGT67JL8/ZwkDHvse6dBIVD44kct8bO2pPE2mDMzrNwfW9wwk9KhKXx+MP34oJAB0 BAAA=
X-Change-Id: 20261208-mte-batch-thp-alloc-0842fc951ff9
X-Mailer: b4 0.14.3
Message-ID: <20261211-mte-batch-thp-alloc-v1-0-96b812f08912@google.com>
Subject: [PATCH 0/2] arm64: Batch MTE tagging on multi-page allocations
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>, David Hildenbrand <david@kernel.org>, Ryan Roberts <ryan.roberts@arm.com>
Cc: Mark Rutland <mark.rutland@arm.com>, Vincenzo Frascino <vincenzo.frascino@arm.com>, 
	Andrey Konovalov <andreyknvl@gmail.com>, Steven Price <steven.price@arm.com>, 
	Anshuman Khandual <anshuman.khandual@arm.com>, Dev Jain <dev.jain@arm.com>, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

(Based on my MTE page tagging helper APIs [1])

During the allocation of multi-page PROT_MTE folios with __GFP_ZEROTAGS,
such as enabled by [2] for anonymous (m)THP faults, post_alloc_hook()
invokes tag_clear_highpages(), which currently iterates one order-0 page
at a time: locking each page (try_page_mte_tagging()), clearing its tags
(and optionally its data), and immediately unlocking it with a barrier
(set_page_mte_tagged()).

As detailed in [2] and illustrated below, the constant interruption of
the multi-page pass with accesses and barriers leads to a heavy loss of
performance over an uninterrupted pass.

Since tag_clear_highpages() operates on newly allocated pages that are
not yet shared, this series batches the three phases across the full
range: lock all pages, tag (and optionally clear data) in one contiguous
pass, and finalize all pages with a single smp_wmb().

Future series will propose extending this approach to tag sync-ing and
KVM. As those deal with pages that can be accessed concurrently, I am
expecting them to be more contentious since they will increase the worst
case time spent spinning on the accessed page. For now, focus on the
straightforward case.

# Performance Gains

Measured on Google Tensor G3 through G6 (android16-6.12 with [1] and
[2] backported) using the same THP sysfs configuration, CPU/frequency
pinning, and workload as [2]:

    # '--prot' introduced by [3] and 'populate-only' by [4]
    taskset -c $CPU perf bench -f simple mem mmap -f populate-only \
        --prot read,write,mte -s $SZ -l $LOOPS

with SZ=3D2MB, LOOPS=3D200 warm and SZ=3D128MB, LOOPS=3D1 cold.

For good measure, I used order-0 allocations as a control group and they
remained flat across all configurations.

## Default (init_on_alloc=3D0 init_on_free=3D0)

With init_on_free=3D0, tag_clear_highpages() calls mte_clear_highpages().

Speedups of this series combined with [2]:

                           64 KiB                      2 MiB
                  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D   =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D
  [SoC:CPU]Model     warm         cold          warm         cold
  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D   =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
  [G3:3]A510       1.54-1.58x   1.76-1.80x    2.62-2.69x   2.99-3.02x
  [G4:3]A520       1.69-1.73x   2.01-2.06x    2.70-2.76x   2.85-2.88x
  [G5:1]A520       1.64-1.71x   2.01-2.05x    2.39-2.44x   2.61-2.68x
  [G3:7]A715       1.60-1.65x   2.44-2.63x    2.49-2.72x   3.44-3.59x
  [G4:6]A720       1.76-1.77x   2.67-2.69x    1.75-1.78x   3.58-3.71x
  [G5:4]A725       1.78-1.82x   3.03-3.05x    1.77-1.81x   2.73-2.93x
  [G5:6]A725       1.80-1.82x   2.98-3.15x    1.77-1.81x   2.82-3.07x
  [G6:1]C1-Pro     1.84-1.87x   4.41-4.44x    2.19-2.21x   6.30-6.32x
  [G6:5]C1-Pro     1.89-1.96x   4.83-4.88x    2.33-2.36x   6.48-6.66x
  [G3:8]X3         1.70-1.94x   4.48-5.15x    2.18-2.30x   3.75-3.81x
  [G4:7]X4         2.00-2.08x   2.77-2.95x    2.62-2.72x   4.01-4.11x
  [G5:7]X4         1.94-1.98x   2.69-2.90x    2.64-2.70x   2.78-3.19x
  [G6:6]C1-Ultra   1.71-1.76x       ~         2.43-2.52x   3.71-3.81x
  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D   =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D

Note that the regressions observed in [2] (e.g. C1-Ultra 2 MiB cold or
Cortex-X3 2 MiB warm) are completely gone, shown to be artifacts of the
unnecessary interruptions.

For reference, speedups of this series alone on top of [2]:

                           64 KiB                      2 MiB
                  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D   =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D
  [SoC:CPU]Model     warm         cold          warm         cold
  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D   =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
  [G3:3]A510       1.04-1.08x   1.03-1.05x    1.27-1.33x   1.30-1.31x
  [G4:3]A520       1.05-1.08x   1.03-1.04x    1.25-1.33x   1.24-1.26x
  [G5:1]A520       1.03-1.06x   1.06-1.07x    1.12-1.16x   1.14-1.19x
  [G3:7]A715       0.98-1.12x   0.94-1.08x    0.99-1.13x   0.97-1.01x
  [G4:6]A720         1.09x      0.97-0.98x    1.14-1.15x   1.06-1.10x
  [G5:4]A725       1.08-1.10x   1.04-1.05x    1.13-1.16x   0.93-1.01x
  [G5:6]A725       1.09-1.10x   1.01-1.07x    1.12-1.17x   0.93-1.01x
  [G6:1]C1-Pro     1.06-1.07x   1.23-1.33x    1.07-1.09x   1.29-1.36x
  [G6:5]C1-Pro     1.07-1.09x   1.24-1.34x    1.11-1.12x   1.28-1.36x
  [G3:8]X3         1.31-1.55x   1.73-1.96x    2.49-2.69x   2.40-2.57x
  [G4:7]X4         1.31-1.35x   2.07-2.16x    1.22-1.25x   2.79-2.83x
  [G5:7]X4         1.26-1.32x   1.83-1.93x    1.42-1.46x   2.15-2.48x
  [G6:6]C1-Ultra   1.15-1.18x   1.67-1.68x    1.40-1.44x   6.11-6.24x
  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D   =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D

## Tag-Only Path (init_on_alloc=3D0 init_on_free=3D1)

With init_on_free=3D1, tag_clear_highpages() calls mte_tag_highpages(),
which currently uses STGM.

Speedups of this series combined with [2]:

                           64 KiB                      2 MiB
                  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D   =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D
  [SoC:CPU]Model     warm         cold          warm         cold
  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D   =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
  [G3:3]A510       0.96-0.98x       ~         0.81-0.87x   0.98-0.99x
  [G4:3]A520       0.99-1.04x     0.96x       0.89-0.94x   0.96-0.97x
  [G5:1]A520           ~        0.95-0.96x        ~        0.96-0.97x
  [G3:7]A715       0.92-0.99x   1.14-1.21x    0.71-0.86x   1.05-1.11x
  [G4:6]A720       0.97-0.98x   1.31-1.32x    0.93-1.00x   1.43-1.45x
  [G5:4]A725           ~        1.28-1.30x        ~        1.38-1.41x
  [G5:6]A725       0.99-1.04x   1.30-1.31x    1.01-1.02x   1.41-1.42x
  [G6:1]C1-Pro     1.12-1.19x   1.44-1.45x    1.11-1.15x   1.55-1.57x
  [G6:5]C1-Pro     1.16-1.33x   1.46-1.47x    1.22-1.26x   1.55-1.59x
  [G3:8]X3         0.90-1.00x   1.11-1.15x    0.88-1.01x   1.03-1.05x
  [G4:7]X4         1.21-1.23x   1.44-1.46x    1.00-1.05x   1.87-1.91x
  [G5:7]X4         1.29-1.35x   1.52-1.54x        ~        1.98-2.01x
  [G6:6]C1-Ultra   1.18-1.23x   2.31-2.33x      0.95x      2.40-2.50x
  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D   =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D

To get numbers more representative of the final result I am aiming for,
I also measured with both the baseline kernel and kernel under test
including my patches (on top of [5]) teaching mte_tag_highpages() to use
DC GVA instead of STGM.

As shown in [6], this is due to STGM does not taking proper advantage of
the DSU and cache integration on early LITTLE cores, like DC GVA does.

Speedups of [2], this series, and DC GVA against baseline with DC GVA:

                           64 KiB                      2 MiB
                  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D   =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D
  [SoC:CPU]Model     warm         cold          warm         cold
  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D   =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
  [G3:3]A510       1.00-1.04x   1.03-1.06x    1.10-1.12x   1.11-1.12x
  [G4:3]A520       1.05-1.06x   1.09-1.11x    1.09-1.20x   1.21-1.23x
  [G5:1]A520       1.03-1.08x   1.11-1.14x    1.10-1.13x   1.27-1.33x
  [G3:7]A715       0.83-1.14x   1.12-1.27x    0.77-0.88x   1.06-1.16x
  [G4:6]A720       0.98-0.99x   1.30-1.32x        ~        1.43-1.48x
  [G5:4]A725           ~        1.29-1.30x    1.01-1.02x   1.41-1.43x
  [G5:6]A725           ~        1.29-1.31x    1.00-1.04x   1.41-1.45x
  [G6:1]C1-Pro     1.15-1.26x     1.44x       1.15-1.18x   1.57-1.58x
  [G6:5]C1-Pro     1.21-1.53x     1.46x       1.27-1.32x   1.58-1.60x
  [G3:8]X3         0.91-1.12x   1.01-1.07x    0.88-1.02x   1.00-1.09x
  [G4:7]X4         1.19-1.22x   1.46-1.47x    1.02-1.06x   1.87-1.90x
  [G5:7]X4         1.26-1.36x   1.49-1.50x        ~        1.95-2.00x
  [G6:6]C1-Ultra   1.09-1.15x   2.37-2.41x    0.97-0.98x   2.45-2.52x
  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D   =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D

[1]: https://lore.kernel.org/r/20261201-mte-page-helpers-v1-0-5aab4a7a7ebc@=
google.com
[2]: https://lore.kernel.org/all/20261211-mm-zero-thp-tags-with-data-v1-0-7=
503207c0d31@google.com
[3]: https://lore.kernel.org/all/20261201-perf-prot-mte-v1-0-4dc4e1da7460@g=
oogle.com
[4]: https://lore.kernel.org/all/20261201-perf-populate-only-v1-1-5053b83e6=
45c@google.com
[5]: https://lore.kernel.org/r/20261201-mte-page-optim-v1-0-322b9e4096c7@go=
ogle.com
[6]: https://lore.kernel.org/all/20261211-mte-page-dc-gva-v1-1-bd3ae7e5274d=
@google.com

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
Pierre-Cl=C3=A9ment Tosi (2):
      arm64: Add helper for batch-unlocking of MTE pages
      arm64: Batch tagging in tag_clear_highpages()

 arch/arm64/include/asm/mte.h | 17 ++++++++++++++---
 arch/arm64/mm/fault.c        | 18 ++++++++++--------
 2 files changed, 24 insertions(+), 11 deletions(-)
---
base-commit: 012e4bc01e339a65dc7c59181b5efb33b171d12c
change-id: 20261208-mte-batch-thp-alloc-0842fc951ff9
prerequisite-change-id: 20261129-mte-page-api-f285a514f1ad:v1
prerequisite-patch-id: fc2943d14606f01e9594700b3b8e616a4e66d1d7
prerequisite-patch-id: 87fc04e73de4eaf7d0d5ab4be5718e362dc47409
prerequisite-patch-id: 0925d5cf3e744a9d6a71462a7198cfea73bb737c
prerequisite-patch-id: 1ef6c57e30b209f30577f98d8e289e77977964ed
prerequisite-change-id: 20261201-mte-page-helpers-df6bd957ba51:v1
prerequisite-patch-id: fc2943d14606f01e9594700b3b8e616a4e66d1d7
prerequisite-patch-id: 87fc04e73de4eaf7d0d5ab4be5718e362dc47409
prerequisite-patch-id: 0925d5cf3e744a9d6a71462a7198cfea73bb737c
prerequisite-patch-id: 1ef6c57e30b209f30577f98d8e289e77977964ed
prerequisite-patch-id: ac81e5ddbba72ec8ea464c767aedc522426b62c2
prerequisite-patch-id: 1b3139b0bad170d61d8967218baf6ece07710e20
prerequisite-patch-id: 3a8504e0a14189c4ee1c580b96449657f809d78b

Best regards,
--=20
Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>

