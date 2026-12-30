Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798639310;
	b=4QZIHDyDnd3Cm2Lp17M3nahyVj8lSNi6ab3jNaUIoenJZxzQ0ZG1T0BQmwaHyU4dL2HS
	 sMg7csiUVZyj9wMJWQ9fOHNntky07L7IutYlYoeoQIiMBBeyhHmMA2cC408KKGzh0e4e5
	 McDnE8yyQIgRgKNY+UXDmp01hPnzx5NiS5Fo7QblxgmmE0p9HGBuaY7OsnZlycBT5vUsx
	 j8O+kBxluMhWcloK4vxcKyuRxPmF1cgROb7MfMcRoT3MtpKOfIufo4v1Q41wIStsW94p0
	 3giFvrL19SFXABkxQAEyCXfqEPhAImbRvxgmVO7dTnP5SDutK3VZkgGQ5zP2zSdrihQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798639310;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HfH9ek3gkM/6UAl4IgwXl8dwoIFd6ZBTlzZwtkuQweg=;
	b=am1r0donIik8St3Lhd27jEcfYjWYmEqkzRfEomKPAcodf8QTgGNWkXfChaeXPLJBzci4
	 +VxtyQqK9771/R9HQh4jTI1Z0b0S8ux0cxyw16mgHv8u+3ZXdD70c8Nnjuh1KEfaSESTx
	 esc5TqZ7zbZRMQOcJ5J16yjRLavPja13OYJcYety0JxPY8oYTxKN9Td4vnREFgIwg0PIA
	 2hBCJxuUSHRHx7NsdFfYO5izrR0eDc1tLfxGTfzfdyIBUzA9loe2Ce4XiGvyfVOxxvaij
	 U+g7GCKj8roxrPBAu8WtkiD3JUcHF4etaz/FNyT2xd8mkfImzOiafQdpvPJOqwpbPzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X9HCSX+W;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0C98606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 14:01:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0C98606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X9HCSX+W
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4f15bc78ad7so2293831f8f.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 06:01:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798639308; x=1799244108; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HfH9ek3gkM/6UAl4IgwXl8dwoIFd6ZBTlzZwtkuQweg=;
        b=X9HCSX+WOc7pXMhJf94eVahV8jARjpNho8zvxR8fjLdQOHPZ1xsQEFkFpmap2YzxDN
         0UG7nO8equhMcpEO3JzHGIPfAp235UE8wPeTGfq62QdyJVUbE9uFChgN+xJPlFP8zXyx
         4AEo1PqsdeXaEhqCLubAHjwITpHx6UGaUnoXlG6A2nIZYHBNPu2sad4FCTt1YTdK7AIx
         Cj5vlrJ+U2sVdrVxm03I7gZWaR9WoMHSSSgVxZfPsWx768Ttb5PTMWirH3YAngn+dHlT
         pifx/hLD9uYmJcOqgPgUXqdsX7iWAxlqOG32OV2QZhiYddXDYRcWEuSg9IelGQwQWCpn
         jaAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798639308; x=1799244108;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HfH9ek3gkM/6UAl4IgwXl8dwoIFd6ZBTlzZwtkuQweg=;
        b=F95TKsTkJxs+isfOo0bBfOKqsk6uhRIOQ3OG3zBaZOO8qoXJ/G7mzYpXK6Mqor42Bo
         U03jsjOuvF0LKOAI/+sQiI9rPVVGguhXq+xZVYBSpQdkhlbTKOJL22jggzKGEcWNV9EM
         34cowuw6spXp3wuU6Wmgf9ZRkqu6FKnxCY3iUUybH52B2Sj3mrZxwTgETfZ9bxzN3w6I
         W+NqkNpHRczUe3K+NfEaAvoXkUXiCSLq6HbxPtlEezp3YxHwV1kMwk2SH9qZQbhZi8kV
         Eu8QYdOyXdIlOqcaUprAJCDRBMcnIMGq4G3pE7ab2iBgPAjVeBL45LORRDiLQBSuQaum
         04Gg==
X-Forwarded-Encrypted: i=1; AL+hErFp3Mwd900FaLM1mfu6KHPZsPC1yVvrIViI6uon4uhAh2mrRkGgycQtTJii8SiZaku1xpeebyukephJFrE=@vger.kernel.org
X-Gm-Message-State: AB4q+uG01w1RUYfhfMWQCI+DClEDmQpSFJDpHX+AmW5fGazlB9u81PqV
	YmUCsPpC0Kxk0hKMKXBLXeB8oJj0o9GYqaAyCkc2VrOPSkPN2aO+BdbQ
X-Gm-Gg: AZFdTZcwO8tC3KFwqq+7PNMq6WrhR6W6FbitVVDeeKBHgnLMqJZYFl7T2xfoQuSQ31c
	b0Q/zgrlSV8lOK8ccCMrsaCcLU5MKnfQ4Y1bGbIYYw10qZZQeio9h/AcFOIhsTjTlkG6LD3d/Ji
	UA0Uqe0UY4d8fD3x2N/kMIbwZvTtCBRScOOp+Q7gQWqTgfnaNGbDk68k3ytG1qe1/vls/SGE+3O
	zLk+JdneDvbDOCPsfkF8HoNVBXg+N+gcrVDcJtj5J0PpWJiQca3hAVIOe5kcsYXzabXkcbE7k5G
	64nl7vE37JWFfFpqXCHbs5AQ/8XnZvmjcgri/8vH2p8TWSjw1mT/7p583h1eCyc5pSxg+e8p7Nn
	kFOVftfIRUfWqIMdAhw4QLLSZIJ+Ox5zIJkPVug/YSQQSjUOIaFXoTQAgGkNlfRcprEh2CyWANM
	mI29xFgrcqrPR/hCJU0IfRcc8xiU5ZfBEGHurEVutznLiIIKL3zwOOgUAS4dhlHIJ0xxLL6nx84
	OX6WBeBMxc71FNknj+l3s2ViIzZ6pBlzxfJIwWVw/SjeLVMnhyyDE2yFHUxlpg8i4Eh3bg7jfKb
	NqPa9WH24G3vibuCsUW8QybiBsx4Hsly6qpylz7S2R565oKj94KfWUoujr55ZNRi3SAf3yg=
X-Received: by 2002:a05:6000:2f86:b0:4eb:b9bb:6c48 with SMTP id ffacd0b85a97d-4effe8b8679mr40511603f8f.33.1798639307867;
        Wed, 30 Dec 2026 06:01:47 -0800 (PST)
Received: from 192.168.1.242 ([41.82.70.235])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13f133095sm36713940f8f.14.2026.12.30.06.01.46
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 06:01:47 -0800 (PST)
From: Alassane Ndoye <aloutndoye.an@gmail.com>
To: mhocko@suse.com
Cc: akpm@linux-foundation.org,
	rientjes@google.com,
	shakeel.butt@linux.dev,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Alassane Ndoye <aloutndoye.an@gmail.com>
Subject: [PATCH] mm, oom: drop the VM_FAULT_OOM warning from pagefault_out_of_memory()
Date: Wed, 30 Dec 2026 14:01:26 +0000
Message-ID: <20261230140126.36833-1-aloutndoye.an@gmail.com>
X-Mailer: git-send-email 2.54.0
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

pagefault_out_of_memory() prints

  Huh VM_FAULT_OOM leaked out to the #PF handler. Retrying PF

when a page fault failed with VM_FAULT_OOM and there is no cgroup v1 OOM
to wait for. Commit 60e2793d440a ("mm, oom: do not trigger out_of_memory
from the #PF") added it to notice faults that return VM_FAULT_OOM without
a failed allocation.

It also fires when nothing is wrong with the fault path. If the only task
in a memcg has oom_score_adj set to -1000 and the memcg is at its limit,
the charge fails and each fault ends up here. The OOM killer has already
reported that there is no killable process by then. The warning adds
nothing to that. It names neither the task nor the fault handler, so it
is not much help with a broken handler either.

Drop it, along with the fatal signal check that only guarded it. The
fault is retried as before.

Suggested-by: Michal Hocko <mhocko@suse.com>
Link: https://lore.kernel.org/all/azTn6LM9GN9YkXrs@tiehlicka/
Signed-off-by: Alassane Ndoye <aloutndoye.an@gmail.com>
---

Notes:
    As discussed in the RFC thread linked above. I am dropping the
    throttling part of that RFC.
    
    Tested in an arm64 VM with a small custom config: the warning is gone,
    the OOM report is still there, and test_memcontrol passes 19/19.
    
    Also applies to linux-next. oom/for-next needs git am -3, because the
    line after the function differs there.

 mm/oom_kill.c | 12 +-----------
 1 file changed, 1 insertion(+), 11 deletions(-)

diff --git a/mm/oom_kill.c b/mm/oom_kill.c
index e025efb35..29768246e 100644
--- a/mm/oom_kill.c
+++ b/mm/oom_kill.c
@@ -1216,17 +1216,7 @@ bool out_of_memory(struct oom_control *oc)
  */
 void pagefault_out_of_memory(void)
 {
-	static DEFINE_RATELIMIT_STATE(pfoom_rs, DEFAULT_RATELIMIT_INTERVAL,
-				      DEFAULT_RATELIMIT_BURST);
-
-	if (mem_cgroup_oom_synchronize(true))
-		return;
-
-	if (fatal_signal_pending(current))
-		return;
-
-	if (__ratelimit(&pfoom_rs))
-		pr_warn("Huh VM_FAULT_OOM leaked out to the #PF handler. Retrying PF\n");
+	mem_cgroup_oom_synchronize(true);
 }
 
 #ifdef CONFIG_MMU

base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.54.0 (Apple Git-157)

