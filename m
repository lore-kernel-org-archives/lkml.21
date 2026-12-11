Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797017654;
	b=n//MuHu7OQu6c1b985UPn2/aBesWq12906ZOHzi6HKYUxHKEH5E3Lms7HeZeMqe9oDba
	 M1NjaecT1XgEGDCIHtoskLEsPR5BmjQYtIToKIYbULGVAivL2C8NPT2yZt/TMQ9+naxSX
	 3qqTDMTMP8VKVkOL0lNnONYCEzdGKAjHvZNsApXruhcmHIeTH2oZpvUBn9IZRwZvRERxE
	 c9MpW5ov1fEBY5V75bcpyJaPhedRY3xi8pbL7gRuIvhgRDlGBrhpDd4tk42+AUKcaIG72
	 vj9iMvUqsOulimGI6GR/aYMALsrJX16mO6+qiROJTjTNRWqnvvzwnRmZWxTjgYvI+3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797017654;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-B4-Tracking:X-Change-Id:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=fbBH24Mi3oBOQde3ueanuouRpDDIfFAJUw3XQQUPbA0=;
	b=LKPXQTqf8ZHOiIWTTSZaze4zdTXVIbKpTfhjqtdmu4saR4zEIf/U8dtNRzYJBspOEQhf
	 XtViZDpU6psvlJfbKxNUHje8SQK8qbWgFmW2KCUVEuN10n49HUTzzbjw58GESIkQe0Z5L
	 0hb3RjL4q+Y5SIrA4dbG2YN1uThZQtOx1W89UyU1t9lqUFCHqmRC//eV5PArfVQ1pFL4E
	 9KghVvGOpFIauXebaW/gr1oWWMXRcDDPuj0FMda46PBFe483h9+ahOKtSwymn9VeGXmFj
	 oPCea6sq9S4qe6qEsVVF3cW/vr2+WAVuwaY7cSjyZ5nyGq1rAnsc5mw9QSULpUrdJZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ISRkcwzi;
	arc=none smtp.remote-ip=209.85.218.69
Received: from mail-ej1-f69.google.com (mail-ej1-f69.google.com [209.85.218.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1996606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 19:34:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1996606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ISRkcwzi
Received: by mail-ej1-f69.google.com with SMTP id a640c23a62f3a-c526d54addaso95484266b.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:34:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797017652; x=1797622452; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fbBH24Mi3oBOQde3ueanuouRpDDIfFAJUw3XQQUPbA0=;
        b=ISRkcwzilkGEottBHycDuuW4Z2yKO8i7tTBgedYmvVyLnv9QPgYp+5stRBMAIHYqKo
         uV7zYIyUsxIQXSgML2IP2jmRU6eK6LRCi2vtD30UIGiUBZVir1FkPpEUVYECoSD/VoL9
         ml5nwj+7BCotoz2cnWoBgInmcKyhbzoW4ShQbw7vc6A3EQZKQRrm1h3cFXDC8hyMpZFx
         oyB0ejO3bZ/86zRyxArogAuwcOETzfsTjDSU52vfIGXGPZ5KB2huu6K0BXx6j8gFa6Bo
         31zdxZDdZC/ESJTS7rizkcG7i7qH84YEeQypgoo3jXB28z5tLG2zYLbM0M8mfdmpOUWY
         BjrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797017652; x=1797622452;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fbBH24Mi3oBOQde3ueanuouRpDDIfFAJUw3XQQUPbA0=;
        b=VOvPL/yV5K4O+8sC8zaJcgr1yjOgS6RqOY9Y+3kQZFB8iw7VGw2sevu+LX2rzB5uPt
         o4aGGKqP7N8iIDTcmB2sIqTAWgF6EHQfjbfAyQq6fhU8F62RfB5uBnnkrqTJqCDpVwtv
         jWl/Ee1gStp2GWsFMmqXfbBgq7hduGz4h8tgyS6zd11J3Vfdg2Sz7OLpvBa2C+P1XVDf
         SCKGYTxPQm2yrnNgRhLNdfEDvTBEM3CiTPD71CH0TG6RyayrswN/FkNtEHiFSRl40SWy
         x2VsxTTCkhlctkIntGeXP2AKzgWLPfTMmVTvuCBEYnvcBdPb5nlRB/k8C9nW6w9gGqUs
         bA4Q==
X-Forwarded-Encrypted: i=1; AL+hErHlUa7/PmeJ7cvEqQFL2aK5Wz/0XdRlWtYO81uFBBggS9D/N0cBewwSa9DMbv7x0+nCnBiHS+DtqMTqmV8=@vger.kernel.org
X-Gm-Message-State: AB4q+uG7OpcvV52gk58MkiyhHb+qXuuU8EKWeOOu1cdLfELUkb4AvnNg
	yJKNGmiNvWry4ZWZo9nOWRVVvpKKrCnv1kjZ/ZCdcfMxPQQovdozv+i6UMRezJtyQOAMC3l8VrO
	Gcw==
X-Received: from edgi7-n2.prod.google.com ([2002:a05:6402:a587:20b0:6bc:d7bd:b545])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6402:2420:b0:6b8:a2d3:afe
 with SMTP id 4fb4d7f45d1cf-6c16db2d43amr2297805a12.40.1797017651935; Fri, 11
 Dec 2026 11:34:11 -0800 (PST)
Date: Fri, 11 Dec 2026 20:33:53 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-B4-Tracking: v=1; b=H4sIACBQHGsC/32MSwqDMBQAryJZN5AXNdpcpbjI52mziKZJKgXx7
 g1a6KLQ5QzMbCRhdJiIrDYScXXJLXMBuFTE3NU8IXW2MOGMCwB+pT4jDap4a+i0KiqM7bTpR+w
 BSKlCxNG9juNtODni41nG+ZTfr6x+ryo4OvK+VS00Iygr1+P6t1lCdp5qIUTdaaYb3n0qrRJSs 3jvsqwYcGy0YYB1TYZ9fwMHsbNf+wAAAA==
X-Change-Id: 20261129-mte-page-dc-gva-6cd7bc8fe811
X-Mailer: b4 0.14.3
Message-ID: <20261211-mte-page-dc-gva-v1-1-bd3ae7e5274d@google.com>
Subject: [PATCH] arm64: Use DC GVA in mte_tag_pages()
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>, Ryan Roberts <ryan.roberts@arm.com>, 
	David Hildenbrand <david@kernel.org>, Dev Jain <dev.jain@arm.com>, 
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	"=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

On LITTLE CPUs, such as the Cortex-A510/A520, STGM doesn't seem to be as
capable of taking advantage of the DSU as DC GVA. Other cores found in
the Google Tensors G3 through G6, seem to treat STGM and DC GVA in very
similar ways so the throughput is roughly similar.

With a micro-benchmark of single-page tag clearing on Cortex-A5xx, I
measure a speedup (function return time, no DSB) in mte_tag_page() of
~2.5-2.8x when caches are warm and, when cold, 1.35x on A510 (G3), ~7.1x
on A520 (G4) and ~35x on A520 (G5). The massive gains come from the fact
that the G5:A520 makes STGM miss on L1 access while DC GVA skips to L2.

However, for related reasons, DC GVA on those cores is much more
impacted by barriers than STGM. As (m)THP relies heavily on smp_wmb(),
this change alone could have a negative impact on (m)THP faults. But
since other changes are simultaneously removing those barriers, moving
to DC GVA becomes a clear long-term win. And as the potential regression
would only be temporary and only localised to those LITTLE cores, it
should not be a big concern if we don't land them exactly at the same
time.

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
Based on my MTE page-tagging API generalization [1] and optimization
series [2].

[1]: https://lore.kernel.org/r/20261201-mte-page-api-v1-0-5e38d19462ea@goog=
le.com
[2]: https://lore.kernel.org/r/20261201-mte-page-optim-v1-0-322b9e4096c7@go=
ogle.com
---
 arch/arm64/include/asm/mte-tagging.h |  9 +++++++--
 arch/arm64/lib/mte.S                 | 11 +++++++++++
 2 files changed, 18 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/include/asm/mte-tagging.h b/arch/arm64/include/asm/=
mte-tagging.h
index eb93e4c44db6..ab4966c5c130 100644
--- a/arch/arm64/include/asm/mte-tagging.h
+++ b/arch/arm64/include/asm/mte-tagging.h
@@ -14,12 +14,17 @@
 #ifdef CONFIG_ARM64_MTE
=20
 void __mte_tag_pages(void *p, unsigned long n, u64 t);
+void __mte_tag_pages_dc(void *p, unsigned long n);
 static __always_inline void mte_tag_pages(void *addr, unsigned long npages=
,
 					  u8 tag)
 {
-	u64 tags =3D 0x1111111111111111ULL * tag;
+	if (alternative_has_cap_likely(ARM64_HAS_DC_ZVA)) {
+		__mte_tag_pages_dc(mte_tagged(addr, tag), npages);
+	} else {
+		u64 tags =3D 0x1111111111111111ULL * tag;
=20
-	__mte_tag_pages(addr, npages, tags);
+		__mte_tag_pages(addr, npages, tags);
+	}
 }
=20
 void __mte_tag_clear_pages(void *p, unsigned long n, u64 t);
diff --git a/arch/arm64/lib/mte.S b/arch/arm64/lib/mte.S
index 962a8f4eb63c..87cb0a584d32 100644
--- a/arch/arm64/lib/mte.S
+++ b/arch/arm64/lib/mte.S
@@ -82,6 +82,17 @@ SYM_FUNC_START(__mte_tag_clear_pages)
 	blk_ops	stzgm, x2, x0, x1, x5, x6
 SYM_FUNC_END(__mte_tag_clear_pages)
=20
+/*
+ * Tag a page-aligned region (requires DCZID_EL0.DZP=3D0).
+ *	x0 - region start (pre-tagged)
+ *	x1 - number of pages
+ */
+	.p2align L1_CACHE_SHIFT
+SYM_FUNC_START(__mte_tag_pages_dc)
+	dczid_bs x5, x6
+	blk_ops	dc, gva, x0, x1, x5, x6
+SYM_FUNC_END(__mte_tag_pages_dc)
+
 /*
  * Tag a page-aligned region and clear its data (requires DCZID_EL0.DZP=3D=
0).
  *	x0 - region start (pre-tagged)

---
base-commit: 012e4bc01e339a65dc7c59181b5efb33b171d12c
change-id: 20261129-mte-page-dc-gva-6cd7bc8fe811
prerequisite-change-id: 20261129-mte-page-api-f285a514f1ad:v1
prerequisite-patch-id: fc2943d14606f01e9594700b3b8e616a4e66d1d7
prerequisite-patch-id: 87fc04e73de4eaf7d0d5ab4be5718e362dc47409
prerequisite-patch-id: 0925d5cf3e744a9d6a71462a7198cfea73bb737c
prerequisite-patch-id: 1ef6c57e30b209f30577f98d8e289e77977964ed
prerequisite-change-id: 20261129-mte-page-optim-b66637b0b427:v1
prerequisite-patch-id: fc2943d14606f01e9594700b3b8e616a4e66d1d7
prerequisite-patch-id: 87fc04e73de4eaf7d0d5ab4be5718e362dc47409
prerequisite-patch-id: 0925d5cf3e744a9d6a71462a7198cfea73bb737c
prerequisite-patch-id: 1ef6c57e30b209f30577f98d8e289e77977964ed
prerequisite-patch-id: 429ddcdee40c7bbd954664faf66c72fb6a7071bb
prerequisite-patch-id: d0607f6db21f1a290461d2440f515f7c28df9a9e
prerequisite-patch-id: 58470186d0c9609700a5ff0ef8ef397be802551b
prerequisite-patch-id: 9d25231eff140870244e266e5bf1e88e05f297d5
prerequisite-patch-id: 3f8f449fe1a08fba695871ac6e501a24e3dc3a32

Best regards,
--=20
Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>

