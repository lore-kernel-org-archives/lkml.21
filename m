Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796170729;
	b=Beqj0jFYpNSdzLytsUzCXKUAaX3gIUy19zwbcpsmbejwzApRGY+Ofb75mAIuCIvDsY5v
	 iWaYZ3woKQCTj680M/SXTcHnwER61Nlrq7umW+hMTyE/njSpxHFDMgvEUiY8ZGCtJSUEe
	 uRb2IcCBEw/k3jy6vC3+62Dy5ogdj05MVbhiOd3VQftzg5rS8/VCqMgD/0koQmQq1LYEU
	 D4dV7JObfZr7aA102yEg5VCpd31EBrHh48zC9EnOpwQvnF5DdkABkUv2DjFmkq0x4NF3c
	 76hfnRq4tNOKUgSikq+CuPCKkDz6Tt7bloi4UYk+AltsxSyOgghDbq6XyJZ5436Dz4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796170729;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Zjppr8edwMgUNYoTPhyKUuuSg9kFmKWkAKGEqQ2bgY4=;
	b=tZ40hM7ry4207Yr6MvSXnuP/2BUMrrkbs4SR6oI9FHLIS6nT+czzKiWQM8ItoSevEmap
	 DxzrPIORkkvMfo9fQP9LT1K6//wGHnuXfCzO4PIicNsafesiY59OxvGQ1RlxMee/d4lBc
	 eW3LPi1AeKWacIbPTXvUSFTWpt1G+01ZlAXnr7Ku5tqSPSBYGd73AvvBf6OYzcEab44cA
	 S/258pUNx4pRzpp12MF93a4OKxxwDk1vgSvAy6IXbebPEoaFHwflKONqhgaQA141MboAA
	 quV7ZPjVntQRqz3gii6s+Szvtv66KgS7Cc1E0WEMnqOtbefqbZpD/3sxCgSx9JFaMdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E9Ch60jo;
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B025606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 00:18:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B025606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E9Ch60jo
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-949664ee41cso1268733885a.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 16:18:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796170728; x=1796775528; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Zjppr8edwMgUNYoTPhyKUuuSg9kFmKWkAKGEqQ2bgY4=;
        b=E9Ch60joQoT3CKCyEyd5qRtcZ3MlASHZc+O1q5EqLjQpOlu+HBX0FndxiEexvXeA57
         B8l4hc7Kq7gtOkuLx0rxW8qZp7W9haSlfyX4W6AKqkn8wr30nq7e/xG/uvN5bEmudlvR
         PVwFs89LmKgWxKwva6lBQIwkAPSYGm4NNTm2R6UkfPpW7lVXJQwYBygo/5FpDLMfA+Gk
         tjXX03mqTWVMHKWtHFfByEsrJ/KuewhrpOVrq6oOPe50cP6Bx3QbyL87i4IAIideepip
         ACkiXTokvXN1DtPFcuoqvkX0wYzIgW4Nil2RKtZ8Y8MEm5QiLlfo+/rfEICPpe34SNUi
         KPNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796170728; x=1796775528;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zjppr8edwMgUNYoTPhyKUuuSg9kFmKWkAKGEqQ2bgY4=;
        b=rvmkOcSfGUp7I4gCj/1qnrjlBHWzfxqgueGqO5UmX9J7uuufrYB+/+WX9ohwHu8JcW
         F4WPTKqIlMSan+A5ZHJ/9xqtAO6knyXAJ9Si5T9YAUzP6RKeK0SykoaFL/eqlyzNOj7q
         2azkJUFEJ0HhjJux5xEDhorBFLi15/iGdx2i89M/umI9Sl/9ypfXdNXpMxhiKQyEFaiQ
         r7U2ggnEAXnN1jk6kXdtJDwpj1sWB4iAv+TgxoK5JaYKHcYNm7i0N1Bsyx4D0cDQ6Mlf
         qYFeERrpnivijYkd40yiq9vuVgr+YZ+/NVTkSZJy9+idjxeTbY7f0sRgdYPkORtxvcon
         Ku7Q==
X-Forwarded-Encrypted: i=1; AL+hErGpDqUVfOuDkGLQEvFXGrqbZecIQCoXb33FDU+OsU5QzpdWaVkK++VqFXO4xAh9I0IYpbDbNaYEISkXZMY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9xCdM+kEfSJWroO2PTHT9jb5mNR3N66/0nCqlsykH8qce5kvgE
	R98aGFEY+bKo893NbY+KiYtnfXBWQ3Yrb2BF4JY4l3kQEd8NnzkECs9v7MJQGsE8
X-Gm-Gg: AZFdTZf0TXyyO0ETF1zoQiMYGkKFTJd0dKEc74xUK0W6HwXTM7EZqh90ngN0WKOV/Xf
	nU+011hRUvaiU5/Tn56ZNPTm/4kkAY/2byRcm1fY1GRMRQuYu3Cl5nCpK4YacartR1kRPMDjE14
	c3alhkX9VyAUpLs/HsYr5gt++tk1tlO54D3MarbufewWy9T4f6zdDt4biT/QobRJggqWrNYDOyE
	Nkj+XYFxZ74TwBk4czZ52MOb+TNT4J7iAdQK86NK12suf0FpCqmCZBZ4h/1MgkSQierJM0+JnUN
	1EgkUESTT7hcgFwKmdt0Mu7n4RuVXmO0kUyv2lTDZqyU/FoC3ijilJxSBtqORe8d0hmfolFzO4Y
	1OBQF9g3ZgMgjbRjtTlBIUO6lCVWE+a1p6rzyid/u4xh1tcDbMUOmaNcb4SZX6tU5Rd5bI0x7Fu
	AEQfMMRileGNOK1H89U14H1xnr6Jh2bqfHvNCWDdT/j/leWnZ/E3jRCDXtWOCpY0zdcxM6sCVD3
	l8SvOG8fI+pi1CimxtD9xipinRZ5LD9/F03UdoYMHqJvshsKqa7fiDiE7+GtyeqR4dVwYb+5fo5
	QfQXh4Flu+cvD4Oh/HpmbiRJSZI4WnfzSr5q+QsedfkCvTnOiEPEds1ZumZDoy7YFWuDgiCy7zJ
	Cx3eMhOe2AATWnxQ+uAvNaLpoI0Iq1heau2bG5A==
X-Received: by 2002:a05:620a:450e:b0:947:b201:fadb with SMTP id af79cd13be357-949ba9b7434mr7642657885a.29.1796170728148;
        Tue, 01 Dec 2026 16:18:48 -0800 (PST)
Received: from FKXX2DL94F.bytedance.net ([72.29.204.230])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb3f2de5sm2928490085a.29.2026.12.01.16.18.46
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 01 Dec 2026 16:18:47 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Hugh Dickins <hughd@google.com>,
	David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>,
	Gregory Price <gourry@gourry.net>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Yifan Feng <evanfengff@gmail.com>
Subject: [PATCH v2] tmpfs: escape the space in the mpol mount option
Date: Tue,  1 Dec 2026 16:18:43 -0800
Message-Id: <20261202001843.71256-1-evanfengff@gmail.com>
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

The policy names "weighted interleave" and "prefer (many)" contain a
space, and shmem_show_mpol() prints the name as it is.  Readers of
/proc/mounts take the space as the end of the options field, so
mount(8) reads back mpol=prefer and an unrelated remount replaces the
policy:

  # mount -t tmpfs -o 'mpol=prefer (many):0-1' none /mnt
  # grep /mnt /proc/mounts
  none /mnt tmpfs rw,relatime,inode64,mpol=prefer (many):0-1 0 0
  # mount -o remount,size=128M /mnt
  # grep /mnt /proc/mounts
  none /mnt tmpfs rw,relatime,size=131072k,inode64,mpol=local 0 0

With "weighted interleave" the same remount fails with EINVAL.

Escape the value like the other fields of the line, so that the space
is printed as \040.  The mount above is then shown as

  none /mnt tmpfs rw,relatime,inode64,mpol=prefer\040(many):0-1 0 0

and keeps its policy over the remount.

Fixes: b27abaccf8e8 ("mm/mempolicy: add MPOL_PREFERRED_MANY for multiple preferred nodes")
Signed-off-by: Yifan Feng <evanfengff@gmail.com>
---
v2: the changelog shows the /proc/mounts lines before and with the patch, as asked by Andrew Morton. No code change.
v1: https://lore.kernel.org/r/20261128233747.60722-1-evanfengff@gmail.com

Tested in a 2-node NUMA QEMU guest with util-linux 2.33.1: findmnt and getmntent() show the whole policy, both remounts keep it, and the options read from /proc/mounts mount again to an identical line.
Found and written with the help of an AI coding assistant.

 mm/shmem.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/mm/shmem.c b/mm/shmem.c
index a5713109c843..75f0223084a7 100644
--- a/mm/shmem.c
+++ b/mm/shmem.c
@@ -2045,7 +2045,8 @@ static void shmem_show_mpol(struct seq_file *seq, struct mempolicy *mpol)
 
 	mpol_to_str(buffer, sizeof(buffer), mpol);
 
-	seq_printf(seq, ",mpol=%s", buffer);
+	seq_puts(seq, ",mpol=");
+	seq_escape(seq, buffer, " \t\n\\");
 }
 
 static struct mempolicy *shmem_get_sbmpol(struct shmem_sb_info *sbinfo)

base-commit: 822ba3a89c7896b26e4beb70e2ebffb881924dfe
-- 
2.39.3 (Apple Git-146)

