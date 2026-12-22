Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797908256;
	b=wApmLy4p91XlGW7jFMo3yWCAONU/AoRWvlGUOIg865RV3nEm+Lp+n4zTOV0WCsn3JW2P
	 PS2niat/A3UGkfT9PuGDps7+sXxoJ/G1LSF6ihYnfcq+rhjByfbendQC7SIvUJYy2dd5K
	 HLTKF26S1bcWOh6dB6lN2M3PeB+HW7knjAIac3ia/ToEmL/M8XJ/bZo71hDhjv1U4hSoC
	 5rn9GYmNyP6ht+nLr7Xun+YDsqs8MMRLV3rKoxaE+MWCPKv/0HGYYacGzKQuGvP2RcKIz
	 ua6htRe+yFdxM+XJf6jLIWsNs4RAYwPXpj9iTxQEWiZNzL0xDaBDMqI75frz39LL1PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797908256;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=QCLJFkioX5piS8J8PQas38QNVh1mphMMZklfQk9kBa8=;
	b=pRBDFSZAmPz0ccPTTvnYkOrmAbax1OU4kvWEqwUjbpLSR/8qh9zSl8IwE+YRj2iell2I
	 ZDRRLkya6lJCpTw0JHcPstjvKF00EP7ZKMM3KonC9BPYeXuX7DY1D4nc/NnMNKf9qkLWn
	 XBaOXCnlqS6cOYE4iZ6PPT+yVBNZGhzA35Ft/Auw7EsrjQgtDwO1tn3Hlb3tAGx9Yk8Ld
	 HDN9PTILLbavWyEbS3Zu/aHh/SWh/Yer360qDEBLMxPca4nyODlkn8VrsJ9gcNlmpHx6b
	 b0jFMsRx8n1qoY6pP6GxO5UN+GPDUsYxsh9WzAExGWZDTTOaEcRPKlLn6qyvsS7cgrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.25
Received: from cstnet.cn (smtp25.cstnet.cn [159.226.251.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2A86606A337;
	Tue, 22 Dec 2026 02:57:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2A86606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-05 (Coremail) with SMTP id zQCowADXN0EZ5ylr3nmSAA--.12527S2;
	Tue, 22 Dec 2026 10:57:29 +0800 (CST)
From: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
To: Jianbo Liu <jianbol@nvidia.com>, Saeed Mahameed <saeedm@nvidia.com>, Tariq Toukan <tariqt@nvidia.com>
Cc: Mark Bloch <mbloch@nvidia.com>, Leon Romanovsky <leonro@nvidia.com>, netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH net v2] net/mlx5e: use test_bit_acquire() in __flow_flag_test()
Date: Tue, 22 Dec 2026 02:54:20 +0000
Message-ID: <179790806010.1290947.12869728784890870934@otcaix.iscas.ac.cn>
In-Reply-To: <98adbad1-192e-44b8-a515-b7d09848746e@nvidia.com>
References: <179782992658.3852368.2380872140482444780@otcaix.iscas.ac.cn> <98adbad1-192e-44b8-a515-b7d09848746e@nvidia.com>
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
X-CM-TRANSID:zQCowADXN0EZ5ylr3nmSAA--.12527S2
X-Coremail-Antispam: 1UD129KBjvJXoWxJry8Ww13Cw15Zr1UXr15XFb_yoW8trWrpF
	48KFyUtFWvq3WDu3ykt3y8Z395Ca18ta45uF1fZw15XwnxtF47Grn5WFWjkFy5CrW8XF9I
	yw4DZwn7AFyDJa7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9Yb7Iv0xC_tr1lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Jr0_Gr1l84ACjcxK6I8E87Iv67AKxVW8JVWxJwA2z4x0Y4vEx4
	A2jsIEc7CjxVAFwI0_Gr0_Gr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x2
	0xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18Mc
	Ij6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc7Cj
	xVAaw2AFwI0_JF0_Jw1lc2xSY4AK67AK6r4UMxAIw28IcxkI7VAKI48JMxC20s026xCaFV
	Cjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWl
	x4CE17CEb7AF67AKxVWUAVWUtwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r
	1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVWUJVW8JwCI42IY6xAIw20EY4v20xvaj40_Jr0_
	JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVWUJVW8JbIYCT
	nIWIevJa73UjIFyTuYvjxUcrcTDUUUU
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

__flow_flag_test() pairs test_bit() with smp_mb__after_atomic(). Because
test_bit() is not an atomic RMW operation, smp_mb__after_atomic() does
not provide hardware ordering on weakly ordered architectures such as
arm64, riscv, and powerpc (see Documentation/atomic_t.txt).

For example, the writer initializes the flow counter before setting
OFFLOADED, and mlx5e_tc_update_neigh_used_value() checks OFFLOADED
before accessing the counter. Without acquire ordering on the reader, a
CPU could observe OFFLOADED while still seeing a stale counter pointer.

Use test_bit_acquire() directly to express the intended semantics and
allow architecture-specific acquire optimizations.

Found by static analysis scanning for smp_mb__before/after_atomic()
paired with non-RMW atomic operations, followed by manual code review.
Cross-compiled the two affected arm64 objects against net 8092f60a2062;
the race has not been triggered at runtime or tested on real hardware.

Fixes: 226f2ca3075a ("net/mlx5e: Change flow flags type to unsigned long")
Signed-off-by: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
---
Changes in v2:
- Use test_bit_acquire() instead of smp_rmb() per Jianbo Liu.
- Explain the OFFLOADED vs flow counter ordering scenario.
- Target net, add Fixes tag, note arm64 cross-compile, wrap to 72 cols.

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en/tc_priv.h b/drivers/net/ethernet/mellanox/mlx5/core/en/tc_priv.h
index 1ceebab4c..38556cfc0 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en/tc_priv.h
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en/tc_priv.h
@@ -180,11 +180,8 @@ static inline void __flow_flag_clear(struct mlx5e_tc_flow *flow, unsigned long f
 
 static inline bool __flow_flag_test(struct mlx5e_tc_flow *flow, unsigned long flag)
 {
-	bool ret = test_bit(flag, &flow->flags);
-
-	/* Read fields of flow structure only after checking flags. */
-	smp_mb__after_atomic();
-	return ret;
+	/* Pair with the barrier before the writer sets the flag. */
+	return test_bit_acquire(flag, &flow->flags);
 }
 
 #define flow_flag_test(flow, flag) __flow_flag_test(flow,		\

