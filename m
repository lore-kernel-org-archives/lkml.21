Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796076969;
	b=KfCoXjbGx5xT6OyrZFopM62UYioQeziaCtSk0UCi3Jc81xhQb9vhV466dcT/SHpbvkRn
	 es7WnGtjobKg7sByeO8zWtEFk6E3TUWjT4wzalpjJyVQp9+oPVFR77WO4vI3PkXldNp3Y
	 0QyZ4TmtriOpSXKfBManL/PrK1Z/2DOHPJ2v2Sv9JD5boLRNRjOukV69LZAn4xfRJH/S1
	 77yrvuipgJkfDG/XeUaN9ibT3gZoBCz5fzllk7WlTOmum9U8j08vFWiOnGTqYhu1gczZ+
	 Y36SZAyJrcdYqVGcWd2CyaFmoYNkxWmMCq02/0weCWFoitv7OxRumnGfVLqg9b5juKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796076969;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zVkti88LXOvF/K1bvp0asd0Y1FkiPYUub1s78SUkABY=;
	b=ZwwWFxaOsYuPaHJkiZiuek9Cn4GMJDr7KZcOgGqi7yUfO9H9/MFfEMZpVVCdR34ch3jt
	 wfbher4vksP7/Nco3oQ2eiKrSNOrzu+DrVXSdWQxj1eTWs0ZFcE6qD/Qs4Gj+B6M4jWIw
	 eAbBn50KF7AbGXAyWMDznSYy2eXMqg3uizbBEAY5VmGyPMLgjy4ezwxeSGdS3jBW4+24f
	 2wRs6c/KY9JpvNmuS0Ivo7WkCX91mdUdJbQezO/EhEmTMyZ23OQ89icODQEJNlEYpnRtr
	 gsUDrKAPPxL9MRASCAAXoR6LDByF7TeY4VcuJkIuwj1zGYYuA5hagzNXjQ2rv4xAxww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asu.edu;
	spf=pass smtp.mailfrom=asu.edu;
	dkim=pass header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=asIAHYCS;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8303606A325
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 22:16:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8303606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=asIAHYCS
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1a2761c69fbso18311020c88.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:16:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=asu.edu; s=google; t=1796076968; x=1796681768; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zVkti88LXOvF/K1bvp0asd0Y1FkiPYUub1s78SUkABY=;
        b=asIAHYCS6HJgwJSr0/cOdzjmr9CZ6TdAnMDl3RaCwN6MJI8pnJ8r9MkoB8/rmcFUEL
         Pw7zTD8crLLVJTIsSuLJYIRBUkYnIWTz/807nPR0k/pd73x7yoM1BUzgZ4V3NpLnOv+8
         kvq12t5yOnAWWUMCRvMFDxcsnpzXaHF/25JAJgqQDRbrvRZL9Xr6lvVP8PrSD9qlU6NQ
         0dOrfyWNACA7PJdQZa2fMSEFGvyq0Fd4J4YSLlWUJtGzq3aktQLHUijyVoD3vy4GX13m
         PjhrlHzNriSctAHUSHgPwd4svVf8wAWFmQ4y9vyHTKBfNt1kA1JbSXw9AyFG7NJ/1Ghc
         KKvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796076968; x=1796681768;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zVkti88LXOvF/K1bvp0asd0Y1FkiPYUub1s78SUkABY=;
        b=dgbYClxkFRb4+S0S1Cp3y0zFc3xiU5dhPN6+vLzDl97816lEMYTePh4LNnGyaRQ4Fw
         BrOY7kXd/g8m8i2dFb+Ea4obmFz2rRdAg+uJVd7g+J/N5Z/mlxaY5KFP37khLHiuPnJT
         Xi7O5FTWRhCoW7lW4G/Vbc2QVb3vOIG5CfHfGB4BLDhjrZiGah3DjiD5sUHJVcraXUZz
         N06/B0vvdnWJjRlLkquTkQJoiwMsYCoHPM0oG0BvkJfR386rdzfbaAMYWRMDSD26KZYt
         g4OULEwMid7qcr26KodL5NvbkJVOxDgcj8THAS6Y5D1xb3poJNbtQ7BhPe+K+3Y0F41f
         zXiw==
X-Forwarded-Encrypted: i=1; AL+hErFtvqedal5YMNgkSHSc9krR2nbvTnQMbp4LQgUGC34079NF07ARetUblxJiA0idRo5Zz7CA7WQsVm6TPqo=@vger.kernel.org
X-Gm-Message-State: APuU4Z8cibTiQII9RH3hwzxcX6L7WnIKgOViGzaEqAvwhgdDkGh+XFuV
	lL1B0krmAA++LCU/8s1Z7+s6rQdONwYe8oMJixUX05PqYhoDijCz56hz3k9voqNmtA==
X-Gm-Gg: AZFdTZfm2sFzFCRjczCe5oA9Sr00Jwm0SAuy0SH4n9kofvBh7bn2goKjlEi7EGWyfmU
	+HWx3bDqfTAuV2K707kmtSsDrhxbfEaV5APH5fKIb+EsQ5GtBsVvOemOPmcAH/6DQ6XM33SEvj1
	HE6OaeRuuqM1Py47/8SR8S5GJD/TPNZocfHipWmjGWtFD07rYZwi3mOVJGN+MTgMS2C8lqlU/RF
	33aq81EmXvLOYv2lT3s0wMPapQOKyHUpS5QeGwQ6OcQ8CAwBUTeasZ4rqqOfjIFxvxljRQa9SH9
	Qinag2WSED/IoEy/j/Mj5nC6VYAu+4AaH7N+6X+4akM301ATDLjvUwDTH4eDVkKS4NWTyyDp7zm
	SWFYL9wYSuM2aZwgwS4r0SCDU2xybcmuXh5/yrodC5Whsyn2FoypyO81/kuB+QsIgDRIpo2oplR
	CKrNKPMAb8xYeguxIFrRlg2kk1wZc6yzNjMnBP/xu+VOmzgLjiipgkKXBMxKfjqXmjctjsV+d1h
	pkqbEdUI0uTtr5TPjxrdh33mc0ShJhNayswaDl22tJ3RrXf5fnR6zB+1JEgKa1b2m3RiPEz/dpk
	LsVbO763V7rfdYSF4Vm2MkHLFoYGkLXyg9DFMdD2Xh19Jo6YthOf0BiEDjwz/UNzGy2G
X-Received: by 2002:a05:701a:c972:b0:195:c6c2:c6b with SMTP id a92af1059eb24-1b556916d9amr34271623c88.35.1796076967830;
        Mon, 30 Nov 2026 14:16:07 -0800 (PST)
Received: from p1.. (209-147-138-4.nat.asu.edu. [209.147.138.4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e99fdsm118747879eec.5.2026.11.30.14.16.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 14:16:07 -0800 (PST)
From: Xiang Mei <xmei5@asu.edu>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>
Cc: netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	co+b1976ad70cba359d@bugs.sh,
	stable@vger.kernel.org,
	Xiang Mei <xmei5@asu.edu>
Subject: [PATCH ipsec] xfrm: delete the offloaded state on the xfrm_state_construct() error path
Date: Mon, 30 Nov 2026 15:16:05 -0700
Message-ID: <20261130221605.663236-1-xmei5@asu.edu>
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

xfrm_state_construct() runs the mode's ->user_init() after
xfrm_dev_state_add() has handed the driver a raw pointer to the state
(netdevsim's ipsec->sa[i].xs, mlx5e's sadb entry). When ->user_init()
fails, the error: label just drops the last reference and the gc worker
frees the state via xfrm_dev_state_free(), which never calls
xdo_dev_state_delete. The driver keeps a dangling pointer and the
hardware SA is never retired. iptfs_user_init() returns -EINVAL for a
non-zero XFRMA_IPTFS_PKT_SIZE no larger than header_len, so a single
XFRM_MSG_NEWSA with XFRMA_OFFLOAD_DEV and XFRMA_IPTFS_PKT_SIZE=1 is
enough; netdevsim's ipsec debugfs file then reads the freed state:

  BUG: KASAN: slab-use-after-free in nsim_dbg_netdev_ops_read (drivers/net/netdevsim/ipsec.c:42)
  Read of size 2 at addr ffff888010e31b42 by task exploit/146
  Call Trace:
   nsim_dbg_netdev_ops_read (drivers/net/netdevsim/ipsec.c:42)
   full_proxy_read (fs/debugfs/file.c:379)
   vfs_read (fs/read_write.c:552)
   ksys_read (fs/read_write.c:696)
   do_syscall_64 (arch/x86/entry/syscall_64.c:89)
   entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)

  Allocated by task 146:
   ...
   xfrm_state_alloc (net/xfrm/xfrm_state.c:738)
   xfrm_add_sa (net/xfrm/xfrm_user.c:933 net/xfrm/xfrm_user.c:1072)
   xfrm_user_rcv_msg (net/xfrm/xfrm_user.c:3934)
   netlink_rcv_skb (net/netlink/af_netlink.c:2585)
   ...

  Freed by task 48:
   ...
   kmem_cache_free (mm/slub.c:6764)
   xfrm_state_gc_task (net/xfrm/xfrm_state.c:621 net/xfrm/xfrm_state.c:638)
   process_one_work (kernel/workqueue.c:3495)
   ...

Call xfrm_dev_state_delete() before dropping the reference, as the
xfrm_add_sa() failure path already does. It is a no-op when no offload
was installed, since xfrm_dev_state_add() clears xso->dev on failure.

Cc: stable@vger.kernel.org
Fixes: 7ac64f4598b4 ("xfrm: add mode_cbs module functionality")
Reported-by: co+b1976ad70cba359d@bugs.sh
Signed-off-by: Xiang Mei <xmei5@asu.edu>
---
 net/xfrm/xfrm_user.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/net/xfrm/xfrm_user.c b/net/xfrm/xfrm_user.c
index a5fbe38839c4..d680de14ee4a 100644
--- a/net/xfrm/xfrm_user.c
+++ b/net/xfrm/xfrm_user.c
@@ -1050,6 +1050,7 @@ static struct xfrm_state *xfrm_state_construct(struct net *net,
 
 error:
 	x->km.state = XFRM_STATE_DEAD;
+	xfrm_dev_state_delete(x);
 	xfrm_state_put(x);
 error_no_put:
 	*errp = err;
-- 
2.43.0

