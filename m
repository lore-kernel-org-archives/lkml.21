Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797969712;
	b=3Sey9/JPUvyEoadN9kmLZfNjoDW7k2HJGHvQRMIHyyorybUHk46VNjnngrerP1GNYlD7
	 VfdIkQlu/CwRT3jw8Wp1V5Vg4vDr8syLjXFL7Mfzmb9fsLJ8kNUCqQrsf9cx5Gqscf5hj
	 8oxG/Z7pCJzU45MOyH2AZaPndWwGcgt879t7+2B/2ZL+Tf+NwmEBrd3Z21eZMyEuvMkZ5
	 EQoWGkjqlUDwcg0BwAqpToH5I75MiO18PEozLeNQXwjLV7Dzd8zk3kkm7g7+rtPh5enyp
	 E+qKNAIHcYqQAyejlazAzEJvHKacnw4Hb10AInX/nxezNyEfSDYcX3kEtoVQuahuaZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797969712;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Lok1Aq7KlOS3mSwl4N+UJFXEhzBHBYmeiHRW/Yh9+LY=;
	b=3Jg1r/VFqBQfYvf54xByNh1INGIV1cPToj4URh9ykUOaxBBcIDa0OHD1X54H9Tyj+mh0
	 cnffT9qdZTPFg8qWrIzYuAANrA/PAqg5AgzX5cHSaNHXM3tEXap32K4m/0vMu6vuoxDAe
	 0gIL1XDARQ7UoAFuaqhJ/yjE7uwzfuWQwExa7XNHJl9IJxGauCDPoo4B+/GDK2DKmZkc5
	 mJnb4WhAAjIdxiCtj2SQyKlZ/6hfFMT5xm8uQgB6q0yxPkw3LjF2sPRRcLRZGtlCsni/P
	 JgM177oQoLDdl1BggvQ2xEND0CbA+NcujMtg/UUE9JsTQAJ+8jUl6st0nMvMgzikd7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JDKnMIKA;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13CC0606A696
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 20:01:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13CC0606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JDKnMIKA
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b589050416so1020395c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:01:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797969711; x=1798574511; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Lok1Aq7KlOS3mSwl4N+UJFXEhzBHBYmeiHRW/Yh9+LY=;
        b=JDKnMIKAlfMOD+2GDpsWhGmGLcwfx4AywXuJP/hmCkptO7Ou6bQTXK3kUPd1VQSWr4
         aDesGZlqB9+tryo/+P5MepLTFtfLOD6wsanbBs8pRchhpGfS0X21k8CC4GXW/7CzCMX2
         cKVx/SK3Qp5dKh4SUa8JX1HShBHuhINZF25QADMGeKpofTR06eq4/djR/gucbJYkMU76
         pm/Ei6iWkUPQMmBhWgrQLMxBT72p7AnCrdHEzCy5VfYE+hz9nmdbaFWmnfGDI9opBegB
         Su+DiGUh7u4ARadtTSKPOI2LJ/uePMbdeJqSum62ysvZh9zHfFchrwdlVZbW0Il3PgmL
         7AGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797969711; x=1798574511;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Lok1Aq7KlOS3mSwl4N+UJFXEhzBHBYmeiHRW/Yh9+LY=;
        b=BygkYITz9OlPQ6XiYMpmLt7i9T/ZJwpo35f+9ZsHs7xJLxAvY7/CPdib554X7CbmV1
         vvx7tpq1Hs8qjzRX3jwdliMYXTUi6uNEqENdnpxXLvQNIQJ5nuWbPVIv+fhK+ZlWWfxz
         ijRzBC4Mh0uD8HNQjfUVVPFf8t0CVuckkyekRMER6J4RxQ5/C8c8bt/fb9pqAT3HlMp7
         gOeCQOliNfUmmAiwwZ1jr5f0waIlX28AThaLbUt+BeLpE+6jay+UAFwS2sUFo5iL16xC
         r1Noe/2sUDyz2MeRPAS11s3U6q/5AGCURiOawytHKijMtUNQUrgAmjuRpXJ42qLOt1Ur
         kSBA==
X-Forwarded-Encrypted: i=1; AL+hErE8sD/0vbLrqyO9z5IBWzZ72LZ+4Vm9FlQ+WyahAwBb/ExrhKj5vDqHHpWLyIB1cc/gLuXOd4RESkuXcRw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHUwL80Ztc7LFjhBWv9tXfUcz0lIOo/x+Q+8YJjppEZT8vPlpXg
	j7B4H1OAZtFUcpJNCJuHz3U2kyaYIU2Wu4xZRUrRdgkEywkQmVFT8oMG
X-Gm-Gg: AZFdTZfIElnyx6g9U3EBQfYgxQIulNbwGlu/JLFh3UjPsBNZoHVnAheQv0q3CzDpE26
	tdwDjE2e9rgNBAKJA/0viS6W5ofLHcaVwRXjfoaDDyHOsdEoFU6c2cIr2tACapBKskq12dmShhU
	ulVB3qrIArQPbU/TD5vbS20eIPEwKeoPIQrGO+PxwnbSitvug+Bmc5zHZI0b8sbRzWNdBzVjjAy
	M/+9fPHH2OUlCwOGyU67osmxrwlpXtiHiPyX0syMKs3+I4YzUvo6mosd6NgRSomzp72ik9fvWWS
	uncOdoIZ7igTxIoCWFwYe4nUpLQq4SredZi6XvP7D/89IgztYZA4NpzFMisKcUn7Vmml0klPfqE
	58NWt12LGCboKkyC9vQn8vZ9CiE1i+r8HXoMFg15vRA2/sV/YXDB/ePAR4JkecHr0Nr63jaBBZW
	w/IeTPz4pvpplNijoYqge00suQrjbzGiZHeap9n0jEcrWNCxoZ63hfBiNn22t1JnLs7/b2sPylG
	+h1JPQ7SGIjY20JD7OoMArG/J+CeQ2Gu7mj9mbadgiGKimDcTKpuwjabzxrz0QnpI4yUaV8TAuZ
	8vyaj+ffXdyjUgCFQo/pctzrDjoetm3NoUMp6mOLq0u5Meykq4ZafErwEuE9uunH5jxh4pfUMhV
	nd4PRn/hP/iJW2Wsw5oMPzctaQTd9EZi39jgfp8lI106cRB5/jAShrMYzx/XvgwOIPes=
X-Received: by 2002:a05:701a:cbd5:10b0:199:e38c:29a0 with SMTP id a92af1059eb24-1c9b83721aamr2682045c88.31.1797969711133;
        Tue, 22 Dec 2026 12:01:51 -0800 (PST)
Received: from l ([2603:8002:ea00:6800:97b3:7a8a:5d8f:b72a])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c452cdfcaesm25428100c88.2.2026.12.22.12.01.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:01:50 -0800 (PST)
From: Dave Seddon <dave.seddon.ca@gmail.com>
To: netdev@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Neal Cardwell <ncardwell@google.com>,
	Matt Mathis <matt.mathis@gmail.com>,
	Christian Brauner <brauner@kernel.org>,
	Paul Moore <paul@paul-moore.com>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Ondrej Mosnacek <omosnacek@gmail.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	selinux@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	dave.seddon.ca@gmail.com
Subject: [RFC PATCH net-next 2/6] tcp_diag: factor the hash table walk into tcp_diag_dump_table()
Date: Tue, 22 Dec 2026 12:01:43 -0800
Message-ID: <20261222200147.131735-3-dave.seddon.ca@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261222200147.131735-1-dave.seddon.ca@gmail.com>
References: <20261222200147.131735-1-dave.seddon.ca@gmail.com>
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

Split the body of tcp_diag_dump() into a helper that takes the
inet_hashinfo to walk and reports whether it reached the end of the
table or stopped because the skb is full.

A later patch walks more than one established hash table in a single
dump and needs both. No functional change: a completed walk now records
the end of the table in cb->args[1] on every path, which the next call
already treated as "nothing left".

Signed-off-by: Dave Seddon <dave.seddon.ca@gmail.com>
---
 net/ipv4/tcp_diag.c | 28 ++++++++++++++++++++--------
 1 file changed, 20 insertions(+), 8 deletions(-)

diff --git a/net/ipv4/tcp_diag.c b/net/ipv4/tcp_diag.c
index 67a21b3cf910..4aa2020b8262 100644
--- a/net/ipv4/tcp_diag.c
+++ b/net/ipv4/tcp_diag.c
@@ -317,20 +317,22 @@ static void twsk_build_assert(void)
  */
 #define SKARR_SZ 16
 
-static void tcp_diag_dump(struct sk_buff *skb, struct netlink_callback *cb,
-			  const struct inet_diag_req_v2 *r)
+/* Returns true when @hashinfo has been walked to the end, false when the
+ * skb filled up and the walk must resume from cb->args[].
+ */
+static bool tcp_diag_dump_table(struct sk_buff *skb, struct netlink_callback *cb,
+				const struct inet_diag_req_v2 *r,
+				struct inet_hashinfo *hashinfo)
 {
 	bool net_admin = netlink_net_capable(cb->skb, CAP_NET_ADMIN);
 	struct inet_diag_dump_data *cb_data = cb->data;
 	struct net *net = sock_net(skb->sk);
 	u32 idiag_states = r->idiag_states;
-	struct inet_hashinfo *hashinfo;
 	struct sock *sk_arr[SKARR_SZ];
 	int num_arr[SKARR_SZ];
 	int i, num, s_i, s_num;
 	struct sock *sk;
 
-	hashinfo = net->ipv4.tcp_death_row.hashinfo;
 	if (idiag_states & TCPF_SYN_RECV)
 		idiag_states |= TCPF_NEW_SYN_RECV;
 	s_i = cb->args[1];
@@ -542,7 +544,7 @@ static void tcp_diag_dump(struct sk_buff *skb, struct netlink_callback *cb,
 			sock_gen_put(sk_arr[idx]);
 		}
 		if (res < 0)
-			break;
+			goto done;
 
 		cond_resched();
 
@@ -551,12 +553,22 @@ static void tcp_diag_dump(struct sk_buff *skb, struct netlink_callback *cb,
 			goto next_chunk;
 		}
 	}
-
+out:
+	cb->args[1] = hashinfo->ehash_mask + 1;
+	cb->args[2] = 0;
+	return true;
 done:
 	cb->args[1] = i;
 	cb->args[2] = num;
-out:
-	;
+	return false;
+}
+
+static void tcp_diag_dump(struct sk_buff *skb, struct netlink_callback *cb,
+			  const struct inet_diag_req_v2 *r)
+{
+	struct net *net = sock_net(skb->sk);
+
+	tcp_diag_dump_table(skb, cb, r, net->ipv4.tcp_death_row.hashinfo);
 }
 
 static struct sock *tcp_diag_find_one_icsk(struct net *net,
