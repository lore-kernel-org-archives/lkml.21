Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587903;
	b=1+q+gJWMFJspFMo0aISmB88aB+I5MSzUrT4KKCGmmWEUbcMQ+JgvMN0jMoTS9HZP52X5
	 YVxIIX7Es1dbYFVm3M0aKjQXkTlLXpYmZnE4YigZdFyB6w13Coq9kqpzhXc4Ah9TjKrwI
	 VmkD1QRNQ12E3PdavsmansCE1oAQgbJoQKeS87qlMTsscsHfoa9bOF6Hcqt0FmILOm8yk
	 OlUV4zI/F2Xj+45swu+AGpCwyWCq98LW9UIJJ6Qhlh5gncPpJPr6x0zCDr3HivzBp+4KL
	 ElYQR4uv7pWsdlq+da7pvgLE1rReUqObcNWdGFrvE94suMA+JlZnJuzFvytzJcl755A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587903;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=TTMGtA59Gsd1THKoyWEeM/Q6D6oHYXRqjPOtcmRsXXE=;
	b=plKfij/umZPEfFYdThR7Q3ITAZ/drAGzfRpuAjXwVuRCPlkwPsdrlKIoMWXVuH0vWeU0
	 W6eSIB0yFC3yUZtzNMxywI/hlSRM1hnkhA9r8xbPRgBHJ/DUuiV91tT+rIoxiX12q9JsY
	 vyE7X65GMy8buQOIImSnXpIeOdJZOe99BD1TIzrHnnv9+2ha8WM6xJRM7fwWxUmOKUpRT
	 IOJwghI/KuRAoUB0iC7rbCQZyOTJCk7+8l/TCtdh8PS1Nbq4Ow2rk+/J2AFOsXeCBTuin
	 yoWwtvlgr9objrlUH1ELwEq1BhmUcMkxKxIL7cNZdHd5o+OOnf+RTp+z5RduP1iyocg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=Tw9KKw2G;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b="SBxMJ/+j";
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86F8A606A68F;
	Fri, 18 Dec 2026 09:58:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86F8A606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=Tw9KKw2G;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=SBxMJ/+j
Date: Fri, 18 Dec 2026 09:58:20 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797587901;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=TTMGtA59Gsd1THKoyWEeM/Q6D6oHYXRqjPOtcmRsXXE=;
	b=Tw9KKw2Gzevy+E86aHdBBeMjCwJwHH7pUMLpA+WSEW63EF5fDcK3ihscetrVvdqk0RJs/R
	LSCrZ7jQFwYbhnWOXb5PjQn0kuuNc3rYUdtMP/dvq/hKcyAG7cmjlPVOMsQc56C6Sc80Rj
	W0Oh+b0rauDGkmDKJcYSFtnqiPglTlKUgVrIEqiUpMkDfoML1gkqasn3lewyvxXpNWtx25
	QnCRGRp4n0Gd+k2cxWkDhezQ7jA34eMyJq82cCxEA7qEi4TIml9HMLqOcSeL8TjQCSGhaX
	V6itHICoEeP2oGKxi8ESVYSH7m+MXt+nw3+JKd36uVcYLahNo/X0KljB+Be0Kw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797587901;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=TTMGtA59Gsd1THKoyWEeM/Q6D6oHYXRqjPOtcmRsXXE=;
	b=SBxMJ/+jkYJW0QRW1aTWR6maRt56D4zI8cqJsoevKG+1IlFKELroumzzjDQ1w7qeOMme6B
	0iT9i/AGSgpsRaDA==
From: "tip-bot2 for Artem Novak" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject:
 [tip: timers/clocksource] dt-bindings: timer: renesas,tmu: Add SH7305 support
Cc: Artem Novak <artem122novak@gmail.com>,
 Daniel Lezcano <daniel.lezcano@kernel.org>,
 "Rob Herring (Arm)" <robh@kernel.org>,
 Geert Uytterhoeven <geert+renesas@glider.be>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261023020932.23836-1-artem122novak@gmail.com/>
References: <20261023020932.23836-1-artem122novak@gmail.com/>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179758790070.3929465.12771180443917191454.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the timers/clocksource branch of ti=
p:

Commit-ID:     57d9a3b693ee6d804250beb4a21f537ad33ce7f7
Gitweb:        https://git.kernel.org/tip/57d9a3b693ee6d804250beb4a21f537ad33=
ce7f7
Author:        Artem Novak <artem122novak@gmail.com>
AuthorDate:    Thu, 22 Oct 2026 20:09:32 -06:00
Committer:     Daniel Lezcano <daniel.lezcano@kernel.org>
CommitterDate: Thu, 17 Dec 2026 11:37:24 +01:00

dt-bindings: timer: renesas,tmu: Add SH7305 support

Add the SH7305 compatible string to the Renesas TMU Device Tree
binding.

Exclude SH7305 from the mandatory resets property, following
the convention used for older SuperH TMU implementations.

Signed-off-by: Artem Novak <artem122novak@gmail.com>
Signed-off-by: Daniel Lezcano <daniel.lezcano@kernel.org>
Acked-by: Rob Herring (Arm) <robh@kernel.org>
Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>
Link: https://patch.msgid.link/20261023020932.23836-1-artem122novak@gmail.com/
---
 Documentation/devicetree/bindings/timer/renesas,tmu.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/timer/renesas,tmu.yaml b/Docum=
entation/devicetree/bindings/timer/renesas,tmu.yaml
index b122959..263f60b 100644
--- a/Documentation/devicetree/bindings/timer/renesas,tmu.yaml
+++ b/Documentation/devicetree/bindings/timer/renesas,tmu.yaml
@@ -51,6 +51,7 @@ properties:
           - renesas,tmu-r8a779f0 # R-Car S4-8
           - renesas,tmu-r8a779g0 # R-Car V4H
           - renesas,tmu-r8a779h0 # R-Car V4M
+          - renesas,tmu-sh7305   # SH7305
       - const: renesas,tmu
=20
   reg:
@@ -110,6 +111,7 @@ if:
             - renesas,tmu-r8a7740
             - renesas,tmu-r8a7778
             - renesas,tmu-r8a7779
+            - renesas,tmu-sh7305
 then:
   required:
     - resets
