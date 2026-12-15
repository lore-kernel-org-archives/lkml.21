Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797304630;
	b=ZJtW2hMNfhG3BXwzn0xj+aPSjGIDNuzZKs7/GUx3uu/Q0xTbdt8qUJkH6yHAGGuKcF/W
	 88tdiBHKCwxfk9g8zvZbzYQMKct+gN1k786PlWnDWoLvHZTlA9FKHIVEekskJYeNMX6TW
	 ie1+WwbICGI1d1gEBxamVOI83pGrJrcFZVi8y5/Ckv6r5DY+FRIkepkja51IVB4c46OSJ
	 0MyCGqyoxoiAymUkgctokiACBBd1ljkcqIGjAhfHjdU5WiMk8LCTbs0LYtuWzOPUYAzVS
	 +ggydj0eEGjk6hTvtlhMyWbYiSnY0a1/J3LG2PuJQi7cnEll3TwS+5/NlFlL3AjeLrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797304630;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qpQxZDUTKUKpIIhgttLQ/YfsmvjTkOFXNNoQu3n0+/I=;
	b=no3m7MBnMshJw9JalYejfKZkOdSxmmflPS6FQqobME9D7K22E+JLH3+AN5TfYIGRd3Py
	 zkx46Yl4T8a+eySc5fWkWTb5nXiFhj8/ivNLCuXipGXgKa+LeYWWpzpvy+LugOVhEriT9
	 yTCVZIE8FoR5H4jyzOBPhXcK8IKvrjG8NPaRLPW6z6be4RA1orGOowQ62gxSgBQStVLdB
	 6a2VuCx4vE1RXebuU2LGcUhwSq6T3PavGtI0oJ/KEWA+AegHi0Ljg1BinsN4VoIWomB5h
	 jxjzuHc/8a81kGyfMa/lb0A4vJycn5qD4wn8/GwoyqEdzgLe/ltutQcE9aY8nY93XsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=irl8P7sq;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FC7C606A326
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 03:17:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FC7C606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=irl8P7sq
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38699cf08dfso369136eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 19:17:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797304629; x=1797909429; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qpQxZDUTKUKpIIhgttLQ/YfsmvjTkOFXNNoQu3n0+/I=;
        b=irl8P7squVlbE/Kj8J4ElLVYMCk8bPy3XPxlzzTrA3An9+jOqTmWzlLVOEdjOimSy1
         czMaPdv6naJUqqbSWpGxEZ6IzT5TNPhKVgwnIZPVChn1sFmouhQhw7Vapnz1xSpMiOQH
         3JzFxpjdTj9fyU8l1+U5NoMr4k/TWmq9P5qefW1qSAasO9JDLWjwiLvQZQmPqt2ztVsj
         hhMiqO4O+Xea+N/GH0vsMa0eq2Ax1+MvnRnlMWMO1eKYGrSTqV+CZlXmzV4GcSVh0bfq
         ClamzIK1aD61q9SWs/BfaKdEnbS3zNp6GLf2EfqTRqFh3COWqWgRmXGKHJr6GYH9UehP
         ysoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797304629; x=1797909429;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qpQxZDUTKUKpIIhgttLQ/YfsmvjTkOFXNNoQu3n0+/I=;
        b=COnShB7PvpGmynbxK8oXlYgbG60FA2dNL+Eju+OMCPjZz80DK9E1jbFbsQtZA6e706
         QIGL48OifZNMT536WDWaynyVUkQPvDi6IE7lWL9OYzIrDfbCS6pq5bTUkE3iqv97LuLk
         XCa5kA548cWLJtfyOYHTAw9U5Gp59/X8vLVYJQm1vCrWWg4nlU3vGkgNFZFgGEJOr/I+
         G76HTulxz+SL0fkCQC+puhCz40LehXPU94U1+9mtDO5xPw9rcDbbl0+W/SUGIpfnDulU
         oNgQsx1KWkdpmzTviQxg3PAR+vg5jHJOKIiFT7vlUnUSV4OwfNZ7pBbKrFSOdyAtTAxM
         sqjA==
X-Forwarded-Encrypted: i=1; AL+hErHrqbjaoppdlkPwG2pVb3NTjjNmbArfQY5ncewh+AogkMMuflayu+MJUcH7uptSGE+xvKc4vfyhX8wOmCY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGO5AhM4QNgOF1ZPjXOSWOLIF36KPWQi6EQhw+pZVpl3Yq8RXxt
	DCnm5VQnRv4AFlj+wwtuufzkuPssaZGXhS9yadoIZvyYV5r7zb7GFlsb
X-Gm-Gg: AZFdTZc8/1an1IINGb7xE0woNqw/iLsWfkeZ5q8iG6sR1gz3m75wuZTNgv76NvZtuuX
	6LopokME2YxzxxODDzxeTCy2XYm/LTqI+g3fW1+JXmXC68MmcuiFw9/cdwJVS5L//oIKfjR4vdr
	g6jxoNxH5yeadcrPwT11FnW7W4HG2Tu+VTExATptSfAMdQFEXtGLc9k/94C4tJzB0F9LNzMmUjL
	iImtBnZKL8VhTCjy23DUsLTHf9vCJ6rpcoJzE4s76SwpOp8pIOVck/Ev2Epo3mxLwoEn9HcgbbC
	hcTueHknwk1K1wwvtInl+O+nSjX3S8tgD7QXK0EjBTunZ6TrXKhU+FV1R7Z7ifIh6LZ+Eer8OHL
	da7SgnjVj46/flkXgkYtugwsPuXHqxWzWgNUkoSPk3kcC7kNT/hq3l9GLLHAaDmShamMtZOG2zI
	Yyor9cKYltIM+vN+IF0Qh19Mek8+goK6r+0XsSd/ZhEaeeuYmCIdLbaub2kJ6GSQKz9NxCUZbf4
	9HsNVPs1agWBuqkQfYEMAV7S6AcilAmT78v4ECuvEygSsWSqNA0Qs1Kq3/ftQ15fc/+Qb7fBwuL
	mSLclSo73y3hxLLlmPfQE+JfG1xNWehOe5qAhua+3dghrOmemtsOnoWzD0zQqO+h2yhvLC01koT
	P/3Yvcm9cASAyNh93+0Jtf59ekEEe9QbKBlbeQqdb1iHFpgSerIdkIeTExwuN70IzoNXIeIhn
X-Received: by 2002:a05:7300:f694:b0:386:bc40:1508 with SMTP id 5a478bee46e88-389fc9394b1mr9981410eec.14.1797304629355;
        Mon, 14 Dec 2026 19:17:09 -0800 (PST)
Received: from localhost.localdomain (c-107-3-155-154.hsd1.ca.comcast.net. [107.3.155.154])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a417b1343sm1412288eec.3.2026.12.14.19.17.08
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 14 Dec 2026 19:17:08 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Damien Le Moal <dlemoal@kernel.org>,
	Naohiro Aota <naohiro.aota@wdc.com>
Cc: Johannes Thumshirn <jth@kernel.org>,
	Bill O'Donnell <bodonnel@redhat.com>,
	Ian Kent <raven@themaw.net>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yifan Feng <evanfengff@gmail.com>
Subject: [PATCH] zonefs: keep the current mount options on remount
Date: Mon, 14 Dec 2026 19:17:05 -0800
Message-Id: <20261215031705.57066-1-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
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

zonefs_init_fs_context() sets the default options in every new context,
and zonefs_reconfigure() installs them as they are.  So a remount that
does not repeat errors= and explicit-open resets them:

  # mount -t zonefs -o errors=zone-ro /dev/nullb0 /mnt
  # findmnt -no OPTIONS /mnt
  rw,relatime,errors=zone-ro
  # mount -o remount,noatime /dev/nullb0 /mnt
  # findmnt -no OPTIONS /mnt
  rw,noatime,errors=remount-ro

A write error on one file then makes the whole file system read-only
instead of that file only.  explicit-open is not shown in the mount
options, so mount(8) cannot pass it again and every remount switches it
off.

Before the conversion to the mount API a remount changed only the
options that it named.

For a remount, start from the options in use.

Fixes: 567e629fd296 ("zonefs: convert zonefs to use the new mount api")
Signed-off-by: Yifan Feng <evanfengff@gmail.com>
---
On v7.4-rc5. Tested in QEMU (arm64) on a zoned null_blk device with mount(2), mount(8), fspick()/fsconfig() and sysrq u; for explicit-open the explicitly open zones were counted with blkzone before and after each remount.
Found and written with the help of an AI coding assistant.

 fs/zonefs/super.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/fs/zonefs/super.c b/fs/zonefs/super.c
index 0fe2d277dcda..ef48b8d65763 100644
--- a/fs/zonefs/super.c
+++ b/fs/zonefs/super.c
@@ -1395,7 +1395,10 @@ static int zonefs_init_fs_context(struct fs_context *fc)
 	ctx = kzalloc_obj(struct zonefs_context);
 	if (!ctx)
 		return -ENOMEM;
-	ctx->s_mount_opts = ZONEFS_MNTOPT_ERRORS_RO;
+	if (fc->purpose == FS_CONTEXT_FOR_RECONFIGURE)
+		ctx->s_mount_opts = ZONEFS_SB(fc->root->d_sb)->s_mount_opts;
+	else
+		ctx->s_mount_opts = ZONEFS_MNTOPT_ERRORS_RO;
 	fc->ops = &zonefs_context_ops;
 	fc->fs_private = ctx;
 

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.39.3 (Apple Git-146)

