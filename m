Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798890626;
	b=gawkDnZRcmoiZ+mHwnIwKAtQmfjrscU3LBTEM7psx/wojYif+w0nf/uq9ouOs9OcuyUo
	 kWIrc0+KeEegg86jGktpmsowtQddHadGMtphanc+whegocTQP99AWcuZ9/0kFHsY1D5vM
	 sZYSZ8S7XAqWYFzbL/kcqN5nFzq3vvMtLMIV90VPywo2ploB/rhEo+VioL3MKxPEXkmtg
	 BPyhZI5KiCapa+JMmyRFxTSPivfoGqRpVeEu2z3Tg6AFRJL0eoO57pJBlvPRBqh8fn/r3
	 vPWXvMwiKOOBX9R4iLmZvDqvU4axCiKc6fAMf/3S85l0YLEHw0dX+M9VejOQFTSmR6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798890626;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8run+DmLaZerZf8eFHGkaDX6jtRH6Tno8l1AI/8ckBc=;
	b=CflScG+TFNxs8tNg8xpW36nQDB9goSy7tZCgxq2F4O+Fl7IeYFma/igKKIyxeEwRtKtZ
	 nnKlD+2mcOKoi4Tb7SLZQ++3hkCa4M48qppVpH6QktQdmXvkIt0j2ei5KOohv8aOwfjf4
	 mmPTibHhDOiYd20oyvLo54eF/YvkKU+9bbWkmjEjB15iBPsSf7VgN8/8U5SxtoP8IbmGk
	 yMzMXsJ/Hml5M4Dt7iXsYqNcP9yBApOEXp1zQVP3RQ8F+I4FbsIy6GaFbM+TlMsM0VRBj
	 n4ko5ECkInIqiGCHjM9UlZXkx5OtIeEFKlyXsH0VapT/3qNXi/mATm62cp2xD/9puhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wI+Gael7;
	arc=none smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43CC2606A699
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 11:50:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43CC2606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wI+Gael7
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-56225046fb7so54589181cf.3
        for <linux-kernel@vger.kernel.org>; Sat, 02 Jan 2027 03:50:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798890625; x=1799495425; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8run+DmLaZerZf8eFHGkaDX6jtRH6Tno8l1AI/8ckBc=;
        b=wI+Gael7z93BG4gJ8sc52cZtGtnzAnB4DN3ezKZkRF5lpc8am4IB/8wHXqjlNXYgW3
         H54HxnmNSVISu1Ov5E2uhXzOvT0kxyZ9pNE0+PywEdlVtI/4MGnUdUh1+gitl4scWgRE
         5Qfr9cTISSqZzAT3hWNNxuUOXRFx1INwNI3QlOEfaUwtvPuj0ddJ+qp37Mp9+n9M2WkX
         HAmaKsw4LkPmN4WbPn+XQsNhyfBhxlamp4OGDhrQJkRzLw5ybPFdr4OYJfArmwdgEZgd
         NivcoIQPwQfsHG6woZGFaRQQvjoD+HLB0Kru/wMlPqIGays66UUhMKdyrENQjz+L0S40
         rkgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798890625; x=1799495425;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8run+DmLaZerZf8eFHGkaDX6jtRH6Tno8l1AI/8ckBc=;
        b=EQVUiXyDKu8Tr1Gg1nqsC4+c0GtgfqH3AAGUglapC4h9MRKrSITHpNcs4hVMMkgsuV
         qR9BcynblKcbFr6NAW8e+rXNYFndtlG71KDv92Frplp9/0f0pET4FZTCqTzpbsgWpBnt
         /nK9uKRHE1ouGl6PVwZ6U2KjrXOcpVWP+IFwj1VLqtH7ERk9RCfT1U5aFnBtF+fe3nb5
         Rv/AbXId9rGyif1D1DmLaeUbQrNJYxTcVDsNbZa3fq6Gd+bQV2MtF9UDhrQasF5xxngu
         gLTDu9ggpuQKBHvJFLezyC0GZx3iDPPhH6P542H8dmIVYDJ/oC3/nJVa0n16AXXpG30T
         8PqA==
X-Forwarded-Encrypted: i=1; AL+hErFlA458ltYwL406Uz4ElKuSHc27+RHSVDZKP+MzQ35mf1sQnvIbWo2VuvK1DcXv26DXtRBhJbDNNyIPZiQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGx0b1K1ZKr87fObYbHIJacwb3bL+oXlWHkAaVfBS2KfzC1dJ5U
	2qzDaVUjVeHXD31OLmz6aTULpBQ1OnYt5q9SST6pZV+ImvfmCR284+ix
X-Gm-Gg: AZFdTZdv8lrhyY4qY8fGFiB4+rbAO29sJW7fXoeA1um6qSXzzwKwINy4pZmY1mgnWhl
	tSGJfeOjhTKbKcppCqX8OoeEwlDKaU0bWyvDbvQ66r9uossRp5wVsiz2zjTbGSyjaCnGtY1QLsN
	Pue9eDWnQII4upeFKe1jbsBD/tQhWp9ttGXhCz+RSWeRX0s4chRaGUf47M6jlTrhUiyBRe1rSOx
	0B7gZYS/cIRUG7C0ME0xf4iD5iLx2a9Or/ydET4cOemlEAqZczN3PS0wJvyl8CLup67gKLiDCo/
	X4Y2jYMuxsgQNi7/3Laox5ZfIp0dVlUKvsEKKSkpEJLvxkaBrbR8q/AWG0umPB+HnNNtbIfujN9
	Y/6keBVdBreUvkbeif1bbjx3620U61w07rhqB/RrvJTYKi+mLcS1BHP9Uh43Cpqfdmr6qygkW6D
	/ZeHDO6mkX6bD8BghTk7tLOzhrcAihkvczGrPYiAOFOtkthXS2c4IFS92tkt3WAASbm9LrWzj/i
	ktXj6e3R9gFh3h3qVQqfJLWiBWeSBvCHMFc5lUOboW7y9Jw4CBqi230vJjGFNUSP6Fylqckech1
	s28G0Wj3EomMeGtBsbos4GF4lLLAuiDo9XZ0spKQBUwkcmfDgOx1sJ/FYlJwLEAnWO/hXj78kgY
	y8fBVIaJzh1S8LprpNCOZCsBgmKMv+3Ha1asGdKmvLWh/mw4XYnXc+kJeJbz5ILHX1jxquFjm9i
	QMJ4m3IPyl1dncrACt0Z47AOlouic=
X-Received: by 2002:ac8:5e4e:0:b0:562:6169:e025 with SMTP id d75a77b69052e-5626169e557mr93270961cf.65.1798890625257;
        Sat, 02 Jan 2027 03:50:25 -0800 (PST)
Received: from battlestation.varone.cloud (pool-100-38-106-31.nycmny.fios.verizon.net. [100.38.106.31])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a63b11dsm335777591cf.7.2027.01.02.03.50.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 03:50:25 -0800 (PST)
From: Richard Varone <rich.varone271@gmail.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: liubaolin12138@163.com,
	liubaolin@kylinos.cn,
	ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 3/3] ntfs: return errors of the parent folder from fsync()
Date: Sat,  2 Jan 2027 06:50:19 -0500
Message-ID: <20270102115019.3681656-4-rich.varone271@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20270102115019.3681656-1-rich.varone271@gmail.com>
References: <CAKYAXd8orJfSG4-Snmk-YjRzUrrZeDTB_GmYkJUZfYDGvDQaiA@mail.gmail.com>
 <20270102115019.3681656-1-rich.varone271@gmail.com>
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

fsync() of a file or folder also writes the index and the mft record of
its parent folder, because its name is there. fsync() ignored the errors
of both writes. So it could return success for a name that is not on disk.

Return these errors. If there is more than one error, one of them is
returned. After such an error fsync() sends no flush to the drive, as
after its other errors.

If an earlier background write of the index failed, the error is returned
once: by the next fsync() of a file in that folder, if the index is still
in memory. For this, fsync() now checks the error flags of the index even
if background writeback has already cleaned it.

All this also holds for fdatasync(), O_SYNC writes and msync(). The error
can belong to the name of another file in that folder.

Not covered, as before:

 - After a refused write, a later fsync() can return success for a name
   that is not on the disk. A refused index block is not written again.
 - If a background write of the parent's mft record failed, the next
   fsync() can still return success.
 - If the parent has extent mft records, the error of its base record is
   still lost.
 - fsync() of a folder does not write the index blocks of the folder
   itself.
 - If the parent or its index inode cannot be opened, for example for lack
   of memory, the mft record of the parent is not written and there is no
   error.

Tested with the whole series in a virtual machine. The disk refused the
index blocks of a folder. Without the patches fsync() of 9 new files
returned success 9 times, and none of the 9 names was on disk. With them
it returned an error each time. It was the same for a new file and a new
subfolder when the disk refused the mft record of a small folder, which
has its names there.

An AI assistant (Claude) found this, and wrote the patch, the tests and
this text.

Fixes: 9c87959601e8 ("ntfs: update file operations")
Fixes: 0a8ac0c1fa0b ("ntfs: update directory operations")
Signed-off-by: Richard Varone <rich.varone271@gmail.com>
---
For a parent folder with extent mft records, my separate patch "ntfs: do
not lose the error of the base mft record" is needed, too.

A later fsync() of a new file can return success when the disk is well
again after it refused blocks of a split index. In a test 302 of 602
names, all new ones, were then not on the disk, with and without the
patches.

Two pending patches go on top of this series with "git am -3", alone and
together: "ntfs: flush directory index allocation in ntfs_dir_fsync()" and
"[PATCH v2] ntfs: mark MFT record dirty after root index truncation". The
result compiles. I have not run it.

 fs/ntfs/dir.c  | 14 ++++++++++----
 fs/ntfs/file.c |  8 ++++++--
 2 files changed, 16 insertions(+), 6 deletions(-)

diff --git a/fs/ntfs/dir.c b/fs/ntfs/dir.c
index 6106ca727215..dbb91280c9e4 100644
--- a/fs/ntfs/dir.c
+++ b/fs/ntfs/dir.c
@@ -1190,7 +1190,7 @@ static int ntfs_dir_fsync(struct file *filp, loff_t start, loff_t end,
 	struct ntfs_inode *ni = NTFS_I(vi);
 	struct ntfs_attr_search_ctx *ctx;
 	struct inode *parent_vi, *ia_vi;
-	int err, ret;
+	int err, ret = 0;
 	struct ntfs_attr na;
 
 	ntfs_debug("Entering for inode 0x%llx.", ni->mft_no);
@@ -1221,9 +1221,13 @@ static int ntfs_dir_fsync(struct file *filp, loff_t start, loff_t end,
 			iput(parent_vi);
 			continue;
 		}
-		write_inode_now(ia_vi, 1);
+		err = filemap_write_and_wait(ia_vi->i_mapping);
+		if (err && !ret)
+			ret = err;
 		iput(ia_vi);
-		write_inode_now(parent_vi, 1);
+		err = write_inode_now(parent_vi, 1);
+		if (err && !ret)
+			ret = err;
 		iput(parent_vi);
 	}
 	mutex_unlock(&ni->mrec_lock);
@@ -1244,7 +1248,9 @@ static int ntfs_dir_fsync(struct file *filp, loff_t start, loff_t end,
 		write_inode_now(bmp_vi, !datasync);
 		iput(bmp_vi);
 	}
-	ret = __ntfs_write_inode(vi, 1);
+	err = __ntfs_write_inode(vi, 1);
+	if (err && !ret)
+		ret = err;
 
 	write_inode_now(vi, !datasync);
 
diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
index 3f304f3d47de..f2fe4a9097f5 100644
--- a/fs/ntfs/file.c
+++ b/fs/ntfs/file.c
@@ -361,9 +361,13 @@ int ntfs_file_fsync(struct file *filp, loff_t start, loff_t end,
 				iput(parent_vi);
 				continue;
 			}
-			write_inode_now(ia_vi, 1);
+			err = filemap_write_and_wait(ia_vi->i_mapping);
+			if (err && !ret)
+				ret = err;
 			iput(ia_vi);
-			write_inode_now(parent_vi, 1);
+			err = write_inode_now(parent_vi, 1);
+			if (err && !ret)
+				ret = err;
 			iput(parent_vi);
 		} else if (ctx->attr->non_resident) {
 			struct inode *attr_vi;
-- 
2.56.1

