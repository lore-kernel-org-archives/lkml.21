Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796415602;
	b=J11UEMwj3RgTFqd2h2qovLg1uHatWxNeHenJWdaHrl9c+9alAxZ/+Y/MenTKFmiakm5F
	 ei1Teu886jlY/5hyHVZah1VvXllGgu2OHk7b7ZnZroU1f/cgMfloZnf3zTzt8lAe5s4TX
	 adfBXmC4sOb+Jj4eP5/FBAZGTeVXscgyoDy3cP1/Dj7oSwsE8foQpChFS8JzXrA6vIoS+
	 sv+eok05oyiiaqzB6PN9lODjQLvZFdJoHP1dtKdI2ESlRX7Ni7SbTtu8ONcUcMRXRpdTp
	 DXP+C8f5i7AqFw96dX7k7Gm+DKjGSFauf1RYjMFVT0xWqnd5q6ytsmzZ2CN98hgr9Rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796415602;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 DKIM-Signature:Received:X-SMTP-Authentication:X-SMTP-Authentication:
	 From:To:Cc:Subject:Date:Message-ID:Content-Transfer-Encoding;
	bh=fgjG+mUPq+LKv0mzib/YoaeGTfcj0baaolyX+M6Pffs=;
	b=Qx0JupYReNJdQyz9U3ifg+cPlid8BX/xa0xkg1yYkVZuy76KxvRUTbpBvFK5OLaXBKuL
	 y2Kn4e1fp6To9PeONEEr/XRpbpv318RfhFeLPVgBCfcAZPdzx+5ZId7wOReg9tBrf21E3
	 MuJdz+ONxIKAMk0Ay1BIfdS32N0EKWxj4ZYBcWWGF0i1+Ckq4F0V7zO4DPvqEngRLlvZh
	 WZbZdcHlLzJjY3gtIpxca12Kw+TNUAeaStSMDK9+YO75qU5XT2edKcOpsm25KxiL6NNY4
	 RkEUXWbzP+PPb9GRgJ1u863jgEhTD9VMKyf/yxHlxn5IKAefDN9t0YbpyBp6UXA9PjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arista.com;
	spf=pass smtp.mailfrom=arista.com;
	dkim=pass header.d=arista.com header.i=@arista.com header.a=rsa-sha256 header.s=Arista-A header.b=BMezjAGQ;
	arc=none smtp.remote-ip=209.85.216.98
Received: from mail-pj1-f98.google.com (mail-pj1-f98.google.com [209.85.216.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECADA606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 20:20:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECADA606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=arista.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arista.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=arista.com header.i=@arista.com header.a=rsa-sha256 header.s=Arista-A header.b=BMezjAGQ
Received: by mail-pj1-f98.google.com with SMTP id 98e67ed59e1d1-3b4a93d0814so714181a91.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 12:20:01 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796415601; x=1797020401;
        h=content-transfer-encoding:message-id:date:subject:cc:to:from
         :dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fgjG+mUPq+LKv0mzib/YoaeGTfcj0baaolyX+M6Pffs=;
        b=0JioGVk1HBtvwrKDHs/L5pnsCx37NQQ7zdao3+c5VcH4K2G1BRDCB6dkiGXreUqxCS
         kxtQYMPbzvfiJTk3ypmTiOH3e81gUbWP3vA5mDlj/KYk7QgsRfS0v3h2p6j+OdIL/4w7
         nugE7FqzMHkr26jdePB/zMwnTY5fWd1/yiYKdnRQbdbZ8WRuxKlnC+bmJvqaYTZYsqZL
         VuIs9j8aioutz/bhERp4/B4suURsLU1ZfM912kqPw3nPWIg0lAqs5rmHxmmyUvVA254P
         6lgDeUNZemWZurRUQXxOO/xA+NkDKhTpU/PRN2G4fjaWiZT6bIms0A7p4QJN/0uW3DUb
         gJZw==
X-Forwarded-Encrypted: i=1; AL+hErGPntD/6sJKl71t1jYJlfK2Ub13NqTWvEquwbh140/MqP/pAMYioaKkgZ/r8LK0WYOonRN3Ho45nRTW9Lo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFHXepOrwQKe2/y0GWoFh16MjdShdy/pG+FaCzfEwi8yA1CPbzb
	/SEIEeEbcy9RQ9YC1f3JeSSl3TVyIdDiiiLh60mG6KIm/8wyrArP9sTd33h5oAsnnQF4qmRpW/t
	pKIjAa3e6n6NeMTqq32upv5zLZkRFTAzh/g==
X-Gm-Gg: AZFdTZdKdkAd8Il0zEMyu674SC7MhTP+0vYkz84LxaG2NujEbQwKu3qE0cYYQCRPfoF
	O0mg6A5eavs+QhWgAYRJISNIeXYmhWC4WboctJxFvwojMKcYTMBHFoI42jIwvOpoJWQFsaRq/hW
	aXV9mjCCTrap8P2Ymgj7CnUX/mmdusC/kkONE7AhL9srRPhjELopRpSrEku98WCodVKbwtzS6bF
	sod7YKMlqxVrDrbZjgbRhMBRBpt6HfKziZxaPN9f6nysawjnooWOcYF8dBbBGJXXiXCPDDpI+iW
	Vx1V5c//epuZERDyt/24V6cFgWIYTLg0LrPRK6xQ1F4+DO25xkGzc9hQs0m7pc89iZEZXllT+8M
	GJ+XU0lSEhjHhU9lRCixTdR1i/oMiNTtW9g==
X-Received: by 2002:a17:90b:3c06:b0:3ae:521e:767f with SMTP id 98e67ed59e1d1-3b5e066a4acmr2363690a91.36.1796415601115;
        Fri, 04 Dec 2026 12:20:01 -0800 (PST)
Received: from smtp.aristanetworks.com (mx1.aristanetworks.com. [74.123.28.25])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b5c7cdc65asm4343999a91.7.2026.12.04.12.20.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 12:20:01 -0800 (PST)
X-Relaying-Domain: arista.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arista.com;
	s=Arista-A; t=1796415600;
	bh=fgjG+mUPq+LKv0mzib/YoaeGTfcj0baaolyX+M6Pffs=;
	h=From:To:Cc:Subject:Date:From;
	b=BMezjAGQCbKmsHSpPQ5CUr3wOGOeFb+ufBSmh8dn9z/p9XdICmW8emtIAdrKbKG6m
	 A6WOt8P3CBkz4QIL8OK/xYbY0fTrZEWtXjh4BEWSlpE4kqTosFtAKuHU4hj8lEI8OB
	 ZN8U+jFCwJpIwcjG39AhbZwy7fBjfoO+jDkC7zZku2IUmff2URrM/OQgCJ1cQlcllF
	 Lj/3e9CvFdzc1J6VZ+5VMJD5L9Tw0DgW2yi47XpwhtGmoXQZyJ2/GPzvGQMtlIm4fh
	 L+mxkxb53N+s1Qpt8UyQmAUFkk9AorLseY8IMdY2Rox0RVxoLLsCLNUl1DGvMivxKN
	 zaYzKgrbbQGrQ==
Received: from kevmitch-g-eos-trunk-kernel7-2026-11-23.sjc.aristanetworks.com (dhcp-244-138-19.sjc.aristanetworks.com [10.244.138.19])
	by smtp.aristanetworks.com (Postfix) with ESMTP id 5CE48100523;
	Fri,  4 Dec 2026 20:20:00 +0000 (UTC)
X-SMTP-Authentication: Allow-List-permitted
X-SMTP-Authentication: Allow-List-permitted
From: Kevin Mitchell <kevmitch@arista.com>
To: Tejun Heo <tj@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Chengming Zhou <zhouchengming@bytedance.com>,
	Kevin Mitchell <kevmitch@arista.com>,
	stable@vger.kernel.org,
	driver-core@lists.linux.dev (open list:KERNFS),
	linux-kernel@vger.kernel.org (open list)
Subject: [PATCH v3 RESEND] kernfs: fix race to increment for nr_mmapped in kernfs_fop_mmap()
Date: Fri,  4 Dec 2026 12:18:19 -0800
Message-ID: <20261204201816.236782-4-kevmitch@arista.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

Counts of files to be released (nr_to_release) and mmapped (nr_mmapped)
files were added to kernfs_open_node in commit bdb2fd7fc56e ("kernfs:
Skip kernfs_drain_open_files() more aggressively") to optimize
kernfs_drain_open_files(). A WARN_ON_ONCE sanity check was also added in
kernfs_drain_open_files() to ensure that these counters were brought to
zero once all files had been drained.

Modifications to these counters were protected by kernfs_open_file_mutex
everywhere except for in kernfs_fop_mmap(). This caused a race condition
where some nr_mmapped increments could get overwritten even while the
correct number of kernfs_open_files with mmapped == true were present in
the kernfs_open_node's files list. Consequently, the iteration in
kernfs_drain_open_files() would underflow nr_mmapped and the WARNING
would fire.

To fix this, acquire kernfs_open_file_mutex around nr_mmapped updates in
kernfs_fop_mmap.

The nesting of->mutex -> kernfs_open_file_mutex is safe as
kernfs_open_file_mutex is acquired last avoiding the possible cycles
highlighted in commit f83f3c515654 ("kernfs: fix locking around
kernfs_ops->release() callback").

Fixes: bdb2fd7fc56e ("kernfs: Skip kernfs_drain_open_files() more aggressively")
Cc: stable@vger.kernel.org
Signed-off-by: Kevin Mitchell <kevmitch@arista.com>
---
Resending rebased on driver-core linus at v7.4-rc3 and no functional changes.
- Link to v3: https://lore.kernel.org/all/20260731190850.235909-2-kevmitch@arista.com

Changes in v3:
- Remove stray linebreak and cc stable.
- Link to v1: https://lore.kernel.org/all/20251119191758.612694-2-kevmitch@arista.com
- Link to v2: https://lore.kernel.org/all/20260731010914.233067-2-kevmitch@arista.com
 fs/kernfs/file.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/fs/kernfs/file.c b/fs/kernfs/file.c
index cca9f83fc..bba59d4e7 100644
--- a/fs/kernfs/file.c
+++ b/fs/kernfs/file.c
@@ -495,8 +495,11 @@ static int kernfs_fop_mmap(struct file *file, struct vm_area_struct *vma)
 
 	rc = 0;
 	if (!of->mmapped) {
-		of->mmapped = true;
+		struct mutex *mutex = kernfs_open_file_mutex_lock(of->kn);
+
 		of_on(of)->nr_mmapped++;
+		mutex_unlock(mutex);
+		of->mmapped = true;
 		of->vm_ops = vma->vm_ops;
 	}
 	vma->vm_ops = &kernfs_vm_ops;

base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
-- 
2.51.0

