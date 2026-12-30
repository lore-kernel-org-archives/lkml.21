Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798663751;
	b=gyWCPJLKx4+16ukIw7AghoZbdPDZxVymgFZCzjErTy26J5NkyTI/+r0GQ7wX0XYDQK5V
	 987cIloU4boY6XW4PhTeCeMRT5hjH5TlUSbrRMGdCfGQLQW/rVbAYgBGvJWmAOYPdSAem
	 4AtX06XNDAM3yuocAiF76dKljTWuALzXKN4S9dlhJXWr7BU7NITyodqqWWb2aKV4ZS0Zu
	 qzG99sJ85LGEpr65BfZfilHexokCEVfVfBsOTQzQFG/oy1GI4xKCCEHQSV0jqk2/zkgJ+
	 DAYLe7eLEmOQom41G7eOqhi35wgT7NXLJtUfbgnNbg2UN8KHq4W5Hn/KVeh8RZWXIcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798663751;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fIc7WodUzBYtNxhHspJn3xYcv0dfIOLVIPI4zoBGNh0=;
	b=s8QUMg8wA8JMcCqwUX0j0u+oOXqvtDl89Nb8PeOEuBZv2nKmAJ+sLh+wU/phZLi0f2an
	 cWzbS5ZVTsScRAk9uAUrE46M7Mn5YknDv8Hr5/FTkzx4giF3EwjXPRVIrCuXuTzkIedv7
	 dZaQwjJFtkWpst9P7Bai7pYfXIshi0pfXM7OX4g1XH5w8viIJD3CDtme6SMH97rjEVg1V
	 X/dxmMlmImMTp8vjseCJsv09BQ0t2sZfmoEDlYlcKis3k19+Bu1IUWg3DNP3If/M9JXo5
	 JaeuJpFBLZ2pSFk7I8wmWJ/9vyqWhHATZRnTzx6kx+RMFDDbuCWKvEenS9Yx3SmTqww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=edera.dev;
	spf=pass smtp.mailfrom=edera.dev;
	dkim=pass header.d=edera.dev header.i=@edera.dev header.a=rsa-sha256 header.s=google header.b=kxxYx+EI;
	arc=none smtp.remote-ip=209.85.219.42
Received: from mail-qv1-f42.google.com (mail-qv1-f42.google.com [209.85.219.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB1C3606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 20:49:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB1C3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=edera.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=edera.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=edera.dev header.i=@edera.dev header.a=rsa-sha256 header.s=google header.b=kxxYx+EI
Received: by mail-qv1-f42.google.com with SMTP id 6a1803df08f44-92489d5040fso64109386d6.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 12:49:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=edera.dev; s=google; t=1798663750; x=1799268550; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fIc7WodUzBYtNxhHspJn3xYcv0dfIOLVIPI4zoBGNh0=;
        b=kxxYx+EItStU0OnqB1kxvhFoAqKBzNHWwa+WOF+yKeSR+9xIGstoKiTSYVy5OBEpcR
         +G2KwBHBSNDBxVHO8OlLTudWNo8aXQbnxnWvujTL3UAm9MVd4nnOkN3h9BbzmtjxQSNe
         3lhFmKh7cpOz+cjV1+lIH/nX1EhOF4d8KmnIptu9BllQ0p0FhenIDcByHhe0VZyfmh4Y
         TcmMWCzk9yUJg8vdmV/VG1dWEhHIaxRnVZ03HMwMPmHss7ZBIxLR7cTRtmDo/O3ZqF9k
         f0cb12KdAXFAZlBCzxadDlpOI80w2ZGQfQYBL8S9bpCEWO+KP//IFRGxDduCckrLrhkm
         tqCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798663750; x=1799268550;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fIc7WodUzBYtNxhHspJn3xYcv0dfIOLVIPI4zoBGNh0=;
        b=b63rMDNCVlVN309y1yPwvNLGwLtXRZZAX7bRLTo1hUv1VUJrw92wa1KDYGTTtcgNFr
         AfFY5Itxys/ma5oSMyAB0reXiSDAh8ZONPBYKmlNqFfF3dK7xgt5B+uFAl96EOuU/JI6
         iOJKNq9pD8enIuI2prPr1/QWaNjeCdcfDGgcLQ/yDmjh90akxYAbnxYrWZqdAMNfaWoc
         Qcf28gIq4ocSUaMMJFpnN7ByUvEUUFYmEH6zYn4QFRKp32FaM5iAsAeqMD7jTZeBNKOE
         8NQBC/VQHp3seomnbktLghOpM+CaBEmJ8FOm3+k/R/rJgRuS/mw0VW8IrWp/uAXemnMk
         zYwg==
X-Forwarded-Encrypted: i=1; AL+hErFxDOCZtaVvVCr1uAY6jr+uvj+/kDbxAI8Rm55nBBcZBy6eTk5zkK6Qbqp1MwlWZivs9Kfrf+IE3SO5k+0=@vger.kernel.org
X-Gm-Message-State: AB4q+uG01h+o0vgsUmLCe02NOYCThqII1q3vOmbuFwir2vGF1nlwxMq+
	P+QJrQ1cHZkCwgRccnFUk2nNAgfyN00DOtlecjMzz3n5osHkNGOtyEgusNpfVjWL9wU=
X-Gm-Gg: AZFdTZee95NTFe/Vdnhw+CYKD410WIPtX69hnQ91h6lozVkVNOz0iG1Fv+Aqeh6aFRI
	1kjxfZ3d6c1LPAqiHBnpbgFQO3WL8JUZMvAHfpKt7T31wya6gr5lZWN+6LdcQNncimIJfNSZH9O
	V1nw3XogBXUGboKHI20huPS4b6OGyjDDXRWw70IWk7GEA1Jji24+3FcUGqq3WRKG117uwE25wjX
	m+l52hvWc429TNiGGkJ7xPUt2qlusKzpplfbubHEsaMDsBMomaqk08p1+6/xLZS9bw86NiRCVua
	JB7mC0Z1IeNSKPKjCL8o50RVpgVP0ZBidw09jWyfnqchC7BQ+rUCIOE4jJ6kYbCzmOTjEEfKk1T
	nX3FwkNlJ73PPRq1lZ8/2fj13HAb91vhRNe5RXYcS5i9h1T6IIteYJC1s0PgZNIHctieGNn3593
	HEoQ/1lCXMjIv1oe/Xk4aIp3yuUu+PHlaefWDlk3Plw+2fofupdhVzYqK5t6DPTCPrNSTWDhmPv
	xZuBWWK6zB6i1gMNAGdiV/xoGHuAGRST1puup4N0CMSsdZd0h7+OUJXewArWI1CBl0oSysrxwqd
	0vW/vumVrQ1rjO6lqk831brCnXhS9HPr1lYoafpm/nyrN0sYqpjItj10peUEbNbmi4J3iI67xYC
	1DsWucZPQY92s
X-Received: by 2002:a0c:f40f:0:b0:926:550e:7ce8 with SMTP id 6a1803df08f44-926550e7de1mr425191266d6.38.1798663749469;
        Wed, 30 Dec 2026 12:49:09 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4040:2e8e:1200:1186:5e5a:69b5:2d93])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9248314a9basm270394986d6.21.2026.12.30.12.49.08
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 12:49:09 -0800 (PST)
From: Kavitha Daula <kavi@edera.dev>
To: Juergen Gross <jgross@suse.com>,
	Boris Ostrovsky <boris.ostrovsky@oracle.com>
Cc: Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H . Peter Anvin" <hpa@zytor.com>,
	x86@kernel.org,
	xen-devel@lists.xenproject.org,
	linux-kernel@vger.kernel.org,
	Kavitha Daula <kavi@edera.dev>,
	stable@vger.kernel.org
Subject: [PATCH] x86/xen: clear the user pgd pointer when freeing it
Date: Wed, 30 Dec 2026 15:49:03 -0500
Message-ID: <20261230204903.50697-1-kavi@edera.dev>
X-Mailer: git-send-email 2.50.1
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

For a 64-bit PV guest, xen_pgd_alloc() stores the address of the user pgd
in page->private of the kernel pgd's page. xen_pgd_free() frees the user
pgd, but leaves the pointer in place.

page->private shares its slot with ptdesc->ptl. Since the commit below,
pagetable_dtor() is also called for the pgd, and it frees ptdesc->ptl if
the page table locks are allocated separately. This is the case when
spinlock_t is larger than a long, e.g. with DEBUG_SPINLOCK or PREEMPT_RT.
The user pgd, which was already freed, is then passed to
kmem_cache_free(). With PROVE_LOCKING enabled, a PV dom0 crashes during
boot:

  BUG: kernel NULL pointer dereference, address: 0000000000000000
  RIP: e030:kmem_cache_free+0x9f/0x430
  Call Trace:
   <TASK>
   pgd_free+0x111/0x170
   __mmdrop+0x57/0x160
   dma_resv_lockdep+0x2b9/0x390
   do_one_initcall+0x41/0x220
   kernel_init_freeable+0x22d/0x440

Clear page->private after freeing the user pgd.

Fixes: d95936a2267c ("mm: introduce ctor/dtor at PGD level")
Cc: stable@vger.kernel.org
Signed-off-by: Kavitha Daula <kavi@edera.dev>
---

Notes:
    Tested on f69035c81d74 with PROVE_LOCKING, as a PV dom0 under Edera's Xen
    4.22 tree (in QEMU). Without this patch, dom0 crashes during boot. When
    booted with slab_debug=F, it warns that the object is not in a slab page
    instead. With this patch, dom0 boots and runs 2000 short-lived processes
    without warnings, with and without slab_debug=F. PREEMPT_RT was not
    tested.

 arch/x86/xen/mmu_pv.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/arch/x86/xen/mmu_pv.c b/arch/x86/xen/mmu_pv.c
index 377c3c0d9..6263af162 100644
--- a/arch/x86/xen/mmu_pv.c
+++ b/arch/x86/xen/mmu_pv.c
@@ -1493,8 +1493,14 @@ static void xen_pgd_free(struct mm_struct *mm, pgd_t *pgd)
 {
 	pgd_t *user_pgd = xen_get_user_pgd(pgd);
 
-	if (user_pgd)
+	if (user_pgd) {
 		free_page((unsigned long)user_pgd);
+		/*
+		 * page->private shares its slot with ptdesc->ptl, which
+		 * pagetable_dtor() frees if it is set.
+		 */
+		set_page_private(virt_to_page(pgd), 0);
+	}
 }
 
 /*

base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.50.1 (Apple Git-155)

