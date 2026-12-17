Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.218
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797490639;
	b=wNHIaQ1f1j6hnNjy4l29eUGHC94H2Gu+hI+D70dxsAnMBITSJMR71mTkUEsw7PmaeeQl
	 u21VzftHdufCP1ketw5yD6t8aQ8nxrSFhTTSkg9IViMqGac3GXlOQ2r9Xknus2xuYzWAN
	 B3giyJd03cNLgGfmMvYJ5YQvCghEQen1XdEXJgLQCP5+ApDs3OfXs6Wt1Q+oPu+zVv4Na
	 ip4lXB2dl8beqlIRaJ9OwuBZNytrUch0fbZ7m+3lSt3YQG5xGKNml0naQkLfuU+xXfXYd
	 YS+57GKoJOusD7VOoyKaSJtuyjIFgrXp/56/z40xl6+E+2mDulHlVbIA+vspSAWKnuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797490639;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ZX/7nXd3Vgq5YeUd3VzlMsgOhFtbQmYnZmaGlHunwYc=;
	b=2fRh/avgmOs9KR3EnyxUXKjh3zft3960ENHi9rD6/QpVLJLIBHXXvTHFERmkYe4yS2Bm
	 hC4jwSEBqx6wauLNv5uvFtBToec/NwgmvQ1Ru2+r82QJeUiioxHwgt6LsRg+qKJ+yZq8S
	 hHkmBZb8GyQ/LxuIjcWsatYOKO61St/L8aFm+QtXXgZqGE132GmGI1OI6RKaNc2AY2N9f
	 QWPjNhNZ/+Zns+jRDIl0eT9jqTFqEvXg4l5rfPk+Ubav8cISpMkIe0Oj0QU0Ujs+Qiom+
	 vZ4o+TG8zm/u6vNHm86A3ZFwajWCVazX1Dt1gHYF9rpFz2wGPpF+fK4GxoYKCdY0TSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kaihong.com;
	spf=pass smtp.mailfrom=kaihong.com;
	arc=none smtp.remote-ip=115.124.28.218
Received: from out28-218.mail.aliyun.com (out28-218.mail.aliyun.com [115.124.28.218])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 510B8606A32E;
	Thu, 17 Dec 2026 06:57:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 510B8606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kaihong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kaihong.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07090046|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_alarm|0.00710205-0.00109279-0.991805;FP=11966759159285796836|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033024159255;MF=wangxiaolei01@kaihong.com;NM=1;PH=DS;RN=16;RT=16;SR=0;TI=SMTPD_---.kPuunKN_1797490626;
Received: from nj-vm-261.pxvirt.local(mailfrom:wangxiaolei01@kaihong.com fp:SMTPD_---.kPuunKN_1797490626 cluster:ay29)
          by smtp.aliyun-inc.com;
          Thu, 17 Dec 2026 14:57:07 +0800
From: Xiaolei Wang <wangxiaolei01@kaihong.com>
To: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	almasrymina@google.com,
	josef@bacik.io,
	wangxiaolei01@kaihong.com,
	arnd@arndb.de,
	wang.zhan@smartx.com,
	nilayvaish@google.com,
	daniel@iogearbox.net,
	fw@strlen.de
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next] net: net_test: align frag_list member buffers in gso_test
Date: Thu, 17 Dec 2026 06:57:00 +0000
Message-Id: <20261217065700.3594950-1-wangxiaolei01@kaihong.com>
X-Mailer: git-send-email 2.34.1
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

where frag_size is the member's logical length.  The non-uniform layout
uses 1 and 2 byte members, so build_skb() ends up with skb->end == 1 and
skb_shinfo() pointing at page + 1.  The skb_shared_info is then not
naturally aligned.

That is normally harmless, since build_skb() only does a memset() and an
atomic_set() on it, both plain accesses.  But with SG enabled
skb_segment() clones such a frag_list member, and __skb_clone() does
atomic_inc(&skb_shinfo(skb)->dataref).  On arm64 the LSE atomic needs a
4-byte aligned address:

    Unable to handle kernel paging request at virtual address
    ESR = 0x96000021
    FSC = 0x21: alignment fault
    pc : __skb_clone+0x4f0/0x6e0
    Call trace:
     __skb_clone
     skb_clone
     skb_segment
     gso_test_func

Request an aligned data area, keeping the logical length unchanged:

Tested on arm64 and qemu x86_64: all gso_test_func
cases pass, no oops on arm64.

Fixes: 4688ecb1385f ("net: expand skb_segment unit test with frag_list coverage")
Signed-off-by: Xiaolei Wang <wangxiaolei01@kaihong.com>
---
 net/core/net_test.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/core/net_test.c b/net/core/net_test.c
index 80b41a2b6d7f..6985c110ef02 100644
--- a/net/core/net_test.c
+++ b/net/core/net_test.c
@@ -429,7 +429,7 @@ static void gso_test_func(struct kunit *test)
 				page = alloc_page(GFP_KERNEL);
 				KUNIT_ASSERT_NOT_NULL(test, page);
 				frag_skb = build_skb(page_address(page),
-						     frag_size + shinfo_size);
+						     SKB_DATA_ALIGN(frag_size) + shinfo_size);
 			}
 			KUNIT_ASSERT_NOT_NULL(test, frag_skb);
 			__skb_put(frag_skb, frag_size);
-- 
2.34.1

