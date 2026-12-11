Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797015901;
	b=ZqzExBB11FcXfpzP2IccvCzZh9QbWu5bXZEvbzLZpG6YeNAwswFFSegWTC4+e1OacxoF
	 Ba27S23Nx7Y+NSRjm0nFUUb2txLtuHCr5gETLxyZJus/xV3V7UOC6CvbIke6GuaJWhm9Z
	 QKIKabULz/3KzpDXMhw5FPq/nq0J60N9p+uwSiKnU525PCNeM8P7yVBYvyK4rDcoelY8o
	 WuzuL9r+NmIMT05LVpPLpr7HbacusFsbl7GYzvQVyGKhuI5BJrYwZ7U8e6YvX4XcTZDFm
	 o+bTg6QMSqSzUlos83pW8jGM3/fKA4wvc85ZGU29ZEVVH3HQeE/EZmjokMfgYzHfM+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797015901;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-B4-Tracking:X-Change-Id:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=fp9nIBaijE4BTNWG2DKdPbONggvihsL468lVsUhBeUg=;
	b=1hV/gpj0thkUuagqdZEfr1iXXr6yCbjQLuptoxK22LIefYxz0qGVdkexkytEW1jsoWXY
	 Sun7BFrttlBDHxPNz6maYarlMc9fWAHuV9QgmjcY+hciZbfR1F0KxLB0Ls2o+4kcCP8os
	 Dwazp15OPMSvL9ft7tCGb6UHW+du3w3XIi3EfJUYtClCjFvsPRN52/MLAKXRZT229aiHT
	 Zfc4f8FpzSKYjmE8vUq1zTKeem2RFB43jZZZt3n/clxTmbly002wT9Xg5zEWYOWKyjftb
	 R8msrWW6ozGERCVQUZLuMaKgCGSppj70cspSNx9uXRNr+TukLoxtv+y1PzOb1PJyDNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lUlRpJ24;
	arc=none smtp.remote-ip=209.85.218.72
Received: from mail-ej1-f72.google.com (mail-ej1-f72.google.com [209.85.218.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBDF4606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 19:05:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBDF4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lUlRpJ24
Received: by mail-ej1-f72.google.com with SMTP id a640c23a62f3a-c55c62103eeso132462866b.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:05:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797015899; x=1797620699; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fp9nIBaijE4BTNWG2DKdPbONggvihsL468lVsUhBeUg=;
        b=lUlRpJ248G1Eg6CBbIz+stlv0xobskRHpRAbxaAPxAUiUTjRXRhhIxA4JNlcWb2Jbm
         +nCx6rUYAH5sCnz0dLyyK4KByn+i+TjkFvfs3UxCDrfrfjexRM22xmiOlmGOd3UyiacY
         TV0+h4KjKd6l0UQPXOxkVOTD2zshcLEwyGJ5ntNyDzU1cpW9ozcucOwi8ceTm/N8uc8+
         xuybT3Q6BulLwg3WvIj9PqBgvEgjJ9J2A3laMSsU2TM+NPt/PrgNOvQmoVNaaIhtp1EM
         SKhHSo0TIKmbvTVLUN7tKfnITD084Cwx8JufYEpI3Ghtk1kuA9o2zIqA6KeEecG5x0ra
         9Ygw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797015899; x=1797620699;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fp9nIBaijE4BTNWG2DKdPbONggvihsL468lVsUhBeUg=;
        b=XMubceLlgjfpCqrOvWAq2FXt9AV4LdjXFuoTZiHf9EfCflFzQgKMxhvzVWPzzchiC9
         FyCAWNizAsXOWL3WtZ6+pdEtDYpydWmIAINxij4ytZ3cf67Clf7M80tEv9lO5hDYwO43
         CCVtldLLkCBMjWVXQFpboY0on6Y+N0jpepyiUne5FUcdzqQwPKVK4c6UN9/0wkW4ZI1+
         uuGOsVLMLg5Ob4NBDR6LBNwZrHRX1NlK+aTmOVZna1JwSOc0cqtgUBu+FxCHmQTgp9+B
         zXUtk/SG4ZWGZZ+OpCpqHkn3VvMMu4uVdguuNybeuDk5G3j788LSi7X2O8uCv/2d2+Nh
         t8Sw==
X-Forwarded-Encrypted: i=1; AL+hErGjz36RENFb9uZpzVn00n0LvDu9zia9xHvDMNG4oFGG/Y5pD3U4R19kV6TcorlU6qleRTjqVjvkTbBIVt0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEYf+p/vgh6cAOcM6SwU62jc450BQOusYJDD1demlUYLPDFmPVH
	fz2g5DvzmgxnWc6Adu+WPp2D+N44PlDY6ryN39QB7of8eJVzdCJdqFMekVsRyL+WbYJktOMQF7T
	5/Q==
X-Received: from ejgu3.prod.google.com ([2002:a17:906:b03:b0:c55:4c48:680e])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a17:907:3cc3:b0:c51:b3bf:14da
 with SMTP id a640c23a62f3a-c55d11b088amr265329966b.39.1797015898965; Fri, 11
 Dec 2026 11:04:58 -0800 (PST)
Date: Fri, 11 Dec 2026 20:04:52 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAFRJHGsC/02OzQ7CIBAGX6XhLAlLAUtfxfTAz1aJFipoY9L03
 SXtQY/zZTOzKymYAxbSNyvJuIQSUqwAp4a4m4lXpMFXJpxxBRwYvZtiIh3Dh77jnEJJkS6TeTy
 So0K0avRnq40EUgVzxnq3yy/DwRmf79p4HeMv0TdHgHV/gSXjIQZv0THOPQPZL7vbmoLUpWkKr 75RyLoOWlAgdcu9Fq3w9Rmrz+i4Zp2wErVykgzb9gWbzv+c8gAAAA==
X-Change-Id: 20261210-kasan-fix-unpoison-vmalloc-4436fd7b9a51
X-Mailer: b4 0.14.3
Message-ID: <20261211-kasan-fix-unpoison-vmalloc-v1-0-ed7a0adbd1cd@google.com>
Subject: [PATCH 0/5] mm/vmalloc: fix reliance on KASAN when kasan.vmalloc=off
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: Andrey Ryabinin <ryabinin.a.a@gmail.com>, Alexander Potapenko <glider@google.com>, 
	Andrey Konovalov <andreyknvl@gmail.com>, Dmitry Vyukov <dvyukov@google.com>, 
	Vincenzo Frascino <vincenzo.frascino@arm.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Uladzislau Rezki <urezki@gmail.com>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Jeff Xu <jeffxu@chromium.org>, Ryan Roberts <ryan.roberts@arm.com>, kasan-dev@googlegroups.com, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	"=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

(Based on my previous kasan_vrealloc() fix [1] to avoid conflicts)

This series stops __vmalloc_node_range_noprof() from relying on an
incomplete page-clearing KASAN logic when kasan.vmalloc=3Doff, instead
falling back to the regular page allocator.

Patches 1-2 introduce helpers the fix needs, patch 3 is the fix (see its
commit message for the details on the issue) and patches 4-5 are
non-functional follow-up code improvements.

[1]: https://lore.kernel.org/all/20261211-kasan-fix-vrealloc-v1-0-609635090=
743@google.com

---
Pierre-Cl=C3=A9ment Tosi (5):
      kasan: make kasan_vmalloc_enabled() public
      mm/vmalloc: introduce should_skip_vmalloc_kasan()
      mm/vmalloc: fix reliance on KASAN when kasan.vmalloc=3Doff
      kasan: reflect KASAN in kasan_vmalloc_enabled()
      kasan: check kasan_vmalloc_enabled() in hooks

 include/linux/kasan-enabled.h | 18 ++++++++++++++++++
 include/linux/kasan.h         |  8 ++++----
 mm/kasan/common.c             |  2 --
 mm/kasan/hw_tags.c            | 41 +++++++++------------------------------=
--
 mm/kasan/kasan.h              | 13 -------------
 mm/vmalloc.c                  | 12 ++++++++++--
 6 files changed, 41 insertions(+), 53 deletions(-)
---
base-commit: 6e088131615932d9434d443b97ec29084b5e96c5
change-id: 20261210-kasan-fix-unpoison-vmalloc-4436fd7b9a51
prerequisite-change-id: 20261208-kasan-fix-vrealloc-1dbec022d015:v1
prerequisite-patch-id: 82fec4ea623d82ebcf877c56270a2d5107b65508
prerequisite-patch-id: 06285ba09968d5a396a8fdbdd011b07c4b9e7d2d

Best regards,
--=20
Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>

