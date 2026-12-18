Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797628493;
	b=g8gBY6hF2ZUATBZoVDZ9Wg52i/BGiZykii5CMteDG8GAu9haYCuUAYAawcI5pRZ874ak
	 5eNU3Y8pFLqP6lRrl09Ktb+0MDE+1u94Am+yCn8NY1XfWKzaJMF3/0ciBkUqL8nuoz44e
	 +xwrv2JwuVRachZdofP1YfLmU8cA9l7mkXE78Q5VgcwPXOGKgqnEMZEcP58WTBbccSlL4
	 AoECKryedKwLSOcI1Py8GvM4bSmsqaUjztj8C3XWqSKgmlbHTEAYv8JzhZHCGgwkH9Nm3
	 1sjhnxKZVhB6BUix2i2Beqs6dlOFNzLl2DijtzqGZ3ELb1Bg72YhyCA2zM4ixaZzf3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797628493;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xdDKLSO9dYdV/U9XN/3uemXkwiSsiggmJoYXVNqv6/o=;
	b=GAdracDvw9/aYggKkrL3g4pycH+oEReDHvzLNJqkIbvunzcg/wbx3G38SHH6fI5rMXvu
	 gkQxA5FiYksHZjLPoQbX/ekBGRoWXUHNKWWl/JPjo/tmsiV0ZU0MhSFJ/wfT0Svl41LAM
	 HGcYrFj65VLCjPSN21mFQ/ytk6W1wxo4mUFvwhcglBcRKc9MdYYp94dzEp/E1wEW1xpG9
	 +l9GJiv0VqAHFLBCrzASHcL+YgyMeOhjqAB7e4yjFWCuFMRPEQx+g0oJUuKlTv7WuNlpM
	 /eE2zRqOUNqE+J6O8rp/YS2TddH3Jw/2NipwhrKQk+xdh9YbzCB67aZFX8gqCAGB8Rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GgRciX7S;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6874606A332
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 21:14:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6874606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GgRciX7S
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-49d05d51553so16058125e9.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 13:14:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797628491; x=1798233291; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xdDKLSO9dYdV/U9XN/3uemXkwiSsiggmJoYXVNqv6/o=;
        b=GgRciX7S1PaZzKQngWW9LNd6xNX0UE0UQ+sREOjy+hKt1ixhcJYye9mGKhq0ql+Gzc
         NzMGJQWeEdb8SIosnlagZLc6teafap8y/FzVGSn91+rvQJY61pzwkN9aC+ef2VYDbTJC
         f39fr1Pe2NSfPHH+ETe1HJiLjxr9F7mAbP5uG/4Oj/mXSaovWg5OzezssKM+UFKvAfsc
         p39vLf3qA1VV3PjpMjLQozsty+vNqILKeNFePE/VJzviRasnB6wjwTULVNbp0SLkEYfI
         Fak0Ght/h4t4Yhbv/Ifz9FYu5FQoAlRa31I3QGQr0IyF204SAdXjZErlCzNhvdUpT56X
         vIyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797628491; x=1798233291;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xdDKLSO9dYdV/U9XN/3uemXkwiSsiggmJoYXVNqv6/o=;
        b=zGkCEuDS8XRTvydv6/wKBCAKf0osTSXsC3Eu4no7ARoCE6h2EMm22xyS9NmTDoaAce
         q+bO83VLa3ECcX136z4/HQg2GglGRjAtp0qD2CNkw0bj2Agm9NGQ+JqnseusawkjMalc
         cyGFUjwJ2ypVhCTVL9JtTt2RZzhbmPc8WJyZuxctg9Fc71+xTYfPWn5+6KcRFGiviTy7
         IxthRqaAKlaY2M/ovfu/C62AuhR59d0Vri4M0BL5i1vSVf2QAUdpwoXPZAZQpfWewBm3
         eQjJizSyRLdwTGbly4/dyyYDZh5JzjxGTQ+BtfE3/RWW7b5BXy9tzlI8tvVEm2AN96x/
         wglw==
X-Forwarded-Encrypted: i=1; AL+hErH7C6hz5HSe5taAUDPx7zcfSbpyFANPpW5wPTw9PwXO6yk5TGuR29u8KHNa0gksTC32MbdP2MwNXSlGeJM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEL45O5tFGbGS707bLL3uK3HckP9eiReB6r6stsyeRuD2MHzmyr
	CwvHaSw6GXnt2+Do87eLafUaWMJup8bgS5n8vrwRD9OEBKCJdl0Hox0=
X-Gm-Gg: AZFdTZfBr8FGOm6gRCOaESdyZJvQoClFI64VQpkxwQ0Kd6j+gcQrl0MrFxjqzAJuiJf
	mfOZEDfA7s7LODTHW8XOdnRgfLhIIec4u308KoRyQMK5NPJgqxnY2SAOh3ewPo5xblKQKXkNMxj
	zMNTcyORt3hfNcBFPqkTDkh4h1KxlnJkjgkhniEC+jpdEz1zyM1CnylbeC458hvmFMrFXbkqJ0P
	UjvKBb/nqmCYQBfNO3xrP3gDBL0RQzCrNkHje3Ocwu7HeTtC4im+V6UVF9NQi+bsRGUAVsvelWI
	Vm7n2zs1piGuw04lC+YmiTc49rdYz37OoDUxIwrUaxsCk16JB8VEyAlaqvL8Dtk3GD1EKHMJUFp
	VBQhmC9R0eQPO0ykFu7dPVGHj3acENAfVg4Z6hqcY8KJrdIYMWGquEDVjNruIiXY/Rb7V0bYTR1
	uimr7YXdtU0oWvHN0JiOfsNljVhAPFL7FJRsXYxJ68jNViH2FxcoGokpdghQSqBNB9Fpdf+G5w+
	ifIiF1/oiksgarzqaEJ2aJTMWcFCEvby179YFVgbivO7aosMyGp4DSneL1rvoNrB/XHrXgPmQLA
	Il420hQNisEd/0LNk7MqUcZF1BwUG3Cam9V3
X-Received: by 2002:a05:600c:4ece:b0:4bd:9b82:b9d4 with SMTP id 5b1f17b1804b1-4bd9e0b0349mr130500585e9.8.1797628491017;
        Fri, 18 Dec 2026 13:14:51 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec0681b1f9sm13550916f8f.55.2026.12.18.13.14.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 13:14:50 -0800 (PST)
From: Tristan Madani <tristmd@gmail.com>
To: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>
Cc: Phil Sutter <phil@nwl.cc>,
	Eric Dumazet <edumazet@google.com>,
	Christian Brauner <brauner@kernel.org>,
	netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org,
	linux-kernel@vger.kernel.org,
	Tristan Madani <tristan@talencesecurity.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 nf 1/5] netfilter: xt_owner: pin file with get_file_active before reading f_cred
Date: Fri, 18 Dec 2026 21:14:37 +0000
Message-ID: <20261218211441.2833814-2-tristmd@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261218211441.2833814-1-tristmd@gmail.com>
References: <20261218211441.2833814-1-tristmd@gmail.com>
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

owner_mt() reads sk->sk_socket->file->f_cred without holding a
reference to the file. Since the file slab uses SLAB_TYPESAFE_BY_RCU,
a concurrent close() may free and recycle the file object, causing
stale credential data to be read through f_cred.

Pin the file with get_file_active() before accessing its credentials
and release with fput() afterwards.

Found by manual code inspection; not triggered at runtime.

Fixes: cdec942ac2006 ("netfilter: xt_owner: no longer acquire sk_callback_lock in mt_owner()")
Cc: stable@vger.kernel.org
Acked-by: Christian Brauner (Amutable) <brauner@kernel.org>
Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
---
 net/netfilter/xt_owner.c | 27 ++++++++++++++++-----------
 1 file changed, 16 insertions(+), 11 deletions(-)

diff --git a/net/netfilter/xt_owner.c b/net/netfilter/xt_owner.c
index 8f2e57b2a5868..75fcff0ce21aa 100644
--- a/net/netfilter/xt_owner.c
+++ b/net/netfilter/xt_owner.c
@@ -10,6 +10,7 @@
 #include <linux/module.h>
 #include <linux/skbuff.h>
 #include <linux/file.h>
+#include <linux/fs.h>
 #include <linux/cred.h>
 
 #include <net/sock.h>
@@ -65,8 +66,8 @@ owner_mt(const struct sk_buff *skb, struct xt_action_param *par)
 	const struct xt_owner_match_info *info = par->matchinfo;
 	struct sock *sk = skb_to_full_sk(skb);
 	struct net *net = xt_net(par);
-	const struct socket *sock;
-	const struct file *filp;
+	struct socket *sock;
+	struct file *filp;
 
 	if (!sk || !READ_ONCE(sk->sk_socket) || !net_eq(net, sock_net(sk)))
 		return (info->match ^ info->invert) == 0;
@@ -77,14 +78,13 @@ owner_mt(const struct sk_buff *skb, struct xt_action_param *par)
 		 */
 		return false;
 
-	/* The sk pointer remains valid as long as the skb is. The sk_socket and
-	 * file pointer may become NULL if the socket is closed. Both structures
-	 * (including file->cred) are RCU freed which means they can be accessed
-	 * within a RCU read section.
-	 */
 	sock = READ_ONCE(sk->sk_socket);
-	filp = sock ? READ_ONCE(sock->file) : NULL;
-	if (filp == NULL)
+	if (!sock)
+		return ((info->match ^ info->invert) &
+		       (XT_OWNER_UID | XT_OWNER_GID)) == 0;
+
+	filp = get_file_active(&sock->file);
+	if (!filp)
 		return ((info->match ^ info->invert) &
 		       (XT_OWNER_UID | XT_OWNER_GID)) == 0;
 
@@ -94,8 +94,10 @@ owner_mt(const struct sk_buff *skb, struct xt_action_param *par)
 
 		if ((uid_gte(filp->f_cred->fsuid, uid_min) &&
 		     uid_lte(filp->f_cred->fsuid, uid_max)) ^
-		    !(info->invert & XT_OWNER_UID))
+		    !(info->invert & XT_OWNER_UID)) {
+			fput(filp);
 			return false;
+		}
 	}
 
 	if (info->match & XT_OWNER_GID) {
@@ -120,10 +122,13 @@ owner_mt(const struct sk_buff *skb, struct xt_action_param *par)
 			}
 		}
 
-		if (match ^ !(info->invert & XT_OWNER_GID))
+		if (match ^ !(info->invert & XT_OWNER_GID)) {
+			fput(filp);
 			return false;
+		}
 	}
 
+	fput(filp);
 	return true;
 }
 
-- 
2.47.3

