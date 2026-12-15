Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797333669;
	b=pt8tRYjloIoB0WL22wgk8hgSt2zl1cU7rZpzNg1fT5cYXccWT+dI8hXdNMR4SVM8DW1R
	 o+JqGrTNROjo7qacXzMFzCJs6T/55zBY9j9iWbx5bswRoQQ906nUT8Xm7yW+Lzd/rcUjS
	 G+PybEL19a7BUkpFZygpfALgA6+mR45gaira+77l0uEMmJQfy4C95Fy4gaCMAYPNPujo8
	 wiE3PF2BD3MUHpHlNJmjA/z9ZgPip6TggupyqeA2Lbai/BMoCPUBLnbFSviDaDNHg8QkL
	 veiYzf0c9MENMipzb32LT8OzdYNX6w6a2hMr9aJehdKbigxG6k1tfke3pIDAYTP1W2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797333669;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:To:Cc:X-Mailer;
	bh=LdTUcNcmycl2h0wV1F7OLK2QsfL6CQHpOlvBGdmT2yA=;
	b=dismk/MbhTAd9OMqEJzH2gXOwHl5LRbFnkSwt381xzhZihc0hDELbuxOsUOKoNuQJiZT
	 SLpIiJVwQbGh3bYYdhif6ghytnVLCT0lh+TtoyTGH5QYY0uL4qUeSADP9+uWu/1HCZ3XL
	 dCQqpr+qqVJFw7xJI9NNi/qvc/++i46V3by6lljzw48SLiycCBc4IlhYnzh5tqEDBHecK
	 b9PRpm0aoodWXAjfg3uGiUlkJ5cr5IOShVoIcOlLHp1GY4r/8KMpXk8AxkqD/LCxtOWJk
	 0iPQ11/uh9laYi73J2c/RyLzvsAcU9CSFGtpY94uHSBH1SA6rhk2cpqHl30PunmpjlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ispbBFKs;
	arc=none smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DCA3606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:21:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DCA3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ispbBFKs
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-94b0803169eso73354085a.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 03:21:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797333667; x=1797938467; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=LdTUcNcmycl2h0wV1F7OLK2QsfL6CQHpOlvBGdmT2yA=;
        b=ispbBFKsjrDw91XA7NM9Nlj8zwl/NERwWSwoRfDRN3oAtD9YuDpg4gcLZL3unbVSFX
         pOwYIJY89H8jguCS1IDCMofHdopsNZIVGnWxnvXvGzMWqLhyc9BU5wZFg+xML3IimDBA
         EAzZn3HUvw8lDX1qMwecRxFDoI8vrv1VODXueSsdGXe+F3wtgqpuWyNEnct28QplAoep
         e78TGk3yFG1ZB2iENVE+edQOaEb/BoEBwF0e/o0oFENDXtoVbFfVH/O6danZ8p8PKqNE
         8YbUaN0AMYFyzgNMXZexDO96Gf/2Z8hIzS+c879VGHjX1l1RxknGZeuRbJjrzAw3CDqQ
         WLxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797333667; x=1797938467;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=LdTUcNcmycl2h0wV1F7OLK2QsfL6CQHpOlvBGdmT2yA=;
        b=uhHBo6onwlxo/8Xk8iSEN36lLXdHQGHzcXx0ZIFOjQMi/empNdCkX5pj62HyQDkb2V
         vBIVcCCkFVIP6K75KCUP3+iWcsBYpc1dJrrCn/BwQH4mx1RaWG++n5LX2bX5bRiBoQiz
         fJS0U+5Ad0/ncWJQ5CHLgoob49P7/e2Qn3txP95tZYwlhhd6x9yUbsPLrhYl+yoU3l80
         +efTzcpSZMdCWSJatmKOP38odXkqiozpSulCmICHuqjZIw9OEzSPL+whGp3L3IUgNMUN
         hpaOzU9EndmjmF3LwmKytt2YshfqHfy4N0bBGpBqozz4KC6cdY3Pzep1xa7lfBcoYtvR
         BoeQ==
X-Gm-Message-State: AB4q+uG43r9LVTQiaB6+jikj5CmhYguY7VDQafIri04Et59aXSMmo7q1
	lvfYcwILAOonisPMF65yN2KE8dWTCwFURaTZR3bRzVKcZMAsZxXcVUxB
X-Gm-Gg: AZFdTZdfKuugbBwCCh+ufyO9qQQkYo3S48vwt1xKNdG9KEE1jNCK8kua4589RwQx4Qn
	QY2aaNUHYMqIT9tp/V7gmZspMkM1Vww9bg26+1Rbh6cS4EQlLAw9MFBVaOSPIPik7srSnDEQmDT
	3svLq+EQXTrU+89H+yDToz8t55Er38DOwilVWSdkeBnSwprQZ7MPSte9DbWBxbM1YSUURgKlVlQ
	TNlq/mR+dpPSl7EvLhZdZshRd7Ii+stpvSshZGcoIoYOR9J9bvxtUvtq/5KT1E3BXyAWn6l+Dxh
	eyb6px7Si1n6BW5JV8LYyxlGD6a3q7pqVvygaOIIAzLQPnaj8UvbLLyAZRST9jyV05uimkjDjNr
	X9Yi57h/aqCAJVc0lYQXKnyBZm2keOKoAVNkJu7PuNpJfUwEVtD+xB0uO3QeO6uZ0xh90qjxcwB
	+XvfpknrReSE0KXV3DHKJP41VJHkZ0LIf4UX+ZPBp5/CpN6scmtJfpPlrlp84hQd4TYhiqt/zz2
	t1yZNgmwIoqBCwuGNwR65r8WYIcz8einLGNZOZH8nu77uEEiJMzDR9RznTRxBMA1S1RkTEJwcOW
	T9iNuGhRV7yqW8VuNG+x2JrH76uU5L6OMVkk3JibHpuydoGt
X-Received: by 2002:a05:620a:7004:b0:949:bed0:b895 with SMTP id af79cd13be357-94b003a7b97mr1730387085a.72.1797333667164;
        Tue, 15 Dec 2026 03:21:07 -0800 (PST)
Received: from localhost ([2a03:2880:30ff:42::])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94cb2ef9a9bsm93823185a.18.2026.12.15.03.21.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 03:21:06 -0800 (PST)
From: Daniel Zahka <daniel.zahka@gmail.com>
Subject: [PATCH net-next v2 0/4] eth: mpnic: default RSS context
Date: Tue, 15 Dec 2026 03:20:59 -0800
Message-Id: <20261215-mpnic-rss-v2-0-3cf8fa0481f4@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAJsiIWsC/02NQQqDMBBFryKz7pQkorFdeY/iIo2jDjRREgkW8
 e4NWXX5eJ/3T4gUmCI8qxMCJY68+gzqVoFdjJ8JecwMSqhWSiXQbZ4thhiRhO20rhsjuhHyfgs
 08VFaL/C0o6djhyGbheO+hm85SbL40lPi8ddLEgXqdmrexmhZK93PzvDnblcHw3VdP+poLqGsA
 AAA
To: Alexander Duyck <alexanderduyck@fb.com>, 
 Jakub Kicinski <kuba@kernel.org>, kernel-team@meta.com, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Paolo Abeni <pabeni@redhat.com>, 
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
 Jesper Dangaard Brouer <hawk@kernel.org>, 
 John Fastabend <john.fastabend@gmail.com>, 
 Stanislav Fomichev <sdf@fomichev.me>, 
 Dimitri Daskalakis <dimitri.daskalakis1@gmail.com>, 
 Mohsin Bashir <mohsin.bashr@gmail.com>, Eric Dumazet <edumazet@kernel.org>
Cc: linux-kernel@vger.kernel.org, netdev@vger.kernel.org, 
 bpf@vger.kernel.org, Dimitri Daskalakis <daskald@meta.com>, 
 Mohsin Bashir <hmohsin@meta.com>
X-Mailer: b4 0.13.0

This series hashes received frames over the active Rx queues with a
default RSS context. Until now the device delivered everything to Rx
queue 0.

The RSS parameters for a received frame are computed by the device's Rx
action metadata pipeline. A baseline set of actions is applied to all
frames, and then select actions can be overwritten as a result of TCAM
or table lookups with configurable priority. The device can store 64
426b RSS keys, and a flat 2^14 entry indirection table. The action setup
used to implement default RSS is to have key id 0, and indir offset 0
and current size be applied to the default action set. Then the mask of
hash fields is selected by a higher priority table lookup keyed by the
packet type.

The raw 32b hash and 4b packet type are included in Rx completion
fields, which are used to set skb hash fields if NETIF_F_RXHASH is
active.

Lastly, ethtool support for configuring the default RSS key, indirection
table, and per flow hash fields is provided.

Signed-off-by: Daniel Zahka <daniel.zahka@gmail.com>
---
Changes in v2:
- eth: mpnic: report per-skb Rx hashes
  - report PKT_HASH_TYPE_L4 when the hash fields are a superset of the
    4-tuple, e.g. with the flow label added
- Link to v1: https://lore.kernel.org/r/20261209-mpnic-rss-v1-0-76f5baa71327@gmail.com

---
Daniel Zahka (1):
      eth: mpnic: support configuring the RSS key and indirection table

Dimitri Daskalakis (3):
      eth: mpnic: hash received frames over the Rx queues
      eth: mpnic: report per-skb Rx hashes
      eth: mpnic: support configuring the RSS hash fields

 drivers/net/ethernet/meta/mpnic/Makefile        |   1 +
 drivers/net/ethernet/meta/mpnic/mpnic_csr.h     | 102 +++++++++++++++
 drivers/net/ethernet/meta/mpnic/mpnic_ethtool.c | 167 ++++++++++++++++++++++++
 drivers/net/ethernet/meta/mpnic/mpnic_init.c    |   7 +
 drivers/net/ethernet/meta/mpnic/mpnic_netdev.c  |   6 +
 drivers/net/ethernet/meta/mpnic/mpnic_netdev.h  |  10 ++
 drivers/net/ethernet/meta/mpnic/mpnic_rpc.c     | 147 +++++++++++++++++++++
 drivers/net/ethernet/meta/mpnic/mpnic_rpc.h     |  16 +++
 drivers/net/ethernet/meta/mpnic/mpnic_txrx.c    |  16 +++
 9 files changed, 472 insertions(+)
---
base-commit: 8bfefbc8a65696fc8ce2beb5b981bc3bfb298a7b
change-id: 20261120-mpnic-rss-e0c87735a08d

Best regards,
-- 
Daniel Zahka <daniel.zahka@gmail.com>

