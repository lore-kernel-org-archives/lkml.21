Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796840050;
	b=IuMnIVGtSNuW7iZ0t14rIlA6Zuda5fe0Zd7OK/Tlzk8T/t3bO5DNSZ3TFjDzLABfDaLy
	 8cAHsz7oVTqcY1x1qf5T7Pbr0g9Rv0V/ksTgDmrztJjnol9MMy71UcMbigzIWbQdgyDqi
	 ue0prn0kzCMOF8ztPjEi8FqwFTvTWZO0NleZhlELsRIUzwL/6k0aedFUkdfJ5vjRI0NdN
	 wzuSt01So3VkqW2U3B+zyuZcwELHPkFFcenj3hvW/LMIfcgyy+hVrYJdMjD4+TpzfK/p1
	 5ZepQUNkj7teMgLnj/K06lZkFd9q8PuC7DIzvcOtcRhV8TeMG0Nw9j7JcH0SCBh89EQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796840050;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=WYU/8ZR+yNxquTE8vE+jXRngum+uN94xOgndUyqAzp8=;
	b=kjnFf9+Fkd8u6G2wnK5GACKTFshpFoBS9jKopFhumkzB15gpvOeiXETlJAmXYDdz8WrS
	 p0VG9LtsRlzRkVMt+MnqRScjq9sCGSUHXZR4ti0bjV55IKLan+ExsyFVv/5bhGHLZmWkW
	 zEzklIDRLv2LYKNhC7iDQtDx5flHEq2e4+lXoMYCUxTzG0/Rh9MDEU3iWgxsYODgLaWBy
	 SiLJ3oJW7MLbXu8BP2Z98PyQ1SoslKos0FbD2ixT4W+HFQ9ziV7xzPu9hKAxI2wfeAmX/
	 dvfOfuK5T8sutYrZBk4tbsuHV9iGL+Z7jQwTn5mmdEw9VB0leb3Q9g7IqQVT29/zWzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=AgKAy2Ru;
	arc=none smtp.remote-ip=74.125.224.54
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D083606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 18:14:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D083606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=AgKAy2Ru
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-677bc4704cbso1193192d50.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 10:14:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796840049; x=1797444849; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=WYU/8ZR+yNxquTE8vE+jXRngum+uN94xOgndUyqAzp8=;
        b=AgKAy2Ru9k2OdADtAvG3swdtcGfDcPZ3RdIx3GZTsMUPNSWpWzosYIJgbtPHEHPqmN
         k4NR06QNwwLaNeVMz+XT+16sMUtFFnmA9uADJVDzE2ZTVW3dNU+CvN7gvGqdMOEAelsI
         SwTF5PR/LSqxwYj7foIxBOHGjzCyM4QT7t1iw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796840049; x=1797444849;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WYU/8ZR+yNxquTE8vE+jXRngum+uN94xOgndUyqAzp8=;
        b=dxubRcxihgTEj913AgG1OJvhcbM6JZ5SVBrq/KMbBA7ffEXbKP0gxbzluPl6ZrbkAL
         SdJj34ybIyF0uBbzZJUddb9Y8ouP+Os5GFiLbgkoppvMZGb8GaJzxLn7BSBPotXkIhJv
         PH0ZIBhIxoE+Y/iJDvEaNxlqQDBpwONiZzsSioxPiG5ieb4yMyB2wrMJXdwj7NljClzi
         BuXd4a7xMJ2UiTNXtqgLeTFTJXPAoSMtGnOw3awyxXPiQMUkiz5LJS3mWy4GhRmWphCW
         mn6QhRIlYR2Dr7th7pBLD0K/H6fHZyilVh+nw7E2A9RnS6t6vjMYbyiwRdKL4N8ZUqxc
         cNbA==
X-Forwarded-Encrypted: i=1; AL+hErHlr/9o2VJHix0mmKAeOM/xmQu70rc2mP6eUAJrwFomJ61mCIYmehV7XtwB3as67pGssl4WvQypFt8nikI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8PavYvu5dsznlGHWfAraHCcyiQzxEuJwYwk3A8zLOWZH9gSWvr
	4URAMKjFSHf7rY0NGpa9NvBg5KPC6kWBqeUK1PUs7OjhQA3UTQgPc67bPcJjIopUwNiMVhouFX3
	MDNotQrP1M1Fbenk=
X-Gm-Gg: AZFdTZfwTQB2gyl19carvqK3oiR6MDxcZvP3viizB9dN2CsbmKVowBbzJtYQKhfEMnj
	gexvMSBEPShZc8SgQ8ZPxkY3FqHKAip4PkYbjkWA4jF2SYh2kCiouCBfIVduEcJ159fXa8zHuP6
	XQZm0c1wj/NwYRkihfITenSawLXmC6YZqCpR/TqhESToQ39DRDoAB6joL+s+cFTADwyr1iJ6+bz
	1aJWci3htQUJKXdqcJ1Im7LdDMFZNoTjkCAXBDTMmELDnxQGL03vJkrKOwMpY/wKnRmblSgblaW
	XpXft72wijv07pLbScZk98YE6piup+vLkxTvCGdSmMz8t5zRJSvBAENNhN/YRoYvrvBEVRXuo2E
	5iiMY1noteqarrMV4j6GEZS8iyDFjmb1G4Z/xGB6KjK15jX6FnLMBEgiTlyNnG4AITNyzYhUcUy
	U8dBitMh66Pmgk8Ce04SXhN4MkV2zNHocRlXpejJbch4mL83ruu6GnxALSu0NoEaCHp543jR2r5
	dWR8rsrLsOHl+ZWAsi+nSfzgGXpid139lVuzAPlh3JxmGIYFmdJept/K6BUlrkTjebcIsQlaw0G
	KiDNfZCIz6daDBNHKs0b/++7ClTrHgHzc3wCzEPHnG6JQuTHrCUPg/huwzg9e9lmATtZlf3Y9JP
	+ANRLk0ijNLu3++Ae9kUJu027kuiDHki2HG9SVw4d8h/m64I3GYrXMinUNIDkg51CSbRRxSpIBk
	wrkKgl6lTcxoy5vTnLn3w0Mqf4wcJx2QHweyYqChU5fz7zumQxSj+rm3GXVO4eqwyTpWSxC0qZj
	+x5EV7hg2i3ZH9yEXw=
X-Received: by 2002:a05:690e:12c8:b0:67d:c1b0:5f53 with SMTP id 956f58d0204a3-6802d9747c0mr1393854d50.22.1796840049150;
        Wed, 09 Dec 2026 10:14:09 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6802caf594fsm1651536d50.18.2026.12.09.10.14.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:14:08 -0800 (PST)
Date: Wed, 09 Dec 2026 13:14:07 -0500
Message-ID: <cover.1796839761.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH 0/2] btrfs: Fix a couple of fsync bugs in directory logging
To: David Sterba <dsterba@suse.com>
Cc: Chris Mason <mason@kernel.org>,
    linux-btrfs@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    Filipe Manana <fdmanana@suse.com>,
    kernel-team@meta.com
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

These are two directory fsync bugs that lose the removal of entries. Or
that is to say, the removed entries come back after a power failure and log
replay. Both need some of the directory's delayed items to be flushed to
the subvolume tree before the fsync, which happens once enough delayed
items pile up, eg. when removing a lot of files.

Chris Down (2):
  btrfs: track flushed dir index deletions for fsync
  btrfs: drop dir index keys with pending deletions from the log

 fs/btrfs/delayed-inode.c |  64 +++++++++++++-
 fs/btrfs/delayed-inode.h |  10 +++
 fs/btrfs/tree-log.c      | 174 +++++++++++++++++++++++++++++++++++++++
 fs/btrfs/tree-log.h      |   5 ++
 4 files changed, 252 insertions(+), 1 deletion(-)


base-commit: f6e24e2cbcf16236756705615e22353f8723ad67
-- 
2.56.1

