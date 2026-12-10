Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796872451;
	b=uS4BndKULTr7s1WpTWsW+VYVQvo0zrFGYWP+FUyAkw0R9VoxbxtlzDK/L54ouY/2FYEO
	 ZMHTFgMUSnP8OlrMx8bGmx3jXQikLAs1f/f9ZlUzM1Z4H1ktBdRezRemzNfFj4Zc+QSon
	 7RtnKjq593x5uMq6GB0bGa/FmE+61zkOM60Vd7m/CFep5R+dnry7HhdChRDgZA6qaU6/I
	 93B/dowYR8BNFyitXuhkyL2+YdgJ0gqs1JmVB/8f46tytifN1i15+7Ed/mNMYnntkkFol
	 MynFE6ZELcxdP+GHVCm0Fr0WlUQU6c0knUl/EdFx4H5q1sJJsGfQy3kCI4/wIq12Bpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796872451;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=P2FnDoi58NXI2F9jrxwvcIAWB3rd7LsYTL3JSdbkLJk=;
	b=eKVJTrLLSSgPAEpNCwtdVx4D8J8y8IF4oDetusNpEVLTmXanWU7kljH2b27xQZTuNX5p
	 HNBOlhZU22GcC4JgH/DVN+NDWYvAqSKXWb+5aYY2yJD+ktKCpo+pmogpJMg6NOPl6Lboy
	 uP9eVAjIOarjDyvztgomcVKxLEv8F+wn+vG/HcLDqJDsQ4ts3oENeHvgupRTt1+UEC8f6
	 hMw4nJ8SpUPKl3OzNCpMyApQWeWPO3IZ3n60/sHiaYuwTu4LoAgBr/9jmblgiTErolYri
	 bbb2EnsKcD45819JOHNBGQLxPwT1nbIqvPxvTXFdWxcNs5qCgdxLoE1PnEvZmTnMKmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=XLVXMNGi;
	arc=none smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D21E606A325
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:14:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D21E606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=XLVXMNGi
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-53664b4860bso1972001cf.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 19:14:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796872449; x=1797477249; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=P2FnDoi58NXI2F9jrxwvcIAWB3rd7LsYTL3JSdbkLJk=;
        b=XLVXMNGiv5ExoK9Ue39lNZ4lIQCPy1umakGsaABaYOtJJfBqmXTede5f6VYu4CqgvS
         OIeVTPLrGp3eHyHPwfiQedV7I9iCTx90wVbS5boHYxoDphr441Kp+1RMemvxskaU6+Bc
         1PBy6YydXlOfWpEX4wLb4VGmEcYRfC43qQ5ywYn5JoyWFI6COhEFjmZ6jeUDKAJkWi6z
         mrQK8bZG/em2f+UATUaNwgyswI7mndNl5oCByW79qYES6T431qw4hNfgAOjJQb2DkQ5i
         OoeCsSIQQ08UH3MdPGZrNJS+URMTYiC6c8/H1WyuBIcIU0fLJy6+aMhQdvdav/jm+S53
         vptQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796872449; x=1797477249;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P2FnDoi58NXI2F9jrxwvcIAWB3rd7LsYTL3JSdbkLJk=;
        b=AE4yiJ3wJdS6XsI4yQdqohLXJLPDciPz3xtApI6LNVTQs1ZPepKmZRbZsaV+fjiV2/
         OKTBNIst7YUOeaHIOrEt2VxyvYyr4TuxEoVQjkFzuYqtoPf1+pyog4VsttEf+bjCWIP8
         PWeM1KtI0noTN8HU6dqO/2aSCowqr4v42cT9MIrgMud3H8zHSEQ1NyGFRhcb6QuP8tOS
         a8D/Byr5fjRI1Cb4vV+5n3QMge/6vz7/sfbDObgDVI89XBTu0z+ot0Y8ElRjt/51njtz
         i3wBTA5wSn3Qyy+6ivNhs8pG2SMQqVedypY9RRJeB8pGFdWBxu9ka19mQncRKreqP8eI
         q5gQ==
X-Gm-Message-State: APuU4Z9seD5emXrzZStdzjkAn/D64liC1RGo8j5IlVgbr+2yZn7swhE+
	af9KqwiDWS1m19Dq9SxYerBm17r8SCfwF1FzJ/DmzrF6EaWEA5De+laGSgrTmKbf0DAKw+9osmg
	sYiWt
X-Gm-Gg: AZFdTZdxxZZ3p9sdI47PjlUGqPA3Fx573GLVlD4/j0+gMLJB3ezicXg0h7pNJtnZskV
	ADqeYh1Dgu3eoJUYOlFBkdVOAMGcZcmdUDysGf1ukyyc+yw4/48uv9D7EaomswZGZPr/DHzDNlu
	kW9zboQTAbqNhggxf+VowRMU19HmMDrtWD8fmnZgdRUSaszF0+w2gHXHRswa4eD/aHEDcg/i9we
	6PS2MxFTvqNYVr3se1kNQPBF5t+rTDXJru1XAxsxDB2+vjoWF02Zn9vOtJ36wzDBNzpJ9bwTh2r
	OtZdLauBpnLuAxwb4DRs/OFMhLmSl/6n3HeDA+5HLPmpkh9BSHDXWeOiTaDahVqCRR8qYdSRzWj
	XKQgtEW4Op0NtQjjR8j0Ku78wiOvlpPttEw74kheGdadK/7BfD3ngh47O7jxng5jAgaydmgNoqI
	pttl7lW7ceof7o1i4zmO6sYgzamRcwiwJuw0WVLWu43feBdWBxFSM9d1L+2WfHonX86NPmPx8i7
	mFi6tWYC9AWbWOwMlI/vd63wo/kntwnUDu90m6S4lczHy0A5LIoWFQFRvbpg+B5vLpjdac3kpxY
	WfL5ydm9xmcmsiJdIimj/YcBblBjifUhJyUkdICp/Elsn1IOnNT+MBzbvYy/Q7VruBeBVmSH5TD
	W/R0d1NiBDU4EJWog8W01E/TGlXyf
X-Received: by 2002:a05:622a:6114:b0:536:64fd:7b5c with SMTP id d75a77b69052e-55e7da75151mr75568501cf.58.1796872449253;
        Wed, 09 Dec 2026 19:14:09 -0800 (PST)
Received: from gourry-fedora-PF4VCD3F.home.arpa (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e7c45c701sm36947781cf.17.2026.12.09.19.14.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 19:14:08 -0800 (PST)
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: linux-mm@kvack.org
Cc: linux-kernel@vger.kernel.org,
	kernel-team@meta.com,
	ljs@kernel.org,
	liam@infradead.org,
	surenb@google.com,
	vbabka@kernel.org,
	shakeel.butt@linux.dev,
	pfalcato@suse.de,
	david@kernel.org,
	jannh@google.com,
	akpm@linux-foundation.org
Subject: [PATCH v3 00/10] mm/madvise: refactor cold and pageout page table walks
Date: Wed,  9 Dec 2026 22:13:53 -0500
Message-ID: <20261210031403.3567263-1-gourry@gourry.net>
X-Mailer: git-send-email 2.56.1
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

MADV_COLD and MADV_PAGEOUT share one page-walk callback that handles
huge PMDs, PTE-mapped large folios, ordinary PTEs, folio splitting and
deferred PAGEOUT reclaim. Its control flow makes page-table lock
ownership and split retries hard to audit.

This series splits the callback along what each part owns, with no
intended change in behavior:

 1-3   rename the callback, share the folio filter and LRU handling,
       and use pmd_is_valid_softleaf()
 4     factor the folio split and release used by both paths
 5-6   separate the huge-PMD path
 7-9   separate PTE-batch processing, the scan under the PTE lock, and
       PTE lock ownership
 10    share the mmu_gather and page-walk setup between madvise_cold()
       and madvise_pageout()

Helpers used only by MADV_COLD and MADV_PAGEOUT take the madvise_lru_
prefix.

Testing was done in a virtme-ng guest with 4 CPUs, two NUMA nodes, a 2G
swap disk, 16 hugetlb pages, THP set to always, CONFIG_DEBUG_VM and
CONFIG_PROVE_LOCKING. 

---

v3: rebase on mm/mm-new
    patch 1 - pmd function rename conflict
    patch 2 - VM_MAYSHARE conflict
    both trivial, nothing substantially changed

v2: https://lore.kernel.org/linux-mm/20261014183024.2075709-1-gourry@gourry.net/
v1: https://lore.kernel.org/r/20260922235830.2350770-1-gourry@gourry.net/

Tests:
[0] https://lore.kernel.org/linux-mm/20261014175756.2035176-1-gourry@gourry.net/
[1] https://lore.kernel.org/linux-mm/20260922235830.2350770-2-gourry@gourry.net/

Gregory Price (Meta) (10):
  mm/madvise: name the shared LRU PMD callback
  mm/madvise: factor shared LRU folio handling
  mm/madvise: use the PMD softleaf validity helper
  mm/madvise: factor the cold and pageout folio split
  mm/madvise: factor huge-PMD folio processing
  mm/madvise: separate huge PMDs from the PTE walk
  mm/madvise: separate PTE-batch folio processing
  mm/madvise: separate the PTL-held PTE scan
  mm/madvise: make cold and pageout PTE lock ownership explicit
  mm/madvise: share cold and pageout walk setup

 mm/madvise.c | 452 +++++++++++++++++++++++++++++----------------------
 1 file changed, 255 insertions(+), 197 deletions(-)

-- 
2.56.1

