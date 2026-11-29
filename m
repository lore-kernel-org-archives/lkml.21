Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795974655;
	b=h529Q3sYPV/9XV2SzSPkNvHlLRSUCrwbe8++eF2zmWpCpYiUbt7deKQA6gBAJFwCaCVm
	 olJ8ZH8/WouK3PuazWg+SajZr2luw1qnQY1QAn0l8uK0Uped9+tkAOLGYi5wEd86/fm8+
	 BsFDIqVE12vEB0WDX/G27gaFleCEkqNZ060Kso6QRggj6aGOm7+TBBX+iEFc3JSVZjFqS
	 /71Q/IiXS2n0xMzXqsn7X9HVfvqV6zT2qmqzBIPvNBU3lkoSB63yo78A3koPeLLzpoDbA
	 0qszK3n0NVCavGHGgXf6p73+iSSrAJEQ4GwoRQQXmZa8vygtKM1i/tz1rK+dz3klApg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795974655;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uQNE8VcyDkt3iYfAGJRPrnR210DwMt3dJTU8s2zBFdg=;
	b=qMCwa/ead42WV9eIFCdVhwBXvYFnLOUW7wFE5d/HGeHMlODJGrUqeectoQBmLoDlDHEX
	 W84fE/T/gxYZwkoonG92C/afobzxPtKf0nC/5lgKsrPZNWA+BfYJR4JgZMylh7MktrxRY
	 ocyneyLlYKkrs4cRx8Wm7rmJT76alZxs7ROYyE6lK6p0LNwn6ur27Ljh3gfygJPzZpPPk
	 84Od+kmSA7mTdy6oH1iOXsi/D2HobXpj2zCzStxtRXkrm70XZyZzHgSh9CE2JHLYJzDgz
	 7enxo+LAenum4GzC+HQuBC1kXsweqHpGAD8JXfhiGjKQbyJCDxa70AaOOp8/U44e4OA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=BIEAnN6A;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C398606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 17:50:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C398606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=BIEAnN6A
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-386d1859e1cso3912319eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 09:50:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1795974654; x=1796579454; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uQNE8VcyDkt3iYfAGJRPrnR210DwMt3dJTU8s2zBFdg=;
        b=BIEAnN6Ax26mG6ZtAsZrT8vcnCU+6cxOLNlEbsO404KLzrxSClt6zMzlptLAfejJWW
         5nEViME7WcjO6PmeQ/A/T1zaGQXg9QYZCEKb2oEFMnc5xLRWeHFqiNf4nthjLQ/xL29O
         0r7SIon7sZfNWWVrh6PomMwEftGs4knIF4sOE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795974654; x=1796579454;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uQNE8VcyDkt3iYfAGJRPrnR210DwMt3dJTU8s2zBFdg=;
        b=fgueiK8R9BsHv1DHcsR/pe86ufB+h3GPsih5D1sE2+lmKxTa5ryfSak/IvTDEfZY+d
         jKXgtfkiAZeVgq9A/zope8ZnXlaHH84g/pWkAjpVV3Tv3AMQQ0Ymw+3AEzUJ7lDrP5bf
         HcJt21Yvtvxv6QirdAIX+m89lt1WfaUehec01ye0dBsFf0Sihq3nFy6EpPS0H2HSmQB5
         h4R/DcAdtzJcQ74NNtWumI0ruSK9GcArXPpr+Pz39miCsSpC4OmrjHYFrfCfh5BkwL5A
         E1OmkXi8wzKQQTPFtHdrU3rqchC4KduiZ3Fc+HBg/msmnGyOcnC4wKRdHgBPfMIncITX
         JVrA==
X-Forwarded-Encrypted: i=1; AL+hErH/nl4EpLxZBscJGnaYYcfrlGI6NGAlTkranrOp20E+MGgasjWKjOPHtXSyru5Qat3/qxGTDVzhtp9mErU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9YXNHWuMyfuyEevFb66ottrqwvDvZAzOd38YnyyWwsQSIf3gcL
	9rLB7PpsBDLgl68T2+ikaEwu0el1XES2xClAj6dyt4UY0ZbJNvKj2FBsjCsnk6XR008=
X-Gm-Gg: AZFdTZejn9GgpLrwhSzn4pGbzrfCReMPeq6vNWvin7i78N1yPbYwhP7fcwOzYkrsSVO
	wJG5mE/TDEfqIdFM0zIftIzDqCn1UxxI0IDktRBigNWIFjthLAkZqlIycj0NSts9a2nDh0FbHMP
	z3jw7/2tk/6a6iWkqZjqEmkSDVJFrzpIGjTpeKqU5zF5oopZtmLChUCbfXcqP2A4ogQWGin/kF4
	DBsveXHhPT893zoWGp1dFz1cuGjzIrmub+gxlohcAIk6RLLxuQMMUqeA8vmJfpDsgJD9kHcJgp6
	Jtz5UMiZ8IT+dnbtlF5+USE9FjO8he+gIHp0trq7H9VCzVn3Igl0dvnIkVxjT/02yNNsmW0HQQ9
	7WYxuOpv8QPOROv3tLFKidnNZ/XM4ZLEwParYejmbQ219ljFUaadfGMNqD6XdSqV9XIDqoGH9Ny
	M5rNSYS1wZWEI8mxckmEkdNjUKmjVBZqPwrj6XRJiaID5fn4a6XpeD58Dfx5jkZ75LRaFDK3ys9
	KtoOFhZK0YCU7jDjigOhGNwdMjxn0Xo95b6mKKDjRNzR3NP+V6Jcj8Zeaa4yIdNX67UERIwZSEt
	m2i+tvdDNXCpUAqL/9CDwJTfrLmVSA/mEpPhednDEJjWjmR5N4YJrMuRqZv+KUIrS5n4M01Z1He
	WMcLJtruiWOhaUfdvauUMB1PG1FPoYzOhhs6Gu5rAl2gtMH9RN0nFdjRxpaxGUL5R
X-Received: by 2002:a05:693c:20ce:20b0:381:761b:f335 with SMTP id 5a478bee46e88-3856f94eda0mr30798363eec.6.1795974654158;
        Sun, 29 Nov 2026 09:50:54 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386d605c894sm35681030eec.2.2026.11.29.09.50.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 09:50:53 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	linux-nfs@vger.kernel.org
Cc: NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: [PATCH v2 2/3] SUNRPC: read a new listener's port before publishing its transport
Date: Sun, 29 Nov 2026 23:20:40 +0530
Message-Id: <20261129175041.1907678-3-piyus@iiitd.ac.in>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261129175041.1907678-1-piyus@iiitd.ac.in>
References: <20261129175041.1907678-1-piyus@iiitd.ac.in>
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

_svc_xprt_create() has the same ordering as svc_addsock() had:

	svc_add_new_perm_xprt(serv, newxprt);
	newport = svc_xprt_local_port(newxprt);

Once XPT_BUSY is clear the creating thread has dropped its only
reference, so newxprt may be gone before the port is read.
ed2849d3ecfa ("sunrpc: prevent use-after-free on clearing XPT_BUSY")
read the port first for exactly this reason; 39b553013719 moved the read
back after publication when it factored this code out of
svc_create_xprt().

I have no reproducer for this one - a freshly created listener does not
get XPT_CLOSE set the way svc_addsock()'s unconnected socket does - but
the rule holds either way, so swap the two statements back.

Fixes: 39b553013719 ("svcrpc: share some setup of listening sockets")
Suggested-by: Chuck Lever <cel@kernel.org>
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
---
 net/sunrpc/svc_xprt.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/net/sunrpc/svc_xprt.c b/net/sunrpc/svc_xprt.c
index 08cfe8a31189..74b50326d67c 100644
--- a/net/sunrpc/svc_xprt.c
+++ b/net/sunrpc/svc_xprt.c
@@ -290,8 +290,9 @@ static int _svc_xprt_create(struct svc_serv *serv, const char *xprt_name,
 			return PTR_ERR(newxprt);
 		}
 		newxprt->xpt_cred = get_cred(cred);
-		svc_add_new_perm_xprt(serv, newxprt);
+		/* svc_add_new_perm_xprt() drops this thread's only reference */
 		newport = svc_xprt_local_port(newxprt);
+		svc_add_new_perm_xprt(serv, newxprt);
 		return newport;
 	}
  err:
