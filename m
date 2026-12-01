Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=121.127.44.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796161988;
	b=fbYIVfgxnNGhRAL+2w49koWPgJ1oGXjgF3vhzj1eKyvn4to6Ly34PsulqcIO0PgXTBbb
	 ARN0Kyk3KVLb3KEvfqq2ZAYB+s4cK2/PXtn71SHmMHBZr33u8EqfLPmACHUcm0l2iwtIv
	 hW+X3TqpcxfyodSaSAECViPt+eyFjtof3cYb+7sRbpZ7d9ho0v5n7UoLdiIFY+NgFqLyZ
	 KIpIgxNPQaAN/Nh+cQFvmzN/webzCoAtDnlwfnJpxSqBz1nio9p76w0NkSFXaZzbeuXUy
	 Whf9AfBA2G3o6ypTGb2ia94ltluzAV2hnd6VWKLzdq3kptWumG5xvUT8Yuf4P9hjWVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796161988;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:CFBL-Feedback-ID:
	 CFBL-Address:X-Forward-Email-ID:X-Forward-Email-Sender:
	 X-Forward-Email-Version:X-Forward-Email-Website:X-Complaints-To:
	 X-Report-Abuse:X-Report-Abuse-To:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=l0nyL4eTxUEHX1nhXbFQ6muOgvCcZAFr2KK3iKjtDU0=;
	b=BSZ0WLMV+oRT/Z8/A4IMdVf4HyTcT1WtKNQI8mXMAR0TdvZx14OvkKC0A93Uum1I4i/d
	 Ped723zudiz11kyAJ71lJT/vTrLNQpsmpLVPUjhhl51QmAXr7/ZV3nC51OQPdQwftA+ZL
	 aHIMOoYpcc3yOsjLcXJlShnFSjKqoytbTzozmiNDUOkLWktrlc8nEBE1UWf38RDGzRZLI
	 oWEfyG5zfUr2AkfnJJBzFjNqmUN6oaBp8ajyn5UPh0x87hgxbTQpp+aTwCc9iTiztYn9I
	 1hgkt1FpUH5V+76dXPSO0tY7racGU1r/zB4woDNBW2CtGdiy2gSI6+id9DsRZLTDigQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=maintainer.cc;
	spf=pass smtp.mailfrom=fe-bounces.maintainer.cc;
	dkim=pass header.d=maintainer.cc header.i=@maintainer.cc header.a=rsa-sha256 header.s=fe-54a0ea1b23 header.b=c0TUXq+x;
	dkim=pass header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=XnWbYJEU;
	arc=none smtp.remote-ip=121.127.44.66
Received: from smtp.forwardemail.net (smtp.forwardemail.net [121.127.44.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 745FE606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 21:53:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 745FE606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=maintainer.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fe-bounces.maintainer.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=maintainer.cc header.i=@maintainer.cc header.a=rsa-sha256 header.s=fe-54a0ea1b23 header.b=c0TUXq+x;
	dkim=pass (1024-bit key, unprotected) header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=XnWbYJEU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=maintainer.cc;
 h=Content-Transfer-Encoding: MIME-Version: References: In-Reply-To:
 Message-ID: Date: Subject: Cc: To: From: CFBL-Address: CFBL-Feedback-ID;
 q=dns/txt; s=fe-54a0ea1b23; t=1796161980;
 bh=l0nyL4eTxUEHX1nhXbFQ6muOgvCcZAFr2KK3iKjtDU0=;
 b=c0TUXq+xSrQ9baHqhpiX4qdgpgbyekhLG6d0jZUwKqed0fh/ZbupM73Pm286ylBEzGSex+cNE
 WFEfMBBMnVCVuYwQ46PIW1i+KpwajLurRA/ip5ckvI/2ABjc3qPrJjrIABUVBds497rsZ9yjNpY
 btICneTFxHEC/MoIh7EOZgY=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=forwardemail.net;
 h=Content-Transfer-Encoding: MIME-Version: References: In-Reply-To:
 Message-ID: Date: Subject: Cc: To: From: CFBL-Address: CFBL-Feedback-ID;
 q=dns/txt; s=default; t=1796161980;
 bh=l0nyL4eTxUEHX1nhXbFQ6muOgvCcZAFr2KK3iKjtDU0=;
 b=XnWbYJEUuw0mZd+yMRDuazBNxG6JGQuAxB9KK1wHaRwRL+QJ+GeAQAtydhXwjmvFygX2HoJh7
 Q6tTOSBUlwVboA/qa/DEazYFRn6LC50HjOOT4l9cK75oRIzYQp6aczavW9wmnwwGU6JoaQv4Lgp
 IN3iWL4pA1I0UE158bcflf0=
CFBL-Feedback-ID: 6b0f4184cd02cb9900ce9f92:8666a0e1fe3efc14276f31be547aa16e
CFBL-Address: abuse@forwardemail.net; report=arf
X-Forward-Email-ID: 6b0f4184cd02cb9900ce9f92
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
	=?UTF-8?q?St=C3=A9phane=20Grosjean?= <s.grosjean@peak-system.fr>,
	"Jakub Kicinski" <kuba@kernel.org>,
	"Andrew Morton" <akpm@linux-foundation.org>,
	"Alice Mikityanska" <alice.kernel@fastmail.im>,
	"Jeff Johnson" <jeff.johnson@oss.qualcomm.com>,
	"Lyude Paul" <lyude.paul@maintainer.cc>,
	"Chuck Lever" <cel@kernel.org>,
	"Michael Grzeschik" <mgr@kernel.org>,
	"Alexander Sverdlin" <alex@sverdlin.org>
Subject: [PATCH 2/2] .mailmap: Add aliases for my many identities over the ages
Date: Tue,  1 Dec 2026 16:51:40 -0500
Message-ID: <20261201215148.535215-2-lyude.paul@maintainer.cc>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201215148.535215-1-lyude.paul@maintainer.cc>
References: <20261201215148.535215-1-lyude.paul@maintainer.cc>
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

Somehow in over a decade of working on the kernel, I never noticed there
was such thing as a .mailmap file! Since this got pointed out to me after
updating my name in the MAINTAINERS file, let's update .mailmap with all of
the aliases/deadnames I've used over the ages.

Signed-off-by: Lyude Paul <lyude.paul@maintainer.cc>
---
 .mailmap | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/.mailmap b/.mailmap
index 32fd712cc8997..8a100814f598f 100644
--- a/.mailmap
+++ b/.mailmap
@@ -591,6 +591,12 @@ Lucas De Marchi <demarchi@kernel.org> <lucas.demarchi@intel.com>
 Lukasz Luba <lukasz.luba@arm.com> <l.luba@partner.samsung.com>
 Luo Jie <jie.luo@oss.qualcomm.com> <luoj@codeaurora.org>
 Luo Jie <jie.luo@oss.qualcomm.com> <quic_luoj@quicinc.com>
+Lyude Paul <lyude.paul@maintainer.cc> Lyude <cpaul@redhat.com>
+Lyude Paul <lyude.paul@maintainer.cc> <lyude@redhat.com>
+Lyude Paul <lyude.paul@maintainer.cc> Lyude <lyude@redhat.com>
+Lyude Paul <lyude.paul@maintainer.cc> Lyude Paul <thatslyude@gmail.com>
+Lyude Paul <lyude.paul@maintainer.cc> Stephen Chandler Paul <cpaul@redhat.com>
+Lyude Paul <lyude.paul@maintainer.cc> Stephen Chandler Paul <thatslyude@gmail.com>
 Maciej W. Rozycki <macro@mips.com> <macro@imgtec.com>
 Maciej W. Rozycki <macro@orcam.me.uk> <macro@linux-mips.org>
 Maharaja Kennadyrajan <quic_mkenna@quicinc.com> <mkenna@codeaurora.org>
-- 
2.56.1

