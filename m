Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617397;
	b=c7ph0SeW6728I/DyVUlsvXOp3Cwywe2GoP8NH5s9emdV7v3YIFfH5rqGa0/UxbMyih/7
	 HPC6i1xPW0ByZTJP+QFs0luvy7AKPtx81x4NcHUinokNiMJKWDo38XDE/TO7KZHL0NTJR
	 QjfZ6U+Gx7FEBCq0Va31iO2acBaSfEujtRkp9BE7igRviQ0Y35JVvsKIjiVVczLGQZ3Jw
	 Mku8icnKTFHCrQf3dP2J/ym60k8DVO1P4UcZHZXbc9P3kOY2Mmr9PtmKb3iKf2rsnJICx
	 n+pCZyEscm6QCad27HyCyk5lodblqfx2G0taPE9R24UTc9bzazevTIT+xmCOQtx+OuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617397;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zGKD5Zi+yUZht7HpTKrNqO+llOdKgx17BH35PqGWraY=;
	b=4pQXYSPjfJJKQXlwjrr5SJvJ8QT91FthP3U5uFKTYgREWNYKmjE6l40w5tLb5Evx5x7h
	 OuMeDpfC2reLDvCvwR1eD8egpUYgviHsNno8lBuzMhWdU+yWfRUGZvakJ4cgqXPY9AymJ
	 E+9PLedel9+kkUFEQXi12vk8m/AZUp9kBWK5u9b20ApVNo2n3zvVN0nPRraQrbQtx6vz8
	 zRpAcWXFnbTtCwxomR0yUSuDlgqaxDl+cLeLaH/Y4ocC3IXQMg8qOPUKnjp01Y0FPlRLi
	 9Taps8Ns21Yu/ttip68gsHIgEp1ILG7oLtBwOrDc20MD/vITrBKKrvJrYgfcowoMJAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aqs52JUX;
	arc=none smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10BB9606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 18:09:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10BB9606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aqs52JUX
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-93f2f2edb19so195198385a.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:09:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797617396; x=1798222196; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zGKD5Zi+yUZht7HpTKrNqO+llOdKgx17BH35PqGWraY=;
        b=aqs52JUX8anhyHo9c1GZuvSBZtr0kC8xFopESrQDBPA5HjMVWamz1SJbqUymimbqZx
         FlkU2hLiFhN0rGGYoQtNfE6g+72m4WP5VURTe5iW1p938D9bpJrjqgo2VASmJSWyI1Qh
         +EQDJIumc/Jev/TRl41Lkb7kuLfJKPEoASrumRF1tJeDzLb9SiO/LEP0FPLvW8Fnah3i
         swzM8xGbmAlxLWEm0JCfI4kgISzclBzKtQpX+UoB0G8kYCUActlC/jJdxY2gBtOHLj5e
         BKsGZxACl7rVqmBH+qPK+1vFRUZXa58CzgidhBfBEluibjrm3bCfA/rcAiqbFulYXIvH
         FXlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797617396; x=1798222196;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zGKD5Zi+yUZht7HpTKrNqO+llOdKgx17BH35PqGWraY=;
        b=YxeLpID0J4ValTTS9+pU9niz+GwwR/wByGe8dvhCfn3HI7dTX6Aw1U+UltLKVFbbvv
         kstLlf9nKQKspKkxPTODlg3AJ+EMa6JZSW0MWd4dmyqbLHfEY0G8WPsmoG1Y7lsZTOix
         RrBdRnJhRB518A8wK6nT9dgIFMU01zq5TvLfCoLPbEGMN8c7Ax5IL9oL+reOLZq60XNx
         cQA+ewTMhWaeL9IfayZkHMTevV0xtkl0eEMA3K3VnUkMQuXM22jPY+V00LBCs5qWZ1kA
         UvQMLDg9DRgKgK3aenVtUtMt09FtwX8KG586ShQVGzHAugzLNDou1hJOG5WN7jIgo5T7
         oBTg==
X-Forwarded-Encrypted: i=1; AL+hErHyA0JuUcsnYXNuaT4pTap6swNo9HpBpSFfWki+fpiZddKB5DYgQOy4VBBMBBbAhj2tUlkzGvrAwDFnbKQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEL+AGtq210n0DxD3ooHFFfxaYjpSjQsPd+8qfCwKYj8RsLjum4
	7yLfHUATB2uKwYnILNdF/fOfkTgBwo/NuEwQrsf1F9EU05VX0xnHg1kwIWM9OQggEYNAlgtN
X-Gm-Gg: AZFdTZf3rM0cWOoF5LB8ezac7ji+StYjimoRXvsOgqnstvm3+R8VPLpCLaNlf/pE97L
	pwOtY2gCZuFh2zVFFn+OAI/mFwPQSPPWaMZR8oe6Tgzl8Y8nF79HrLV7EOxqtgJmVDMxteagdtn
	3gis44uOHSit6Agw+VUwTN8LwTk4IBW9EjRJlGwaZK08oVeByprJ9YLcazW1/L7j30KndOK4ndM
	7epQLtzRVB9cUW6G7Q0dz1ExHzol1j/aZK8hoMOJMyVO0luuLoZD6iCk6EZP0q6QZS+orDAtw2z
	ONMOq+njVuN45QiMd3RA76xoqrhnqDTUVIH9EfrjLAXlRqetSdbY3FvLC3ImEHcusSMe2sc3k5H
	s4cfuhrYveW4GzK2ParR76YO/5tugFR5f4zBdV1mvBPlECeEANZj4RcXrMtGKO10mmzbQB1Zk/F
	x7QEeDZHDGyWIONIbwRAckNjSOLT3NFr0pe3Tkef34q6gbxZPAi4ZcoNLSSpHWIfoG5rR0j9Sg7
	Hcl6PBw+Y9NEmngvEcsfG/mvooYF1k4neTDXxJAnUaIpSpYZ5Rz27MyoL1xLPj09buwr86hD9ZG
	LGwiP09MG1bAr0WIdV/CxeVbxGhlLaoLzlu7NaL50QBnbWWlXAnSaCdiPkK6L4/PG6Y2qW5RZnb
	0dcykC2EdT8fIJBQZ/XVxplIF8Q==
X-Received: by 2002:a05:620a:4447:b0:950:fc70:1b76 with SMTP id af79cd13be357-950fc701d01mr312818885a.49.1797617395845;
        Fri, 18 Dec 2026 10:09:55 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94e49f3b6b3sm553261685a.6.2026.12.18.10.09.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:09:55 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Jan Kara <jack@suse.cz>,
	Ryusuke Konishi <konishi.ryusuke@gmail.com>,
	Christian Brauner <brauner@kernel.org>,
	Al Viro <viro@zeniv.linux.org.uk>,
	Matthew Wilcox <willy@infradead.org>
Cc: linux-nilfs@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 2/6] nilfs2: fix 32-bit truncation of directory page offset
Date: Fri, 18 Dec 2026 21:09:42 +0300
Message-ID: <20261218180946.77-3-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218180946.77-1-ndokutovich@gmail.com>
References: <20261218180946.77-1-ndokutovich@gmail.com>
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

nilfs_last_byte() computes the valid byte count in a directory page as:

    u64 last_byte = inode->i_size;

    last_byte -= page_nr << PAGE_SHIFT;

On 32-bit kernels the shift is evaluated in 32-bit unsigned long and
truncates modulo 4 GiB before subtracting from 64-bit last_byte.  This
becomes reachable for directories of 4 GiB or larger when dir_pages() is
fixed; fix the helper first so bisection never exposes the truncation.

Cast page_nr to u64 before shifting.

nilfs_check_folio() also formats (folio->index << PAGE_SHIFT) + offs in
its error messages, which wraps for pages at or above 4 GiB on 32-bit
kernels.  Print folio_pos(folio) + offs instead.

Fixes: 985ebec4ab0a ("nilfs2: fix potential out-of-bounds memory access in nilfs_find_entry()")
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 fs/nilfs2/dir.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/fs/nilfs2/dir.c b/fs/nilfs2/dir.c
index 7686ca9228fc..ccbea092be23 100644
--- a/fs/nilfs2/dir.c
+++ b/fs/nilfs2/dir.c
@@ -73,7 +73,7 @@ static unsigned int nilfs_last_byte(struct inode *inode, unsigned long page_nr)
 {
 	u64 last_byte = inode->i_size;
 
-	last_byte -= page_nr << PAGE_SHIFT;
+	last_byte -= (u64)page_nr << PAGE_SHIFT;
 	if (last_byte > PAGE_SIZE)
 		last_byte = PAGE_SIZE;
 	return last_byte;
@@ -169,15 +169,15 @@ static bool nilfs_check_folio(struct folio *folio, char *kaddr)
 	error = "disallowed inode number";
 bad_entry:
 	nilfs_error(sb,
-		    "bad entry in directory #%llu: %s - offset=%lu, inode=%llu, rec_len=%zd, name_len=%d",
-		    dir->i_ino, error, (folio->index << PAGE_SHIFT) + offs,
+		    "bad entry in directory #%llu: %s - offset=%llu, inode=%llu, rec_len=%zd, name_len=%d",
+		    dir->i_ino, error, folio_pos(folio) + offs,
 		    le64_to_cpu(p->inode), rec_len, p->name_len);
 	goto fail;
 Eend:
 	p = (struct nilfs_dir_entry *)(kaddr + offs);
 	nilfs_error(sb,
-		    "entry in directory #%llu spans the page boundary offset=%lu, inode=%llu",
-		    dir->i_ino, (folio->index << PAGE_SHIFT) + offs,
+		    "entry in directory #%llu spans the page boundary offset=%llu, inode=%llu",
+		    dir->i_ino, folio_pos(folio) + offs,
 		    le64_to_cpu(p->inode));
 fail:
 	return false;
-- 
2.43.0

