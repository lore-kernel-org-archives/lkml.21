Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796274135;
	b=y8wl6N9/vodZR5IKZ1VGzNd2Hp5OrNqc5lWebKmGT35jRd6YEqPCx3/a+puJInuZ8lmE
	 PrRvEZGX/yd9ri3YBz53sgRZ3xkJtMoqNqWWqpPQ4A52SsF/r5EOtzIKU83uBfrdSK4v8
	 G8bVdOOpti2/EprxQ4R2RUG9hPPdh+fX/VpCwfwEA2bf/qutHBmaHI+stfcjCw1Auo1at
	 nqIuQzHLXG0tDiQeRb+Lo31v0+wGyzW57dDRJA/UOpoKJdzs1qschHLxidJjuNj7TLwcA
	 UFvNQyD85HyMJwSFvlHVDFUTVHhbmbkPSsFsmG6ynjgw+azf11j8uNGy536mts4m8Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796274135;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+iB3ykVdsd1a5ZbtES7SfH+DmRD7LqHI5+Jlvuxjbik=;
	b=H5CS9WDjFZxpA4bSeuF8CTVdT3ebucHmTYGlcc31sacpKFNSBd0ZSGWs+7SQbgCxtthw
	 V7Ki33fFW2rPQ7hMdPU28Bjci0nA4QVcNZeAbnsH7iIdgw6e83npHMuOj3WQ6ivgpwAk/
	 xKj9mgF/+kTcom0vnL/uddWZUJ5W1QJaDlpixTD7fzkB8CEcEbay/orfNA25h/BZVNgmX
	 /Cb8G1s1IjiKQjwgF0Trt8O1YNf9yO1VQeEz2YrZ04pXq2/a+YCTB+M+eTaxCwdQgHEUt
	 eyCkPvvu6cyXZRSxHMZM1BNfclaSNT9psBs/u4ncypNNw0o/UuY1DiJEjybgrkzWWxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Au5qJlJv;
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46B3D606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 05:02:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46B3D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Au5qJlJv
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-cdebab6fdb3so3660330a12.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 21:02:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796274134; x=1796878934; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+iB3ykVdsd1a5ZbtES7SfH+DmRD7LqHI5+Jlvuxjbik=;
        b=Au5qJlJv34L9d3axA43lFmTlMxXu7c+4pRqG1aO5Njtm3w4llL5KzFS56r/g9bm7Gs
         TuCSXxZHeP/8UGUKMpf05bBohLvMPadSn+z7KFRS1rJwROQyCfFD0at32qSzngFdoiFe
         Wd65POs/VSf6gn7+07JhUmcosThphGQWfjshMZc5/vB1/9tLU4Ota6CX5xWFCLhYwXjC
         D/1AOfV9sR3+Bmwl+sDMKQHaup89w7i3gGJsf98Z7LUKiCqMrVjvOxkWyyGsD9G5A57V
         YCl6kMxxSEyL+4yNdX8QjaN588NCdEJ7al/uL31Rns9c86JiNOvlOLstR0tEqqY6qME4
         Xb5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796274134; x=1796878934;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+iB3ykVdsd1a5ZbtES7SfH+DmRD7LqHI5+Jlvuxjbik=;
        b=SsCCsfny8mDJSWNie3d6cJ8xqAeRKvQ0Bflv4W+KPYnu2kg4b7Mf6C/kv/w3Gjsb/D
         TUUJhLw+2ykGZPvEJdcn4nPoDSVvVYwESGCse5a1pdDaKla1u8l9FncUbpVMQzNh6exT
         avl6lGmHF7uqa/UH2HDSIzptqoUSUXH6FcP3Oi9xj7wOrNN9klMOkrAOAoEgnYsU0qpm
         7seKKnf6dy5oOPypePZ5RnPjJjDp1VWEPcOd6OxB3Gox7L6OiJbt/lpXLhSrajWs/Wbe
         u9IGUFvGcRjzEiwNTwbbYvGtFFXu2VrrXwOt9vTj/DdRm1T2HUtls2o006Bh7R13n4Xb
         lQnQ==
X-Forwarded-Encrypted: i=1; AL+hErF2DyTegq8GPAgqwQpTDNqwBQ9moosLplStjhIbXyphV5nbPdK183ArR/+4Ggwt34XLgnKO0brn7WLVCpY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/hBBTQeeA1b5T4uU4pk1nm2jMvT7snAmtZVrNiO/RE7STDcGjp
	Nq9/CsT3GzyvfII12IIrBPozctjBiyJ03P+M0TFO3cFBhrcQJ7U1M5dJ
X-Gm-Gg: AZFdTZeYPvkpyCBu3ncrbdH3Oz+jV1itn6WDGPcixntRUB30GDJEWeiYhwDnN6SV+Sa
	USSwxBJCWukjMgRn1jUQMa3yd8+p0riu3xmrU2fRRpQBmhb2CksanRtF+9WlBtwOvODKMHFpRgA
	JIFBxDjVBRutHyeIxT5OwPSMIbdJoLduYbnUW181YnfM0xhYl4ACpCTouUAQTu4Cwm+0SRjct/y
	8lV5lZ8YKnZPXBiA3YWfwxLtxmQBBf/ZajpVaMaMFqnCvq9QSxZjGbYd6bnia/E6IFY4mzgcj1G
	gDwd+ovkt9DtIPnTE57V0XpeZjQMQJpPJA3NZVHqRrfkzb86dc5D++7L03d65OEjhMhtJOHiILX
	KLZr/tjexBKKzPowxfVu9E+nIcOtcHo5x84yjIOTkg17n+SsX4zNsUCBMnldh1ATr0jRn65CHzw
	xLbFQetSnE/iXnb8bqHiq/flDFVR0WbRUhl2OBeEsMnPoTavWifzMjZ2+cPuNDaP91GrIfhByeP
	yru+PVnu9x/GXuqfztkHbMj94FDaD0PhM3N+K9N2is39LSd/YbEwn/QlOjD7pev4x/VOpjJfZLB
	srH3EKtKc9/FvGcDRgnSXEfe4NK9qMPtNx5VLVD5uGVLnk8zcRnsxUKk5JSqrGnbXhHSWg==
X-Received: by 2002:a17:90b:1646:b0:3b5:35eb:5ea2 with SMTP id 98e67ed59e1d1-3b535eb6010mr20105754a91.0.1796274134373;
        Wed, 02 Dec 2026 21:02:14 -0800 (PST)
Received: from eric-N-A (61-220-246-151.hinet-ip.hinet.net. [61.220.246.151])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c78561fesm2356200a91.8.2026.12.02.21.02.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 21:02:13 -0800 (PST)
From: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
To: Corey Minyard <corey@minyard.net>
Cc: openipmi-developer@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] ipmi: ssif_bmc: keep received bytes inside the part buffer
Date: Thu,  3 Dec 2026 13:01:34 +0800
Message-ID: <20261203050134.3568574-1-ericyunlinchiang@gmail.com>
X-Mailer: git-send-email 2.53.0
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

The handle_write_received() stores every byte after the length byte
into part_buf.payload[] for as long as msg_idx is at most
MAX_TRANSACTION (36). msg_idx is 1 on the length byte, so up to 35
bytes go into the 32-byte payload: the 33rd lands in the pec field,
the 34th in part_buf.index itself, and the next one at payload[index],
where index is now the value the SMBus master just sent. A master that
writes a few bytes more than the protocol allows can therefore place a
byte up to 255 bytes past the payload, in the response and request
buffers that follow part_buf in struct ssif_bmc_ctx.

A valid 32-byte part with a PEC relies on the same layout: the PEC is
stored in payload[32], which is the pec field, and
validate_request_part() reads it back from there.

Give the PEC its own slot in payload[]. Stop storing once the buffer
is full but keep counting, so a part longer than its length byte still
fails validation. Reject a length larger than
MAX_PAYLOAD_PER_TRANSACTION before the payload is used, since the
count alone no longer catches it.

Fixes: dd2bc5cc9e25 ("ipmi: ssif_bmc: Add SSIF BMC driver")
Cc: stable@vger.kernel.org
Signed-off-by: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
---
Notes (not for the changelog):

- Testing: KUnit on UML with KASAN (CONFIG_SSIF_IPMI_BMC_KUNIT_TEST),
  with three new cases that are kept out of this patch and are
  available to the maintainers on request:
  - a 32-byte part followed by four more bytes: before, the bytes after
    part_buf change and part_buf.index ends at 49; after, unchanged;
  - a length byte of 34 followed by 34 bytes: before, rejected only
    because the index had been overwritten; with the storage change
    alone it is accepted and copied out of a 33-byte buffer; with the
    length check, rejected;
  - a full 32-byte part with a valid PEC: accepted before and after.
  The nine existing cases pass. KASAN reports nothing before or after,
  since every write stays inside struct ssif_bmc_ctx.
  Built for ARM (aspeed_g5_defconfig plus SSIF_IPMI_BMC) with W=1, no
  new warnings. Not run on hardware.
- Tool use: found, and this change and its test drafted, with the help
  of an AI coding assistant (Claude).

 drivers/char/ipmi/ssif_bmc.c | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/drivers/char/ipmi/ssif_bmc.c b/drivers/char/ipmi/ssif_bmc.c
index 545c9cb78..b21a09b5e 100644
--- a/drivers/char/ipmi/ssif_bmc.c
+++ b/drivers/char/ipmi/ssif_bmc.c
@@ -53,7 +53,8 @@ struct ssif_part_buffer {
 	u8 address;
 	u8 smbus_cmd;
 	u8 length;
-	u8 payload[MAX_PAYLOAD_PER_TRANSACTION];
+	/* room for the PEC byte that follows a full part */
+	u8 payload[MAX_PAYLOAD_PER_TRANSACTION + 1];
 	u8 pec;
 	u8 index;
 };
@@ -500,7 +501,12 @@ static void handle_write_received(struct ssif_bmc_ctx *ssif_bmc, u8 *val)
 		ssif_bmc->part_buf.length = *val;
 		ssif_bmc->part_buf.index = 0;
 	} else {
-		ssif_bmc->part_buf.payload[ssif_bmc->part_buf.index++] = *val;
+		struct ssif_part_buffer *part = &ssif_bmc->part_buf;
+
+		/* Keep counting past the buffer so validation sees the length mismatch. */
+		if (part->index < sizeof(part->payload))
+			part->payload[part->index] = *val;
+		part->index++;
 	}
 
 	ssif_bmc->msg_idx++;
@@ -513,6 +519,11 @@ static bool validate_request_part(struct ssif_bmc_ctx *ssif_bmc)
 	u8 cpec;
 	u8 addr;
 
+	if (part->length > MAX_PAYLOAD_PER_TRANSACTION) {
+		ret = false;
+		goto exit;
+	}
+
 	if (part->index == part->length) {
 		/* PEC is not included */
 		ssif_bmc->pec_support = false;
-- 
2.53.0

