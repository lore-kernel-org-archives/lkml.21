Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797311119;
	b=aI+0sgQsXqTvb0AjoYRrf3nKAP6vjYeS4yGb42vrX0TvV13Pa8oRFctxBVKJwuDggGyq
	 BAqStuoVXUFo1P8Fjt1w9W9KgHiLK6ooBhHTl/Ga8UYpZYDdbyeg9WoYO+Dyq5kP9g72P
	 /8OC4AF+0HJi9abJCQr3UxiVnOyfvYxkH/9HaE44pp6BdqI59kVJoCClChWw2iEN1F2zp
	 UkFNAkve3YvfLLeEI9LnBJ6jan0QYGQjS7mqHocGQL8yuiVkE4XSDp7dTxG5BjS9BBDOU
	 cqxZrIvktrJSTyVFxQ0yZgFgHZSKoWhV1MAnJoh6h/Bi2dlKgOT4U1n1kc48YhpzStw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797311119;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=in4fSBKnBUJfltsbeLYZ5aztDonEsnyslBqtCtqHv2Y=;
	b=AEfd/tyqWQVVqCrxRr5VBS5LWf/JkDKppSW1oNQrCjj6LVIb9P5MXcer7UB+APFRdTEF
	 3AhFVuABuiVEXtf08f2iyHTvKwl6zN/px6NFoW80Wa5NqwLcljREslg3frqT59YOLixhF
	 phvYIJUPjUSameHnWVfWiv7lzzIhlPf3v7qGheZaUpK6Sj5U9TAnWC3lXZ9BdxoEd6aOT
	 0w5oU9Mbyz4f+nxwde2IInUAbu9fzwY4xuve8OiWYwTeDKNLL3Vl4LmiMQmN76ZvOnwpi
	 3PvtLSmf1jz1LtENhLyVW5BvVjK1990IBBN7UGiprC2PU8AUGo9dIdWK7jMZTYJq7VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P4t4FJhK;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6622B606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 05:05:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6622B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P4t4FJhK
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b5e015ce05so203580a91.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 21:05:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797311119; x=1797915919; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=in4fSBKnBUJfltsbeLYZ5aztDonEsnyslBqtCtqHv2Y=;
        b=P4t4FJhKBQglTfbVICafzbdKM6hpovbFfeMLSEJEsiRv3i2eVpRjeKOw2N0u7p/49Q
         4zgl64SGAOsm9zoSSl0jy4t43OQKO1krRhbjCJt6ziurB4Uvkf1TBZ9D3omkmLs+fUAJ
         OaZJrd0A9/Z5etH9sLW5OFXSOTVooQoQyhqUdJmkaGy5bW4927D1yeTnGjZGMDCxYt0M
         8hfo9WwCthGPk2Ml2sZIoiTebBH4hlHQlddT8l+XiNwiSPnTDBjKO3w7uRSW9ciI8Qxz
         EWkn21BUN0iGDOvLiAv77g77RBhY8cu+HAbthATCIsBGghVIzfP29ZEEC7N8kmLqAHhz
         8mcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797311119; x=1797915919;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=in4fSBKnBUJfltsbeLYZ5aztDonEsnyslBqtCtqHv2Y=;
        b=cRWFCJ0IqDG/kzCsKz7l+U6/m1H8XjknX1SetEttEASew96xzLVuLZs1jWpFsuAlaY
         GNphGQ3E9DlX6BjSEsENrPIQXLd7p7njQC4cxDcQgUYofwRgl9BpGYtuZtL90lS1EBHG
         pHl1C233NAs1YSgagvZWCq7+/tYpHL9p84yPdOoUJJqzcYlfMWgXOeztCdA6VKtOQuSG
         GthIhjUjPOmzO125D9EBjKYAQjRSrIvgMrcVST8QwfjFRwwdNWhsC5g5+0gJ7P9B7E3b
         NaRCbQ/sZIzS0cU3NKJwWAwv9bV68gGF9DresO2XTo8rKZ2FwmC7cH9uBzS+bZi5Q2t0
         eCBA==
X-Forwarded-Encrypted: i=1; AL+hErE8BsyO9m5AB58JdT6Gy9UCXYODqWvSSyRhJZDi4iAe1awSsw9gLJ8/k4jvLvAdNQXllCVfkOvkBNN6ouw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFPnTKIF5FrnppNWu/jKIovPdLUz/N+zExRhu9RyibeB1glKJle
	siz3nuaWKJLoHPvY+rX0ThMuMdRPctHwd0eMg+1Q+Cc/dMU8HI8cSlGT07ziLg==
X-Gm-Gg: AZFdTZd899Tg+y/X3ZOhSddzpxb5pLKVgC+m0nfgSfSPUimPFS0iChHabW6qC7jVBjC
	Z5FyLu9fptPEmBqSD5ppufkqTkFUE1vu9SBdZayYW7wE3ZZjDjNweRzq/j8AgeF4L2V+ykahyws
	vOYMs95593KPdUJb/aMgQuODag1iiJDAd5BcJ/kzZDnRwzibyEnSE5z3n2fDJxF0JvRBC5tMEAt
	URjjvs00p6UsvN3JWSj/oohlgpbYE4zxjfOIVhrOSj/MAN46k1AJXkeq3TnVc2ajvR2rl+COmAQ
	EkqCpBgF4lPIiTVpxxGj3StlH85JwPi2sJfRFg+VeLvjKAbP0gL94bBVFOS1UOxLUe71R0Y0eme
	+HikhI02F0dv4MEuE7YNnhv71GA1jzEMB44zHLgrN+m1/k9rF4/T98sTdOZlZqXTxSGoLmDDASo
	dT5xt7vFzBXvHxDrH2FmfRljJDSkMXp9tarTh1KSfURwFSpLQUrjZgAGrqOFEeB6v/dT4YlLAaF
	x8IL0kV5oODybKHAmFEc4M+3Fu9du3sTFB9qxbog4wcxdEoxLcnEbmN3tO5V0bidKCTvyxCeSJ7
	4H+SL2YoipTJX0McvpU/cZEOdmt9qWEx+jGF5VKw97Lh3Gng/uMGfZaVUho9KosDaOQpB1JeIZ1
	JVxGLkpbn+FBkeA==
X-Received: by 2002:a17:90b:562e:b0:3b5:35eb:5e9d with SMTP id 98e67ed59e1d1-3b8e9d2f413mr6832258a91.3.1797311118750;
        Mon, 14 Dec 2026 21:05:18 -0800 (PST)
Received: from hyunchul-PC01.tail461a24.ts.net ([211.173.3.137])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b93488cdccsm1397975a91.0.2026.12.14.21.05.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 21:05:18 -0800 (PST)
From: Hyunchul Lee <hyc.lee@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Hyunchul Lee <hyc.lee.gemini@gmail.com>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	cheol.lee@lge.com
Subject: [PATCH] ntfs: require the root inode to be a directory
Date: Tue, 15 Dec 2026 14:05:12 +0900
Message-ID: <20261215050512.547015-1-hyc.lee@gmail.com>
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

During mount, load_system_files() uses the root inode to look up
hiberfil.sys. A successful ntfs_iget() does not guarantee that
FILE_root is a directory.

Check the root inode mode before the first lookup, as we already do
for $Extend. The existing error path drops the inode reference and
fails the mount if the type is wrong.

Fixes: 1e9ea7e04472 ("Revert "fs: Remove NTFS classic"")
Closes: https://sashiko.dev/#/bug/linux-c99fd534-dc40-4d03-8dfe-0d19b88542e7
Signed-off-by: Hyunchul Lee <hyc.lee@gmail.com>
---
 fs/ntfs/super.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/ntfs/super.c b/fs/ntfs/super.c
index c091825e2c70..1e60d68e376d 100644
--- a/fs/ntfs/super.c
+++ b/fs/ntfs/super.c
@@ -1902,7 +1902,8 @@ static int load_system_files(struct ntfs_volume *vol)
 	kvfree(rp);
 	/* Get the root directory inode so we can do path lookups. */
 	vol->root_ino = ntfs_iget(sb, FILE_root);
-	if (IS_ERR(vol->root_ino)) {
+	if (IS_ERR(vol->root_ino) ||
+	    !S_ISDIR(vol->root_ino->i_mode)) {
 		if (!IS_ERR(vol->root_ino))
 			iput(vol->root_ino);
 		ntfs_error(sb, "Failed to load root directory.");
-- 
2.43.0

