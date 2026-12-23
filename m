Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798063659;
	b=HHKU2LBgAQYKeulhvMOs9ezkGS2IsrUmafELwuBMmOMEOP0jfcwZ+7sDwXzuIprvsEXT
	 76Jx6XRYk/ix2rxXfe+/4c1vw8ppNCnB2RMKTj6QegvgnkaQwwjqdCT91U2ZQk6oc3eyn
	 /34LYuLQigHafFdEn41BZQdvkrcfou5rSZlm0zVn98OsXRjLk9fMkN7UVsg0NLHgkPogu
	 VhcW9znFVc1AK0qAm0onP6ls3EgiTiGgbxUsC5qggXOx/O/rmAprtgWhhbydWF3JrT79d
	 yVO4q7dh0CH661WRFsfv/VBTj+/c1RRFgX6wNd3p+8vrhKdFE8oabNEni5dLTdQ0Lrg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798063659;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=b36LtQVu0qtEqO5p7wuaYdlwh65mRPtVP9c186oaVtA=;
	b=Ch1o//TzSD7N3JkGU/9LGMhW7Ekm27OHGt7nSnIZA1BLxjaytOro7IsgqzuPyRKc7p0I
	 zX/6uO2fShTcgHu5I+/aNK9MH83NNNCUCarhOLv1ZCiYzu5pYdsGHTuuM4yv39+IiMKbF
	 sW0nsjCDxgcxkm5z2VXWVXQUx3eD3+of7i3ELT+K6B7WwmIcmbZgGyDO5hNnuucXcBlTJ
	 r2zcOGtubC5n7w7Hd+RJXN/vUh5wpLgvU4mV97rRMs0haYlzn9sBr0rIlpHdVVFCp+FHx
	 YoV3nsnDd7/nKU0er2OpF6XKdiZ90mq0TeqkZmZZXe4Rvr9UY37xIX56j3fDZWl9UHA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DysDAjow;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 550E7606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 22:07:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DysDAjow
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798063658;
	b=TDcyyykDKLxn+1oPKJJxYVXM1IeEhqQkgkdVpjAKPBJbuQ9tDDENqgKakT3eJiRxS3HT
	 z+JYI9bfKdXzrvIiaCRd4+ZLS3ntUlZGs33jr/ndhKWLLTrQ0sqABw2ejtQzJflyOd0HW
	 /aLsaGzquQ078cloNIAME6ZyRPCgFxj+HQqgNikx3//M1CBSI6G9/EHPvE64Jl3thSkBL
	 w0OfSBEsCcfMjrFtsDhbbejssBErZoFjzTB/pK8550901Ol+WPpY0OY0PgMkgLkIoPDIu
	 BZ4zTebrZaCXF98+qM7t4tYIFUfGDyT1Kuy5KdkwDKAODC4FKK4P8yWmxCnZX2C5jdQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798063658;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=b36LtQVu0qtEqO5p7wuaYdlwh65mRPtVP9c186oaVtA=;
	b=EhVLVL3YGJjnSgCZATyrVnaraBPav0TVaTD8iLOFGLyyZCHaVYptVA9Ivs6FSsxFqECm
	 4BnDlFt3u9ataqWHZwdLAA3jgELiOXr0xEuxdjUmB/9bHmZTWPj4whHMQnWN73eVFvv5t
	 Hz6UscnKEU1vtMI5uGwvddGL1CJYSUJ1+vi7g+Q2bm36+PNJT1hm6st7itifUKsaPCmg7
	 p9uN+19KT7SepdCrCVMz+xqtDSc1NJXgkqqEvsrtAW3UAuOS1XljRxBB8TVvjJrwjaxmw
	 R8I04LtJ8JXx+yfwtcbkC2+BkEtPjgw0W1ia6mgCDVGicHQLGxhAr8OaePT6iMeM8zw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 707AB1F000D9;
	Wed, 23 Dec 2026 22:07:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798063658;
	bh=b36LtQVu0qtEqO5p7wuaYdlwh65mRPtVP9c186oaVtA=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=DysDAjow3JrdZbLc7RwqoT5riym05io7OW/hDJ2pa0VfgysFrQzZRHdaU9nHeFgau
	 XzMWdtsAPfa8VkCbcoJT51VPYmTxwKr7o5Rczf8kCfRH+f5Hr6scffGM13PUihP1DI
	 31TuOHUc4Esrtexry4gipL6vAzJImtie8RzdyHyaj2jGjx2uv7g79fKF+T4F/W018H
	 DtNvcCwuOc3b0HAjJjCKiKDKuMfju5IRfeMxIM4/sr4eBrlv8Nvqin0Vbl4megeqar
	 fbv14KEpecy5FpDpDlXxr6HKpDmplMNWZDTR1q94gcRSkyWhhVwF4GJXgYq3WVbYd9
	 y8TlmnWwzE9/A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0675557198;
	Wed, 23 Dec 2026 22:07:38 +0000 (UTC)
From: Weidong Wang via B4 Relay <devnull+weidongw.illinois.edu@kernel.org>
Date: Wed, 23 Dec 2026 16:07:38 -0600
Subject: [PATCH] ipmi:msghandler: Zero the recv msg on allocation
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
Message-Id: <20261223-kbug-l2828-v1-1-abcddeeea2ba@illinois.edu>
X-B4-Tracking: v=1; b=H4sIAClGLGsC/yXMTQ5AMBBA4avIrDXR8RNxFbFQHQyCtIik6d0Vy
 2/xngNLhslCFTkwdLHlbQ2QcQTd2K4DCdbBgAkWEjEVszoHsWCJpdAqK1qdUi4lQgh2Qz3f36x
 ufttTTdQd7wG8fwA18ECHbgAAAA==
X-Change-ID: 20261223-kbug-l2828-db46ad3e5112
To: Corey Minyard <corey@minyard.net>
Cc: openipmi-developer@lists.sourceforge.net, linux-kernel@vger.kernel.org, 
 Weidong Wang <weidongw@illinois.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798063657; l=1488;
 i=weidongw@illinois.edu; s=20261108; h=from:subject:message-id;
 bh=epHRkVhrWghnVHslk7H27lUI8U2ibvjTBFMGnKoWJuk=;
 b=1yLx1rnL6fjo471C3f2aWY552Yy28wccsKiIOB5W4lYmZXMbWgkx5u4h9jQ3MZ6fAG7cyfmon
 a+HYgJuFTshCD6thldUFPdI88ip4/DAMIJrC+cY9jsIh07AT2uXpMIz
X-Developer-Key: i=weidongw@illinois.edu; a=ed25519;
 pk=DR2S1xPEa5sELrWPfOpvUphJQ2VHC+MDc/wJavE/ifg=
X-Endpoint-Received: by B4 Relay for weidongw@illinois.edu/20261108 with
 auth_id=1449
X-Original-From: Weidong Wang <weidongw@illinois.edu>
Reply-To: weidongw@illinois.edu
Content-Transfer-Encoding: 7bit

From: Weidong Wang <weidongw@illinois.edu>

ipmi_alloc_recv_msg() does not zero the message, and several receive
paths fill the address member by member, leaving its padding
uninitialized. handle_recv() copies the whole address to user space, so
stale heap data reaches readers of /dev/ipmiN. Allocate it zeroed.

Found by a static analysis tool.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Weidong Wang <weidongw@illinois.edu>
---
The fix and the changelog were drafted with AI assistance (Claude Code,
with a second review by OpenAI Codex), then reviewed by the submitter.

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1):
  drivers/char/ipmi/ipmi_msghandler.o; no new warnings.
- checkpatch.pl --strict: no errors or warnings.
---
 drivers/char/ipmi/ipmi_msghandler.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/char/ipmi/ipmi_msghandler.c b/drivers/char/ipmi/ipmi_msghandler.c
index f80d16dce449..c60bb4cdbc7a 100644
--- a/drivers/char/ipmi/ipmi_msghandler.c
+++ b/drivers/char/ipmi/ipmi_msghandler.c
@@ -5319,7 +5319,7 @@ static struct ipmi_recv_msg *ipmi_alloc_recv_msg(struct ipmi_user *user)
 		}
 	}
 
-	rv = kmalloc_obj(struct ipmi_recv_msg, GFP_ATOMIC);
+	rv = kzalloc_obj(struct ipmi_recv_msg, GFP_ATOMIC);
 	if (!rv) {
 		if (user)
 			atomic_dec(&user->nr_msgs);

---
base-commit: eecd158fbf8ab790be161d623c0f2a963171d62a
change-id: 20261223-kbug-l2828-db46ad3e5112

Best regards,
--  
Weidong Wang <weidongw@illinois.edu>


