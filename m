Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797018332;
	b=C878+u5q6Bl0PFMRUp+e4q0wtFyslIyCNWhTlHi3jGHmDkzsEh6DkuuGwoDcmY3G3/re
	 /vKhCMg8DFNJPl24rIkgRhmKXqyPfKGfRkxeij0dpfwSffyQTRSxZowsveenUkBsfNMXV
	 bBA32G+lyApN3YGP9p0ijSFOdqrO3pNu1h9buAs74XZSgNvKxW6fCLs3xmFBqs8ifxC5E
	 eFqPBcG94mNg98W2JD2PtWstEFGJhKOU4IKXGCrxyUjh5Gzl2oTEC6IW5OhsdOAr/hKHi
	 bEpY1p5ZNsqRdGNdukLxP0mc38oNvR2e4byPF1ZNVVXUfeYozWTxd3CSYM3RJp/6iOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797018332;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=VTYm5zByGyFerss4PzUF/32O/kW4TyTAHcRIT2ppFZU=;
	b=iwEhWgNnF84uqxQLk8YkbVX29jt4y7z1T1DllCBnQk+/U0ssTsh08xBrxzuweowIZhwA
	 5VUYBz1k5YXTLg4GIz/r6LHG8+fp2EN8N220CWxP0khztnAaUY34yman8uEDvn50WDiU1
	 PQtKlX3yxE1hSpRD6Ekvg7vpJBqwUhMZBuHd+O4ogQBUhE3xgm/I/46FxmuN3AHsC4WW7
	 ZhesiPw7pYSfYeTnSsXyUzRoTwn3yMRZUv54/UdE9olR0rDSv8h8riZOzmy3aRiAUDlN8
	 +n0uCFoc3kS3g6v/N3UactRrSBuUkC4E8Jk/enf4dyg7n8ZNnKibQ9lxBgPtDqKqJYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LpEwWPPX;
	arc=none smtp.remote-ip=209.85.218.70
Received: from mail-ej1-f70.google.com (mail-ej1-f70.google.com [209.85.218.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AADC606A680
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 19:45:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AADC606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LpEwWPPX
Received: by mail-ej1-f70.google.com with SMTP id a640c23a62f3a-c558b447cdaso77308766b.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:45:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797018330; x=1797623130; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=VTYm5zByGyFerss4PzUF/32O/kW4TyTAHcRIT2ppFZU=;
        b=LpEwWPPXwL0DwMyGkCCAqbt+cYGvcSr7Jcbml2ZlPCSbResOW/JHxPROdMDh4ra8t6
         aMTBWP+zw1exVjUzSd9WuE16LcoZBnep9LWaPQgUI5N9WDvHyUXN1vrFaSRppSDka+Ag
         lBADIZd4ZlCTP36H6wUbFGuUD7W7mK/43iwUvzLB7IBbVZmXXjXD/fSxm/RIEmXqBSSb
         o0O/8z97gIwuV5sDpuzp8TWZlkv3zhBh6KQjEZU8VDHNwq8eUOO84hdOV61QqOkplx8J
         fPJ9Twmw2Nmfxr3gRlU/w51tmU6h/dl2rQAyUaMr653yQR4GPCTor55nvliCJClcDPBY
         Jy2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797018330; x=1797623130;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VTYm5zByGyFerss4PzUF/32O/kW4TyTAHcRIT2ppFZU=;
        b=IU9jsDHPtgNMZ1C0BAN/8RtHQBejXa7RmYeGZM6wiUNfbD/fHfVBR3+TDfOe22KDiM
         q8PNa4mCvzqlGkyKgegTrBDXjAS32zDdM54K5xL83mhMTPnbh1XFTAKcBmGkOMi8yjI/
         G/kYH50nklRDiPH/RTxDtv060YR2LNICx89RdpBSc919TXknCgvHtoKvGGorSqkhczc1
         bxrV8nASRgyJMAk8f1PymszjCX7Y3aEdY7tYngFDUZTXsWYJahUpPupeHOi25b8D0ivv
         KRD4EmX0IdrTsf2cQ++8NJr7gw5I0VaJDmrm5lSUwpy6wQh/LANGCpLRtDPhNoew2d1c
         axIw==
X-Forwarded-Encrypted: i=1; AL+hErGIeX/DCySsY2hnyGck5HkpJtw1cRyNZ2Lea4uQQaiO5Fgdc/iFqLN/vCqjkVfHA9RjYUgTO8+0FRF3g48=@vger.kernel.org
X-Gm-Message-State: APuU4Z90qynJlEIOKIZyfntQIxjqqak5LlUtCiZAo10+njtPxpS9282o
	SE9ZSX8YCzciUEiQge7gUZjLDgs++TKHL6tJIedoe/npumzxpclIeFPSz9I50WD6KrwoiMZceUX
	hvg==
X-Received: from ejbhg24.prod.google.com ([2002:a17:906:f358:b0:c54:58b9:3ce4])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a17:907:1b24:b0:c52:bd88:642d
 with SMTP id a640c23a62f3a-c55d1155016mr300328266b.22.1797018330146; Fri, 11
 Dec 2026 11:45:30 -0800 (PST)
Date: Fri, 11 Dec 2026 20:45:11 +0100
In-Reply-To: <20261211-mm-zero-thp-tags-with-data-v1-0-7503207c0d31@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261211-mm-zero-thp-tags-with-data-v1-0-7503207c0d31@google.com>
X-Mailer: b4 0.14.3
Message-ID: <20261211-mm-zero-thp-tags-with-data-v1-2-7503207c0d31@google.com>
Subject: [PATCH 2/4] mm: Introduce vma_can_zero_tags() abstraction
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>, Hugh Dickins <hughd@google.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Ryan Roberts <ryan.roberts@arm.com>
Cc: Will Deacon <will@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Nico Pache <nico.pache@linux.dev>, 
	Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
	Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Mark Rutland <mark.rutland@arm.com>, 
	Lorenzo Stoakes <ljs@kernel.org>, Matthew Wilcox <willy@infradead.org>, 
	"Michael S. Tsirkin" <mst@redhat.com>, Samridh <samridh@modal.com>, linux-mm@kvack.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	"=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

On arm64, vma_alloc_zeroed_movable_folio() passes __GFP_ZEROTAGS to the
page allocator for VMAs mapped with PROT_MTE, so that post_alloc_hook()
zeroes the allocation tags of the page along with its data. This is
faster than zeroing the data at allocation and then the tags later.

Unfortunately, all other mm paths still use the 2-pass approach and
result in suboptimal clearing of Normal Tagged Memory page ranges on
arm64. Since those are arch-agnostic code, they shouldn't directly test
VM_MTE like vma_alloc_zeroed_movable_folio() does.

Therefore, introduce a helper that abstracts away MTE but carries the
concept of "tags" and the idea that those can be cleared along the data
of the tagged pages, so that shared code can call it in future changes.

Default to an inline 'false' (since '& VM_MTE' is '& 0' on non-arm64),
letting the compiler optimize it out when building for other archs.

For now, use it in the only part which clears tags on allocation, the
aforementioned vma_alloc_zeroed_movable_folio(); no functional change.

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
 arch/arm64/mm/fault.c | 2 +-
 include/linux/mm.h    | 6 ++++++
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/mm/fault.c b/arch/arm64/mm/fault.c
index b22736853fcd..efe8aa5fcbdf 100644
--- a/arch/arm64/mm/fault.c
+++ b/arch/arm64/mm/fault.c
@@ -1051,7 +1051,7 @@ struct folio *vma_alloc_zeroed_movable_folio(struct v=
m_area_struct *vma,
 	 * point of allocation and page zeroing as this is usually faster than
 	 * separate DC ZVA and STGM.
 	 */
-	if (vma->vm_flags & VM_MTE)
+	if (vma_can_zero_tags(vma))
 		flags |=3D __GFP_ZEROTAGS;
=20
 	return vma_alloc_folio(flags, 0, vma, vaddr);
diff --git a/include/linux/mm.h b/include/linux/mm.h
index c7d4128102da..e61bec947e33 100644
--- a/include/linux/mm.h
+++ b/include/linux/mm.h
@@ -1601,6 +1601,12 @@ static inline bool vma_is_accessible(const struct vm=
_area_struct *vma)
 	return vma->vm_flags & VM_ACCESS_FLAGS;
 }
=20
+/* Indicate if the VMA supports its tags being zeroed during allocation. *=
/
+static inline bool vma_can_zero_tags(const struct vm_area_struct *vma)
+{
+	return vma->vm_flags & VM_MTE;
+}
+
 static inline bool is_shared_maywrite(const vma_flags_t *flags)
 {
 	return vma_flags_test_all(flags, VMA_SHARED_BIT, VMA_MAYWRITE_BIT);

--=20
2.56.1.987.g2ec0ab4260-goog

