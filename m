Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798031114;
	b=nnxYsW0M1tT79fqCjfl7eZjeE/1gWvGOBigwRIcpPqnVZTe66g/LnboTyLBO4DuC8UPr
	 SyL7KPbBeOtnT2pdhsCGHRwVzO8gJKihrsTQC2lLEQ2hZ/YleaWIaK3XjBcrGQIgATKB8
	 qzXbGydAmfvchNSt08lY62vOCwLJ+wj44r/vxm4L/XM+6OEFuUV9uFfRIy6zYS+8mYaSV
	 XQUzqtZH0eja7IMQa88gjmj3CNT2EmNn+Hzn/a8gHc2U2vPu5C1rQFcJYTg5waDZPFwQD
	 GPLC4Y2g+vLFI+X1mGBUVu8jIMDHdK2UkVOULPrUny7r0pHTn+HosWwbzrhSdgzgcVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798031114;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=o68EvH7CLi/bf4dj9icoB30qnj7lmCowAEev6I63dEw=;
	b=JaEir/22EAmbV9mkOss7iNkEKhCDkenMeG8b68NRcwwipIITsXABJOeVvV+J4+5Daral
	 LLAEIgcfGGhCmyo+1qteuLmkQPKB8Dr6Kl43Va9coEa1Q4n4cnNu9Xj+te8XA8SnHwsGL
	 RpiVJGYW5U4tk+u0AVBdUwfShVy3luLl2hwV+e3Fb4xxozc0WUmOC81EWpexAKAoeK2Kg
	 7Yn+AGkrHkF0gZ5lQELYdiPEBq7jUs7bDj2+0DV79i0ibU5tK6ZITB4HymYa/ncfCrRHn
	 VfjEzkJyPDBIx39FVkT+jZ+g8GkFfY7AIGipB1+Uo96R5xJhUZFUCB6LsuIRw1VNU/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AkU9euNF;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EF51606A336
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 13:05:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EF51606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AkU9euNF
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-ce3ea79807fso1324964a12.2
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 05:05:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798031114; x=1798635914; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=o68EvH7CLi/bf4dj9icoB30qnj7lmCowAEev6I63dEw=;
        b=AkU9euNFisFrbmUE8cLRYDo57+hyDOp6+C+QPoBcj/AFW3qBk4t9QdQkbm3ihLwD8A
         dSSF9m6yT/P4JnEqIuUP7YKfbI2UgLyS9SgJR5AdVm4UduJJl9jRLj8y9pvP+uwFsJNW
         1K+YpEyi225bWP50JILOiAmiTNBH/UtibALVC3d+3zKLGA+KAbZXxiLpKMnOypW0AZBi
         B+wJGUhS1zAQ+/rljCmjXjMi4S1TOhUNFz2k8JVY5RnIDEctPwBkKgtJX9kz85BMV2dI
         d7COneie4M+q2aWwRm7vlH07tandRK9Mz96kcNYhWuVOF9zTE3StZXwU7x9bn/nwK+YS
         jNpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798031114; x=1798635914;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o68EvH7CLi/bf4dj9icoB30qnj7lmCowAEev6I63dEw=;
        b=HjcuxdRsE7wUx2zsjsCeFPE+R/+57kfft2rFUI49UIf1hAkIGvBd74ys4QUqo9stY6
         Kr/x8tv3Vk++mEge9jcA/5waruKP5jXxt0+qiWSICRWqaITpfkUTw+PzGCJ8b/JRFVvm
         eJcC3SsUlsIjNwx118ZyWmcXCIf2og/IQsG8zjXVveDuRFJmjz81kZlT4THHH41WZene
         Mbqd8IbcYHq5t+nSjBl4T8805qEtfymfLiNHA9FSffcKHFqH7bEtr/p9Vi8LC7OWZvHi
         1mJyPajiPw/GjhofQ6fvt8fd9lgAqmFYvDDbenSO0DxT62Ddbq/qNa1+UQ1+laIxA4jN
         LjTA==
X-Forwarded-Encrypted: i=1; AL+hErFjft8mNQqQxYq+YmIy1qQIlegssk5454YzH512iCKQ8m4vnycRaO8YKJzF2tVOIrv3GSVTNjt3vcF+2Uk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEKHAe0+ZrrzoOehb52ISW3X7cW1w7DLKwtmDAvX9p2LxAOt7l6
	sYCcbFT8AF2boyx42ItodtUkGdTDvLGP+hVa32M/sU6GTsvXGxVX8cPV
X-Gm-Gg: AZFdTZfxq4qa0mDMV1rg9JhcCPiPYTNPNnyqqD0BGguVmXQ8Oz/hg4zGZzfckSZnLJF
	3B2A/1blZdn0wlkxy2qiJO1jEEoGYPkA/n8yE9ZkYd56tE/cU3wlDkSSHggHCbcoiGa5wqtJn4k
	mnxsM4rp4IPnlni3qBTfT269p8emAp1dtQu1WPgmfA+hHftq7iQFOFm2O+LRA0PrRegjFfcZN5u
	OcdlG1xET/b5sBc+Y4TRbG33558bc2DipxnUZmoE+zX9jfmjspYI1XK31OXQVTBAniCAOZw5X2D
	dfw6rfleTojnT1yPWqrbpG/xwWyHNqFZYYueWBmD4ur+FeGG7gHgXL9oejVOyD8vRFwrkD8If68
	9ijDsOZA9jY1iL9p37LlC5sRhvqbdWKFazvloej3AY0UejrUhSen8jkgdbYh4p+rXCDMQRyzHQl
	5ufejBBX8+fi7avF7UAQmbvQX5L3dbLj2RF8ECaM++WnsZijuWiTTn0sXe2/M9ntRvespC4pQIU
	ldtEuEJnU/bVH+KQj/LDRex+m1V1Na4PmyC5bD8kA0biUoy9dlo/1NIkgUKkhNJtkjLsV+XID9J
	fYWLzMjEZmWDSUMl9eZaDs3TZa9qm8gN7PqhMn2N9N0EdjL3On8lnp8GyLw2vaaAjqNWUqhBh9Y
	1DFUa7GT54ax05L/EVV9kByEngR8TAycyq1cj1YopkaVZ65gDZzQYOJUfkenUfVM+VHPzJlIBYP
	Tx/60x4ULI9SXVyt9thsUukRJP5bJWIGM=
X-Received: by 2002:a17:90b:3849:b0:3b9:582d:f5a7 with SMTP id 98e67ed59e1d1-3bbbb440e35mr5365767a91.17.1798031113630;
        Wed, 23 Dec 2026 05:05:13 -0800 (PST)
Received: from MSI ([182.10.71.65])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98db32f32sm13295343a91.2.2026.12.23.05.05.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:05:13 -0800 (PST)
From: Elvand Lie <elvandlie@gmail.com>
To: Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>
Cc: Keith Busch <kbusch@kernel.org>,
	Hannes Reinecke <hare@kernel.org>,
	linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Elvand Lie <elvandlie@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] nvmet: make the DH-HMAC-CHAP keys in configfs readable by root only
Date: Wed, 23 Dec 2026 20:05:02 +0700
Message-ID: <20261223130502.1953-1-elvandlie@gmail.com>
X-Mailer: git-send-email 2.50.0.windows.1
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

The dhchap_key and dhchap_ctrl_key attributes of a host have mode 0644
and their show functions return the key. Any local user of the target
can read the keys of all hosts, and use them to connect as one of the
hosts or to pose as the target.

Use mode 0600. Writing the attributes was already limited to root and is
not changed.

Commit bbca7c312ab2 ("nvme: make the DH-HMAC-CHAP secret attributes
readable by root only") did the same on the host side.

Tested in QEMU: without this patch uid 65534 can read both keys, with it
only root can. dhchap_hash is still readable by everybody.

An AI assistant (Claude Code) was used to assist in finding this and to
write the patch.

Fixes: db1312dd9548 ("nvmet: implement basic In-Band Authentication")
Cc: <stable@vger.kernel.org> # 6.1.x: eae324ca6445: configfs: Add CONFIGFS_ATTR_PERM helper
Cc: <stable@vger.kernel.org> # 6.1.x
Signed-off-by: Elvand Lie <elvandlie@gmail.com>
---
This also applies to nvme-7.5. Hannes' series "nvmet-auth: parse dhchap
key from configfs attribute" (v12 10/11) changes the lines right above
and keeps mode 0644, so whoever comes second has a small conflict.

 drivers/nvme/target/configfs.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/nvme/target/configfs.c b/drivers/nvme/target/configfs.c
index 0e69aa2fd8c6..255b186b16cb 100644
--- a/drivers/nvme/target/configfs.c
+++ b/drivers/nvme/target/configfs.c
@@ -2263,7 +2263,7 @@ static ssize_t nvmet_host_dhchap_key_store(struct config_item *item,
 	return ret < 0 ? ret : count;
 }
 
-CONFIGFS_ATTR(nvmet_host_, dhchap_key);
+CONFIGFS_ATTR_PERM(nvmet_host_, dhchap_key, 0600);
 
 static ssize_t nvmet_host_dhchap_ctrl_key_show(struct config_item *item,
 		char *page)
@@ -2296,7 +2296,7 @@ static ssize_t nvmet_host_dhchap_ctrl_key_store(struct config_item *item,
 	return ret < 0 ? ret : count;
 }
 
-CONFIGFS_ATTR(nvmet_host_, dhchap_ctrl_key);
+CONFIGFS_ATTR_PERM(nvmet_host_, dhchap_ctrl_key, 0600);
 
 static ssize_t nvmet_host_dhchap_hash_show(struct config_item *item,
 		char *page)

base-commit: 64d0b2eb8742862beb59c400a33fafcf924f1165
-- 
2.43.0

