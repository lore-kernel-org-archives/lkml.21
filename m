Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796606749;
	b=KSOzTY5xRxOvw50yyB1KE1I8nq/wM0GJT7lbUGtS3Q/pAVWt8TgFBfMaXQ0YZ+u4fUk/
	 8yfjXv9Yb52oicwr4UvjpvebJQv0zkO+9r/hCIpc+KxKJdY6iTt7UbFEQmqkOTgqOwBCH
	 gc7mODYzb1p/acSFgN/2qV6vmSh4Jx9gfNIWO6pZqLkQ1DIEK2TB51vfoTOmtKFct8nMK
	 uqS+1ixRKVvW7f/rc3SmlQ7XoZBzGzz8p3WFOUWHbysT2V05VFHDuUfB87w/qWRvtu+Tu
	 gaIFO7d0GCqF6VMjmHeJ1JnMjlTY7BKZTAWdOv/z/xa3WJRAqu9X7PoasfYfv7kJ9xA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796606749;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=rh3e0KtP3H9unXzhtwNtdQKV9Qlf/WU4/9Hdcf+h+T0=;
	b=yhKqkx6tQZkxjDAa8DbGaejGELQGY+m1MdsUZtI8hm+WnkzQ2qs1djjCSZH/EcBhxHRB
	 JQDP37kA3GylqYeQcg8o+KcS+ynXJjq1oX2IEGIkm/xggpeGCWIHWOsPBfZ4wWZdZAnlT
	 d23SQJem2CmimDF8bc8evkkr8HgEaF7w7i+i8xsz+PwXaOaOM/U4sgJhL1a2arcmt6aX8
	 qriS/OhLcUfROZV39R7GXjZoBRDgRB1iThHb90mPsButIfVk1big1s+O4wZqO4qP40QYe
	 +Yy6rl3LFpqI3kVnZedFtKSmecJwC7xF5QGkUaW58YArHDGbZn75j93ZgQnSc/CCO9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=UMVrfXp4;
	arc=none smtp.remote-ip=91.218.175.132
Received: from mta0.migadu.com (out-132.mta0.migadu.com [91.218.175.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A2F2606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 01:25:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A2F2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=UMVrfXp4
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Juc6Kp9ev7GsCm3OYrCyIwuMUBzsmNDOuxJudQuAGh4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796606747; v=1; x=1797211547;
 b=UMVrfXp4Juw6OsDS7n7NGTSKZPoNxgequI/TmKvO5jRgBPiGg9epBOdROcrGzLuYJHwB1CJ2
 YkxXAt0nwDuUpAPzspMe0Ai2wTGAvE8dBcVWcNilaKJvaDbFl7qNlCXHop6DSEDpmP9dvZUm1fi
 pygKklK0l7PCWidAZDr13tEU=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id d5834fbef1d1591f;
	Mon, 07 Dec 2026 01:25:47 +0000
X-Mizu-Trace-ID: d5834fbef1d1591f
X-Migadu-Flow: FLOW_OUT
From: Hangbin Liu <hangbin.liu@linux.dev>
Date: Mon, 07 Dec 2026 09:25:12 +0800
Subject: [PATCH net-next v7 2/6] seg6: add RFC8986 flavor support for End.X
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
Message-Id: <20261207-srv6_flavors_endx-v7-2-915f36aaaa35@kylinos.cn>
References: <20261207-srv6_flavors_endx-v7-0-915f36aaaa35@kylinos.cn>
In-Reply-To: <20261207-srv6_flavors_endx-v7-0-915f36aaaa35@kylinos.cn>
To: Andrea Mayer <andrea.mayer@uniroma2.it>, 
 Andrea Mayer <andrea@common-net.org>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>
Cc: Hangbin Liu <hangbin.liu@linux.dev>, netdev@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 Hangbin Liu <hangbin.liu@linux.dev>
X-Mailer: b4 0.16.0

From: Hangbin Liu <liuhangbin@kylinos.cn>

The End.X behavior only advertises NEXT-C-SID and falls back to plain
input_action_end_x_core() for anything else, so "End.X flavors psp" is
rejected at present. RFC 8986 defines PSP for End.X as well, and
end_flv8986_core() already implements the flavor dispatch used by End.

Add SEG6_LOCAL_FLV8986_SUPP_OPS to SEG6_LOCAL_END_X_FLV_SUPP_OPS and
process flavors in input_action_end_x() the same way input_action_end()
does. With no flavor configured the behavior is unchanged.

Reviewed-by: Andrea Mayer <andrea.mayer@uniroma2.it>
Signed-off-by: Hangbin Liu <liuhangbin@kylinos.cn>
---
 net/ipv6/seg6_local.c | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/net/ipv6/seg6_local.c b/net/ipv6/seg6_local.c
index fc651a83e4b7..6830f7d5e066 100644
--- a/net/ipv6/seg6_local.c
+++ b/net/ipv6/seg6_local.c
@@ -122,7 +122,8 @@ struct bpf_lwt_prog {
 
 #define SEG6_LOCAL_END_FLV_SUPP_OPS	(SEG6_F_LOCAL_FLV_NEXT_CSID | \
 					 SEG6_LOCAL_FLV8986_SUPP_OPS)
-#define SEG6_LOCAL_END_X_FLV_SUPP_OPS	SEG6_F_LOCAL_FLV_NEXT_CSID
+#define SEG6_LOCAL_END_X_FLV_SUPP_OPS	(SEG6_F_LOCAL_FLV_NEXT_CSID | \
+					 SEG6_LOCAL_FLV8986_SUPP_OPS)
 
 struct seg6_flavors_info {
 	/* Flavor operations */
@@ -939,7 +940,7 @@ static struct ipv6_sr_hdr *seg6_flv8986_get_srh(struct sk_buff *skb)
 }
 
 /* process the packet on the basis of the RFC8986 flavors set for the given
- * SRv6 End behavior instance.
+ * SRv6 End, End.X behavior instance.
  *
  * Returns with skb freed on failure. On success, the caller must complete
  * final processing and forward the packet.
@@ -1041,12 +1042,20 @@ static int input_action_end_x(struct sk_buff *skb, struct seg6_local_lwt *slwt)
 {
 	const struct seg6_flavors_info *finfo = &slwt->flv_info;
 	__u32 fops = finfo->flv_ops;
+	int ret;
+
+	if (!fops)
+		return input_action_end_x_core(skb, slwt);
 
-	/* check for the presence of NEXT-C-SID since it applies first */
-	if (seg6_next_csid_enabled(fops))
+	/* NEXT-C-SID is evaluated first, when configured */
+	if (seg6_use_next_csid(skb, finfo))
 		return end_x_next_csid_core(skb, slwt);
 
-	return input_action_end_x_core(skb, slwt);
+	ret = end_flv8986_core(skb, slwt);
+	if (ret)
+		return ret;
+
+	return input_action_end_x_finish(skb, slwt);
 }
 
 static int input_action_end_t(struct sk_buff *skb, struct seg6_local_lwt *slwt)

-- 
2.56.0

