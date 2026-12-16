Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433667;
	b=PL1TyKIASevhq0P1BuE/4JQDUa2JrhZ5HTFwRMZwqZX7fnPm9M8100TSEE5YYK7wJIHx
	 T1b4wPfJWVzgWsA0MzX72KpizTZ70Jm5ubaJUJDgtd31QFvdOAGzRfA7P2TS9HSegnJIJ
	 SdoZZ4aNwH/ICBBW2Ja7Sk89IOM+rko4JtvgrRxoi/pMZDWNVueJwQ0M+ZdP756WAvMyV
	 cgwU3EYXuYYl1aaKG7d4GCPYisfH8SQNAZb5sveT1hyJVL4FcnzVLtzZ8nIJqOB0Fi9PY
	 cs8bZWik+MjO2oFE9o8BhF8Ib+0kY8br94b9sF4d5gl3MfbNo5j6Mcmrh2u+VaRm4NQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433667;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=12d8FbOKIcFVSZrUdOCB9TBjbZS5/AfI3yDaEqr6/ko=;
	b=07TIcoEOcYuo62kTSoH6i2DffZtaR5hYgyWi3oDnCWf/+72SxJD+8dKtf8w51VJy0f4o
	 aLsenyRwnXxyCivYfuxT99yV0/SpSiJ5Omm5CpLxZCPLZxQ0eKUQBDmUJ8OeofFwmxB60
	 HUpLmfxWXHGfBZxYRygsckjmteOuPZgJr6dr5y4t6KfUZnA+fh/hyQRVW8MP8JeuhtTdj
	 LlitevjysfA5OQIn/lCs6vIZ42zHnTc9jE4KXbezauWIcKCELVApgkIY+k40dZZBP3kZu
	 d4RbhGPTgvvo0y3JuOW6+UK2yHvYhDcbvfYpaGROmkH5KXWropi8UmelELZ4Zk261xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fwHwbICl;
	arc=none smtp.remote-ip=74.125.229.7
Received: from mail-dy2-f7.google.com (mail-dy2-f7.google.com [74.125.229.7])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEBBD60A2604
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:07:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEBBD60A2604
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fwHwbICl
Received: by mail-dy2-f7.google.com with SMTP id 5a478bee46e88-33e5ae86ff2so401969eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:07:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797433666; x=1798038466; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=12d8FbOKIcFVSZrUdOCB9TBjbZS5/AfI3yDaEqr6/ko=;
        b=fwHwbIClyWBRig6J1yL0LTdQLMF5HWg1vSknC3wr6XsPQEDqUJ12tPUIcqibcj/Lo9
         Bup8g31khWWELalTY2Lght/iPj0F3jqlMLSxWgYY2owe/og/oQBrcAEOXZ+xbaoYK7R8
         0SDgxxR1KK9SYCzu+4glJopX8QNjFUlFkX+OAPbrexSozsx5ozM7P0+LQdxTLmgqEnxs
         tCAc0H79qt97bntktqphuu/0A+tpQkcbGwaxOgdQ6c+ZQnW7HU/ab5MBZHCIJYbmOOsb
         SnpM6L569TvU1VS+ld7hWnT06CTscX8JDKOCl7bjmdUKNLUwOGBYjQWuTW/57fNLCF2F
         rjdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797433666; x=1798038466;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=12d8FbOKIcFVSZrUdOCB9TBjbZS5/AfI3yDaEqr6/ko=;
        b=smtXM5ciXdIzWoGZPL0XwPFdjbNsEU5741iOkNfEl8c2HmiR2k5nw8HiQpBFfbybhC
         5q6qMMqL7MqXsiyRPGHzFI15D4A0WoiyAn35AUkQoTw4CquJcQtnqoKX7EC4to8jbHNc
         HoyH8Im0X3XCkXEY499512TR2aocTsBLdklmTL3egDC77cp7ZaSb6yC4s+qf1iqCfd+t
         Fmg7yFQbM1Ma6ZnBdbbs4VMRNqxM67hwT3u/7TEe7fKG777wjs8bNsbyTiM0QwBNPPKK
         zVABG40/TAmpf/DorZ3zS2dPTDB1EDNoItO5GHXV8XNB69IPH4bXoiLp1Wbp9DT8BSRK
         CZRA==
X-Forwarded-Encrypted: i=1; AL+hErG1zs+7FQ3tGns+Fz2gNgJGAA8whlHuk3aSFOd8+VOSSzMFrrpifP4yykOE/zas69ht9HWtxQx3GtI8LOg=@vger.kernel.org
X-Gm-Message-State: AB4q+uErThZPdD5xuy8cMYOK9U0f3oPIdeAaZk3TQKuZNu/J8fh0qGCR
	slSYdcAiA71DoIrqqIgKVJLmkmf0ei9o+8kBXaiFxv/2kxQ9hC8KKDZC
X-Gm-Gg: AZFdTZdzwIIxTmYwJLpqnTDQFaKk268oPTf0f57vrL/fnaLJ38L5ysShQ9kntOlTNi8
	uSl86Vvt+4HDb/78fpHBDDjEOsXZBxa8lhh7lOuLZzx2NXSz07lmm4N7ItLl7eNqE87VfQpXCMl
	eu9wew1GeOZGudPb5H2YYj+LHvUOMJpcdr+YU/AKkKB5vqubCbmZcMKYNO/wRw5lMrJPHbQlD0c
	RecLDO98GRZveQinaV3qKeIBezWHAaJJAIuaKW/av+y3lorP9JYkriCXFB4HPO44KMGTIcqLVLX
	Ew7iqbJ5QXMVH1iK7UV9HDs6eHQXG02tLY1DxFYbLwwA7xzh4X/Kek+tIaDeaZOCiLmFRLem1rq
	X4OSWPZZGUvhJ9eoCQlzn5LPdCCsJhxOkaLnOlAsKt7tHWmUkX8kQ21qh6pqXZJiN0H/mBiopBf
	NjtkwQnqdiIGM8zJaNFUY+hScLTZ0KzmFBE25kidYGwj7cCN4HxHrjskI73V5Gk7zNvTWPBl0UM
	liXdJFEx7U8o/LYQQOGnsxuab/WdhI1R/Pvx5wKuAjWnXHfAnYg2rGiZR7pUOROWiUkRa6ThVci
	DTyRFttaGFz0jxg+hGvzH0ezooUidhTGRZR/YZIp6OOd/dPG5jIk4ql/38xO7rgs4PRyjIAFMRw
	MsuzMbmjvoM2skfN8SrxWpkB1B6Am96WqrGb/fSDhIMQbrZq0zBrSKd8iiQ8=
X-Received: by 2002:a05:7300:bc10:b0:387:4e5c:397d with SMTP id 5a478bee46e88-38a54377313mr4279570eec.11.1797433665966;
        Wed, 16 Dec 2026 07:07:45 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a6622fc84sm273477eec.23.2026.12.16.07.07.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:07:45 -0800 (PST)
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
Subject: [PATCH v6 04/10] filelock: reject changes to delegations pending unlock
Date: Wed, 16 Dec 2026 15:07:24 +0000
Message-ID: <20261216150730.96063-5-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216150730.96063-1-dennylin0707@gmail.com>
References: <20261216150730.96063-1-dennylin0707@gmail.com>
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

generic_add_lease() lets a holder change a lease it already owns before
checking whether a new delegation is blocked. A holder can use that
path to change a delegation marked FL_UNLOCK_PENDING while a VFS
operation waits for its return. Each change wakes the waiting operation
without removing the delegation, so it goes back to waiting and can
wait for another lease break time.

Return -EAGAIN for changes to such a delegation. F_UNLCK still takes
the removal path, which records its key before clearing the pending
break.

Fixes: 1602bad16d7d ("vfs: expose delegation support to userland")
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 fs/locks.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/fs/locks.c b/fs/locks.c
index 1ea8a3809004..3f414a72a51f 100644
--- a/fs/locks.c
+++ b/fs/locks.c
@@ -2099,6 +2099,9 @@ generic_add_lease(struct file *filp, int arg, struct file_lease **flp, void **pr
 	}
 
 	if (my_fl != NULL) {
+		if ((my_fl->c.flc_flags & FL_DELEG) &&
+		    (my_fl->c.flc_flags & FL_UNLOCK_PENDING))
+			goto out;
 		lease = my_fl;
 		error = lease->fl_lmops->lm_change(lease, arg, &dispose);
 		if (error)
-- 
2.43.0

