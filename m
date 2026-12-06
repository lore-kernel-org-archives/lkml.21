Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796569350;
	b=Q4KctsVr5JPRIij7GaVuC4Z1YureNVeh/8khysj7/THyCO2neO2r1PllSakCnndGCc/i
	 awPIlT7hSWnw6v2iAIRYwFgi8i8mwteZtb6lKpCGKNj4ojkLFlAYehNF8H1bdliJy2rut
	 r43twgfsT1XbDEX+VwH4LSz6NbuBhtHR9EgXu11Ow6lBwuHueN/T/D25k12h6t2hr8JZ3
	 aNnFMiHGLMKE0sDNG+7dQ6EVFtZjjRkIWNhlEQCX7+MU1bwM/eIPFb1FpOY2yxkgF3yaM
	 6Cz1Lh2LDbYqxhrGTTBb17NzpjhSw3ZEXOM0rSHNigYD1uLaLhiCqOGIIT97bYJ5ZOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796569350;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uXKPO7HB5ARFCWoc8tSF7FZ2oG3qqWBj5cmPPfa99SE=;
	b=Jypsh4z5WTEunOmIVkCApaiawYwOBfXYsjNfbgmCEYOetfovQhbUnqwHYcfsIPhKiktH
	 dJHhIr8+lrzqILsQy0OPygJPoMyLTuwXCgu4orlXqdVyVS8KOrLd/OEg5XBdi/bTkIwkd
	 OZDcrptTux+DYsHnAOVImhE49jV8852FH36d8V8pjvW1POKPlYfZ/WBMugwQLFzb3NYrE
	 3TRvfXRzy1xNgL756h6Aqwz3ogHsjh4FHABvL0dra1McKg0QGcDn9E6qsb9DSRWoD1GTp
	 ZpU+ghkNlisociStcvRniZ7XKtAPetPaPyHHjuCRyvbxKRCPbXFoZPM4gBqbRi05B7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yr5nAUtM;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54FD8606A324
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 15:02:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54FD8606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yr5nAUtM
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-15ea896ddc8so3274384c88.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 07:02:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796569349; x=1797174149; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uXKPO7HB5ARFCWoc8tSF7FZ2oG3qqWBj5cmPPfa99SE=;
        b=yr5nAUtMbN3m9K7HJlfItOpaYEnntLF9BtcKe/Pj07VLgcm/UCoz0eNBosGV7hT5oC
         TXh0uyH6TANWcThY/UoKX9P8QTmjGsKMHLtuYT+IzCh8YtPQQoRRN7tlSOzWU0czVDPf
         dfvO+iup6QAGlnVDvVTmXWwTyDcWtOBQ29FSu9rk6k4lxo2OwFR4Gugnp072YSio0qAc
         k8PMIGOpuBi4ww+dYR+ORXqof0hzr59Ah2VpWYxZrYLIp3RcW9GPHVLDZ4CJOmgo9KuT
         hhYY04wKiH/yYSWv71Wfx9N/3xh/G5e9J0rKf+eSs5MIVHHu7QmFwGARe+a96EbmXNTv
         3jYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796569349; x=1797174149;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uXKPO7HB5ARFCWoc8tSF7FZ2oG3qqWBj5cmPPfa99SE=;
        b=tWFZMz3GaAg5Un9bZ4+UdUKLjr1kf6Vl/7NV84XuLHWwESqzxnHYryMrqRlOSQlgPJ
         LjflSePDY+47uz6SqCF+ZJBGoFjJB0O2kbAuFGq1ncmDcwCt0aGxBdVQg+PGxL4AQ6wr
         0J2DR5P/nTx4kOxZ61sVfZ79gokgqLlDwZTx8/mxwKbqojBy6eQKsfYgY+hychYcTSjK
         Vl6GV9qUf9UnGkDPejS8HKp3Qq9FKJiQVK4yhRbzldh9KFa1dOmaJmEQoI0n2isLNiMt
         DO/regotuP53N30uDZSqAPLfYm5Fo2tinoHRnNYGxdAZvv5PbAzJK99YLj2xHGg6s45d
         e9jQ==
X-Forwarded-Encrypted: i=1; AL+hErGmUTIl2v7scbGGbIuftQGhz7crALdLTFxnLFH7tSnxAB75WdicerVfEioVq2AjEaMLm2DCC9aDQH/aTjc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/I6ulq2bP+a5I/8X12pxIvDZq7KyIFT9SHNQNl+dbBTGD98/Ja
	dI1TUwr+Hk5RJZnskXxnxd2ai7Gsl5yEJI/sMXvAnNnEGCilC6VQFw7h
X-Gm-Gg: AZFdTZevtFq7joYKEBUCKjgJ/uxSvcx98aqzLD8dxj2EFc9aBqk1MNO4BG9eH4RYJnA
	zZ6iy5l0vxrEK7vyq8kPxUqHf0U5bGzC8u+JH/hTPlO4TwI5JoAipYkYvcIJGN/z3kyxpFD39bk
	yFGj9Qk/EKS1VG+xE2crSZ7WKgIZD9+EKJUZXboiED9M/lN+QOS5Ww1ZRtMXJgXO3QfhXqmTR4A
	f/JEfdw7bD685I/qBPIWCzHe2PNfFz0fTr3WpzI05FI6txEQH+Wekf5OmzKVI9z8uU0bzXlqA31
	ZRrrPKZvPriwtusZeIOiEfnp8EwBNZ5ttlRV4ZdTjnOIzN2KCv1bnhG4WLO53b8cYhXXeyZEkPZ
	mXRgv76bg4Ci9AuX7MAFrqVpIKGlxjY+EJsmY8Qp+aevWJr+6PRciictv6fF159b2fGNYBwgpIN
	9Izu1dKdGfGz0k9tb1r0GNXqr/cg0YkswcHcvoZyujIpKxiPfQk9VmNsY+wCiLed5/F/sjugMYt
	fS1svXy4/OcZggxAz6unxJB0tj+TuQq/M5f15JPG+BUunjNDmTUnUPeKX9hyAnbvaCSiDTu1XxG
	oQLPLpLbKbB1iSqj/K9VtYOBOPktjAr32gGniM2QU/L+tUK8/+NXy9abWR8NP2VBv0IXMAG5fAb
	2pF5o3XacVvXpGfqPyj9TjLw0V+KiX6Nx0zc4ueVjmaho6PUxqyC7VPYG
X-Received: by 2002:a05:701a:c9c1:10b0:183:3c2a:ae8 with SMTP id a92af1059eb24-1b5d711f40fmr7497762c88.41.1796569349034;
        Sun, 06 Dec 2026 07:02:29 -0800 (PST)
Received: from bass-virtual-machine.. ([23.154.84.147])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6451976sm24651879c88.10.2026.12.06.07.02.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 07:02:28 -0800 (PST)
From: Gui-Dong Han <hanguidong02@gmail.com>
To: Tejun Heo <tj@kernel.org>,
	Josef Bacik <josef@toxicpanda.com>,
	Jens Axboe <axboe@kernel.dk>
Cc: Gui-Dong Han <hanguidong02@gmail.com>,
	cgroups@vger.kernel.org,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jia-Ju Bai <baijiaju1990@gmail.com>
Subject: [PATCH v2] blk-cgroup: document benign race between use_delay and delay_nsec
Date: Sun,  6 Dec 2026 23:02:22 +0800
Message-Id: <20261206150222.1382977-1-hanguidong02@gmail.com>
X-Mailer: git-send-email 2.34.1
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

blkcg_set_delay() sets use_delay before updating delay_nsec and without
memory barriers against blkcg_maybe_throttle_blkg(). Document that
observing the two fields out of sync is harmless because throttling is
approximate.

Link: https://lore.kernel.org/442deed128ab064df56fd74a4100b8f5@kernel.org
Suggested-by: Tejun Heo <tj@kernel.org>
Signed-off-by: Gui-Dong Han <hanguidong02@gmail.com>
---
v2:
- Document the benign race in a comment instead of reordering and adding
  barriers, as suggested by Tejun Heo.

v1: https://lore.kernel.org/20261130133403.3789095-1-hanguidong02@gmail.com

 block/blk-cgroup.h | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/block/blk-cgroup.h b/block/blk-cgroup.h
index 1fd60cb4157c..d01c460d439c 100644
--- a/block/blk-cgroup.h
+++ b/block/blk-cgroup.h
@@ -441,6 +441,10 @@ static inline void blkcg_set_delay(struct blkcg_gq *blkg, u64 delay)
 	if (!old && atomic_try_cmpxchg(&blkg->use_delay, &old, -1))
 		blkcg_inc_congestion_count(blkg->blkcg);
 
+	/*
+	 * Readers can see use_delay and delay_nsec out of sync, which is
+	 * harmless as throttling is approximate.
+	 */
 	atomic64_set(&blkg->delay_nsec, delay);
 }
 

base-commit: 28a23309c8e40d651faf4cc3cc9b71458a11b987
-- 
2.34.1

