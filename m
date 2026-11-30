Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=121.127.44.73
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796080465;
	b=xvp6dUt1fpNlzdZnRHOSYmYOOJq0cIAdiymZVv2Ymh2BszAYX/f1zW2odFSnuGoQqwVj
	 g1BytEPBpLdNMOGKc9PL1l7IuPr5o7SJhjoGUCymEHXjLhm/nRSCEV7v4xsh6A4cGlDw4
	 qjqJepnDmFfPRO52K3JmGhRfvNZiyY9vF502xThyVOuJ49As7htpRupHoGSF0knKXp2LE
	 2jkNcDAaM3pfKtxlGGKrebWZ7vVI90NBLJB6D43fpzzNjT8UHlMq4YFuTIX5PMqqJlbyL
	 oW4mkrj77u4ltXiUcpQwQRttZuyWsAlS9gQvJHxxg32l8HRBYn378IpnGqfSYtF0PHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796080465;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:CFBL-Feedback-ID:
	 CFBL-Address:X-Forward-Email-ID:X-Forward-Email-Sender:
	 X-Forward-Email-Version:X-Forward-Email-Website:X-Complaints-To:
	 X-Report-Abuse:X-Report-Abuse-To:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=o8yMzjJXyIKDMpdADKernUBKO7Mwld1aw3YY+Bidons=;
	b=OmyIqMg4zRLNhJiNTvWHrCUBhiFVUXeAnw23qP6vEvXq48HwlRcTMz9ggnF2cMe9ImdR
	 48lhjS0rafnLjY+jo7qxauj8Ee8f+lCOWVQ1Cgsio2prlwVKY2dyR+G7me1Cfd6QvWWus
	 109g8UXO2pacWXPiYIMT8mPQtVRBitFDptsJnwNtLKhcmDvQP8sxp2sUSxWEMxuFTXzNB
	 I5W5tUMTRUt8YkfuYcn1cBUgoxWo3WziCHvoUWo2s+0hWsyh5Mgs86U7eYp3fP33ULyXl
	 bgXl75IQKS6qTg2Qi1ajxLPC/66dB8cC6NcbQG0z/qYaNZsQfezatlz5ffJOvkbmuEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=maintainer.cc;
	spf=pass smtp.mailfrom=fe-bounces.maintainer.cc;
	dkim=pass header.d=maintainer.cc header.i=@maintainer.cc header.a=rsa-sha256 header.s=fe-54a0ea1b23 header.b=oizXmIJH;
	dkim=pass header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b="eqkPTlB/";
	arc=none smtp.remote-ip=121.127.44.73
Received: from smtp.forwardemail.net (smtp.forwardemail.net [121.127.44.73])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A993606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 23:14:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A993606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=maintainer.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fe-bounces.maintainer.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=maintainer.cc header.i=@maintainer.cc header.a=rsa-sha256 header.s=fe-54a0ea1b23 header.b=oizXmIJH;
	dkim=pass (1024-bit key) header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=eqkPTlB/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=maintainer.cc;
 h=Content-Transfer-Encoding: Content-Type: MIME-Version: Message-ID: Date:
 Subject: Cc: To: From: CFBL-Address: CFBL-Feedback-ID; q=dns/txt;
 s=fe-54a0ea1b23; t=1796080457;
 bh=o8yMzjJXyIKDMpdADKernUBKO7Mwld1aw3YY+Bidons=;
 b=oizXmIJH2I2noh+8dZMf/z6fv1dgep/mZ7S+otJN1UlJeAZlidBZN1M/ZmCT6mP88kvP/+L/A
 o7WctbnMgMIULOqEHmi7fGkEp0vXUSNeui+T7yGBScR1V8FZWxggu/arHrbZlbNnjE0jW/F1CpK
 oaSCeei0IPKzwIaY96wew/0=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=forwardemail.net;
 h=Content-Transfer-Encoding: Content-Type: MIME-Version: Message-ID: Date:
 Subject: Cc: To: From: CFBL-Address: CFBL-Feedback-ID; q=dns/txt;
 s=default; t=1796080457; bh=o8yMzjJXyIKDMpdADKernUBKO7Mwld1aw3YY+Bidons=;
 b=eqkPTlB/pfiv+8P5ZhkQ3dJsdrD3zAsmZOVARM4wf+c8p0Ma5JAVwEOAgC2aWQBPQh837PSyQ
 8V1jR1F3ztNhZ6gURGGuKK0CR63ZWjPd1gvwH7w8jY13BbxPWmnw0e06tXjb0qARO+2jsZ4MtPe
 IbDBO1joEQKI9BzUNeO8zB8=
CFBL-Feedback-ID: 6b0e0348c9c93dac61dc8128:f0a99541201812fb0a5e1f32f4f87107
CFBL-Address: abuse@forwardemail.net; report=arf
X-Forward-Email-ID: 6b0e0348c9c93dac61dc8128
X-Forward-Email-Sender: rfc822; lyude.paul@maintainer.cc,
 smtp.forwardemail.net, 121.127.44.73
X-Forward-Email-Version: 2.19.40
X-Forward-Email-Website: https://forwardemail.net
X-Complaints-To: abuse@forwardemail.net
X-Report-Abuse: abuse@forwardemail.net
X-Report-Abuse-To: abuse@forwardemail.net
From: Lyude Paul <lyude.paul@maintainer.cc>
To: rust-for-linux@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: "Miguel Ojeda" <ojeda@kernel.org>,
	"Lyude Paul" <lyude.paul@maintainer.cc>
Subject: [PATCH] rust: Update my email in MAINTAINERS
Date: Mon, 30 Nov 2026 18:14:06 -0500
Message-ID: <20261130231409.332971-1-lyude.paul@maintainer.cc>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update the email address I use for various rust subsystems, since I'm no
longer using my redhat.com email address.

Signed-off-by: Lyude Paul <lyude.paul@maintainer.cc>
---
 MAINTAINERS | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 84cb98ef4c498..6281143208e2e 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -11979,7 +11979,7 @@ M:	Andreas Hindborg <a.hindborg@kernel.org>
 R:	Boqun Feng <boqun@kernel.org>
 R:	FUJITA Tomonori <fujita.tomonori@gmail.com>
 R:	Frederic Weisbecker <frederic@kernel.org>
-R:	Lyude Paul <lyude@redhat.com>
+R:	Lyude Paul <lyude.paul@maintainer.cc>
 R:	Thomas Gleixner <tglx@kernel.org>
 R:	Anna-Maria Behnsen <anna-maria@linutronix.de>
 R:	John Stultz <jstultz@google.com>
@@ -24699,7 +24699,7 @@ RUST [SYNC]
 M:	Boqun Feng <boqun@kernel.org>
 M:	Gary Guo <gary@garyguo.net>
 M:	Alice Ryhl <aliceryhl@google.com>
-R:	Lyude Paul <lyude@redhat.com>
+R:	Lyude Paul <lyude.paul@maintainer.cc>
 R:	Daniel Almeida <daniel.almeida@collabora.com>
 R:	"Onur Özkan" <work@onurozkan.dev>
 L:	linux-kernel@vger.kernel.org

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.56.1

