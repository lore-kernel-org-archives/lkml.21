Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797578329;
	b=QTd6uh5gWQvU70HPWFx+ugXrqiV+LVZrW6tYrzudHtdMwdHG+W0FM9WkLez1lPo4nNVX
	 oRPRHUOlmlwbk+ULG7aqPSv/WwKhA/XUusSmBe0tGMbYpNeWFWEw+QthbpSH9hCcsv9iq
	 l7QT11Ee5NbbO391H+F99KbQl2xxWMqEwjDS6aFh10iqCvJASPNH+nvo2KnfUMo//xRtU
	 QxRH1utnxMbRVy/uzHRue58hoFna65fRfOXWI/zH8KKe2W4/QyPiXSs102Q0UlxLgHz7P
	 JM1sEA+8gg0NXcmgGWK9SkU0fipMFLGU85Iubchj8h/MSlDXU9QLC31aiBBWSc4Nomw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797578329;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VbGTgZHxhLdkFdCgmmArBMD3Y3fvQZzxZvYobfi+TaQ=;
	b=AP8zOQ6Mchd9eYUv48xXk2vw8MJfEwZtB6DQrsyDmXEpjgNGb9ABoiVgThof3/KkhKrq
	 GOOV3mYyD0T4W0XGFd9UNogrAFp7dHjkAkhPGujhkpkTejlnsBYXOkTkjsmyd9HLIjP/o
	 AOUMqScSu53kBRdId80Z1BrHEb/uH7YlpjlP+ghHpWPjtoyx4LWpjA8D9wtlUY7Ncnb0V
	 fExWMpwpU3WgFFtIu07Zm+G+qwKX22eB6iYW8DQex58tsIJhk8lG1pxs6JcLSaJ904Uyr
	 w5CD6zogM7DzhrEpZY/lyonMbavmnMUZK+2ZhsCD9yu0kXYhhIzkXUT89VKXslgnBGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asu.edu;
	spf=pass smtp.mailfrom=asu.edu;
	dkim=pass header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=MEf3Ohbp;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8192B606A338
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 07:18:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8192B606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=MEf3Ohbp
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-3874cf7625cso2249988eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 23:18:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=asu.edu; s=google; t=1797578329; x=1798183129; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VbGTgZHxhLdkFdCgmmArBMD3Y3fvQZzxZvYobfi+TaQ=;
        b=MEf3OhbpmA53EHfBq/Lui3qQwNVGgrI+H59kX0VHjjBRJ4SNwJu8OA2SwyIwOozAx1
         ozGQ1Vjy7dhNZzAbL+fkMl1fcGTrr41Uvabshq2VN8gsbJvIEMqjKn4GokBRv2xD/Bl4
         eUj8NDVN4+IoAGSIYvqASWoYJd4DAa09Y7XAV4g6CRcRrkNUOBSEtf5g6ax1CxJjnWPS
         O2go0D2DbSQTeTmLsCYdMWxARd86i7sxUJH9gs8fvyhF3LIALvofd2V70/0t0yOBtlEL
         x/YI+k0kDq9U0icdj3UXrX0wGKmiyCBfMe66JpyHENp5Qgno2Qb4eC3Tw1uACVYWyOlW
         M/2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797578329; x=1798183129;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VbGTgZHxhLdkFdCgmmArBMD3Y3fvQZzxZvYobfi+TaQ=;
        b=IhzpAiaJL/JOaf5tclSwU5v4zGATB9mg/TheR36oNwkwyrswZWiW60+dkXdDqDnGpx
         DUgR/tRXrBQtGDqubGUxz7tqof5xHorlvLUVVN8qZ9//t/sqC7RFdpsjcA+Wr8NNWpIF
         JlWogqXfffRLF4BagBpgR96JDyU6gvhVQmQzbGpTjHWKeYzrFAERVspYCu0inEfYbKcT
         ojzDPfKMTxrEnCq2bJ5YdTR6W5PoZzG6kd+cGO/xGFqavB994ktHIQehyOwjxuY3VgWU
         C3hUwfcopN3Z8296L4cqPBYenByMGsZyYS04Wwm/ZybC42weV8ndNBEOl5flu8OQ9PTg
         syBg==
X-Forwarded-Encrypted: i=1; AL+hErHLnERwLwKcnvJ4ec7JPj2iHZZNhdHJ+9vV+ca9DzvonLn5z25+l3GBtQepyWwczwOuKVAxSrav12u9B4Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uHle7IywtsxFsQsgbHGtS+54KaNMyoTCop4NLjFlBfkWwiiHIvW
	Y+ObAMCCmt3T43zCCmLjNd/+ucGomuu/RaqPmMRMe9DBhB03mAb1RFyclijNelNZQg==
X-Gm-Gg: AZFdTZc94FDJ3ZXjDkNrTJcX2DaIrAr6gfXaT+MYWdDdC6td4ufIQ03CEh2xILU1KvP
	JCOhTVx6hKToaTLoUxfd1N1+WV5r5Fx6zUsFSCfUfnvDlkOMBBL+MGpbTEUe6e/+mFFLHhAB13u
	CsYEZq+I8Lg8zIH829ApHGJTsNxLVLCvLlkO29O/+MPOqdE60Q/oArHasHz6tTfo9ogg02qkpGt
	2OMleYn5xsCHpbWzTfkYpJsAIAXgqU/GJTh4ZyMfRUZ1zQuw5L1k1ComJ+QJLDUx83eVlgZdUFh
	PhSrLs1ZFiSdXNWa1ES8+XvJ9em5WaO/V8nF4s0nN1Iz4qQOaUXxQDAdaAQs4hf2wS5yY6p77Uq
	9unALqMhb+mrffVr+7GbXmpgSGjHSb2DU8qs9L35L555F9M47mkvGJiXJCU4VlHG3LADekuoNGT
	kDelHE3HzyGL36UtPtBPbncF9b252vOyK8xokm9J6IsoyWLlCZ2A1xht2RJGTbR3pFIFFnFK+Jl
	uCjDlXCPvp+xPjRkQ4n7Iut7xeRoa4hb6UcoAlDc1A2lvumf4dURzAKvKv6WOyTt/P3nTwqhlY1
	51s06G9JGPoUcYtMlerFF0DF/M8NKbgwK0b7LQHoGnAi4D8oKdVceI7iAVjtrrCdE0Eq6xVDGVh
	XrNYL5BwblBU=
X-Received: by 2002:a05:7300:1484:b0:385:3595:5e87 with SMTP id 5a478bee46e88-38a725b834emr5554239eec.16.1797578328383;
        Thu, 17 Dec 2026 23:18:48 -0800 (PST)
Received: from p1.. (129-219-8-28.nat.asu.edu. [129.219.8.28])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a619ea61esm22438602eec.2.2026.12.17.23.18.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 23:18:48 -0800 (PST)
From: Xiang Mei <xmei5@asu.edu>
To: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	co+0c01f3aae4ccc28c@bugs.sh,
	Xiang Mei <xmei5@asu.edu>,
	stable@vger.kernel.org
Subject: [PATCH net] net: core: reject out-of-range mac_len in skb_mpls_push()
Date: Fri, 18 Dec 2026 00:18:46 -0700
Message-ID: <20261218071846.497170-1-xmei5@asu.edu>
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

skb_mpls_push() memmove()s mac_len bytes without checking it.  mac_len is
an int and memmove() takes a size_t, so a negative value becomes a huge
length.

On the TC egress path tcf_mpls_act() passes skb_network_offset(skb), which
is negative when the 16-bit skb->network_header has wrapped.  An
unprivileged user namespace can arrange that with a netkit device whose
headroom pushes skb->data more than 64 KiB past skb->head, then send a
frame through an act_mpls PUSH filter:

  BUG: KASAN: out-of-bounds in skb_mpls_push (net/core/skbuff.c:6809)
  Read of size 18446744073709486094 at addr ffff888021960002 by task exploit/201
  CPU: 1 UID: 1000 PID: 201 Comm: exploit Not tainted 7.4.0-rc6+ #32
  Call Trace:
   kasan_check_range (mm/kasan/generic.c:186 mm/kasan/generic.c:200)
   __asan_memmove (mm/kasan/shadow.c:94)
   skb_mpls_push (net/core/skbuff.c:6809)
   tcf_mpls_act (net/sched/act_mpls.c:85)
   tcf_action_exec (net/sched/act_api.c:1175)
   mall_classify (net/sched/cls_matchall.c:42)
   __tcf_classify.constprop.0 (net/sched/cls_api.c:1779)
   tcf_classify (net/sched/cls_api.c:1828)
   tc_run (net/core/dev.c:4637)
   __dev_queue_xmit (net/core/dev.c:5036)
   packet_xmit (net/packet/af_packet.c:277)
   packet_sendmsg (net/packet/af_packet.c:3211)
   __sock_sendmsg (net/socket.c:816)
   __sys_sendto (net/socket.c:2281)
   __x64_sys_sendto (net/socket.c:2288)
   do_syscall_64 (arch/x86/entry/syscall_64.c:89)
   entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)
  Kernel panic - not syncing: Fatal exception in interrupt

Require mac_len to describe a MAC header inside the linear data area, as
the kerneldoc already says it does.  Both callers drop the packet when
skb_mpls_push() fails.

Cc: stable@vger.kernel.org
Fixes: fa4e0f8855fc ("net/sched: fix corrupted L2 header with MPLS 'push' and 'pop' actions")
Reported-by: co+0c01f3aae4ccc28c@bugs.sh
Signed-off-by: Xiang Mei <xmei5@asu.edu>
---
Kyle Zeng's "net: preserve skb header offsets during headroom changes" [1]
fixes the same offset wrap, but only where an existing skb head is grown;
skb_mpls_push() is untouched.  Here the headroom is reserved when the skb
is first allocated, so those checks never run: with [1] applied and this
patch absent, the reproducer still hits the same out-of-bounds.  The two
are independent.

[1] https://lore.kernel.org/netdev/20261120192330.48965-1-kylebot@openai.com/

 net/core/skbuff.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/net/core/skbuff.c b/net/core/skbuff.c
index 8ac7ad1378a1..fbc515f8ee50 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -6792,6 +6792,9 @@ int skb_mpls_push(struct sk_buff *skb, __be32 mpls_lse, __be16 mpls_proto,
 	if (unlikely(!eth_p_mpls(mpls_proto)))
 		return -EINVAL;
 
+	if (unlikely((unsigned int)mac_len > skb_headlen(skb)))
+		return -EINVAL;
+
 	/* Networking stack does not allow simultaneous Tunnel and MPLS GSO. */
 	if (skb->encapsulation)
 		return -EINVAL;
-- 
2.43.0

