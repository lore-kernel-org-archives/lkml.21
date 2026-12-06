Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796593477;
	b=EusBNWLLOazzzI4A4NlBKXqoDxfyTariGJgZjUJODp5t5LPf2y12EVpjBhNYen1Mg6+r
	 8WFW+WnJvj4Xb2/cxoFuFF8mnZ58cVjj1o9grFKUqfhCDpfDUNtc+Wosa6MtQnI4NTpIf
	 wNHWBHPE6tv/dfpJIg3WRyNjrmlnIYCf6qKvlr928J6jbnKJ6O0Yof0JSibLfETiQopIV
	 cFSVa4kLp2KfAA+xjagwDqMvbwa5ApBaM0e9BcC/xGbojXT7QGECCqw+YiYizTvv77Xys
	 rt/iZNBcWUyqUL0O3HK0OVo7rcpMSnF2fJyG214Jx9MiYYkHY/7V2F1lsOju4HHIJKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796593477;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yMtA49ZTkwkSaZcoCzRPyBzSpbguDxQuK5ik2C6t3qI=;
	b=w3eAaNeEvd8eUHAuLeNpaZwPj2CdOhh8FzY1xFbkJkN1vqI2CEMTwS6sfjY8jBVKGoRC
	 EU6rFRCWLGrXaM285P0mscP3tJU6nd1KULW/m3PFDvZtTdURaN/bu0V3Qz6PwLcRypnvE
	 0vh1YGdFgjOpifTHECS5ZF3Yt7MhWAvnjUb0q0vyUZSLZSnOehl0wgluB72P2OvERwf2B
	 j/QW0qzGxRTMjpGraHWmxN2gg3rW3r+yr/bE41l9nbHrNUgxJkQuWHt8AkpkEsj2jd1OV
	 i0ek1tZhGBYN7np176y71XgoYh6JlZQsr5nIMSHjxPc1cq05k/ec8LU7gVK52gtjoSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qxpbw8R2;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FAC3606A321
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 21:44:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FAC3606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qxpbw8R2
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-48e47347279so1880273f8f.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 13:44:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796593476; x=1797198276; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yMtA49ZTkwkSaZcoCzRPyBzSpbguDxQuK5ik2C6t3qI=;
        b=qxpbw8R2maw5w1N56JlPWI+K8cuP5ktaPHsdjKg0xK3NVK4heHeWjzQhyRPlbZVsRS
         +pLGLujbmJUhFY9gIZm/wbD2ip5Eefy7lrntYzIufRtdvD/vsR47IwulJRjWopltLKe9
         GWmjcsobo3VagueZqFR8UwQ0aJ711rIArfT8ETeSSOIMSFrBypUFvfoFE7O5GTYt4poN
         KL4FvOa9Wah+Y2o6KxGiUa5drkSAQWFc/iOBN/xb7OHyHW+eS3wQDe52H/oWi5b/5Y2k
         k3B0BFxWusFYEBM9d/VgoJyCYq0Rc5x7p2bgl60Knjcn3bXqunLDa++0x1EaP8lHh6l6
         783Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796593476; x=1797198276;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yMtA49ZTkwkSaZcoCzRPyBzSpbguDxQuK5ik2C6t3qI=;
        b=sG/QVH+MPybee9qHpNsWHjUrEvuFKo72qJG9eQ7YcSeBUtlhtx0pu9wgSVNSLtg2u2
         wGlJEzTzUNmk82Dmw6qrOfg/WCPozNbhzBKJBwwMtNq/dk3u8yBmMx4395tMFruQReOa
         AtbxoDMf5q4SqdTJEAR1jtq0yOyBdR1shWa+zOOBrlnrHMeWFi57XN4/GGEi4wraucUE
         JNfo3vfHQATiFXFrPIDLfW++CmxqjpbPtyh2uwsrtsZ3hqiKmwpCaq3xClqcDEwUG08Q
         OwwVugcFMWTfoR5SmxzCZYUGyo7qjTb11oCymvXiImw0rmWVt2gUgLaKtgJcndA1m78o
         2wXA==
X-Forwarded-Encrypted: i=1; AL+hErGS57YnOIGArj1jtnl7bp5b01S9o0RSl4qcW0I7pQuXmpDBpxuso0ynsM6ke3iyDj5uOG42pXeWp/e3JjU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHI0IRXuDzw3ro/bFTNlPaxd5iKZgOZh3vSmYftLOY5FQT9TUd0
	phagqk0wLHnmi+lF6q9zDkrFeE137+1p+RlQnl2y2ZTsYZXpygpFL2XF
X-Gm-Gg: AZFdTZfZlzI3WmMQyICG/jFd8JFmxvrwtXmslAXTNhLjj2A6IG/NCef9i1BHYsHsnnw
	yNE/LTa7m+FeAofjivfKem6ejrozUvDORV3yOGHAp6hd+s7NzRPFXFhngeux48SNlPle9tgelAb
	txVfyjw2MLA705V0hvxVf0v3/dM7fM3/ndeI4fM1Al7HMRZmFHePZd8UL7SHwexoM8dDanjWI5Y
	2tZ2WjA4yBKcIFKq9p95G70C7AJz4ytz9HJ6x7+BefGqn+IDn/pEh+m2sIQj35LKEeR9Ufaxx1/
	GGRfHxVpVQ/9beFfSKzV9Z1k+ZJL+9SpDqSb2erhop/z4MSonbMCceh2uY4xtgzP9zfBjX1rHeZ
	yR/pYf0axas0y/Fhvp19mQR/1WxDxcN4wdaogIy98mjP8TZ/l2FZIKm7Eran7so+1U79ezbEB9J
	ib80o0pbbb3amh8BoEA3EmwAoXijfhtVZXduprEe85TOIq/TEnmPvLQNznKORPjm9wrlgWOBubd
	xqGyW1CPzQN4aTmugom0UMjk5NEfYVH1wohkDgbPnrkIx8mVi9up3qygwjxSNMrIYrj7Ila/XdK
	uwipyjxpac1f+lF6GqQ6cya/qcwTR4bh7Fh2HkcWcs4YTqTvP/CeLhGq4Hip3UMpupqFd5dxQkg
	d1B4/7iHPlEikia7J0pJl4bPlhgpSfYgWdB3BzYc=
X-Received: by 2002:a05:6000:1846:b0:4a8:b60c:e129 with SMTP id ffacd0b85a97d-4d1e7999392mr20055579f8f.11.1796593475481;
        Sun, 06 Dec 2026 13:44:35 -0800 (PST)
Received: from f.. (cst-prg-10-203.cust.vodafone.cz. [46.135.10.203])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1738cfb80sm20213959f8f.36.2026.12.06.13.44.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 13:44:34 -0800 (PST)
From: Mateusz Guzik <mjguzik@gmail.com>
To: brauner@kernel.org
Cc: viro@zeniv.linux.org.uk,
	jack@suse.cz,
	linux-kernel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	Mateusz Guzik <mjguzik@gmail.com>,
	kernel test robot <lkp@intel.com>
Subject: [PATCH] fs: fix sparse warnings in fs/filesystems.c
Date: Sun,  6 Dec 2026 22:44:28 +0100
Message-ID: <20261206214429.50817-1-mjguzik@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Fixes: 36b3306779ea ("fs: cache the string generated by reading /proc/filesystems")
Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/20261205021350.CpVtXk0E-lkp@intel.com/
Signed-off-by: Mateusz Guzik <mjguzik@gmail.com>
---
 fs/filesystems.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/fs/filesystems.c b/fs/filesystems.c
index a09f4fd95ac0..319fd02e1667 100644
--- a/fs/filesystems.c
+++ b/fs/filesystems.c
@@ -247,7 +247,7 @@ static void invalidate_filesystems_string(void)
 
 	lockdep_assert_held_write(&file_systems_lock);
 	file_systems_gen++;
-	old = rcu_replace_pointer(file_systems_string, NULL,
+	old = rcu_replace_pointer(file_systems_string, (struct file_systems_string *)NULL,
 			   lockdep_is_held(&file_systems_lock));
 	if (old)
 		kfree_rcu(old, rcu);
@@ -283,7 +283,8 @@ static __cold noinline int regen_filesystems_string(void)
 	new->string[newlen] = '\0';
 
 	spin_lock(&file_systems_lock);
-	old = file_systems_string;
+	old = rcu_dereference_protected(file_systems_string,
+					lockdep_is_held(&file_systems_lock));
 
 	/*
 	 * Did someone beat us to it?
-- 
2.53.0

