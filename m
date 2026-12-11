Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797017922;
	b=DAMvoVapb8s2IVTS+irgc4SEjP2ryaR4rEd5B6SeJNby6EMyPO/603mrl4STMUNQwYDi
	 /WobHebiRuKCCxrFrpKrLBFYybEo4URcQQRC7rA0CYxLl4Wz3p4wf+XnbEm/QJ9CPXZl+
	 Xf70uO0qQOw7E1Enw48xqJgfyGiK247Vkyy/9CDk5B7H8QU6P5I/DWKv9TeqvFTawEzcF
	 Qnw6JPwZGZ+/muv45P6z1ZwgDhcbmLvfjM6VGLGGed97UPYF2G9RVRIZDGAjN1f0Sg4bK
	 TRrmDTReoB8X4as6lSgNhppTLdlaYkjAvz2yrSmuv/P0zfphzDA6gGyNo30+azZ1f+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797017922;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-B4-Tracking:X-Change-Id:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=OyWPBm3XJ5FCP7tK3JmwnYuAq9Y6ivV4471sBf49xrY=;
	b=yrYvaCmGWe0Qf17v0MZ5a0KhS4m/JCnoKpJ1v+eI4oCANQGN79RAkqzycpTXdSN6vxWC
	 73FMLmZuitjYmKlR+pF9qbYbOFARzH97apHi+El3arYvml81p2gMi3m+Ph4WCz+CcIRH/
	 ELPgYct3GiqyN7zn301yFMgBfn2nrkFCPmU5olkMHBNVF9Jp1u0Ze6c7ovP3YeJYzBefW
	 kR9eoQpwHNYDqb8AG/J1Y4nK0xvGmirDFDh45fTUZQC+4IlXvTEkJDKZXSw4WFaicBXxf
	 E0D+Ml6XjVwbbnfh6HBr2UCKFh0P9hnNh1v4Cv2tBfDWcaSG34O4ld+io+5EnGgzEZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OeAXu+cz;
	arc=none smtp.remote-ip=209.85.218.70
Received: from mail-ej1-f70.google.com (mail-ej1-f70.google.com [209.85.218.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BF8E606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 19:38:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BF8E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OeAXu+cz
Received: by mail-ej1-f70.google.com with SMTP id a640c23a62f3a-c554260764aso113217566b.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:38:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797017921; x=1797622721; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=OyWPBm3XJ5FCP7tK3JmwnYuAq9Y6ivV4471sBf49xrY=;
        b=OeAXu+cz87ogUuRRpxcexI5vQPc5sT64J/LePStzu3V39pcNS4bL+BTRgNX43vKnAF
         CpzXy4IRwn49KWgt53Bn1z0xJC+V95Gp0bNL4jfuK80D0dZoTuBNKj8O9TS6oHTE75Sq
         1EY7SC8e781KTvpaZUyYpqUrjJ6MwGQ+fCCRD8RV3D0GIej6RDfvtqhQuvEfufu9/eg+
         p657ThYv5bWNiZCfc9g5Iu91gcKFRV+zVEs5gXZCJ11BFCm5D45k0swsly9KOuC8zUTe
         zqzib2fdbK+/iGoOa/8SXVOvSk/0wMnL4J10tEN+AQOfBsbG8TNgsiySFxtM5MozGSHm
         1i5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797017921; x=1797622721;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OyWPBm3XJ5FCP7tK3JmwnYuAq9Y6ivV4471sBf49xrY=;
        b=SXPqchqyRGM4LJg30bPHdE1ZVX2LQB2eBPdoNL+Xf/zn49FPoVKYyQRvVr8JoHNNva
         zlVnEMzqC0yqerqO8vTI3UePqnSbcsoEt0faGHAR/Fgl0nXTU7zVkhpr0yaBToAPt7rw
         Xft9votusSQkbfTyT2HtCvS5bRFtP6brVveG2Gn9tZ7U2G3sKhayv1P276P6enWiHx9i
         GiWhlKqabj26163JxOHHXUD++cX84o+qLAGh6jnPZXr/DloP5xQ18RTrASVGB0oZB54E
         sWurNmIpzJHewvFtT38SX2sPOIby/3j3ARYamHRiMNCWoDEqrxSkgsaF3kGbxC/82QK9
         a+sw==
X-Forwarded-Encrypted: i=1; AL+hErHwHm6jcRAXShbo4TmAPf4gtJ1pSTRiciIdcY/ku2n7pNBoar1qAarpdt7Pyxmk+7FFjM7NGzgPHslMbHU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+3c9vdh9Y7wDkT3xXpGu9g8/Rc5y33ML403bnya7SLpOoLRNu3
	Tw+uaoEdHqFgueCb3ryXRr+xhdZU+ANP5G0a2Qw6oJCyPk9d9sS7LGMNBgYoYK594kjk0E4QSZr
	fSQ==
X-Received: from ejhf15.prod.google.com ([2002:a17:906:2c4f:b0:c54:df32:4cee])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a17:907:940f:b0:c52:5860:b90a
 with SMTP id a640c23a62f3a-c55d153be36mr277195466b.49.1797017920445; Fri, 11
 Dec 2026 11:38:40 -0800 (PST)
Date: Fri, 11 Dec 2026 20:38:27 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-B4-Tracking: v=1; b=H4sIADNRHGsC/y2MSw6CQBAFr0J6bSfDYPBzFeOC0G+0FwzYA4aEc
 Hc76rLeS9VGBaYodK02Mry16Jgd6kNF/bPLD7CKM8UQ2zqGMw8DC2SZ/Mg685g5GcDNUVKHVk5 NuJDLkyHp+g3f7j82vBbvz/9x3z91WWmlfQAAAA==
X-Change-Id: 20261208-mm-dedupe-init-on-free-34dfae6d7309
X-Mailer: b4 0.14.3
Message-ID: <20261211-mm-dedupe-init-on-free-v1-0-5cbb12ae5325@google.com>
Subject: [PATCH 0/2] mm: Skip zeroing user folios under init_on_free=1
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>
Cc: Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Alexander Potapenko <glider@google.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Barry Song <baohua@kernel.org>, Geert Uytterhoeven <geert+renesas@glider.be>, 
	Hugh Dickins <hughd@google.com>, Kees Cook <kees@kernel.org>, Kiryl Shutsemau <kas@kernel.org>, 
	Lance Yang <lance.yang@linux.dev>, "Liam R. Howlett" <liam@infradead.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, Matthew Wilcox <willy@infradead.org>, 
	"Michael S. Tsirkin" <mst@redhat.com>, Michal Hocko <mhocko@suse.com>, Mike Rapoport <rppt@kernel.org>, 
	Samridh <samridh@modal.com>, Usama Arif <usama.arif@linux.dev>, 
	Vlastimil Babka <vbabka@kernel.org>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	"=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

(Based on mm-core/for-next @ commit 5c05274b2f45)

This series removes the unnecessary zeroing of multi-page allocations
(and on some architectures order-0 ones) under init_on_free=3D1.

As a motivation, running on Google Pixels with Tensor G3 through G6,
booted with init_on_alloc=3D0 init_on_free=3D1, and following

- for 64KB (THPFS=3D/sys/kernel/mm/transparent_hugepage):

      echo never  > $THPFS/enabled
      for f in $THPFS/hugepages-*kB/enabled; do
          echo never > "$f"
      done
      echo always > $THPFS/hugepages-64kB/enabled

- for 2MB:

      for f in $THPFS/hugepages-*kB/enabled; do
          echo never > "$f"
      done
      echo inherit > $THPFS/hugepages-2048kB/enabled
      echo always  > $THPFS/enabled
      echo always  > $THPFS/defrag

I measure the pinned runs of

    # 'populate-only' introduced by [1]
    perf bench -f simple mem mmap -f populate-only -s $SZ -l $LOOPS

with SZ=3D2MB, LOOPS=3D200 warm and SZ=3D128MB, LOOPS=3D1 cold, measuring m=
ostly
the duration of mmap(MAP_POPULATE), giving the following speedups to
mTHP and PMD THP on arm64 under init_on_free=3D1:

                           64 KiB                     2 MiB
                  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D   =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D
  [SoC:CPU]Model     warm         cold          warm         cold
  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D   =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
  [G3:3]A510      1.31-1.34x   1.33-1.35x    2.35-2.38x   2.89-2.93x
  [G4:3]A520      1.23-1.27x   1.27-1.28x    2.60-2.76x   2.85-2.90x
  [G5:1]A520      1.28-1.31x   1.26-1.28x    2.27-2.51x   2.55-2.62x
  [G3:7]A715      1.38-1.40x   1.76-1.78x    2.82-2.88x   5.94-6.02x
  [G4:6]A720      1.41-1.43x   1.63-1.65x    2.86-2.94x   5.12-5.19x
  [G5:4]A725      1.45-1.46x   1.74-1.80x    2.32-2.40x   4.69-4.95x
  [G5:6]A725      1.45-1.46x   1.72-1.76x    2.60-2.65x   5.68-5.81x
  [G6:1]C1-Pro    1.44-1.45x   1.61-1.64x    2.97-3.01x   5.44-5.49x
  [G6:5]C1-Pro    1.44-1.45x   1.63-1.67x    2.73-2.77x   5.40-5.46x
  [G3:8]X3        1.64-1.66x   2.34-2.38x    3.30-3.44x   8.09-8.36x
  [G4:7]X4        1.22-1.28x   2.28-2.30x    3.67-3.92x   7.54-7.74x
  [G5:7]X4        1.44-1.47x   2.80-2.82x    2.94-3.28x   7.49-7.62x
  [G6:6]C1-Ultra  1.40-1.41x   1.90-1.91x    3.26-3.34x   8.18-8.29x
  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D   =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D

This was captured using a backport of this series to 6.12 (i.e. guarding
folio_zero_user() with !want_init_on_free()) since it's the only kernel
all DUTs currently support, unfortunately.

[1]: https://lore.kernel.org/all/20261201-perf-populate-only-v1-1-5053b83e6=
45c@google.com

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
Pierre-Cl=C3=A9ment Tosi (2):
      mm: Fix user_alloc_needs_zeroing() comment & flow
      mm: Skip zeroing user folios under init_on_free=3D1

 include/linux/mm.h | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)
---
base-commit: 5c05274b2f45e48d714ffe012533f104d3d67d5f
change-id: 20261208-mm-dedupe-init-on-free-34dfae6d7309

Best regards,
--=20
Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>

