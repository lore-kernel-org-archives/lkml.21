Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797308379;
	b=SQPusd3EJ5bIHo8NZGleSgJZyCIlbN8I9R74uaV/vXt/c2vCJTV8RUZGfpHd4qR9s0mW
	 yKyIATTH5YAArPhFe/OZNLcSs+OWWbEdjcSRc5f02HCiuUCwNbEKfN8GMurGvLiUZew5e
	 Jz2QejuulnIwbFOi2zMRe2lgoesCJMVLAoMTktGvUJJjHZejN2ayk+p0VmcYW/DprTdWC
	 /F5APUTTVs37Rvd2ehMP3KPsQ1itjzjtRzsIJ83f2SRsBH3uUIu4EgQG5naDI0/OswxKL
	 wqAQR+9C5/wDWURs1lkaYi3GTntXW1Rw/rjenuczSixGbK7LIIFak1yZ4o3Sod39qMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797308379;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6y2szWs6NvgzwNRv5glSLdgO1UuBahcgV8mVAefAh8I=;
	b=4sjEFqdZRRx1ieeftHjoWbzK1sazOOd8NDmrr4s76a5x3zF5f1zKWNPcMyzaKtsGE1L+
	 U7ULh8oXJI/PPfB6qMye1JgXnLYH6pX0UJGyz5JKKwqf4hYa9qcLdScK6l1VQ9Erg4n31
	 cWi5564akz9p0KUPGssXyH/PBabfSOjY4tyW1Y1AfOf0KE3urqNdohIwPAz0qS6KrNBxq
	 Z6/osbxoQsMJrScnRc8P1gNo4AU8UpwGo37cOA7rzg2LMpyqNCe6ySpR/V8a3HkBTwkds
	 0Th/e8JveM9yIrvFFFoikxZ3R4/Uw7e7I+lJ8izrN4t4WB5Ma/yKHJvfCbSMEALzIlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="FYu/ibOG";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F568606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 04:19:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FYu/ibOG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 28FB41F00936;
	Tue, 15 Dec 2026 04:19:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797308379;
	bh=6y2szWs6NvgzwNRv5glSLdgO1UuBahcgV8mVAefAh8I=;
	h=From:To:Cc:Subject:Date;
	b=FYu/ibOGP+1CMb15x7UZW/MsND5WmUf64JuDWMwQTwmegMjffn7WGZEioynsRzEPz
	 onoBfnoVtxdUoNuLLlXgmALjSkuFx1E27dZY1kkY1Tm/gNF/vTP6Cjj0T/pIgssOZZ
	 BUCFJSrKO973RKFdwGEA28i3AqOe4nposdWmGpJ+8yHqhmvSKB3T3/BvUMdOKuhBiG
	 BHVeP84pfv1O9Tdcr6lgM29GmuifPTPZ3nWBLhSzOwD3VF0FbWNQQc0uwzg0lv0aRB
	 3aiwU+vd4rlBqduf4qW9SvhG4ZB6UWUCvB9IUtzveaqgaj0AkD0jO+Na1IwNkBx3pD
	 UC3aXfv9EJwXw==
From: Jaegeuk Kim <jaegeuk@kernel.org>
To: linux-kernel@vger.kernel.org,
	linux-f2fs-devel@lists.sourceforge.net
Cc: Jaegeuk Kim <jaegeuk@kernel.org>
Subject: [PATCH 1/2] f2fs: fix swapped arguments in __get_secs_required()
Date: Tue, 15 Dec 2026 04:19:35 +0000
Message-ID: <20261215041936.1504826-1-jaegeuk@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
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

get_additional_blocks_required() takes (sbi, total_node_blocks,
total_data_blocks, total_dent_blocks, separate_dent), but
__get_secs_required() passed &total_dent_blocks and &total_data_blocks
in reverse order.

When active_logs != 4 (including the default active_logs=6),
separate_dent is false, so min_free_dent_blocks stays initialized to
CAP_BLKS_PER_SEC(sbi) and is subtracted from the caller's
total_data_blocks instead of total_dent_blocks, underestimating the
required free sections by up to one full section. When active_logs == 4,
the remaining space in the dentry and data current segments is applied
to the wrong block totals.

Pass &total_data_blocks before &total_dent_blocks to match the callee
signature.

This patch and changelog were drafted with AI coding assistant help
(Jetski) from bug investigation and verified by compiling fs/f2fs with
W=1 and booting an arm64 16KB-page kernel in QEMU.

Fixes: 4a210a5be279 ("f2fs: improve check for enough free sections")
Signed-off-by: Jaegeuk Kim <jaegeuk@kernel.org>
---
 fs/f2fs/segment.h | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/fs/f2fs/segment.h b/fs/f2fs/segment.h
index 22e590ac668c..47335a47d9ba 100644
--- a/fs/f2fs/segment.h
+++ b/fs/f2fs/segment.h
@@ -687,8 +687,9 @@ static inline int __get_secs_required(struct f2fs_sb_info *sbi)
 		separate_dent = false;
 	}
 
-	get_additional_blocks_required(sbi, &total_node_blocks, &total_dent_blocks,
-			&total_data_blocks, separate_dent);
+	get_additional_blocks_required(sbi, &total_node_blocks,
+				       &total_data_blocks, &total_dent_blocks,
+				       separate_dent);
 
 	return DIV_ROUND_UP(total_node_blocks, CAP_BLKS_PER_SEC(sbi)) +
 			DIV_ROUND_UP(total_dent_blocks, CAP_BLKS_PER_SEC(sbi)) +
-- 
2.56.1.987.g2ec0ab4260-goog

