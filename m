Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796410284;
	b=m4NA79bEL5KWhHKAzCl7nmKs0llsX6JwjIrT64FaZvsxdN2T3SR/s7MeDDIlYpTZuORt
	 OEh1ur9RaXDuaPplnpMKX31OdiEg0cUmpRpf+hz3Jrj+fB9to8UCYacbj0dZgaU7pkLF7
	 VtYSmBGNGGCM5va71A6JFZ3yqTjtJZYCQAdBP3tUlj2hNfsxKcSqAdUEdf+ekDmR1Mu2O
	 sLga/OVQI0yPONTUvMHSBjMKeTCBXD2aRXU/U1S5qBKQ437gk3p64GadeROsqUXPeEGbz
	 7kR7Xv1VN65pCKzqHMPNQYH7bv1wrEjfjEHFNC9HpAcZ4RVqgYtVwhDKw9nptubNwVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796410284;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=k/k6TO+PW87M89qc4/im/+kbSca9GMVJc6Jova6ZzuM=;
	b=xZIMxokQ15N2nkRhoRPOqYqqXsBVVhzqZ/57nu1E64DNaCo+cgoBVFJkUudDcn2P7uvu
	 x7KcnsNxbuQM0t6E+tOYC7I1evEfSrVBJtzLrTgdpTa1fidWQmkvzI3ZnGe4et9t0TNMv
	 penW7Ka5PRmsXLwCf3GNp89QeWOOZohTZu5QvYbHRlcYQaZ6g66jxPP4AP6vus8tU0SfC
	 Ewv8kzabkVA9HlmpYkefmDQog5dZWZ0XNLjJ30jyNe6beIEQ2Tsks5rPJbUheDTPQh44j
	 fak40bul+J0cbgxo3dbPK4DfVlY3lywaC8dem9Ay3fH+cfyWEI++bjcnwZ3Po2TZlLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="bW7/slir";
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E51B606A32D
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 18:51:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E51B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bW7/slir
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38747f42472so2081625eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 10:51:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796410283; x=1797015083; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=k/k6TO+PW87M89qc4/im/+kbSca9GMVJc6Jova6ZzuM=;
        b=bW7/slir/Z6PmgM76lnbYAhKlNiyxpWAEkjGdC1oz8k8lbUo7r3Vtj41SUBVsTE3/3
         GgcnQDvbzayX9d3h1EUEnYZE5bgT5wv7O+mdgSfzvnZdom0Vtv86D6H65aFuSd22G6yF
         UqDtNPTLeIzH4JrW0nFJuIw1NkwaGmrlKqtYmCbocbZ+VsPgWyIKROq6Yq+CYsus7+tT
         1TMxkfCzFYpVEgxlLTkia1ICcNMA3qS8UvD2eWanMRISRDpLCdpmittf/VytY9UvZjiQ
         NcJqJCjMdL0xDeuqIAhaqelxoGUKBt+BrFi9uXkE1N3Css3orLgnWcIEhRTOYHq0Blj4
         3zhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796410283; x=1797015083;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k/k6TO+PW87M89qc4/im/+kbSca9GMVJc6Jova6ZzuM=;
        b=jiNKm3Ltgx9+gz1w22cpRNoOloXIM/Evk8UgL3J05jpDcbUo+y/yQnnp/ikTK4SFUR
         fTCI0WlQsE1XrbKFHwK+k6fR/HuJxFQKGpp7KW5IJbXAtgz0TResRdsipTCg+sJlLu4e
         nW/8aikDFB1GQh7GqHPDfzO//oTtFyQGkFn08ZNYV7WQnP+kfbW5nxIpAWs4p3twHDXn
         9G4sVrO26RlD5qGs/iQdtKRrVzYTPSFjXQMRW6qHD2nH/Cjqo2LKh6cdz9GT9rDBUzX7
         nBqDiFdOykoA0Usc9cuUOfsXOfHPKPkuHRoRC9EQJ0oT0cF7828sX+7x6yJVzJ7eJYi2
         ki/g==
X-Forwarded-Encrypted: i=1; AL+hErG8yIwWOw0LTGIGTKhBUey21YkEhK++EQUo/wlIPFK7sS5+p/470+Ce6m9RYWWuTpzzTTNd/tjNPPDkcec=@vger.kernel.org
X-Gm-Message-State: AB4q+uH0xntfAIGAByASvSXP5o7htnXYwihh0qNySgoZ/pFaFkpM+jaA
	/xefj5CLbVZwm51yJIIbcmdUPSDKhVkGRYHoUXNb1lcRvBsR5YkwShUi
X-Gm-Gg: AZFdTZfgTZgE5Hs3iR8IYVN9QR5gUQHtlTSKaQe1UZLF/Bskq0B3oQSFDh+/E6HpWqR
	8H/VzJ7JtxDPDx0ElQoE1Llqtzib86g1WUE8t6l9qrcLyP37j0n18p3fQVufL+uAeYSPKwbRQ4r
	wgegIpSTjvBL21gN2SQb+vmq/BF6jiCIcALwQTtIeJ47vOSqUVTpcgtqkXzw/V0w3iR6DhhBhUQ
	Rla0Y85qGO3Lytbci7xzrVAo08c3M5PDdnP0IfIWYfwhzbQjuiKRD6bRlZCppIA+x7JejvdepCN
	PEZ4ndhoZnCDdYCodC47nbdyJ2MSTzkvmEtq+Mgh/rf2tepH+sVHGNf6b8O4ySBbLmNvBU7HnUE
	sTW1h+cMBsnrBOfb299+ol3cytaeSkuqBZgRspqrOMizT6xZYihxJamC0N3wXiUhfEgzqIj2zex
	TGnfdrnwJq3kDcIJDro9to1U1PjjUuzCwqKmfibQlCB/W1pi1bLkhaA0aHY+j9UWhMUd+MKYbeM
	5TF/cADkmUfXhm7qO7mH/cSvtG21U/gImKhR/rxVkj7PLcKyXXFiFsFR823XX/t+GpA2CWN4YcG
	JYsRbIo17zXJsLrYuOlZfe5Roe9wBpOwvIU+QuCGE0ySoKCKPImu2dF1xocaiwy6kK4=
X-Received: by 2002:a05:7301:5f8a:b0:387:4e3b:1f69 with SMTP id 5a478bee46e88-38752139c13mr3507412eec.14.1796410283222;
        Fri, 04 Dec 2026 10:51:23 -0800 (PST)
Received: from localhost.localdomain (wood.seclab.cs.ucsb.edu. [128.111.49.37])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521f1360sm10055587eec.20.2026.12.04.10.51.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:51:22 -0800 (PST)
From: Praneeth Balasubramanian <praneethb2002@gmail.com>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Praneeth Balasubramanian <praneethb2002@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH ath-next] wifi: ath11k: Hold the ring lock when returning a monitor link descriptor
Date: Fri,  4 Dec 2026 10:51:20 -0800
Message-Id: <20261204185120.1688129-1-praneethb2002@gmail.com>
X-Mailer: git-send-email 2.25.1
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

ath11k_dp_rx_monitor_link_desc_return() writes an entry into a source
ring with ath11k_hal_srng_access_begin(),
ath11k_hal_srng_src_get_next_entry() and ath11k_hal_srng_access_end().
All three assert with lockdep_assert_held() that srng->lock is held, but
this function never takes it. On chips with rxdma1_enable (IPQ8074,
IPQ6018, QCN9074, IPQ5018) it is called for every link descriptor in
monitor mode, so a kernel with lockdep warns three times per call.

The ring it uses there, rxdma_mon_desc_ring, is only written by the
monitor path under pmon->mon_lock, so this is not a data race today.
The function would also pick wbm_desc_rel_ring on chips without
rxdma1, and that ring is shared with ath11k_dp_rx_link_desc_return(),
which takes srng->lock. No current caller reaches that branch.

Take srng->lock around the ring access, as
ath11k_dp_rx_link_desc_return() and ath11k_dp_link_desc_setup() do. Each
ring has its own lock class, so nesting it under the destination ring
lock held by the callers does not trigger lockdep.

The missing lock was found by a static check that turns lockdep
assertions into Clang context-analysis requirements on the callers.
Compile tested only.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Cc: stable@vger.kernel.org
Signed-off-by: Praneeth Balasubramanian <praneethb2002@gmail.com>
---

Notes:
    This was found by a compiler-based check, part of research at UCSB SecLab.
    A lockdep_assert_held() at the start of a function is turned into a Clang
    context-analysis requirement (__must_hold) on that function, and Clang 23
    with CONFIG_WARN_CONTEXT_ANALYSIS then checks every caller. No LLM was
    involved in finding the bug. The patch and changelog were drafted with
    Claude Opus 5.5. I reviewed the patch and take responsibility for it.
    
    Testing: builds without new warnings with W=1 (x86_64, clang 23,
    allmodconfig). Not runtime-tested; I do not have this hardware, and I
    have not seen the warning myself.

 drivers/net/wireless/ath/ath11k/dp_rx.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index 6d95f7b343a5..e3844bfb0dd5 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -4542,7 +4542,7 @@ int ath11k_dp_rx_monitor_link_desc_return(struct ath11k *ar,
 {
 	struct ath11k_pdev_dp *dp = &ar->dp;
 	struct dp_srng *dp_srng;
-	void *hal_srng;
+	struct hal_srng *hal_srng;
 	void *src_srng_desc;
 	int ret = 0;
 
@@ -4554,6 +4554,8 @@ int ath11k_dp_rx_monitor_link_desc_return(struct ath11k *ar,
 		hal_srng = &ar->ab->hal.srng_list[dp_srng->ring_id];
 	}
 
+	spin_lock_bh(&hal_srng->lock);
+
 	ath11k_hal_srng_access_begin(ar->ab, hal_srng);
 
 	src_srng_desc = ath11k_hal_srng_src_get_next_entry(ar->ab, hal_srng);
@@ -4569,6 +4571,9 @@ int ath11k_dp_rx_monitor_link_desc_return(struct ath11k *ar,
 	}
 
 	ath11k_hal_srng_access_end(ar->ab, hal_srng);
+
+	spin_unlock_bh(&hal_srng->lock);
+
 	return ret;
 }
 
-- 
2.25.1

