Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797576920;
	b=SKuawWeRjK999zOoApih3ZrCOhB5vGfE9CwMXQdq269B8kU5BvNJ57feAP68dibgfBfC
	 ks9O3htQAOLHipSWo3LY51qUXDZ/iNl552uMi3Mt2aXMXnLKS5LJMcvabwOWX9UYJLjtG
	 I0OewZVd69TuSiD04DoTZhch0JUCiczdFkRSI0ZnGpkxSWWFl3srTgeGNUCyqwXfbGNI3
	 7W9Gz3xn4xansHulPkdgz5G8SyIoiP2gLUakT+tR5L4SuiEfmBCLBzbA6ogCQVWZ+QRWy
	 osS7w4FDeJaXKRsx+uwYzxLDaTM6lTQbWvZTDnS7RUFwSMZsVkLWvES1b9my8/BhvIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576920;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3evPhBdhv1xYp1p0XrRSrOJiFm3kc6xBk1RvLwPm4Zo=;
	b=STMBcPQSyNOdB9vHvGE3n5RCKWj0lrUXWX2y1KM5Eth/CMvGGHAyYOFrEAC/ug2VJOxI
	 VkRRBLuB2K46iNJN9vKRDZdK/6bgk9sAHhfU0q/A2bz+40appb4BIyF6edldiFViCtGkK
	 Xe2PpIaViG8RmFAN4qgiQVSbPz+5nDogJh7b/bsH+wPNGD8iEbqwdTzFJowXtRN7AU+e9
	 0uIyHO0a8CwxtS1ojkNTWCLQVosXvJjTqjzseutDmsA0MHO1kRULHo5ll/RscBG6uAW3s
	 XLEdZ0plbtjPIkpH8nG0k9wfMVFKiuAVGPSjj+TjR11zZwrycnwsR88h48KkPV0jFCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ou/OxETE";
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B09D606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 06:55:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B09D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ou/OxETE
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so1974635c88.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 22:55:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797576918; x=1798181718; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3evPhBdhv1xYp1p0XrRSrOJiFm3kc6xBk1RvLwPm4Zo=;
        b=ou/OxETEZqsfkV2hZbygMyM+VLodJxJ0CiufGaIlrzcDtFgSd/6RQwQBoFj53k9wm7
         ALWEpRQPyN4ZXlSe+j9pIe16FCBo79aLzb8MhUKUGZlIF+AHwav8zRzYYLAKPayHisYj
         NCxfoOmoHNL6FP/qLdAwQ7+AWkC5dd4xa0A1AcUmi+IHVjbrqsUAdgL9rNffxrWhu1+8
         sz+cwjHT0iFqMmh57PSTJiTnGbML3NNBi/WOd3Z5Rw400/CIyb7Uc51mHnRXQ/F1bAeV
         u1FBrQdArjilxYkByThaVyKrIRppjszKBNw4XlwuVRquP9quInO7u406hogXdXjupjl5
         25kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797576918; x=1798181718;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3evPhBdhv1xYp1p0XrRSrOJiFm3kc6xBk1RvLwPm4Zo=;
        b=hlEh3D+HzOcysWvr8UJeR9EbXrgh/Rs5BDD/exOq9HWUpWeLyFpsYYsQz2DROlGhWY
         09szyvpNajhsUi4vgFT2bUceBJcoIld2splVdhiZSEbBYiHgH10ZvRhwwe6DxmRCTijK
         kM4UHHKFlv/YyhDjsNp6VzBtIVmkMDGQeOjFmGeRr+xFNKFPM9fv5HXfvQNf49baWXXE
         PygYHlXi/dN08yNIUOOCeBHneG21BdKBX0qSJStGL8c8ookSkhi/YSkfImI1d8yxEgCO
         iYXroKPrum6LRHomvVvBHbcT1gCM0FOA22WPSOdXRAtJGQr6W6b198jFY+6gcLl1Y1Tm
         SyRA==
X-Forwarded-Encrypted: i=1; AL+hErG5jzbCrEGmdUqDYkoIBrh3cgBbQPzcxRRn7qJTPg5ij2+iqUmotfBXwT1EY1zzu+lu9rkH8Uit029BZ+M=@vger.kernel.org
X-Gm-Message-State: AB4q+uGVBPWr8VbwTFQCOBfWC1jS1X/x20kZ04nyo9muwGNUl8//JJ2C
	jWpyQX2mf+Nw4p0n1Ads2z5rHFWKLSgUYEBW9Ek9aEXqlE5hYtUvy+w4
X-Gm-Gg: AZFdTZeZNii7lY/bPjeqICq3PDQLSC0zlXiGsV37ZS9mBu9YJrrYKMzcK/YrHg7Yigb
	DHs3ys+4J2dhsdKEKddbnLGgXSfy2oKawNl3FqktijxuwMBEyNHZlq8zCBfN2bsyanxkqjXPY96
	5epCFNSFjxFt5evJF9SRzvM/XWgPSlESZsII0bFpULUmzmXwvLc/9b9XQERRJwkrVFgysga1Jya
	nSvdBSr+peodd3UwxvxMt0CVtg0j7JfvPBWCPz5GvF5rP94ek8amjoiFJcmATawxvvAE2BF0dkU
	PGhNdjhyi5kBLSsSagKwti0WDV4GuoCU/0UaQK4JxUau+8pZwgAvCm0s+/knw4O3JSKLM9Mjk1q
	ceBJkKvE2ld0juB9EnmiQ0l3NIjPPqPQXWQReY8XgBlOZIE89+VSRWRUy6X01ySK3ULOJRwW9Jf
	l9qXcdSIUgIfURTzxFJ6uNqMBL6csQ0O1U/XokcXN37EdH9AlZeILUbFw1ov97MwaDEftlFzUnW
	ELL26PV3p/B+OVUGzDEQ5ipSZ624yj2dR+rHm+VwgJqiJVtXFPw5jVp5Fbj9IctHwUAtVV3+qVv
	ndyyyOZEdjAiNS1EsV/k+AI01FX3SXn8k1JQaRBxrXIMKXw8PTDQV7ISvnIok1CgwBvnKgkUok1
	vkP85FpefORTN5/b/uVNWxS+XFHnE0ZC3RLtdQgmMaqMSIoqPIiE=
X-Received: by 2002:a05:701a:cc88:20b0:1ba:5489:6067 with SMTP id a92af1059eb24-1bc09e49fbemr3818829c88.31.1797576918478;
        Thu, 17 Dec 2026 22:55:18 -0800 (PST)
Received: from localhost.localdomain ([2409:40f0:102e:8543:af9b:e65e:5f52:824c])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841d8409sm22607829c88.12.2026.12.17.22.55.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:55:18 -0800 (PST)
From: Torra Sowmya <sowmyatorra@gmail.com>
To: dhowells@redhat.com,
	marc.dionne@auristor.com,
	rostedt@goodmis.org,
	mhiramat@kernel.org,
	linux-afs@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org
Cc: mathieu.desnoyers@efficios.com
Subject: [PATCH] rxrpc: Remove unused drop_ack tracepoint
Date: Fri, 18 Dec 2026 12:24:51 +0530
Message-ID: <20261218065451.5821-1-sowmyatorra@gmail.com>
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

Commit 5e6ef4f1017c ("rxrpc: Make the I/O thread take over the
call and local processor work") removed the only caller of
trace_rxrpc_drop_ack(), but left the event definition behind.

Remove the unused event.

With the tested x86-64 configuration and CONFIG_AF_RXRPC=m, the
change reduces rxrpc.o by 4310 bytes: 2302 bytes in text and 2008
bytes in data.

Fixes: 5e6ef4f1017c ("rxrpc: Make the I/O thread take over the call and local processor work")
Signed-off-by: Torra Sowmya <sowmyatorra@gmail.com>
---
 include/trace/events/rxrpc.h | 29 -----------------------------
 1 file changed, 29 deletions(-)

diff --git a/include/trace/events/rxrpc.h b/include/trace/events/rxrpc.h
index 56dc9b614071..ec145da21ca8 100644
--- a/include/trace/events/rxrpc.h
+++ b/include/trace/events/rxrpc.h
@@ -1837,35 +1837,6 @@ TRACE_EVENT(rxrpc_send_ack,
 		      __entry->serial)
 	    );
 
-TRACE_EVENT(rxrpc_drop_ack,
-	    TP_PROTO(struct rxrpc_call *call, enum rxrpc_propose_ack_trace why,
-		     u8 ack_reason, rxrpc_serial_t serial, bool nobuf),
-
-	    TP_ARGS(call, why, ack_reason, serial, nobuf),
-
-	    TP_STRUCT__entry(
-		    __field(unsigned int,			call)
-		    __field(enum rxrpc_propose_ack_trace,	why)
-		    __field(rxrpc_serial_t,			serial)
-		    __field(u8,					ack_reason)
-		    __field(bool,				nobuf)
-			     ),
-
-	    TP_fast_assign(
-		    __entry->call	= call->debug_id;
-		    __entry->why	= why;
-		    __entry->serial	= serial;
-		    __entry->ack_reason	= ack_reason;
-		    __entry->nobuf	= nobuf;
-			   ),
-
-	    TP_printk("c=%08x %s %s r=%08x nbf=%u",
-		      __entry->call,
-		      __print_symbolic(__entry->why, rxrpc_propose_ack_traces),
-		      __print_symbolic(__entry->ack_reason, rxrpc_ack_names),
-		      __entry->serial, __entry->nobuf)
-	    );
-
 TRACE_EVENT(rxrpc_retransmit,
 	    TP_PROTO(struct rxrpc_call *call,
 		     struct rxrpc_send_data_req *req,
-- 
2.47.3

