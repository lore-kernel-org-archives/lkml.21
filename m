Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797890408;
	b=t4LzqrUEI+FaHzRqTqOB47W5bZayaUDEutE872VnbOPOvKg60jadDhnQcwDuvUW3ym7E
	 q7bG7QR3nNjEKxLvwwIhoWc2u5AdtjHntzLsS08DpqHrO7dVr0F7v6/3FjtKhJ0o30O1c
	 O/PM7nifacsvt0ijcChoTDppTxrSUgt+GEaVV1LWzCS2PZn9MxdjKkxPMpe9NMK2mC8Kr
	 bRwM3RGub5W3htyPPtN5AK2Yy/jO1mUluZPp3LiM2zt4Nqh18KN7g/hjEul2m1M4YgnZc
	 XeCOHXyILQx+PX8V9y6ZEWQwbh/l8oYBjDU07gZTwlyZCHEDKU/0AK1utqC4O3JL4NQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797890408;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=p0fUooxhMvLkxwtcRKqUqvttR44e5AMUaWjyKP3q0JQ=;
	b=JAkBZAft9v4bJqjwvA7Cs3MaLovokhCom0qxJe+elC9dcwSY7L6EhWO66hm0kDJYjtMc
	 v2GbwAv67gdeyTzjpZ9VGEPx/7njtbNfSks4H8WfOYc3Rz4Hc4rnDY+zpmNv/MbA6PklF
	 J+32Swr+oWAyLjprU+CvK6FH7gV4FrgTXmiSvtuplJpSaAaKZEhVSTkmSr7UsZ9O8a4zK
	 8JHOwJ7XUcX2VpwxprFlKTP0NUTvivlpo1AIzdhfYS+47kXPDNMLDWUdlye8GcjH0JwcT
	 6VoozuRzFWVd/4GVl+3Hkj5wsw9dIb4U5BA1Ru/Rgjb6pDI49QrcHqdScm4gxvrr1HA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wuJhLEOW;
	arc=none smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A5AD606A33B
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 22:00:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A5AD606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wuJhLEOW
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-8633b750a12so112039a34.2
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 14:00:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797890407; x=1798495207; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=p0fUooxhMvLkxwtcRKqUqvttR44e5AMUaWjyKP3q0JQ=;
        b=wuJhLEOWbjLqBqrzCJzUcxaCa24ikYLynHtOWGj+YFTizSAGgD2oQ5xNFuZrOkx9tq
         5qlvuHLeN9SCxBby4w75WMcETX9+wFF+p1JS98Y3RWekrwenezGGdkHtBv67rHpa25js
         d7CQ2TSGmdqIz5m08AM7Mh93xSvclBpjfpAycMBjDEro+MOtsn7bguSchL1ygyNe/dhu
         OYR/KecUj2xadQet631/eGccrg0pAco65i/ml6DBlLgUZOKmCqvJBGCxU3v/gr4ngU/m
         oz3lPc/n5RnqTVA+/nns6Rt/4r2WicoBmsETlzDrwZwvIbMsHDAM6Y/UpedHyZdLNXGq
         MrrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797890407; x=1798495207;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p0fUooxhMvLkxwtcRKqUqvttR44e5AMUaWjyKP3q0JQ=;
        b=adlQ4O9NV0WSc6nmZW1k/9+AXoVkv310hYKb7E93BtZOCqa8dXiquyh2N23t4wZOKf
         O6bakI9usYayIsMpAviEcZ9lUi9wVlK+IEvXdS3B4BNhWbwG4aTYZLjbHK+yBccNBTiA
         zpQv3/HyFMjVZ4iJ8sP35ZMMSJ+7QDAzMvvK5R9G46Qx98sSNuP3HAOnrsdLT5CvbO8G
         XyVzszqhXKlVT8wVh0kZMqAyKdjQpl67fTl7IPwOY8ZsMbtiAjpnQbhX6WyWdLmTqp9s
         Gg0LqZEip3BzmMES/fu+CKLbAN9M0KBX3Bcxrqem/r9dm09lSN/fX3BjJbJoVSZDQ2N+
         pQ0g==
X-Forwarded-Encrypted: i=1; AL+hErFJiYGYnkBgRLqIxqcaQnYD6baCyqopyV2pPh0NpiY7zy7+1gSVZFKSjeQQOQiMBwbKAocRtlcLqDRfCeY=@vger.kernel.org
X-Gm-Message-State: AB4q+uH8qtQkVbeeEfYkzT8j3cdsOU00GYoJLKurrfhpvweHrF8FMQN5
	wyoooEoaiPbvS/vJHKBQsqAIS6mxAvWtQgOBmQ9AHwGWQ3sP1lY3CxK5
X-Gm-Gg: AZFdTZe4wQa8GyqDMvHJhAoo0gB9UJ4OFghhNfP5VkuF8MlQjkE+nEZWHnBos8DAMa4
	hcpy1LHB8IcFXDcTc9m2JD7JLQBh/G2pldTeTovRtTLVn0zduBIaKOpl15pyEEkFKIOrBWBdTtk
	XeNw6vBbUFy7IKNBoXlO04y6pC1Bw5bVYEBIGkj0gDZdGf36f685jCfY3wPfq34cgGHeaZ6qemT
	YKBOgf7lhww4GH/q4gWrdhIpCFyBmGzjINfsesVv7LrZcsVAthiwqNzrqRQuYgNR6VXcKzUCcge
	rMOXAwpoN1DjpyMixUNlTeQDOJmftUZ1AqcVsTwmlMG3EKTmwIVW7+CS2dHeJ4VC0tKydioPCsa
	pxxF1St0HbF5vH2vKooei+Z4ssURz7Ce+9IWynCJdQCls72bXVDtCYsE7tM8l5YruRSRP1BLplR
	zWY9eD/YEjuuqvhNXbE9YQBqYah8wXpzFMcfDhBWduYlJqCXfEFUUv7aOu8R/3y2CgvrjFlkyf7
	scmj0PvaNJ1DU+K+F6S3iECsWbg7eeH/UiYes0glveU1CPHcwIp+J6NZqL8iuyQp6xtUg04faJh
	18Cv/DMHKdWPtn0HHBvVUXP0zik4+A2QkVcLbhsXfWiFeMkTkg==
X-Received: by 2002:a05:6820:c7cc:b0:725:897d:d89b with SMTP id 006d021491bc7-73ac720cf5emr36374eaf.67.1797890406918;
        Mon, 21 Dec 2026 14:00:06 -0800 (PST)
Received: from FKXX2DL94F.bytedance.net ([72.29.204.230])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-512098a3e0esm8584609fac.3.2026.12.21.14.00.04
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 14:00:05 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>
Cc: Baolin Liu <liubaolin12138@163.com>,
	ntfs@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yifan Feng <evanfengff@gmail.com>,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v2] ntfs: check the new name of a hard link against windows_names
Date: Mon, 21 Dec 2026 14:00:01 -0800
Message-Id: <20261221220001.46608-1-evanfengff@gmail.com>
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

With the mount option windows_names, creating or renaming a file with a
name that Windows cannot use fails with -EINVAL.  ntfs_link() does not
call ntfs_check_bad_windows_name(), so a hard link can still get such a
name.  ntfs_unlink() does call it, so the name cannot be removed again
on that mount:

  # mount -t ntfs -o windows_names /dev/vda /mnt
  # touch /mnt/PRN
  touch: cannot touch '/mnt/PRN': Invalid argument
  # touch /mnt/good
  # ln /mnt/good /mnt/PRN
  # ls /mnt
  PRN
  good
  # rm /mnt/PRN
  rm: cannot remove '/mnt/PRN': Invalid argument

Check the new name in ntfs_link() as well.

Fixes: af0db57d4293 ("ntfs: update inode operations")
Reviewed-by: Hyunchul Lee <hyc.lee@gmail.com>
Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Tested-by: Baolin Liu <liubaolin@kylinos.cn>
Signed-off-by: Yifan Feng <evanfengff@gmail.com>
---
v2: leave through the existing "out" label instead of freeing the name
in the new branch, as Namjae Jeon asked. No other change; the tags of
Hyunchul Lee and Baolin Liu are kept.
v1: https://lore.kernel.org/r/20261221012820.74133-1-evanfengff@gmail.com
On ntfs-next (edf49e2d1190). The tests of v1 were run again on v1 and on
v2 (QEMU, arm64): the same output line for line, and no report from a
v2 kernel with KASAN and lockdep.
Not changed here: with windows_names, ntfs_unlink() and ntfs_rmdir()
refuse to remove an existing file or directory that has such a name
(made on a mount without the option, or by another driver).
Found and written with the help of an AI coding assistant.

 fs/ntfs/namei.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/ntfs/namei.c b/fs/ntfs/namei.c
index ca2d3baefcfd..a9fe01fae082 100644
--- a/fs/ntfs/namei.c
+++ b/fs/ntfs/namei.c
@@ -1797,6 +1797,10 @@ static int ntfs_link(struct dentry *old_dentry, struct inode *dir,
 		return -ENOMEM;
 	}
 
+	err = ntfs_check_bad_windows_name(vol, uname, uname_len);
+	if (err)
+		goto out;
+
 	ntfs_set_volume_flags(vol, VOLUME_IS_DIRTY);
 
 	ihold(vi);

base-commit: edf49e2d1190c50c0a1315cc1fc8171fee415648
-- 
2.39.3 (Apple Git-146)

