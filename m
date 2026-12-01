Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796116515;
	b=3F07snt6/jeKzc2rtWySAoHP30qrqj0L3NMtGLsEnwcQ4bjx0yRH0ViP1f3G/Y9DiwGi
	 mQkUc8GU51dFZGc2Ax5W/72vaITpsx2JPw/arGfvlDwtrjEcEcwbDQOIyCSq2IDtwiOsb
	 A/s8ehhyKahFZnLq99khR0azUQ7rEoUxBAAMZSQkbXU8rbAJ6cu3urNl3YiEAytVgepwl
	 wAH7sHIfW1QjQZBFvH1G084UkODOgTAxDRvka34nN+hYYjd6U83pG/W8hfj1cLTw84pYq
	 aNi0o4cpbqMsRn4neCpkZ1Vy1kj4AnAZp6jalyucZv/W8RairwE7MbnsAJHxrTwir7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116515;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=E6SkU/WgrTIEEab9B4EOQBHIuUd0VaWo2BYS7nNsOC8=;
	b=dz9Qg3pXviPdmnblFhqD8O9uJz9E8Qq4Ze2XNXrMhfC3CQj8hf7l/QQLGVcezZt/nIVd
	 gx6rTwo03nUgs8WCBxmi51gOMRhx3jmpHz7JW+h4fvcRxm0R0dLar6kWIakMXZqDZxSnw
	 Prs+k7a/MS83sua6CUK4nTylIQeAjExTRP9ZGpItug/x92XzlpXxtdqNlfVTWWTt7rfGz
	 YcFegigTsG6hvXgxt91HJegHNxx3ZLoypx7MLTQRKWCGOSNkGfwiaUY/hVmeVhzUJ3fP9
	 dN9NxiKs0I8e16TnkQctG90KZGrb+wR2fwZhKY/hiSc9LBAl50aUEczyienE6kxMn9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b="3yao/tnp";
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b="XGJ4V1s/";
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9C16606A320;
	Tue,  1 Dec 2026 09:15:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9C16606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=3yao/tnp;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=XGJ4V1s/
Date: Tue, 01 Dec 2026 09:15:10 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796116512;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=E6SkU/WgrTIEEab9B4EOQBHIuUd0VaWo2BYS7nNsOC8=;
	b=3yao/tnpjDPdSgIplE1XPokQbtMvp7LXc3e8SILIQ62Jc1BMVOKBWN7kK4Ha3bGvVDw3KW
	TmG6uxq3jv12GKYa+aFyn/SXZ/F39hyfyXJ6lFq/G+0LnFMC/2NSpUzWsKuGQeq+4yR6M1
	olm5i74gDbnyzBxRl8fXi3qgJ0YvtIrlzmfT7Vc7Goko59PGDrafakZfEqLHyc0onXJIeJ
	Pjrp6sp7/uCYvZF2xhPdu+8mYGOXXk0xpj30SqJsiJuaLoo+ScoUbGKLyIWIkDEE9hJIha
	e4MiNYUPr0r7JobtYFLaUD2ruYGfM4NBobWpJmn4lNaLXn65UEr/oR+GqDYpVA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796116512;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=E6SkU/WgrTIEEab9B4EOQBHIuUd0VaWo2BYS7nNsOC8=;
	b=XGJ4V1s/VS/Pjbwx2gW1AzZ9Xwhye4gmH/GVcI2eUWJe4VenXWl7ys4KhQVGi38CkxV5Nj
	73iHU5Ag1ZW0FJBw==
From: "tip-bot2 for Akshat Singh" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject:
 [tip: irq/drivers] mips: dts: Connect the EcoNet EN751221 intc to IP2-IP6
Cc: Akshat Singh <automobilehacks@gmail.com>,
 Thomas Gleixner <tglx@kernel.org>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261115-en751221-intc-all-lines-v1-3-dc03a40f47f0@gmail.com>
References: <20261115-en751221-intc-all-lines-v1-3-dc03a40f47f0@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179611651079.1190409.1183763365232962604.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the irq/drivers branch of tip:

Commit-ID:     d4673c92ff7f50ef7de22c887f0909b837c2a34a
Gitweb:        https://git.kernel.org/tip/d4673c92ff7f50ef7de22c887f0909b837c=
2a34a
Author:        Akshat Singh <automobilehacks@gmail.com>
AuthorDate:    Sun, 15 Nov 2026 19:26:03=20
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Tue, 01 Dec 2026 10:10:45 +01:00

mips: dts: Connect the EcoNet EN751221 intc to IP2-IP6

The interrupt controller presents the number of the pending interrupt
plus one, in binary, on the CPU interrupt lines IP2-IP7. Without VEIC,
chaining it to IP2 alone leaves the odd-numbered interrupts, such as the
QDMA, xHCI and the first PCIe port, waiting for an even-numbered one to
run the handler.

List IP2-IP6. IP7 is left out: the CPU can also signal its own timer on
it, and only hwirq 31, which is unused, needs it.

Signed-off-by: Akshat Singh <automobilehacks@gmail.com>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Link: https://patch.msgid.link/20261115-en751221-intc-all-lines-v1-3-dc03a40f=
47f0@gmail.com
---
 arch/mips/boot/dts/econet/en751221.dtsi | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/arch/mips/boot/dts/econet/en751221.dtsi b/arch/mips/boot/dts/eco=
net/en751221.dtsi
index 57ae84a..5e3f626 100644
--- a/arch/mips/boot/dts/econet/en751221.dtsi
+++ b/arch/mips/boot/dts/econet/en751221.dtsi
@@ -66,7 +66,12 @@
 		compatible =3D "econet,en751221-intc";
 		reg =3D <0x1fb40000 0x100>;
 		interrupt-parent =3D <&cpuintc>;
-		interrupts =3D <2>;
+		/*
+		 * The number of the pending interrupt plus one is presented in
+		 * binary on IP2-IP7. IP7 is left out: the CPU can also signal its
+		 * own timer on it, and only hwirq 31, which is unused, needs it.
+		 */
+		interrupts =3D <2>, <3>, <4>, <5>, <6>;
=20
 		interrupt-controller;
 		#interrupt-cells =3D <1>;
