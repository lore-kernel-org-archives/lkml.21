Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796572385;
	b=QhaELyqm6aPJ3qARmBEbwbuRV9cpbH4OEtnjTF8n++oQ3sbZgPvMHXMWI4f9Dnai+xq8
	 wY8ydpc1ge4yWPGBNCSFBwomEMNjq4NKBI59aJAVLMA8NUnB0WG+3G0GRZ2j1UsLgxVzt
	 T3cR4iHvBuAg4392lrccQZYpK9ghA2+qFB3Kjp14RqbyB+KHDtACTIqUEyeQ0d8jnsJvT
	 4t601Q25YLKIydPsAX/8wy/j1nke/7PwWv4bVZUQF/6CYrv32iwIWbI7V8wc/51TxhRgy
	 ntIot9RulLzZC56dDNsicIsoD75tStum6YpJZd3z5H8xbpJs8tJF58D1dZl4wPxhfOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796572385;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qCNk7jGS6fXZhR+wJHi6PJiI81tLPz6mSH4iNJk9wHU=;
	b=va+XEaygyeQt0/hQGwxST4IwN/tXiJgMf6oONbEKVtVuq/c+HQ6hEPCQaEfs/UpI5nJ9
	 7+lnWXbfWdelC2NvXg26e+cGfmgdVTBbaCy4mhFPua3fZA1/uTQ+n96aSzS/Z60Yahq0J
	 fZX36MVERJ40X8gyNv2IsTVZa3iV8tfip6iDIzNRIjrlYahez5m+5Buy/3cN2+A8rJcmY
	 Ywlp0lbOs5mLYPnr5QR+V2SZJ+RDofn7vzEoSfCLnw8rkD2c0E0wYlZ+KYnSWm+35F6YF
	 /eq4ekuAQCrcthlzTvP8VrzWA5wK1gUJwGxnG3jiIyOn2HMfgNOmeBFaPFv5hUbw4GQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iH+x4G33;
	arc=none smtp.remote-ip=74.125.229.136
Received: from mail-dl2-f8.google.com (mail-dl2-f8.google.com [74.125.229.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3650606A339
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 15:53:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3650606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iH+x4G33
Received: by mail-dl2-f8.google.com with SMTP id a92af1059eb24-1379d236149so459898c88.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 07:53:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796572384; x=1797177184; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qCNk7jGS6fXZhR+wJHi6PJiI81tLPz6mSH4iNJk9wHU=;
        b=iH+x4G33OxF2msvjSWRDt+jRNKLQkPKBzkRfhoJzWrr8UpQHHVCUH4ztr5DoS/I8i7
         2vdas1S2pdEENohZPeprxnWb/W2zbABbS5Hiaya1jopJtewj85c0UeKQvyV6glGNZUqw
         +1kvYGkZZWC6ogEBVxo3+m/zA0X+cFFzkURlgqYrbd/UnHUgVq2ZwpbiCgmiMRCLzRKr
         g4XXTvFLB14he0oQEuYSKWU53yygnigjOkd+gebftVDb2txam4A9dTq4D/I3Sk7JqM2y
         SayWsfRpUhIdz6ONRGATZm7LwGXxMuUZkvrdmbEl4wqcjDno95/lVkcFTtPCt0y1UCtv
         ndLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796572384; x=1797177184;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qCNk7jGS6fXZhR+wJHi6PJiI81tLPz6mSH4iNJk9wHU=;
        b=bmpzE0mm7VyjAHSYmOk5N9wmUJ60xruxK9Ai9Y0sLLUfzOFJiDdISqMIUyKI79J2OP
         qHJgxvIYVR+uongNKnfF7M5c+iptl2a3tGc4M7XNmjiVWzD7a6iYWfj3RcdLsMlJirdM
         vKZ9FYXF+kZElhKz6kuslZ9vOBI0hk5Ack9T45tvh7nrailZnBgFpboHEX3BcTIDj8qA
         3MZVH/syz/OeUtHt/4pIU8Hys86Re83pGJYVk769Fgu15U+mDAnhHC86jX0CqyDzyUel
         +U6/mE4JJqpdkav+dthzRwxNPuoHeXCf3KOFQrkqcus/pmz7L0XbaYjruC+gWYQK3rUF
         e+Og==
X-Forwarded-Encrypted: i=1; AL+hErHSMG5KOFdI8c9VjrV9bNyNW4QxaAucb0Y73SSUomLOesgbqEAHB+3BE/ADMKGVH6YyBfQdOYFv5Vac2G8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/tUDRh3Kdb7hoV+ntw3m2VIodVVyc7cXmx6c+fxDEJg1SLx0Wa
	vDZlt4tONVM6aTYL4hf6n+4l2ZHDeEfYsqqFiOzki3GWsXIEgbTtWbJY
X-Gm-Gg: AZFdTZfLOrYzdA2bNwYtBVyIFtTS8zrjopzdVRhPSvHTbl+x0Gh2o1pGWZsTk7UbHmY
	mZiHimuWZnaBaUlekvDxqNYKXEdZSMyyCA9NN0XfZGlj+WJ6Y++k4G7dIP3cPk/QDC2BKZFUsDg
	5G7MGRXKNilugfZj6+niALV7gLfIrKwXSbypnyrCVkT1yleh03SXHvLjc2ZDndPJaUUHld7HGqz
	3gxoeO5OFBJli2XgP+TpQmY0Iizh498StkGG8OIANPwrVske/ckAtD+nd92xq6meJpfL9D5LJ9q
	aRo/4gOOEtxDenE/FZRWLURplU2gfx8y6SSlvWbA3/FQlofekDQ5Y5FxeX6FI0HqbpD4oVUcapm
	ENT3osh3jIK6SE8fPdYJ/YU0OdIMmCIQeW3v9PLF+82kkVIrRPEXcYg8xVzRML5m3tZyqP3ETNb
	fqQ3BlHisdoNNzpA9Qxb65EQaHK0OnncteXdQtOFbu15XAUyw9VQu9ZC2ovJ+izs7EgKLYecWrA
	tg/lFevkl39ThMmFHCTzdjp0TOchBTHGdVyr8GpvYb7lfxEKCOcFQ2Z1gUhfu9t5DYnM3C7/8NW
	XuEwdTLbeTNt193+u1yQgGcnB8NPCm1oha6gz5gxYG16GENLYiTWkI+QbFPtdBnZFPpBrq3k1h7
	G8eRYOgC7q56ewtQa0lb/MlMe8jY00jUJ+IXBwPFT0w==
X-Received: by 2002:a05:7022:150a:b0:14d:c7ae:85dd with SMTP id a92af1059eb24-1b5e6645a46mr3447600c88.7.1796572383831;
        Sun, 06 Dec 2026 07:53:03 -0800 (PST)
Received: from localhost.localdomain ([76.33.234.50])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d63d0e64sm26652715c88.2.2026.12.06.07.53.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 07:53:03 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: linkinjeon@kernel.org
Cc: senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	hyc.lee@gmail.com,
	lsahlber@redhat.com,
	icb@fastmail.org,
	linux-cifs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	dennylin0707@gmail.com
Subject: [PATCH v4 2/2] ksmbd: refuse to open an append-only file for writing without O_APPEND
Date: Sun,  6 Dec 2026 15:52:54 +0000
Message-ID: <20261206155254.47001-3-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261206155254.47001-1-dennylin0707@gmail.com>
References: <20261206155254.47001-1-dennylin0707@gmail.com>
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

smb2_open() opens the file with dentry_open(), which does not go through
may_open(). inode_permission() refuses write access to an immutable
inode, but nothing looks at S_APPEND. A client that has write permission
on an append-only file can open it for writing and overwrite the data
that is already there, which open(2) on the server and nfsd do not
allow.

Refuse the open like may_open() does, when the file is opened for
writing without O_APPEND or the create disposition asks to overwrite
it. smb2_create_open_flags() also selects O_WRONLY or O_RDWR for
FILE_WRITE_EA and FILE_WRITE_ATTRIBUTES, so these opens are refused
too.

An open with MAXIMUM_ALLOWED is granted the write rights that the
permission bits or the stored DACL allow and would be refused as well.
Leave the write rights that the client did not ask for explicitly out
of the access granted to such an open, so that it gets a handle for
reading. An open that had no read access was write-only and could not
read the file. Without the write rights it is opened read-only, and
ksmbd reads through FILE_EXECUTE too, so drop FILE_EXECUTE from such an
open as well. Refuse the open when no access is left. The maximal access
returned in the MxAc create context is not changed.

Directories are left alone: an append-only directory still takes new
entries.

Fixes: e2f34481b24d ("cifsd: add server-side procedures for SMB3")
Cc: stable@vger.kernel.org
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
Changes in v4:
- Drop FILE_EXECUTE together with the write rights of a MAXIMUM_ALLOWED
  open that has no read access. In v3 such an open went from write-only
  to read-only and a READ through FILE_EXECUTE returned the data. That
  was the case for a user who may write and execute the file but not
  read it, and for a stored DACL that grants write and execute rights
  but not FILE_READ_DATA.

v3: https://lore.kernel.org/linux-cifs/20261204211104.93304-1-dennylin0707@gmail.com/

Changes in v3:
- Refuse a MAXIMUM_ALLOWED open that is left with no access. With a
  stored DACL that grants only write rights the open used to succeed
  with an empty access mask.
- Rebase on ksmbd-for-next.

A POSIX open that asks for FILE_APPEND_DATA together with other write
rights is opened with O_APPEND and keeps those rights. FSCTL_SET_SPARSE
on such a handle appends zeroes to the file. That is the same without
this patch, also for a file that is not append-only, and the data that
is already in the file is not changed, so it is not handled here.

v2: https://lore.kernel.org/linux-cifs/20261121182313.43201-1-dennylin0707@gmail.com/

Changes in v2:
- Refuse every open for writing without O_APPEND, not only the ones
  that ask for FILE_WRITE_DATA or FILE_APPEND_DATA. A handle opened for
  FILE_WRITE_ATTRIBUTES could still reach kernel_write() through
  FSCTL_SET_SPARSE.
- Refuse an overwrite disposition up front. The truncating ones used to
  fail in vfs_truncate() after the oplocks were broken, with
  STATUS_SHARING_VIOLATION.
- Drop the write rights of a MAXIMUM_ALLOWED open in smb2_open()
  instead of ksmbd_vfs_query_maximal_access(), so that a file with a
  stored DACL is covered too and the MxAc reply stays as it is.
- Keep the rights the client asked for next to MAXIMUM_ALLOWED. A POSIX
  open for MAXIMUM_ALLOWED | FILE_APPEND_DATA can append again, as
  reported by Ian Bridges.

v1: https://lore.kernel.org/linux-cifs/20261120071553.28739-1-dennylin0707@gmail.com/

 fs/smb/server/smb2pdu.c | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index a5142cfcaccb..f2b245759a3d 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -5168,6 +5168,21 @@ int smb2_open(struct ksmbd_work *work)
 		maximal_access = daccess;
 	}
 
+	if (req->DesiredAccess & FILE_MAXIMAL_ACCESS_LE && file_present &&
+	    IS_APPEND(d_inode(path.dentry)) &&
+	    !S_ISDIR(d_inode(path.dentry)->i_mode)) {
+		__le32 asked = smb_map_generic_desired_access(req->DesiredAccess);
+		__le32 dropped = daccess & FILE_WRITE_DESIRE_ACCESS_LE & ~asked;
+
+		daccess &= ~dropped;
+		if (dropped && !(daccess & FILE_READ_DESIRED_ACCESS_LE))
+			daccess &= ~FILE_EXECUTE_LE;
+		if (!daccess) {
+			rc = -EACCES;
+			goto err_out;
+		}
+	}
+
 	/* MAXIMUM_ALLOWED may not have granted the requested DELETE */
 	if (req->CreateOptions & FILE_DELETE_ON_CLOSE_LE &&
 	    !(daccess & FILE_DELETE_LE)) {
@@ -5262,6 +5277,19 @@ int smb2_open(struct ksmbd_work *work)
 		goto err_out;
 	}
 
+	if (IS_APPEND(d_inode(path.dentry)) &&
+	    !S_ISDIR(d_inode(path.dentry)->i_mode)) {
+		if ((open_flags & O_ACCMODE) != O_RDONLY &&
+		    !(open_flags & O_APPEND)) {
+			rc = -EACCES;
+			goto err_out;
+		}
+		if (open_flags & O_TRUNC) {
+			rc = -EACCES;
+			goto err_out;
+		}
+	}
+
 	rc = 0;
 	filp = dentry_open(&path, open_flags, current_cred());
 	if (IS_ERR(filp)) {
-- 
2.43.0

