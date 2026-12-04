Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796410129;
	b=2ny7fkGR0a7VQU7KVAZcdmKz5twIuv4rhuUDGQ3235xU5L70NWn4u+CTmOPoJuz+au7G
	 cLowea+0UIJOKJht32OrmMsgIugFMLVWLXgfXqltq1DyQRZ7xCe0VFea4ZWTIf+tDJsjM
	 voZHRKArb7uW7I5pbgdfBxQYHtsnZtrjTG/w068Sj+BZooApUCEoTI8fkXKTfJ3L8bxZr
	 PBw1hfVlpzBCFnE1Vm3oaqmq4byO9fLp8sJg00JIz0JrAi8ay8vv8BoZATGVdlEBdlRrI
	 NEoz3PxRYb39CoFX6+1QnuRmQVB6/qXHlnNxdos4jUFyVgCL83+UpBCBXlkw25WyRUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796410129;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/b9VwRZxocbFG/2EOKNYJDNcjjzwA9GZv9HZLh6DCCQ=;
	b=w/vc+p9OdSaie2IOAfrqT+b564ve/5kj9hM+8ExXh2H+yz1djvgNBA6/RgvS/E/XtbC3
	 ucPIRkd8HKv0G2OHYmRW6n889vjd+ISY6F3umCh8h3NmJW3WaDQsfaLeJBGLH95axzu75
	 plpHgLRMzcll+r5GNkJv6m0HISlsG3529qzumt4aegdu+IDmUrNYoMQBYyPjwGJkgH02u
	 irIzEOxYH1IeKb5aJKS/AyDk2EM+4X+shaLqALbaxlh92qglQTzAtsZB33C1mw/Jq80jN
	 mOxmqGmkQRQizBhQ/RKMWbwmvGXt5Cb2zyjPs9zFH6vt6odZYok7KEDaYG2Vmx9qNRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yavgeVzU;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E1F7606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 18:48:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E1F7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yavgeVzU
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso2309029c88.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 10:48:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796410128; x=1797014928; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/b9VwRZxocbFG/2EOKNYJDNcjjzwA9GZv9HZLh6DCCQ=;
        b=yavgeVzU0zkx9gATHfHUTMsDeIUGCvfqiYoUPDV4LkJ1c7M0nz28kCBlesa7bBANhA
         Ok8n39xThyBu1PFafYjbf6W6oU7EWad2qSdTBQ420PK28+bGIdsWMVg34PYhvxLHrlwK
         Yas3b8kfO/g/AbwwbE1rpdzwb+KNELtrpTgJmlBZ43kZFt3HI/hi0yL1B2vFCSNZck40
         GNARRQBJ4FmIDoMkSptpg3O5vzZcVwmgzoMdNS5LpEL487CcS3Napgn/99S5gwh5Ruvz
         dsMOI3bfGsx5doBoWGFyNRa9aGUHz/cUZimg7EyS48CQu5Pm/AbrnSnsi2su2S9pszlV
         umew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796410128; x=1797014928;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/b9VwRZxocbFG/2EOKNYJDNcjjzwA9GZv9HZLh6DCCQ=;
        b=nc+E4cVvkNAmKdKnSpqzNxmr1W/baogx+mxMGxMxDE+Kn01mg3NTTOPnwdl+rU/sqt
         +5RweWY3GieLkQ0yNtpBG9ZHtNpghBniU2K8f6qaE50IxQE7CLsORWQyUiOLQMqkYjSy
         o7dvYFwbYiRgudj752oZOihe08AhDVfTQFHjcpEWJ9AZkLuxHqLMiis8SLJkmX3iiSFc
         8t9k6ZSynBX4vtIUEfX9izptYzIPyXri1xAjMTe9d5B9WO+KDBbjTVb8LUFxcjNBvhlD
         QGKQGKldNU9A9USUhMqSdEYnrTdVej118soijQqRIdHIfNfXrh/aGZEQjx+HI5HpQ7LD
         dzjQ==
X-Forwarded-Encrypted: i=1; AL+hErGm5H68p3NdVLxpycg7+AmWGD264byYpPLNrQIWWxLCuj0pkCP2Q65ovLKh+Vu6GhLQm/EqtR0kFgYT/qI=@vger.kernel.org
X-Gm-Message-State: APuU4Z94pNIKLpVHqHYU/NmbOzZ+FaAvWCj72iE2zCiJfF1oYFJWnfcM
	r8q5QPrI0z9mGCndG3Ybh+CuoIvzhNOT8vQgyD1wj9U2N4bKvC6Q7VYS
X-Gm-Gg: AZFdTZczXoHNInPxVjjPMsqNQTqGECoI7dYgrygCZ1+mI3iPsCFWNbtFsb5v+/Whr65
	XBJLXk8TCzFB2ymLQyxPcbKL7WdVXaa9CrEC0alVVQprR1e2ogw0hkTNWBDfIAM7F3uQkf3JmJN
	5Fu8wcHhe7GGOzUvj7+1BfgXagn8AhPCv6Z6HewF12ojfy+uIkKUDzdZoLmyhpIkuPspQox08Ab
	XpsNheKDkZEyrT2GHeXI9tyXPrjAhfrmcwYMlWpVH6FIxdDTXMO8eAWEcTuE++X4Yk/S0YjZzgu
	QqEQz3T1n/N+o92QfogOR5JAaTM7wbN+CFw9A2FKA5E0zKbWHfy0VyPWqnicf+FCjPvkK119tjc
	2+XEAd8XL90lKYNnWfCLnq7e5+Dinw8rptnH93L05RDkidgDoTnB/eVLexH486hqS8grgsK1TII
	BwaRKxjlR2HT0jzeEVNZiYr2bRjkwQJLuQSTZx54YbFglU1ys0si8J/MrKNRu3YEpFvDTwfqPLn
	/clHlTGMvACyoIIjnGcUGwhsha7lK0whhgxwe9/bMDj6nhfkoPa7Xuqc/T2+mjeHq2nzxB+yQq8
	9DD/qkyDJ0gMchV/ZHq2Ot9fTJ17pSCqv8qJ+heIv2fNRrYJmAI4aNwwYNB3sBR83eo=
X-Received: by 2002:a05:7022:b1e2:10b0:1b4:fa58:9d8 with SMTP id a92af1059eb24-1b5d70e3712mr2535127c88.20.1796410128433;
        Fri, 04 Dec 2026 10:48:48 -0800 (PST)
Received: from localhost.localdomain (wood.seclab.cs.ucsb.edu. [128.111.49.37])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6323d8esm10166434c88.0.2026.12.04.10.48.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:48:47 -0800 (PST)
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
	linux-kernel@vger.kernel.org,
	Praneeth Balasubramanian <praneethb2002@gmail.com>
Subject: [PATCH net 0/2] ipmr, ip6mr: Take mrt_lock when filling the output list of a new MFC entry
Date: Fri,  4 Dec 2026 10:48:39 -0800
Message-Id: <20261204184841.1686426-1-praneethb2002@gmail.com>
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
take the lock for an existing entry but not for a new one. That was fine
while MFC and VIF/MIF updates were all serialized by RTNL. The MFC paths
now use dedicated mutexes: IPv4 rtnetlink since commit bddafc06ca5e
("ipmr: Don't hold RTNL for ipmr_rtm_route().") and IPv6 setsockopt
since commit a4c98421720a ("ip6mr: Replace RTNL with a dedicated mutex
for MFC."). So a new entry can be filled from a table that changes
during the scan.

Patch 1 fixes IPv4 and patch 2 IPv6. They are split because the Fixes
commits landed in different releases (v7.1 and v7.2).

Found by a static analysis tool (Clang context analysis on the locking
rule in the comment); the IPv6 twin was then found by inspection. Not
triggered; build-tested only.

Praneeth Balasubramanian (2):
  ipmr: Take mrt_lock when filling the output list of a new MFC entry
  ip6mr: Take mrt_lock when filling the output list of a new MFC entry

 net/ipv4/ipmr.c  | 2 ++
 net/ipv6/ip6mr.c | 2 ++
 2 files changed, 4 insertions(+)

-- 
2.25.1

