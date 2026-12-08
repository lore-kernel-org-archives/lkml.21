Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749287;
	b=KcWtTbcibJHODPk6cQ0VGpW32gQ3qikDkvKBvq3EUz6vJ4Nch3iPpCglRciUCusf5DOZ
	 n2YEQKE0a+uSABGzFLCmA3OJ3vNvfoGpKHFd3LvuBJIbTUJlIQzsWO+5R8mY3ZDOtw6sA
	 +ENAm8Cy7VCCoCTw3pI8iqQ25afjsTKX3cf8mT7wOcEk9VplGQRDfwdSjEUPpWUanKRKF
	 ygZSP7CdExJq5lAFAOOoVMSZGXKnlBfOFRwRuvmguEkCu4WjPsJoDZtdVD4eVxLYXX0+C
	 mElPePfgyplqVNbTt69+IoufQUSsIwU66nYFp29dPwZ1dGXVzK/PQps5bzqKw697yjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749287;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=K4gE0rI/bzAeKYhYTRIQS7QaYrH4w19E1CuS5JaxEPc=;
	b=23f8F/cooQmUAqWxEy+bU7+qGhMTljHa7k76jdxdelt064zvnCUFDQ0O/NlzvIQ1Fv/D
	 +zsyFaRi/4wWGuBsuF8OJC3LeNRFb9Fewu6hxYgJamQeQUMVuZ+/nIVw5RdBF2grtVlCt
	 kpDjIyzg9+m+n/zAmC9SdvDkVGx+SZIWEAOaMr6Y1qPWljqn5wyGpDttN0C89fXxenc6s
	 R9k3VnbnhhN3U8Ea+Tm+6NPW+4UDTHIBw+HlKCH1xbjHuEYd4EF8/pYkPPSjSy/v1WYWc
	 dbggLsX6QGlb4ut+PtTslQmRisAQwsFcNKCwd8/Jwq7ycTKyoT+lt1E6JbLCFga6u6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=44tyKPpf;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=UYE0w8gn;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F49F606A31D;
	Tue,  8 Dec 2026 17:01:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F49F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=44tyKPpf;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=UYE0w8gn
Date: Tue, 08 Dec 2026 17:01:21 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796749284;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=K4gE0rI/bzAeKYhYTRIQS7QaYrH4w19E1CuS5JaxEPc=;
	b=44tyKPpfTxv12KSm+K2UcND07rapv0gz4EvQ33oTYlOnQv4YQ3paU1oj9yX/TZv2Gz+raL
	zP3RygSzxtfuRZnKiU8f19GHwNSvbp9iGnraR9vdwZSG4Q5D7TRWmifavAzcAVC6ImTW2l
	WPbXt7XFemiDbE3+kwVQekKkpOI5YTkKJolUxgnOQB1A+7eKZH4Kv2IKUkp5AUkOWOOGma
	jbWPr5hwDRPzkh3YIeo/bfxyh/5ejMdAN2guGvCgcUPJu7Nvn7X7Ml6hpRd4ZvHFY1T6Eu
	DbbkT1DTK4RTxutrqzAW607mV3hXwgpkFvAXsqHCLsfjkD3+9h7Lv/DvpArVgw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796749284;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=K4gE0rI/bzAeKYhYTRIQS7QaYrH4w19E1CuS5JaxEPc=;
	b=UYE0w8gnVHO41FYwgSwBC3yAhkTGAexmCaLu3liUtjsLB/Dzjul9lc+t/ffig8vxMuXMYf
	hAFrD+1mFNL5BWCw==
From: "tip-bot2 for Yuwei Chen" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: irq/drivers] irqchip/ath79-cpu: Plug device node leak in
 ar79_cpu_intc_of_init()
Cc: Yuwei Chen <2522445001@qq.com>, Thomas Gleixner <tglx@kernel.org>,
 x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <tencent_1938C9C4D953E5EB2E8CA8500A6FF583DB07@qq.com>
References: <tencent_1938C9C4D953E5EB2E8CA8500A6FF583DB07@qq.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179674928185.2286038.1500964447168946184.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the irq/drivers branch of tip:

Commit-ID:     74f3df7413d3223aa0af68f0a8b15592aef24ba5
Gitweb:        https://git.kernel.org/tip/74f3df7413d3223aa0af68f0a8b15592aef=
24ba5
Author:        Yuwei Chen <2522445001@qq.com>
AuthorDate:    Wed, 02 Dec 2026 20:47:24 +08:00
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Tue, 08 Dec 2026 17:55:38 +01:00

irqchip/ath79-cpu: Plug device node leak in ar79_cpu_intc_of_init()

of_parse_phandle_with_args() returns holding a reference on args.np, but
only args.args[0] is used and the node is never released.  Drop the
reference after retrieving the channel number..

Fixes: b29e8b87d589 ("MIPS: ath79: Add OF support to the IRQ controllers")
Signed-off-by: Yuwei Chen <2522445001@qq.com>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Link: https://patch.msgid.link/tencent_1938C9C4D953E5EB2E8CA8500A6FF583DB07@q=
q.com
---
 drivers/irqchip/irq-ath79-cpu.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/irqchip/irq-ath79-cpu.c b/drivers/irqchip/irq-ath79-cpu.c
index 64272b1..9d9dd32 100644
--- a/drivers/irqchip/irq-ath79-cpu.c
+++ b/drivers/irqchip/irq-ath79-cpu.c
@@ -93,6 +93,7 @@ static int __init ar79_cpu_intc_of_init(
 			return -EINVAL;
=20
 		irq_wb_chans[irq] |=3D BIT(args.args[0]);
+		of_node_put(args.np);
 	}
=20
 	return mips_cpu_irq_of_init(node, parent);
