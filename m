Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798063670;
	b=NaoXLMap8/xVTRRKKNpUHMppX03a0A1oA/zfy7kt1/LLHjS/JZizkG2Mbc9uf7jGZa6x
	 qQnnC9kS137MOfB2bwLjLv6GlGYPquCeu3QGGdlSQKiqy6JWoucSzVkPzp5hIusQVE4AX
	 bqKSYlwmBy2/8pE42RihuNxE0bdmmHsGEFZI7rn2/rrq1d4ypmhJg+XpctVMJ65vZUvas
	 3x+WNVyEzCEEA+qTMQ2PfwzjcjYsNsm8N9MNXzHdx9eXyIL03ZGdcXHCgdsRjNgQT1LJp
	 fI0EcTjqs/ohD0K6w1ZfofV2/7oMnverzQ3kGWHNukfE0O9FxMm3RNdsFgSslW6bgPA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798063670;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=QcGUY5vj4VZuUJBObcRrEQpgkyYcxA2OwInnWzZ0ctk=;
	b=HpUZgPoqKymsbvsB5LauBn43/iKuWONiwZt1It/+pOfV5/SjXK62XX6JRzm+3W+lVEmb
	 MhAxaC6DKetEZIzc2HL6xlnOn/XMCzTHe+W7avInrngZfIshrSDqZKp3tq3TwJ1K98KaE
	 vO5sibC4E7p+oCCz7zHiLcMxPU1EQjohwffw/JnSrKrxpSQHr4uU68F7yqYjM6HpjVIsZ
	 RXEYb3JuHAIA3x30edJeyYFzd9DppdQ5CV2nZ0yaglJzZTt2RYFeYlVuJciW7QMJ8ebtN
	 9jOm0+3C+tiyj/WwBj1Ho3/SFCvLIAnOzkh0rSo1YKE/o+ckdToQnSlNb0Myr1VfScA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GMa3ZZte;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA408606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 22:07:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GMa3ZZte
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798063669;
	b=I0/GaqmZR8ZAp6hd4fAVZ3AkrMNFRgRtj9YlWf0F6QpnMMEAwYSyEyWAWroLPlTm+fDE
	 77YhA4GNZ8RClw1xzfAb2UzRrNVqavPZK9zcKXw55oEnipOO8Zb2H+e6OyjjFKEh2rkBI
	 vdy+ftD4emP+PHW4x8i3ETcHmyyjVEnggwKWqENDg9BArKTnulSrAVs5xp3RCWm77D2G2
	 2BMpwIM/KHv5VMBqKijdOrcJwOdBBBuEwvXkldjxz5/QlPrWgYiYe9Ip+28LgT5nRE7z4
	 Yn6aM6ZvCvONqQYaQiUNak2ESGaf1Be674by8Q2XkySCHIf9jTj6Kmld7W8r/okNTNQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798063669;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=QcGUY5vj4VZuUJBObcRrEQpgkyYcxA2OwInnWzZ0ctk=;
	b=eDSRTND8eVToe0WF90A25/zFIKgOIlRtpNDYbOtVj9JOnm3uRm/MCuxJCU/vu/ZL6+HF
	 qlsRCktM3y003BbrNtGmu4dSNO2uRZIuGX49SPsflLWBypB+XwG7er1VbcAxDgfHOlTkn
	 ZL3DiGEF3SfXD2ycURCqGBK4CQ8ePJVPH7/5bNtCDfbI+dGCVa+dWypQpr0dw6PuVflpm
	 l9A/6FvtlPGidDhSy3WFDev2YYiJ6dUdTz0JQ9rh0yctcmflSQTlgqPVZnAtCUagsxDDx
	 6FIzqHBf+ffFk5S1Onnglz7g77ATA5Ad9c3yoVSOetxe4gXSy7UbZPvCTxcrYoYLL9Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4E79F1F000D9;
	Wed, 23 Dec 2026 22:07:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798063669;
	bh=QcGUY5vj4VZuUJBObcRrEQpgkyYcxA2OwInnWzZ0ctk=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=GMa3ZZte6izvBXEAqHvFkCP4lElze2MOBf4B+kg+I+RAfL1pRGp9D0oA3J9jy2X6Q
	 H2XX9yZKz1yFmelfMJO/L9FlSGhkX0u2jDzTdJ5qJgCa99x04rwn5Gc1h/PMeVdRR7
	 C3TKT0LadtfCA+mHGCW4c0In881MuQZMgvoEvjWSC17bvOyHb6RZTq/M6rwRg8PDSy
	 n/A3q4NK+fCMO/OhIORUj1sgUeeHzMmT97CsOdMUrFffF2dSQyGG/fy8PLAYvHWbH3
	 MsV/srmGBhJEczvAI8k9uicZOG+49cvtAJWQpsp4mbnhY4mJI9RArOtvsHexK4HN/3
	 9z/Vp/C/V1vtA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D73FF57198;
	Wed, 23 Dec 2026 22:07:48 +0000 (UTC)
From: Weidong Wang via B4 Relay <devnull+weidongw.illinois.edu@kernel.org>
Date: Wed, 23 Dec 2026 16:07:49 -0600
Subject: [PATCH] ipmi: bt-bmc: Return 0 from a zero-length read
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
Message-Id: <20261223-kbug-l2322-v1-1-de40ee971595@illinois.edu>
X-B4-Tracking: v=1; b=H4sIADRGLGsC/yXMTQ5AMBBA4avIrDVhGr9XEQvawSBIqyIRd1csv
 8V7F1gyTBbK4AJDB1teF484DEANzdKTYO0NGGEaI0oxta4XM0pEUVCmZaFynSYKfLAZ6vj8ZlX
 927p2JLW/B7jvB0ZvT6xuAAAA
X-Change-ID: 20261223-kbug-l2322-9e7d39c8d65c
To: Corey Minyard <corey@minyard.net>
Cc: =?utf-8?q?C=C3=A9dric_Le_Goater?= <clg@kaod.org>, 
 Joel Stanley <joel@jms.id.au>, Arnd Bergmann <arnd@arndb.de>, 
 Jeremy Kerr <jk@ozlabs.org>, openipmi-developer@lists.sourceforge.net, 
 linux-kernel@vger.kernel.org, Weidong Wang <weidongw@illinois.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798063668; l=1410;
 i=weidongw@illinois.edu; s=20261108; h=from:subject:message-id;
 bh=y9JhEkZpUOl7XMUeZcd/VRnzBJ43cE8VtDPOxNNSyuk=;
 b=IukNBdRT+yWoXRUqGf/h8x9G86iI+T0vcc9vlcR/w7IPgNWKuyx6y4mbEUNqrI77bkBQTo4lN
 X0Kor7xH8aGDqvFzLzuQ4D3GQASU2h2u6Fl/eL7OlOmkMJEcCs0DI7N
X-Developer-Key: i=weidongw@illinois.edu; a=ed25519;
 pk=DR2S1xPEa5sELrWPfOpvUphJQ2VHC+MDc/wJavE/ifg=
X-Endpoint-Received: by B4 Relay for weidongw@illinois.edu/20261108 with
 auth_id=1449
X-Original-From: Weidong Wang <weidongw@illinois.edu>
Reply-To: weidongw@illinois.edu
Content-Transfer-Encoding: 7bit

From: Weidong Wang <weidongw@illinois.edu>

bt_bmc_read() limits the frame length to the user buffer with
"len = count - 1", where len is a u8. For a read of 0 bytes this wraps
to 255, so 256 bytes are copied to a user buffer of size 0. Return 0
before waiting for a request when count is 0.

Found by a static analysis tool.

Fixes: 54f9c4d0778b ("ipmi: add an Aspeed BT IPMI BMC driver")
Signed-off-by: Weidong Wang <weidongw@illinois.edu>
---
The fix and the changelog were drafted with AI assistance (Claude Code,
with a second review by OpenAI Codex), then reviewed by the submitter.

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1):
  drivers/char/ipmi/bt-bmc.o; no new warnings.
- checkpatch.pl --strict: no errors or warnings.
---
 drivers/char/ipmi/bt-bmc.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/char/ipmi/bt-bmc.c b/drivers/char/ipmi/bt-bmc.c
index a179d4797011..b7f6cfee0fdc 100644
--- a/drivers/char/ipmi/bt-bmc.c
+++ b/drivers/char/ipmi/bt-bmc.c
@@ -184,6 +184,9 @@ static ssize_t bt_bmc_read(struct file *file, char __user *buf,
 
 	WARN_ON(*ppos);
 
+	if (!count)
+		return 0;
+
 	if (wait_event_interruptible(bt_bmc->queue,
 				     bt_inb(bt_bmc, BT_CTRL) & BT_CTRL_H2B_ATN))
 		return -ERESTARTSYS;

---
base-commit: eecd158fbf8ab790be161d623c0f2a963171d62a
change-id: 20261223-kbug-l2322-9e7d39c8d65c

Best regards,
--  
Weidong Wang <weidongw@illinois.edu>


