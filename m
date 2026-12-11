Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796971681;
	b=leWhHHp4C5tOricEZPY4BKiWgKLRBVx6J/T/5VOuHO/A/fSPR7rWGFxnnuFQzCiabTYC
	 xWi01QitFo+EyqTLrsrzL7B5q1BuhCstkiYepLnsVGN5K2q7akqHH5+J1Q3RU/pS1lDzP
	 QU/iKAyPolsalAfpFxPV8IZ25ThTYgxwMjN6mRS1+UfQ+C5U3FBZrv35Hc2IKx1eDYvqg
	 f+Zf5VTunfkutTUGO2OY721sV+JE1A9Wa+awIFvilHcBLpT+FqZ35S1OX+afmmcDuX8Y0
	 HjCGXAZzsWH7YxXKGK1nHN8ZU6k3uNxcKAqzupauQbARpMGbLMzqczv7KRdNmA0CpiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796971681;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NewlQpmH7etVfNNcL9jKsArmni+EBHxJsLkCtMjkT8E=;
	b=bDNcTExxrA44K1/DbSWqt2GkKQXwhXQZGuswxthzlsLhkAPHe3z+obRCWoPXXnZcyc+v
	 xxdl8TGlop3hmPPF1gO9/0ZpCiSXUuF4Mu0nZF9XMIgSjRv2kg1L9OpV67YyjM4OHqgnK
	 CUvUO4pxp368IgtAlG56QYu/sJRNT5s7Mq1VZ2pNAdfgF8ogh7DOONHF6Fef8bOuwfRs5
	 AXf9LxlmeOHQd5P7+yfxnIUjb5TQNcF9rM0tm6oVEPOplswVBDBrwbnedqoV5705W2ZEK
	 PUA4w2Jag8UV0YgwIKxebaD/U1BQynRZ5wirNiEyxx0nafnay1QOEkm8olyggaY8o1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n2X+wsB1;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A231606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:48:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A231606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n2X+wsB1
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-ce1525052a1so152257a12.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 22:48:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796971680; x=1797576480; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NewlQpmH7etVfNNcL9jKsArmni+EBHxJsLkCtMjkT8E=;
        b=n2X+wsB1UhHMftJQKAYXh7hDpl7r23G+K+38kfu02yZI4JtXSsL+sHgofVGe0cN0KB
         YJf25oz+PHzPcXZXxgvCvlxsUcGmOoO6BxL8Uq7aySaM5mjXfy6s7i2x9LCm2uK4nfS7
         7wixQzD0mCGUwLMkdJ2/7OqKgr/lWSwav7Ib+JJD47F0f0uE+JEhLFDiX2XPXAbMZ3Ul
         0XD54RAZ7dCYhYTNZgLg/nrJik03WZdmJOgS2tHbbK/3SVLy7DsPyJ/R3qCRrxcbdgq+
         B7tvzy1DMHHgFM4mfkxwireP7zTsvm3QwK8anTZwdLLI6H1KCbtdM24cUCIFocYyNvxf
         5+KQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796971680; x=1797576480;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NewlQpmH7etVfNNcL9jKsArmni+EBHxJsLkCtMjkT8E=;
        b=CLE0sZvYZZFeLU9AavetoWaZMf2fi+w8XPuRpNxXD8XgJvOE3iXwRygOPwX/5S+E6d
         sKdOWLcCXxZ2oxGftG7+OIiaUm7W08VxdGTT9ERuWmOKvS385u9h0gahLmAwoc2fFK63
         YiV0i9GlYvnteNCNvS/2mb0FuV5aS3t8cI4HjMYy42dYWr2SanEbKhN5Trz0WNBc77RN
         LfLGUWmWNr5cGYMHP/gy7UtQeMwT+CfkfWQ8LuhvsFWcAWGzJB5iDOQSF5M1RrzOjEJe
         nHIt+19U/FyQGTaPunKgpqx4ihPAeTl/6MaxAg0whGuCzfNjRdyRlFcYNyIcjSReIvpw
         8hiA==
X-Forwarded-Encrypted: i=1; AL+hErE7yqX5GhWXOZ76OEjdQQm018sfCw9yo/vrwJsjpJOKlnvg3BV24AYqXlaNmiklDg4vKu/oiGaz23RQrZY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFduDPDlUbgqRInLwTuBqEjqCkemQw5wyrrGGdqB++kAxncdgNL
	PojhQFFFy3kGamgJ8wPKMSDKu5huUedZlqOUfvN8OTccTYVPXlBbU9kT
X-Gm-Gg: AZFdTZesVpXKB9Jjn8Cop2LwV6b29hdu/xLO72pCwMePukJuS1qfEZJVc4fTqr+bc0z
	gmb7ApGZiWmvILkB8BuBhQHdf7O4W1sbpmStMf+naU7qfieUiqQexhnCBYIsZfnD71YAFNv4X3C
	Bc3/uEySCMi5Qk1yPdElQNE6uxOHvqCSnf4fVP5a2mCoJX2hEZa9o0gS+6PPiYhErknBZvS+C67
	zmVCyBKVFwJZLnQ4tW9SQ9cUmJ+md2rMYrEhskU7d75VwHsMghcgUxRxcFd5DtPN+8MoBCqGSrx
	aJcDSQoiRlLEix1cqLOlAVjtqysO4mwKLcf4PhnWxmBZEiLbt3588+qEhxvEey6B/t9BtaLlzQK
	V1QLNdAoL7baYRbHNgS1uaTJ57gDdL5SP9TO8dlhUpOCYEIaP7Batt8eiPS6anZwwmTkre4qu+k
	+vTso5tkGoC/pmM5f3IbfXy3D/2THwXIHowPckU1/WEJdhGKVlKvLoESieZgjURrqVMcLnu7dk9
	biLXqnTdq5zusUyeGk23k8wQai07T/qmaUTq2JZVMqZ2es5UwVsTJotPNNaiDuePJ3+kI8CjLQw
	yOQG4zuDKGHMD/lO3lP5SvJrLqoDeWcRKu3SXjIWzVyI
X-Received: by 2002:a17:90b:1c02:b0:3b4:c0a:9b01 with SMTP id 98e67ed59e1d1-3b8ba80574amr1119369a91.35.1796971679774;
        Thu, 10 Dec 2026 22:47:59 -0800 (PST)
Received: from localhost.localdomain ([240e:b8f:1df9:a600:c693:b19f:ada0:748])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8c6ce177esm942095a91.13.2026.12.10.22.47.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 22:47:59 -0800 (PST)
From: Vernon Yang <vernon2gm@gmail.com>
To: david@kernel.org,
	akpm@linux-foundation.org,
	muchun.song@linux.dev,
	osalvador@suse.de,
	manfred@colorfullife.com,
	dave@stgolabs.net,
	nao.horiguchi@gmail.com,
	hannes@cmpxchg.org
Cc: linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Vernon Yang <yanglincheng@kylinos.cn>
Subject: [PATCH v3] ipc/shm: fix SHM_HUGETLB size overflow in newseg()
Date: Fri, 11 Dec 2026 14:47:48 +0800
Message-ID: <20261211064748.759170-1-vernon2gm@gmail.com>
X-Mailer: git-send-email 2.56.0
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

From: Vernon Yang <yanglincheng@kylinos.cn>

Two missing size overflow checks on the SHM_HUGETLB path in newseg()
allow shmget() to create invalid shared memory segments:

1. hugesize = ALIGN(size, huge_page_size(hs)) can wrap to 0 when
   huge_page_size(hs) > 16 MiB (e.g. 1 GiB) and size is near SHMMAX.
   This creates an unattachable segment backed by a 0-byte inode with
   no reserved hugepages while charging ns->shm_tot.

2. hugesize is passed to hugetlb_file_setup() and assigned to signed
   loff_t inode->i_size without checking MAX_LFS_FILESIZE. With
   SHM_NORESERVE and hugesize > LLONG_MAX, hugetlb_reserve_pages()
   succeeds and leaves an inode with a negative i_size.

So check for ALIGN() wraparound and (u64)hugesize > MAX_LFS_FILESIZE in
newseg(), returning -EINVAL for both.

Fixes: af73e4d9506d ("hugetlbfs: fix mmap failure in unaligned size request")
Closes: https://sashiko.dev/#/bug/linux-839d5886-6759-40eb-860b-64bf7599f112
Signed-off-by: Vernon Yang <yanglincheng@kylinos.cn>
---
Changes in v3:
- Remove Cc: stable@vger.kernel.org
- Add comment for first check
- https://lore.kernel.org/linux-mm/20261210150743.613959-1-vernon2gm@gmail.com/
Changes in v2:
- Move the MAX_LFS_FILESIZE check from hugetlb_file_setup() into newseg()
  so oversized MAP_ANONYMOUS | MAP_HUGETLB mmap() calls preserve their
  existing error codes (e.g., -ENOMEM instead of -EINVAL on 64-bit).
- Cast hugesize to u64 before comparing against MAX_LFS_FILESIZE to avoid
  a -Wtautological-constant-out-of-range-compare warning on 32-bit W=1
  builds.
- https://lore.kernel.org/all/20261208130536.291507-1-vernon2gm@gmail.com/

 ipc/shm.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/ipc/shm.c b/ipc/shm.c
index 83ac223352ba..f7c2f4982561 100644
--- a/ipc/shm.c
+++ b/ipc/shm.c
@@ -748,6 +748,11 @@ static int newseg(struct ipc_namespace *ns, struct ipc_params *params)
 			goto no_file;
 		}
 		hugesize = ALIGN(size, huge_page_size(hs));
+		/* First check catches ALIGN() wraparound to 0 */
+		if (hugesize < size || (u64)hugesize > MAX_LFS_FILESIZE) {
+			error = -EINVAL;
+			goto no_file;
+		}

 		/* hugetlb_file_setup applies strict accounting */
 		if (has_no_reserve)
--
2.56.0

