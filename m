Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617403;
	b=NiHTv9ZX9Edc4rm+AoraMQZxf9eR4YL5dblwqh6s2sx4LcptwLfCw0OaTxIzvlN2Lb0n
	 wVVE2obK6SE+paespxQbf+ToSoHeDiV7S8i5KEB6Cc8QbI9T7y0z6s64PTDV/P84OEd4X
	 LEp9l+zK/inT/9P8Gl4AmOD8UeTLFHWr5OAAInoL0jnv3gJjY66/E9Tv+QsCBecCt6859
	 F+u15dfDEjnPCH4UUcqQumiQ7dFkLLCuohjFoP+q+MJQZQGlr4bmHhYLAy9xNOzr/epeQ
	 U7mheRXdVnrj953m/C57LhHv0WGUZzbYZBCym3TTgX1vRIjc47jotfj9ZoFX4Kjn/7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617403;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HNpR4cQ+SfalxcmjI7xYwdzjilhLMfo25QZpyApIBjA=;
	b=czV6Y5J1MGig9kI/R1z+htEDpkjVijbNxFKEGTN8VU5hSB3jreAM4n8lc224jTZF5EEz
	 IihGWFyiLvRn40ZJH3pGFdE/SoAZvUs1iPrMaG0VGTtACROBpMH7HcNfeiOEEmmBZjdkl
	 1nPbESVmvEmXF9+nEBS/UrsmOmT440jtqhl3E5jVC6UpC3l3t2bmlfTEiYf1kdboQjEoT
	 +5obz7xNOIAWe+kbfUwbajg6LPTvAD8oC1VPfOgv8Io7ZTmH9Ov87ioITvTnMgFOB1v6Q
	 ljJNRf3PmWkol0BZl/KsvYGTQ1kbPsQ/knXd592jAtlD0kO4zYX3LLCL+a/6syhSGBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="vRdf22Y/";
	arc=none smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27BDD606A338
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 18:10:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27BDD606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vRdf22Y/
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-55eafee7931so30810791cf.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:10:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797617402; x=1798222202; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HNpR4cQ+SfalxcmjI7xYwdzjilhLMfo25QZpyApIBjA=;
        b=vRdf22Y/VIoNVZszBBdsKgrSN/TnLGxd7PW1b1iqtGVt+Kyb+iqBH3eufbSz/wdITj
         xrUa1iEn1ZsaRsr60yRdaGA/n2RO+hB7zaCtdG5UB0wJD6HPkTptzeZ2InCbiFctwnsD
         mn+Yt4G3xD5K3Y4iaKRL/lkAM7L+NFIWacbgZfCN1mkvui3zmzQ3fng28IOJQN4YXnFX
         L9BXyU5Y/UPfBjW47kr5l5FynQYiuYZc+J77ZJ3U8tmbsIpdr6oBhJJXB9ZGQpwN88Ky
         9NdB9AogNNaPOJnwTTXKH85maqSGGIXf3A/ATDOURwhAAyWAeuphAiY91VPtT7rmLc+k
         h9fQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797617402; x=1798222202;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HNpR4cQ+SfalxcmjI7xYwdzjilhLMfo25QZpyApIBjA=;
        b=l3gJuIdNENUQqBZ3/Si2sx3XNSkclTKVwD+vw1BzS0xvzeezpbbBpB1zjSTVihM6Uc
         yQSLFkBpGk0UchtbPaqlYZEiZEXIMoktYzrqSamAPkIq/fmTvD9ZfF7QUrg2IUw5oPQb
         PpSXHxVmNL+jWgMwdYc1R3zMwT6Cvixhvqfu5hVOK8vy1/xYrgSAqeEMAZpenSwL2t8s
         0rZeEaEX64EpbmaJAjx/jsZllKy2EXE2zc682NPegLvEeHEbN+YQyXJfDx7/mzR0GpSs
         E0V47XFEGmIUT+KjBxxT6o4eohf0ralnnD6csKj4vDeXr9U6go1PRDNYwpj3xva3XlHM
         jusA==
X-Forwarded-Encrypted: i=1; AL+hErEaVB2bCt8vA0MrWONAAsItGl8r2Nmh9tAWWhzgMWjpM0Mv1Lf7IKwVCwdRMKDbNrVe1/ZRRNzWyAFioLI=@vger.kernel.org
X-Gm-Message-State: AB4q+uH62yTPXG0QUSsl+9Qjjk2rN+CU7mu+jM/0/PDsn0n2vJmQ/DvV
	D/+relG+590B+l1aBXxFQ561BpnAkTaXqp6H3P9frKs+a98hPIJpbM1G
X-Gm-Gg: AZFdTZeektzqZpk1c4S31KCLC+By4g0QEd4oUnZJr8cEnqjcW6InrFRVRPhIaEK9g4b
	+pOEewHcWw5dV779xxA7Cz7oRBizDD9dJV97YrXIrCZFmmFLECpWpPzh3uDPHEWHfJb0uyztj4x
	Mh/3lOhxY4L+eN9eE5hiDIhgCW9iMgHqjKAJyBq8FcMcc4hVcMdn4SZ+6gLssngkAcFvfH+26Ez
	U16G7oOU5hmxAb0tlghtha3imVk7MFlArF/EijvZ2CrDKlEO+bFZhPq679Ymy7KpFU2jmp389OZ
	gJBwHyzUsaBv1WZdh9Ol/L87+DG2wo7InFWGUOEifPR02/ytGA9/ihvRo/+YSbCrljBABSoI1Oy
	vaGC8eLUzo7sbSWCf4JXigVCeZ2GtqYlM44ABJHp7mv2b3Cp3CpFwrgWHMeR02MUnLHkkCrzYKW
	6ut4GCc0yTdbR3/oYLPF7Ow5RFrruy0NjJNIfa6IXLOhCq3WHOfisRJrodUBSP2hXg+houojMC6
	a0B/BmPYMUuaZDrlZOj0wi4R8lHtDvSX2jr8EOTiorWgL3qZyFNrSvwEzgUuaRYuTDNoX4XKGvm
	lC9pFUMQZnoNPEBbYZLbhCWl2e1zbz57f4IOGXpMROCIVGYhIuNVl14ROdrIyadRRsBdwTTE2PY
	eVS1SRASlkb51OBV4mhdpipDySw==
X-Received: by 2002:a05:622a:413:b0:560:2e99:1d92 with SMTP id d75a77b69052e-560508e452bmr117358141cf.1.1797617402178;
        Fri, 18 Dec 2026 10:10:02 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e09cb26sm75726571cf.13.2026.12.18.10.10.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:10:01 -0800 (PST)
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
Subject: [PATCH 4/6] ext2: reject directory growth beyond 32-bit size limit
Date: Fri, 18 Dec 2026 21:09:44 +0300
Message-ID: <20261218180946.77-5-ndokutovich@gmail.com>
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

ext2 directory inodes store i_size in the 32-bit raw_inode->i_size
field; the high 32 bits (i_size_high) are only used for regular files.
Growing a directory to 4 GiB sets the in-memory i_size to 4 GiB, but
writing the inode back stores zero and the directory appears empty after
eviction or remount.

This is already reachable on 64-bit kernels, and on 32-bit kernels with
page-sized blocks.  The fixed directory page arithmetic also lets 32-bit
kernels with sub-page blocks grow a directory up to 4 GiB.  Refuse to
append a new chunk when it would make the directory size exceed U32_MAX
and return -ENOSPC.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 fs/ext2/dir.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/ext2/dir.c b/fs/ext2/dir.c
index 7bb97035a895..a20522ade0b3 100644
--- a/fs/ext2/dir.c
+++ b/fs/ext2/dir.c
@@ -511,6 +511,10 @@ int ext2_add_link (struct dentry *dentry, struct inode *inode)
 		kaddr += folio_size(folio) - reclen;
 		while ((char *)de <= kaddr) {
 			if ((char *)de == dir_end) {
+				if (dir->i_size + chunk_size > U32_MAX) {
+					err = -ENOSPC;
+					goto out_unlock;
+				}
 				/* We hit i_size */
 				name_len = 0;
 				rec_len = chunk_size;
-- 
2.43.0

