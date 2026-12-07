Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612969;
	b=POsRgkOvGjeID4YmLHY3sZ+P49hcncnrTFf7AucniK4QFSFTWCq/dFwdOAm/rK6H4anv
	 a1KAOrOHlWTGSxwqYDnyFnZOTH2l1rE7Nm3d/saO+UM6V0J2KBLlPRi7H67Z2PjAkvaHh
	 0z/aIG6E8IqLn8I+jJJJiAIAZsHnsYIMUhg09qEgfNtwi8XKdCXLBN1N1fk03+YzjvAO5
	 Yveiak5mA4BWjQ8HKo56ml60LBNHAn73UE0TfbZHnK21udmDqJeTAt1jQcPhAs9rO/7/7
	 sUNs44TrNxIVKiaWPqOO/hyovIlCEMl+ldc7N6rn8WQci0sIp6CXGSGylBmFMGYbrig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612969;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=8c/YOFfDy6tM67Yz63oTJ6EAhuHg2+MAD/YDzL343f4=;
	b=R0Vj8wbT9K+tSRI376TE1XwVM3WSWjZTPSXz/6q5pAbeEnM6EE0nwhG11MX+wQ16J/ck
	 O664NEDteBRFq3P3genIQBKpPE3m5483cHxNsNfVCF8JLoGYgsbSUKlkKSRsfJ95zY4Gq
	 cRYUjk5nH1FaXiiGoJuBHL22YRZurKzIjGUBtnoJV+dK6FnMKQgp9YCl53Re16MKxtcZc
	 i9nqtEhKdyHzp0ixzAnUT+E0EMsZm/3dG0lvGj6u5UvtCKf5mVBrjvFLjA+qC/HYgXZVe
	 t63CSEcywoArMJmApQigG39Xwz5pjYneTy30/td2VCUim+gmnizS/pFVWBSnTZkWVww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=VS6whija;
	arc=none smtp.remote-ip=74.125.224.133
Received: from mail-yx2-f5.google.com (mail-yx2-f5.google.com [74.125.224.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABD7C606A33C
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 03:09:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABD7C606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=VS6whija
Received: by mail-yx2-f5.google.com with SMTP id 956f58d0204a3-67bfda43022so440699d50.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 19:09:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796612968; x=1797217768; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8c/YOFfDy6tM67Yz63oTJ6EAhuHg2+MAD/YDzL343f4=;
        b=VS6whijac8xdvBJUaX/+wZVN1ozhoVD3esgWmKrSCoSHplvL1mjDvA0TCN3ewuF7qV
         mHxzrFR7gJ/Z+1CtJtUZqd0+s/p7Z4FZmuekP/zdcJTd2KgOuSLTr7ZLbcTBBYwjnTny
         FYCv99kiUtZz28JM60gwH8Af3WwN1hYLHy46Y=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612968; x=1797217768;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8c/YOFfDy6tM67Yz63oTJ6EAhuHg2+MAD/YDzL343f4=;
        b=CPjsawSPu7NNgchV/WIX79ZcqE+rKENWgCMb9iQhfdr6uOn0tvg1FAm3ZYRsyWZnJI
         oLk6mIcIia8o0gFVr7HVWTog/FwwiCu8M7rrl8kChypVwbBtMJkpUcazsq9WVHUvlvUe
         aGp+ymTxEPXLf22J9pBr2+H/8H7nrVmUtGGEIf559sDvv7TXOFZGLWwABZdukg5R9nSY
         8dslrdrjNtq18zQhvxWxAIVc8qjxg4C4LCGSyKsbJDdvZYYWncPCq1s3FXly+Raw6+ix
         4YZZc7Glsx8ykU7hxxlHweKdB5GuG5u9YM+VVaO2CqvEKGIOEv+WfYK1aAm5CSK7rBw5
         ujSA==
X-Forwarded-Encrypted: i=1; AL+hErE3KLjXWVjdSArqqs186pdDZ8k18+0YC2KETB9JCLMkbBB4jRR6hKDOrYxZvhTA/Hsd44YBuHAisr3QLy0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFSAmt+pGAppOcWZdIngK2z2M+fC/QwT9ZM5d8EkZHN/DtMcMhZ
	QzvUphJVnBqJu7BD5aSaCSb51erfqz3ruF0qd2dnZn5Cf2NcEGc2Syxy32ehPZa6DUk=
X-Gm-Gg: AZFdTZf3LjkTeSyozFjkxAg9HeLwGH1n7Dk1ZNviU4mYFwNjtc6thPO02kGCtfcO10Y
	CNI8ZWMTXiaoO7eloj7P6h99i8GtEbtqUywyn32yAT/dkJeuXjxpx9joxNeftD7J0sYl78Q6g0L
	rmot+9trpVO6OBGGdsxeaXw4ozXXRf7uqZsnzWLtcFNMAlCTWbQ3d7veYG8xvp4IoNhzKwQcqgG
	IiLzkvwtUSyqMASU4p5TDuT49ydW8Qi92hePCF+w7L6VqVK1KRoL+jOZIawGCg//bQM/5NK06rg
	t/iBcraQKKS4ykIV5bepLQkafXSJ85E3qHgVZsCEGpg+9pQsUuYjJ+9r0OR46CtmWCEMkwa0CMV
	ZmJksxA8424nsYLaoO5PZRMUgKt87BLxkQear18eoqZZbHLibk5v5d+1+zjqAdX1VgAr2vUX4va
	fqMUmDzZ++W2Gxjavzql6PEWiXmMTosnvecdTtIGceezMCaROjK0ypYwB8GJUJWAzfDlDCwkS4i
	tA3EORmXzv4KwoAdYi+e6Y1lo2dvW7cV1brfPYkDSXa4B9WYx/syuDm9tXU2Wj7wX1Z41DOGtD2
	9W52VsK7eMMsM68FIzwNjrypa9g8fNQnf2M8HOSKXNy9ABPOLGb8lQocJIgiBCRMwiKnwplrido
	2haBKeSTU2dWfhZ3IJH7CvJIRRS/xDhIPRY/Bj1goSyiS1L0khsBbLD/Q33eLYy5pIWz5DS0+R+
	QhiQWH0gmBP3Ccp0sA1Zp1UwWQO1M8PBa/9s/UtuvMat1SUWPklOCKP6iByLMUhuuP5icg5bD0Y
	WGULO74MejWTIDuDHUuqsE=
X-Received: by 2002:a05:690e:191a:b0:67c:332f:3fdc with SMTP id 956f58d0204a3-67f7248bd41mr4262467d50.82.1796612967849;
        Sun, 06 Dec 2026 19:09:27 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0cd1e19asm3923302d50.18.2026.12.06.19.09.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:09:27 -0800 (PST)
Date: Sun, 06 Dec 2026 19:09:25 -0800
Message-ID: <52dee5b5e00d5f469729485690e981800184b5ce.1796415960.git.chris@chrisdown.name>
In-Reply-To: <cover.1796415960.git.chris@chrisdown.name>
References: <cover.1796415960.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v4 5/6] mm/slab: Support disabling KMALLOC_PARTITION_CACHES at
 boot
To: Vlastimil Babka <vbabka@kernel.org>,
    Harry Yoo <harry@kernel.org>,
    Andrew Morton <akpm@linux-foundation.org>
Cc: Hao Li <hao.li@linux.dev>,
    Christoph Lameter <cl@gentwo.org>,
    David Rientjes <rientjes@google.com>,
    Roman Gushchin <roman.gushchin@linux.dev>,
    Kees Cook <kees@kernel.org>,
    Marco Elver <elver@google.com>,
    GONG Ruiqi <gongruiqi@huaweicloud.com>,
    Jonathan Corbet <corbet@lwn.net>,
    linux-mm@kvack.org,
    linux-hardening@vger.kernel.org,
    linux-doc@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    kernel-team@meta.com,
    sashiko-bot@kernel.org
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

KMALLOC_PARTITION_CACHES creates several copies of each normal kmalloc
cache and spreads allocations across them. That costs a fair bit of
memory: Harry measured about 18 MiB more slab memory after boot on a 64
CPU, 64 GiB VM, mostly from under-used slabs [1]. It can only be chosen
at build time.

Add partition and nopartition options to slab_hardening=. Partitioning
is still enabled by default on kernels built with
CONFIG_KMALLOC_PARTITION_CACHES=y. When it's off, the copies alias the
normal caches rather than being created.

Unlike SLAB_BUCKETS, the config option still decides whether the code is
built, because with it every kmalloc() call passes a token and picks a
partition from it. Kernels built without it shouldn't have to pay for
that, so partitioning can only be turned on at boot where it's built in.

Let's leave kmalloc_type() unchanged since each index simply resolves to
the same cache when partitioning is off.

Link: https://lore.kernel.org/r/179312451613.474906.1475329637924619088@kernel.org [1]
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 .../admin-guide/kernel-parameters.txt         |  7 ++++++
 mm/Kconfig                                    |  5 +++++
 mm/slab_common.c                              | 22 +++++++++++++++----
 3 files changed, 30 insertions(+), 4 deletions(-)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index df77d75a1de1..0061767a99f6 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -7010,6 +7010,13 @@ Kernel parameters
 				When disabled, allocations use regular
 				kmalloc caches.
 				Default set by CONFIG_SLAB_BUCKETS.
+			partition, nopartition
+				Enable or disable kmalloc cache partitioning.
+				When disabled, the copies of the normal
+				kmalloc caches are not created.
+				Only available on kernels built with
+				CONFIG_KMALLOC_PARTITION_CACHES=y, where it
+				is enabled by default.
 
 	slab_max_order= [MM]
 			Determines the maximum allowed order for slabs.
diff --git a/mm/Kconfig b/mm/Kconfig
index 86b10b5f2d0c..7c1b09769fc5 100644
--- a/mm/Kconfig
+++ b/mm/Kconfig
@@ -265,6 +265,11 @@ config KMALLOC_PARTITION_CACHES
 	  limited degree of memory and CPU overhead that relates to hardware
 	  and system workload.
 
+	  The partitioning can be disabled at boot with the
+	  "slab_hardening=nopartition" kernel parameter, in which case the
+	  copies are not created and all normal kmalloc allocations use the
+	  regular kmalloc caches.
+
 choice
 	prompt "Partitioned slab cache mode"
 	depends on KMALLOC_PARTITION_CACHES
diff --git a/mm/slab_common.c b/mm/slab_common.c
index 9fadd8e723ac..ddae8721ba4c 100644
--- a/mm/slab_common.c
+++ b/mm/slab_common.c
@@ -422,9 +422,13 @@ static struct kmem_cache *kmem_buckets_cache __ro_after_init;
 bool slab_buckets_enabled __ro_after_init = IS_ENABLED(CONFIG_SLAB_BUCKETS);
 EXPORT_SYMBOL_IF_KUNIT(slab_buckets_enabled);
 
+static bool kmalloc_partition_enabled __ro_after_init =
+	IS_ENABLED(CONFIG_KMALLOC_PARTITION_CACHES);
+
 static void __init slab_hardening_set_all(bool on)
 {
 	slab_buckets_enabled = on;
+	kmalloc_partition_enabled = on && IS_ENABLED(CONFIG_KMALLOC_PARTITION_CACHES);
 }
 
 static int __init setup_slab_hardening(char *str)
@@ -443,6 +447,10 @@ static int __init setup_slab_hardening(char *str)
 			slab_buckets_enabled = true;
 		else if (!strcmp(opt, "nobuckets"))
 			slab_buckets_enabled = false;
+		else if (!strcmp(opt, "partition"))
+			kmalloc_partition_enabled = IS_ENABLED(CONFIG_KMALLOC_PARTITION_CACHES);
+		else if (!strcmp(opt, "nopartition"))
+			kmalloc_partition_enabled = false;
 		else
 			pr_warn("slab_hardening: ignoring unknown option '%s'\n", opt);
 	}
@@ -1032,10 +1040,16 @@ new_kmalloc_cache(int idx, enum kmalloc_cache_type type)
 		flags |= SLAB_CACHE_DMA;
 	}
 
-#ifdef CONFIG_KMALLOC_PARTITION_CACHES
-	if (type >= KMALLOC_PARTITION_START && type <= KMALLOC_PARTITION_END)
-		flags |= SLAB_NO_MERGE;
-#endif
+	if (IS_ENABLED(CONFIG_KMALLOC_PARTITION_CACHES) &&
+	    type >= KMALLOC_PARTITION_START && type <= KMALLOC_PARTITION_END) {
+		if (kmalloc_partition_enabled) {
+			flags |= SLAB_NO_MERGE;
+		} else if (type != KMALLOC_NORMAL) {
+			/* Use the normal caches, which have already been created. */
+			kmalloc_caches[type][idx] = kmalloc_caches[KMALLOC_NORMAL][idx];
+			return;
+		}
+	}
 
 	/*
 	 * If memcg_kmem is enabled and this is a KMALLOC_NORMAL or
-- 
2.56.1

