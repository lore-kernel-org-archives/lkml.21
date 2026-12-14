Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267791;
	b=4gWQO8F7Epfyppv25NCncfuL0P6TiJRqdvEFUFCBnnoCacDDbErStQQJA9x5DqNHcraQ
	 kLThH6T4d39QeNLtRmZx0n4YqOXBWTUtLDIq6tbyyA6dzjvNJXeZkZlcjmjEA7zTEJ0MO
	 w7QR1K9D5JJfJne/izE1iH3rk5Pubh3X1pST/dUstNtVg+0gZRjNDAtkGz4DWgx4TaL3d
	 N/bU7o3yts7D0d/aMUOizwS44UVRV4SDD2dq9LtYJjxml6N4/Z8ExLkYvudCY1uNBD+UC
	 6di1+H03sk+LG10S7YM9G+AQZQzo3MEc0U4cA7vho6UPg7cAeMJRgMqJOUh5MGk2HVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267791;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=eVVIMi1OP7TrA9VP04Fu0obU3zh4RybT7HOo/ovzYHk=;
	b=k6LXBz5H5Ex+nRtbQHxxLnuNvQDoTTOGDBG+FzDDHeKaAHCWM89CLItEZTeRbSeNO3Bp
	 GomZFE5d2wyS2317yZehXR1iC9CCX1yvglrmYmOaqAMGeMZqCiIrZ6NzxKaknkiAmqGo5
	 Ux7yAkqTxvVa66sUttUqbtI4+FGMJC0wLdpdmKDsiGzSazZ7SeLCSA646hIae0wittVR+
	 +ZgpXohtPNuSwsnlst4bNvfw2d0n+SAPgvK2riI4vDbcnBKd2uwb45d/Pl3mP2oOTEz9P
	 89izGp5hGtVhaSlU1oXdV7ZSjVXXTOSf8a1XnA6aOviM7DHLcbLGTERpyOBWkFwL0zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s0VckHo9;
	arc=none smtp.remote-ip=209.85.221.179
Received: from mail-vk1-f179.google.com (mail-vk1-f179.google.com [209.85.221.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DB35606A32F
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 17:03:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DB35606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s0VckHo9
Received: by mail-vk1-f179.google.com with SMTP id 71dfb90a1353d-5f0207f83a3so149246e0c.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:03:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797267790; x=1797872590; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eVVIMi1OP7TrA9VP04Fu0obU3zh4RybT7HOo/ovzYHk=;
        b=s0VckHo9WvqGccmjiVcbxcvoOb0cSJeF9D6dpta9fJaYRJVAVFI3Oj2cccGmcm9Slz
         zZUkQvZemRfIxcuh30IWZXdpnIj4ipEDGY0QTeCAbzqFGofvnyRPqPS0OydVWTIdsD6i
         mi6V+K7Wdub/HYnMDFEltR4rHn5cFKB1483VID9zI+zkQhRm+gSPcwYEUakJEXQR+OzT
         YlZeoxwJvdlxWV8Gyady4KZNxNsXOPC21lfhKDJrfik1oX2Lc9FgttFWG3V9uh0o0HFD
         PO31Pk9j/+1IzJsAaZN0lRLJz0qOhpoX4ajx8v/yEuVzpfMMzxez3wXJnyxS4pkEHpUK
         Nckw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797267790; x=1797872590;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eVVIMi1OP7TrA9VP04Fu0obU3zh4RybT7HOo/ovzYHk=;
        b=M/A2F9wkcno+bw6KH+u/lo6ahy9Ljw0pTdQ4T0q/xMKAuRIZAlFhrFCn89vRQyuFeZ
         rFo3UsGmMtX6Fv3yQuHKxWiZeh8GFP/aEn/kxZRYx9nUpj6Z53UJ0zBzEcFQNKvTAmat
         d7rvSImM7AsZY8hrupLjP9l2HNVqqBUGGGDCCYrq4ck8sMrCuDzK6LjGOs7lrabdnQYk
         ASQJutgqLt9GnD5gX23G7U8V11GG/2fXZ2vC7/QCfzysx0FLMUIQhRhXRfkTyIJchHmV
         acufPUy1CkZgD6ixEO5ENKfqnh0Ace3HznxhYFYNcjhwI7jjntNrkdUxEwIsc5T4tOm4
         pl7w==
X-Forwarded-Encrypted: i=1; AL+hErHpbo6UN1LuFy7p4sc/suUYWDNcJBZm+uerAAhxBpiJard47QuKiQ3Lg3nqFZt8bFYp7Oz528dgJfI8WyI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEgyM3YmJjmjvHkzTJDbFFEy7+82BhptOyURHGGrBC/zAK3soZe
	u8ZKjvVqdAOAt8H64ZccSlZiwWmDFVyaYAE9bBvaAP8YF3l38iYu1RDU
X-Gm-Gg: AZFdTZdTt/6tRzRWnwn5/Lt01rpDq/lCZD/Oy+tn18LfXYFrQ+Q5eBh+mFe5xQ4uxui
	DZBMNV70gtIFII1vjdfD04cSbcH5OhTI//iOF1BUZ0Su1q+cj/LoD0mAynG/YSvXONErsNnLzfY
	04HujiBhWXULlSL5L0GypoI8vTviu2rgZgdE07REZ0juAC4yCQPmE4WG6HbEnCc+6MJ//lvQz10
	T50ap8FxrT+ImhdtQXqhbQn7MKBUwYDj5PO2hzQNKIbsX3ZW2fufQHsjLiyryRUpAi9n7/ziU8w
	upeCJVCjCSgyGnda+moAoN530Pms1o856qnQRCQgifzUKaKDDoim9ZRxzSvZTY+1p2vw1Xy/RBV
	83Ij0N/i4ksIS08md/yFUqmKUNJbKLNA/Q33UpCRor91YOYWd4kJo50djqv0AvajcDHVQ8BQzFn
	+XBaGY3nd6MrQWFV/22EG+r2NVyooOLJKkcguWRxFfc8Mg79NPA44obZkuFdYzD3CRN0d14Koie
	zKEYh+/phiKuNSLWcRUyRS+6rq498T7BgmgVDUuYivpnFi4CbN1UDV2ApavCsQ75TDrUBjFvEO1
	hEwlCGYO14QImWrarmRlfz+ua3VkGVxHrbk=
X-Received: by 2002:a05:6122:630d:20b0:5f0:42dd:c464 with SMTP id 71dfb90a1353d-5f19ee60b7emr227753e0c.2.1797267789075;
        Mon, 14 Dec 2026 09:03:09 -0800 (PST)
Received: from localhost ([70.8.223.26])
        by smtp.gmail.com with UTF8SMTPSA id a1e0cc1a2514c-9a147993861sm2264120241.4.2026.12.14.09.03.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 09:03:08 -0800 (PST)
From: <petegeeg@gmail.com>
To: "Gao Xiang" <xiang@kernel.org>, "Chao Yu" <chao@kernel.org>
Cc: "Yue Hu" <zbestahu@gmail.com>, "Jingbo Xu" <jefflexu@163.com>,
 "Sandeep Dhavale" <dhavale@google.com>, "Hongbo Li" <hongbohbli@tencent.com>,
 "Chunhai Guo" <guochunhai@vivo.com>, <linux-erofs@lists.ozlabs.org>,
 <linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>
Subject: [PATCH] erofs: keep the current DAX mode on remount
Date: Mon, 14 Dec 2026 10:48:20 -0500
Message-ID: <20261214154820.44712be10df586d7@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remounting an EROFS filesystem with dax=always on a device without DAX
support makes reads of uncompressed, non-inline regular files that were
not yet cached fail with -EOPNOTSUPP, and their mmap faults raise SIGBUS.
mount(8) does this when it reapplies dax=always from /etc/fstab after the
initial mount turned DAX off. erofs_fc_reconfigure() copies new_sbi->opt
into sbi->opt without the mount-time DAX checks (a DAX-capable device, a
block size equal to PAGE_SIZE and no inode_share), so DAX_ALWAYS is set
even when sbi->dif0.dax_dev is NULL. Keep the mounted DAX mode on remount
and log an info message when a remount asks to change it, as is already
done for domain_id.

Fixes: 06252e9ce05b ("erofs: dax support for non-tailpacking regular file")
Cc: stable@vger.kernel.org
Assisted-by: Gemini:gemini-4-neon
Signed-off-by: Peter Graham <petegeeg@gmail.com>
---
Tested on v7.4-rc7 in arm64 QEMU with an fstab dax=always remount
through mount(8), remount,dax=always, remount,dax=never, remount,ro,
nouser_xattr and a file-backed mount. Applies to erofs/dev and linux-next.
A minimal reproducer is available privately to maintainers on request.
 fs/erofs/super.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/fs/erofs/super.c b/fs/erofs/super.c
index e550d00bc..178a608ba 100644
--- a/fs/erofs/super.c
+++ b/fs/erofs/super.c
@@ -917,6 +917,16 @@ static int erofs_fc_reconfigure(struct fs_context *fc)
 	if (new_sbi->domain_id)
 		erofs_info(sb, "ignoring reconfiguration for domain_id.");
 
+	/* The DAX mode is decided when the filesystem is mounted. */
+	if ((new_sbi->opt.mount_opt ^ sbi->opt.mount_opt) &
+	    (EROFS_MOUNT_DAX_ALWAYS | EROFS_MOUNT_DAX_NEVER)) {
+		erofs_info(sb, "ignoring reconfiguration for dax.");
+		new_sbi->opt.mount_opt &= ~(EROFS_MOUNT_DAX_ALWAYS |
+					    EROFS_MOUNT_DAX_NEVER);
+		new_sbi->opt.mount_opt |= sbi->opt.mount_opt &
+			(EROFS_MOUNT_DAX_ALWAYS | EROFS_MOUNT_DAX_NEVER);
+	}
+
 	if (test_opt(&new_sbi->opt, POSIX_ACL))
 		fc->sb_flags |= SB_POSIXACL;
 	else
-- 
2.53.0

