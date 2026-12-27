Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798383512;
	b=4n1RdM8Czfie+F7tae+aRizfd4JWKdByNQPF4xSnO5kb9FWXpbzd56N7jCYU263bSAQ4
	 4OLbg5w5U4GfWAdFV5k3pNughdl97KLdDvJktWqX+hVyAClJuU+tDiWh2OEwAniDoV+Jx
	 +AV5sx3oU6LeIs39reitJJTk+vePh+fn2w8f6p0SCbpcWyPLySFubGoo+8SmTOMY45GAX
	 jI2/SRoC3ZrWE59VWgHj5qrxwy221aSMaoqRtEmV36x/7dkzok1L0jMpfs40ZQdzcVQyF
	 tX9CtTYZsq342SosZk34P5qI5+3XY0wo4toZWfTXvoDOcCpx8FV+0UcKkxcc8x0paPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798383512;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QFYgCiIdIquzP5ZoUg0QedU/cxKucc2haFIQHmkjyZ8=;
	b=vr8luUtAMk/R7RpyvIFOOah2rhbAAPw+mYTLDFjoJBTsfCwLEITjHs7jSM8g0kqvdZYS
	 FBXxuhbFW+7JJA8DgACNW773wI+YWCCL+JY8NZWVpFxIYvNUkHOwYLafrcuyjxqe3PGRi
	 i6CiTo3BdDtrXu5c9uBEcjZ1tQU+mPoXdSAFfPwDMEPqYSqNvBR/NMK8eB080dhduBWDB
	 hRieFpzyW77RRRJ/nPzF9EZTIvb18zl7AZOVElLKwznnE/wlnkDAsk5tjK/XwtvHcxLYq
	 Pg/HMTz97W0JR1JCs4q4rd9L+i2vFq/JLnESSiu6viYx+jb7zy+HYNFArvAPSGAMRiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=moAN0qT1;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 683EE606A322
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 14:58:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 683EE606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=moAN0qT1
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3bba3c1e0ccso1738048a91.3
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 06:58:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798383511; x=1798988311; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QFYgCiIdIquzP5ZoUg0QedU/cxKucc2haFIQHmkjyZ8=;
        b=moAN0qT1hh1S/Te/2lCozNKG3N/AOSmuNvh4T8xBKFVBnNZqWfzy74q1SY6kLQPIbK
         BZkVVYINtDcQ/j9cycGWVPQM5HQt80DGPyTUvxtQiuj0aaI+FBzb7FstVESlH3iAYoED
         ruSkS0B0YOMK6+aLFZayf9EeUvD2v601/WjUGY7NX8mUXhbIa9B76qLy7B5y8pMgD+9p
         bOwL5ubOv9Fy8c6mnpbIdZhN3lLKR87YjRPYPznCqm/9woMEhtf9bJNyhr9zInK9ixz7
         BHCsjg2Q3A9iM1I3QAvussVuvjTu4jyIzDVZJMpQlBHiijggjehFG6ZnXyxtb7r5pc+g
         ZxTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798383511; x=1798988311;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QFYgCiIdIquzP5ZoUg0QedU/cxKucc2haFIQHmkjyZ8=;
        b=F0dl30+ihKor9A4iYmMMzy+8333kElKedEIahNbK5XhCSl5d9Ikv5zUX72UIB/p8jg
         u+oOic0Esx3rkLeE78/pRJwNWdqUkHCpAAPspCcBl6XZnPA2il1YaRYDrjUCVyu+MKRI
         73YbK/YjWU7Xk2T9wZQnh2e2w9sDjtxPGK26jgzP59iX3XsFvADiqOHmfNzOwyK6eN2M
         PH4E/upfN/SiG4UMChY+aJ1Ww1HTNSo52ZhpcClPkDdh2yORMxY8eSG+pnCn0dwJ/smI
         1kRzzlv78RTi3Z2P30D4ZWUfRPDTlvcZl8WTaQLDUX5iHBiDkGwXM0oqz9X1mVgC7wTr
         awJg==
X-Forwarded-Encrypted: i=1; AL+hErFkdhUi+T/8RW/lYh6hSmxL8RnBqYyuSl5dQnwToklvjuDXhqDC0oIIG9lmxdv1WliwC1Qnb/+Nfcz7Qzs=@vger.kernel.org
X-Gm-Message-State: AB4q+uG9CdOy/Idz79pw1+pwCFIDO8aoZq+3qtJqmn3F9ICHdDhA+VhK
	gYK2qxFKryFfeiqPbuajxt4P2YtE1mjsNQEOenGkOGUq0JUpy62xgT0T
X-Gm-Gg: AZFdTZcKW1VYo0FqUY+Pgi1Ky2qETDLZmhSFNFMd+YdIoQbiybZRH7xKP6G/SzNFT41
	1QyV1h0bymjcvSvdYS/wOmgHJJxD/8AISbOVcG6D3VIsrvHS/2lKi9arTriOmSkZgCLfZTeoBdV
	Bdq6mC2ueSN6jLdPSUzSbKkyVsUj3MYTjQ3ScE3qU1HlBW8HvOBNXG4DUCpMwN4HWcOn3WRQ6mq
	ZqIUzg5N8+Y51u71pnwrvibZ63FKXYqtI3wPB5AGtHd4v3xb6Rj0ylcNBR+3UPW4CfKA6fm4kvE
	luh6QEHbb+JLZMVm0/QNyZ24I1x7ujv+i0xW+zp+7++qSdwAh2NuIsdPX3BNcf0VpHX4Gtv75Bo
	xtKuWDA9kL0D/Z/wzi5R8CUNmE9BCLs+ClWz/0qhJMZgyCDFvT1AiIiOSam0EA9CwfsNm/FCfja
	h00oX2d7vWSbT324n+x/rzKxcgWnVUyTG3S8S/AyzPY76gGILBaXsV7deopB1ncDUmg28bRtLvv
	uXvCYSnaMKuFjK8v+bNkPkKVuOW6mj/fViJBxRBLPpZyrYwGwJkbxd+7X17e4S6LBaSfRl0UobF
	O2dBwoa0MhOBgUNfi40udUQ1Q3j1LpZP3cNMS8eFFk0zAv3aITcMCVNNQLhVA8D7UuJa7xxjqRA
	gxE3WkxY6yRJdwGOKRhNmqg8vwfG1q1s9qSifvY80RlppCZ3NeBmhWENJLNX4gNviBiYN5eRbEl
	7PX76QLqIAwUBq8Gg2HGAU6N9LducFTtwjOYpiWXX6GIyY7VFt
X-Received: by 2002:a17:90a:b104:b0:3b1:7329:a127 with SMTP id 98e67ed59e1d1-3bbbb48b5eemr9785475a91.20.1798383510506;
        Sun, 27 Dec 2026 06:58:30 -0800 (PST)
Received: from manbing-B360-AORUS-GAMING-3-WIFI.dynamic.kbronet.com.tw (180-177-201-98.dynamic.kbronet.com.tw. [180.177.201.98])
        by smtp.googlemail.com with ESMTPSA id 98e67ed59e1d1-3bbf8da3b87sm20700924a91.6.2026.12.27.06.58.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 06:58:30 -0800 (PST)
From: Eren Chou <manbing3@gmail.com>
To: netdev@vger.kernel.org
Cc: Jay Vosburgh <jv@jvosburgh.net>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Stanislav Fomichev <sdf.kernel@gmail.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzkaller-bugs@googlegroups.com,
	Eren Chou <manbing3@gmail.com>
Subject: [PATCH net v4 0/2] net: annotate data-races around dev->flags
Date: Sun, 27 Dec 2026 22:58:09 +0800
Message-ID: <20261227145811.1464203-1-manbing3@gmail.com>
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

syzbot reported a KCSAN data-race on dev->flags between __dev_open()
and the RoCE GID code. Patch 1 fixes the reported race by annotating the
net/core writers and the bond helpers that read dev->flags. Patch 2
annotates the bonding writers of IFF_MASTER and IFF_SLAVE, the bits that
those helpers test.

Compile-tested only; not verified against the syzbot reproducer.

v4:
 - add patch 2 to convert the bonding writers
 - patch 1: update the commit message to refer to patch 2 (no code change)

v3: https://lore.kernel.org/netdev/20261223001140.1940787-1-manbing3@gmail.com/
v2: https://lore.kernel.org/all/20261216232740.1787637-1-manbing3@gmail.com/
v1: https://lore.kernel.org/all/20261215152734.1478335-1-manbing3@gmail.com/

Eren Chou (2):
  net: annotate data-races around dev->flags
  bonding: annotate data-races around dev->flags

 drivers/net/bonding/bond_main.c | 11 ++++++-----
 include/linux/netdevice.h       |  6 ++++--
 net/core/dev.c                  | 11 ++++++-----
 net/core/dev.h                  |  4 ++--
 4 files changed, 18 insertions(+), 14 deletions(-)


base-commit: 093f2c353462d1bdd8d38f9ca08c4304dbc02a3b
-- 
2.43.0

