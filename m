Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796287528;
	b=IHGzSS4smy9+w1FfBVc9fuA3Qgee/SuJfscCmCU3dVyOms8+jLzkCbJoVol8/eC1lRQS
	 ffcdEAeERt7FcmR5TcgaVd+BYc7QJRsu3EFAS+GikRnQ2oAPcC7EyXmO6tm343rgsIKgK
	 sRZaxMjneUAY7AjWR9BWwbwxgP/LjkDljI5cBvD3E6XeP624pikUOUCfxiQ84Q1yJmEP3
	 kyihljqF/o+wTLL0hpP4oYnBCYttYPZb6TzRuOIMIBXFSXsmGa/CiO7K5XMoStc9uoUij
	 T4b+5MeVHGsA2Z/DQQmSrdc99ltMG56s+h7iAcY02X43jemQCflWAq63MUpxWmknF6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796287528;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=VJTtxbY3gU8a0HufJTXh0lf/QLAeDLuVxRK2ciwm8m4=;
	b=fnU4u0XhEukt2LZr/10K9dh2nbGKOvSdGs90Hbcub1bugDPljXW6crrbpfTePxRIqRzG
	 sWzX3lgHLD6961lxpkKgKcc9ujLODLps4jni+A51P+malFTuEccoc5MBhbzuLRVgFzS3+
	 dRmb3Pd368ijMgIROkGfHSXeOPXmeo/QatjKJqxBfXcOobK2iYBj+bdM5HJW883mnAYVk
	 SsdMnd9guWHg5avbNuO1Y82aoIEoa46CPktVpVM3NBzz8ftQs+2oJ3JbRND/ZaFBT98kx
	 9dM+RpiycoYWOnCCdS9o1mmT8SupkFlewn7CHkd/+ueZmJaDH6cVzZx12gDHfmU2MOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jDdN9WjQ;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B93E0606A334
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 08:45:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B93E0606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jDdN9WjQ
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38747f42472so306289eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 00:45:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796287527; x=1796892327; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VJTtxbY3gU8a0HufJTXh0lf/QLAeDLuVxRK2ciwm8m4=;
        b=jDdN9WjQ4+4aSfBKRjSX1/KyC8AWLSNCmp8ibD28NWlrT577sERsCwoqN59cBd08mQ
         9VEIwmblIsMz6HbouoDJNQ4EULWwSevJgZXgNqZFbphqdKXDgwbrhR+KqscuIvkvECj6
         WtOWnFfEgTRhccdR6ZtQ7JZyM7fjl2ud+sf8ihbCUlZUyRqLIkgySkdl3+49Q4A07qyv
         rGFezg6NbZpgRjwzP0yTgootaCzRlSEfK/n+DFEdYjAH05EXYkoDdMtXntACjW769bg4
         d6MNlFas3mRwNKX+XYKloJ4DmDO//y3mCHNMeTcvlg5vVxLJYJ6MUIRxRtYXxhGQvnZ9
         PDaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796287527; x=1796892327;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VJTtxbY3gU8a0HufJTXh0lf/QLAeDLuVxRK2ciwm8m4=;
        b=DAAH3Dj7Xxk+iIuUGVVc/MMs+lnunimk6owfB+ljpQvqz1NaFHBL1W+6283Z5LVL+u
         HJW5JKobqGJmPOApwltELsZ0lVSNrz9eNFmiPRVn2Ko5i6uXdpse6zbVzSTT+6nH/zG+
         KKkbtggbQY+ld1jBmgQHnitrjiWRK80rJ+kLmedTCiBzQ6yB5QgPVJrHUTnW9hwky73P
         rtXPEMs2MACLWy6mGC6UNIMPQI833Ly7rHT/9r5oa30dtpDPyD/k3WShkj1IPnAQO7Hc
         FVSDKpHl6a2XyefYAllC1xgoXIDWLj3aQIGjyvRhnJp61dDBopXCDexwMCPXm3T48sKr
         OPHA==
X-Forwarded-Encrypted: i=1; AL+hErFxH1frryO1K2lQ4u56CSamCYfyaJ9K1Cpj1HardAfSdDVaPmJVzACk38CxAfAeuiHDLR6I6yKTCZWB2D8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Q/NTCzb6T36OLHmTEIhWnIzO84jJ+v/y2ddO87RFHGI/azkkv
	W9OdE8lP195OCtw7liAG5s17m5tMjrG6C3OhsyTBPhZtOFkuaARM43ud
X-Gm-Gg: AZFdTZfT8m7V5UOwlswVFaqo1Fb/arfTvyEvDJJp1tFHS4tZ+UQB8o8L4UXFIBb6zOa
	Ew1QdLJ/gHhg9EJwlym4dPVRfreoyhm0F9PIhUa+LD3//lNDaOu6GlwzWX7v3wXyOF5KPR/IurQ
	Urn7o3OvUCTdasrj1r++I200zMMBa5T0H41SGTDB7caNKZ3oFp0Hh/Al1FL4kR5+u+gEGsQdPJA
	zwLppk/D2ZaSQMblAJT0slLZjc1hhmUUal19Nw+pOoJQm8ooGtAz0p7tKsiZqPV55KVlRdPHPzt
	kpX+bAlywz9NQgrBwMgrr4kff/Z3AF31+7LRs4BFsD8g6RQJu7OeJvn2J5Mkc+jDIP+w0T/1yIp
	Q5brk9Dp7nS8+Ph0ShVg92M/en2PohPiK6Gubgl//cQWYPztSvzceffl1fGCB/c9cSE1ic0oiLf
	fj/8loW4gS9bOR4e2cn5a7nuNKe8gwy8ZIID+50VqnFl9oJduR3FHSPnTIEtwVz3rZuUsWbzGq6
	xe9Q9BARXZ+BBnBtOeusNUYyiFWMKnkkEBOvQbLzlyG7vjTiljfADpeXdtWJCKGbr4rYAJUfa8x
	B4vzxBdjvYP1s+9xtyB0xYoDbYikKIGPPLyL2DNjImT3OSGdHSie+uogWYCDbX5r2pBwD0jb/0n
	1TsZ4bjwxf7j5fcQJY1LuUmu6VlwQFca26OM56G+14QOo4PtrTQ==
X-Received: by 2002:a05:7301:2419:b0:367:185e:867a with SMTP id 5a478bee46e88-38571027a5dmr45910302eec.38.1796287526754;
        Thu, 03 Dec 2026 00:45:26 -0800 (PST)
Received: from [127.0.1.1] (M106072044160.v4.enabler.ne.jp. [106.72.44.160])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385677c371esm126578272eec.23.2026.12.03.00.45.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 00:45:26 -0800 (PST)
From: Krzysztof =?utf-8?q?Wo=C5=9B?= <krzysztof.wos@gmail.com>
To:
 Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>
Cc: kvm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH] KVM: x86/mmu: Skip hugepage recovery on ranges with active
 invalidations
Date: Thu, 03 Dec 2026 08:07:33 +0000
Message-ID: <179628525375.378593.18062933948337352088@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Skip promoting a non-leaf TDP MMU SPTE in recover_huge_pages_range() if
an in-progress mmu_notifier invalidation overlaps the candidate hugepage
GFN range [iter.gfn, iter.gfn + KVM_PAGES_PER_HPAGE(iter.level)).

host_pfn_mapping_level() requires callers installing new mappings under
mmu_lock to ensure no mmu_notifier invalidation is in progress for the
target HVA range (either via mmu_invalidate_retry_gfn() or by already
holding a valid mapping covering the entire HVA range).  Unlike
kvm_mmu_zap_collapsible_spte(), which only zaps 4 KiB SPTEs,
recover_huge_pages_range() promotes a non-leaf SPTE to a present 2 MiB
or 1 GiB leaf SPTE in place via tdp_mmu_make_huge_spte() and
tdp_mmu_set_spte_atomic().

Because tdp_mmu_make_huge_spte() succeeds as soon as any single child
leaf SPTE in the range is shadow-present, having a shadow-present
non-leaf parent SPTE does not guarantee the absence of an active
sub-range invalidation on another GFN within that hugepage.  If the
primary MMU runs kvm_mmu_notifier_invalidate_range_start() on a 4 KiB
sub-range of a 2 MiB THP (zapping that 4 KiB SPTE and releasing mmu_lock
while mmu_invalidate_in_progress remains non-zero and before the host
PMD is split or cleared) concurrently with disabling dirty logging,
recover_huge_pages_range() can still observe PG_LEVEL_2M from
host_pfn_mapping_level(), synthesize a 2 MiB leaf SPTE from a surviving
sibling 4 KiB SPTE, and install a stale present mapping covering the
invalidated sub-range that persists past invalidate_range_end().

Checking the full hugepage GFN span against mmu_invalidate_in_progress
and mmu_invalidate_range_start..end while holding mmu_lock for read
prevents installing huge SPTEs over actively invalidated sub-ranges, as
starting or expanding an invalidation range requires holding mmu_lock
for write.  When tdp_mmu_iter_cond_resched() drops and re-acquires
mmu_lock (or tdp_mmu_make_huge_spte() / tdp_mmu_set_spte_atomic()
retries), control loops back to retry: and re-evaluates the overlap
check under the newly acquired lock.

Found via TLA+ concurrency model checking and LLM-assisted static review
of TDP MMU invalidation paths on commit d06ce6f1eb5e, and manually
verified against the mmu_notifier locking protocol.  Build-tested on
x86_64 (GCC 15.2.0) with KVM_INTEL=m, KVM_AMD=m, KVM_WERROR=y,
KVM_SMM=y, KVM_XEN=y, and PROVE_LOCKING=y; no runtime reproducer was
executed for the concurrent dirty-log teardown and sub-range THP
invalidation race.

Fixes: 13e2e4f62a4b ("KVM: x86/mmu: Recover TDP MMU huge page mappings in-place instead of zapping")
Cc: stable@vger.kernel.org
Signed-off-by: Krzysztof Woś <krzysztof.wos@gmail.com>
---
Base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106

 arch/x86/kvm/mmu/tdp_mmu.c | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/arch/x86/kvm/mmu/tdp_mmu.c b/arch/x86/kvm/mmu/tdp_mmu.c
index 44dad106f..ce496e3d3 100644
--- a/arch/x86/kvm/mmu/tdp_mmu.c
+++ b/arch/x86/kvm/mmu/tdp_mmu.c
@@ -1750,6 +1750,22 @@ static int tdp_mmu_make_huge_spte(struct kvm *kvm,
 	return -ENOENT;
 }
 
+static bool tdp_mmu_invalidate_in_progress(struct kvm *kvm,
+					   gfn_t start, gfn_t end)
+{
+	lockdep_assert_held(&kvm->mmu_lock);
+
+	if (likely(!kvm->mmu_invalidate_in_progress))
+		return false;
+
+	if (WARN_ON_ONCE(kvm->mmu_invalidate_range_start == INVALID_GPA ||
+			 kvm->mmu_invalidate_range_end == INVALID_GPA))
+		return true;
+
+	return start < kvm->mmu_invalidate_range_end &&
+	       end > kvm->mmu_invalidate_range_start;
+}
+
 static void recover_huge_pages_range(struct kvm *kvm,
 				     struct kvm_mmu_page *root,
 				     const struct kvm_memory_slot *slot)
@@ -1796,6 +1812,16 @@ static void recover_huge_pages_range(struct kvm *kvm,
 		if (iter.gfn < start || iter.gfn >= end)
 			continue;
 
+		/*
+		 * Do not promote to a huge SPTE if an in-progress mmu_notifier
+		 * invalidation overlaps the hugepage range, as only a subset of
+		 * child SPTEs may have been zapped while the host mapping is
+		 * still huge, violating host_pfn_mapping_level()'s contract.
+		 */
+		if (tdp_mmu_invalidate_in_progress(kvm, iter.gfn,
+						   iter.gfn + KVM_PAGES_PER_HPAGE(iter.level)))
+			continue;
+
 		max_mapping_level = kvm_mmu_max_mapping_level(kvm, NULL, slot, iter.gfn);
 		if (max_mapping_level < iter.level)
 			continue;
