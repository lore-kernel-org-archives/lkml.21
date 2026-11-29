Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795969136;
	b=grpwBk9Nks86y7DtUChKJSKhDsZaz6Ky2fqxxl16bpQ9kqS84jKxBv0/WmlchBWPIWlT
	 qZnU7hAEGTa554b74ovKbm6lXWpRqF6RbBRUKkq/+bWrwUCb0CmP8Ds6UfDnJXo+KOs/z
	 /Uxs+SMXViFK0C14FiI+z77v8dhgKmzCrrhXhY+I6ViXlDJOlQot+zLvMS2EjjrIPDnBo
	 5mNxGI47P/Bvuz0Z4GxOn5M3EzHq79D46kPkDyISmwIDUaLjSCPgOPIsxlKzXSFS93tEx
	 uU4C1jGRBNxnAWii3yJosvEsUZV+XVbVtrXwqLEkpDx7tJAJWnuIJojZqOE3avkIwvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795969136;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gEKrT5h9VYR5pGbJG96BoP+04UbdElIDp4sdY5/XPBI=;
	b=kBzL4YedMHCFd++arD60BrPu8jE15f/IP9LFDs7hGlCJmHAPIULwMqD52r9l3P8Hl6xl
	 Gk5YTvmzqbJ+mbSabE6Q60X3xeA668AFwFHvL3XA/4GwrZmYs5iLpXTZO5lwq23PdNx9N
	 zLWTokjQ9X/XBRooG7S0+2y0goes2xSdKfLJTkXrgwD18P6zQw0meiXkY/2kV0H0iItBX
	 I4mkINPDTb0dwBWw66ZbneuFPINN7uBU8iIWx5gBjKxi6lpMhrwDRILeFXFzT1bcC0ryW
	 hGTnVzxo4siSwAopgmEvd9K8bvSSda1xyZcUTjO/IWB5xvi2dcrW1tzFhR6uIz3CojQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andrii.net;
	spf=pass smtp.mailfrom=andrii.net;
	dkim=pass header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=BMjLhh82;
	arc=none smtp.remote-ip=209.85.215.225
Received: from mail-pg1-f225.google.com (mail-pg1-f225.google.com [209.85.215.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C481606A329
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 16:18:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C481606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=andrii.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andrii.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=BMjLhh82
Received: by mail-pg1-f225.google.com with SMTP id 41be03b00d2f7-cde827b7b95so3219293a12.0
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 08:18:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=andrii.net; s=gmail-2025; t=1795969135; x=1796573935; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gEKrT5h9VYR5pGbJG96BoP+04UbdElIDp4sdY5/XPBI=;
        b=BMjLhh829h8bxFQETvSUdqPchB7wfV7vJyPiB1UYwIjnQOCnw/eht5GARCdu5vhq12
         uLHXgS1qtaCOG1Ed6y4xzANvyTuiY67sae+iNE0a0Ptwdhw1w5WW0T2phFi8SC+dJZWL
         fTlM9hgcyk/nf2u5V9IPb+el73tN/Zg15MhebZ1xJU5wYqQO7fWEwEpcN3CHSYH9d96q
         rJfusRxmVPHsNFcLtHkADxpvLOOoq3En4o10yqnbnborJw3wNE+77S/MahsrGeW8ZO3t
         XBVKjSNO6o/FM6Sh4f7VDwSAHIHnqn1fTj5cd2P0+UNwQD7tw9N0xzRWiKoCIHF9FW5a
         cjNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795969135; x=1796573935;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gEKrT5h9VYR5pGbJG96BoP+04UbdElIDp4sdY5/XPBI=;
        b=TE4KgBH8EziVK8VoVfaqBcq7M8aASndUNLLK6NjqwXmz0opyGwgND56Y1UCOgChHQX
         p1mwo+kjlalpBajPkwjuBYEp0I7zs2D+yeGN0QOJXViyCqHfVQALTKNsaBIXXfB5dQDY
         b/vARmVA380TJyAmKhV7zc5I6gtHk0eWnpU6vK5OcGJ4Ke9vjt0fhDzr831+AYqe2iv2
         spdLaeq1GQ61cLRmk/vwnDQIGdNBIDk4NG9VAsSOqQYKuk6/pc4awXVBANERsA4+X97S
         n7y5eCp9n2sRr747YHVlp1QjlBsTgxkic8/C4pXqalkw0MsdtJeBn0gsdUI54Ym68Tz1
         zHjw==
X-Forwarded-Encrypted: i=1; AL+hErHslvT/F6fyLyuFo+qfVHAgJmLgXMDM9qDiu2Q3OWUc4/O/AGvg9BhlCQXWe8ZU98BB5Y/EboY3fIbXbNA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8j0YyWS+1dg9dHRa0WZkzGaXB8KV6PZob50+ExjY1Md/F5RN2f
	mYuE2YvrgwnQ+jiBETj+f4dcu5v3He5t53OciVbypYZdmvhdQ75kwWaBaE7GVK/0KnyucgMppE5
	ulZ/9MG68/lm/82OCTLldMfz0zeiBv8rV8fzrAx0tKGwxStCNp6br
X-Gm-Gg: AZFdTZenouH+S+kBJM+dhQfjvSZw/bQ4H/sbn0VCSywrjuu2yBi5ZmXio8zZ5nwO04d
	4Uf5ih2WKucc8qxlc7IxEPm6NUtY1T7kJC5Yye5NEwUiaUA4jCNprgmxMY/leZSn1ciWaJRCBRK
	+aXYicReutJWei8B4h6WEXQefdYdIjDbrEC+HNP8vSEfhNRMD2dFnzu24QBqsoXbjisBrrXxTLo
	RDGkp8bmi1P1DqvV2z4pCwZasZfYIa2bJFR3/TCCRQc5lHWTsLaNtBkisgdXzjB9ad0jrQOF9Ef
	65Fog8jio9pOPFfbYO4spSpHPFzm+J0vuK6xZwayuhXzLJOwkNlnTebLlZOtpF3Q3cT09gLqDii
	t8IuhZpaApzuyxHYP5MMjZoyzocU=
X-Received: by 2002:a17:90b:1e4f:b0:3b5:35eb:5e88 with SMTP id 98e67ed59e1d1-3b535eb5fadmr8790749a91.27.1795969134747;
        Sun, 29 Nov 2026 08:18:54 -0800 (PST)
Received: from andrii.ai (mac.hestia.andrii.net. [2602:f337:ed:4865:7374:6961:204d:6163])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b41ae59fa2sm19848386a91.8.2026.11.29.08.18.54
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 08:18:54 -0800 (PST)
X-Relaying-Domain: andrii.net
From: Andrii Tereshchenko <opensource@andrii.net>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>
Cc: Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Christian Hopps <chopps@labn.net>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Andrii Tereshchenko <opensource@andrii.net>,
	stable@vger.kernel.org
Subject: [PATCH ipsec] xfrm: iptfs: free the first skb on checksum error
Date: Sun, 29 Nov 2026 09:18:52 -0700
Message-ID: <3cb0955a-5a30-4c85-b032-c9a829131406@mid.andrii.net>
X-Mailer: git-send-email 2.56.0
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

iptfs_first_skb() returns a skb_checksum_help() error without freeing
the dequeued skb, and its caller moves on: the skb leaks, with its dst
and socket reference. Commit 8579d342ea2b ("xfrm: iptfs: add
fragmenting of larger than MTU user packets") moved this check out of
iptfs_output_queued() and dropped its kfree_skb().

Free it and count the error, as the other error paths do.

The patch was written with an AI coding assistant and reviewed by the
submitter.

Fixes: 8579d342ea2b ("xfrm: iptfs: add fragmenting of larger than MTU user packets")
Cc: stable@vger.kernel.org
Signed-off-by: Andrii Tereshchenko <opensource@andrii.net>
---
Found by an AI code review agent. Validated with fault injection:
failslab failing allocations under skb_checksum_help() while TCP
sendfile() traffic crosses an IP-TFS tunnel. Tested the same way with
kmemleak: the skbs leak without this patch (3 boots) and nothing leaks
with it (2 boots, KASAN, panic_on_warn=1). A selftest doing this is
available; it needs kmemleak and failslab, so I left it out.

 net/xfrm/xfrm_iptfs.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/net/xfrm/xfrm_iptfs.c b/net/xfrm/xfrm_iptfs.c
index 76272b0a18296..24f2f25ec4fdc 100644
--- a/net/xfrm/xfrm_iptfs.c
+++ b/net/xfrm/xfrm_iptfs.c
@@ -2132,8 +2132,11 @@ static int iptfs_first_skb(struct sk_buff **skbp, struct xfrm_iptfs_data *xtfs,
 	/* The opportunity for HW offload has ended */
 	if (skb->ip_summed == CHECKSUM_PARTIAL) {
 		err = skb_checksum_help(skb);
-		if (err)
+		if (err) {
+			XFRM_INC_STATS(xs_net(xtfs->x), LINUX_MIB_XFRMOUTERROR);
+			kfree_skb(skb);
 			return err;
+		}
 	}
 
 	/* We've split gso up before queuing */

base-commit: 1213df0bc5993e479706c5eba5830243d778f164
-- 
2.53.0

