Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322370;
	b=LPNvkkFmaSzeXU05Z8RJLUz/VObYBvhGhPmDAZONVdbsw62oUyqZy7+yNnUpKs7qlXpQ
	 i37acHJHwlAm21OoiyFTmSLhKs4dcLPZVv24o6h3T/uaLEkWWlzILeTpqu736uCtpY0+9
	 KOV1s3FI4uhZp4oxFKjKZBtGEoxynT+BvhWa9LqR9DAHJlehWCnyIVQ10vrCq/w00L/ft
	 MtTi4MAX+QxzdcHKWL8MDyu7J1tqZgphYwYeB+ZmSxbGw1AauUaznGolxaDLCswKZ3cs3
	 3kCM25ySR/SheAgmdXoB/dqIGIVvWv3D7ytQOng5SqQB1yeeNP8dDlSl0zId8YqChAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322370;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6btzlXwdNmTDYz8tGpsa9GtlGCP8+MJEyAjs/cTaxs4=;
	b=JM+L/7k6W4WljU5VGQF2cksJto2nh7+fBsTVpaRf2EgVf2j6psOcaSUcmsXUvZCz/Gfc
	 PHHI7WjyGs/e4f7ZknU/H0IVLEa62XfEEsfYAHWbqeCqdefNZPvyzhHr0WxjWtACc60Mv
	 FUQD1q8ewQo++S0qYNqBP0Ela+Ufy5pK8GA8uht9RHQI8ofY+8G46O6pqvt2NxddnGJzW
	 xyVv+5HM0+ZZn9MqJcnnJo+LzWrTxkF+rlckSExTaFCNl7o9qIrYDPG2yr/8wTEXwo4a3
	 l69kMgAuTyfUgiip+6B1tVdMey9syiRsshLwWgoqQr2N7YuA8c5pIsQTI+RNeQutEig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AKhYdWX9;
	arc=none smtp.remote-ip=74.125.229.6
Received: from mail-dy2-f6.google.com (mail-dy2-f6.google.com [74.125.229.6])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22A1B606A6A8
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:12:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22A1B606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AKhYdWX9
Received: by mail-dy2-f6.google.com with SMTP id 5a478bee46e88-33e48934fa8so95289eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 00:12:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797322369; x=1797927169; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6btzlXwdNmTDYz8tGpsa9GtlGCP8+MJEyAjs/cTaxs4=;
        b=AKhYdWX9FchYIWQTPvMTwDXEbXPLEtOnf8rw5vnuYN+/lVdQvY8fR4JQphXh0aAhhf
         xQVAiZXCZZq8/Wx4JFnhqPBKrovJEVOlXYLV+du/fsWoU69y0uFXXCMMiOyqr3LUqetT
         SH1/1x4epU65WFXLmQ+BQEIg2oZPepuZQL4JO3badk9wteTsRB7MVqb0lHZ8VwgTPFBY
         hJNM70pJafKAHWl1w6TihQ4zYkSLVPPqJZBAxZbfsi+Pc9yZqL2B78OgRppH9scH5IUG
         mfi9e/M2p8vHZ/9/l+lRm5vahvTjF9D1t2F8jWEl6KcTH8FuorqU6dtdIfcjXk1k1ZzG
         mCEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797322369; x=1797927169;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6btzlXwdNmTDYz8tGpsa9GtlGCP8+MJEyAjs/cTaxs4=;
        b=fSpjHYukfwicrO8Y4c484ArkBfwMAouzPOoilXO/dxYrS67jAVyV9WxoDxlwuOn+lH
         6Bu+6+1s9OmI2GDCjUBZJYN2WjUT+PJfcC86XOWRHmQZEsNTl5MwKUGA3JUoxWqJR/8x
         S9i/HlaFhNw1XZ7jMSPLHa0QB7u2nKDmsWjNM+UOgcT7W8gjST0t3OZBfuXSQyJZbf8q
         J46OvqZySQRxttUSDMNCQLfg63QcZi37NyeiLSL5O+7dPXNsedVP0t9Bb6MZ+QsSgVgn
         pYCZ0AtIM6oqkeUe6pZYEyoCFoeRgwwrWxYDdtKLYNphQnb+KL377G/Lru28rnSvEUCR
         ze0Q==
X-Forwarded-Encrypted: i=1; AL+hErFlMzrAZ8+HSHFigcGQVAD3qQdqC+F+evq5EXM6TgB4P5KKWsmwVvHVG8Qo76s6DHsCh9KwEWLyVpqriVM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEDj7CKsoYJfGLF3zCITGiQ3ZUS+6Hkfw9oMe9uhzBYZRyBlpW8
	yFWmNamV/MOmmyvn2LShSS7J/+eZuENO5hCPYn2ZIyswLtDvJmW3DOn8
X-Gm-Gg: AZFdTZfMPp/YgUVDi3NYsjGPv83JK4/TcNOeA+b7CSQ1ThwT82D+Ix5mbDF+GgJWi2W
	NBWxbkE4mbwxI0XwnDb5PDSnDliZTgGvclP5MLd0HdN/3yZvd9b31wW9ItpyGyihQlCyA1j6BkM
	L0D3+7VF1rX+QldP9qPFb/mO0A/S7YGqmM4e8zrirwnC81z3q76ehzk0npzRF9YrBqbqbjQV26S
	mls7TgYvz11TQmR+cSP0+cVmGTjNhlc4haZUD8sRCMi3eC0aLQpgnfjqj3uZ3B57X54+ukHVzNn
	H0fKLaOBBmmkwLyoDEKg0aUHdVs/4WnWSjsoOBkKZqDvjQoWe5tkbBr9kgg9D0Sx3mlQAMwBMXL
	xXyyXd4OAVfeFvp6IcL5hmWV+JY+IUtIzD3irakCllacHTUEm49dwpcOjh0sj9Vnr9nIyud4bF1
	I+4+lv/1OS7cVmSJXsRX2Lz0ih4iwf1Px7KNpTgH2IQ/4/a0D5LAWvz8hNLtX2Sa+NQI2uHMhnt
	aka0S1SXuN4BHcukRT4BSd6P/jjQ7idDJF27kWi6zpkkDO3McZ30ZFqDkShGIVVlHoVYdhZVqVn
	mo4ZaC6cdpHZLJqSqGlu20d6hjVXGLHExsmQAmPms3LOqejG/nqtNzesS6lM1qY9SXPbt4t8Uvi
	DDBthRm8Vdm2YlSPWQzp5CTqjp1O9TQN5DTFvwlgD01h3hNVRd7MXBtWzH20=
X-Received: by 2002:a05:7301:5f06:b0:386:95e7:8497 with SMTP id 5a478bee46e88-38a40ba74b3mr2018892eec.28.1797322368955;
        Tue, 15 Dec 2026 00:12:48 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cb72dsm3340554eec.8.2026.12.15.00.12.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:12:48 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: jlayton@kernel.org
Cc: cel@kernel.org,
	alex.aring@gmail.com,
	viro@zeniv.linux.org.uk,
	brauner@kernel.org,
	jack@suse.cz,
	tytso@mit.edu,
	adilger.kernel@dilger.ca,
	libaokun@linux.alibaba.com,
	ojaswin@linux.ibm.com,
	ritesh.list@gmail.com,
	yi.zhang@huawei.com,
	neil@brown.name,
	okorniev@redhat.com,
	dai.ngo@oracle.com,
	tom@talpey.com,
	rostedt@goodmis.org,
	mhiramat@kernel.org,
	mathieu.desnoyers@efficios.com,
	mjguzik@gmail.com,
	zhaogongyi@bytedance.com,
	hi@tychen.cc,
	linux-fsdevel@vger.kernel.org,
	linux-nfs@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	dennylin0707@gmail.com
Subject: [PATCH v5 3/9] filelock: block new delegations after a recalled one is removed
Date: Tue, 15 Dec 2026 08:12:25 +0000
Message-ID: <20261215081231.96219-4-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215081231.96219-1-dennylin0707@gmail.com>
References: <20261215081231.96219-1-dennylin0707@gmail.com>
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

A VFS operation waiting for a delegation can see it returned and
restart, while the owner obtains a new F_SETDELEG delegation on the same
inode. The new delegation was not recalled, so the operation can keep
waiting for it.

When a breaking delegation is removed, record its inode in the shared
bloom filters before clearing the pending break. Check the filters
before adding a new delegation, nfsd's included, so a recall on either
side blocks the other. Both operations hold the inode's flc_lock, so the
new grant cannot slip between removal and lookup.

Fixes: 1602bad16d7d ("vfs: expose delegation support to userland")
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 fs/locks.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/fs/locks.c b/fs/locks.c
index 3435f012195b..640117dad3ca 100644
--- a/fs/locks.c
+++ b/fs/locks.c
@@ -1629,6 +1629,9 @@ int lease_modify(struct file_lease *fl, int arg, struct list_head *dispose)
 
 	if (error)
 		return error;
+	if (arg == F_UNLCK && (fl->c.flc_flags & FL_DELEG) &&
+	    lease_breaking(fl))
+		block_delegations(delegation_hash(file_inode(fl->c.flc_file)));
 	lease_clear_pending(fl, arg);
 	locks_wake_up_blocks(&fl->c);
 	if (arg == F_UNLCK) {
@@ -2089,6 +2092,9 @@ generic_add_lease(struct file *filp, int arg, struct file_lease **flp, void **pr
 		goto out_setup;
 	}
 
+	if (is_deleg && delegation_blocked(inode))
+		goto out;
+
 	error = -EINVAL;
 	if (!leases_enable)
 		goto out;
-- 
2.43.0

