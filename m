Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839564;
	b=eBsBxjbptrndTO6FmYtU9P1ycdT4u0YN4/Xsr9xFIdCeVCCxZmjOxPYOfvi1pVNnWedj
	 9h7h5rgBlTB34VaDJ/M11GSXxUyC1gY2S26BsV3EQmYLKfTvLUCLesV3ihBXIExhea0qv
	 0/vY8j9Sv2LYmsXcKhTs37/0N70SKJdQnbTxNSa7T40Xm4ZRfzW2sD24Rfh+i2TmqFvTm
	 z+geyPhNkO0Lj6doDjSLMEHP4nWAdaFm7NQbak6tEfJwrbdspemmdnN4bWmgeMafi08D7
	 K8lNt8LGPLdrnxodCF/7Q6rlHIM5wXdB3z/cWIEON56G7d0HOpaXEyTEm1fTL5hHzEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839564;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WmfqPZfBLUyf+cQ9LBhQfVFZveiSjxhcuoGYcs8Ores=;
	b=GtzMjtfvkYYcwPX33BBX87kjF4RwpBtDolmPxFUWq+031K9WcaT4iNYwZbG2GpBZiR+2
	 R0eXk0ZenfKP0hsyNMk132WoIBBJfqy7nL+yMCIoqYc/oyY24F09pWynX9yE7/yQFXWes
	 3XLPjJr396ut0TlGOuljEqVzRgIsTmd5xm3+rlJlLy2Ke377M9pgWNDDjQOV5b+ll/E1Y
	 H4YJo46+XVhvyMt02f1IFwDmwUK2GkWAOL1bmTIl46EzQSzd0ooCMZDwNTRvQnyHK9cYF
	 dxbkGwgbozvj9b0Z5KhJQlDcHZ/EOWafYhFTx0a74XgjwiZiiv2JIYc9zd7KfA0xbFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=WojYFxUx;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97B17606C873
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:52:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97B17606C873
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=WojYFxUx
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4efce145bd7so410983f8f.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 23:52:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839562; x=1798444362; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WmfqPZfBLUyf+cQ9LBhQfVFZveiSjxhcuoGYcs8Ores=;
        b=WojYFxUxwXrcU3iktqaCg578jDld6xtmv8ulR/8edSYGtEA5/6d7jd48FBse6FsnMc
         GXCBSwlah7GyRjr4z5skfMPigTIoQ6U+GVqs5k+nmTW7fC05ma8WY96vXVwla+OIgInZ
         PoxTX99VyOBtj1QXvdXaCsLzN0q5SfOPJxNSr1nWJZk0B5NaixoJd2pWA9qKcy2LDS/u
         yY+PCdxBa/YidkgDOYNrRUS2E6vPzTM1nN0PlwAHhk+pcLq7giqPvkaPT4UfzQiJp0B2
         bCi9T16EJTih4M6yRpdqf/SzOZMkG52Rta2TUDNZIs55wvAdY9mjxYXWg8QgePUdpMjN
         57uQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839562; x=1798444362;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WmfqPZfBLUyf+cQ9LBhQfVFZveiSjxhcuoGYcs8Ores=;
        b=IQkwPeYuSyM5ZHJOS/dCiHoFk4w2duOg3p9RhYPl1tXdBiQhbvu0UhAUCKEGlR6wSb
         HcioIVBCF/P7Euplc9VXEkf65aRrE92djeXF+LO7NSMsSCFmC2tdjnkQ0GPRP65vUTcN
         ShLbAItfB6BhSEmwhb8j6WAReDFBE08eX9XGJ2oXYM6SlyFp+v8mInNCqo535X+EVPum
         /SEB1Oe9bYZsiKaCEqzsz9/9KCo0F/beivZkksczC0OouRelVYXPKfPmcq5Y+JoIkIc2
         v0t/GuVcZ4pfaTLWNOoYRdenuhJ5bEPH5iwPThXvLOkigE4FQPXSYFu8YYp1Ukuvshw6
         TtbQ==
X-Forwarded-Encrypted: i=1; AL+hErHBsna+vHSFtnvTyWolMj4hQJLmArJvUbrM6GzaTvgwutd501YZHQ4LCyu3JNuwh/4LcfekXoqa2OzA0Nk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEZqrc8hKEwvfKTFucgaczkHBdpUW+SR00ANLyT3WLk14tVt9W+
	MSJ3bb8Ud6uGXYVno2sbfc9reUYbdX7YtcTRfNMQ/px909U2xLY4jcKG/D+TA3psmc0=
X-Gm-Gg: AZFdTZfP5k/UBR57QK9rdmKnWMPWxWXATkzOFMreda9TzW65+hgKbvf2Rku/RrIZaPT
	a3KXBl91ZWMoHA3957bF6zXkofh/dT4at5YWorHubaF1Fa/RqcxHO1Hy88OWJ3bGTon9SVA/cPJ
	OeNE1dmXLaRqj9Tp7lz0K4uBcMJP9FICPDcWhy93S4obqvgi0Z+2A5PDZtkaBG6Q6yTX6Cs8Lyg
	reuKliHyrdMcsE5RxNfcAY0/uR/Iol/Ikupv3WUVjGfqBWQ6CissmerSUZ0g4SY7ZM1IEU9PNC7
	ui+4hJHGj7/8m2WacqQcw5syPsIZVpr7mfQZRo8c8eMCkKRrmMZ1NUcYZ1EsPnLLq7V98u/VQoh
	WWmXVnhtuwTcAR9/3i8fZjdDYvyKJgdMmcLqLQwQC42U+Wr72HesuMbVluZvnEop5o6o0CIUjff
	6cBFDyOgfBAorRLAjtuaUJ0cVrUYkxwrDhkDjk99bESQ1e+23GxaW4k395z/xE2WuOTZP4FJoWe
	GsomBukGaqkrkJhRXZ5S3vGQ5YllD105x/Ht83kxrzSEpmXjPNCupVJOgCBTKKDA7X8OYDY33+I
	0PuGweOCXpOt0B4OcI5xbK+VoMBg90mAMb6ZtZD6IfsyKCVKZ1432Px4xygVrhoanTBlfILQy+S
	0Tbg68S70SaGSKcTRCLys7EQd3nCzREHN6yqZq9iJrEgcVctzZQ==
X-Received: by 2002:a05:6000:2285:b0:4ef:df90:e893 with SMTP id ffacd0b85a97d-4efdf90eac1mr2087636f8f.36.1797839562019;
        Sun, 20 Dec 2026 23:52:42 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:41 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 23/64] ceph: don't let session recovery override fencing
Date: Mon, 21 Dec 2026 08:51:28 +0100
Message-ID: <20261221075220.308494-24-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221075220.308494-1-max.kellermann@ionos.com>
References: <20261221075220.308494-1-max.kellermann@ionos.com>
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

ceph_force_reconnect() sets CEPH_MOUNT_RECOVER and, when done,
CEPH_MOUNT_MOUNTED unconditionally.  If the client gets fenced or
force-unmounted after maybe_recover_session() checked the state,
CEPH_MOUNT_FENCE_IO or CEPH_MOUNT_SHUTDOWN is overwritten, and requests
and I/O that should fail go on.

Change the state with cmpxchg().  If it changed during recovery, abort
the OSD requests again, as recovery has cleared the abort error and
reset the blocklisted address, and skip the rest.

Fixes: d468e729b74e ("ceph: add helper function that forcibly reconnects to ceph cluster.")
Fixes: a68e564adcaa ("ceph: blocklist the kclient when receiving corrupted snap trace")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/super.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/fs/ceph/super.c b/fs/ceph/super.c
index d6fd7a241491..1a450fd1dda7 100644
--- a/fs/ceph/super.c
+++ b/fs/ceph/super.c
@@ -1720,7 +1720,10 @@ int ceph_force_reconnect(struct super_block *sb)
 	struct ceph_fs_client *fsc = ceph_sb_to_fs_client(sb);
 	int err = 0;
 
-	fsc->mount_state = CEPH_MOUNT_RECOVER;
+	/* don't override fencing or a forced unmount */
+	if (cmpxchg(&fsc->mount_state, CEPH_MOUNT_MOUNTED,
+		    CEPH_MOUNT_RECOVER) != CEPH_MOUNT_MOUNTED)
+		return -EBUSY;
 	__ceph_umount_begin(fsc);
 
 	/* Make sure all page caches get invalidated.
@@ -1734,7 +1737,12 @@ int ceph_force_reconnect(struct super_block *sb)
 	ceph_osdc_clear_abort_err(&fsc->client->osdc);
 
 	fsc->blocklisted = false;
-	fsc->mount_state = CEPH_MOUNT_MOUNTED;
+	if (cmpxchg(&fsc->mount_state, CEPH_MOUNT_RECOVER,
+		    CEPH_MOUNT_MOUNTED) != CEPH_MOUNT_RECOVER) {
+		/* fenced or force unmounted meanwhile: abort again */
+		ceph_osdc_abort_requests(&fsc->client->osdc, -EIO);
+		return -EBUSY;
+	}
 
 	if (sb->s_root) {
 		err = __ceph_do_getattr(d_inode(sb->s_root), NULL,
-- 
2.53.0

