Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798196449;
	b=MWzo6nNaS8KPbtB/jKEKvDv8fdIy/rHZmBFL3e3NMykGvg1Uu/3ZUH4ROWogHg08rVJR
	 1qO6t+wmAA7rY9xNz+lZdg71j2Wj+cZsBxsFN/uurm86CrBwXWt6P+CTTsr/lNjdTxXIu
	 tBUBBZcL8K5rBxqoupo2GPQykmYsVf79zI/suodqGy539lE7pqff3SycomPd7Y0UxhRaq
	 J7PswafwsuVL5us5sX0+r12Y3FVCf07VBNmF7a/1XcmZgPWrELGCyptrTmKrHK6t2/KeV
	 FS3V6RvpEpkfCbzRRMz3vj5dSlkd0c8LxqOVPlkEDXEQzwo+uXYtAROtU9N0WghCSSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798196449;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=J2HOU+hnwDb96koRBlpeWVRfe8bxGpKSXN1xVxcHNgE=;
	b=eh2mvY5M3oEHyUp2Vp2nHm2Kx5Ug18EtiPySgXwaJtqP3FA5uykoaXxt1sSdRrfkoig8
	 8qGPD7ZFZH3rxhfPhJIaT4aSuQwdHyvEwpuWmtDZiemfL2HDDkbbE4xEPquqreanriC/Y
	 dIrb6X0D6on1QnQv8Nt/AuAkuJWYE+GLWGwFx4ELHJ1MmWVZmINoHkvaFCLMgYEkwlQ6k
	 iv+VdL4NgZxRvRctHxrqgDK53FCJr1JgXbCudQH7CB0c7S4PAQR64Aksq01b8QEXDzEM8
	 acZL8Em3zehNXSFV+988Yu4ZgKIPLt8vy9CLnqzj1Xbu2mgxIMypt/ouL/PwI3SO9ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=RGAvbFob;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08728606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 11:00:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08728606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=RGAvbFob
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=J2
	HOU+hnwDb96koRBlpeWVRfe8bxGpKSXN1xVxcHNgE=; b=RGAvbFobTmYXqD2ayw
	EEug12EUOj2iBSS3CF+c8/eYYmzJYLqA6+ZksdCYfpB+rcfdZIxSwhKFJw7cwqhu
	qtWbAXfBDUC7nWjY9u52awCxgVyjG+vgwhDmOGU9Hbrj/xMJR6VdQASZpsj5wqCn
	C+FUGwjHQNket6hbsda00BEVw=
Received: from 5219-2604 (unknown [])
	by gzsmtp2 (Coremail) with SMTP id PSgvCgCnryi5TC5raxtINA--.16868S2;
	Fri, 25 Dec 2026 19:00:19 +0800 (CST)
From: Xionggui Chen <evers_chen@163.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Uladzislau Rezki <urezki@gmail.com>
Cc: Lorenzo Stoakes <ljs@kernel.org>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Xionggui Chen <evers_chen@163.com>
Subject: [PATCH] mm/vmalloc: Clear stale vm_struct pointers to avoid kmemleak false negatives
Date: Fri, 25 Dec 2026 19:00:06 +0800
Message-ID: <20261225110006.10648-1-evers_chen@163.com>
X-Mailer: git-send-email 2.53.0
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
X-CM-TRANSID:PSgvCgCnryi5TC5raxtINA--.16868S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7uF4rGr4xuFWkJw18uw18uFg_yoW8uw4UpF
	WrKwn8KwsxJF1UKrsxZ3y8t3s29w1kKayUJws3Z3yFvwn8KFW7ta93tr45Zr9Ykrs5G3Wa
	qr1Ygan3ua15GaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0p_sjjrUUUUU=
X-CM-SenderInfo: xhyh22pbfkv0i6rwjhhfrp/xtbC6wOps2suTMPjuwAA3g

From: Xionggui Chen <chenxionggui@lanxincomputing.com>

After remove_vm_area() unlinks a vmap_area from the busy tree, the
descriptor can remain on the lazy list after the caller frees the
associated vm_struct.

Kmemleak scans the vmap_area from rb_node to the end, including the
vm pointer. If another vm_struct is allocated at the same address,
the stale pointer can give the new descriptor an extra reference.

Kmemleak passes surplus references to the corresponding vmalloc
allocation via excess_ref. Together with vm_struct->addr, this can
satisfy the minimum reference count of two and hide a leak.

The pointer clearing was previously performed by remove_vm_area(),
but was dropped when the lookup and removal paths were split.

Restore the clearing after saving the vm_struct pointer locally
and before handing the detached vmap_area to the lazy free path.

Tested on a 32-CPU RISC-V system with CONFIG_TEST_VMALLOC=m.
The baseline and patched kernels both completed 20 test parameter
sets with 1758 passes, no failures and one expected allocation
failure each. Both kernels included the same SLUB change.

No deterministic reproducer for the false negative was obtained.
The standalone patch was verified against Linux 7.4-rc1, but
the upstream-only patched kernel was not separately built or booted.

Fixes: edd898181e2f ("mm: vmalloc: avoid calling __find_vmap_area() twice in __vunmap()")
Signed-off-by: Xionggui Chen <chenxionggui@lanxincomputing.com>
---
Tool assistance: OpenAI Codex and ChatGPT assisted with source
review, test automation, validation and changelog drafting.

 mm/vmalloc.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/mm/vmalloc.c b/mm/vmalloc.c
index f7aa4686fe5b..c978b6dace12 100644
--- a/mm/vmalloc.c
+++ b/mm/vmalloc.c
@@ -3380,6 +3380,7 @@ struct vm_struct *remove_vm_area(const void *addr)
 	if (!va || !va->vm)
 		return NULL;
 	vm = va->vm;
+	va->vm = NULL;
 
 	debug_check_no_locks_freed(vm->addr, get_vm_area_size(vm));
 	debug_check_no_obj_freed(vm->addr, get_vm_area_size(vm));

base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4

