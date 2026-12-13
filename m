Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797181657;
	b=nOVVEoOfgt+eQ+MSo0WuQfhDZMLeTrl7rNTciYBkF/RfQFa9UMrZhzANY7jBh6dOPkc5
	 exijHFi5TmuhZPtwyJl6gtezJEoj8LaUAKJhup/ZzY22NB5xpU8+tcwIv3ewaEHjo6OYx
	 W7eGJ1fC2XX1P/vYZu1o3DlO/rI4LmZhRXfFM+NiVIYjUGaF3WWxQtKhwkbTXxZ4Uh0vx
	 /Q+Tk/fC78y6mRf4cUuWUgC4bMDVNNB/f0MkSnPgBtS3cQhza65nqBoNXku2+WOLfi1HY
	 45gPGj13frp5S1hqqduHyLpukgOwVTasRXr/IiO5s+8k//An19OjlT83NNtLcLCgmYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797181657;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=XgoWT1z5V1nIGuEyJutQza+2rAqr3tmTWHErV28iMvg=;
	b=gppOwJuJKcs27xNy7ZdjandL7ZT6nNbObOpLDuM2NFSItr84+szK8lsJTfJA0j0nGtBy
	 625ej0YXgX1+EK4YVbd1AVCx5ZNQMNcLK3N3hvzs4xDWySbU9VZB+P4QbmQyl3FiDDvoO
	 60h/9Gru3KnVTCmHc6Dz7W5LYsARRbiBSkEjWcjp4Bbu8YFx+XVSpTIsLWfSrZfqTL9wX
	 f7YtbESDTAbyJpvz9gC6UrM8GBMcVBN/k9SS/E4Kx0614BXpMbjTtGoj7NJkbnshNbnew
	 6mjD9KrPI9rAaqCx9vOtE5B6K+V8JPBF2XJuSYrlF7qHuj+OWToj04BG2Aa6Fn/VDbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l0IuL+AF;
	arc=none smtp.remote-ip=74.125.227.130
Received: from mail-pj2-f2.google.com (mail-pj2-f2.google.com [74.125.227.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AE98606A327
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 17:07:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AE98606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l0IuL+AF
Received: by mail-pj2-f2.google.com with SMTP id 98e67ed59e1d1-3b8af9b3a7eso1215003a91.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 09:07:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797181656; x=1797786456; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=XgoWT1z5V1nIGuEyJutQza+2rAqr3tmTWHErV28iMvg=;
        b=l0IuL+AFUdxRXNo97QKLaOQn0/ORQmI1mUBq3qQPlNI3R8Eb/RIrAIHoe9w5T075Af
         pHcpfpXidAyBIKlXhwUuqb7Hhlv/qsOyy0yCghR9CHEok5MeAFX7f2BNmkudIAHXw2Di
         ewLEmpBudaWQ6lZ1YzRnYprLtpL2RGNfTPe3pWlifbwfHwil6zjDozx3TUrZw6fKOrN8
         sK8Exk+W/ekMXYDeqTNv5F5ApGbF8aXRRME8Hu67N8bGt+6LU4J/8Jy5sv7U4Vl8hRQO
         rE8cIpYKLaqw9utrNJlGkQtd8hbDT14aOd0KVMjMVohC2LdSNRvY9RzVyBkzBj3UklKM
         8qgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797181656; x=1797786456;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=XgoWT1z5V1nIGuEyJutQza+2rAqr3tmTWHErV28iMvg=;
        b=cVfVOl4U/axw+fKaNxT+htGkRFuNVsIDz/mj0elKa8N23xn58geGOtnSy5Xur+P9yX
         p2ueDaPcx0uvQC9X1IcdRG7/zd1a0byrYosYS65L02t/zkVQnykyg3IMzOx7Uip4Sifx
         mlJevrJeCqLIsIPeY5+QrKa1TKuVcgpVl4/f1/MLrE1p9h1cwdTsVpvUdA/GRGLHCdRy
         iVijlbY7/4aZ7hm9FS9q0uePMO7dBpLbyCH/Vxa8Oil6ROBuDWeohpTScofcfsZZX4CK
         3PuUQTtr9AuVv5O8eSx0WWc/jPlYdKQXivotoXu5mXya2j9bDTktzbbK2VeyIb+iki8D
         hkhQ==
X-Forwarded-Encrypted: i=1; AL+hErHxr2We0S8W+Z/UVTywZLwtJzi128yhZ6fayKYRjZ/FqsxgvOprEQkdtNfydqcg+jebeMRbfRJcbOuLGyc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFQTQIKybgeqxILixhNDiZ3a4QukzvtN/xxeDqs3jkqOkTw1ODK
	axDfO88kj7/4TScYnQL78WKfoONHDPLBOLPBklQD7GSz1hJ0esTS3BDC
X-Gm-Gg: AZFdTZfLVeVXrni2k2pHYOgIGB5Mz3Hfe2uvTmSi0CFB7ZWUX2SZcmVDpkROqTS8+vE
	illbrE8IWJcAIjmtNL9+k6bEvz5wdEKZUKIrcEhNSbUKRdv3OdUCMouMnVDRpk9C+5k5waei/r2
	GDl/t1dpaYyr1F3kKGaciXm4ZrNgkneG8dmc6g6Bv4Z/kQoJo2r4nPogxMEgn5/BBwxlhRP0IX9
	Kgz/Rh7hmgf+2oif44XliM0YBMlX5B+q9w/QprhqR9qwvf50aOe441uIcRsIdd7cZtOZf0YzagN
	rPn4LBZu1YCZrwYv4hkaOlRUUAORhRPSPt1QKG6ivInzfl9+ZOH6rjNf38ojP2TXBQIyLp/q3+n
	OsRHnXU4pbqnkCGkLVIvH7IOau0sUhwmCB+0mo4RKyi/ByBLbeo9np7LQxdtQltUv9+n4cLbfVh
	JQRyO0X6gvi9CRKfb7r/TmzEhianbr8JKYp5uaA0/wzWQlLbbd7wXN2WHSNH3/KunaGkoyTolPh
	jFuor6K+UmI0AWaDSnOMUgNf2Y7T1Y196TIYe9u1208pwEVwKyLq4WVrclkuzOeTutL5+Al9y8t
	4TvqLgwok6Sg9Cms5g+kibaOrOL9kt5wnoACKwIcR6GiOOQ1u7A7sg+RxhaqAZp5hwOhAq2fTIm
	oRecW1kncahfvW/LHDJ6kPcqR34zEEfZYWXfUIMt3tQf1x2+mo5qx/UpnMGU4Eds=
X-Received: by 2002:a17:90a:c884:b0:3b8:adaf:db13 with SMTP id 98e67ed59e1d1-3b8e9ff3ec2mr2566709a91.30.1797181655848;
        Sun, 13 Dec 2026 09:07:35 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf5542b7sm12721784a91.17.2026.12.13.09.07.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 09:07:35 -0800 (PST)
From: Aveline Noir <jm5905938@gmail.com>
Subject: [PATCH v3 0/2] mm/hugetlb: fix subpool accounting of unbacked
 charges
Date: Mon, 14 Dec 2026 04:05:18 +1100
Message-Id: <20261214-mm-hugetlb-subpool-pending-v3-0-a44500af0852@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/12Myw7CIBBFf6WZtRMtKo3+SuOCxxQw5RFojUnTf
 xd05/LcnHs2KJQdFbh3G2R6ueJiqHA+dKCsCIbQ6crAToz3rL+g92hXQ8sssawyxThjoqBdMDj
 oiQ/6qvlNSKiBlGly7298fPy4Xp6kllZshhSFUGYRlG2T98f/djNg3z+Qxe2EqAAAAA==
X-Change-ID: 20261214-mm-hugetlb-subpool-pending-7df67d5d69ab
To: Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
 Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Usama Arif <usama.arif@linux.dev>, 
 Karl Mehltretter <kmehltretter@gmail.com>, 
 Ackerley Tng <ackerleytng@google.com>, Zhao Li <enderaoelyther@gmail.com>, 
 Jinmeng Zhou <zhoujinmeng@bytedance.com>, 
 "Jose A. Perez de Azpillaga" <azpijr@gmail.com>, 
 Wupeng Ma <mawupeng1@huawei.com>, Lance Yang <lance.yang@linux.dev>, 
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 Sashiko <sashiko-bot@kernel.org>, sashiko-reviews@lists.linux.dev
X-Mailer: b4 0.16.0

Hi Andrew, Muchun, Oscar,

On hugetlbfs mounts with size=, hugepage_subpool_get_pages() charges the
subpool before the caller has global backing. Patch 1 keeps that charge
out of the min_size= accounting until backing is obtained, so a failed
reservation that overlaps a release on the same mount no longer leaves
the subpool short of its minimum. Patch 2 drops the charge when
alloc_hugetlb_folio() fails instead of leaking it.

v3 adds patch 2 for the pre-existing alloc_hugetlb_folio() failure leak
that Sashiko pointed out on v2 [1]. With patch 1 alone, a mount with
min_size= keeps its minimum while mounted, but the leaked charge still
prevents the subpool from being freed at unmount, so the minimum stays
in HugePages_Rsvd. Patch 1 has the same code as v2 and now carries
Jose's Reviewed-by.

This series depends on 92328f692775 ("mm/hugetlb: serialize subpool
release with folio reserve restoration") in the mm tree, so please don't
backport it to stable without that commit.

Tests passed in x86_64 QEMU with KASAN, PROVE_LOCKING, DEBUG_VM and
DEBUG_ATOMIC_SLEEP.

[1] https://lore.kernel.org/linux-mm/sashiko-outbox-266563@kernel.org/

v2:
https://lore.kernel.org/linux-mm/20261212-hugetlb-subpool-pending-v2-1-1be9842c3842@gmail.com/

Thanks,
Aveline Noir

---
Aveline Noir (2):
      mm/hugetlb: exclude pending charges from the subpool minimum
      mm/hugetlb: fix subpool usage leak on alloc_hugetlb_folio() failure

 fs/hugetlbfs/inode.c    |  3 +-
 include/linux/hugetlb.h |  1 +
 mm/hugetlb.c            | 92 ++++++++++++++++++++++++++++++++++++++++++-------
 3 files changed, 83 insertions(+), 13 deletions(-)

base-commit: 596355856fa1c93be4a1f962f1a51e8de3b2f4be
change-id: 20261214-mm-hugetlb-subpool-pending-7df67d5d69ab

