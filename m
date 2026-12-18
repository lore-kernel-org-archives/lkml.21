Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617407;
	b=SzO22FYsANqMC7eT8etlqhOIEmEb1BHul3+6N9we5MyViMhYFEeQv47lZEnI4kTjdVoL
	 gaqjzFi8naEy5zKeJL/PLKjohFE6apcUezAgZFz7FgnrtdKHtHTGrMpD5Go0f6wl4w2xW
	 ugTq/NWnXS15ZUZEyRq/Ik8KFTWuDzKxMSwUOz43wVQDPHesnk5nUVIZtDTKeyCuYJH6l
	 pETYkz5p2us3xjnUmSCTYjFRp/NFeWOq6+mDNvV8mNkXt+4cVFo7Iopeu1zDUH4EVg98q
	 7PIklsBxmIpqlm4st1VyicCV/ymWqLWBs5/5ZBgMYmC85FXKYnlASfRK0aD3KIzE10w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617407;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GnnnRg0kD6zxIphxiKX6eHx0VIKNKe9mHQt4afZZcj8=;
	b=j+fw6bBtfGW4E3F8PWIq+xwSDTwEtnXtvM4m/iWTyMZeHNlWNIyxY7BRRc0hJx/oMqp5
	 Cw53jcbPURt48/UTSsxzCvF+f3wEizpVO5tUxRKBis9jDqSa4MK5b/6TSGiDoZyHh+Z3F
	 EWHjj/hReNU33g3344ivSKX1QpA2rssbdLaI9gTd/gsugwDoVjgjYlGS6b803K7NnEzYg
	 n6gRzg3XnOXAszHfnL/4BYyjzZasfYu5DqQjyoeLl/vQc9NwGhVTGmAiY86kl/cWzknO8
	 DG12AIE0+GFJORjJi27XxePzGxNwjO3RDfidtUgPwmP10cjBGQnzquDkLK4ACffkDlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FaXzgQ2C;
	arc=none smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B52EF606A339
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 18:10:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B52EF606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FaXzgQ2C
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-55fd54d5d91so20031521cf.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:10:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797617406; x=1798222206; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GnnnRg0kD6zxIphxiKX6eHx0VIKNKe9mHQt4afZZcj8=;
        b=FaXzgQ2CL7Sahd9neDUMgMZW8QDGcLdpKwYM/OnAJtQOdvsLSl4X70nusT2vyG4edW
         urkgvEqB4lS8EzFvqnWMl8jTxwYb4zkZrhc3nJpLeWjVUowY3sFWO7ULNxS19yo5gZUF
         3yOe4EWbABo2Dx5NBQmEWXqEKw1VTIoQNYqkSugGeqVlr2qXwBOO/G3nsDibZmS4Fwa7
         Ml78JP1FQYri4HPUem7UKHfeysai40VMxGYRv/UToOJEixjAfqxpLj0tooi+mTNEL97C
         MrU4xfADJuOYcQtglSSYm8IaiEK4Ct+hnFcMdNgeOWG9czmGZEi5QXXQSGfRf6lXOz48
         4enw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797617406; x=1798222206;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GnnnRg0kD6zxIphxiKX6eHx0VIKNKe9mHQt4afZZcj8=;
        b=aWzgU7EWB99UMYkjhgi0tVb3Qxi8mkltG4aUCtIG6gJFbCOVra6CHLy+si7McLyKh5
         CnZMbosO0bHl/OpIIhQDqmXd+/JVu2Z6x4kcFjxwm8BsT6qu/crT2TXOx897heVIdVeO
         rkI+0X7j4cMOQcKJVoCmvGv6vIPi7eReMbn2vU/AuW2zQWJGfdLuJSjKbiC3J4JVFi+H
         zzNM/Nzmn/CaDU3VLQgvGAdU8oEV6GZWEndL3eMNaTr8YV2PeyhjwC1gKVN4FBahRMNN
         +P0WlRaaEimvSsfyktq8YZVem/norzEH6+VzhEl3AaBcHeRBVyb845BMrxib3musVFvW
         BQWA==
X-Forwarded-Encrypted: i=1; AL+hErFUTAgl/LffpDaAkJyfShHSl+9WEhyJ3gbNBbdcP5gpkHyiFcf+hrJrmQ8EDYURNcoMY5JNJd0VLuvsmqI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEObOJdXJYd79RvbXXZ7wU/aOCezdAZVBAtIQV7C3v86chWcMaW
	XACGGwpNWSMJ+wLcoDaNjULVOwS1sOub1mTL+i+/7dWniTrHuCq1Qc7H
X-Gm-Gg: AZFdTZeZOzpckxd9wnWy27xApvNDiQRH+Xi/XOr4pf+f7zV06tRGMff1MCo+vCPntSr
	2p5ZYxF04T5V02FTMT/n9viVMb00R3HItZB3yHOfEfVCG3Mq1hpl9Sai0J+3M1XmpTlcphSHqtx
	oqoCU3X+ZBrtsMSDfS/8o8aiSnEbgL7C5OZLlHf/KzDo1gljg0D49rAyExHCfrRuZO9GGF3A6Ey
	OTp4hymcFssMf6cR61t7LaKIeprktar2xwb5LZaZA9Flf7+f51+fKKK3bIWz1juECdFnojXiHgk
	4VtbLCFBaJlKAGTSnfAalAcg9y0YWdvHR+rM+dcBZH0pKaf/646HsXNAUbZiwxWEuf+kyt94Af4
	IUZeSeSYc+D1RPiKnFOfhtGWGi0O9rwUP5Mga6AoMw9gf1Xn6NT+O1yJqg41UY9oumdh/zU+cqr
	XPQfapl3dM52RhPcD5GIwk+Vp2XLOa/QtrIG3YYUPJy35+ApVOWlR+sriZhtY1jiqx8+HEi+Lv/
	MGoqeNbkFZMgz1cc6V/58M6g0pYFN5Iy2z46t9izz4S1NODSBudmDWT2UxQnH2oPkq4W673Grc8
	VtdGHZkEsi2S6vrGRZBuUwqimua5gIUFZTcHALg2RBxFafqDPjelZp/TIb1541q4yoBsW1aXmJg
	FMNyQdmhTv7mI6oznzkPe7OPlfw==
X-Received: by 2002:a05:620a:3186:b0:94c:6567:1f8f with SMTP id af79cd13be357-9504b60b435mr624713285a.4.1797617405659;
        Fri, 18 Dec 2026 10:10:05 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3f174353sm709182285a.41.2026.12.18.10.10.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:10:05 -0800 (PST)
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
Subject: [PATCH 5/6] qnx6: fix 32-bit directory page offset arithmetic
Date: Fri, 18 Dec 2026 21:09:45 +0300
Message-ID: <20261218180946.77-6-ndokutovich@gmail.com>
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

last_entry() stores inode->i_size in unsigned long and computes the
page offset with a 32-bit shift, so the last valid byte count truncates
once a directory reaches 4 GiB on 32-bit kernels.  qnx6_readdir() also
computes ctx->pos = (n + 1) << PAGE_SHIFT in 32-bit arithmetic.

Use loff_t for the last-entry calculation with a 64-bit page offset and
cast n before shifting the readdir position.

Fixes: 5d026c724220 ("fs: initial qnx6fs addition")
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 fs/qnx6/dir.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/fs/qnx6/dir.c b/fs/qnx6/dir.c
index 56bbaffe4b44..165a41351d55 100644
--- a/fs/qnx6/dir.c
+++ b/fs/qnx6/dir.c
@@ -38,8 +38,11 @@ static void *qnx6_get_folio(struct inode *dir, unsigned long n,
 
 static unsigned last_entry(struct inode *inode, unsigned long page_nr)
 {
-	unsigned long last_byte = inode->i_size;
-	last_byte -= page_nr << PAGE_SHIFT;
+	loff_t last_byte = inode->i_size;
+
+	last_byte -= (loff_t)page_nr << PAGE_SHIFT;
+	if (last_byte <= 0)
+		return 0;
 	if (last_byte > PAGE_SIZE)
 		last_byte = PAGE_SIZE;
 	return last_byte / QNX6_DIR_ENTRY_SIZE;
@@ -136,7 +139,7 @@ static int qnx6_readdir(struct file *file, struct dir_context *ctx)
 
 		if (IS_ERR(kaddr)) {
 			pr_err("%s(): read failed\n", __func__);
-			ctx->pos = (n + 1) << PAGE_SHIFT;
+			ctx->pos = ((loff_t)n + 1) << PAGE_SHIFT;
 			return PTR_ERR(kaddr);
 		}
 		de = (struct qnx6_dir_entry *)kaddr + offset;
-- 
2.43.0

