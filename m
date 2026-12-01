Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796116518;
	b=tRLHQgVwPgnQg2NYyXyIUEqS1EQiZKxP1uy/eLVn++FZNaGucpXFQKLOqMpEJnYaPItP
	 x4rPZwYqc4imw/aWTnMGW+2kjHvF1y7wL/tNw694yWrsZ8y39xofeJhEk1sF5IIUctak1
	 ClnoJj0hgWRnHTKa5MLLsbJEzgVlRBXD6Dxarcv0OL0LVLmUOXjfVfZtB0pTCKLBvLZvR
	 1h9S1ZARE6GoTOQAYcxP0MmAC5WxJLnDlkZ4/YJ/lbJqmmWTyu2IoaAdwLLpUFMhgKXvX
	 2BR9iOcwnojQdBFYEm/PrHHnkFml1cvu+7fpFOrDBTgFpbizF7ZLqygYU+ZBoKu7bUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116518;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=8gJKTmX/lODyP1ogtcSeyZxGWYVl0+p7uHUj4zLpQOk=;
	b=gAL2QDtePYyAcdCgeClSPhbwXfIQWRHwjZt8UfpJNQ0LMTGKf0Q0zuY8yGWLlef1r8M/
	 WJhVqDtDXkGHU5DIUpGP3AxeewJI1nISXB1xNVGWTHdQsEQqnDUMXuVuyn4SlpT5olvdo
	 2ly2joiDYvO/cIH2K0cHYf5oqkoKB0KgpR1uGJoCK3nqXWcbTLGNMPiCgel/97N/nxFIf
	 lqGYYeRPa3/wCuo6ZHRTrxJbNgs44DRTv7pKX5fsAL67d3mFDCL8orqF/2jR2TVzeuU7A
	 8pAodpt/v1jgmelpOJwjtyQlFr1hs+Ynm5BY9tM8+CF1/MIw/Dk/RqQMcJt0KVGCwUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=Yvov11jP;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=sZixVJtm;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACC42606A32E;
	Tue,  1 Dec 2026 09:15:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACC42606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=Yvov11jP;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=sZixVJtm
Date: Tue, 01 Dec 2026 09:15:14 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796116516;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=8gJKTmX/lODyP1ogtcSeyZxGWYVl0+p7uHUj4zLpQOk=;
	b=Yvov11jPR8hyMtqsB3PJVaq5dVFuGEnPpqeLuXhjgVCsjmXKkF+XTXWs9+YJtn1qmPMv+W
	x0t5Ax/3cXjxIgLfyAwVHXDXquc3REmNkzad2jDO7n4NQtLlBLunn8A8digSzvoR63EgOw
	ghCaiaILRKD28ktTvd1D7ZBNbzMAP5b3rXp4ErzAo7hB0MRkwz4jDDxEmy2ujZCaMxPTJT
	5OhLpXePZnPHC90av758CeV+xbGSI3T9+dyki4slkWMfuKs9vgzEUthgUZ1cyY5p+yMEdu
	H3MSmMNPBRK3/G/2HH8SmxA+weG5aKv8n2gTqTx7x+0S45+/bG6u2TH+iVYgcQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796116516;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=8gJKTmX/lODyP1ogtcSeyZxGWYVl0+p7uHUj4zLpQOk=;
	b=sZixVJtm1GiuKFcwXfFKIiy5+CpF237ZitaAjL7ZCOXN3BEzxZQkg/PHSPFIv19rLauNKF
	BSRRePg7/aXojmCg==
From: "tip-bot2 for Akshat Singh" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: irq/drivers] dt-bindings: interrupt-controller:
 econet,en751221-intc: Allow up to 6 parent interrupts
Cc: Akshat Singh <automobilehacks@gmail.com>,
 Thomas Gleixner <tglx@kernel.org>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261115-en751221-intc-all-lines-v1-1-dc03a40f47f0@gmail.com>
References: <20261115-en751221-intc-all-lines-v1-1-dc03a40f47f0@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179611651419.1190409.6957834639524519679.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the irq/drivers branch of tip:

Commit-ID:     42bcaea75439759c812443e1d1c1f8e41ea228c8
Gitweb:        https://git.kernel.org/tip/42bcaea75439759c812443e1d1c1f8e41ea=
228c8
Author:        Akshat Singh <automobilehacks@gmail.com>
AuthorDate:    Sun, 15 Nov 2026 19:26:01=20
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Tue, 01 Dec 2026 10:10:44 +01:00

dt-bindings: interrupt-controller: econet,en751221-intc: Allow up to 6 parent=
 interrupts

The controller is not connected to its parent through a single
interrupt line: it presents the number of the pending interrupt plus
one, in binary, on the CPU interrupt lines IP2-IP7. A CPU in VEIC mode
takes that number as the vector, but without VEIC each line is a
separate interrupt, and the controller has to be chained to all the
lines that can carry it.

Allow listing up to six parent interrupts, one per line.

Signed-off-by: Akshat Singh <automobilehacks@gmail.com>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Link: https://patch.msgid.link/20261115-en751221-intc-all-lines-v1-1-dc03a40f=
47f0@gmail.com
---
 Documentation/devicetree/bindings/interrupt-controller/econet,en751221-intc.=
yaml |  9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/interrupt-controller/econet,en=
751221-intc.yaml b/Documentation/devicetree/bindings/interrupt-controller/eco=
net,en751221-intc.yaml
index 44c0978..098fdea 100644
--- a/Documentation/devicetree/bindings/interrupt-controller/econet,en751221-=
intc.yaml
+++ b/Documentation/devicetree/bindings/interrupt-controller/econet,en751221-=
intc.yaml
@@ -34,8 +34,13 @@ properties:
   interrupt-controller: true
=20
   interrupts:
-    maxItems: 1
-    description: Interrupt line connecting this controller to its parent.
+    minItems: 1
+    maxItems: 6
+    description:
+      CPU interrupt lines connecting this controller to its parent. The
+      controller presents the number of the pending interrupt plus one, in
+      binary, on the CPU interrupt lines IP2-IP7, so it can be connected to
+      up to six of them.
=20
   econet,shadow-interrupts:
     $ref: /schemas/types.yaml#/definitions/uint32-matrix
