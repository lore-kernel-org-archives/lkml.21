Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796532181;
	b=CV8nt18ujolF+xijpm1YCwb8rb4n6u3gmSZCiZ25T4A3U/4r0x4V0IrBdcH+O4fA/Fq8
	 AYjYfxsXyzwGP05E+4mrD5BAEQDtGufExxn8/z/9lnn61bD+PmQbixwV17hTm+HAmojT0
	 8/aJeT30C4k2CNltv3/1Jj/8ocC22OH7G+7QmqJIIMLiCWwIcrnxRnTfzsfORyMQwQIxI
	 Lym0KyQmQVUeduqtamx71xf3TOaWef8m6MXPOk3jU46srFIUx727KsSeAybOt5aVVGaMm
	 fdrNSfUncL5ZQj3RRGUQqaJSIhqfy8BMpKS7G+ZlCA7K/OVmhTZaedxUcJcYt0MgE+Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796532181;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nCZQm5vu6AeTNYg/3dVt4kVsYSH5ZT2LCsbpu2V+J7s=;
	b=cDIYPRF8P1BHMqiLAY7s5hao6GrAr8/Tvem2VyWqS/A3vNQudrDBZW7ESYwFJw1nCRHs
	 ux3EDolU5/aXz/B1Evs3Q0e3TmBgnM+ckL8rf3K/YK+9hb0UQf24Qy0JnIQ5Az/zxzpr2
	 5Bh/MY2a5srRUMHC8P5dxFz2zYBDlXm+ofqJZLWj4Mutc+/fztC/did/SFyJnpQf2alZL
	 CSlgnBU4r65iaflGsb1f4mETOtYXNIPAfQWaLPzSdpJMAQCD2wAJbY1Y3Bv56kUzVQWv9
	 Hhs7Z6qFA3NvH601b+Mqk/qwcQcHKSDLKpjQV3MuhY2IlAlooaSYAA2t0lKafyHen0Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PxOlrVmy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DE1E606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 04:43:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PxOlrVmy
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796532181;
	b=3XYQfdkLtg95RJmYSP4ywaFVr6M4zqa5Svvdx7c9pRb2M89p99/ghiik+ZzU7wMqqpYB
	 E4saw2VNJ6f3Hhw8FTHn8gtyCugGuyOIZ1Hb+WreOzkmCvzwEjvIwqky1IIyutByrl3QX
	 Pj/RYGEFcMbzBVRhQ+Ef0m1Xj3VFV0OEPUfoQ8DNY09YVrN5hz/3HYCEdAdBWEkkH7uAc
	 iNtpE/Pu9vMX36EUAy3xrQdZh4/tRRqET4Iqp5tAnUubDANVfx7KfaQf1lwgPRymXFqjK
	 k871nwDKVg2Uu+WiVH9hBDKuI0gJlUP1yRJSjIwlI2tuWac2qm8opM/VVkkUbm0XKeA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796532181;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nCZQm5vu6AeTNYg/3dVt4kVsYSH5ZT2LCsbpu2V+J7s=;
	b=L1Y1SsDihA6gFfaCjlfSpQmyzGxMbaa9rbHEFGAs8dYtvvMMt9CZkjVa0hjk+5fCo+jL
	 e0lrrcDOnGcE6rBR5AJgHwuyvK/mWjOpJWHJ/PKBE9LSswuG8U5Ii7ePqE8n54XMZZrXh
	 8W4cmKRhEP0MOK4HPbSPjKjRhF9XfWyy8q01pM9y+OzflvYYp3/GH1VYMKEy/9xIHEleS
	 qk/+iM3cWeNAHTqbOVrdTHRKnE/BLNXFm6L4diYZnuyb+YSVehS/G+dUasBIQICqLzjje
	 GbuxD/mpchU53ifCudzol92u0UTr2OWAnXEiN+fGdK48ANg4RUB6ZdUfRynEvhp5VLw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 854CD1F0093B;
	Sun,  6 Dec 2026 04:43:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796532181;
	bh=nCZQm5vu6AeTNYg/3dVt4kVsYSH5ZT2LCsbpu2V+J7s=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=PxOlrVmyVLGsb08PEa9HPWQjdnXXOb0ygIBPJJ+Y81KXLLx6E/0T9Qmxr0AwiUqF9
	 zJETvr2mOTGAcbpJbDHDZRLRvE/kSj662/z38Riv1v1RsZYNXI/CIVAIuhVvmifLVu
	 jtmvjuHQhSq73Sf84ugffacSO3LMD6nBvwsFpYlWogwljT2Mf4FHphyXx24VE6lt0+
	 20BVypDrrMBGmNy2mXvgddGHhKOWTBRrBarKoPMP34q9wE2wMRSArhRfjnTx/eM2zd
	 58+GllwIVw/FZYfupcZ9/114wSWn91qXfA6QfCNpNo4VeT2v5BZpaXASz9UK9LBWJ1
	 Ik2L9VOJOfUTg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D6258505D5;
	Sun,  6 Dec 2026 04:42:59 +0000 (UTC)
From: Weidong Wang via B4 Relay <devnull+weidongw.illinois.edu@kernel.org>
Date: Sat, 05 Dec 2026 22:43:00 -0600
Subject: [PATCH] ipmi: ipmb: Limit received direct messages to the rsp
 buffer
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
Message-Id: <20261205-kbug-l2241-v1-1-34998f379a33@illinois.edu>
X-B4-Tracking: v=1; b=H4sIANPnFGsC/yXMTQ5AMBBA4avIrDXRib+4ili0jBoEaRGJ9O6K5
 bd47wZHlslBFd1g6WTH6xIg4wjaQS2GBHfBgAnmEpNMTPowYkZMpUhJl0r3lKsigxBslnq+vln
 d/HaHHqnd3wN4/wC9MSitbgAAAA==
X-Change-ID: 20261205-kbug-l2241-4eb8abfe6a75
To: Corey Minyard <corey@minyard.net>
Cc: Andrew Manley <andrew.manley@sealingtech.com>, 
 openipmi-developer@lists.sourceforge.net, linux-kernel@vger.kernel.org, 
 Weidong Wang <weidongw@illinois.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796532179; l=2719;
 i=weidongw@illinois.edu; s=20261108; h=from:subject:message-id;
 bh=taWcXSAsrsfJPPamSdiXxoMGRpxXB6r1XE0y+orhcP0=;
 b=mBZzc9mOTQy0Oa3yOToN4tno50M/XnmVmizNuKS4ZQHM28tMRiig1ZfppjmN1ONpMfuSrMgOU
 phkDMsBlzxUAR7DUdy8vhpJcUVGnxv15EpGWudKgJ9ukFWnxJ9Sa5nv
X-Developer-Key: i=weidongw@illinois.edu; a=ed25519;
 pk=DR2S1xPEa5sELrWPfOpvUphJQ2VHC+MDc/wJavE/ifg=
X-Endpoint-Received: by B4 Relay for weidongw@illinois.edu/20261108 with
 auth_id=1449
X-Original-From: Weidong Wang <weidongw@illinois.edu>
Reply-To: weidongw@illinois.edu
Content-Transfer-Encoding: 7bit

From: Weidong Wang <weidongw@illinois.edu>

ipmi_ipmb_check_msg_done() copies a received IPMB_DIRECT message, a
command or a response to a direct request, into imsg->rsp + 1 with
length rcvlen - 4, and rcvlen can be up to IPMI_MAX_MSG_LENGTH + 5. A
checksum-valid frame of 276 or more bytes writes past the end of the
272-byte rsp[], into the done callback pointer that follows it, and
sets rsp_size beyond the array. Ignore such frames.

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
 drivers/char/ipmi/ipmi_ipmb.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/drivers/char/ipmi/ipmi_ipmb.c b/drivers/char/ipmi/ipmi_ipmb.c
index 1f1e5718f082..421b9f9f2981 100644
--- a/drivers/char/ipmi/ipmi_ipmb.c
+++ b/drivers/char/ipmi/ipmi_ipmb.c
@@ -97,6 +97,12 @@ static bool valid_ipmb(struct ipmi_ipmb_dev *iidev)
 	return true;
 }
 
+/* A direct message stores rcvlen - 3 bytes in rsp. */
+static bool direct_msg_fits(struct ipmi_ipmb_dev *iidev)
+{
+	return iidev->rcvlen - 3 <= IPMI_MAX_MSG_LENGTH;
+}
+
 static void ipmi_ipmb_check_msg_done(struct ipmi_ipmb_dev *iidev)
 {
 	struct ipmi_smi_msg *imsg = NULL;
@@ -115,6 +121,8 @@ static void ipmi_ipmb_check_msg_done(struct ipmi_ipmb_dev *iidev)
 		/* Ignore commands until we are up. */
 		if (!iidev->ready)
 			goto done;
+		if (!direct_msg_fits(iidev))
+			goto done;
 
 		/* It's a command, allocate a message for it. */
 		imsg = ipmi_alloc_smi_msg();
@@ -132,9 +140,13 @@ static void ipmi_ipmb_check_msg_done(struct ipmi_ipmb_dev *iidev)
 			 * Responses should carry the sequence we sent
 			 * them with.  If it's a transmitted response,
 			 * ignore it.  And if the message hasn't been
-			 * transmitted, ignore it.
+			 * transmitted, ignore it.  Ignore a direct
+			 * response that does not fit in rsp.
 			 */
-			if (!xmit_rsp && seq == iidev->curr_seq) {
+			if (!xmit_rsp && seq == iidev->curr_seq &&
+			    (iidev->working_msg->type !=
+			     IPMI_SMI_MSG_TYPE_IPMB_DIRECT ||
+			     direct_msg_fits(iidev))) {
 				iidev->curr_seq = (iidev->curr_seq + 1) & 0x3f;
 
 				imsg = iidev->working_msg;

---
base-commit: 551bbbed906516e04956e4de0896fb8c1317ea86
change-id: 20261205-kbug-l2241-4eb8abfe6a75

Best regards,
--  
Weidong Wang <weidongw@illinois.edu>


