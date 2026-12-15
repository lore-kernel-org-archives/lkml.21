Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343065;
	b=lFheOgFaG0pKGpXZHSSSycNhrobUCL7+UQKr0G60RobyY7AIeceso2pzaDUZ8+b4AsHQ
	 w9evCUyFWB0BgsE0TpNUIhfpxqX85anYfrhOPZYtWG4nAil6JPvmpk/VM2rl/eZ2/V/g8
	 dsnvyFJquYojDucOYsVnA8p8Oh2KK2s8b+h7xXjS7K1gxPoTS6EUF4h1iJ8LR2p5ByDCZ
	 G2iJV7ss1xVu5URypVRTIQUo+5zmwfWAlclBTFzrs4azEYh8MsQpLHvG8svo0CiF9ufnj
	 i5s7ZZpGE6KaLaFW1uQhwhEh62xpRCGUpTpYx7dgAJhtk7SmG17nX6Xji7gDPMD5+HA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343065;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Developer-Signature:X-Developer-Key;
	bh=EIJEGWWmw22dmlnkDBj5ySKISogFjI0QrzaUmUbTJcQ=;
	b=yDyjwMCIzuOcc48XU1ibdB5aNBqEnrT1tSiGkK9ZQPdAqdHjM7+tlFoYRerrVI6xW7eX
	 SSCm2nXrptiOj0OV5fdrl0TCv/ALbhGk7ziz4CCg1mWcGnv2gGWp5LrKX4WnRiwAk8zN/
	 PVy69UdvJ95BnApnz2wwV6QnNnGojRSnCoBD6tFR1EKEyTRuUggBLis8W03FK57uupUrn
	 eui509W2frKdHnRLr/mWE/o4aCPE3LOdHQQLhzC7BD8qzkFDrtZyCv3xXQA/VDomNBDaJ
	 XJ2mUgodDXYc9K50Ikvxc3SH+8uuvaQAUGDfNmkVAnKu77gLvylLZr1A2DpOHhS44ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=M2iErWqM;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=2genWvaa;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CBED606A324
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:57:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CBED606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=M2iErWqM;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=2genWvaa
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh_=28Schneider_Electric=29?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797343063;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=EIJEGWWmw22dmlnkDBj5ySKISogFjI0QrzaUmUbTJcQ=;
	b=M2iErWqMOn1KBozUca5xs9wVuvajNMdNvM3EAvpGmYB3oPAVjdQEgMAxV0/l5f/eLy3hIM
	9Mp8geLXkbqv2THBlhUIYCKNsXFDq06LWhSMMwGweLpIbPzv8yBELE4kKEZlgkKWuzmGN5
	o4WrEHv/R5fp6idKiX/gVLDRSXsrixgme9dJq23FE53Ey6A2o3lOIFbjm3vVXXOhryJbwa
	8T7W14FDdrcrxV/ZTZpm1lkiN2D5d053WNXwX/jk+3SssDH/kltBLfs5bw0N9yjMixBJz+
	e8a7QEdiVqwSfh49XeqrOxIsnKahnpN0yK1DPnHldwn0z7dMq5mKSwccicEY2A==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797343063;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=EIJEGWWmw22dmlnkDBj5ySKISogFjI0QrzaUmUbTJcQ=;
	b=2genWvaaB+kFARa683gQj7GWa7o2FCYYJFguaELs2eyqoOcPLxUEvQ5St5BpCqm34tSAKa
	kaCTsztcrkQ17HAg==
Date: Tue, 15 Dec 2026 14:57:29 +0100
Subject: [PATCH 2/3] scripts/gdb: rbtree: Split out the rb_node type
 conversions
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
Message-Id: <20261215-gdb-timerlist-fixes-v1-2-4e7bec781b78@linutronix.de>
References: <20261215-gdb-timerlist-fixes-v1-0-4e7bec781b78@linutronix.de>
In-Reply-To: <20261215-gdb-timerlist-fixes-v1-0-4e7bec781b78@linutronix.de>
To: Jan Kiszka <jan.kiszka@siemens.com>, 
 Kieran Bingham <kbingham@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
 "Peter Zijlstra (Intel)" <peterz@infradead.org>
Cc: linux-kernel@vger.kernel.org, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh_=28Schneider_Electric=29?= <thomas.weissschuh@linutronix.de>
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797343060; l=1578;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=lhIYoAd89coN73tBAP0TFEc42uSIG7cND0Z6+6Af9es=;
 b=329TF3uHjbCofd4/zPlNIfQFQ2KktToiCN49mr1hDrF7GJd1qwCpb4ZuI+6mWa/bXKSCoWJ1z
 INmrl+BfPdXBP6cm+eJiKFcWy/erPtp2sppRuew5lH8KWt2qBRv49SO
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=

The logic is duplicated. As it is about to be changed to also support
rb_node_linked, deduplicate it to keep the code tidier.

Only do so for rb_node and not rb_root, as the only user (timerlist)
will not require rb_root support.

Signed-off-by: Thomas Weißschuh (Schneider Electric) <thomas.weissschuh@linutronix.de>
---
 scripts/gdb/linux/rbtree.py | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/scripts/gdb/linux/rbtree.py b/scripts/gdb/linux/rbtree.py
index fcbcc5f4153c..0a872a9d60dd 100644
--- a/scripts/gdb/linux/rbtree.py
+++ b/scripts/gdb/linux/rbtree.py
@@ -63,12 +63,18 @@ def rb_empty_node(node):
     return node['__rb_parent_color'] == node.address
 
 
-def rb_next(node):
+def __rb_node(node):
     if node.type == rb_node_type.get_type():
         node = node.address.cast(rb_node_type.get_type().pointer())
     elif node.type != rb_node_type.get_type().pointer():
         raise gdb.GdbError("Must be struct rb_node not {}".format(node.type))
 
+    return node
+
+
+def rb_next(node):
+    node = __rb_node(node)
+
     if rb_empty_node(node):
         return None
 
@@ -87,10 +93,7 @@ def rb_next(node):
 
 
 def rb_prev(node):
-    if node.type == rb_node_type.get_type():
-        node = node.address.cast(rb_node_type.get_type().pointer())
-    elif node.type != rb_node_type.get_type().pointer():
-        raise gdb.GdbError("Must be struct rb_node not {}".format(node.type))
+    node = __rb_node(node)
 
     if rb_empty_node(node):
         return None

-- 
2.56.1

