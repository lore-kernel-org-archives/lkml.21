Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796753939;
	b=ACWjhY032u+FjnHFtXWpjw7ZYkwytyQnCqMaQ9C7cp11d5lSh86rTw/8WiFsF44Sa/Qa
	 2p2P6zBMCP8EFRNXyPu5ZnK3H0LrzEz+kv+5ZnYPlVEY5Aq7GUmYvXJo613m4s0yXnpu/
	 NmTZK4YuIiw9HguAcNlUEI7Vte2EDMcfukoxhNpx2ajSyAiZqPMYD5uUOIHY6r+rjUF03
	 evf+BCYHRdUhkQT5IBJ/sVa42EqxQdr1sEppk8I7sbyOuQx5i1fLIypLt3QyLmd0ZjA1A
	 MrsadC0lSnVWGSoC1NqhOMTMmubDfCe14WPZK3hFOb+LcY5EjtAO2TMrU1vf3gB1GSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796753939;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dlpTrd4ecDh2uwNdUQ8sFIzoUj6WC2mLpy8pI24koYc=;
	b=ITK10SPl1RDT/J/yX2WaxBDb2tjoNbunr2uJJHbhhYCI/2o/l1iJBx5SKvB909YJTx0O
	 bSIz6d0Sm4dMeve4aTBlHF67nRzusUPZbxprfJfZixt7tWuUjWkhlMxwTuRArC7HwkuLS
	 So2WSbK6oSqyQw0u8NgbECOeqUmN9GoAkc9FJcT+H3b2gv+B/QscV87FP2Wt0uxRR19sz
	 iIvZwsfK3/bYf5+dcCgJP7GIxwup6k89RXwxTRRd2UTZadhoWhFc/htSDRh/IMPpy5qP7
	 MrK4k5ZBin9w5yin55/cG3FytKCJP+W1O43enBjiYPNY9f2HPS2gjIZiu0jpzkuXa1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Eht6gv+4;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEDB8606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 18:18:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEDB8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Eht6gv+4
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-170135e43c7so173353c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 10:18:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796753938; x=1797358738; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dlpTrd4ecDh2uwNdUQ8sFIzoUj6WC2mLpy8pI24koYc=;
        b=Eht6gv+4hjI5bJgf8V5txr/9AlyPhGGuAvCi7H/dYK73LWWoF3u71NedG6Pe/SqkpA
         cK83AfT/pj+ZpG001MwX6Zu2MPVsTolMrP5DPs2h0Bfw+lCzJEtAT2z2ETORNhx8ZsZV
         e3Y/keoE5LhoRJ81s6u0vsz5x8GwjFArqCeO2h9SRPSD/7z8QvJuXVET2Wi5aSYX/mGm
         BqR6rwVRMpYr3ftLa/YPSR3PMGt+If9hielfVEM6d1eHxUaYO9OjKc+RcW/bfKiBlOJz
         B0TwRYwDr3AzLQfXCF34Mf60VQGYSsd2wQzRD2BbTSLz1XpIeVLD6pkd0CnFkKMNFQE+
         BONw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796753938; x=1797358738;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dlpTrd4ecDh2uwNdUQ8sFIzoUj6WC2mLpy8pI24koYc=;
        b=lZQo7iLjTTAzrqqdcLW4JixY26LxRsK7FMCBYkC+7n8B6gmzCvnLs9HRWOzVE/RM/i
         +GbjaVQWRmnqSG1OUBKcU+D8yk/8ThEnlk6+yuoiV+B2t5IbipJ1M40Xu6bYFTv67p/y
         cFmojqzg+rC1rHkGe2kEKu6hxVy8DlaZYHyNgJFat0m6zi5ACKjZXi6NDDGmyuPDZIC6
         m6ZORBzmsn1YM7wo9m0ordfFjMFnUOc4iaN2jfVYgGwcBWucv1i5quRjc7743ZAyWkfV
         EmR+Z2ANz0ltbEDEilT5Dv7NmqOthKCzxKJEm6KzsupWbpYF38M+aqAkr/qUorT0r79f
         tr7A==
X-Forwarded-Encrypted: i=1; AL+hErE199bsMTZ7EN0uuSHObDIAdbpfSfGDrCsa3wCQqitp2moufn/eY02KnvD44IkNvjA6nYuyTiGd9geVx5M=@vger.kernel.org
X-Gm-Message-State: APuU4Z9YSNIg+l+EmUwQRz2LzIEB/jya9qQpSv6UmxW12P7LuaJpsleM
	fALPpkdg6FowOgwGSXdzw7g07N+uEngYlJRpvWydLvdSAWlxljHRdNfB
X-Gm-Gg: AZFdTZf7v57k2wbidMtw9JgjjT4efLyVv+DeM8a53npQ7UZF4xKbHyXKcU9wEgK18jH
	mtjkdALXzhHNfMwNz3sOdhDqfXfo0MWkPFUtxlC681nKz1XrRyz+WnjZMfUdPe/0ZQipHfgY82M
	tJtIYuQ7kQ1w5d2ylcYAi8+PYhxe4NV1MAF3iArFIt6wGI5/Zx5F4LbOKjeMm9kdjNIQPNo6IJ2
	/Fx7AtI+b03sLufzF7rZwYQPwbVt537Fk719UdoOlnuuC9+dVyWyHtHvKXJexIKwb17/41RKB5F
	Ot2wDam1QNzn+4crFfpNr9SIDbbg3jmrNDc9Qi4JVlY9fzflp8oxXomj7XyhBQU0Z7SX5zrURni
	dGG8CzBh0BtzD5uBODcarIA3hpdCyewqxpwNz4wWCov03JCCDx+xu0GKSU7yDO8kdPpktac2YJu
	iRhKCFDLdZR7ej/zl5ED29uFa3tRvf5LOdkP9usqPrZGFydMz5ktgalqpSfP5EAqwqHKktBUgoG
	0FvzfYLzDe+fXhHnpIOWASv2fzg68+0IUm/rmSnJak1UOOiHButtUl/6r2mxjUTo3v0r4FSTkI9
	akfdeomh+zbb8x7xrqvGqpqc2MJlpaaDOCV7osMrXiUUAnGJLYPO2nFSfa/YZX5R/LQ=
X-Received: by 2002:a05:7022:b1cc:10b0:1b5:f556:f17e with SMTP id a92af1059eb24-1b5fe7554b3mr23778c88.1.1796753937786;
        Tue, 08 Dec 2026 10:18:57 -0800 (PST)
Received: from localhost.localdomain (wood.seclab.cs.ucsb.edu. [128.111.49.37])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe5a1780sm171853c88.1.2026.12.08.10.18.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:18:57 -0800 (PST)
From: Praneeth Balasubramanian <praneethb2002@gmail.com>
To: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Simon Horman <horms@kernel.org>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next v2 0/2] ipmr, ip6mr: Take mrt_lock when filling the output list of a new MFC entry
Date: Tue,  8 Dec 2026 10:18:47 -0800
Message-Id: <20261208181849.4155628-1-praneethb2002@gmail.com>
X-Mailer: git-send-email 2.25.1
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

ipmr_update_thresholds() and ip6mr_update_thresholds() read the VIF/MIF
table and are documented to run under mrt_lock. Both MFC add functions
take the lock for an existing entry but not for a new one. This series
takes it for a new entry too.

This is a consistency change, not a fix. The MFC paths no longer hold
RTNL, so the table can change while a new entry is filled. But an MFC
entry can already point to a deleted or reused VIF/MIF index with the
lock held, as Ido Schimmel pointed out on v1.

Found by a static analysis tool (Clang context analysis on the locking
rule in the comment); the IPv6 twin was then found by inspection.
Build-tested only.

Changes in v2:
- Target net-next instead of net. Drop the Fixes tags and Cc: stable,
  and reword the changelogs.
- Add Ido's Reviewed-by.
- v1: https://lore.kernel.org/all/20261204184841.1686426-1-praneethb2002@gmail.com/

Praneeth Balasubramanian (2):
  ipmr: Take mrt_lock when filling the output list of a new MFC entry
  ip6mr: Take mrt_lock when filling the output list of a new MFC entry

 net/ipv4/ipmr.c  | 2 ++
 net/ipv6/ip6mr.c | 2 ++
 2 files changed, 4 insertions(+)

-- 
2.25.1

