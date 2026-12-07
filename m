Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796683725;
	b=nRgWpwy7PPY9DEBYKy3dfJTm8GYHafylmZPPLZ04tQIMMI1Y4gmStcppBBoIZiTGStBy
	 t/JjDR6HmhhAMV4BsfYu3ZynTGiemAWi6CopQs280rVggefbFt81oiacYoE5QlHixxdam
	 KdZOJcck4chD892gPBx3N1ufldAGXVL0K0eOLDityJXYdEUgQLQLz9w2hsCBe97830LNJ
	 B57tYXMEYH5SqLSam0SxY4RkA4FszX1gdYJSW89nvTXvXD8SpUlQ8dhJU6zg4uURTul2l
	 0TF9TYOb/0LzfgPBxFlspWQ79YL74Uc6JwF8bg4AzV1SNAIogLjA8CdNV0lYyYiyZLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796683725;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=U37Hec0ovXbsaLxa2teUekSNJNmlyf7RMwf1O+6DDyI=;
	b=443s5O7NONRPZxx7QYAMHxwi7cFsl4I6pAa7nSAeJGUhuUpO03Auqf2gsKEN3auDAb/V
	 RzL4eWRpLxXbPRjlhj6hqPzhSMAcvkJktyt+MHhyAEBpl8ZcIfpJa/ymDDGBxO55X7D00
	 cozFMuMuSm7AIWGsk84QHXQBW7PwlHnUvrFwKV1Z5ED2s3jf0MZJomhr2tP1wLchPKt4/
	 gMA+OhYDij0Oi+EBW2yDgAOVkI270yqLIe4sro/rJeleScmtZGnvHNB5cOwVRcD5PQ6PR
	 2gqz/8PpuoJZk31NwiNqTFMVtNCN9qTDptL2TESi5UgPZ1C9k9GkIyUjSZ3EOtPb8gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YaKk6DEr;
	arc=none smtp.remote-ip=74.125.229.134
Received: from mail-dl2-f6.google.com (mail-dl2-f6.google.com [74.125.229.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 291E1606A32D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 22:48:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 291E1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YaKk6DEr
Received: by mail-dl2-f6.google.com with SMTP id a92af1059eb24-1b5ed0cb6c7so799771c88.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 14:48:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796683723; x=1797288523; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=U37Hec0ovXbsaLxa2teUekSNJNmlyf7RMwf1O+6DDyI=;
        b=YaKk6DErExcpXOXjkyoXDUIWBPgSLBQ7rJvMIWrje1fE9WIcLXEvlP64DJqyK4tkT+
         9K9pSXuvWv2CVLtV0gN6ZCB8S52gdJrL1ff0eD+gungBRb02NRJeZ6XVqA5K+O/FBA42
         ASXfft29RAJCaz16XJGb5DpZiTm9RNIkwo/YSYUTlIFXJtMDpd82QeKnq6bDhJev10si
         IW4oiOlvnkgkcSe5sBfjYvSAulYrd1CUJcgmHwy5Nhyr0PaZR7JiRhxscOsbk5Oi+mSu
         pdIdT86zqHZVO65p0J9WXN+Zf0RnRhuSX1WMeea/kbDkggdScM7MAW+vzqhC/up7MAKC
         fBYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796683723; x=1797288523;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U37Hec0ovXbsaLxa2teUekSNJNmlyf7RMwf1O+6DDyI=;
        b=NeuhzK7Qno8lxg4byWPaUIdDIO7euy3tBZu8TJJzArC7oIHA5+1WIc9idCdZaBR4wM
         EQjVNJNx9akaQAnuabzPh+84UQd8wd92vK1EunpHqww+pYIHBFEM4MwnGVuf6PMCMgyd
         VFV4H00mMnsKNPQUfa7GPhYxuYFJSW3b/fFSu8dT+9AjQGNkPxRK2J4XFPgTdIiYKIrP
         oU/c1yzy20g8SyqJN0tf9NRAtPQiRvxgEXPfnggb9uv2/6UsCGQEOiMlchoMawcnMRAp
         E0oWjnmcLdpbtAcAQrdmjXuSsKH30UMy/vKlOQn+RlhykM3nOxdutd5PsTPAx9rbitSJ
         5BxQ==
X-Forwarded-Encrypted: i=1; AL+hErGk4AgJBPUYjP7qy/A7oa2KO5JMC/0L6Kd44OX3QaFn1uyrtxwtSaFu/0924WolYhA4KNpmnwVqP6hxYCU=@vger.kernel.org
X-Gm-Message-State: APuU4Z8V1HcZxgrnUZHxOYoqhcRPHZFARagdETI+swgeqrbvJETKljgY
	8cU7sR81AVVAp8JgJ/DCN9lljKHQGoqJs590ajGmFcUWzXZGIramV5Fh
X-Gm-Gg: AZFdTZegNvsZVcJ4Juh3Kz7zVoqx8G3C2v5fu1+0AsYmDQgbRoS9lAGO8vjz2Tt0P/K
	D3bir0p/cXx7xGs3lnL35JZGO2uXK45o+AULJGnAKw2ZCz/xNGrHQoz6yq14+n5/MD0XFVR6hT/
	NSxlOtOFSpXiQCXpNGmsIvvfVLEemeLqb3gaZoLAeA6c89yx2JylaMYk3N6Kn8XIz2DDMpEleY/
	AzIdU08d72cznk6oKtfQF+g6lKuOHdh4I0cHAlu3lukgpEAGraueHPV2zlcH5f+1Kp97LHzGcv2
	DLQKopPPAt4H1Wm2N93fRPyg6k6TOU1d3I11L7KgdG/DkisE0mvjCsl6HIqIrUPxHHnHpn7KJs6
	yUru4onSjqM3QNSIAm7rHuGd0+0vWHcI5vhHdpvYfFgx9jnX/1SamwPoOL4BRL3WjqHyq2lcLJ3
	lucgmdRBaMeuXH3IxHFjodnanTsIP9RZNmCF0FPuW6FdOTtwFd/qG81qKZUS0nbsVMwj38+fbgs
	B3l1G+6jOf61NPhNtGXIRSgmRbGS5EkcbhakFXtENdJg6qpgEawO5fW76VXGj5HCy7OOSKSzqBv
	29KQS3R14wHpK8UYoZhl/R4P3v9tgybE/1PJEokd5ylpNT00QGR6sKztDFrM23G9wUk5mV4T57N
	hKZdMihzSCDo0inIqcf9jTj4RmGwtId+4Wfl4PWlfQJub750KKnb5RD/b8KdWCg==
X-Received: by 2002:a05:7022:5f1b:b0:1b5:e665:3866 with SMTP id a92af1059eb24-1b5e6653be5mr5612558c88.33.1796683722993;
        Mon, 07 Dec 2026 14:48:42 -0800 (PST)
Received: from localhost.localdomain ([76.33.234.50])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6451976sm35696810c88.10.2026.12.07.14.48.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 14:48:42 -0800 (PST)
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
Subject: [PATCH v5] ksmbd: refuse to open an append-only file for writing without O_APPEND
Date: Mon,  7 Dec 2026 22:48:32 +0000
Message-ID: <20261207224833.16631-1-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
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
open as well, and refuse the open if the client asked for FILE_EXECUTE.
Refuse the open when no access is left. The maximal access returned in
the MxAc create context is not changed.

Directories are left alone: an append-only directory still takes new
entries.

Fixes: e2f34481b24d ("cifsd: add server-side procedures for SMB3")
Cc: stable@vger.kernel.org
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
Changes in v5:
- Refuse a MAXIMUM_ALLOWED open that asks for FILE_EXECUTE and has no
  read access left once the write rights are dropped, instead of
  leaving FILE_EXECUTE out of the granted access, as reported by Ian
  Bridges.
- Patch 1/2 of v4 was applied as commit 3672042c5351 ("ksmbd: require
  read permission for FILE_EXECUTE in maximal access"). Rebase on
  ksmbd-for-next, which has it.

v4: https://lore.kernel.org/linux-cifs/20261206155254.47001-3-dennylin0707@gmail.com/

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

 fs/smb/server/smb2pdu.c | 34 ++++++++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 1441785f7b79..a85c6914b460 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -5168,6 +5168,27 @@ int smb2_open(struct ksmbd_work *work)
 		maximal_access = daccess;
 	}
 
+	if (req->DesiredAccess & FILE_MAXIMAL_ACCESS_LE && file_present &&
+	    IS_APPEND(d_inode(path.dentry)) &&
+	    !S_ISDIR(d_inode(path.dentry)->i_mode)) {
+		__le32 asked = smb_map_generic_desired_access(req->DesiredAccess);
+		__le32 dropped = daccess & FILE_WRITE_DESIRE_ACCESS_LE & ~asked;
+
+		daccess &= ~dropped;
+		if (dropped && daccess & FILE_EXECUTE_LE &&
+		    !(daccess & FILE_READ_DESIRED_ACCESS_LE)) {
+			if (asked & FILE_EXECUTE_LE) {
+				rc = -EACCES;
+				goto err_out;
+			}
+			daccess &= ~FILE_EXECUTE_LE;
+		}
+		if (!daccess) {
+			rc = -EACCES;
+			goto err_out;
+		}
+	}
+
 	/* MAXIMUM_ALLOWED may not have granted the requested DELETE */
 	if (req->CreateOptions & FILE_DELETE_ON_CLOSE_LE &&
 	    !(daccess & FILE_DELETE_LE)) {
@@ -5262,6 +5283,19 @@ int smb2_open(struct ksmbd_work *work)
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

