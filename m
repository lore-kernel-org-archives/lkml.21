Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526810;
	b=VvL/wacphng6OfSH3MR3rmgsvo7ogP64XZ45buKawxXWH339RF+SrV20EJX16KzOfBMj
	 L1rBbGtkMxmSOcdg8yniS4GV39+cIco2dbFWidAl2nxaa2/WgA0SyANKxjjOSpJ/JMK8b
	 byh1diB0FDDjvjgPehEOsbmOK0N33mlPLDBVvKhYu0slf1TGTdqWk/7myorSiE28nqFv7
	 EdhuqRwVsApRzK6o3rxQ4iio3Llzlf1a5epJaY7Fi3Fu7eaEX8C6BL4aw4ReiST9DPSXW
	 k+FF6kJbfBIlgPGUsRaT38rBMzgmWTbOkqbzLtWzvgnTZiWHa6PxWvNxHoS2eCtSgjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526810;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Eq871tOT8KCDknq2fP3ReUG3rNZh2Zs74XV8mUBuiOo=;
	b=uo1WYOvGfefryc3GCpOoYS4h2fdwxLLJ0bzDs/bFOqUe2GMXRZUauul7mskb+1R5ieLR
	 SxeXWP74Mkl0c1T+fwDSUmr+aXFiSnZzCr/XaYmqPXIlGosac3KaS2a+pP/nEGLkrBuc6
	 4KzFKlbG+pi+uPL4grljukroQI4tWYgF6ddH2SaWF4UhVXzYEeH3Ezxj9q1W4ueqDVnpU
	 B1F3wT+cItIeM0rkzxkhVr/MkOBh5mefq9N7GfvQOPEPkHq3b2VPr1RxVGGfSb91gobQL
	 dDhymq9PJ3Ey27RJN6NlCJcLLhtB0RKzc9jogB7T8Kfw8V7jkyxJ6ErGY9efOC+dPHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=DmJgbM7R;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 653EE60A2610
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:00:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 653EE60A2610
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=DmJgbM7R
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4ec69f21c42so562820f8f.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:00:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526809; x=1798131609; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Eq871tOT8KCDknq2fP3ReUG3rNZh2Zs74XV8mUBuiOo=;
        b=DmJgbM7ROFIvYqKX4cu+J+z3O4aGlLyiFJcEiY25YYXs8FeNJkp2zC2E7SeQpZLESc
         gBusQAj1wxcCJtPTWbD5rJYp5MywopwKj8qqMQX6cVAIO/k8ux5f9AUIfvaiNeCs39Yp
         28c3Yc/CKm+kExxonIOsy1p/Yo268s1X2vn2AKOxW1PqzTvDgDUAhzACXTmodBGKxIsh
         p96NEHGtwXRyz1GctvDLQa9xp5GZ4r2n+tXGSDQPd0hi/PjNi8KSdl5EfhQcOzrYP4va
         UOyLRdIqlqKhroLkF6AyowgUNLU6ZDGhOpUjiX5HNz6e8e+Rn39GYoGVB8Md6pIggRgF
         P9zQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526809; x=1798131609;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Eq871tOT8KCDknq2fP3ReUG3rNZh2Zs74XV8mUBuiOo=;
        b=Ile/FBaCckmOeoXdEAiTgzZwmg4Tctr8t6hGYNskdN0uPZyeySu7YFskj3uCeTOlXn
         dzhFyWEwPNeN4DnQA6K0FmHhS8xTCSXqySCT3AaWJeHwr/DG0mgaPzq6bfrGHLB4kzQD
         P9+rxmmTDrd0XzSZyr7yc5//KMWVuuveqH2JMftmpTkTd6sWOu7rvwyfMeuR45UQFjRO
         yKWxZAaxBmGVA6HEj3l+5xHGqI7XcNF2rN9wzFDT8tOoMY/Oqeg2B3yv2NjPBm1i5iKe
         nPs1WctYM54cNl7H0WPJTA/B4HHjeFL9tJfgh82Y9vShIeN3Wr2qDPzbBhG/umtEvgAO
         gxAw==
X-Forwarded-Encrypted: i=1; AL+hErHxxkGn7s4TDZEtYDWOL+VdlnIw9jy2wRhnIEf0HvkBkdUvQGAtMEnhkFKTgDpi+IBPDzNzYBubxzkpiOI=@vger.kernel.org
X-Gm-Message-State: AB4q+uF3o4yWKJZZr6/B39jTnOHx856LF9ze3LRngJTtm5F21wgdqEuI
	NARrpGCfoJ2JAnhMYGyuZ4/K9anXpnCOVoldnIYzqUHWM0R+5BhqyRIOaYp970YXV30=
X-Gm-Gg: AZFdTZdyksfP+cZ+eo3GW1dfofOa7gwWulmiTDfyHmFrYcSCHCiKVnMgWj96485kEwZ
	Q66VcmrtymY5PilGY2x/ryE8nJZ2gyDkndcCHpd4QqlBvYykQJEaZSbmeHQ4caa46SktL6u1lif
	TsCjcV8KGuJ3+XP+pmcQG/ktgP7ob7K51IdT2dfLCwr5VoGAhv7+dUdUeqtQD6stYqOfY3WXl57
	uqhRacQrAiKZyvKHpQi+bf4FAy2yscetQNum2GPilGoAj9eV0pl3UoJcNGf5TMoXKsOTKqxpJFd
	OXdIaCGmyjEvr4S8h7Zl7JJWIKV7jzxML9SJZvLx2++USPsm2soecvsVjQPyGNKmdKY4vPmbpXw
	S+OWYgp7L62pHET+XuICtwNZ21bXmOUhhaPs5dYk+/aU/Kp/8mUzvDuHUExHPUa1lkbknfu8CCb
	fcHW7xEBEXxzqeL9mjgu5gu76HuTVvkxRyLJVgfxcV+TFWyDT2TDpYdDZQ8AxwhtR1WDVIOPY0G
	rmj68j334nzT8hovK0KA4fvMYiOq2DR0a36wb8c6k9nxAn4j3cwypJ1wUG+bpXzt3Qyr8+RkegF
	+Mki0zo6fq/s2IDzsp+X0kngm0a46/woWwf0lemCcLoeb9rk3OtNstQggoocy7U+y2Uoke9mRK0
	BktVkVmHpiiQt3tZ8jz852HbnhWJ0WnuuLqrv0nqW0XP7c5/Qs/DNKb09y3LxNNFmIL4cYWc+
X-Received: by 2002:a05:6000:4552:b0:48d:ee35:b3fe with SMTP id ffacd0b85a97d-4ec1af38045mr3709879f8f.8.1797526808830;
        Thu, 17 Dec 2026 09:00:08 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:08 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 06/43] ceph: fail new inodes with iget_failed() if filling them fails
Date: Thu, 17 Dec 2026 17:59:18 +0100
Message-ID: <20261217165956.2732454-7-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217165956.2732454-1-max.kellermann@ionos.com>
References: <20261217165956.2732454-1-max.kellermann@ionos.com>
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

ceph_fill_trace(), ceph_readdir_prepopulate() and
ceph_finish_async_create() call discard_new_inode() when
ceph_fill_inode() fails for an inode they just instantiated.  That
wakes up lookups waiting for the inode but leaves it hashed, so they
get the unfilled inode instead of retrying.

Use iget_failed(), which unhashes the inode first.

Fixes: 893e456b2c0b ("ceph: don't clear I_NEW until inode metadata is fully populated")
Fixes: 9a8d03ca2e2c ("ceph: attempt to do async create when possible")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/file.c  | 2 +-
 fs/ceph/inode.c | 6 +++---
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/fs/ceph/file.c b/fs/ceph/file.c
index b3e6da844762..058f53e24967 100644
--- a/fs/ceph/file.c
+++ b/fs/ceph/file.c
@@ -754,7 +754,7 @@ static int ceph_finish_async_create(struct inode *dir, struct inode *inode,
 		ceph_dir_clear_complete(dir);
 		if (!d_unhashed(dentry))
 			d_drop(dentry);
-		discard_new_inode(inode);
+		iget_failed(inode);
 	} else {
 		struct dentry *dn;
 
diff --git a/fs/ceph/inode.c b/fs/ceph/inode.c
index ab5d556dc3f8..6b3df6645155 100644
--- a/fs/ceph/inode.c
+++ b/fs/ceph/inode.c
@@ -1832,7 +1832,7 @@ int ceph_fill_trace(struct super_block *sb, struct ceph_mds_request *req)
 				      ceph_vinop(in));
 			req->r_target_inode = NULL;
 			if (inode_state_read_once(in) & I_NEW)
-				discard_new_inode(in);
+				iget_failed(in);
 			else
 				iput(in);
 			goto done;
@@ -2053,7 +2053,7 @@ static int readdir_prepopulate_inodes_only(struct ceph_mds_request *req,
 			err = rc;
 			if (inode_state_read_once(in) & I_NEW) {
 				ihold(in);
-				discard_new_inode(in);
+				iget_failed(in);
 			}
 		} else if (inode_state_read_once(in) & I_NEW) {
 			unlock_new_inode(in);
@@ -2265,7 +2265,7 @@ int ceph_readdir_prepopulate(struct ceph_mds_request *req,
 			if (d_really_is_negative(dn)) {
 				if (inode_state_read_once(in) & I_NEW) {
 					ihold(in);
-					discard_new_inode(in);
+					iget_failed(in);
 				}
 				iput(in);
 			}
-- 
2.53.0

