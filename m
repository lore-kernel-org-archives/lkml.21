Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916049;
	b=sDBLMhwLLUhSAs5/hdzIIHLMj+p9hVnJ96EoHcwXp2F6QQk6ZKpEBjIt52Q6DfAR2mSm
	 HV1tu37wcSUN+8mB4OII3m7flguXvPnDW8KCyUDEqGExlAIEdRUj4Eubet5q1qBugxsKg
	 L1q9+1AJntL6IQEuNtlAl3xUQ3ESnCVRPF/YrKe4gXiTRpIPuxBxaX78NuOj9iy9zo3Vu
	 G9JnWInkM1qjzDYxnBocMWXRdBpaDXKdW9nDU2QEtBer9HeZiGthwj9U0B7EWpbtvLPH3
	 MQKEd1ViADCCS4w6NBv6vR3tL0mILQobefc0UOn0Z7mysXlG+3DOKz+dYbNxu5Vr9Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916049;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+Gwl2Z78yX471IS+y2sqbobXqnd6K73EuIzPO2z8vg8=;
	b=rxo12zOAFEAA0uEJgli4ftlaw5A6cd1p+L8nct5jpaITA9J/PMpvlt0mbE79nW+RPNkq
	 2lGskXa4xoab1BziH6RS4qhBOk+xiq5WFfVSO7cRTTdFpktIWHMtZCm9m81CTLvU5Quz+
	 1DK/93tMhONVM5hHV426mPR49lYQHnwTMId5XnXOFjjmKyB4jzHKjnwcmmXlLwXj/Qat0
	 U1c5JAX1sAs7kIeKB89eX0I1z91G5fkFhlyTQqJji/RngDqipMYHKJl9mJZpy58fPp+4y
	 2XvIOSLBHa84XMPhk+V14NeBCwrfhJ1qD4Zs3ZENwchhKt2PNIOeaGquNVOp7l8jbag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asu.edu;
	spf=pass smtp.mailfrom=asu.edu;
	dkim=pass header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=VWdGjReS;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 205CE606A324
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 01:34:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 205CE606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=VWdGjReS
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-33fb4680717so7693849eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 17:34:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=asu.edu; s=google; t=1795916047; x=1796520847; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+Gwl2Z78yX471IS+y2sqbobXqnd6K73EuIzPO2z8vg8=;
        b=VWdGjReSpqj9tEWAw2x2dn/hFR65MD4BteQXIa5loEHzgme8AMNzbqi7T7GTUoB8sx
         GiSxJWoVxN1edhv/GELmtfuIaxfM+wvs4gPA7MDcYQ2eQ0h4Nuk4oYlohfMY7bU+ERqz
         +6MoQOtei2GJR3kX+Obci9Uxjrh2J4axWU/Mjg4fa9ATVNZ8jdd1HzgYKsxohgz6F8BH
         cYW/iU2sXN5VxKd7VGnaB0lYWstD9Gyp+/skriWLnoXZHXczx5lHz6owKyf053Ll+CMF
         YYGeGWOImj7GsB3PS6/QRv6L5MTYpq0RzKsT7cl1CImCDw4UuBGb2W2Nq91aL5763MkC
         vOTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916047; x=1796520847;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+Gwl2Z78yX471IS+y2sqbobXqnd6K73EuIzPO2z8vg8=;
        b=Tj1pTY8VkRLCL/XjqGg9NHFd6n6/RezffjluKPehvGr8ntiU3Mso6OXffttL2Gq9gt
         TmOUdcRcQD/IuOTEpjxsPaGb7amErV6fKMBF38ZSyeLjjv6b8H0BHKfNibivkSJqe3+j
         B6QAkwLW3FY0AUtMOedvusRcaKn+IgacAt3zlkheDWdPFF0eaIdjKQnhg1O0XNkfYtCd
         RQCjanmybZ6Yc8LBtZo6A5UgyyPNUHwFHolEPXvOzY2V/4GOx/FkNhhFcCSiJ9RE0+8C
         5NaB1QiSkMdVohOyL/y8en3ncaiiqERKZJ3aSxJCMWJUD6tvQ20y1+zg3uMp6HFY4zhW
         yS4w==
X-Forwarded-Encrypted: i=1; AL+hErHXTonCmOZvc29elZcMY0u++OJZpkVo/f3qj5bfLJJHA9BVSJm49XOSwY3f/FXvfar75jm7LZzJtn3oaGk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/lU8CU4AddYLCfRJd4hgpOIEwYrNf17qzgcpiGlmp+DoRkDgBz
	mILR6HZ6D0FEmvBZXn9l0BzWKhswpqCLvV5VcdknJwqgOyuI5MlR0nQWZL/q9A/jEg==
X-Gm-Gg: AZFdTZdU4I60ICxgOrMgrIsoVeUiyMUG4yrZ5NSriwUrOKrPfWjmr3/5kG9uqpW1MdC
	Yd7edY1yT9Ul2oJQpNwEGwi63vNDtl3nks/wxaUDQFprtCBqyZaKc8WNJefYXtCWVI/yCvHhDYK
	V01YobHu4knG838fGv8bFdJxnq7fbX5p2yzveMfndB0CERT2UYB8/of5JtDE1muV4JILPZQKZjk
	sdlTvMvTtf8nA7bFge0Emkn2hph5udb2zOWeh5nqIngWEWOiviCP/sy75P7JFWpGz5aekeePuCx
	7IpX58FrsvWPV6zgO9YXvyzUtbgcwrPtOVEa+LFiMp4m22Xn7dh45951hW1134TYdNLYUKGrvUq
	O1QNK8E/mfr5vgM2ed826zaU2AB0j8xI3MJtRsBGRH9totPTSckCUCSxNUAYX9i2Ruw+AecF8Hz
	qCFs1DuSbGyf7kNQ13yJNUDSYl8on6Uj21U8YIIA+q5V+JNYCb/iWWrqgUWuE/9S7k6iFrOU+qX
	aBWqutBTRqttnJidFjHOwVF4/VWg348aN4NKwxiyJ4rUIGXBKN5Z2W6F5mMdESeSzPWKLP/hrw9
	q5SBSPtZMyaO3bc+0bHLiDjtAG2xEm9alMsBjFHs4k7DSTMzeOm8e4ULf1virg1M+Rtz
X-Received: by 2002:a05:7300:ce11:b0:384:fe97:8ccc with SMTP id 5a478bee46e88-3856fb58443mr31803595eec.29.1795916047145;
        Sat, 28 Nov 2026 17:34:07 -0800 (PST)
Received: from p1.. (209-147-138-4.nat.asu.edu. [209.147.138.4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567ea2cc5sm78041065eec.29.2026.11.28.17.34.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:34:06 -0800 (PST)
From: Xiang Mei <xmei5@asu.edu>
To: David Ahern <dsahern@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	co+bfd69dd4e073f1e9@bugs.sh,
	Xiang Mei <xmei5@asu.edu>
Subject: [PATCH net] vrf: pull the full IPv4 header on xmit
Date: Sat, 28 Nov 2026 18:34:04 -0700
Message-ID: <20261129013404.3192386-1-xmei5@asu.edu>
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

A frame sent on a VRF device with AF_PACKET carries an IPv4 header
written by the user.  vrf_process_v4_outbound() makes sure the first 20
bytes are there, but never checks that the packet is as long as the
header says it is (ihl * 4).

With a transport-mode ESP SA, xfrm4_transport_output() strips ihl * 4
bytes from the front of the packet.  If the packet is shorter than that,
skb->len wraps around to ~4G and ESP walks off the end of the
scatterlist.  An unprivileged user can do this inside a user + net
namespace:

  Oops: general protection fault, probably for non-canonical address ...
  KASAN: null-ptr-deref in range [0x0000000000000008-0x000000000000000f]
  RIP: 0010:scatterwalk_ffwd (crypto/scatterwalk.c:191)
  Call Trace:
   crypto_authenc_encrypt (crypto/authenc.c:201)
   crypto_aead_encrypt (crypto/aead.c:91)
   esp_output_tail (net/ipv4/esp4.c:600)
   esp_output (net/ipv4/esp4.c:675)
   xfrm_output_resume (net/xfrm/xfrm_output.c:562 net/xfrm/xfrm_output.c:597)
   xfrm_output (net/xfrm/xfrm_output.c:656 net/xfrm/xfrm_output.c:837)
   __xfrm4_output (net/ipv4/xfrm4_output.c:28)
   xfrm4_output (./include/linux/netfilter.h:314 net/ipv4/xfrm4_output.c:33)
   vrf_ip_local_out (./include/net/dst.h:471 drivers/net/vrf.c:485)
   vrf_xmit (drivers/net/vrf.c:537 ... drivers/net/vrf.c:568)
   dev_hard_start_xmit (net/core/dev.c:4084)
   __dev_queue_xmit (net/core/dev.c:5101)
   packet_xmit (net/packet/af_packet.c:274)
   packet_sendmsg (net/packet/af_packet.c:3209)
   __sock_sendmsg (net/socket.c:818)
   __sys_sendto (net/socket.c:2283)
   __x64_sys_sendto (net/socket.c:2286)
   do_syscall_64 (arch/x86/entry/syscall_64.c:89)
   entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:130)
  Kernel panic - not syncing: Fatal exception in interrupt

Drop the frame unless all ihl * 4 header bytes are present, the same
check ip_rcv_core() does for received packets.

Cc: stable@vger.kernel.org
Fixes: 193125dbd8eb ("net: Introduce VRF device driver")
Reported-by: co+bfd69dd4e073f1e9@bugs.sh
Signed-off-by: Xiang Mei <xmei5@asu.edu>
---
 drivers/net/vrf.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/vrf.c b/drivers/net/vrf.c
index 79d433f49f80..9453c26aca97 100644
--- a/drivers/net/vrf.c
+++ b/drivers/net/vrf.c
@@ -496,7 +496,8 @@ static netdev_tx_t vrf_process_v4_outbound(struct sk_buff *skb,
 	struct net *net = dev_net(vrf_dev);
 	struct rtable *rt;
 
-	if (!pskb_may_pull(skb, ETH_HLEN + sizeof(struct iphdr)))
+	if (!pskb_may_pull(skb, ETH_HLEN + sizeof(struct iphdr)) ||
+	    !pskb_may_pull(skb, ETH_HLEN + ip_hdr(skb)->ihl * 4))
 		goto err;
 
 	ip4h = ip_hdr(skb);
-- 
2.43.0

