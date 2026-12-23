Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798066292;
	b=YvcEx759VZ4iAao7Q1OYtxKpdmBrTpFl6C2TtcEfCltAClQbRaodxDGhVcsNBWCQtoTv
	 1ddnR11WPWj0sWjegHfYQeZ4l1bUaRl0vdgrSf4fq1RQR7V7nbAAdU3ad2o/2q0kLYc8X
	 MLArijNT4Nk61L9AbWMZ1AQzY4JG34fYq1ETVX6vXOylqbqP7wcusTrL0wjTAKfJephSM
	 Kv/yJW/SQYeU4WT16rf61FfEUnbOF0+M4JMElGkej8vToR8jFCbbuq70rJ12OwidEeTVO
	 7iQVzX1owVUIAjCH8atNERYQHS4mpuH2Za2FqcaxLC2qjp2gaCJwAVQuwAZqNQ2SF+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798066292;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=q6GE/wBw4Vv4vBY53rnE4W3bKpu3YrhZyBxEDrDMBbg=;
	b=x/FsysVXuDWW8Z/sSyHR3Cdjo7AXL4yiqBAE63+1eiPWd+9ZzeYoA7dGPOiLnFdATB8m
	 DtYj7bmOK9X3gr6DZb+leBCqY9fYOZGqjIvpnYZZ6+4/4mt+5pWrObiOTK/QmSz47P9mR
	 dsCq8dZiIhKdFwOHoNHIAG1bypU1RePfkYTcQLGws9iwmO3cmXDUAvAp3FGgbwQ2/VLJ1
	 AFwtPbm8g/IS51QKrzPV0AUsfPyvwmofqM3JwqMcommArLdc/tVHtP+MzZQOMILA97cc7
	 P1AHgz6OrfwfZaL+WGniMXk9VnDVjeEfotuxb9D32A5KsnLpBi9iVaqNc3DhbmhCeLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GASEm0Yt;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9150C606A339
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 22:51:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9150C606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GASEm0Yt
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-95157d59e0cso243544685a.2
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 14:51:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798066289; x=1798671089; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q6GE/wBw4Vv4vBY53rnE4W3bKpu3YrhZyBxEDrDMBbg=;
        b=GASEm0YtYgADdy+GKiGOg3kJ4EW2LWxZQS8WU9ed4VotQaHsJj6Fq9g7LKhLLq+f19
         1eyPYiCC6G9Pr7E96OwTiPhJw0AYJGjzVQsvSwGpVZLYnIQflfOVzlrYMRvzWktNQU4/
         WFM+krkTmBd2FxF1gL4Ukb2iAcgjUgD36qy/Fpt2L6hgLZlN5+yr2+bHaD2VD7z7n7dH
         EiRAaon75HYbOELUorE8q/14Fpu7qrP5/coSNDgclzm3ugABzWQhjSU4bwxknsDzZ7qr
         tgCsvccbsy6/CtQJkNLHiH0Vv1L/k+a1E0K9Rryxk1WYgXd72yqgUdzv8wPbqHxFXjCB
         OvJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798066289; x=1798671089;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=q6GE/wBw4Vv4vBY53rnE4W3bKpu3YrhZyBxEDrDMBbg=;
        b=gkoOnHOAK474yYyaqQDp0sfZ/iVvEkT0x4VHo38c7lLlyfzNMvgmzMjwUoIleFHM/U
         IHfpXJAYl/ZbtV83rFFGDEPnFscKQEIZpGMNcNdPIUzMVJslelhFpm4WZvkgj1NFjRB/
         Tk/qcD0e1/vKNu4XPEIYWC8Kd9C0xgrgqCM83c7Zw7GjZRft/SZPPhqHfsTF8oUFIZOa
         dslknKw4yj3/TKTwd90oXZVssvIgq72F66svpTSsCj1XyupE/zudY7jS1tM8Cph8qHxQ
         2rY6ym+y2ds7zvSk7MA5ZYJ8fHbMlHakQwhlJn0WxvdK58dLXD6qi/0xLX3piO/nR6wv
         JArA==
X-Forwarded-Encrypted: i=1; AL+hErG8B+hKgom0r715KE3eRjWVzYUD11CxEEVammDM9mfKnS5xLuoDoMb9kQze88ejoI7h/08p74+L+oJ85Do=@vger.kernel.org
X-Gm-Message-State: AB4q+uHFCq29JVldhx0RQHMDROulaXWt9aahE3qOgPWhENdSAxfOQUn0
	g/VoZVeqKAq/bOPfszKuqXyWKtXY4Zq1WNKkzQRBbyaNFPwh+Tey/Yh3
X-Gm-Gg: AZFdTZeXsVyRD8xEiUJXickoaBiWu0yDRJEz9z+iPod+L72xv8cjUMxpmrUJErMcGNX
	lBQblbGAk2fMC/o4zFq0Irl390Q4RTPE7s6/8nzdbV0SUCCRhkcSAFHNurFg86aNsNOpGHJovY6
	65DMSHT8YiPZZd4/Eul8VoXYhfvnt8hqdXy2zr6l7DeO+NYrsbwaPS13G5SKqDjEKjzKGIyIR/U
	pTBEfq0sI2v/O6+aCYHTnZdkeLCu9xU3Z8Kow2v+W/NibnF/a7v81YzdHMHxyirKcH6xlgyY2ps
	Tko2NGbSZTxcUWT52tMRNEuH67BkvK70CxIhHYPylcmx0UjRfUBo+JqRymmY7jiaVztr88XVLrP
	3tYnU/m0irEOE1FTMzmJS6/aXV8ukUNbfepOtx4SW6CIIB/1ihU1LCQhQCnB2G7+3l99w1ttvkC
	+PLLGTqswd54Wfx7i3Rvj+hgrf0W6eMZGJAqJVFZP9+oBTd2sqUg3tq8cN5WpQRIQ7DnKSkDxOu
	aCycSA40cpzWll2UJhqfgoSxUZnMGNcpBkyYNgcTL978PjW+EdZ75gIyAq9JXx+mpRadNdx4Z3h
	UKpqSHhT8zYqzOCELv9xNH9GZEnaEvrtAf8w6rzVuwqtUzclZo3g5dxZJpcXyBCi94ORgAjlEOc
	/C1B9JnBtkt+vZ2nqNWNafl7cag==
X-Received: by 2002:a05:620a:4542:b0:939:5cd5:e243 with SMTP id af79cd13be357-95627842368mr1263202285a.6.1798066289586;
        Wed, 23 Dec 2026 14:51:29 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-95246e95293sm1132335185a.12.2026.12.23.14.51.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 14:51:29 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: jack@suse.cz,
	konishi.ryusuke@gmail.com,
	brauner@kernel.org,
	viro@zeniv.linux.org.uk,
	willy@infradead.org
Cc: linux-nilfs@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Nikolai Dokutovich <ndokutovich@gmail.com>
Subject: [PATCH v2 02/10] ufs: reject directory growth beyond max file size
Date: Thu, 24 Dec 2026 01:51:13 +0300
Message-ID: <20261223225121.304-3-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223225121.304-1-ndokutovich@gmail.com>
References: <20261223225121.304-1-ndokutovich@gmail.com>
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

ufs_add_link() appends a new chunk at dir_end without checking
s_maxbytes.  With the fixed dir_pages(), at MAX_LFS_FILESIZE on 32-bit
kernels dir_pages() returns ULONG_MAX, so the "for (n = 0; n <= npages;
n++)" loop can reach the page at EOF (n == npages) and append a chunk
there.  That extends i_size past the limit; on the next call dir_pages()
wraps to 0, so the grown directory is treated as empty.

Refuse to append a chunk when it would make the directory exceed
s_maxbytes and return -ENOSPC.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 fs/ufs/dir.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/ufs/dir.c b/fs/ufs/dir.c
index f23e607a3b2c..0d73fa9d3415 100644
--- a/fs/ufs/dir.c
+++ b/fs/ufs/dir.c
@@ -343,6 +343,10 @@ int ufs_add_link(struct dentry *dentry, struct inode *inode)
 		kaddr += folio_size(folio) - reclen;
 		while ((char *)de <= kaddr) {
 			if ((char *)de == dir_end) {
+				if (dir->i_size > dir->i_sb->s_maxbytes - chunk_size) {
+					err = -ENOSPC;
+					goto out_unlock;
+				}
 				/* We hit i_size */
 				name_len = 0;
 				rec_len = chunk_size;
-- 
2.43.0

