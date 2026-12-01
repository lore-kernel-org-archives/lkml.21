Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=121.127.44.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796161988;
	b=3YZ0HGLWTv+kF7XT88/3XUDDSjmAw1hai0nXcnt+FpvCZHXQwYIw/zdKzt+SHxOuGrT9
	 X688+qa8uT+NFa2evLjc3um4BWs+3eDY3TINhtgbrEAm2ay1ozXMi4Hks3zC+ysqBNLhk
	 /G1jpp4V0TbRkF+jaDgNtCf8VrW17l5c1ETnpdesnDS2YNb6NiB69wHDUuRxIWCGjwqJP
	 tgDW68FrNJAH8XHlpKNsKI2Q+AHc8YQ049fSIIl/plkrSHDSO+A9Y5UgqM+o7/Knfawnw
	 tWSOkB+boUPJ7twmuI9mHh4WS1QNoRageHe2kcCHuF4re+PLXAzsvjsln11DrAlKgMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796161988;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:CFBL-Feedback-ID:
	 CFBL-Address:X-Forward-Email-ID:X-Forward-Email-Sender:
	 X-Forward-Email-Version:X-Forward-Email-Website:X-Complaints-To:
	 X-Report-Abuse:X-Report-Abuse-To:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=dZZzi8iAsxAGGd4w9I/tGm1nbqYcEPwg4wEAUWONY0I=;
	b=RDBjA9hXdLmFtXRV+NeOiRkeIATW5tXr1hRszCMQtmGSMcKy9XpNqra2cWDVioX04VK1
	 EW3Ioiww8Eh6s1CKwbW3lZ1kRmj13hBbaStSifZ3Afnl3uWzka2YvvSjoD9TmDUsAx0zj
	 YvGip1YHCTD66wkgaRnAA1haUR2f8BC9cC+BoCSiukKhu+HYN/EnPbd9hzkT1cGhNO4yM
	 fW9F4WgDuimPO1U0QIZQ2gbBjwLUNiYV/Ch+JlG40tBUiY0CUzSsJzqQsT5irxgZsZ7zp
	 LT9wm+fRO4WJWzflxFZvC09a81HC2Erl79sDFCpyVHOVZVaH1CfEZCP1tfa8GHqHDjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=maintainer.cc;
	spf=pass smtp.mailfrom=fe-bounces.maintainer.cc;
	dkim=pass header.d=maintainer.cc header.i=@maintainer.cc header.a=rsa-sha256 header.s=fe-54a0ea1b23 header.b=Rg+z6y0C;
	dkim=pass header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=JQ5noD38;
	arc=none smtp.remote-ip=121.127.44.66
Received: from smtp.forwardemail.net (smtp.forwardemail.net [121.127.44.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 745F0606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 21:53:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 745F0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=maintainer.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fe-bounces.maintainer.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=maintainer.cc header.i=@maintainer.cc header.a=rsa-sha256 header.s=fe-54a0ea1b23 header.b=Rg+z6y0C;
	dkim=pass (1024-bit key) header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=JQ5noD38
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=maintainer.cc;
 h=Content-Transfer-Encoding: MIME-Version: Message-ID: Date: Subject: Cc:
 To: From: CFBL-Address: CFBL-Feedback-ID; q=dns/txt; s=fe-54a0ea1b23;
 t=1796161981; bh=dZZzi8iAsxAGGd4w9I/tGm1nbqYcEPwg4wEAUWONY0I=;
 b=Rg+z6y0Cao1Vj8oq8CReNiKDm9h7fD0vyLmdLoeaIDub5BtfsNlwxmzvLMI8Vn3nm8Sp3MiCN
 jQmuqMxJgQMIBwk4zFJCVpjBoq/08c2T6bT4XKpdkPFk586cP0DI4HO5cgDypZ/zg2Ek4PE0K+N
 U/471CiFsbmRon2kONVwaYk=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=forwardemail.net;
 h=Content-Transfer-Encoding: MIME-Version: Message-ID: Date: Subject: Cc:
 To: From: CFBL-Address: CFBL-Feedback-ID; q=dns/txt; s=default;
 t=1796161981; bh=dZZzi8iAsxAGGd4w9I/tGm1nbqYcEPwg4wEAUWONY0I=;
 b=JQ5noD382BiTpR9asZ4cY2vPeWnAonOPLv8rtuZa7SIqIdjH06gyQsT6XPK52DdD2GRpTuDOV
 hgwEkQh/nS7kEn7kRDCrg+L8H6OrN9UdYVVt3xSGI+3ELJRcUKeS5lhSjjgoZbN4vwXiMMsuyTv
 HAJ3LLjUD0C9FBb6MsQsxi4=
CFBL-Feedback-ID: 6b0f4180cd02cb9900ce9f53:cf61055c73d05bdc07f5f4987177b3a1
CFBL-Address: abuse@forwardemail.net; report=arf
X-Forward-Email-ID: 6b0f4180cd02cb9900ce9f53
X-Forward-Email-Sender: rfc822; lyude.paul@maintainer.cc,
 smtp.forwardemail.net, 121.127.44.66
X-Forward-Email-Version: 2.19.42
X-Forward-Email-Website: https://forwardemail.net
X-Complaints-To: abuse@forwardemail.net
X-Report-Abuse: abuse@forwardemail.net
X-Report-Abuse-To: abuse@forwardemail.net
From: Lyude Paul <lyude.paul@maintainer.cc>
To: dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Cc: nouveau@lists.freedesktop.org,
	"Eugen Hristev" <ehristev@kernel.org>,
	"Jakub Kicinski" <kuba@kernel.org>,
	"Andrew Morton" <akpm@linux-foundation.org>,
	"Alice Mikityanska" <alice.kernel@fastmail.im>,
	"Jeff Johnson" <jeff.johnson@oss.qualcomm.com>,
	"Lyude Paul" <lyude.paul@maintainer.cc>,
	"Chuck Lever" <cel@kernel.org>,
	"Michael Grzeschik" <mgr@kernel.org>,
	"Alexander Sverdlin" <alex@sverdlin.org>
Subject: [PATCH 1/2] .mailmap: Fix alphabetic sorting of Lance Yang
Date: Tue,  1 Dec 2026 16:51:39 -0500
Message-ID: <20261201215148.535215-1-lyude.paul@maintainer.cc>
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
Content-Transfer-Encoding: 8bit

I went to go update .mailmap to add some aliases for my new email address,
and made the discovery that this name in particular doesn't actually seem
to be alphabetically sorted. Since I'm modifying this file anyway, let's
fix it while I'm here.

Signed-off-by: Lyude Paul <lyude.paul@maintainer.cc>
---
 .mailmap | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/.mailmap b/.mailmap
index 7fb33babc9312..32fd712cc8997 100644
--- a/.mailmap
+++ b/.mailmap
@@ -544,6 +544,8 @@ Kuniyuki Iwashima <kuniyu@google.com> <kuniyu@amazon.com>
 Kuniyuki Iwashima <kuniyu@google.com> <kuniyu@amazon.co.jp>
 Kuniyuki Iwashima <kuniyu@google.com> <kuni1840@gmail.com>
 Kuogee Hsieh <quic_khsieh@quicinc.com> <khsieh@codeaurora.org>
+Lance Yang <lance.yang@linux.dev> <ioworker0@gmail.com>
+Lance Yang <lance.yang@linux.dev> <mingzhe.yang@ly.com>
 Lee Jones <lee@kernel.org> <joneslee@google.com>
 Lee Jones <lee@kernel.org> <lee.jones@canonical.com>
 Lee Jones <lee@kernel.org> <lee.jones@linaro.org>
@@ -589,8 +591,6 @@ Lucas De Marchi <demarchi@kernel.org> <lucas.demarchi@intel.com>
 Lukasz Luba <lukasz.luba@arm.com> <l.luba@partner.samsung.com>
 Luo Jie <jie.luo@oss.qualcomm.com> <luoj@codeaurora.org>
 Luo Jie <jie.luo@oss.qualcomm.com> <quic_luoj@quicinc.com>
-Lance Yang <lance.yang@linux.dev> <ioworker0@gmail.com>
-Lance Yang <lance.yang@linux.dev> <mingzhe.yang@ly.com>
 Maciej W. Rozycki <macro@mips.com> <macro@imgtec.com>
 Maciej W. Rozycki <macro@orcam.me.uk> <macro@linux-mips.org>
 Maharaja Kennadyrajan <quic_mkenna@quicinc.com> <mkenna@codeaurora.org>

base-commit: 28f286b0dfa9610d4ee2447415e964e8bc603056
-- 
2.56.1

