Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.115
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796712073;
	b=Bx1NeoXWKzkfP4EpQrTtS/wg7habdCv5I/LlWcURY2eYUwYTLKX0dTgVGS8H/Bn1lZqp
	 LYjfWsWuhfheYxJDlxRbQ0TgIf0zU19gcxHFO/YqdZ4QaFT2NgHHsqEXhdury7K8AKOn2
	 Wps7gqeIHLXY2Yoy/PBBuizfGxtuQ+nzulBtEREMZ0QgZkAdYjFETuA301E6qTFX52tVq
	 NHmiWBHJlnHuL/4fipL7CXPspFN0AHbeUAyU/fCj4rHZ5MlqB2hm47HiVG8nDERpRiw+k
	 IiensxvjXIu3Gx2G2W/EP6u4DC9aWtX0D0jFleQZ46pWwvpaM1UGeSJvjm8DANgDpPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796712073;
	h=DMARC-Filter:DKIM-Signature:Subject:From:Date:To:Mime-Version:
	 X-Mailer:X-Lms-Return-Path:Content-Type:Cc:Message-Id:X-Original-From:
	 Content-Transfer-Encoding;
	bh=XtJKgo+RszghkC7bQmfmvsJJIC7OGVOT/obVlILJyU0=;
	b=zQu/MyGUY7jt8tWmuVUXUJpUATJtZ/2TCxvceMFd0y3IwNt/KXDNGdTH1a0NuVVFJP3l
	 j9BJEQlmL4muVH4XATFpz+ewf8KIhD7KxT8vAiGa3P2WIqiv/5GyWVl9l20i7qigV9n8Z
	 Gk3PrjjcKg/MuoVO11tkXM+hHxNIGcvGv4uMTzogijPrx4ihPlJwgSwE+6lxthmO+Vn1j
	 mtc/QVf+EXdOcef/gJlqwEhMbGGltesQe51ONiVom5ewJdWXW6C+aXTIXSZz2N9JzVBFL
	 eSmRGSGWn6RI2QFxzDTNaNm7Rij1vRfaoj9Ld/cRToMwKX4G0kVcjAGv6NXBkWE54FA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b="V04s/rMU";
	arc=none smtp.remote-ip=209.127.230.115
Received: from va-1-115.ptr.blmpb.com (va-1-115.ptr.blmpb.com [209.127.230.115])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 406BE606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 06:41:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 406BE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=V04s/rMU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796712067; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=XtJKgo+RszghkC7bQmfmvsJJIC7OGVOT/obVlILJyU0=;
 b=V04s/rMU27Cojw7fk5N8EhZwaQmwleHrbCB4zZHsRWdxVX1tHKqmr+82xfq4uPE98kBp5o
 wOwfzgVqv3DwvcEeJPQ3Y9g85LXXvCj8A+MpItywjLo4bEEuK7OdFOjxAbuuVPNU8c9Sxt
 3JS4n3+nAGz69d8AuCnlG5BPUv4GQmaOJTzWgWS6c19kg2hMkc31drF0jZGex0/GWAVZA3
 z3iIu0eh2fjZupCmOmlnaCNgejI3r9n5+wQD9MBSs6ppv4xS5LrIgeA4bUTvkvOn21vYOL
 Spl0nDeKvxJRoHoJQ67EG8Vc2N+BkQWMeB/fNYw/51ak9YHJf5ojagBpYt8CHQ==
Subject: [PATCH net v2 0/3] net: reject oversized skb head allocations
From: "Zhao Gongyi" <zhaogongyi@bytedance.com>
Date: Tue,  8 Dec 2026 14:40:38 +0800
To: <netdev@vger.kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
X-Lms-Return-Path: <lba+26b17a681+aa8497+vger.kernel.org+zhaogongyi@bytedance.com>
Content-Type: text/plain; charset=UTF-8
Cc: "Willem de Bruijn" <willemb@google.com>, 
	"Jason Wang" <jasowangio@gmail.com>, 
	"Andrew Lunn" <andrew+netdev@lunn.ch>, 
	"David S . Miller" <davem@davemloft.net>, 
	"Eric Dumazet" <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>, 
	"Paolo Abeni" <pabeni@redhat.com>, "Simon Horman" <horms@kernel.org>, 
	"Haishuang Yan" <yanhaishuang@cmss.chinamobile.com>, 
	"Narcisa Vasile" <narcisav.kernel@gmail.com>, 
	<linux-kernel@vger.kernel.org>
Message-Id: <20261208064041.21819-1-zhaogongyi@bytedance.com>
X-Original-From: Zhao Gongyi <zhaogongyi@bytedance.com>
Content-Transfer-Encoding: 7bit

tun, tap and AF_PACKET can move payload beyond the page-fragment
capacity into the linear head. Check the final aligned head size after
choosing the layout and reject oversized allocations with -EMSGSIZE.

The original TUN warning was found by syzkaller. The TUN code change in
v1 was validated in an x86-64 QEMU A/B and is unchanged in v2.

Full x86-64 W=1 builds of v2 on the stated net base passed with
allyesconfig and allmodconfig using GCC 12.2.0 and CONFIG_WERROR=n.
tun.o, tap.o and af_packet.o compiled without warnings in both configs.

Changes in v2:
- Add separate fixes for tap_alloc_skb() and packet_alloc_skb().
- Use the introducing commit for each Fixes tag.
- Rebase onto net commit af0e40825a48.

v1: https://lore.kernel.org/netdev/20261129020508.70428-1-zhaogongyi@bytedance.com/
Review: https://lore.kernel.org/netdev/willemb.30d4ad4cfe4a3@google.com/

Zhao Gongyi (3):
  tun: reject oversized skb head allocations
  tap: reject oversized skb head allocations
  net/packet: reject oversized skb head allocations

 drivers/net/tap.c      | 5 +++++
 drivers/net/tun.c      | 3 +++
 net/packet/af_packet.c | 5 +++++
 3 files changed, 13 insertions(+)


base-commit: af0e40825a48afcfc42e15c65d1235b6e1f6981e
-- 
2.39.5 (Apple Git-154)
