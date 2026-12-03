Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796269264;
	b=we8U5XTq8bkFOyHDOHDUtAhfU2dciM9398b9NYnxH82izQFGaHOZzoUzDupfgHShxRPp
	 5kpcvifBCaTqTtT68BYe8DRlmv+kQnMf6PO4AOP1hkwELWDKt0tq1bCyriL9GwAO6Lz3E
	 L1r5QE/wtdrZdzAJQSSsYCZp2pMg/lgrJwggGY3cx2nRAMgQ+uNc8JZsqcqXAr1U3WXkC
	 NNngoLyOw6TMskz8rydXHweQ+Lfl/5np7jjhooMRBb4whbckgcje2D7hl7hIK8/Njlmgh
	 k0rnTcoW+D9CeSHZBcOo7IS2h7XkRogwQ7Uz8hqY4fHurJOnd0heWqyHEdouxcOe+PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796269264;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 Content-Type:MIME-Version:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=8EpcfLpkPrwlQzcg5tdppGLj6I+ardLDUF423hnpnfo=;
	b=r2N8+Dq5wekJz4xgKT7qJG9s9HwJaDuTf187D9vqOgyFJdjGe8tJCXU2834TkgRNVrcy
	 DBjA5PkPX3Qu8HvbCKVuYo0A9Ed8L75oKJU/GrmyE3lmMGTMv8w9JNYVeHwIRBxvjNxv2
	 fXSYI2jO3VpVxJVazBOklNkn5D0wnt6ROS5YCfhH6nD5ss/xR8+dFfeXO0/rLNH6Xn6S9
	 KyrMMGQLeWqQQoFfgM22zYG6+wWSq8ehRwwGJ2CurGKJie8/ysdsg3kT32KwwmLxTP4vd
	 JDnIiat9Dz4HJ6w+KvkmzFTYC8+QLYPTTinrgrn50gOyQBoTun349WkI+dz4MchVC7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iscas.ac.cn;
	spf=pass smtp.mailfrom=iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.81
Received: from cstnet.cn (smtp81.cstnet.cn [159.226.251.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 780D6606A32F
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 03:41:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 780D6606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iscas.ac.cn
Received: from localhost.localdomain (unknown [111.196.243.141])
	by APP-03 (Coremail) with SMTP id rQCowAAXIJHF5BBrZ6tFAg--.1842S2;
	Thu, 03 Dec 2026 11:40:53 +0800 (CST)
From: Pengpeng Hou <pengpeng@iscas.ac.cn>
To: Conor Dooley <conor@kernel.org>,
	Jonathan Cameron <jic23@kernel.org>
Cc: Pengpeng Hou <pengpeng@iscas.ac.cn>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Paul Walmsley <pjw@kernel.org>,
	Samuel Holland <samuel.holland@sifive.com>,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4] cache: sifive_ccache: create debugfs after driver registration
Date: Thu,  3 Dec 2026 11:40:51 +0800
Message-ID: <20261203034051.61193-1-pengpeng@iscas.ac.cn>
X-Mailer: git-send-email 2.50.1
Content-Type: text/plain; charset="utf-8"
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
X-CM-TRANSID:rQCowAAXIJHF5BBrZ6tFAg--.1842S2
X-Coremail-Antispam: 1UD129KBjvJXoWxJrW7uryUGr1UWr43WrW8Crg_yoW8Ar18pF
	W7u34jgr48Xw4Ig3y7AF1kZFyrGa98Ga42q34xGw15Z34DZFyUXr4FgFyjvr17uFW8AanF
	vw1fKrnxuF1jkw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9214x267AKxVW8JVW5JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK02
	1l84ACjcxK6xIIjxv20xvE14v26ryj6F1UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26F4j
	6r4UJwA2z4x0Y4vEx4A2jsIE14v26r4UJVWxJr1l84ACjcxK6I8E87Iv6xkF7I0E14v26r
	xl6s0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj
	6xIIjxv20xvE14v26r126r1DMcIj6I8E87Iv67AKxVW8JVWxJwAm72CE4IkC6x0Yz7v_Jr
	0_Gr1lF7xvr2IYc2Ij64vIr41lF7I21c0EjII2zVCS5cI20VAGYxC7M4IIrI8v6xkF7I0E
	8cxan2IY04v7MxkF7I0En4kS14v26r1q6r43MxAIw28IcxkI7VAKI48JMxC20s026xCaFV
	Cjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWl
	x4CE17CEb7AF67AKxVWUtVW8ZwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r
	1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVW8JVWxJwCI42IY6xAIw20EY4v20xvaj40_Jr0_
	JF4lIxAIcVC2z280aVAFwI0_Gr0_Cr1lIxAIcVC2z280aVCY1x0267AKxVW8Jr0_Cr1UYx
	BIdaVFxhVjvjDU0xZFpf9x0JUgXocUUUUU=
X-CM-SenderInfo: pshqw1xhqjqxpvfd2hldfou0/

sifive_ccache_init() creates the debugfs injection file before
registering the driver. If registration fails, the error path unmaps the
controller but leaves the file behind. Create the file only after
registration succeeds. This avoids adding a conditional remove path;
the existing guard on setup is unchanged.

Fixes: c90847bcbfb6 ("cache: sifive_ccache: Partially convert to a platform driver")
Signed-off-by: Pengpeng Hou <pengpeng@iscas.ac.cn>
---
Changes since v3:
Defer debugfs creation instead of adding a guarded remove call on
failure.
Previous version: https://lore.kernel.org/r/20260814081334.25771-1-pengpeng@iscas.ac.cn

Codex assisted with patch preparation and the changelog.
Current review: Codex (Assisted-by: gpt 5).
Static review only; this revision was not built.

 drivers/cache/sifive_ccache.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/cache/sifive_ccache.c b/drivers/cache/sifive_ccache.c
index 71d3f94987fa55e53043a06cb70f798697de1208..a7ecd8f70b475cde14599ba04cfa544a1bb56906 100644
--- a/drivers/cache/sifive_ccache.c
+++ b/drivers/cache/sifive_ccache.c
@@ -332,14 +332,14 @@ static int __init sifive_ccache_init(void)
 	ccache_cache_ops.get_priv_group = ccache_get_priv_group;
 	riscv_set_cacheinfo_ops(&ccache_cache_ops);
 
-#ifdef CONFIG_DEBUG_FS
-	setup_sifive_debug();
-#endif
-
 	rc = platform_driver_register(&sifive_ccache_driver);
 	if (rc)
 		goto err_unmap;
 
+#ifdef CONFIG_DEBUG_FS
+	setup_sifive_debug();
+#endif
+
 	of_node_put(np);
 
 	return 0;

base-commit: 693c2e04e3f1d4c59af236e1211b7b8cb165a790

