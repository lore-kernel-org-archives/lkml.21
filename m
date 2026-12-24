Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798076160;
	b=eUVavbOvIe+KcsXA1+ADgBCuX8YUF0cczrJVaNIB5naI8hJkvxQeWYyTV0CO98/pd29X
	 OT7LWNR7ydxAR5K6UasMa+fxUPg+CTDZYE6JDu44BdoHOloEvH2+q9QcnxHtfTzo90O2O
	 XciRxz3Xu+9prJfu7OmcjaMfzFVm/QJID/tSkHHjO0T0iwmtsWeuqlLpC1zfndAqlswvQ
	 qErxoEBj05eL6QTxoqB+oVtUaBlZF99NnzUV/51FS/beH9nGTo95jlFXFeMHPRBEefG1Q
	 8xExY3K91OD3Z8Ag092LXL+19JjIEX+G9DqeWeEiVH/+ITkaqzVwdP5OzFPhFyz0TSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798076160;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pIuCSs6wmnAAuBM8jDUJV3C4vtclq7a/9h6A+NejAlI=;
	b=fwAhtTJQENFoXocIgg8NdrHrkJbzJI3B4h9769qLboC53MGo4hQQEOKp9363kkHAPTlp
	 e1DNPTIEMCe2vyQEeo8Io3SJNWFugpbC5qAQY2FbxA6t2Ucns+ks/ryk52zPvNJjQpoyg
	 geEcTS9czgohA+fd/zS91DZn+z1DOmpq2ZdKCZx3y/paHSTlUy13AKvVEJSzg2n1K/VoW
	 R7EeZUBDXUO8L93g1oWB2pKNng5i2jiwsvJmeYP++u5iYkuN6Zsk1V4ZDgazH7d+EUvz2
	 fAhZzzK1+ywS4ODsVgTmedWfTDN1ufzHz7no4d2gjUlX16Ik5XjYv4kLd8j7HQugbvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=haltvY3F;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C4EA606A33F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 01:35:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C4EA606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=haltvY3F
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38d03109f4cso3988654eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 17:35:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798076158; x=1798680958; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pIuCSs6wmnAAuBM8jDUJV3C4vtclq7a/9h6A+NejAlI=;
        b=haltvY3F/yX+l2HYGSU/yw8HZOiFQoTgnkeOUZdG0scOL5pfjMo5Lic+73WAeYZK8k
         HQj0L3B0wr7av4jkGfrFBANtm1pXFTv/oDoXxXQZ+ZbhbtFWZUtM0R0VVFOaXsRBf0JM
         lJYZ/WCGGAaFAoMdwKJgMFzDPw0Ty0JjwemmSKJjggIxTXMgYa4D2xv4NtbHLp6XG1mT
         ehKbP/r5zpIyH10PuF/AOK31aWJS4Nbwthov3irPkj4EcByK+mU2FAsTSxyYHbMabgiD
         Y5Bw3Yj3D7ZpYpsDZWCwUvJT6zkaUA1SKkm8/NIhMldjhmJqnLC3o1W88w6Di8CHGEHE
         CRGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798076158; x=1798680958;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pIuCSs6wmnAAuBM8jDUJV3C4vtclq7a/9h6A+NejAlI=;
        b=BNS59u3faCX9tR+MLc2KV+9KfxWliznoVCQ9HzFDDVxJKEUFKlUocUhY1pmWtHUJrj
         shEJvrLhc+hiI3XukgZOVZ6Nw4ikSCkV+V1jkC3omhZaSh/buUyPjVllxoafIuyP2/c9
         gEovEwK57p1Pj5RuEND1Wyj52/IujSmCav1naE9NSC/ad/ChUALt3ZiGMJA9kOI3Dn/X
         Z/pRjHN3qVVbs34YlfxjAx55ilDMcW5F9yaYzZ/Z5c9SlRPhpPz9ql0QgcA0zLXd5cvE
         Sth7ZLUV59H/Oxx2Sc/3mYfKhAd2MlaGfgesC97+AWd8RK7xCog6A6PE+Ivregjcsi3Y
         jgJA==
X-Forwarded-Encrypted: i=1; AL+hErHXrHR1+qYktTFPi+Br02PUlW3y+6K9/Vw+cAERA7xm9sLKznLXbFH1Nx5oPxsHFg7/rwHR+KFOYWoNO9I=@vger.kernel.org
X-Gm-Message-State: AB4q+uHoGTunsqrmCY2rEMow3jkW2l0P4mmTLpq/Oza0XXVnqCoo8a8O
	cSJyOpmp48osLuveWnSRBR3gwjqVXOjj2QJJGIzErNNmBjpkmWUkEzvC
X-Gm-Gg: AZFdTZe7aU644oK7sDGzSFVpEM/zW9oUPNDcyPRBy3uxHUO05OdZSR63nqv+V4aOwwr
	J9ErGflHeHiF1QSnk3B3ypk65dVUrGvMdZuhVkgibXUfefIqLzkp7wJ05k1uxHEeK7h5rF1Em1E
	pIKT7fFRAv/X0rJvDiybalW59Cs3l1Obka8GzWy3GuaM+hGKVmLmOvHLZlmbZI07c3/LGpRsOfi
	HEdIdL1gdW/xNQlvYpHWJCcyHeRo+Y/wzvi/ncz0nhJQF6MU32I7HEU6CIZW7ls625bs3RrF7S0
	Yyya4Nl8+Xc1wnTtBHAv+fpSZCFMJTpPbu1KglNZt3oc97c8oUd7d5uRhAELgiQbxqKxgF0u52i
	0Xs2ZbZ6OtBwPsQ/2PTjH0Q0r0nrapy8keEpU9fV53rfUSs7hZfD782Bg4lRCMaOwKpVIJgQgnO
	1Rox8krnnwnLp75SWSKQ1ovfEMRfXIP9fkziAjrVnvIVnINZPi2agTEHx6Ny2Zilmo1IPmPgt/x
	PfjMvURTAg3+pnvT12chDLdF0ZPF9nfElbcgW4d6dI3at4BOLrdMqARXTJfnfoHOhXt0Ou1ss8i
	wp7A62EFvTsIEUn0rhAw6xFIiBaSkcXzezA3lugnlgktNOQQkuIlN8q5YL4=
X-Received: by 2002:a05:7301:4195:b0:375:50d9:474e with SMTP id 5a478bee46e88-38b148088dbmr11459448eec.4.1798076158432;
        Wed, 23 Dec 2026 17:35:58 -0800 (PST)
Received: from archlinux ([2804:3bf0:fe29:9971:21a0:c046:b8ee:b921])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a363e7csm46071250eec.17.2026.12.23.17.35.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:35:58 -0800 (PST)
From: Munique Feitoza <muniquefeitoz4@gmail.com>
To: sumit.semwal@linaro.org,
	christian.koenig@amd.com,
	phasta@kernel.org
Cc: dri-devel@lists.freedesktop.org,
	linux-media@vger.kernel.org,
	linaro-mm-sig@lists.linaro.org,
	linux-kernel@vger.kernel.org,
	Munique Feitoza <muniquefeitoz4@gmail.com>,
	syzbot+cba1a1f459230395a076@syzkaller.appspotmail.com
Subject: [PATCH] dma-buf/sw_sync: Use dma_fence_get_rcu() when signaling timeline
Date: Wed, 23 Dec 2026 22:35:52 -0300
Message-ID: <20261224013552.137142-1-muniquefeitoz4@gmail.com>
X-Mailer: git-send-email 2.56.1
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

A thread dropping the last reference to a sync_pt decrements
pt->base.refcount to zero and enters timeline_fence_release(), where it
waits to acquire obj->lock before removing the point from obj->pt_list.

If sync_timeline_signal() (or sw_sync_debugfs_release()) acquires
obj->lock first, it still sees the dead sync_pt on obj->pt_list.
Calling dma_fence_get() unconditionally triggers a refcount_t
addition-on-zero / use-after-free warning and crash.

Use dma_fence_get_rcu() in sync_timeline_signal() and
sw_sync_debugfs_release() to skip points whose refcount has already
reached zero, and release the acquired references outside obj->lock.

Verified with the syzbot reproducer under KASAN in QEMU/KVM (crashed in
0.006s unpatched; completed 100/100 epochs / 100,000 rounds with zero
errors after the fix).

Reported-by: syzbot+cba1a1f459230395a076@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=cba1a1f459230395a076
Signed-off-by: Munique Feitoza <muniquefeitoz4@gmail.com>
---
 drivers/dma-buf/sw_sync.c | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/drivers/dma-buf/sw_sync.c b/drivers/dma-buf/sw_sync.c
index 8df20b0218a9ee..dc93494a7eaa8f 100644
--- a/drivers/dma-buf/sw_sync.c
+++ b/drivers/dma-buf/sw_sync.c
@@ -221,7 +221,8 @@ static void sync_timeline_signal(struct sync_timeline *obj, unsigned int inc)
 		if (!timeline_fence_signaled(&pt->base))
 			break;
 
-		dma_fence_get(&pt->base);
+		if (!dma_fence_get_rcu(&pt->base))
+			continue;
 
 		list_move_tail(&pt->link, &signalled);
 		rb_erase(&pt->node, &obj->pt_tree);
@@ -326,17 +327,29 @@ static int sw_sync_debugfs_open(struct inode *inode, struct file *file)
 static int sw_sync_debugfs_release(struct inode *inode, struct file *file)
 {
 	struct sync_timeline *obj = file->private_data;
+	LIST_HEAD(signalled);
 	struct sync_pt *pt, *next;
 
 	spin_lock_irq(&obj->lock);
 
 	list_for_each_entry_safe(pt, next, &obj->pt_list, link) {
+		if (!dma_fence_get_rcu(&pt->base))
+			continue;
+
+		list_move_tail(&pt->link, &signalled);
+		rb_erase(&pt->node, &obj->pt_tree);
+
 		dma_fence_set_error(&pt->base, -ENOENT);
 		dma_fence_signal_locked(&pt->base);
 	}
 
 	spin_unlock_irq(&obj->lock);
 
+	list_for_each_entry_safe(pt, next, &signalled, link) {
+		list_del_init(&pt->link);
+		dma_fence_put(&pt->base);
+	}
+
 	sync_timeline_put(obj);
 	return 0;
 }
-- 
2.56.1

