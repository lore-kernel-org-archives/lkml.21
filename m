Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797982107;
	b=0aXfdcI8OeZa2rp2EdlGqy2BNuY7ksciyZFQJnfVpPIRCSOmN8xzOa/mTZlldEJnA49s
	 0p0q65OmT/S75ItMA9pp/hdC5ec2a60ewPoroJWzo54F+oCqDclAPRgGBaxZ13NN8zpxG
	 92YdZwJKyzFDqMweNxAlDOTkpTYtTwUXA4dfQSizKf0G2KJjS9WEb0z580Dr9f1bjHYlB
	 biXpLRf+infONRQ3feRjjD1Wk4F1xEZiK8lkdp6rsD4RyAzWCaanf1kkSAhrPchJ09lQB
	 xNTeVXkVI3Kb4IeIPOzhTtLtoSHxSnbN/W6lJG+3TfxN8M2focouf5pFFVKZYEQpAxg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797982107;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Zpt8ynGrXzpAVjm3KZNX1VMlmqpgAT8aOHw9W3HNt74=;
	b=A4ai9rVYeshe7nVPKHSsnEDG5YRe+JFXOICh5A30CnvdS+9zAmXjnUfPfk2lRIG2Nz83
	 acCXJKHSL59YlP8ekYoLSgzgNxd2f6SiyVsAN7U0Ryj5Gr8Lq/4ZXNHQi3VgaEUNUAx4K
	 UlKYj78TsmGE+MtNR3z2rs1VdDxH6Wy+r5/elq6jXqDCaTO1p4f66mFgQ68TMh7QTOm3S
	 JdMcgEugZGCHiZZb6aqmW9xAwyjDVEhe4cUZapUtBxcUXMTDSxoJAjnURccVEZvBsuVF/
	 v8UdXFg5DqqF3IDkxupC7fdfYitTDZItGYaGPea5H4txm8tVAd2Xs/PR/zAIBGqd30g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c6vohpl5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D13D8606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 23:28:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c6vohpl5
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797982107;
	b=rdwO3beTZTA5sR7semw+DpTgKbh9TCSXwWxq1HMcJlOG805JWBDySTVi0XY3/NdEZV+m
	 oSkWiFUWXmqFXfmfyxRidDAo4YFW5nGP6JNhbhI59hPQNJ4DTDsBUEtsBNxyyyzr7fT1H
	 TDvYP8NNke2OgnGYa1fEho1icqx8B/eEVAPyvEtjyDf3PRAVEMBKSXVxRdSN+lVC8rtNn
	 JRSEtVQ2hh0ViYamXzPjZZ/0P+Gi3AZPvocw04lI4mzyPnj7nMXtRDnsqH9Z+FqpqGfPl
	 hJv58rbU7c3LpxiRj+q1RkMuAG19a4M8A7vifYlApzSA3FCVhEaxxLhowu2a2Icl15Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797982107;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Zpt8ynGrXzpAVjm3KZNX1VMlmqpgAT8aOHw9W3HNt74=;
	b=aaOChQ+8z2UT8iO7lt33H91ViThBphDZpqjorAyG8h8PzOz1c49yHlH2QrZgyfJkCVwe
	 TQpQSzNLZ4rbaEM0u/tV+q4WpJKEhAM2BEahB9nF/KDyByBrJDRBsPu5ZSXFrLzdC4aE4
	 LXS0V8KE7vDB3NLPwsxuRvDNwTopf4SPWY8/AnjKkoHboYosiauyqcc8hxdmXtPMPOzxu
	 8Z5T69Eu9xQhDs5DgR1CmlC6vCmTfWgGTm+X6e6DEz9/Ts7fXS7u2CQA9DDXbLjBJO1yB
	 yPxuPAhA94injscfqN/3w4/x6xaC2CMb2uR8jHxdY8jKVIiTRjCoNQFMMxqOV7YldQw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id F0F1E1F000D9;
	Tue, 22 Dec 2026 23:28:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797982107;
	bh=Zpt8ynGrXzpAVjm3KZNX1VMlmqpgAT8aOHw9W3HNt74=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=c6vohpl5yXpwsEj/Y4bYR/7ykIchambtz6NkHrAcbSaNLq7Kya7VaQ+WwUHTJi1Sq
	 vBnpqfje9zU/u4K+TrmD2iF6A0/cTdZMLSMMZagwXqaS5F8xlGXrlhdvSdibyGXggr
	 vvemzQXbBvDyPwux5X3lQC3l0QvzyasrXmZPAK0rjOM9TNxf5aHGnSXUqxGonwU2zN
	 jYpy2hUudrIUQsmHOnyBS5QAgn2zugGRKXCsw37gYXV8y21da85aEOve7P+khZqjsn
	 4nP+6fdGQElMBo1tIEa/C2RbNyRILD+5zRhgs5G1zpzIrGT7axyzougVf9yB9gYSyN
	 Cnl6k/SBLajTw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4EC6856BEF;
	Tue, 22 Dec 2026 23:28:26 +0000 (UTC)
From: Weidong Wang via B4 Relay <devnull+weidongw.illinois.edu@kernel.org>
Date: Tue, 22 Dec 2026 17:28:26 -0600
Subject: [PATCH] ipmi: ipmb: Stop the transmit thread before clearing
 client and slave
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
Message-Id: <20261222-kbug-l2310-v1-1-fb971fdcb7ef@illinois.edu>
X-B4-Tracking: v=1; b=H4sIAJkHK2sC/yXMTQ5AMBBA4avIrDVpp+LvKmJBDQZBWkQi7q5Yf
 ov3LnBkmRzkwQWWDna8zB4qDMD01dyR4MYbUGKsEFGM9d6JCbWSIjEmymRKuo0l+GC11PL5zYr
 yt9vrgcz2HuC+H9YhH+duAAAA
X-Change-ID: 20261222-kbug-l2310-7cc4908e3f60
To: Corey Minyard <corey@minyard.net>
Cc: Andrew Manley <andrew.manley@sealingtech.com>, 
 openipmi-developer@lists.sourceforge.net, linux-kernel@vger.kernel.org, 
 Weidong Wang <weidongw@illinois.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797982106; l=1758;
 i=weidongw@illinois.edu; s=20261108; h=from:subject:message-id;
 bh=ZIXC6I/R6cK9i2Jg3oBjQQ7o5Aqj9sNHr1Z9LlBbbHs=;
 b=k6fTT3Go57HZQUe8G4NcdjlNL1xNTJsRCYnD6Lz0dfvzgAfwZq4iQ8vG31galJ0ZwCB8DzOom
 1vDIjvztDq8AKOlg2hARY+xQx66a0lhJaLB0geRT6uEgzfL0mJ45YVW
X-Developer-Key: i=weidongw@illinois.edu; a=ed25519;
 pk=DR2S1xPEa5sELrWPfOpvUphJQ2VHC+MDc/wJavE/ifg=
X-Endpoint-Received: by B4 Relay for weidongw@illinois.edu/20261108 with
 auth_id=1449
X-Original-From: Weidong Wang <weidongw@illinois.edu>
Reply-To: weidongw@illinois.edu
Content-Transfer-Encoding: 7bit

From: Weidong Wang <weidongw@illinois.edu>

ipmi_ipmb_cleanup() sets iidev->client and iidev->slave to NULL before
stopping the transmit thread. If a command is waiting for its response,
the wakeup from ipmi_ipmb_stop_thread() makes the thread retry the
send, and i2c_transfer(iidev->client->adapter, ...) oopses on the NULL
client. Stop the thread first.

Found by a static analysis tool.

Fixes: 63c4eb347164 ("ipmi:ipmb: Add initial support for IPMI over IPMB")
Signed-off-by: Weidong Wang <weidongw@illinois.edu>
---
The fix and the changelog were drafted with AI assistance (Claude Code,
with a second review by OpenAI Codex), then reviewed by the submitter.

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1):
  drivers/char/ipmi/ipmi_ipmb.o; no new warnings.
- checkpatch.pl --strict: no errors or warnings.
---
 drivers/char/ipmi/ipmi_ipmb.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/char/ipmi/ipmi_ipmb.c b/drivers/char/ipmi/ipmi_ipmb.c
index 0396e024c1b0..96a30037375b 100644
--- a/drivers/char/ipmi/ipmi_ipmb.c
+++ b/drivers/char/ipmi/ipmi_ipmb.c
@@ -443,6 +443,7 @@ static void ipmi_ipmb_request_events(void *send_info)
 
 static void ipmi_ipmb_cleanup(struct ipmi_ipmb_dev *iidev)
 {
+	ipmi_ipmb_stop_thread(iidev);
 	if (iidev->slave) {
 		i2c_slave_unregister(iidev->slave);
 		if (iidev->slave != iidev->client)
@@ -450,7 +451,6 @@ static void ipmi_ipmb_cleanup(struct ipmi_ipmb_dev *iidev)
 	}
 	iidev->slave = NULL;
 	iidev->client = NULL;
-	ipmi_ipmb_stop_thread(iidev);
 }
 
 static void ipmi_ipmb_remove(struct i2c_client *client)

---
base-commit: fa24f871aa15441dc509b2642318b82d7f5bbf0d
change-id: 20261222-kbug-l2310-7cc4908e3f60

Best regards,
--  
Weidong Wang <weidongw@illinois.edu>


