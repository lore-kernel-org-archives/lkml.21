Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526817;
	b=LZJIcpKpTT3yW4kdXZp189j2oapa4Hb3ZaUsS+vMEL28LZFm0n8c+CtK2GFEreEkzzcG
	 myLf2KU9VT4eJ59VdV3TgZKP8+ifQVehbc9Dpb7DemaeyQNSulq2joKre9O6OcnVhuQfB
	 dDxSLTLFnsy7fQ8QB/nS0AoqJu1XMdTgMfVqBaEXKoeP2qNM0P7pWNnICYPfdDIZd8cJg
	 hObgUEoYaGYt3tNwcGCjlf4L5AT9UL91Xd+QKVZCMNFFYkn5c/LtA0DdYHwqa5D5qLU6w
	 wBNMj2mgNdQ8oDTWIzkh9P3kVWux4NXzFFN6hDOhbj98VrKBnag5qJyUCicjBn7Hnaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526817;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/7BX7Ntwi5O43oXvhBoXNrAbrxTnPS10NFtehO7swY8=;
	b=scdYBR+vAcUJxpRmjYs1eEqeMhq4JwY79oYyxAYSX7eXli+uyTV2yjDuUv21bSDreb6+
	 mbSZgtqJJxJlvlCrkuQZ0aR3NJgTNOK+SUXym2TJ6J3hgzIXr8mYaghgkGpmXB4rvk6nT
	 t+y8hGk8p3mJmKED9D9mqbc656TtE+C0T6zfh5IjpHzrUHueV7X2mK236KbmTkEWjgtHt
	 jPc4BNPEjioTXKtmoLCKa8WeoIs4ykd66gPfstIHo4kZxvTw8EX9bOIxqHEI5flsQgqfH
	 hpIBNNR7GCQeeJbmu4KCKlC+rWHcpeyie6s5OerWZbWfr0AaKkuPPz21U6ZZorQoNGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=YTrkq6p6;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECA15606A6AF
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:00:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECA15606A6AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=YTrkq6p6
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-492690dd5daso747504f8f.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:00:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526815; x=1798131615; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/7BX7Ntwi5O43oXvhBoXNrAbrxTnPS10NFtehO7swY8=;
        b=YTrkq6p6s+r8YVPyRZFXRchZFXTPoOdNKhWnvtCU+DJRdk3yXiIUTCC8CxT7P9n67f
         Lgstc5WCuO1doDiIXTe25BEzrSNARHd1aLtvHIQ72HNGZlm9y4P53TqpTxGFJip/C3Xy
         X3DLA7gj3ypwZ+VywCnuCR6cHw0Ab65vKkN21XK9jtVrbl+r72e6UDgk8LQjCqRJakkx
         VLIFpq6krIsOmCtXS2NKaA52xW4ORAsLv22tUC48bgh2+BrbyFup5QKtFZaEzIcCGPc1
         G654ur7LC9o4reUxHKDbI6y9raKF3LqClnG/Tke4sZhNUktTq9PFbiva2bgGQnJCcqeG
         ksNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526815; x=1798131615;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/7BX7Ntwi5O43oXvhBoXNrAbrxTnPS10NFtehO7swY8=;
        b=RGdi7vXqZFZDArOYgH2tXBJEE0fw7h4varKKWB9zd9Swln6aojnzlNOsBPH0pHMAbo
         j2BgnpZycbaYYkVFZjnGm21GvFuDQdoVndkB0hSxAovmkn4ymf8m6TrQRbgAJvDPXFQs
         36aqLBVFNzea58cjuEbJ49ZY26fIZ+wphPwREq0A5FKCk0HQSSssCSU588ype2SInxr4
         Dnut0PfH2ylmuZAcJkEM4XKBeBIMa6oJ33gUVZdEnLG9loSNukCDCyff27IG+L5x7vCc
         rBgrU3d+N6OjYaiLBZ6l+jowO90m2FHu3hDqLMqcS8m+R+6BOa8fbHwWnu87RZFkrGn8
         SSng==
X-Forwarded-Encrypted: i=1; AL+hErFwUHLSNsF+AKkFA53izz5t2VWgmXR40W0gySZECn3e99wsiTXt4qqYbqPxZnY+dDG4uFm9fT+S8dVmuq8=@vger.kernel.org
X-Gm-Message-State: AB4q+uF9QkQQ0aPViUl6pWrK5263REeSweOMeAyHefaP4uIeAnWIkyl9
	4pCzOeroAY3rGgkBDMa6bKYMqL/PI3U45gcU5vUnmNzKNnbpk6Q1IKmk1sQV+1pjgOE=
X-Gm-Gg: AZFdTZcHvbZ5rkcrVLj7Ql0FerMAOMwR9kqytftjEWuWSLLXsyD4lsdz/N5xzOWYbKx
	d1It8/xIA6da6ecl8ZgoSMO2uwONv+HONnARRrhbhR1U5UERx7h7r4ZP5N6O/Zu+iGAKCePAHQR
	Tm7ygGQEYQPb2q9r1BkUmrh62SzKvFRTSinRp/YyLHZkpm+qVH1AlyoH8Vw+AtAhO63ZFbC+MvI
	mN75ysb5mzj8hkBdT+C8X/KYVv/HO3kfKV3xOMJhmKT89ojyxUvwrxE93FNndzuCwMu69mHoKGY
	Ftoc/FCKMsfbkUCs6kO8JK+4m5FsZCI2U0xX1DdPhYVKM7unEkJG85rXgumTpsP1g+Zz89Zpqbt
	EBO0J3PHUSlEHDeliqeyrWjumaO8dRyUqTWxvuE+BBlOUIPG2s7V4vcEtKh6leOMDtFQBBuErzm
	HWIzRjGLVt1uOKzA2w+wMVZIWHSg0KU71wPdW9GcEHlx2rOYVcvx0skI50JhX7AUTsiDEJdat68
	aFSCfIZ/XDPI24uWdJERh2TO/x7SvE+79z9wUCgk5Za5N8luf82yXhCODBmalZBsXmar01Lu0cQ
	foAYXHI3mPz520zpmGdh+nRY/R3JTFhxBLJoHlWs0EX0TlZfAyjvjxAwFYhdKM5zD/Nu+R1f3Ax
	61tyXYxRyRfUMuV/e3UyGfNye2Z5EkmTGnXe+
X-Received: by 2002:a5d:5c89:0:b0:4eb:3bdb:4426 with SMTP id ffacd0b85a97d-4ec1f67a8e6mr3993613f8f.52.1797526814666;
        Thu, 17 Dec 2026 09:00:14 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:14 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 14/43] ceph: don't let session recovery override fencing
Date: Thu, 17 Dec 2026 17:59:26 +0100
Message-ID: <20261217165956.2732454-15-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217165956.2732454-1-max.kellermann@ionos.com>
References: <20261217165956.2732454-1-max.kellermann@ionos.com>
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

maybe_recover_session() checks that the client is mounted before
ceph_force_reconnect() sets CEPH_MOUNT_RECOVER, and the latter sets
CEPH_MOUNT_MOUNTED when it is done.  If the client gets fenced in
between, CEPH_MOUNT_FENCE_IO is overwritten: requests and I/O that
should fail go on, and the fencing checks before reconnecting sessions
and exporting caps pass.  The CEPH_MOUNT_SHUTDOWN of a forced unmount
is overwritten the same way.

Change the mount state with cmpxchg(), so that recovery starts only if
the client is mounted and does not override a state that was set
meanwhile.

If the state was changed during recovery, abort the OSD requests again,
as a forced unmount may have done that before recovery cleared the abort
error, and skip the rest of the recovery.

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

