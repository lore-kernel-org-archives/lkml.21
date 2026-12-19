Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797642384;
	b=YwV/xbvPyIAmOKyZwlwLuM59ZyXAd/z+NqbqBHGXYjqLsGpYmc8MKlZ7CVEGU3wqm03K
	 6dlPKH0FlvhV2Z8cajXKKdw+zozJXw+WqyiMuUV2+2qtigjT5MAYG0n2y+YdG48BV2QRq
	 hxFrH8rQ63xupLNSnByYq8n639+fOK2uqT5TbtNdk0gnXUG69sIsWKrnHXg/zDkS5Koe0
	 CiicEAmvVqqHVsJux5KBuzhkqx2CbdTmFZhqx+zIQdHf2DjNGfyaRAU6jZPV7VpgfMFBw
	 IMA+O7RUmd1eHmZI+uUcl1GL0j+ws3A6dXhU0YnaSh+OnP7bD1EpCiKw0kWXjU1thdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797642384;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dsb+gaQfTZIT0cue7QNUHECBGC16E7O7yWDZU74heJk=;
	b=E2jC/dVV1mLVLHS758LzrFIqUHWdL1lSYyx7jNLGnlK6ct4Z8ySqEl6u6CRTRDZ4mUZh
	 WAjUxnluGC1jbOPpRVDKAAfmyJ02427x3DlKaHyy+iSElWPpTntPDsQ02YYW9zlnsPSzm
	 AMnqMlrirzLdzUKnof5f/rkXrKjZL+H8r0jqEoOSO1kJm0yrXohMcrisymYnoxauBZhC+
	 11Oh8EDhi9m7NqV+qCaLc08sa41X11BnEmFtkAyIdwiIyBHHxVbD5PD1dttZ3zaG7NsZT
	 aXkZJhZBUOca5ZOkjh9AQi6w8GOMg0mS2R/JzP4OgC1U4i+70FEgWmTo70x2Waez8XA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iWR6haNb;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B506606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 01:06:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B506606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iWR6haNb
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd8154f27bso21035105e9.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 17:06:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797642382; x=1798247182; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dsb+gaQfTZIT0cue7QNUHECBGC16E7O7yWDZU74heJk=;
        b=iWR6haNbIV5LfJ6It9KCFSOlyh7qP2hbTiGdzW8hW6xH05blpc2Xzs5y7FocUOMdSD
         hjgvdNf/qAruBauWxCVsIsvm7QQdGG1cyeMrPNTgARufirKOaLbah5HM/baHd/mrh9PI
         gMmZn3feRd64WfGAWSTbHLkSKCEoMVdxyh/JjTwaXRNTNICuDJfqA4qyFRkcFbFhnzok
         7yByxNSfuPhjDYfFdmemGCWPgXYGgtdwAE1MFdU+Stm4aOPP0j3YN2LoO4Ra0TyVYICt
         M2wwZm9ddi/Fr2Iwq1t64cqF42YSa0VACGvIGIVhtg3LT/nMrbTj6YIck2uXfptLyZbn
         XURg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797642382; x=1798247182;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dsb+gaQfTZIT0cue7QNUHECBGC16E7O7yWDZU74heJk=;
        b=vacx8uzRAMs+yHXnnXjvgdzmh1dTLDU2WFGThNKzWCil8EOIc7t7v1UgX/QkAWkJWZ
         WrbdxdwejjMlyZsZV5cW5DCjieL4TaUip1B6zMXa6KTVr8NshrLqe1oGQduNBIcDwFyY
         uqXGEyCUnrR+F7I/V1GlFYhFnfmUicyiCZkpXEn/tCjwoNIiuFYDJh5o/TBaCk/XhtRR
         VWc9BBan3/YXDFicJDydV3kF2+qH8kTVFQ8v1x8nY/IzDZsYHWumkv6ySKIANM4f7LjZ
         D1yb3BCMO7wVlOlII+2KcK1aJcTAnT3dJyQyknbO1//39P5JhCWnBmcezdxWKHECiXwy
         00tw==
X-Forwarded-Encrypted: i=1; AL+hErH2xSzvb07npiypWAhLhWEUyHiVjgnKlOLcifIPKqOfnmOvlkLCKcg4p1vOjMXmXDMoJzwEcElaEy9zhR8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEnKWGvxZ0AnMsPUHOguCiCOUKVd1O+h9L1Yu6+NeV9Avr1QLs3
	BzKuR2fuvK5h/oS3F8I8SXKSrEbQrbn98pLkHbSJgEF/mz5i6mCSEHg=
X-Gm-Gg: AZFdTZf66JIpplhK/F6+WavDKQ0VX3EaRWLjYSm5tVUzY6dezqN8tEeOznA5aRSQoki
	hbOopeV08IfcGMFI/BraTyGQNqwQbGRRjyEb4hdqqdXQuGhOc5lt9G/GdxKKoMgTFhdXwNmkvCW
	maUT1H+QyMekR0f4f9foUEsVVOPFKUUBNLEvBquyErbsFMQ7c0dBIo/9oCo4K93Z7ygpAxeRpF0
	CN/wqUystJeoUuMa2LJO1Tc738c/IuJl+n2iGF61F0MLZZ+dt4MoDHsAsArNSXXoz+btpuKW2FE
	/yLRnI49Bx0z180lO/DfhymppcyrbyA24yG6wPnBnrmDdYYxX5pmPiYv0GmUP3a8dwmb9g1TlTY
	ceqlobliURlnWcCy6fq11+dQrbFRCBlhVjig7NaoIxPqv38gCtsYg4DaPesbhQFKvJKmwHfzk3S
	Wt9dvdCdamGi7uRLKOUQXvELrpTq86imSWb30PniH5Tzf6THKcsqxsqLYTWLglBSi+uL3zdlGU0
	sTOyaCTcRp1/lG8Tp7cdAvA/BnZIF7c/u6nthgJyyM+3bHWGD15gmiCYR9QOO/KylPHa4ZruzoB
	MhujUzpSgwSUigXO1wJ9d0sAoKp1QTFn9FgT
X-Received: by 2002:a05:600c:8b65:b0:4bd:93ff:caad with SMTP id 5b1f17b1804b1-4bdb25a2bcfmr377745e9.33.1797642381400;
        Fri, 18 Dec 2026 17:06:21 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056a43sm6620215e9.14.2026.12.18.17.06.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 17:06:21 -0800 (PST)
From: Tristan Madani <tristmd@gmail.com>
To: Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>
Cc: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Christian Brauner <brauner@kernel.org>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Tristan Madani <tristan@talencesecurity.com>
Subject: [PATCH v3 net] net/sched: cls_flow: pin file with get_file_active before reading f_cred
Date: Sat, 19 Dec 2026 01:06:12 +0000
Message-ID: <20261219010612.580663-1-tristmd@gmail.com>
X-Mailer: git-send-email 2.47.3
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

From: Tristan Madani <tristan@talencesecurity.com>

flow_get_skuid() and flow_get_skgid() read sk->sk_socket->file->f_cred
without holding a reference to the file. Since the file slab uses
SLAB_TYPESAFE_BY_RCU, a concurrent close() may free and recycle the file
object, causing stale credential data to be read through f_cred.

Take a stable snapshot of sk->sk_socket with READ_ONCE to prevent the
compiler from reloading after the NULL check, then pin the file with
get_file_active() before accessing its credentials and release with
fput() afterwards. The same fix pattern was applied to the equivalent
netfilter readers (nft_meta, xt_owner, nfnetlink_log, nfnetlink_queue,
nf_log_syslog) in a separate series.

Found by manual code inspection; not triggered at runtime.

Fixes: 0ede61d8589cc ("file: convert to SLAB_TYPESAFE_BY_RCU")
Cc: stable@vger.kernel.org
Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
---
Changes in v3:
- Use READ_ONCE(sk->sk_socket) for a stable snapshot instead of plain
  dereference, preventing compiler reload after the NULL check (sashiko)
- Reference the parallel netfilter series that fixes the sibling sites
  with the same pattern

Changes in v2:
- Use get_file_active() instead of get_file_rcu() since socket->file is
  not __rcu-annotated, fixing sparse warnings (Jakub Kicinski)
- Include discovery method per sashiko-bot request

 net/sched/cls_flow.c | 31 +++++++++++++++++++++++++++----
 1 file changed, 27 insertions(+), 4 deletions(-)

diff --git a/net/sched/cls_flow.c b/net/sched/cls_flow.c
index 2ef449706638b..6ff6f2064b35f 100644
--- a/net/sched/cls_flow.c
+++ b/net/sched/cls_flow.c
@@ -17,6 +17,7 @@
 #include <linux/ipv6.h>
 #include <linux/if_vlan.h>
 #include <linux/slab.h>
+#include <linux/fs.h>
 #include <linux/module.h>
 #include <net/inet_sock.h>
 
@@ -208,10 +209,21 @@ static u32 flow_get_rtclassid(const struct sk_buff *skb)
 static u32 flow_get_skuid(const struct sk_buff *skb)
 {
 	struct sock *sk = skb_to_full_sk(skb);
+	struct socket *sock;
+	struct file *filp;
 
-	if (sk && sk->sk_socket && sk->sk_socket->file) {
-		kuid_t skuid = sk->sk_socket->file->f_cred->fsuid;
+	if (!sk)
+		return 0;
+
+	sock = READ_ONCE(sk->sk_socket);
+	if (!sock)
+		return 0;
+
+	filp = get_file_active(&sock->file);
+	if (filp) {
+		kuid_t skuid = filp->f_cred->fsuid;
 
+		fput(filp);
 		return from_kuid(&init_user_ns, skuid);
 	}
 	return 0;
@@ -220,10 +232,21 @@ static u32 flow_get_skuid(const struct sk_buff *skb)
 static u32 flow_get_skgid(const struct sk_buff *skb)
 {
 	struct sock *sk = skb_to_full_sk(skb);
+	struct socket *sock;
+	struct file *filp;
+
+	if (!sk)
+		return 0;
+
+	sock = READ_ONCE(sk->sk_socket);
+	if (!sock)
+		return 0;
 
-	if (sk && sk->sk_socket && sk->sk_socket->file) {
-		kgid_t skgid = sk->sk_socket->file->f_cred->fsgid;
+	filp = get_file_active(&sock->file);
+	if (filp) {
+		kgid_t skgid = filp->f_cred->fsgid;
 
+		fput(filp);
 		return from_kgid(&init_user_ns, skgid);
 	}
 	return 0;
-- 
2.47.3

