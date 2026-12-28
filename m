Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798437235;
	b=VilZcZ1l3/5mMH6pSR8HReWnsouS9NDPbeiS/uwFy6g5k2jbJerT5XCFXUj4f78PPfRC
	 9B5YUC9d0jKvWPinDCKmZd1wrdBGViReRPtqGGcHDqH3TNlVAZZufBwJS+af3MK9cpLt0
	 HG2Sa+s47v1hDqzZ59lAYrqP5MCNg8O5uc0EpQjlqViJowQTSUaiBIbH2REpfOSNLP2WI
	 6bp16FGkaPOCTYG+r8NrA3qpwPrj0/mtFz6wRhUR/upUInEszkiBcZ1ufjJ+KexxU68QN
	 JrJ+qCFYqw0eWGHP31sIw+Uv2OqSpAlP+WLdD6sHva/6DkfveDC63AaiaMSlpJ/gY6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798437235;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LD0ZWGob7QKK5+18gLw27etLKWgjfrnu/EXKXDqb3uA=;
	b=IGFvIcKuF5kq4Mc3kcQm4XZ5VU24eJJKoVt0EZtgJ/8e48aANhfIGQ5t1wcXxyeMWMsh
	 rO6Q2eMaTFBnwtejn6rGYeWDnxlAAgMEWdKrFtgaxU+8HDLjlDAUCv86kANDZKJ5HekmH
	 L/3CsoirAlydo+YHKB2jw+G7nT/6os0S/WEm/YFUJWlp5AfclpJbpx4sv4HuD2ivFHjqZ
	 tHJYep1pY8ikRDLPzFmgIdEho8aDC8wQ5PHpCtHO/uCv3Snp6VAdSWmXF7obXsDr9B8fX
	 mD3igqVVZUuGuaz4T/m4shA+oMoaPR5KkoLytzvZi5zQtGwV86owlXwA9H1fG6O2wBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U31IYMDn;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D55A9606A68D
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 05:53:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D55A9606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U31IYMDn
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38a456f1491so1508774eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 21:53:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798437234; x=1799042034; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LD0ZWGob7QKK5+18gLw27etLKWgjfrnu/EXKXDqb3uA=;
        b=U31IYMDnLtd17IptHk2xy2v147o7SjBIwKJX2+OspXfLuvA5iHWIvRziyjZg3lLgyc
         ITaS9euLEY1syyItyxpyrXdQnab7BGFGXHns+NPBkQ5N8TSxgZ7/1JHhHr8KkwcpQZZS
         nqmB0qPCATY0Mo10yprK6j8K/Iva3bLlr2eJ149eTZK6bIph15BeWP0l1nU5pDhr7Ek7
         Gsa3NJtLy5bNp7dsVZcmDR8FUd5IU2HlSbj7t8aWunfnlQwNBSBAQV2J3NMMe31a05K0
         rQl7tU3jOBgV76XnxgnNGNzBdvtGuXeCduuSKNZt7KtTakXyOwVdN4J2YipirnCYb0Kk
         s46A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798437234; x=1799042034;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LD0ZWGob7QKK5+18gLw27etLKWgjfrnu/EXKXDqb3uA=;
        b=WoRirEZtEsD58eDtqJNjWw9E/7pxzTHFHw/OEsLYwZZ2NfO2N9sDSRXztZ80n6H7nH
         IWq6ekLWzP+bSfxE91u4jpwAu6HVdjvIpFYMnEQG03MKxkChfaxcTLLPPL+y0SFD+SKF
         vHjzg5N5Ma0TQSp1Qgcl3zDlXzf1yiQ1JqDtGHQ+qT24Jw8D1VYfyyVLAeAu+f8Hqt0J
         b9ep+f1vsv5ST++4bwEt3jAtu0MQAUixDqtsTtTuHuCHVSkHgk3k9FMBYMpimApS5n+9
         vYYmWAMrIQwmmErfYOELqiDj079T+RTqAvERXpnEuQJ1dP3M88b+IzkgMM8tlaXdb1qg
         RUSg==
X-Forwarded-Encrypted: i=1; AL+hErGK8TTWoUzOJPoz2wL/Y77QrpbDHnju4wog+mvc10Y60Yn2rkgI4TZY9DSuDIg9vJHSAYXoBb1sIa/hRgI=@vger.kernel.org
X-Gm-Message-State: AB4q+uG/syabuB+5n5UaDGByV/kSmZo4GVJ0V+a6jGll+LAoFS+6TMQF
	HD2C380CBqKGPhtSAN7DZUGn0ceNgSW7PykcYgEMI1mas9jtBVX1Qfpp
X-Gm-Gg: AZFdTZfkDuuB9IlX+iD1Fave/vQd/ZxD41h8C7Ch6JDSPhTon8LJo2p7r/VTAWAGzhb
	+K79jOSzRd3rwDtv/h44V3xvDKzbhaXDVEJtAuVleLBBoJ2xHy4iHrASnTpn3qauUwEWQLs7tIt
	IJUjI2cpeKVk05uLuUYXLm52aigYli9G4K10/UiR5ohNri7DzKWTFeAnkuY8RlGBHebRJPkUx6R
	2yU5FtLg5LpyUQDgnNYZPrGR9gIK3Pg14LSYWvioONtHoPlnqzXRXq7475t5b2CMr8/EUO1bQwO
	012/dB1lN0KqwZfE0gGAPojEKCmM5EsTadoMZqJGsvh9l7cTFjupVmfJId3E8ChaVwWOZw/weob
	UD528wukPd0NVMxjbDivTLHuSytF4yfpkhDAwEraERgaK6K73d51upMk2MWz8FoYpUfvFZtM5Qz
	zyrmvg1dJYKZcprm07nAsN9ZFVpO/rvRRggGZvNkJxFM6SBC8f+NtSvRMjMkIr5e9HmwmKylr7p
	ctZo+hXQwBbgu24bcGVYlFXyTGvMxKynMh5gLq7ue9Ebliy+1q+rJMEOjt43r/IP7NUJ6qd8QWz
	E2NMCEkmRwbpsv5JCjNza7eOGj9wytVjybYAYocqyMUqI/1mBZTq3y8HfZVjxEg9ugQuXDgTEmw
	jxT3zZyTyOrpR
X-Received: by 2002:a05:693c:a8cd:10b0:38d:3b1c:2c61 with SMTP id 5a478bee46e88-38d3b1c36b9mr7887749eec.32.1798437233791;
        Sun, 27 Dec 2026 21:53:53 -0800 (PST)
Received: from anon-laptop ([2401:4900:8903:521b:2e71:6672:3c24:e06a])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm41476312eec.11.2026.12.27.21.53.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 21:53:53 -0800 (PST)
From: Wahid Khan <wahidzk0091@gmail.com>
To: linkinjeon@kernel.org
Cc: hyc.lee@gmail.com,
	liubaolin12138@163.com,
	ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Wahid Khan <wahidzk0091@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2] ntfs: use ntfs_index_iget() for index allocations in fsync
Date: Mon, 28 Dec 2026 11:23:44 +0530
Message-ID: <20261228055344.2084116-2-wahidzk0091@gmail.com>
X-Mailer: git-send-email 2.56.1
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

ntfs_file_fsync() walks every non-resident attribute of the base inode
and gets each one with ntfs_attr_iget(). A named stream of a directory
uses the same file operations, so fsync() on it walks the directory's
attributes, including $INDEX_ALLOCATION, which must not be passed to
ntfs_attr_iget():

  WARNING: fs/ntfs/inode.c:258 at ntfs_attr_iget+0x1260/0x31d0
  Call Trace:
   ntfs_file_fsync+0x576/0x1290
   vfs_fsync_range+0x1ab/0x2e0
   do_fsync+0x42/0xa0
   __x64_sys_fsync+0x32/0x50

  ntfs: (device loop0): ntfs_read_locked_attr_inode(): Failed with error
  code -5 while reading attribute inode (mft_no 0x42, type 0x0, name_len
  4).  Marking corrupt inode and base inode 0x42 as bad.  Run chkdsk.

The volume is healthy, but it gets flagged with errors. With
streams_interface=windows and errors=remount-ro, an unprivileged user
with write access to a directory can turn the mount read-only:

  open("dir:s", O_CREAT | O_RDWR), write(), fsync()

Use ntfs_index_iget() for index allocation attributes.

Fixes: ae6985a0d20d ("ntfs: flush sibling attribute mappings during stream fsync")
Cc: stable@vger.kernel.org
Signed-off-by: Wahid Khan <wahidzk0091@gmail.com>
---
v2: correct the Fixes tag (Sashiko, Hyunchul Lee).

 fs/ntfs/file.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
index 0e168ed348b..ab3cf142a00 100644
--- a/fs/ntfs/file.c
+++ b/fs/ntfs/file.c
@@ -379,8 +379,14 @@ int ntfs_file_fsync(struct file *filp, loff_t start, loff_t end,
 				err = -ENOMEM;
 				break;
 			}
-			attr_vi = ntfs_attr_iget(vi, ctx->attr->type,
-						 name, ctx->attr->name_length);
+			/* A stream of a directory walks its index allocation here. */
+			if (ctx->attr->type == AT_INDEX_ALLOCATION)
+				attr_vi = ntfs_index_iget(vi, name,
+							  ctx->attr->name_length);
+			else
+				attr_vi = ntfs_attr_iget(vi, ctx->attr->type,
+							 name,
+							 ctx->attr->name_length);
 			if (IS_ERR(attr_vi)) {
 				kfree(attr);
 				continue;
-- 
2.53.0

