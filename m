Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797020654;
	b=04eUV2d5lX36pBuZWoGnmZjvaCpd4QppPnSmS3ZLX2SBr3TeyOx9/9wlNowzzXVYI/6j
	 dVbOgMbVwiazzKASSgSj6RLzY9Jc7DSF7reGCy85Je7+cZICLAIpWPFLOxoWCl/ZIJBrJ
	 aCRBnQWqm1aIfVT1ELOG4dS3c3lu9KN0l1/Zs3mwJ/x7MIDepsa+P3Vuy7RbaW9WVW6c+
	 SrzbdU9NEABNChABkk8wedsjF0CfOJyqMx/IuTa1w5KK6YkmaqdzfdpxueFTDDhHmZ2NX
	 Hu+pMkDgrJnQaBOL+CR3hcVyP2VTDQISIdO9EU52otZcgam6RaaqDASqJsuOTAHJdwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797020654;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=nopRXL1cZnG/r9sIWSnajXn1Ak78Ur07u8k3CaK0bCI=;
	b=D6DBL7xOJaftC25i2X7oyWa7h8vKsEELf1Jc/nsvaiSwgboZrGerZtKVoFTeJK7++FXh
	 smEae7wiWTB+9OcfGMEZ4e3P2mfDdWJGoQRTgXumwjpBCOu9kylcU8HSWp5eXvMci2Rpa
	 MXscjOmrgZbuYD2L3go05FrMDX8xVVGbanKD31ohPrnmN0nSGx080auW+ExUHT7A16ps/
	 E2oSXBedtXf21PPi7jxTagrxUunXbnGBH0ofZ/1GV81lcFZuu9yWuirEgX1YpL7W9KTdu
	 JgYJ30P1xYdcecULoe7MjHW6y8sWi7fJkl1gZIuIiOjl+xHPP0Eiueky1l6zTdV8Wyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CWL2w++9;
	arc=none smtp.remote-ip=209.85.218.69
Received: from mail-ej1-f69.google.com (mail-ej1-f69.google.com [209.85.218.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE585606A68C
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 20:24:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE585606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CWL2w++9
Received: by mail-ej1-f69.google.com with SMTP id a640c23a62f3a-c55867a4809so132882766b.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 12:24:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797020652; x=1797625452; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=nopRXL1cZnG/r9sIWSnajXn1Ak78Ur07u8k3CaK0bCI=;
        b=CWL2w++9vBf5zZtZwymmzjVphhSH68AWnnJFDTZsOhRYxWWgJXG5wS+iVzsoijOtOy
         VfhsR/ZZozGNrgbhzySL6gbDBnEO+aBGfOawA8qfvlR16cRECLR0KaQfsPdTxTIQPgx7
         zMN1df98AlbLYCuQMWKGEiH9ZbwrHbM60SzdzCVwlbLUk2bldWxE/bqdvN+LT46mtomG
         5PtC6t1lkKrYJ5msTEEle2A6WnKpJ26V421IMH1xSr4LW4XSWk3t7Y7qeazaFMjhrPLV
         eUPK+NVxQDANhtS/xU1eOp1j7nMrn7nwF7qLVw1hgVEvrotTDh/V3CysRg6jibsD0B+A
         w2jA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797020652; x=1797625452;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nopRXL1cZnG/r9sIWSnajXn1Ak78Ur07u8k3CaK0bCI=;
        b=oOJleoeRHWqKj7sdZjyo30M8Ka71Z8x1s1ntYfryQ6WZst45H5aXqPFEDSmrrsFl8c
         adAbbZs7BvqPOKVUziJQ/D4uZ39BYSsRWu+sPHf2dvyZ3S1xZuejhCGTB8RT0XOHdOdI
         9bkpinSvqdIJWbu6e3tYd8/6hzbl5dV5aEfgjOBJ7K4MJGK0S0V1z0QzSp6BUN2DhPUk
         UJ5TYL6/toFEdU5EmEkW0e9Rp4hEztKfVRxcyBHfWDV+CnNJd6lPxgDM7t1De3qNF5NP
         up5fCL5flJ/J717LGXseSxvsPp3wjBs/useQt8NNTA/GJPNWFzNP0Z2STF0aQI8PSZog
         pOcQ==
X-Forwarded-Encrypted: i=1; AL+hErHJcU21/AvF7ZGBsAyNd+PC7OHOPOJJI4sUnuN1C2HIwoF6HH+FH78AcldNa0cV81kubhbkBqakcEzAkHY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ZewgDiZle85ZC0lHMU29x6iMbP1ysKEwBxH9/jN0B0Ay23hB4
	UUxwZs2HZiiL+zB600GMdGFLYG40Zi9+aECiuno7hwPM/uIizRHFcRH0B/BWjJIYH9v1/0U951f
	W9Q==
X-Received: from ejrn22.prod.google.com ([2002:a17:906:6896:b0:c55:6451:a0bd])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a17:906:9f8b:b0:c52:5dca:6417
 with SMTP id a640c23a62f3a-c55d113e270mr274228866b.23.1797020651901; Fri, 11
 Dec 2026 12:24:11 -0800 (PST)
Date: Fri, 11 Dec 2026 21:20:47 +0100
In-Reply-To: <20261211-mte-batch-thp-alloc-v1-0-96b812f08912@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261211-mte-batch-thp-alloc-v1-0-96b812f08912@google.com>
X-Mailer: b4 0.14.3
Message-ID: <20261211-mte-batch-thp-alloc-v1-2-96b812f08912@google.com>
Subject: [PATCH 2/2] arm64: Batch tagging in tag_clear_highpages()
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

tag_clear_highpages() currently iterates page-by-page, locking each
page, tagging, and immediately marking it tagged with an smp_wmb().
These per-page barriers and repeated sweep interruptions affect
performance noticeably.

Since tag_clear_highpages() operates on newly allocated pages that are
not yet shared, batch the operations by locking all pages first,
tagging them in one single pass (better use of write-streaming mode),
and marking them all tagged with one single barrier.

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
 arch/arm64/mm/fault.c | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/arch/arm64/mm/fault.c b/arch/arm64/mm/fault.c
index 73320c11de64..ae17b9e52d46 100644
--- a/arch/arm64/mm/fault.c
+++ b/arch/arm64/mm/fault.c
@@ -1069,13 +1069,15 @@ bool tag_clear_highpages(struct page *page, int num=
pages, bool clear_pages)
 		return clear_pages;
=20
 	/* Newly allocated pages, shouldn't have been tagged yet */
-	for (int i =3D 0; i < numpages; i++, page++) {
-		WARN_ON_ONCE(!try_page_mte_tagging(page));
-		if (clear_pages)
-			mte_clear_highpage(page);
-		else
-			mte_tag_highpage(page, 0);
-		set_page_mte_tagged(page);
-	}
+	for (int i =3D 0; i < numpages; i++)
+		WARN_ON_ONCE(!try_page_mte_tagging(page + i));
+
+	if (clear_pages)
+		mte_clear_highpages(page, numpages);
+	else
+		mte_tag_highpages(page, numpages, 0);
+
+	mte_finalize_pages(page, numpages);
+
 	return false;
 }

--=20
2.56.1.987.g2ec0ab4260-goog

