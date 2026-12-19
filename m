Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797655406;
	b=BLUdNBvjzwpWsFMnK/0gQafawG6Utt44I4QDtTOSHOMEahuz/LxzjdO3cTawJr37WqNd
	 yxJZxtHI2/a83uvMdn7YbvXJdP7xbGjnGLqo62S3Rew7JssvRrqwiD3QtzxJS5AsIneMG
	 du9C7xRqKhP+ujFlV6o7y5C7Afk8SHD2MuxmWO2ZtDFPpUEO7uWvcR7UqgNhftvPOR0fS
	 p0GO1BQ3gC+RbVufIr0D14IIQNgS78lpnYuV75A0wsIhbuA9Rxud7DaY1iiPSIwJNJfZg
	 WgRL6bFxugDum/U7nIp5jzp4E3YgLqjy9boo8bi3Yt3uQWlzW7CsQ31TReOMLXhsRNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797655406;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mTJii3boyaclI0KP2KiGz1V01XBa55r0uQU5gft6fnw=;
	b=fl5k2j2jrbQ7QkjHUOy9xhV6dftvZtcuB3JsWfitRRN3V/qO+lbSLQT9WyqF0+cvld55
	 A0fwo8sISFLqLgAfqUU6zoptxYuMPrIsbGtB8/aRVMsjNjoS7l0+Y20spSx922+eXgePP
	 dkj03/AmXSv4EHUXgojnv+UB4ZkvkLweHG8kRDHIk1yfvVCuXB2mcz7NHetjKgklQwskq
	 /W8Z8t1c+QY8CLdINuGcbPHsYnOxnjkrL/oBKU7UexFVyCnOaIStybzNHJjTa18UJbe5d
	 6Ys9Ymdvx2T9Q4bd2eWPPhRaX4mCULTulYrR/MxwLsZXnYp0AiIVWLOM7CBRDwqjHMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YzmY+h1z;
	arc=none smtp.remote-ip=74.125.227.133
Received: from mail-pj2-f5.google.com (mail-pj2-f5.google.com [74.125.227.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D12C1606A32D
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 04:43:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D12C1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YzmY+h1z
Received: by mail-pj2-f5.google.com with SMTP id 98e67ed59e1d1-3b4be95e0aeso653902a91.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 20:43:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797655405; x=1798260205; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mTJii3boyaclI0KP2KiGz1V01XBa55r0uQU5gft6fnw=;
        b=YzmY+h1zg1r/FODR3dGi/GBmO9FvI++gJqzS5y1VJlCHGJ8K/tPgwZFZH/Lw9LuRhq
         Z+k+gEkTQGDdLv8OzFeuq3gZiGK6lu0IFRi6uso4kyqcqG8OZ9F0Ly5HfrOZ1ENWungv
         5Yil1XeZ07+5+UhzT/DBllnEDzWSdKYCi6x+lDywJNb8/pzfzCPX8hXQohWS5dqEsqxj
         9GG9Ak4oJ6gddinnxv+wl4CEOw1p3MVXpgYbL2YjF6ZUvw0WG/NsgFIISSnkF6iUoXKu
         JyO6nEsYNAhtCxnuAUCLOI/rM/2JEjFVC18at+KJymhh+ouPLgaV2P9xfMKcdgcxOr0f
         S0Pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797655405; x=1798260205;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mTJii3boyaclI0KP2KiGz1V01XBa55r0uQU5gft6fnw=;
        b=ruHWALGwKbeDFeLHxsQemJm4ADwCDuuNsJ/IK7DwlN2/inxlDfbYHIy47bl60Mz3he
         150jqcEuWPCNPSindeyfq6xXFrDjdGyym2CliKzR7okDBKTHReeMRwFb9de44E0BbJ4d
         e95ldVJaTkOYcl6GeSSbeFHg16VA59ZDvtNBwtc2FQrDYfa5iATd8GSO/SVLaLskf2mQ
         ZwCJJzU7atoxDNxlZOMw5lIvrUR8AcJd9ZofRraRUPtg9fd6/y2Iyd5ADiIbyhQOe8pb
         5X9uHXq8gP0YafZBaCS2H21L+/zICnuftrRX6yxtRZovKMV8B0oKpwtUs4QOB9yfSAKY
         oO5A==
X-Forwarded-Encrypted: i=1; AL+hErGN9NblBoCgs+eAMx++YyGVZJQ8sK46xSCXMeh9QJVS0GhW7hpnfrBrvw5w3xnvNKSLaFfl3OBd2DiiMEk=@vger.kernel.org
X-Gm-Message-State: AB4q+uH9VL3piJ/oWIFckusJuTvxERMJq1NUhVD3790ivVi5IcBcpqKy
	XwF+IxbzVLax3PyzcRt1GF4OV2JWykUagAmPdZLywl+dbY8rMQdkwyOb
X-Gm-Gg: AZFdTZedfPDFYWJ0rvSpAbwLXPBzQD2fSyUDMLF0+yyupIKSTmorQHjg4l7dljJAEkQ
	LmILk5HhbVlXXST5UiFUmFcU8QZM81HGEXz8cI6bsoip3e4PwHbHC/F7CSfd8ImvzRf/d5mWhV6
	2rBcoxlVHfYPqfUlW6oq5zAiCwQ5FSGxRsTmsT0LP4npg99a63hml8VBLrJY0VcYEJ5/ivsLg2s
	RSkh1EqqO3uxxLC8ikoDpR+lV6TTxDN/zBUqnAgcnKjOIy9dhofRH2fnhBGkUSq0/9VMprjhe3W
	LfVvOLyk14aukUMNt+1vd2x7LqlUNZMHVJx0FxImOr+vXLJOTKdX1rs0vowQQ489UafXIOqdJAa
	UpNnjem1SvpHaBfWZ+oMm76mMNeqI0HtctaWDOnxETHQu9krJq4qWxD6aN8PQlkb/lBCX8wrmr6
	aldBZYYDCv2ZXUEYecYgXCQNSim/A5LZcaBiC/G3iE+YSVPeaZEKnGy1goKCqWd25I6ZQt5LpeP
	VJa+SK3L9Mhsnvtpucmk1khvXdGvTxnoC5i8fHzl80P8y0tULqRiRMGhUghvWZJI0zqVqtV11xb
	4zMoMJkBKCbkzhrUx786TDTkdrZqSDQi+/dhekJkoCEfmI4A/c5HUy9JJuk=
X-Received: by 2002:a17:90b:3b50:b0:3b5:35eb:5e89 with SMTP id 98e67ed59e1d1-3b9b41e0c5emr599054a91.37.1797655405101;
        Fri, 18 Dec 2026 20:43:25 -0800 (PST)
Received: from amax.cluster.local ([115.233.223.43])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d363218sm482597a12.29.2026.12.18.20.43.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:43:24 -0800 (PST)
From: l1za0.sec@gmail.com
To: viro@zeniv.linux.org.uk,
	brauner@kernel.org
Cc: jack@suse.cz,
	rostedt@goodmis.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Haocheng Yu <l1za0.sec@gmail.com>,
	Yihe Zhang <l1zao@zju.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH] fs: defer filesystem inode freeing after initialization failure
Date: Sat, 19 Dec 2026 12:43:18 +0800
Message-Id: <20261219044318.3905191-1-l1za0.sec@gmail.com>
X-Mailer: git-send-email 2.30.2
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

From: Haocheng Yu <l1za0.sec@gmail.com>

A filesystem alloc_inode callback can publish its inode on an RCU
protected list. If inode_init_always() fails, the current error path
invokes the filesystem free_inode callback immediately after destroy_inode
unlinks the object. A concurrent RCU reader can still hold the object.

Defer a filesystem-provided free_inode callback through RCU on the
initialization failure path, as the normal destroy path already does.
Keep the direct cleanup for generic inodes.

Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
Fixes: 0b6743bd60a5 ("tracefs: Use generic inode RCU for synchronizing freeing")
Cc: stable@vger.kernel.org
Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
---
 fs/inode.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/fs/inode.c b/fs/inode.c
index de207f2..fff4fca 100644
--- a/fs/inode.c
+++ b/fs/inode.c
@@ -349,7 +349,10 @@ struct inode *alloc_inode(struct super_block *sb)
 				return NULL;
 		}
 		inode->free_inode = ops->free_inode;
-		i_callback(&inode->i_rcu);
+		if (ops->free_inode)
+			call_rcu(&inode->i_rcu, i_callback);
+		else
+			i_callback(&inode->i_rcu);
 		return NULL;
 	}
 

base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
-- 
2.43.0
