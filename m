Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.36
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796157111;
	b=qk6wJcFpfZjIEjmSjEESb0Zi4KSADSI4LTQcyn1UwnhlR+4f3iDhI/vtwee3slnzQc8d
	 ZBi42Lsnb19j68z0QIHguikCoE3Qc669yym4CKrdmt8om8K8Cl6ZO4PaRnV7/3+JOvuc3
	 QNMutZ/8mzMwBLt0Ck5qOoHQaOUpfyNoOb7Rk1cA+UN8Dj54oZfdaGDLd0vB+u89mX9f+
	 2dktgN0oMeIrEjK4YmLVqWeHhblxDraiJ5Uj4KmjUKAiVampzPvp+FELXD17oYaiO78sL
	 YT21l4CxWUds6j7eltdbzqEpae6p8xnpHyVcItBpZcS1Vq3HBk36f4RaKcXkN8Dz9oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796157111;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=FFRfBarn/4vRNIA4ntRHlwxp6G9k74Mwe3uZvlS7lzg=;
	b=H+9U3MLwuQ04go5AmucIEApJo4pYkRBb7iOeFfS+2VUftiKPe7P/IPNFGGG78/xO8SZx
	 4w21kCcVuuM/I539FoREVK0aAWiWGioRpcvacIhKu3iEXsHcW61r0SZA1Te6pFC3Fdi5A
	 e6WRKl62fG/dPdi9NQepKHFie7UDQqhiSxLQit3ZumbHPegijAqILN+7aevVUCjWvxkCL
	 xa7DXOit1hNBKpqbkFdkDxvBB1iSqfVSPsaf8H0xPt/A9PKiq6Rrgxk6bNwxvx7/TIiNg
	 CSJR4thxaiebEqeW/SUgCoUxo/UqKgqSY5YN9qNrZci1a6QrFMynbwW+UobQnJr5keg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=fySyTLyD;
	arc=none smtp.remote-ip=91.218.175.36
Received: from mta0.migadu.com (out-36.mta0.migadu.com [91.218.175.36])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D528606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 20:31:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D528606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=fySyTLyD
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=iCON0CA9Y5z0iRC6/f8mkqQCVBeG4Zx1vrAz/KnlMHA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796157108; v=1; x=1796761908;
 b=fySyTLyDx3HDNAQ9Wh9Gww48rxLk1Wgc/hkUSHB3l3TeUj8OwDk26oLFvcDzHjp1qBRK51p+
 8/XjHzjb8gTvMdzGGPAKSAwmJnudUMFBcd7NH4wYze6qA2+j7KPoYefD5gxhmxo7/xcIjHoeUn6
 zJndTG1DtPCUyTVbmZthLdj4=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id 007d9e497a3a650f;
	Tue, 01 Dec 2026 20:31:47 +0000
X-Mizu-Trace-ID: 007d9e497a3a650f
X-Migadu-Flow: FLOW_OUT
From: Bradley Morgan <bradley.morgan@linux.dev>
To: Oleg Nesterov <oleg@redhat.com>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Christian Brauner <brauner@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Andrea Calabrese <andrea.calabrese@amarulasolutions.com>,
	linux-kernel@vger.kernel.org,
	Bradley Morgan <bradley.morgan@linux.dev>
Subject: [PATCH] signal: simplify next_signal()
Date: Tue,  1 Dec 2026 20:31:45 +0000
Message-ID: <20261201203145.299191-1-bradley.morgan@linux.dev>
X-Mailer: git-send-email 2.53.0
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

Well, next_signal() has a switch over _NSIG_WORDS that special cases
the 1 and 2 word signal sets, but the generic loop already handles
both of them. The 2 word case is just the first iteration, and for 1
word the loop never runs at all, so none of that is needed.

_NSIG_WORDS is a compile time constant, so the compiler unrolls the
loop anyway and the switch is just duplicate code. Same thing commit
b7a8d7589a632 ("kernel: refactor: shorten has_pending_signals")
removed.

Signed-off-by: Bradley Morgan <bradley.morgan@linux.dev>
---
 kernel/signal.c | 27 ++++++---------------------
 1 file changed, 6 insertions(+), 21 deletions(-)

diff --git a/kernel/signal.c b/kernel/signal.c
index dd770e68faee0..c119411aa9ed3 100644
--- a/kernel/signal.c
+++ b/kernel/signal.c
@@ -184,7 +184,7 @@ void calculate_sigpending(void)
 
 int next_signal(struct sigpending *pending, sigset_t *mask)
 {
-	unsigned long i, *s, *m, x;
+	unsigned long *s, *m, x;
 	int sig = 0;
 
 	s = pending->signal.sig;
@@ -194,7 +194,7 @@ int next_signal(struct sigpending *pending, sigset_t *mask)
 	 * Handle the first word specially: it contains the
 	 * synchronous signals that need to be dequeued first.
 	 */
-	x = *s &~ *m;
+	x = *s & ~*m;
 	if (x) {
 		if (x & SYNCHRONOUS_MASK)
 			x &= SYNCHRONOUS_MASK;
@@ -202,26 +202,11 @@ int next_signal(struct sigpending *pending, sigset_t *mask)
 		return sig;
 	}
 
-	switch (_NSIG_WORDS) {
-	default:
-		for (i = 1; i < _NSIG_WORDS; ++i) {
-			x = *++s &~ *++m;
-			if (!x)
-				continue;
-			sig = ffz(~x) + i*_NSIG_BPW + 1;
-			break;
-		}
-		break;
-
-	case 2:
-		x = s[1] &~ m[1];
+	for (unsigned long i = 1; i < _NSIG_WORDS; i++) {
+		x = s[i] & ~m[i];
 		if (!x)
-			break;
-		sig = ffz(~x) + _NSIG_BPW + 1;
-		break;
-
-	case 1:
-		/* Nothing to do */
+			continue;
+		sig = ffz(~x) + i * _NSIG_BPW + 1;
 		break;
 	}
 
