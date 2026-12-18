Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797557044;
	b=H8dxYr4aR7y87guq8Iq6Xs8fjUWO3caL50f4QOg7NwoidFCX0y9ozQD9xU23DpAT6G/s
	 sCTdkt1EDn8TT1HvtCZmksC3CCJx2pH97wD293O6TizGST6vxsun/TKTSDgGg/wNWD3DU
	 pC92FkJ76LdKgYrBNqE4w4SYPsaj9n3b81qYONlsecknnAq/dyGKk5UjRl+T1ydPF01F+
	 Sp9Z8sEUY7F9vHsRO3K7RocVeC3OESdkncG3spWizTb/8xyadRUHXhM7NWljY/0qxJIKM
	 TL1loBdOaF4fPv8M8EYDrAzOq9QO1dZ8LuKmbGYW9Z6we2f2c+pp9zeZBFXe9CXWpKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797557044;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Nt66IhbEoA4lg0ILiRA1zyzVKBSVVJM2spPBDWZpsnk=;
	b=lASAZcUEYRPFMXjtSFH5R61vIn9ui8asH214iUSuoPIX2gs6dNCWMbIZpTUtVoAV5vfk
	 /3mrp25Xali3s1LI+1lolxUm6C+GpN2lUhXEWZU2wYsrFh85keGWxkWV+cHqoTxo3aGKy
	 WR/Wh68Gv8jrcSQot1vnDxEuTTDEVc8WpXZaCVe71sRXSN9UdN55Mb3mmviW17gUtVMIO
	 MfMLIQGQuA3ofuA/dcy5Wz3DkRh7n/yWx7FvBiFlIM0RUHz9OMyjUyV7lB3itfWYPsp7r
	 GDt9RSXX7AwnAVUwR6jG2vOxS9YaJjslJHZ1v2b4lYzKBJjWYSb+LNy824gZQ2bbiBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=docker.com;
	spf=pass smtp.mailfrom=docker.com;
	dkim=pass header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=JshfvIhl;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 736D0606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 01:24:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 736D0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=docker.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=docker.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=JshfvIhl
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd999df950so10682515e9.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:24:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=docker.com; s=google; t=1797557043; x=1798161843; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Nt66IhbEoA4lg0ILiRA1zyzVKBSVVJM2spPBDWZpsnk=;
        b=JshfvIhlAq1eLjk1gw8ETzHtgHU6Z7V/zv6eBR1n+H0WPJljoviYkqYdvs8KEPb+rm
         DeAaLC+VRFrihsV1OTYd7MIszyYoAgTz7xf/FTrafn1uLSdaZxaGKfnVZeMGbmP6W2dY
         ddm+y9W/1bUL3MGONEYsdAo0aGlx575z44SXZkEH+4uHIZ5L2Ovx1eRdj+3O+ybsF64V
         DvgNPw5XDez/o+04QhQ4tijLmcfb4cpkIxaOm9jMlWH7wP9axpXko+/4upadHMssYM8z
         7XJGUijj0wISNmzIoPrC0lya2OIhue4VfQrLy1jpu5QeCFeD2BaVwq7n8tPV+++ceDyK
         vTqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797557043; x=1798161843;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nt66IhbEoA4lg0ILiRA1zyzVKBSVVJM2spPBDWZpsnk=;
        b=czTmlaZUjtbG2HfMiC66/7POOPBmIwc9FApuVUzXlGvpfjEjqIX4l7O5m50gq5pZMz
         RSEPwfz/+yzX5oKTtQ+aIOOML+/Y2BRBe1GBzsRUrkF0z0nAq9/jwgFuf6KkU3dePUC3
         Yxo/z0lJ6y3yY5ydF4XOGJf71HVTqtQnY5zcK+QGA9F2cMhVJ9g/o2R3e44UF7yWlq1/
         xj809jvm3EDD/yqO0d93QgxsO183PyvS+6ztOQ3IUcKc/SGDrCx3REFZS3qqpZCndzS2
         ty5wfbFRL/b0/QNsBQHXcWCmifWScUBZn6MXDL4GPt6miTtpiOENW0FkwtLcZvNuCP3c
         2OkA==
X-Gm-Message-State: AB4q+uHCEAt9GeKs9oXKY1QbxX6Tl72+fh1KvaAm1ksP63KZYKJTKza0
	6jaVtCtHl8/AzvCo7lfUp3LRG9f49xD4eSjqaUZmUl20qCIvKnf+7MGVOcu/yWPMq/0=
X-Gm-Gg: AZFdTZc0T28iM7EMo4cli+CBnCZ8NGlrYgmot4hboh4Bv8gbZJ1iz8+Eg3KBpFCiFTt
	OIfH+MjmIk1vCaJ6lW9Ne0ic4T7yRn8SUijQEyZ3/xdP+FxJFC2bOOu962u5lZUI/xO4DGyFXZE
	yVIsb1/cncmEXxxdSp3LXaq03EqVWw8hD1auTnl+rnNUJ11x0h4dYBV7mnZ7wnEewvE300blRAL
	cYL6v/lQeunH9R2ndJo2A0QvYJZakJjDMa/XBsNQBLahpJIH1Q+EdSYAvPjiEaoXah8kR7VkuO1
	Em7kFPhP2xFlbRBPSMQmo+pF2dEPwU6OO3K5QYCx7P+j7tFIPjIAyavaVxedSrB45wc9AJm6l6G
	PYcDOwo2z3sqYEVBlEwaDotqHLMWgG4RIuFA6dljrt4AJFJBfx1PDK2T52SJoA0Na0/VaE1eikl
	PpPtB5r7qJZiUWWU//3prvtwlLpg0+Ksc6T713RSN3nUzhM0TtNQAqasaaCUMQm0zMqpZ4s3wPh
	u0+RpNY2QJK22/k+F8cDifuWO10CkHlgfp4phgP54gkXOlBPM9Z+rEGJj7l2+d9ZnxmjvX6XzFN
	EQhZCvlcLO9u+Rp8L/zESoM1GQs7oPCnYHk+Duq6CjxgB53zkl32RI48V/BBKax6f1L2x/9ZZQc
	SAFNWsM6Aqy3LXQ==
X-Received: by 2002:a05:600c:3e19:b0:4bd:813f:5585 with SMTP id 5b1f17b1804b1-4bd9e0b0e20mr58161175e9.6.1797557042901;
        Thu, 17 Dec 2026 17:24:02 -0800 (PST)
Received: from F7R9GP321C.fritz.box ([2a02:8108:8388:6600:7df8:2c87:5eca:25ae])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8c775a68sm256540235e9.9.2026.12.17.17.24.01
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 17:24:02 -0800 (PST)
From: Gao Xiang <xiang.gao@docker.com>
To: linux-erofs@lists.ozlabs.org
Cc: LKML <linux-kernel@vger.kernel.org>,
	Gao Xiang <xiang.gao@docker.com>
Subject: [PATCH] erofs: validate internal inode types
Date: Fri, 18 Dec 2026 02:23:59 +0100
Message-ID: <20261218012359.7251-1-xiang.gao@docker.com>
X-Mailer: git-send-email 2.54.0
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

If the packed or metabox nid refers to a special file, a metadata
read can call a NULL ->read_folio().

Require both inodes to be regular files, as already ensured by
mkfs.erofs.

Fixes: b15b2e307c3a ("erofs: support on-disk compressed fragments data")
Fixes: 414091322c63 ("erofs: implement metadata compression")
Signed-off-by: Gao Xiang <xiang.gao@docker.com>
---
 fs/erofs/super.c | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/fs/erofs/super.c b/fs/erofs/super.c
index 67cad72c57cc..824340bb3998 100644
--- a/fs/erofs/super.c
+++ b/fs/erofs/super.c
@@ -676,6 +676,19 @@ int erofs_setup_managed_cache(struct super_block *sb)
 	return 0;
 }
 
+static struct inode *erofs_iget_internal(struct super_block *sb, erofs_nid_t nid)
+{
+	struct inode *inode = erofs_iget(sb, nid);
+
+	if (!IS_ERR_OR_NULL(inode) && !S_ISREG(inode->i_mode)) {
+		erofs_err(sb, "invalid internal inode mode %o @ nid %llu",
+			  inode->i_mode, nid);
+		iput(inode);
+		return ERR_PTR(-EFSCORRUPTED);
+	}
+	return inode;
+}
+
 static int erofs_fc_fill_super(struct super_block *sb, struct fs_context *fc)
 {
 	struct inode *inode;
@@ -789,13 +802,13 @@ static int erofs_fc_fill_super(struct super_block *sb, struct fs_context *fc)
 		return err;
 
 	if (erofs_sb_has_fragments(sbi) && sbi->packed_nid) {
-		inode = erofs_iget(sb, sbi->packed_nid);
+		inode = erofs_iget_internal(sb, sbi->packed_nid);
 		if (IS_ERR(inode))
 			return PTR_ERR(inode);
 		sbi->packed_inode = inode;
 	}
 	if (erofs_sb_has_metabox(sbi)) {
-		inode = erofs_iget(sb, sbi->metabox_nid);
+		inode = erofs_iget_internal(sb, sbi->metabox_nid);
 		if (IS_ERR(inode))
 			return PTR_ERR(inode);
 		sbi->metabox_inode = inode;
-- 
2.54.0 (Apple Git-157)

