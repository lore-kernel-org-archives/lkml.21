Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796623784;
	b=b2cwrtsvfSXPQaL6MeRT+6Ty0SMzqLFfnmxDYTiGY9eYA4y9oORjBQqaE1I6pF3kZ7Ha
	 qZQdfDc+CdtcIhLIgfQfUequD82xwoP4E3SNCLrzexNcJqneLdBG+wq73GkFdWFmbuVnE
	 rP0a9U72rh84j/xiJafR9DOrMDra9+Lgz4wzIuKtWN5bpa2TC+GbgdyCpfpR/gaz6iju0
	 GIHv79f8QMou3wp96lJk/u7ZgD+gPDKDokfDOlSYg4HhBKfweyeRzqqxNgtLN04SYsLj4
	 yxhi2saW/Lpk5N5WqAQ1Hpkg+2cXwBgLz/FFPrVlCxsN1kIZCzknpeVlusblFBY31pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796623784;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AlCYvMIEhTKiQAigYh1uAwdlNp6aYMmgsydhraA+u2w=;
	b=1wDsUtq4+hqBnoeQm1gNx9k/+Lu6MsB9N6g/HgYxGwvw07m0VO3BmxJgZojixToRwYve
	 ykC2Llzq5y1CZFtsRQDDaaucoEseD38CT6kOFGA0fAMu8hM8i87pyXkmWaTJ3m+8qhlbv
	 +b7x5/nKRNlMVUV1gZEq6XWP5R3nQE5t1KIb3gi2VpuuQeOOnGhKHDdBLpNfwPAyJxrQT
	 sL5vPjLjEtPedGVovLVl3wdbGhPhXGrIR2qWNJjD6//PmFAO5TpKMiZeVP2hWFpGll3nz
	 C8oAih/JcRFjcdJYJ4u0XPo69Sx6Ug/Oj/9Y2mwxHwzv+7QhfeNSmPcS1nSvru6BrwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TEaafXtq;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 589D3606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 06:09:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 589D3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TEaafXtq
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8dff56e9033so623066b3a.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 22:09:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796623783; x=1797228583; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AlCYvMIEhTKiQAigYh1uAwdlNp6aYMmgsydhraA+u2w=;
        b=TEaafXtqB2d0Mo2vkhRMBNCzDSniAxPv5zKal3kjr+ksWgIp+P8Kgxu9RmrndRGhQP
         GzVgtwtUPA45F7QB+rzydlhmFvzNj54TYMFlWUikUw5YgUb776wk3dSANkg2QFN6mpnY
         pmXM2v+7zVMOKB5QtT6Wl3pIVkEnrJ5jk8YPXDBjToKpL8hZ31TmHdMLX9yrvDa1lu3z
         A1N3jI7QjCe1yLHMvHbadOfc6yzMQMpHPhRPkRMfJsq9hj7QpvA72IxIJ2WK+bTe+KxQ
         5q7KQrKH3p9HE+Qy1CF3evVsaIAP5ARva/9eX/7ieL3TVOUI2SsCRW6wD7pNz/A+3opg
         Tv9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796623783; x=1797228583;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AlCYvMIEhTKiQAigYh1uAwdlNp6aYMmgsydhraA+u2w=;
        b=wQL0+qhQxhPA+YddqmCrfpXVHnshJJ9oJtzaMX8e5creiAgt9sKTgDLDONNoWuEueL
         4DTZ5PxJPpx/NY+tjXyc0PM0VBvmwdHwou96vmcIM8SS8jpQT4a5AX8vDu6itz8/Ss5Q
         n1LftENcLqp+QzX5wwAd9BZAnd6KQw0zS4lxWYYlP2mwgWReQmg2JsQ1IVrO5W08uZ92
         glbmoogldeWgR671Cr/F+jSIjkzKkdn5RqE2NTE/QuSB+APvHFMyg52KdkR8LfuhGvMF
         SbEl8HnEmRUm3MvHv20Kt8wHD8JWEML8brX71r6IUbypzpTwW+DiwY/i2T6HheHoSEBD
         Yysw==
X-Forwarded-Encrypted: i=1; AL+hErFf3/h4W8fPVj3PTgPu+vAnHAxVdr6skCn6ldYrNpW60JRA9ji0daB87JugqJ2Bz5DNjXdnTZl+MTV8oNU=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Dm2BYDzceFA+3a1MJWfLazTLXXlK/UTd1cWoIJ2+wokInv6SJ
	vq3hPCodxJ4sG048XefH5Fc9iTctExAg+QsHSOtnQhPtpiIWe2KbY6Y/euULKATQ
X-Gm-Gg: AZFdTZeAXVMpVGDfViPG9+Dq72OEABiGh4uMbZqsPj95AAifxgvHtY/Lz0ITs0ND1Bg
	nAkxQPacrrcVPRJ31yGTpXPZZnVxEk//hUDlkG5msHY/02mNPc895BKVjQye00hOfkT9KZe2xNf
	XkVYAdPKV+Vc09mm7GUpAzK2CrxeMh4z8HHFNhVitGCXa0Q6FJS3e4FXuBb/864fpnsGzWtkHct
	+gTLW6JrJ+CsYaV4njGIa3m1fgMuNNNRs8Fc3GXm5Df31flhPJvSG/eP2JB3j0SFPCcSeNv/pSw
	uqCUBVN3TMNGY5ZdkRjHpH4TUvgnzR3JbXxk8c4omLHebVJNtxKlitDGkAPmOup4kNJDyWp+x2k
	tJydRsZEfPLf+GyOgvkuBZQN4XkQObFLwZ5j23R1Py92vbUz92W3oCYimrdX+RPHdZhz7j1rb7M
	ma1zS74YPVI7v/3pxiOM7S4gRuTcPH7z9PlOU0cXUZKF3gR4CT6JSb5M5URociHi9UeLN7IVrvc
	DNZpDJzmYPqZ7CJRtEGaoaDR83cM1EWalZ1B3lw8xyFD73CqsalVlaPrY3YvR1UDBTZTeu1CqnY
	VqHRkw/WMLd3ciNNJEUVLnBg9RPQq1eLDBKD6FX7fqsfnLpO3fQ=
X-Received: by 2002:a05:6a00:448a:b0:88d:20ff:15c9 with SMTP id d2e1a72fcca58-8de2cd4495dmr8989263b3a.17.1796623783459;
        Sun, 06 Dec 2026 22:09:43 -0800 (PST)
Received: from localhost.localdomain ([210.3.201.132])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e1e8745081sm832923b3a.33.2026.12.06.22.09.40
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 22:09:43 -0800 (PST)
From: Ruoyu Wang <ruoyuw560@gmail.com>
To: "Michael S . Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>
Cc: Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Cornelia Huck <cohuck@redhat.com>,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH] virtio_config: initialize destination before reading config space
Date: Mon,  7 Dec 2026 14:09:38 +0800
Message-Id: <20261207060938.38533-1-ruoyuw560@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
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

struct virtio_config_ops::get() returns void and cannot report a failed
config space read. Several transports return early without writing the
caller's buffer in that case, such as virtio_ccw_get_config() when DMA
allocation or channel I/O fails, vhost_user_get_config() when
VHOST_USER_PROTOCOL_F_CONFIG is not negotiated or the request fails, and
rproc_virtio_get() and mlxbf_tmfifo_virtio_get() on out-of-bounds
accesses.

virtio_cread(), virtio_cread_le() and virtio_cread{8,16,32,64}() read
into an uninitialized local variable and hand its value to the caller
regardless. virtio_cread_bytes() leaves the caller's buffer untouched,
and callers such as virtnet_probe() and virtio_fs_read_tag() pass it an
uninitialized stack array. Drivers can then act on indeterminate stack
data depending on CONFIG_INIT_STACK_ALL_*, for example triggering the
bounds BUG_ON() in virtio_blk's cache_type_show() when writeback holds
a stack value larger than 1.

Zero-initialize the scalar read variables and clear the destination
buffer in virtio_cread_bytes() before invoking ->get(), matching the
deterministic zero fallback already provided by vduse_vdpa_get_config().
Successful reads still overwrite the buffer, while failed reads no
longer expose stale stack contents.

This issue was found by a static analysis checker and confirmed by
manual source review.

Fixes: 0b90d0622ad2 ("virtio_config: introduce size-based accessors.")
Signed-off-by: Ruoyu Wang <ruoyuw560@gmail.com>
---
 include/linux/virtio_config.h | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/include/linux/virtio_config.h b/include/linux/virtio_config.h
index 69f84ea85..5401c2755 100644
--- a/include/linux/virtio_config.h
+++ b/include/linux/virtio_config.h
@@ -465,7 +465,7 @@ static inline __virtio64 cpu_to_virtio64(struct virtio_device *vdev, u64 val)
 /* Config space accessors. */
 #define virtio_cread(vdev, structname, member, ptr)			\
 	do {								\
-		typeof(((structname*)0)->member) virtio_cread_v;	\
+		typeof(((structname *)0)->member) virtio_cread_v = 0;	\
 									\
 		might_sleep();						\
 		/* Sanity check: must match the member's type */	\
@@ -529,7 +529,7 @@ static inline __virtio64 cpu_to_virtio64(struct virtio_device *vdev, u64 val)
 /* LE (e.g. modern) Config space accessors. */
 #define virtio_cread_le(vdev, structname, member, ptr)			\
 	do {								\
-		typeof(((structname*)0)->member) virtio_cread_v;	\
+		typeof(((structname *)0)->member) virtio_cread_v = 0;	\
 									\
 		might_sleep();						\
 		/* Sanity check: must match the member's type */	\
@@ -596,12 +596,13 @@ static inline void virtio_cread_bytes(struct virtio_device *vdev,
 				      unsigned int offset,
 				      void *buf, size_t len)
 {
+	memset(buf, 0, len);
 	__virtio_cread_many(vdev, offset, buf, len, 1);
 }
 
 static inline u8 virtio_cread8(struct virtio_device *vdev, unsigned int offset)
 {
-	u8 ret;
+	u8 ret = 0;
 
 	might_sleep();
 	vdev->config->get(vdev, offset, &ret, sizeof(ret));
@@ -618,7 +619,7 @@ static inline void virtio_cwrite8(struct virtio_device *vdev,
 static inline u16 virtio_cread16(struct virtio_device *vdev,
 				 unsigned int offset)
 {
-	__virtio16 ret;
+	__virtio16 ret = 0;
 
 	might_sleep();
 	vdev->config->get(vdev, offset, &ret, sizeof(ret));
@@ -638,7 +639,7 @@ static inline void virtio_cwrite16(struct virtio_device *vdev,
 static inline u32 virtio_cread32(struct virtio_device *vdev,
 				 unsigned int offset)
 {
-	__virtio32 ret;
+	__virtio32 ret = 0;
 
 	might_sleep();
 	vdev->config->get(vdev, offset, &ret, sizeof(ret));
@@ -658,7 +659,7 @@ static inline void virtio_cwrite32(struct virtio_device *vdev,
 static inline u64 virtio_cread64(struct virtio_device *vdev,
 				 unsigned int offset)
 {
-	__virtio64 ret;
+	__virtio64 ret = 0;
 
 	__virtio_cread_many(vdev, offset, &ret, 1, sizeof(ret));
 	return virtio64_to_cpu(vdev, ret);

base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.43.0

