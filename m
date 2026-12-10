Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915851;
	b=JPhjI1Qvk066wwtMh2a3w3w4Vk1vHFXAB/TPPY2LxP9vDj3rdDIqj3eAXXX+HN72Xbfa
	 nvubWgLMAMsdXTmdrbvZVGGJkIPi3weIhgFeo05dli2P5jCMDuuEzu4yGVIm8ucFwTiia
	 8QI+X00PRkJdKSxl1plZhQ09LkBQUYfyzUwsbqxOM2m+/9lHYZG50/WusylQ/NrwMsJBo
	 +AMRg0eLZsqFMB08kuobl3YwbDaPSg25a7cjI/wIkCnRDZM2+G2RXxosahvxR2K5185vh
	 RnG5HrATdtz67512d4yN/0As3GsrFd48dE/T7srzYPj+jKjjT6888iupEpL7weGkwaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915851;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=Rm+SSaRH+dMI8/C0lZ/K4lrXbWV4keTt9FZEaOZjMhw=;
	b=lW1uMJCfwGDVIgGomnxu3A38AZXTnhamA80nLZxw8GbR5xX2W5MbHJ4eRWC4vR91SfIM
	 DYATi+HLZLGWnhjXSXbX5itkypUH4oF/z60NPA5DxFJTRxf+/pH3vnnOnJmO7S9VtO+Sw
	 C6s7wJZHTJDyD/plea/Cqr/50rrvBiKA8K7+kmQHyD3uZcDMqowHPkjRXz/zuVdzkPPVJ
	 3mycNepE431yivr8Ea5yHH22mxRGHsr/Z8iuVpfWHKPHnPC23mV1pwK/4CB6wv9CWX21L
	 8urOouf4R+hhhoB8TH8rnJVhUxANe5Wr+rfiuh+qQl71Peuf2R6W0MZg9javN6gBg/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=RWtJKCds;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 536F5606A68A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:17:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 536F5606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=RWtJKCds
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7079adb38;
	Thu, 10 Dec 2026 23:17:26 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: agk@redhat.com
Cc: snitzer@kernel.org,
	mpatocka@redhat.com,
	bmarzins@redhat.com,
	damien.lemoal@wdc.com,
	hare@suse.de,
	dm-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	bob.liu@oracle.com
Subject: [PATCH] dm zoned: Fix potential NULL dereference in superblock error logging
Date: Thu, 10 Dec 2026 23:17:25 +0800
Message-ID: <20261210151725.429166-1-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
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
X-HM-Tid: 0aa26087dd5903a1kunmf1f9b2609a578
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaGR8dVk4fT0lITxpITE5DTFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lITk
	NDVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=RWtJKCdsY15tS+cg55DYKrC0iJtUemQ6XBT6ZFhk9LQlg/9Gk/FhEJFDE01vKhvFy4YMzb9sbQqOIdf0Pemce7w2Z40CjnCVp/LLxg7AdEOcPTOekzJLyZgSXMRq8xG8V6nJSxH8Ijmr+2tmoVlq0cNn/EKs41CEProlPHbCTX8=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=Rm+SSaRH+dMI8/C0lZ/K4lrXbWV4keTt9FZEaOZjMhw=;
	h=date:mime-version:subject:message-id:from;

A failed secondary superblock lookup clears sb[1].dev. Reporting the
failure through dmz_dev_err() then dereferences the cleared pointer.

Use the metadata context to report the lookup failure.

This issue was found by our static analysis tool under development.

Fixes: bf28a3ba0986 ("dm zoned: store device in struct dmz_sb")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
 drivers/md/dm-zoned-metadata.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/md/dm-zoned-metadata.c b/drivers/md/dm-zoned-metadata.c
index b676c9338d79..0d717ad36724 100644
--- a/drivers/md/dm-zoned-metadata.c
+++ b/drivers/md/dm-zoned-metadata.c
@@ -1256,7 +1256,7 @@ static int dmz_load_sb(struct dmz_metadata *zmd)
 		ret = dmz_lookup_secondary_sb(zmd);
 
 	if (ret) {
-		dmz_dev_err(zmd->sb[1].dev, "Read secondary super block failed");
+		dmz_zmd_err(zmd, "Read secondary super block failed");
 		return ret;
 	}
 
