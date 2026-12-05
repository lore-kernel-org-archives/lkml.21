Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796452395;
	b=wCPbdZEletTedJuT0IbWtLPNcVX/RrI8T+dcxIqjFdWRiyDOogq114O1QsRqNNT45jMA
	 3T1Z2kIyGyCW8tPWCOgkKxtq2AwBEEhuMSbw23j+nOFDp7w5Q9HNKwhiU+860JfPDIRI+
	 wG5aMy50XIE2AmB06dJ5IKsyRexLUUM67GslMha6ZJfuxNeSf3S9dLdkVwoA6TQAU1cpn
	 UPu+wICr2RSY6mMUD6zu2JCRa7HrTqpVqcDgWxXpH7kncfHVJhRkSiDOgIP8SomNDVo7G
	 AbHAXdShnj9RjLyZM2DhuYXWTQZVb22o+nZPGG1P+jfIR4mn50SlrTnfLAI4s+BIaWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796452395;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DNAYvXIixAtBz4mVORWubMyJUdH1jIkK0v8YzVTMeH0=;
	b=eizv6kB5ZLm29JiuNf5Eg4m5EStkVcl3gEfpqyxvj3V/H8DN84nHDm+XHA/ew0GGEqnD
	 V3xmsia67BDBd7LgCcsPVgO2sqQ2gRhKH5ifTvT1VQX865m41RoU/uN5Xtjf0nO+BGtGR
	 RJh5yvufhuR+rk2gCJV/VzH6OGPl3LsJsxq9zXWshcBmWeX/aVb6djApubC+TDpvP/eJM
	 lDFyajJwgfIpDgGBk0aPZs3uKH57jepJlp8GFHP3q/PQmP+qvQ+bgj5sGJ5p4gklls9AW
	 +t4aL3pqQuJBgTHtycF+qQWtb5Dmvo22gJlnkdqNi8YS8cQXuc6KQujbpqYuMzSu0mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sakamocchi.jp;
	spf=pass smtp.mailfrom=sakamocchi.jp;
	dkim=pass header.d=sakamocchi.jp header.i=@sakamocchi.jp header.a=rsa-sha256 header.s=fm1 header.b=Thv3Yvrn;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=n0u5F9uv;
	arc=none smtp.remote-ip=202.12.124.155
Received: from fhigh-b4-smtp.messagingengine.com (fhigh-b4-smtp.messagingengine.com [202.12.124.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA12E606A337
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 06:33:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA12E606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sakamocchi.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sakamocchi.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sakamocchi.jp header.i=@sakamocchi.jp header.a=rsa-sha256 header.s=fm1 header.b=Thv3Yvrn;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=n0u5F9uv
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfhigh.stl.internal (Postfix) with ESMTP id C7E7B7A00CC
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 01:33:13 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-03.internal (MEProxy); Sat, 05 Dec 2026 01:33:13 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sakamocchi.jp;
	 h=cc:cc:content-transfer-encoding:content-type:date:date:from
	:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to; s=fm1; t=1796452393; x=1796538793; bh=DNAYvXIixA
	tBz4mVORWubMyJUdH1jIkK0v8YzVTMeH0=; b=Thv3Yvrnbl3EycBEidMMctAmkA
	/upht3p15tFuaAjs3NJfZerGQm1896ap7R3WRNE6E96JnSzx+JTe0H13/vmNFjGp
	FZ1fuR5XuBFgU1cDvu8R8Haf1JtrB+ArLVO2CTs8iNadQmS/V/SaImWm74m1VvtZ
	3VDM0ZvDPwQHJp1nfp3QrqABQeuftI7B/gvKUpf8+BU7p8lt5wmLPnkqegRVUl6O
	mzD3ZwJPH70w9iLWRKuSMlgZuVfKFBlya2uU2Bj4VDuOxdeI81rjwVapdHQEiFP9
	BjnQsxNW+RJYxciEy/4HLg4TlO96ggZse6a9Z2i/rY+4JiU7mqt1J2fYpomA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796452393; x=1796538793; bh=DNAYvXIixAtBz4mVORWubMyJUdH1jIkK0v8
	YzVTMeH0=; b=n0u5F9uvMkYYBkiD8hxFAARNVBZQU2GMAAta6y4OxCq1tAiPlzM
	gbJ6nSqJJ55uoEao0A/eroMys1q1psGm8KqtbtIVUshIHs+FNK+xuooYM86xlbHS
	AyF1z2bYa1LmjEgJMbuqDMWMMnkUGQYAVPyrUnEyF9i1UTHduBXfjrUzlUptLH5F
	N+JyQqe1celYDzHraRCnHrY6KoPtVqYL6Aoqd2kPB2FOZRz8bCim+WDK+9VPMD0Z
	hLx7xilEURzd3mMHN2EooxWAnOnpyLdac2QPo2lvKo7FJQ82paLREwkOeaUnOkJ1
	Q0M66jo/tfsrL7WvMQmRnHwDAATC+vSstWA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=sakamocchi.jp a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796452393; d=sakamocchi.jp;
	mf=PG8tdGFrYXNoaUBzYWthbW9jY2hpLmpwPg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:mgQGXZk1rUx2HNtGgacKdEsRKnAluRGg5VJWhWKd1auICri
	RAAt3sSDp7nLkuj6UVeNRMl6FY3oiaKiGPYoQVwP+wkyxRRjseuZnk4bsoOn5S/t
	llM5jRTswU9IuAfAXa1sfjVeAOdmFGTblaelKH6VR8FylSscBa8sk10fQN6cBGln
	zXb1KfJEHtCRrMaVaQwUvaLd3gOPnbQgQUQ774bqzyBdQ8yqVmf7C5bx8ws7XY5d
	v2LjUKOBJRzFntdEQpIDckhEbd2ImYHBHTG9aE5iczy0LU9GwwRq3iTQ84DehcUQ
	u56LPDibxR4OFXn2I3g2CRhHYAxy0cBMY81larA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:0+T6YNL6fVMKtypDFtd4NZp6lalqcL8l2g2ScgGxUqE=:gp7vyW33Jav0q09WfTF7tH8JyUuYBWPiJJi+qlshDfI=;
X-ME-Sender: <xms:KbATa6CLSGi7Yh90UWI9g4mnbJFYEiVZZ6F3IxomOOA1p_5ZhKAF9A>
    <xme:KbATa8S2n_TpzOg5ZEy_wrlH1P0wcNkePcqt8iOieK2jiE0WIkNdPmhwEFy2Re-S3
    _UOixaj9WOYhsaK35wciFakWRNEtzFDy19xzmj65EvKVsvvUREjv7zK>
X-ME-Received: <xmr:KbATawplRoXP8PEf8aTe22Hzf1tpDyi0BRrlu5LiyognUl8vnyWb5w6JM1qOecrfux21OFKGhUmd-Odz_t4NiW5UGVp7DJL5XsIM4R1L5gnC8Q>
X-ME-Proxy-Cause: dmFkZTGTEpZZm9xHqaBRrIC/c7YfUwKLC/8F+aeoh+EFt9usTSucYaT/T3g71NxQ9BIlzA
    b4LNuAEW4t7AxlglRT1KhaF8iJBCSE2F9lZtpIyfIPW9T6VmYIHUwOan4VOk9LrwsV6hWI
    rfYhTG24kcKqBJN6Xc6beJGoZNo0HsEraEv3cUr0H0hFW4AGU+GoPVvwlTKv9FNQ9e1XJY
    4prCOo9ATnNbbIhjhXwgG0osLN/A06DSx/b/YlesnfkWoqd28j71FWiZ47vZcEsMEMz6np
    Mo4K0FHW72fXamb7Pb/5NRAEeDO1R6xn3ZqmF9kX1zblQr67diYCsUxhfymduh1MFM7+G9
    X8HzCM0joMQmjtuBeEhjGDhQyrsw676OkrZ4Nnu5nK9TjeB4YKmguJq6gmSLNojKpfuZTg
    /VxOb+XwVBocthfVbvKeVb22sjdgScbAT1DOU7Pnd2LLFKT2dfs6ovXJIpGlqfmbRidcCj
    +kMtcZPrLq/KTBqJCQGLcbYqAqTDIiRBa4jBme+Vh8le3rIOyYO3eDuPonhLc63wCSQxoN
    ma9iiu84EitSXO/AcKqbC2mqr8GRbqlBu8abExOhHnbkXNxHHxdxebm5lkFrPGgX3iMtFw
    iAbd1XgYVPW5DU8KKDr66DuSY0/19NSX/UzWVFVD5PHAOnXZ6VSiRXwRXz2A
X-ME-Proxy: <xmx:KbATa2yCidkNMvswHoy8OulKPcN1HZt0AUXTcAf6g6E9n50Mhjcb-Q>
    <xmx:KbATa9KZHHxla10RHY7WiJc-YsLNtZCbdtxpN9cY8ql_XLQzNnaIBw>
    <xmx:KbATawLrJtdlweJdFb6LOpLmNcXTL-k380_IUxINddGOXEdIZX6eLQ>
    <xmx:KbATa6vpd2IlkCO2n--TNGxt1SzZwXlapyBRGdLUTKugqfzkLgrz-A>
    <xmx:KbATa68qlUgOH3Yvs7PIwULMM0wHmEre3yx3mkyitNYF-RBni0N5ilpN>
Feedback-ID: ie8e14432:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sat,
 5 Dec 2026 01:33:12 -0500 (EST)
From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
To: linux1394-devel@lists.sourceforge.net
Cc: linux-kernel@vger.kernel.org,
	"Srh P." <sprystaiko@gmail.com>
Subject: [PATCH] firewire: core: fix use-after-free in build_tree() error path
Date: Sat,  5 Dec 2026 15:33:09 +0900
Message-ID: <20261205063309.57838-1-o-takashi@sakamocchi.jp>
X-Mailer: git-send-email 2.55.0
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

The error path of build_tree() calls free_fw_node() from inside
for_each_fw_node(). free_fw_node() calls kfree() while for_each_fw_node()
is still iterating over the nodes. This results in a use-after-free when
for_each_fw_node() accesses the freed node after the callback returns.

Instead of kfree(), drop the reference acquired by fw_node_create() with
fw_node_put(). This allows the final fw_node_put() in for_each_fw_node()
to release the node safely.

Fixes: 05bfb1327dc5 ("firewire: core: fix memory leak in error path of build_tree()")
Reported-by: Srh P. <sprystaiko@gmail.com>
Suggested-by: Srh P. <sprystaiko@gmail.com>
Signed-off-by: Takashi Sakamoto <o-takashi@sakamocchi.jp>
---
 drivers/firewire/core-topology.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/firewire/core-topology.c b/drivers/firewire/core-topology.c
index 512b7e4473af..e16d07f6673f 100644
--- a/drivers/firewire/core-topology.c
+++ b/drivers/firewire/core-topology.c
@@ -96,7 +96,7 @@ static void for_each_fw_node(struct fw_card *card, struct fw_node *root,
 
 static void free_fw_node(struct fw_card *card, struct fw_node *node, struct fw_node *parent)
 {
-	kfree(node);
+	fw_node_put(node);
 }
 
 /*

base-commit: 82d9180bdd384e36dc77c1700ab2f1dd18782a9d
prerequisite-patch-id: 97861a3446a8d3fc32017c2ff1f09502d36efe05
-- 
2.55.0

