Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795920215;
	b=eRKmrXut7+Q2KBOg8PHX9eP0+Ec2i0BCqQenhW9EUW9dPXTZLrKYRk0PCMW9APx505O1
	 VtNgzEcbRY76bXCfngzNjxBoZFfNRxxt36posbC6ivHPB9ccxh0ZVGPU4mePf4szbYZw0
	 CuOCL1WczvgxJ5BwOSLFjNQ4U4ta/fZPW7uejwaaLewKKQ41axW4t/hCKONXwOqOO5xnl
	 sC7eOtfcByQUsVZXFnaInOwuEbqq0kJLFhfRtmhCD3r/JOjTmcS5jDM1RGq9MlK1Yirzr
	 qzquCQwZI8brMaku9pMm2q1VRG3HVol7YGaDs5bkgsJjA8BRJdcL5ngxFrbOtFe7ffA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795920215;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hNRKjGnj3rO0LSPp4UxuM9KNbIZ6GI2h9pr1deVkISA=;
	b=I+rcs0CMWrpqiHFaikRJgsHJDAb8SNKSD3MlCRQYEiDcf+S1DftsissvHjyW1ZZqvj7S
	 KZEZn0wkJuV45L362tFshC3lUZTil19ZbojfAeJL6/97t6bAnstkI6eF1e6UT/UGGSqhf
	 OQnSZZcLA4kq8JizP9uobBf6rurM28ba3oLwhvz74DrX94eq4RNe9i9ImelnLnK95LT0T
	 yqsJAofAvtMI0sv+Rh3l+qtTISTQLTCVFmvj2AwiDSZl/EACPpt4tjnlWBwKSSb5Qc1bD
	 mnDYSCpCDJDVS/68V/Qmrnf8KFm6kcfUOpw1ESqObvt56StTdhe/Sv4l6qeI0IMSnZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dJFTO12u;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50E40606A6BB
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 02:43:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50E40606A6BB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dJFTO12u
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb77a462c6so73200365e9.1
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 18:43:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795920214; x=1796525014; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hNRKjGnj3rO0LSPp4UxuM9KNbIZ6GI2h9pr1deVkISA=;
        b=dJFTO12uq/KnWNmQvDVjoyqaRE0fTKCd7/9VpWQlgrg4z3vb1+xpkDeDNyQkxaBb0W
         aNCq+Xaz4z3P7I7JrmjzvmmAuh1B8cStTstQFrf+WjKuMdOW/qRLO+S6p4SGr3CSs6IP
         bzUZYBHC4nopCEmSOYuaqBsrzBqsu8BaYpa0MnYNoMmG/zBbnYMyEnyVRP8uo+DRzNuQ
         yPROs7afgcr36I+w1XL6qt4jQiq5t/TCF4sSDJPU0/tydNXAGbAWK3StmqCr7TrRuasy
         i5241KOlRB4e9sRhIo6AY1Fzo4FSWwo8bdk4DP6LkzsBU3bP6fSnLO0jMkZFDc0+p218
         4XaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795920214; x=1796525014;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hNRKjGnj3rO0LSPp4UxuM9KNbIZ6GI2h9pr1deVkISA=;
        b=Cc1fH3GwxQXQ4XlMfbwLnTClCEcf1gPDwdGicOXtIVgwzKDqqw9cIcqYaZlZGGfQFK
         3HS6pfg0wEN5xHTHUsxvX6dN3kx4+kyk6pKwa2fRHZArCVLrVOyrxWhYmF5Cuz60I4de
         agXuAIoi7vJf9uDXEQVkm43Pt6L4VcKdPRTmgKz8diAdQOMjp4SEEXbo8Kpx/SSjGUG1
         J78VBtp+LQvV5KWMGjKnH1gkbbPfxKvPoH0FgjaLf3MoJfi6ea/bMcRWDuTIaiK4J8z4
         Wbey6uSAe9pWZ1fOvIKwsZ4SmjY8vD5hoTTHYnPacJf8WHZSjl2Ib4CzlPSpDeK+vv8T
         WqPg==
X-Forwarded-Encrypted: i=1; AL+hErEoZDFherUfAYVP7Bgqmv08mxbzgm4TDPQqSia0UTkn6bLMWqjaGY9sEjJM391Jbmk3bxmQ0XKrSAyZW2Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z+EvldC/02dt7QMJF6IHFXRWIvLN1C3OqwUwIg0EVxDBdGk/mtF
	E0RibtgREbh8T1FniPqce5Ks6zWi2C1zWlJXdDZBcHyBjUHRABhhJjal
X-Gm-Gg: AZFdTZczcR262/Ukk6EagKaRu79K4P6P+VXYGxY4fIStLJBX6BNfEZfIWCoGCJpp/Rb
	YoUIPP1JYjD1xqHGhzmP3aLZulU9oTInw5zXx92d1FWj7E35H8tD4adLLE2KOfzBBM9ZlQweF80
	YNAGLNuCopaFf8JEutL3gFaZZoQAXLtjQ3Im958m1E5o5a4zh7/ppqgbeDCrP/OZ6tuFRGQdhh4
	+HrByFAgTG14v/CJF4gQJK6+1vRjwM2gQrJvzt+oQmjEjFWIF61/vGFi3t2salqPiouUVF3VDWB
	HREZlu1I/EetiWRYyUbd8/tbo3epdGYIfEn/6/QyHMEcU7Pno+6wcGc5mC/+Uu3oOOKAOcMMTfN
	uXFo5tttC3ddMgQTt+5hIA635jugbTzRi3iuaCIGEmfLcJZyNqD9N/Yn71rEjH7EhhhBh/Whd3M
	WtVKPo6gojrfr6ClB2Yxoq/OqNez0SccRz51Zvj100PbtyZvKkSXZ8Z9gyJ/ORxLOq1KYAyANTw
	OqL3uFSKNZ4eq3aAUV+WBU0HBMToVYvK5mk4lz012f+W9+ABSKNhxnw3BkLnNUsvj2lB5YKG9B/
	ZD25aEwFc0IcCyjoj0XOBmBm8CJVD9DFbj6WSB9WfMcD4A==
X-Received: by 2002:a7b:c4d2:0:b0:4a1:d291:d863 with SMTP id 5b1f17b1804b1-4bb861394f1mr489784395e9.4.1795920213687;
        Sat, 28 Nov 2026 18:43:33 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b110ba3sm46551960f8f.35.2026.11.28.18.43.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 18:43:33 -0800 (PST)
From: koraynilay <koray.fra@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Eric Biggers <ebiggers@kernel.org>,
	"Theodore Y . Ts'o" <tytso@mit.edu>,
	Jaegeuk Kim <jaegeuk@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>
Cc: Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	Jan Kara <jack@suse.cz>,
	Alexander Aring <alex.aring@gmail.com>,
	"Darrick J . Wong" <djwong@kernel.org>,
	Andrey Albershteyn <aalbersh@kernel.org>,
	Amir Goldstein <amir73il@gmail.com>,
	Miklos Szeredi <miklos@szeredi.hu>,
	=?UTF-8?q?Pali=20Roh=C3=A1r?= <pali@kernel.org>,
	Lauri Gates <lauri.gates@gmail.com>,
	Christoph Hellwig <hch@infradead.org>,
	Dave Chinner <dgc@kernel.org>,
	linux-btrfs@vger.kernel.org,
	linux-xfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	ntfs@lists.linux.dev,
	linux-nfs@vger.kernel.org,
	linux-api@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-unionfs@vger.kernel.org,
	koraynilay <koray.fra@gmail.com>
Subject: [PATCH v3 3/5] vfs: add COMPR/ENCRYPT xflags from FS_COMPR_FL/FS_ENCRYPT_FL
Date: Sun, 29 Nov 2026 03:42:31 +0100
Message-ID: <20261129024233.2361718-4-koray.fra@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261129024233.2361718-1-koray.fra@gmail.com>
References: <20261129024233.2361718-1-koray.fra@gmail.com>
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

Introduce FS_XFLAG_COMPR and FS_XFLAG_ENCRYPT to be used in the vfs
_masks API upgrade for fs/ntfs ([1] and newer versions).

Following the FS_XFLAG_CASEFOLD example, put FS_XFLAG_COMPR in
FS_XFLAG_RDONLY_MASK but not in FS_XFLAG_COMMON, since it's read-write
for some filesystems and read-only for others, to avoid breaking
existing filesystems.

Following the FS_XFLAG_VERITY example, put FS_XFLAG_ENCRYPT in
FS_XFLAG_RDONLY_MASK and in FS_XFLAG_COMMON, since it's read-only for
all filesystems.

Also update vfs fileattr_fill_* helpers to convert these two flags as
well.

Link: https://lore.kernel.org/20261122000856.536902-1-koray.fra@gmail.com/ [1]
Assisted-by: Gemini:3.8-flash-high antigravity-cli-1.5.11
Signed-off-by: koraynilay <koray.fra@gmail.com>
---
 fs/file_attr.c           | 8 ++++++++
 include/linux/fileattr.h | 7 ++++---
 include/uapi/linux/fs.h  | 2 ++
 3 files changed, 14 insertions(+), 3 deletions(-)

diff --git a/fs/file_attr.c b/fs/file_attr.c
index 5d3834f4405b..314d779e41d6 100644
--- a/fs/file_attr.c
+++ b/fs/file_attr.c
@@ -39,6 +39,10 @@ void fileattr_fill_xflags(struct file_kattr *fa, u32 xflags)
 		fa->flags |= FS_VERITY_FL;
 	if (fa->fsx_xflags & FS_XFLAG_CASEFOLD)
 		fa->flags |= FS_CASEFOLD_FL;
+	if (fa->fsx_xflags & FS_XFLAG_COMPR)
+		fa->flags |= FS_COMPR_FL;
+	if (fa->fsx_xflags & FS_XFLAG_ENCRYPT)
+		fa->flags |= FS_ENCRYPT_FL;
 }
 EXPORT_SYMBOL(fileattr_fill_xflags);
 
@@ -71,6 +75,10 @@ void fileattr_fill_flags(struct file_kattr *fa, u32 flags)
 		fa->fsx_xflags |= FS_XFLAG_VERITY;
 	if (fa->flags & FS_CASEFOLD_FL)
 		fa->fsx_xflags |= FS_XFLAG_CASEFOLD;
+	if (fa->flags & FS_COMPR_FL)
+		fa->fsx_xflags |= FS_XFLAG_COMPR;
+	if (fa->flags & FS_ENCRYPT_FL)
+		fa->fsx_xflags |= FS_XFLAG_ENCRYPT;
 }
 EXPORT_SYMBOL(fileattr_fill_flags);
 
diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
index fb158269b4ea..9a8de4190133 100644
--- a/include/linux/fileattr.h
+++ b/include/linux/fileattr.h
@@ -12,17 +12,18 @@
 #define FS_COMMON_FL \
 	(FS_SYNC_FL | FS_IMMUTABLE_FL | FS_APPEND_FL | \
 	 FS_NODUMP_FL |	FS_NOATIME_FL | FS_DAX_FL | \
-	 FS_PROJINHERIT_FL | FS_VERITY_FL)
+	 FS_PROJINHERIT_FL | FS_VERITY_FL | FS_ENCRYPT_FL)
 
 #define FS_XFLAG_COMMON \
 	(FS_XFLAG_SYNC | FS_XFLAG_IMMUTABLE | FS_XFLAG_APPEND | \
 	 FS_XFLAG_NODUMP | FS_XFLAG_NOATIME | FS_XFLAG_DAX | \
-	 FS_XFLAG_PROJINHERIT | FS_XFLAG_VERITY)
+	 FS_XFLAG_PROJINHERIT | FS_XFLAG_VERITY | FS_XFLAG_ENCRYPT)
 
 /* Read-only inode flags */
 #define FS_XFLAG_RDONLY_MASK \
 	(FS_XFLAG_PREALLOC | FS_XFLAG_HASATTR | FS_XFLAG_VERITY | \
-	 FS_XFLAG_CASEFOLD | FS_XFLAG_CASENONPRESERVING)
+	 FS_XFLAG_CASEFOLD | FS_XFLAG_CASENONPRESERVING | FS_XFLAG_ENCRYPT | \
+	 FS_XFLAG_COMPR)
 
 /* Flags to indicate valid value of fsx_ fields */
 #define FS_XFLAG_VALUES_MASK \
diff --git a/include/uapi/linux/fs.h b/include/uapi/linux/fs.h
index 9834f6eee000..c1c487d07d29 100644
--- a/include/uapi/linux/fs.h
+++ b/include/uapi/linux/fs.h
@@ -270,6 +270,8 @@ struct file_attr {
 #define FS_XFLAG_CASEFOLD	0x00040000	/* case-insensitive lookups */
 #define FS_XFLAG_CASENONPRESERVING 0x00080000	/* case not preserved */
 #define FS_XFLAG_PROJID		0x00100000	/* project ID */
+#define FS_XFLAG_COMPR		0x00200000	/* Compress file */
+#define FS_XFLAG_ENCRYPT	0x00400000	/* Encrypted file */
 
 #define FS_XFLAG_HASATTR	0x80000000	/* no DIFLAG for this	*/
 
-- 
2.56.0

