Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796270847;
	b=w6/GRWIt+MdK3RG6GsjAxrIhosF2vxGaTis1LRGXL0kDBhceBTDFuAXpDjp/CYBeihwF
	 e8e9fZOP6xPVtdowl3leybcT9UKoI7OPA+fZ3saIfYbR7fKJwwOKWBerKq/dUGVS6p53c
	 ygfH5qVo7//Ldo+LxJ/UkLb9P7sjG1/2J/8mYo7h1g96GFFyZd2/znt+jDfafyRY690FX
	 E8Q/EILnp66HqlpR0dPkjz/0t46S2rPyca4zVsUjmxNdjrhoJSLna6QonmdH4nowD13xD
	 9t7+I027qiWEh3TjZn5zjrDu77wrcCc5a7uxcgE/q6tmWZdF/3aB8KRoxCaL/MQD47A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796270847;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=ulYkUibHdR1HybBh8d4OEDsdozNQ3HIgwq2OvdgTkps=;
	b=gM5VDPhgesgS7bYX6qgsrDBMX/OJJQy/UV7h31S2+kDsWj3putBDhEaXrND75OAIU8or
	 pFEUwe5YvHIomwnxXVqxvlWgf20f2gHHTzATmOKxKzzanQ7wnv/i5nN8zrkyiwDRA+q3A
	 XiFsY0GC7dY16QMt+Cpm7orovkTVvUeD+biOHaYikusZ9OMNnyV48eK+XbUBAx/zuFVyY
	 ybVZF6zqqj9yAMXZUPiKXO3hg3ZROc6118O12fZsZ1JOdwqeTKU0cyOSqogkxsq16iKYT
	 xWJEZyjuJmVa+y0vW5y+yjDnkKio2RhlbQQmUkfks0IElqbPraDNPoBkbpmwWkP7f3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=XP1q3BUr;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E82E0606A330
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 04:07:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E82E0606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=XP1q3BUr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=ul
	YkUibHdR1HybBh8d4OEDsdozNQ3HIgwq2OvdgTkps=; b=XP1q3BUrmJNL8tzuqX
	rB/j5Pwo3bVk2xJWKp2ERop7r1El0/XvaloaIr58EZ3RZptU8bIGWyRb4tzMaRU2
	TLMDZaW66wmiBHLBFuacoCw1fyX+I33REVcQ4KYPVjpD72JPk4UGhjYBrEgaJ9ma
	c31duMISciE4rLlQeix2Y+GKI=
Received: from liubaolin-ROG-Strix-G713PV-G713PV (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wD33yfs6hBrK9w8MA--.17535S5;
	Thu, 03 Dec 2026 12:07:11 +0800 (CST)
From: Baolin Liu <liubaolin12138@163.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v1 11/13] ntfs: stop compressed reads at EOF within a base page
Date: Thu,  3 Dec 2026 12:03:50 +0800
Message-ID: <20261203040352.1161120-12-liubaolin12138@163.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203040352.1161120-1-liubaolin12138@163.com>
References: <20261203040352.1161120-1-liubaolin12138@163.com>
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
X-CM-TRANSID:_____wD33yfs6hBrK9w8MA--.17535S5
X-Coremail-Antispam: 1Uf129KBjvJXoW7WF4xtr4rAw4rAr4UAry7Wrg_yoW8WF13pr
	43Ca95Kw10gFy3trsrKws093WfA3s5Ja18Jry7Wry7A3Z5J3Z2g34rKF1kX3y8Xrn8Xan7
	uw4DWrn8Cr1YvaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jA8nrUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6hDVoGsQ6vAZBAAA3z

From: Baolin Liu <liubaolin@kylinos.cn>

With 64 KiB base pages and 512-byte clusters, a page contains eight 8 KiB
compression units. If EOF precedes the end of the page, cur_page does
not reach max_page. The reader then accesses compression units beyond
EOF and can return EIO when their runlist mapping is absent. This also
affects order-0 folios.

Stop after the compression unit containing the last file byte. If it
leaves a partial base page, zero the remainder and complete that page
before finishing the target folio. Preserve errors for missing mappings
within the file.

Fixes: 1e9ea7e04472 ("Revert "fs: Remove NTFS classic"")
Signed-off-by: Baolin Liu <liubaolin@kylinos.cn>
---
 fs/ntfs/compress.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/fs/ntfs/compress.c b/fs/ntfs/compress.c
index 0f41591db1b5..1fff4fee7849 100644
--- a/fs/ntfs/compress.c
+++ b/fs/ntfs/compress.c
@@ -769,9 +769,20 @@ lock_retry_remap:
 	}
 
 	/* Stop at EOF even if the target folio spans more compression units. */
-	if (nr_cbs && cur_page < max_page)
+	if (nr_cbs && cur_page < max_page &&
+	    ntfs_cluster_to_bytes(vol, start_vcn) < i_size)
 		goto do_next_cb;
 
+	/* EOF can precede the end of a base page when cb_size < PAGE_SIZE. */
+	if (cur_ofs && cur_page < max_page) {
+		page = pages[cur_page];
+		if (page) {
+			zero_user_segment(page, cur_ofs, PAGE_SIZE);
+			ntfs_end_compressed_page(pages, cur_page, folio,
+						 &nr_completed, i_size, initialized_size);
+		}
+	}
+
 out:
 	/* Only neighbouring pages hold references acquired by this read. */
 	for (i = 0; i < max_page; i++) {

