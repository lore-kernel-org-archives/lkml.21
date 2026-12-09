Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796796800;
	b=3+Z1BhxFjB24whcogKqVQzhtasSGiXW/3kHrCijpAdtIS3BQz46Oz2F5BszHDWSalgvv
	 d7qJlJHnG1NwO5y2/A5y7mWlhnITkxXfwSPTv/2p4Eip8wAGmrCIlaYq8dZBj5Ej6JlKH
	 3wy7uZSal8kdsHvFmmKXQu0UxQqHDd8h7JnukJFlL0GN4k+JoNGPluLoT4+fygSnGbGcn
	 5+YlnpZU20K7JmRfGpmG8XwtCiEK0iT47XJPyJMORV6FHsGP/WBF3PZvBWL5JBjeA403d
	 vOZZ9wQC6O/Bj1GvG5gXgstil6lF0+CgGSoQXWeCDVVI4f02gaI/y8XmcdV+/aoTuRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796796800;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=3t8q0NsBVG/b89XC3NYbpvbDXaDW62B5CGoiQ9g3XX8=;
	b=QVWs2aWP6ituLc9Jpi86ivDcGWeY59sSFVhSOU90o7REpcFlkzxR1+++LbhCgNfDEp3o
	 UgaIP0MPwQx4v2MiJyuV2cOxXC1ranyzzth2MSbMZ97skYebqBu0p3poI9WFDN0/4vrWn
	 JhaZhXQbnOhiNe/hktu+m3LnYmeKj0bYTgfFwOr2Q4ldPQ+3Kas5lpkN67we/XD7inozJ
	 LtXhN25euZFJE1eOfuFM2Iha9jBNKuFJWr/bKdvc16bzDcqdOqXNClTWqp7Kwi+nbjNzS
	 s0ReFJF83TCeEnpG681EN9RYZF7D26yKYlZutVjsKxND+nEk82VWtIRxm+QLF5RjrtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=EBxj+41L;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 724F7606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 06:13:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 724F7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=EBxj+41L
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=3t
	8q0NsBVG/b89XC3NYbpvbDXaDW62B5CGoiQ9g3XX8=; b=EBxj+41LdMIjYYhVU/
	Y40L/w9EoDoxej2pabLWYDmLs71gwwNzBh4R9ZUqoqqFjrD8GkQyNyv+oWp8XWbV
	jJDryfvzWmhwplZ5Nx3/8ALpSjaK8/VnilPjup3Tsya/Ug6N1jb9KkDUSbNjLAme
	m9Pqy9gSh8AD4ueqy9j6etWIA=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wCHjxNs8RhrJD3BNQ--.20814S2;
	Wed, 09 Dec 2026 14:13:01 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: brauner@kernel.org
Cc: jack@suse.cz,
	linux-kernel@vger.kernel.org
Subject: [PATCH] minix: validate V2/V3 maximum file size
Date: Wed,  9 Dec 2026 06:13:00 +0000
Message-Id: <20261209061300.3590504-1-shawnq1@163.com>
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
X-CM-TRANSID:_____wCHjxNs8RhrJD3BNQ--.20814S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Zr1kCrWfJF45ZryDJrWfGrg_yoW8tr18pr
	Wakry3GrWkuFWxW3ZF9a1UZw1Sqr4fAry5Gr48Zr1UAr9I9F1avr9Fka4YvFW8tF4fZF4F
	qF45JFWxuryUKaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UrfHbUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8Q14hmsY8W00kAAA3J

minix_check_superblock() checks the mapping limit only for V1 filesystems.
The assumption that V2/V3 have enough indirect pointers to exceed U32_MAX
does not hold with 512-byte blocks, where the mapping tree cannot represent
every size allowed by a 32-bit s_max_size field.

An oversized value can let a write index past the triple-indirect block and
corrupt adjacent filesystem metadata.

For V2/V3, compare the number of blocks implied by s_maxbytes with the
capacity of the direct and indirect pointers. Compute the required block
count without multiplying the mapping capacity by the block size.

Fixes: 270ef41094e9 ("fs/minix: reject too-large maximum file size")
Signed-off-by: Shawn Shao <shawnq1@163.com>
---
Tested on b83b037f934e: with the MINIX change omitted, the crafted write
modified the adjacent bitmap word. With the patch, mount returned EINVAL;
the valid-size control passed and left the adjacent word unchanged.
Reproducer: available privately to maintainers.
Patch Gist: https://gist.github.com/shaos26/645fd4098ff6e0652eb7831ffa4c7da0

Thanks,
Shawn

 fs/minix/inode.c |   16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/fs/minix/inode.c b/fs/minix/inode.c
index 9fb938ec5..14721feaf 100644
--- a/fs/minix/inode.c
+++ b/fs/minix/inode.c
@@ -207,14 +207,20 @@ static bool minix_check_superblock(struct super_block *sb)
 		return false;
 	}
 
-	/*
-	 * s_max_size must not exceed the block mapping limitation.  This check
-	 * is only needed for V1 filesystems, since V2/V3 support an extra level
-	 * of indirect blocks which places the limit well above U32_MAX.
-	 */
+	/* s_max_size must not exceed the block mapping limitation. */
 	if (sbi->s_version == MINIX_V1 &&
 	    sb->s_maxbytes > (7 + 512 + 512*512) * BLOCK_SIZE)
 		return false;
+	if (sbi->s_version != MINIX_V1) {
+		u64 indirect = 1ULL << (sb->s_blocksize_bits - 2);
+		u64 max_blocks = 7 + indirect + indirect * indirect +
+				 indirect * indirect * indirect;
+
+		/* V2/V3 use 32-bit block pointers. */
+		if (DIV_ROUND_UP_ULL(sb->s_maxbytes, sb->s_blocksize) >
+		    max_blocks)
+			return false;
+	}
 
 	return true;
 }

-- 
2.34.1

