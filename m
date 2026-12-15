Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343065;
	b=mYhjUTwbPOO1eFeKDyLRcFMTR7O6Fl9zXT1FRtRFWjJ9uIX34/ApQvZlBjlalN7njhxa
	 CXJn4SkkmhgUifRHr4IqPfFKZeJVxwTaJ8ebn7r/vv68DLPK7h82WJnay+XcmdhRywPWW
	 eq5i+kbR8LxaZaFSVCBlvvW94NLoi3MKa4iLzxn+xF4kb4RxCgpPZ9ortaEBLINBBQuqg
	 zaQ9ALEql9rq2rQomrvb+5Nu73DWhdwUPu4RffjXAPjQw6mPYz6T4sPntNvEzZWwfoP4L
	 9ORXgxWK/dQkebV4HTTHGhlnt7POBjqpyV76JDMhsxVjI+UFw9n4I8nzP0UlB9dX2pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343065;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Developer-Signature:X-Developer-Key;
	bh=BgO4RXRz/WIkQwPmyxg6HImk37aTQNkCntrlkTvdIK0=;
	b=4kl+A2XpWbrFM60Dfx1h/1fGPvs82ESv+gtxPipafemeTW1rCxry3PWv+mzR8haKj8XB
	 L0JIbHw1ySnC+RbUVT6orgAuLb3I9r8MHGvbqczLNnYOZrPXxWBO7JKJnkXY0pL4VNF+O
	 Xetl6JdV9tkCqS2Fdqx8868Fi3wKM3sL1jkoOpA3ZXQwmw5kQQExZwAY7h28lDOAuNp9O
	 /X1P4+BVP9+1+Bs7RZFs1h+Ur5chjiyHea1hza3L6YOHKTYvbG5SwB0JN5hBzXPochpM3
	 krA8McL15aRpauMnpYIYU4eQnXO74bSYrbyEYOl5dnjMC7rB1isFbzJ7KweWwQcdjDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=L7c3EtYM;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=EnfDItJV;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15A2B606A332
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:57:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15A2B606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=L7c3EtYM;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=EnfDItJV
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh_=28Schneider_Electric=29?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797343063;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=BgO4RXRz/WIkQwPmyxg6HImk37aTQNkCntrlkTvdIK0=;
	b=L7c3EtYM4Voc8kFn0b0wPttvCp7Bx6lQBvF51YRdN1kIpg3R65KbLHyYq6t6yu2pfklRH+
	UH3knod/DawtzQ/srwEl9YQd9PyrnpALuendWKhbFvXZqMGTYamGfbNwHGj3sYTEhZLH0B
	+iAaolXUTz9hVCvUJzHiVeHz6Z0kW6LRUKR5gJQLvy3w8lAE/IwPaJZvBCgeJxsK6SH5mg
	G90NfeCiw6D2ABTai8FF9q22HtmLX1JSUqLUg5tbKd7l+bMo1y8WMigblgPiStllNL9TRD
	N1+q4bv0t+JtxLHbxH+31zgiRMHa1CyucGC+6jBT0rdW2WpeQvLqLOAbB3aaBQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797343063;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=BgO4RXRz/WIkQwPmyxg6HImk37aTQNkCntrlkTvdIK0=;
	b=EnfDItJV8bjZiyufXS/sKJ/g+rxW8eKiv4DVJNqYtO7dN3liiFQYP7Ef2gottkRBEK4JbE
	QAjwJzG+qxmKsrDg==
Date: Tue, 15 Dec 2026 14:57:30 +0100
Subject: [PATCH 3/3] scripts/gdb: rbtree: Handle rb_node_linked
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261215-gdb-timerlist-fixes-v1-3-4e7bec781b78@linutronix.de>
References: <20261215-gdb-timerlist-fixes-v1-0-4e7bec781b78@linutronix.de>
In-Reply-To: <20261215-gdb-timerlist-fixes-v1-0-4e7bec781b78@linutronix.de>
To: Jan Kiszka <jan.kiszka@siemens.com>, 
 Kieran Bingham <kbingham@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
 "Peter Zijlstra (Intel)" <peterz@infradead.org>
Cc: linux-kernel@vger.kernel.org, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh_=28Schneider_Electric=29?= <thomas.weissschuh@linutronix.de>
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797343060; l=1316;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=bcsuPUc8TtyVYXOOAdtIZBZkvNaVC68DFCzTAchq7Wc=;
 b=n4YkRFsx3lo7JXDMszdxMOqsHzviNfhWp34jaZ9lEuaVKO54JSvW0GSulPKMo9iLC9N6WbzQf
 LXPHFTnX5dQCXUpMTjPbVQMSTGT2uqRJ3fVW5Ws9H9+JjiT6eLi3j4g
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=

The hrtimer subsystem switched to linked nodes.

Handle these in the rbtree accessors.

Fixes: b7418e6e9b87 ("hrtimer: Use linked timerqueue")
Signed-off-by: Thomas Weißschuh (Schneider Electric) <thomas.weissschuh@linutronix.de>
---
 scripts/gdb/linux/rbtree.py | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/scripts/gdb/linux/rbtree.py b/scripts/gdb/linux/rbtree.py
index 0a872a9d60dd..3c8a56cbdf59 100644
--- a/scripts/gdb/linux/rbtree.py
+++ b/scripts/gdb/linux/rbtree.py
@@ -8,6 +8,7 @@ from linux import utils
 
 rb_root_type = utils.CachedType("struct rb_root")
 rb_node_type = utils.CachedType("struct rb_node")
+rb_node_linked_type = utils.CachedType("struct rb_node_linked")
 
 def rb_inorder_for_each(root):
     def inorder(node):
@@ -66,6 +67,10 @@ def rb_empty_node(node):
 def __rb_node(node):
     if node.type == rb_node_type.get_type():
         node = node.address.cast(rb_node_type.get_type().pointer())
+    elif node.type == rb_node_linked_type.get_type():
+        node = node['node'].address
+    elif node.type == rb_node_linked_type.get_type().pointer():
+        node = node['node'].address
     elif node.type != rb_node_type.get_type().pointer():
         raise gdb.GdbError("Must be struct rb_node not {}".format(node.type))
 

-- 
2.56.1

