Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839565;
	b=T2FOpYG1ritYwHT3AMcTxWwLtAiTDcuKh0tHI7IQtTHQCaaIePbUIepOsA787g3g91SL
	 /MImDpNx1SjhlaEvsSUymujdb13W/FP39aoZP926XR0idQTLIh/DH4VWq5SzPMrU5cTnZ
	 vL+L/dsIPwaJYIihDQEywQTMvG0E7WGwQqDQNujlQ8nJ2RZiAN2hUEe5fZjE4AqAG74zA
	 QJ2UMikkEZ4WFlL/pw8+3LvzHN+doRnxTPlEq5QRCHjObwBf92BiCV8T2Q+/oThlvCXnw
	 XpYRUk/yjh1X03tCdXMNkG8AD15HeRiqj/XQq7t4K3bQQX5c4B7PRun7SjV8PyBSGEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839565;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Px1M7S8Bsssd1UBdAbtx3bfb+prC2Bb9w7+PWsPDUjM=;
	b=00hTju+EF4H1tRGWl82yTnwJbieYedS0P43BmMiRN057eOiny8VYISt5Hwbhv/kJtYE6
	 TWdYukIsRYOw/FZosHx5SDnEM56c4jsxDMgrWqMsXzOU9ed4Z+TUYz2raggIDMo/oBzzB
	 EHD6JW203TT7EeJ0zMGfvsZM6tFXzNQxB7YKVaONjyuU2GBGXrFYqwqP3EEbAeJ16QP3m
	 gWFyt5FQXpZPBWB/+4iz/dhwD5Z0qhw03vaDvCv4C7KVXAdC6q6yPsHiU/BTzwfmrjcCG
	 6xFs6f+a7Ew05sDCK+0uYg7/sVlIeOiqlu+P9Y8COtuDoDBYCwkLhiaQxvphNcrMJZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=YxM3cNsk;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C978060A6F4E
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:52:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C978060A6F4E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=YxM3cNsk
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4eb2bb4c578so2940302f8f.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 23:52:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839563; x=1798444363; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Px1M7S8Bsssd1UBdAbtx3bfb+prC2Bb9w7+PWsPDUjM=;
        b=YxM3cNskoVO+rK+j6Z/l5wCYZgbzEbP/0e5UefahJLEL6UUEfewDSh/LunRZaDQnmc
         D+yg3crk2nYLN7lTPFiqpK7kEg3nxiYpbdhG95EMleC7ZZozpiVmgrYSmvDzOIU4/koc
         HBnk1Iyw2FZH+P9pHfCp0kkLFYEhV3tNLdaVFTilru6lU3Xw9oaTicHWtw3bxyUMzLk5
         +YoJNf9m+gBTbHWdfsvK9iw3pSZtxRSJCL+k6DcrFyNOcQllyku1dJeBUI6m55WGCqEW
         eUSSUaeYZYjew8ZSqL2BnCUvO654H50WUme9AE/ENS7tVuc69fiHGJLmgXmDrdNWdH9e
         ilGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839563; x=1798444363;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Px1M7S8Bsssd1UBdAbtx3bfb+prC2Bb9w7+PWsPDUjM=;
        b=tMxfLIdY/c7dgdVWvxkNqdmywgMPpvUWRQKjJBSm+c1klUAAehI8riVfPblhO0Bf9y
         OXcLlDQxRFxPX5czvivthq3OpcLucNFgtRut9oK4I2bZzQFwJI4i6Mn26daANfG79Gi+
         mJY0XE4R3DN50R+y30kg8SZiLNzs+QEVUcs/9vxQDBwL0gOXJRGiDQtcSvrkkUDcVWIV
         YQ32jbJqezEb3OtPS+WqpkLqmR3lMSoXsB/quFP09D8hoNv08coRtU5OGG1dPSiPMzii
         U78ORkAqjp0jSwyIBhRMsR7mZ8QQvy9+nXLHQYUEoFHxHGs32bHTaiilTW0jWlPybeDs
         i5IQ==
X-Forwarded-Encrypted: i=1; AL+hErHzTyuH/4+oei/T2/F/b+satmMLr2xKQ6cKGDtZaUczWBXQuQ9aLN2uhqR6TO9V/jiApgdSDuutktRbrjc=@vger.kernel.org
X-Gm-Message-State: AB4q+uF+QnGwBM8/SBWiTqDdhlI+iRSwJLsEiiD0ircNrGkP8ojBw9DY
	B5oy6lHDFcXeRJFMm8HnJPY3iwJKiETcpJeybVtZfp5m2J3n0u6GsMK96BSVb2icx/c=
X-Gm-Gg: AZFdTZcDPdtifrEiwCX+pZYvtUdZuiK5c7m9b+8I73pUHKZ4ir2nzq/2U7+Un433WjK
	rylXRq1RHRZdxcCfQnANUlBeUL+wJHRI2Ph8WZN/j50TAPBTNHkMESufS5UrcwJ1bDYCrFNhVVf
	bqUHqI2KfoTMKDUtaaUWw+QcDHu1xK8jAARLCRpBiJ/Vfw1LyfUL7htiHOX9Auwu601YEtktGhB
	/jQUAp2J335wQVS6QHS0uo0yn36tDX0kyVI9Kq5OUIO12XSdsLe1+Gp1hQpMjsdIcDCjp4P5mvU
	JNDEv1MW3+9sR/Nhz/WOp+0MSK+zp2UujqbACh4Z4XntVgdP9/UGJQNfMEwPHyg6eR8vlReK87M
	dXICR/kE7DnS3rn4meRjINdtIUUH6rysPQHu/gR1i5SItPFquL952Vw+g+RQMTJLgpfb9Ld+Me6
	8zYgGYcDM1/+CKd8LjeePF3Q8lRoxYEeHwIvchIjaD3G+K3i2TVrepl+Uswd2lrejkmGBgQl0T/
	GWh9qOaKf4w3Lr2vVxdrSCnAqAVSSmtiW9TYgYv4gNLf4yZn0S7gAzxU3uXpbCX4V9/LWcwNJIx
	KbfnQL/d0E25cH8mCdWYfuUup+4v7Gh+1ssL5krgh7475L2Qup38i+/pTL1EqNVJ7i3jhzUFcsh
	54s9Z9JI0dB3iLdD6243BaiNh8JsBCL3UM/nvOAjqtv3xeVU05Vzq9ZnhAGog6IlhI6taQlM=
X-Received: by 2002:a05:6000:228a:b0:4eb:79c2:7d8c with SMTP id ffacd0b85a97d-4eef68e2481mr9855365f8f.22.1797839562858;
        Sun, 20 Dec 2026 23:52:42 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:42 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 24/64] ceph: don't export caps when the client is fenced
Date: Mon, 21 Dec 2026 08:51:29 +0100
Message-ID: <20261221075220.308494-25-max.kellermann@ionos.com>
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

handle_cap_export() takes both session mutexes only after looking up
the export target session.  If the client gets fenced in between,
ceph_mdsc_close_sessions() may remove the caps of the target session
first; the placeholder cap is then added anyway and keeps pointing to
the session after it is freed.  If the client is already fenced,
opening the target session fails, which triggers a warning and
removes the source cap.

Give up in both cases, and after a forced unmount (which replaces
CEPH_MOUNT_FENCE_IO with CEPH_MOUNT_SHUTDOWN): the teardown removes
the caps.

Fixes: a68e564adcaa ("ceph: blocklist the kclient when receiving corrupted snap trace")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
v5:
- move the helper to super.h for the reconnect checks
---
 fs/ceph/caps.c  |  8 ++++++++
 fs/ceph/super.h | 11 +++++++++++
 2 files changed, 19 insertions(+)

diff --git a/fs/ceph/caps.c b/fs/ceph/caps.c
index 2302cef28c70..7519fdf7e2a7 100644
--- a/fs/ceph/caps.c
+++ b/fs/ceph/caps.c
@@ -4592,7 +4592,15 @@ static void handle_cap_export(struct inode *inode, struct ceph_mds_caps *ex,
 			mutex_lock_nested(&session->s_mutex,
 					  SINGLE_DEPTH_NESTING);
 		}
+		if (ceph_sessions_torn_down(mdsc->fsc)) {
+			mutex_unlock(&session->s_mutex);
+			mutex_unlock(&tsession->s_mutex);
+			ceph_put_mds_session(tsession);
+			return;
+		}
 		new_cap = ceph_get_cap(mdsc, NULL);
+	} else if (ceph_sessions_torn_down(mdsc->fsc)) {
+		return;
 	} else {
 		WARN_ON(1);
 		tsession = NULL;
diff --git a/fs/ceph/super.h b/fs/ceph/super.h
index 01ef9f778040..3fa785e567a4 100644
--- a/fs/ceph/super.h
+++ b/fs/ceph/super.h
@@ -1287,6 +1287,17 @@ static inline bool ceph_inode_is_shutdown(const struct inode *inode)
 	return (flags & CEPH_I_SHUTDOWN) || state >= CEPH_MOUNT_SHUTDOWN;
 }
 
+/*
+ * The client is fenced or force unmounted: the teardown of the sessions
+ * removes all caps.
+ */
+static inline bool ceph_sessions_torn_down(struct ceph_fs_client *fsc)
+{
+	int state = READ_ONCE(fsc->mount_state);
+
+	return state == CEPH_MOUNT_FENCE_IO || state == CEPH_MOUNT_SHUTDOWN;
+}
+
 /* xattr.c */
 int __ceph_setxattr(struct inode *, const char *, const void *, size_t, int);
 int ceph_do_getvxattr(struct inode *inode, const char *name, void *value, size_t size);
-- 
2.53.0

