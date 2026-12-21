Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797816508;
	b=dlsvxLkJzYIns2IDXd2v6VvXkg8V0rIfD7iV3xFz7Zq0aB143P3NZLqWFTp0WOqwNV4M
	 jBAj67kcqMZSMT53j+F328YGqVj3KJJsqXXBSYBsuCHcjxTOtRbd+lJmZVLYart+Of9q7
	 Kj14gNQzPUp/y911abCnTj2by5b7PQSGYjdcGVHsFcpB1ZMQzAQihvbaJEYh2kDUFFsHp
	 VP6ZlFWiHPdKqbKZJ4McKHJ1060SAUjSZr+zF5bhzTmE1RRnOPpETC3djmx65U6qS22kf
	 +wAFIWueGuq07Td2DYwYHggM4jC3iMOuYHr3hvujx8+FJVq5dz+xRR4/X6kj6IjXSIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797816508;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=76DQArhU2cnpCo7WlP8GGcl9aKn/3aVRR4g+qzzmPsc=;
	b=XqWZtwt1Z6W219hs+n8AJEAgW4XdW7IdpEMzohl17zaAIYq4nAsY1VyBs4yWnc135L5k
	 GG0iO+Os4g2T7Gdwsg6Yc8cvUKyURiIwMdeQkY2b+lZrAdkpM9YNnJEZlGqM3jSghZ6C2
	 O4reT8RXNjwuN9LGHpc/JkAw1qZwMCKbHMSY9iVBCU3xMza2Mvu4+SGr+1vKKEg8XhCnU
	 qlERvJjZOwOH9WqBTiA5oHhYB8B3YhxGYrDtY9lIL2SLN4TuMPYveAEXdAUv5yPnY0gCy
	 IZWPccOELB+Mk4isI0naDCjUKpXf7susffww5MREerT+297LJjFOwvyDunmI365ccAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tNCLCewJ;
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51820606A32F
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 01:28:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51820606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tNCLCewJ
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-954564905e3so30799485a.3
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 17:28:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797816506; x=1798421306; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=76DQArhU2cnpCo7WlP8GGcl9aKn/3aVRR4g+qzzmPsc=;
        b=tNCLCewJpeuNEdmGNoCXwRKa9Bx4KdF1SkAe39Hug7iU4gpCcRqG9b7T337V3njJKV
         igSsKvscu0TwK5YnRtEon+N7tVBjtdvnB8XRKxdg0yJe3m3s4hxX5y4XGQ6DWfbOtj+8
         Ac8FB/N2yTA9BsUz3GCKId22fP7AFQ3mrSjPgAg7vvKx3mwmml+jwaBGwlmLgy89PVcx
         etafaxOB+gWHG7sOdCYf69qxyqbErPqo/w7DOlU1JmCXN9qQYMA3t9kqMUrX46BsbdoG
         EqIadvDKtTqbj6POBva7bon8b82FkVSLE4d0aWtzpANgYa4fXQbdNh9c5j/5/XD9A+xq
         CGbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797816506; x=1798421306;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=76DQArhU2cnpCo7WlP8GGcl9aKn/3aVRR4g+qzzmPsc=;
        b=u5ZYvOe/lZVBZX2h4iSXIQPcSRHJI6O0f2Q8faoCs9W7HkUE/TYnnMiGlxD16OZ9UQ
         53hlkU/Y99P1caoP8m5kSx8YSUQy1BWcG6Q+82lgcR90VTNEIGoOPeiwBnMkzH5d2lIw
         A4VWQcCDQDTgtNJB5S74bdySN/ipSfJpZ+XdzQMLaJ4+nbjLUjxudx1RVHU9DeQKQVxW
         XPYrdCxHFfh+06es/nKxYdwp0NNOMhSnCPpnO+blvoD/u9r056PvpQx4qCY3sLanmUUR
         u98O7zTvReTmTKV9tdPOCHvFKLDDrGdt++fA8fnHg0/XNJ2ZKtwZU590zzj2q5THd3sg
         ASZw==
X-Forwarded-Encrypted: i=1; AL+hErEQjl6yd9/3thy4xUMWYjQBzC8Kq7cbk0Kb9RGe3Zrw/XFkNWZLzPNUpfBu/ElcGzp7oSFL/chyu2EBi3o=@vger.kernel.org
X-Gm-Message-State: AB4q+uGlApaIc10YyWKij9OPkXyM+uvCR+dPCKW9XhZNItkmFU1Ojj8G
	tlsZJYt02tjDvlbLfhCpouhNDeuEdagAUDh/W6MD3crnNcgCHoNKsM4w
X-Gm-Gg: AZFdTZfzhG8QmyM0m4s0swX8Hjd3sP3FrZ2uvWE0I0U/mZdgAFU0nrpzWewk2XAkL/5
	YYdmv671Nnp4VVZbM7PinLiA6Xu/HBBbnQJT7Uw9mPHd7okPotKlpjUqozAKIkHeQUiaPnnAFOu
	r8Pn+MhmLCgjfITvQJ7L93goL0IzI0Z0+kGUHmIu81335quVx0cxyxVkIxxLziuUKCQ1BshCcgv
	qI0PlLee580tENFQfBU7BydGUiaQItZjJWMjJHa3TJDmRwYe0nPZfEq+h92VZP0SNunKqvwOt9w
	fT/sBUGoJJ4NyHzm5afTsdObyJYi0xlrxRLxm6Y0FSlHoNtNxu6b0IIJ0twzvaydkFTDmEDikEU
	qaD0tZiOTERfWjHmz/vuTv0KdOYjbAQSLcsJAguXiwZB9z0kmPXiKK/3YYgcO0qhK3j1FDTanqB
	+3q5Xj9D4RqA9jVgXIWQLuKOxmScuL98Q7Jh9d0hTwaLXcU8LU+qXkQ8brppkzOv80ahoPslrPC
	+lmw9OHlLxPVejYFkw7KCvuMXkL75K0EmmA87Qb5rXOVSBYkx5ltYXeXwIto15o5b4KrTPGWvzC
	whTs6Mfjuu1jtenu46T3j+nzqlqYvMT8KutcEklKCQfz0b+IstF5W50DLXO5Jv+vPhj8O9OajVh
	uYDRGN3bWwq/kXUKdMk6qPHy96rZUk+hp1MkbjFUu9cNejUg8xbx+FcHdsGUnJMvhLXBwHI1WSm
	fjNHoFqMcZnz8ExyBZzQ==
X-Received: by 2002:a05:620a:1310:b0:94c:9738:ee21 with SMTP id af79cd13be357-951ded560a0mr987901285a.72.1797816506257;
        Sun, 20 Dec 2026 17:28:26 -0800 (PST)
Received: from localhost.localdomain (c-107-3-155-154.hsd1.ca.comcast.net. [107.3.155.154])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-9529c19192dsm335390485a.33.2026.12.20.17.28.24
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 20 Dec 2026 17:28:25 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>
Cc: Baolin Liu <liubaolin12138@163.com>,
	ntfs@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yifan Feng <evanfengff@gmail.com>
Subject: [PATCH] ntfs: check the new name of a hard link against windows_names
Date: Sun, 20 Dec 2026 17:28:20 -0800
Message-Id: <20261221012820.74133-1-evanfengff@gmail.com>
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
Signed-off-by: Yifan Feng <evanfengff@gmail.com>
---
On ntfs-next (edf49e2d1190). Tested in QEMU (arm64) on a volume made by
mkntfs, mounted with windows_names: ln (link(2)) of a file, and
linkat(2) of an O_TMPFILE file through /proc/self/fd, to eight names
that the option refuses (PRN, con.txt, COM1, a:b, x|y, q?, "end." and a
name with a trailing space), in the root directory and in a
subdirectory, and to six names it allows.
Without the option the same links work as before. Also on a kernel
with KASAN and lockdep: no report.
Not changed here: with windows_names, ntfs_unlink() and ntfs_rmdir()
refuse to remove an existing file or directory that has such a name
(made on a mount without the option, or by another driver).
Found and written with the help of an AI coding assistant.

 fs/ntfs/namei.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/fs/ntfs/namei.c b/fs/ntfs/namei.c
index ca2d3baefcfd..db283f6917cf 100644
--- a/fs/ntfs/namei.c
+++ b/fs/ntfs/namei.c
@@ -1797,6 +1797,12 @@ static int ntfs_link(struct dentry *old_dentry, struct inode *dir,
 		return -ENOMEM;
 	}
 
+	err = ntfs_check_bad_windows_name(vol, uname, uname_len);
+	if (err) {
+		kmem_cache_free(ntfs_name_cache, uname);
+		return err;
+	}
+
 	ntfs_set_volume_flags(vol, VOLUME_IS_DIRTY);
 
 	ihold(vi);

base-commit: edf49e2d1190c50c0a1315cc1fc8171fee415648
-- 
2.39.3 (Apple Git-146)

