Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795974651;
	b=X7P1LVChQOMMDCOYtw+fZSuIPTL8Z6Y33yszgviOHD9Zu6dVpjo8BZe0cYY4Hk0uFhVH
	 PTeUX93rQB77xgIuV4Zs8aXtwzsJYf60tHSEuetqF/QCFlxfympBK7IzKGyW9ZXds1uGl
	 YjHQg3IcrX3GBcMCLlQJgnx05Dz6v9bJssj53WTq+vv4Gnffartrhg0ji/8jWBkH04xo3
	 VhV8vksmwrDkVjqJRE+xobB5AExHbmGkH3etuj2fLzqctB7dkOoXAmdJuEPPimI5kHyji
	 SOJn/4AYy/+iZ8GrsUJQeQrBHPuHe0WRLqnqT9jmvrGnDrH2qa2TF4y/GV8Of1rU0BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795974651;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KpNz6n7cuQySkyOVTm3JjT6IziuXTngYertWKTKxDOE=;
	b=FjoDdjq+bgjVpva2i1sHIXN2Ek3ZtQv3pheXjrcBjyvw7swNrj653KWHqMmZfCcvemDl
	 9TgRzbHSC1Rg/5zdNPPUCdumuYph1xpfVXHO/Vlk+ukrcjgWXg5Gec/VhDsGv/Z1E8GPo
	 tEL5zJNJ9F0ksiPjTvy7tfuw3evtd+XZ1biRER7S8t6C2hlZtVoKeFIy+nWPhg2JKk2gK
	 zmLQr/+fZFxdVDahLmsZ+KSYwB6UtCzRyLBVXj4DOjBAiQwaNI6hIsPOuqJqM4oBefj2V
	 MW1G1emR/XDD59QVfgMchVvdWn2AgYVnZ0H8V1LsJIEXWQ8MlfkJOcOp/rSuUyyfDLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=bNmfiowp;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62480606A33D
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 17:50:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62480606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=bNmfiowp
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38692f62b22so14158346eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 09:50:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1795974650; x=1796579450; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KpNz6n7cuQySkyOVTm3JjT6IziuXTngYertWKTKxDOE=;
        b=bNmfiowpT6qlBL372Z2xkFE+vSkyA2PGSxxbNu3i3YZMRRU6ec+TYYAddeJYwppf37
         NF2DGEvGQplQ2jI3lh7oMS0f0BrkOpA7ncH9kd/gYAmtlJKz1lEl1bA2QaUQKuGpt2RJ
         Mo24xQ8UdxnGIMB7SARg9cenAam9HwH6ZjJo0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795974650; x=1796579450;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KpNz6n7cuQySkyOVTm3JjT6IziuXTngYertWKTKxDOE=;
        b=v4HXwY/2hjPPyrwGBciebnXi3IALB7Mtf/8g1Q8jRrGbs3KjM5lWvfYvx5436Mvtwe
         h4GBtdYfhvM+Wy3uUUS/UVKLC8Zu3hcwX5s7UE6IGcI4JSEYTVRy0QVkbU/dUl+FusBu
         tK9AzdwnxHkeVf5Ibv3Xxe2S6Px0ghVytm2UED4XXXRItZpmKVCkg6ddeTu76IbnOfyz
         TqkPrBk9ulvF9aFxBTSCtNz+Z84p2CwzZ8p2RnWWsr2sY3Idy1sr77xpQ7v8fV2JbIP6
         mt4Ci4rF7+wO/Kr2e3cI2uNJO9paLOnL25B4BUKTKVBd1aArKQr+ziteJ6bf+jWn4vNH
         4Qzg==
X-Forwarded-Encrypted: i=1; AL+hErGf1GsQ0p/0vUUEn7SUrYEK8zIwaL6IiU6rpwgZw9eMQ2OykYcUzvBUrmc2uqXlldfzCqyPIHp9ITGGakw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9YjNJAZSCFKwpTVWcVmWJwql2HXXHL70S+I/uYiuERQXbPFzX1
	lvrdYO3H/brJCRliPEGoU08bMVhTRnFrGnihU689D0wstDUjcxkl1ShocJRp3QemixE=
X-Gm-Gg: AZFdTZfindk8jH/lIZV9stbA0jty4AcbkXoPUsdxqmbJipnjEmayv9NEzwTtsjD3VIl
	QV+eekTFy9HfsnZDwLDuwZ4mGQzsIOqGMbHBx8FszHcTlzNM4rtpwt20yJJkv7xwpRvMyVU8sD5
	O9qu2BLqdoEWIEIv6XRYzmrj+EwPXPdM/JFtdZyFU1q4YZ41CeYBRpryWt57tQK/lYKttBLoujE
	KSwBRr4ahsqaiCfOgfGNIaCeLQ5bUCBNZa84guNDYw3siUcDtMzC2IW8p7nTe7VlNhqbgZvVp18
	qgSEQ4JyCGrF1NTcck9TG8+AZd9MqnDBFeZwS06YctHvvyz5OBHq80iyBCey+muLu94mdbfSJy8
	GDi+XmpKGHhGO1y6fjZbRN/Bj+IQ6g6ppbk/DrOqgZdGTIx9DYyBJ1M0fPnkOAPy/Kxy4X0E6Sl
	OVKXPs9nH5Qj30pei4hWibLqN7BODOs73cu/1Q8Aq1KqLET4Ps4n6Mz3nqG+MktqriRpiBcL/4Q
	ifV5x16ZGjt94qvzzwc4ZGkf81HNkAlfQhxmFbaS3mIdsuWFi5hD7QHp0O83NWZRy8ec7jCyuQu
	mpj8fsGKNyyUOPuCQBjm98dTpMLqlJwLmJsM8iq2nOx0DOt7KN6jCrJKZui7oC1b3UCj8Stodkj
	q5EwCO7kMr++fepRtXUvcRe+5pGl4Fhy/2pYxT7GyQGjgqXNaEVQcFyodtZjEEvLhK8n39/kp1Q
	wAOnbKnaiWyg==
X-Received: by 2002:a05:7300:c00f:10b0:384:bc32:fe6b with SMTP id 5a478bee46e88-3856e63b194mr35770211eec.13.1795974650517;
        Sun, 29 Nov 2026 09:50:50 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386d605c894sm35681030eec.2.2026.11.29.09.50.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 09:50:50 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	linux-nfs@vger.kernel.org
Cc: NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: [PATCH v2 1/3] SUNRPC: name a listener socket before publishing its transport
Date: Sun, 29 Nov 2026 23:20:39 +0530
Message-Id: <20261129175041.1907678-2-piyus@iiitd.ac.in>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261129175041.1907678-1-piyus@iiitd.ac.in>
References: <20261129175041.1907678-1-piyus@iiitd.ac.in>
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

svc_addsock() publishes the new transport and then reads it back:

	svc_add_new_perm_xprt(serv, &svsk->sk_xprt);
	return svc_one_sock_name(svsk, name_return, len);

svc_add_new_perm_xprt() puts the transport on sv_permsocks and clears
XPT_BUSY, so an nfsd thread can pick it up immediately.  The socket need
not be connected: an unbound AF_INET SOCK_STREAM descriptor passes every
check here, and for such a socket svc_tcp_init() has already called
svc_xprt_deferred_close(), because sk_state is neither TCP_SYN_RECV nor
TCP_ESTABLISHED.  XPT_CLOSE is set before the transport is visible, so
the dequeuing thread deletes it at once and drops the list reference -
the only one a new transport holds.  The svc_sock is freed before
svc_add_new_perm_xprt() has returned, and svc_one_sock_name() reads
svsk->sk_sk out of it:

  BUG: KASAN: slab-use-after-free in svc_one_sock_name+0x23/0x150
  Read of size 8 at addr ffff888026d502c0 by task repro/9512
   svc_one_sock_name+0x23/0x150
   svc_addsock+0x38d/0x3a0
   write_ports+0x608/0x9e0
   vfs_write+0x218/0x810

  Freed by task 9512:
   kfree+0x1c9/0x660
   svc_xprt_put+0x398/0x540
   svc_addsock+0x37b/0x3a0

Same task and the same write(2): the free is at svc_addsock+0x37b and
the read at +0x38d.  It is reached by writing a descriptor number to
/proc/fs/nfsd/portlist.

Format the name before publishing, while this thread still owns the
transport.  Nothing between the two statements changes what
svc_one_sock_name() prints, and the transport is still published when the
name does not fit, as before.

Over 500 attempts on v7.4-rc4-00571-g9437ee8b6cf6 with KASAN and
kasan_multi_shot, 483 of them accepted, this fired 29 times.  With the
patch, 490 accepted attempts produced no report.

We found this with a syzkaller-based fuzzing harness driven by an AI tool.

Fixes: b41b66d63c73 ("[PATCH] knfsd: allow sockets to be passed to nfsd via 'portlist'")
Cc: stable@vger.kernel.org
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
---
 net/sunrpc/svcsock.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/net/sunrpc/svcsock.c b/net/sunrpc/svcsock.c
index 498c5096eef9..17116b188db1 100644
--- a/net/sunrpc/svcsock.c
+++ b/net/sunrpc/svcsock.c
@@ -1660,8 +1660,10 @@ int svc_addsock(struct svc_serv *serv, struct net *net, const int fd,
 	if (salen >= 0)
 		svc_xprt_set_local(&svsk->sk_xprt, sin, salen);
 	svsk->sk_xprt.xpt_cred = get_cred(cred);
+	/* svc_add_new_perm_xprt() drops this thread's only reference */
+	err = svc_one_sock_name(svsk, name_return, len);
 	svc_add_new_perm_xprt(serv, &svsk->sk_xprt);
-	return svc_one_sock_name(svsk, name_return, len);
+	return err;
 out:
 	sockfd_put(so);
 	return err;

base-commit: 9437ee8b6cf607e883b36e44bd755968daaebd48
