Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797577406;
	b=r3EffsM7wotbSvEmFdFWiHBjb+0yeyjzgoOlS72AjcElVqxBQM/JkprssGwjTv8qZXh+
	 DTDTSUnOdTg6SCOVz39Ny2cPDEUx1flbPl3sl7WzNW8gDBVSlaPNvKPQvZCxNRY8iJTee
	 x/jExeYBfqBdyB9JNdZTx+qLZsSwhpAMwOxADXhuIwQ0UXqJiWy5fyvDcI+/UN+m1dzGv
	 KOKt0prniiLZ8kbHeqUxw2ZbDOm8N26gzxNKf/FaATuqmbn6youi5xNRkATonZvoyMwc+
	 Dszp8KeUpu94I08IbvsowSAeJW+VFtJgAipIxBGFq+PM3XH8JDy9weqn8CcKukZnPDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797577406;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BEusgZ89v6zVsqrzsOVFhFB8D2uViMIFdkixhxRRHDo=;
	b=GMkdBGq1nU7aKk4yH/dXVl6RH/b0HB4QjHyRlyb5mmdTFnQijwaj6OAZdwrAkxwpX/vM
	 Mg1cVhyeK2CfQhrUOHgVvhlLp6SM4BVxXPKESsVQjizJXz5sT4aKc40qM8sb4p/rr8TdR
	 MheSRo0Z8YUptdy49StZYFspmjY8YnA4X99h86qRv5MpUuJzL+RDSnGkLbO3TD/kKZLiN
	 1NBIYiNE2XXK9kdTMoLZIHYbkXKmHKupwBmREyZ4CVjpG7dZo2msy5yG6AH8sPtPWGOnU
	 Te6pT3wlmsbwM/EvxxCmy12uvcswdneeQzof56yOPUEAS87f/fm+Ke2tizy6H0GVkrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tt+UNBF5;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3110B606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 07:03:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3110B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tt+UNBF5
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b54096b2d0so930819a91.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 23:03:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797577404; x=1798182204; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BEusgZ89v6zVsqrzsOVFhFB8D2uViMIFdkixhxRRHDo=;
        b=Tt+UNBF5ytjlkgLWVCWWaeX7G/ayOZy76iYJV2rdXHILZAU/S33pWC4VzYiE7pwQE2
         hFjhhaHzcFchB3uLY0xh1UwWMPnChI+WHL711Rhlzuj8s8Zkppc9nvw/0PudJSPBU4mz
         ag5IWR4nSkmvZVBNcamP12T1EqhJwk28f+KXrh79TfAdWp2jD7ERW0hwOFZfzmrzh4qj
         fRpvEiw5cJ8tFpJ80ymozQ+E4VSQuRA4+OBviEw/TVRF2kacKzu4AIiZDcFe3i08HZZM
         Hh0v4QxozZF/uqGiwAGeu9i6ulAw/FeryXN6BnIJiz8mnMYK9sAhLniOfQI2UY4LQ9nn
         aVCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797577404; x=1798182204;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BEusgZ89v6zVsqrzsOVFhFB8D2uViMIFdkixhxRRHDo=;
        b=hkwPwQ7C7XSJW99Qc+Kqemquqpi1sko6vWjhOzL+FPJFRRPiuMLAgdMGRLJXGLRItc
         qoRLk/fXXY5XhFt2a9GvX/W2QUX+46dfb/RZ6eNZZX3+ybm1e/WE3MS4+Biccr8cwN1S
         UhQbB8vZ56yzmJP0wGNX4m/EApSBquWUuRObn9PL7MMAkkgKNtyvupsb4D9Y+tac6RBu
         3DYVPmaBqJR5WSfgV4pTmbz34/+4b44BFXCBHmFYxi+slptbbGfDl91S1ixeVPXgE9Hi
         XbmL//YOKBrmmdLL6oP0dIqBMVR63sFwXkS6jOgyx2iIFY1vwgXesBKDo4/+9GdVt7kj
         azIw==
X-Forwarded-Encrypted: i=1; AL+hErGugz6aBIixLRUQv2AcZR6xIzonpwx056E6EsgE5Ov8Muae/uz9szL5Nd2Ewj9rgRWcV+c4M3OA6bCc2gE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHrIiv0Y1zQXARM15Ic5dzjQ2fQe4xwXABYy+EcYR+Wd5RMt2nS
	/7nprQucWK3FKZ81et05f1+IDtUcR5/8MyR4gK26FwjkPHCU8QmuxtQV
X-Gm-Gg: AZFdTZdZ1A7N56pdD4NvmxPK5PcUC995QLZyBjDQpNaJ+vihgfICQR5ww3TTFi8noO/
	n6OpsUWuuESzMqeelo50c5FHCkDCGijwE6eLouYtZkPeLgp1dKhMYrNGYnmNNw1WKjapizfY4HJ
	GtANZ5voccCDPSMXU6PCH9jZqiT9SCxljqmeOQVgMdQEwkXyRYw9L25nlXhRK5zXUGfsAY0fvuI
	AdRoLi/eXZZ/YB1zhNOBNXlzexM9yCXCU/FdCdiqQPnvelc8atipc8g/NGhz0xTD+dsCXseeQIm
	MBO440CwY6vI4Uvhizoci8A3ViIEvs6NBl0WwI5IDX3oEIAk8GJhFl/rq+Do2E0AGWMIJT+Q1c7
	tQLoCL4kPvvbH+tmNUP4CHjvl7Sn2sNKTUV25BWw1Ksv77+ZqQ54y7+o96jjfmbAxzjMwx1rThD
	mIFQJmfWf6+jDp45ycHRcnJzoTym7zmALHLn04W+TmfTXdKOmcUJTrbp7thEDkVVcCO3JQBRZiS
	zf7u/Co+9wczOHSimHge+EYdGwJhxY0Wu74L8S56xAlNoDVA+RPq3tvzADobMgWxq0xOAakvG7W
	9R2LZSNT2MzQki/73E3KAJ5uvBCKEQAfPvobAVmBYuv7kjVQbPdKT7iaTlln3bwYx+iA1hBXjFD
	zL9IzBXXEwiseTnZ0tnV1H17m/aIwHZA5SjSqtdb3xDkFFc5tdQ==
X-Received: by 2002:a17:90b:5246:b0:3b9:5393:1fa3 with SMTP id 98e67ed59e1d1-3b96fe68ab8mr3846890a91.6.1797577404284;
        Thu, 17 Dec 2026 23:03:24 -0800 (PST)
Received: from localhost.localdomain ([2409:40f0:102e:8543:af9b:e65e:5f52:824c])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934bbc45csm19993584a91.13.2026.12.17.23.03.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 23:03:24 -0800 (PST)
From: Torra Sowmya <sowmyatorra@gmail.com>
To: dhowells@redhat.com,
	marc.dionne@auristor.com,
	rostedt@goodmis.org,
	mhiramat@kernel.org
Cc: mathieu.desnoyers@efficios.com,
	linux-afs@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org
Subject: [PATCH] rxrpc: Guard optional tracepoints
Date: Fri, 18 Dec 2026 12:32:53 +0530
Message-ID: <20261218070253.6272-1-sowmyatorra@gmail.com>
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

Commit 89b475abdb10 ("rxrpc: Add a tracepoint to log injected Rx
packet loss") added rxrpc_rx_lose. Guard its event definition with
CONFIG_AF_RXRPC_INJECT_LOSS and provide a no-op definition when that
option is disabled, since the call site uses IS_ENABLED().

Commit 7a7513a3081c ("rxrpc: rxgk: Implement connection rekeying")
added rxrpc_rxgk_rekey. Its caller is built only when CONFIG_RXGK is
enabled, so guard the event definition with that option.

With the tested x86-64 configuration, CONFIG_AF_RXRPC=m, and both
options disabled, size reports a reduction of 4922 bytes in rxrpc.o:
3146 bytes in text and 1776 bytes in data.

Fixes: 89b475abdb10 ("rxrpc: Add a tracepoint to log injected Rx packet loss")
Fixes: 7a7513a3081c ("rxrpc: rxgk: Implement connection rekeying")
Signed-off-by: Torra Sowmya <sowmyatorra@gmail.com>
---
 include/trace/events/rxrpc.h | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/include/trace/events/rxrpc.h b/include/trace/events/rxrpc.h
index ec145da21ca8..6fa24ace6898 100644
--- a/include/trace/events/rxrpc.h
+++ b/include/trace/events/rxrpc.h
@@ -1761,6 +1761,7 @@ TRACE_EVENT(rxrpc_timer_expired,
 		      __entry->call)
 	    );
 
+#ifdef CONFIG_AF_RXRPC_INJECT_LOSS
 TRACE_EVENT(rxrpc_rx_lose,
 	    TP_PROTO(struct rxrpc_skb_priv *sp),
 
@@ -1782,6 +1783,13 @@ TRACE_EVENT(rxrpc_rx_lose,
 		      __entry->hdr.type <= 15 ?
 		      __print_symbolic(__entry->hdr.type, rxrpc_pkts) : "?UNK")
 	    );
+#else
+/*
+ * Due to the use of IS_ENABLED() this is still visible when
+ * the config is disabled.
+ */
+#define trace_rxrpc_rx_lose(sp) do { } while (0)
+#endif /* CONFIG_AF_RXRPC_INJECT_LOSS */
 
 TRACE_EVENT(rxrpc_propose_ack,
 	    TP_PROTO(struct rxrpc_call *call, enum rxrpc_propose_ack_trace why,
@@ -2783,6 +2791,7 @@ TRACE_EVENT(rxrpc_rack_timer,
 		      ktime_to_us(__entry->delay))
 	    );
 
+#ifdef CONFIG_RXGK
 TRACE_EVENT(rxrpc_rxgk_rekey,
 	    TP_PROTO(struct rxrpc_connection *conn,
 		     unsigned int current_key, unsigned int requested_key),
@@ -2806,6 +2815,7 @@ TRACE_EVENT(rxrpc_rxgk_rekey,
 		      __entry->current_key,
 		      __entry->requested_key)
 	    );
+#endif /* CONFIG_RXGK */
 
 #undef EM
 #undef E_
-- 
2.47.3

