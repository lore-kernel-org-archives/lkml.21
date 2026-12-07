Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796687565;
	b=l/v9rA+eG4MNOmb/Dg4Fq9yVpTcukqQrqMurNz3u3c9mT18zj9IP1vuu9DyxDnkxIRMQ
	 p3qnVg0W6V8jwvtlhwhNQfpCcEcnpJPT7/RckQzF8ZpWzony8CdbFqZulEDSIxiKPIHlk
	 AEYlN2jnIN3AWbR1iVtFkSQU8maC+O8oKPDco/rOFduKBJEeKk15Ak5Ja0j/Miil354RQ
	 VKOk3Hf1VhLF1SlVz2TNq6JFSwUeBlmIWd5RPnvvN68sxkTyIArYsrzaIn4/HngRW55c0
	 1lYHh8Z2vpMXLyjxB1+INlBoS5bIGIH4ETBPqUn9FF4KN66Rm0wGPZM83IYZgzpvTsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796687565;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=M6fq7p14U+tYgRDdS9W71/l4cxPwKXbIldK0rYG2pfM=;
	b=TBk2rEeDxXVWVJJ6yE9Rbvk6YlyY20bLnNSXeHGOKoJqJqLkp9VBzvJuL3gwG53CFhSi
	 pEWm+L4VDQOATrbQ6iHDz4KY/fjmKIk/IBDGXrPUuFKVzkiU+O1BKcPZjOE6myrs8T8mD
	 B/XKIGTckdrx1zPkshRBwUXVnGHKzeysUQPsSCnz+MmDRAsYXa5FeeZpN0z+2LD4NXmKj
	 T1UORXAHreteM39DobWmUlKfqxTYpjr6smhPn1TDaZBSinqRijyvlwvSF5tdKBrn26JDC
	 Qbf/gjT3/cp7hYstQHpRgIX5AUDPhgAzxu2SsLfzEmgIvWosxvLn8rTZAvN4qmlxOMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mvOrUR+q;
	arc=none smtp.remote-ip=74.125.82.66
Received: from mail-dl1-f66.google.com (mail-dl1-f66.google.com [74.125.82.66])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E91A606A698
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 23:52:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E91A606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mvOrUR+q
Received: by mail-dl1-f66.google.com with SMTP id a92af1059eb24-18818daa3e7so231555c88.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 15:52:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796687564; x=1797292364; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M6fq7p14U+tYgRDdS9W71/l4cxPwKXbIldK0rYG2pfM=;
        b=mvOrUR+qNZoTdTNYHAKS4dvLRAjkQZR5IAXPPn23faKJ/hkuXjmOKfrHsQ1ELufYKg
         TlP69LdsritJ+bQoF2IbdXcEPcpf/bgJJ+SyttbsXRV+xyKtRe7jYN7fPnBg7ylbhzSO
         oQsgdouyBXOT6xClpF1W9JhVNYkuh/b2G8nzrlTRNf5x2JxCNAnlgydUNxX1uRiKlwW4
         TMKFGHlJJhc0nByL94WKDZ03/ODknGYg3OSJskNdejvuVMDNNwZjmt67mJ9vza4f8ipx
         JpFKWCkRexOkZsIe/EojT620bIoefVEC4RQpJgva+2k80n1a9JWT6rjBpHTxYfBcCGR9
         /ZfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796687564; x=1797292364;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=M6fq7p14U+tYgRDdS9W71/l4cxPwKXbIldK0rYG2pfM=;
        b=KCmHojlDxoyhOR8uHeEfMLUS9hPPY47y91qPNQKIhN4TlQvgSNOmyXGcgb1YdM+p9o
         +MgsNFImJAYgoIF0dJiI10osYQcoEziEN3nl+2OLD/t53/ZGqRswZwTAi01qf7hSM56t
         rAd7SdkUc8jqG1F0DGuzgPBHJJPNXoUABns2msKJNrSCqwTD/AnsBKgHhrFfelI3oHsG
         X4/RAvV6ys3pCPPqLZN0aRAwwhAML8yK/nGwzIjNAiADc1BjImPfhndgCkaCMkFljPaG
         n2LUgoj+PsfBKpTA4ZTyYHe5vQC0Mftnpzdvupre4wKJLGgrdSa7oqtp5gb1SZT/xPd7
         9X7Q==
X-Forwarded-Encrypted: i=1; AL+hErEadThvxEfL0PG1b+DEop3/wxbLTCbKqQ8PCDWd5Umeq1N6no/+ugtp88sPCmSJOkz3Eusq/fGVi3h1IUI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+VVzjz7a+NkFCTsnuNqHEKYLoTM6nQZXJ9KS9gZj8YYcLtH1hu
	Jrx54ytECJpQVM9/bVU2aurGv+eEztYgg2PpTeJeeJnSMoWa4Y4DEP3FSzmAbY5lGR9cZQ==
X-Gm-Gg: AZFdTZcT+7D/4JEMYwcCUbUQSO3sa2FkbZAOY0yr94irguEi+MY+Ym9iF5Ei/Ayhrm3
	Wx1glHFBAvLSD37Yrimf8/6vqc+fCKHTqNl2rt46Fh3wohdrtEpLfbc/ODvY53YZFLqKoM9/cll
	eIlnmdrw5CGqwTteKiPfvd1Bf4AcpcumwDjJbaHO2WQABlplS+hVu0H8cf3/Va9mZYpuH4Ka1TF
	hGGl0bOtifKnW6HjWc6murpTjgtIFosV0VTRqvAnIqThmpT/vp5M0b6oKJifwD9o3OURjOXFYv4
	UiGJor4z0FLIfc2P+I03vXzESlkvGzqxoiuvSFcYRbNsbgyR2+7ZcARxCz5Fdn0u2ffiFlr3FYU
	AUvy/XPmnDpbuYj09hccp+KQdrlPhu3TBTNSs2mX1wg73swij4IPFdUgp4j0cfLoOFp21bKstkt
	gZUZW2OraQmtTScJj62rnV9hbKK6uvO/0CgtSonqqUzqPQq6LcPyLPwzoCEdvMnOoAAQ9ptH7YM
	QZAoL7r4g5zYQvr7urhNLFGsruSJlpSGc+mxKlBTpz1RNE8Y5wXYYBik/LXqrEdJhBsf++DbTqy
	41L2jhOZ5TmPZwpJg/jaH9o08S6EGL1K3wdLjfqEIGKiU/nQsaPc2SXo1CxVGESQH1o66RS8Af3
	3aR/pzWpwQ2TpomNeiqEGMWPE7C6rUSPYpUkdyYVZ
X-Received: by 2002:a05:701b:4306:10b0:1b5:337a:6456 with SMTP id a92af1059eb24-1b5f37e0c5amr838145c88.5.1796687563825;
        Mon, 07 Dec 2026 15:52:43 -0800 (PST)
Received: from localhost.localdomain ([76.33.234.50])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d63d04e7sm39328319c88.1.2026.12.07.15.52.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 15:52:43 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: jaegeuk@kernel.org,
	chao@kernel.org
Cc: daehojeong@google.com,
	linux-f2fs-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	dennylin0707@gmail.com
Subject: [PATCH v3 2/3] f2fs: require write permission for F2FS_IOC_RELEASE_COMPRESS_BLOCKS
Date: Mon,  7 Dec 2026 23:52:32 +0000
Message-ID: <20261207235233.26615-3-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207235233.26615-1-dennylin0707@gmail.com>
References: <20261207235233.26615-1-dennylin0707@gmail.com>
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

F2FS_IOC_RELEASE_COMPRESS_BLOCKS does not check who the caller is, so
any user who can open a compressed file, even read-only, can release
its compressed blocks. After that, writes to the file fail with -EPERM
until the blocks are reserved again or the file is truncated to zero.

Require write permission on the inode. inode_permission() does not
depend on how the file was opened, so a caller with write permission
can still release the blocks through a read-only file descriptor, as
f2fs_io and Android do.

Fixes: ef8d563f184e ("f2fs: introduce F2FS_IOC_RELEASE_COMPRESS_BLOCKS")
Suggested-by: Chao Yu <chao@kernel.org>
Cc: stable@vger.kernel.org
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 fs/f2fs/file.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
index cfd24a5fa271..93f892b11915 100644
--- a/fs/f2fs/file.c
+++ b/fs/f2fs/file.c
@@ -4238,6 +4238,9 @@ static int f2fs_release_compress_blocks(struct file *filp, unsigned long arg)
 	if (f2fs_readonly(sbi->sb))
 		return -EROFS;
 
+	if (inode_permission(file_mnt_idmap(filp), inode, MAY_WRITE))
+		return -EACCES;
+
 	ret = mnt_want_write_file(filp);
 	if (ret)
 		return ret;
-- 
2.43.0

