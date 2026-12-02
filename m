Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796200465;
	b=f62p8fkL1HjY57tsCdW5NccV+47DK9P4NZ0JBhN+bCpNy0nfo+eFBihQ5b+PC6IqmsBN
	 dH5VTK3ZUz/lg9yZFl7MbfGLrMtoux7nn7arsW2EvUBBjcv1SEVWNXscGnlm9rCCSXozW
	 WaH9N7vgh9OuBeDQdSeyH97E0YkJEaSrH0uU+0hLdrMfN+2zsJVrh1kKxMcOyLJKB+Pjc
	 K5Zghbgwigl3BkDSgOyeHBc9uJvPUaZhWyhbYQKwGL15b2COxiIEQlK1Fq2MdU//6REe/
	 +ZBsGXPQRnwcWxn056quN7eBNwmRPEyRkLHr3k/j2tmlKU2RntLolH3t5pvnIRm/62Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796200465;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=B28HjdSa8qMDQp33KMcVH2qil5T7+e9/aBgY5Wteh28=;
	b=ofcLkTqcMTRPDYmJS9ZNcAqxR7WMQMAGdLTXApe1Bl36YKUUFFsby7Xu3llRHqTh7Seu
	 lOkB7KqynZlFmqIvcL6yr4F8zmBHhxtkDHRA8bMmj0TgixDnRZXo7caxsEyKGLPZ9EGL3
	 CNnfNZNSJ99Na+vyl0uAMhiyF2rg+4NPhwemsHCIZIxaLxG6npH3uhL2m4YKvmKmb2vkO
	 rArL/3m5vGbqhHYHpG4spAbAxc52po7onsOeEHoXG51YuDyE1JFcjdU2WWaY5wYixjMzv
	 Zdmvps2VCZ7848u4LOJp+Y7tgq1dsJA2MEv0fSstCITu+NsLorZQfHvtpo5qXnqv8GA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=QdjVUPI2;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=hVpRuuhJ;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E99E7606A329
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 08:34:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E99E7606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=QdjVUPI2;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=hVpRuuhJ
Date: Wed, 02 Dec 2026 08:34:19 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796200461;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=B28HjdSa8qMDQp33KMcVH2qil5T7+e9/aBgY5Wteh28=;
	b=QdjVUPI2jsuAfbvSBhILPauoWsyvJ3fITLCruc9Xbj3sJAmUsdiGeUcNxTw3URPDc2TeBy
	Nmc1vMZKhagkeoYtaFFPO0CvR65K5iO8UEz/LeyaqJXbcmIbWUP2MCNQiy/ClnM8InAqSQ
	xMIACt3QBk+tYuX0YSID9n/XxhK7P3GuEhQMeqWJwPJ1Sh1TDOW1nPSpHyddxu8HTV2yIy
	zl/HgLq08BEV8tY7++YXZQI7NGy0J/I5DlN+jxP/9vo6SuASLEYHtc3owtVIUhXCue6O+N
	szrtXBmqjskwA13DrqXlvEgB31lIaJclYZg85Afg3TUMjKjwZuB0AXGYAKyYWw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796200461;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=B28HjdSa8qMDQp33KMcVH2qil5T7+e9/aBgY5Wteh28=;
	b=hVpRuuhJpiLO4ad/d2dOTbEztZ7xySFGjYAA5Zm2blVeSXjv6BUhwqOll0zfgmdDkGF3iS
	RoCi05d9iWWzXqBg==
From: "clocksource-bot for Linus Walleij" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-kernel@vger.kernel.org
Subject: [clocksource: timers/drivers/next] dt-bindings: timer: arm,twd-timer:
 Allow power domains
Cc: "Rob Herring (Arm)" <robh@kernel.org>, Linus Walleij <linusw@kernel.org>,
 Daniel Lezcano <daniel.lezcano@kernel.org>
In-Reply-To: <20261116-ux500-timer-twd-binding-v1-1-58099a54a440@kernel.org>
References: <20261116-ux500-timer-twd-binding-v1-1-58099a54a440@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179620045923.1190409.17383454293184167640.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the timers/drivers/next branch of c=
locksource:

Commit-ID:     5baa80835042afc9c611c32cf8ada519eb3046e5
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/daniel.lezcano=
/linux.git//5baa80835042afc9c611c32cf8ada519eb3046e5
Author:        Linus Walleij <linusw@kernel.org>
AuthorDate:    Mon, 16 Nov 2026 10:48:41 +01:00
Committer:     Daniel Lezcano <daniel.lezcano@kernel.org>
CommitterDate: Tue, 01 Dec 2026 20:13:47 +01:00

dt-bindings: timer: arm,twd-timer: Allow power domains

Allow TWD timer nodes to reference their power domain.

Acked-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Linus Walleij <linusw@kernel.org>
Signed-off-by: Daniel Lezcano <daniel.lezcano@kernel.org>
Link: https://patch.msgid.link/20261116-ux500-timer-twd-binding-v1-1-58099a54=
a440@kernel.org
---
 Documentation/devicetree/bindings/timer/arm,twd-timer.yaml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/timer/arm,twd-timer.yaml b/Doc=
umentation/devicetree/bindings/timer/arm,twd-timer.yaml
index eb11273..716d5f2 100644
--- a/Documentation/devicetree/bindings/timer/arm,twd-timer.yaml
+++ b/Documentation/devicetree/bindings/timer/arm,twd-timer.yaml
@@ -33,6 +33,9 @@ properties:
   clocks:
     maxItems: 1
=20
+  power-domains:
+    maxItems: 1
+
   always-on:
     description:
       If present, the timer is powered through an always-on power domain,
