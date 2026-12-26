Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798245599;
	b=bLYkJ/3sCSw6KGAwthl896oatdNsNJ3hN/D3EMAoFtjs6M4vMWBXGqdwjHN14sFEYEe8
	 /T/AcYL021aoBq0C1+cdQxKPosZYojDLGaHfXJE/BiMdz2WoCgY+ojCi071sYF2WdDGXX
	 q9IGvu+TJPoBsC0V4QLE3f699wpojrcn8Fssr1V8CO/TOGGhEU0idjGkkp5dznm5DHdFT
	 I6+lZVilLfoTfE/J1gniUrcwv4DV3UsZ5dOLyTEmJYcUtsGdePz6Z9PVj9mQKzW/KC/YX
	 hPIgmwJyq7RZT9GPd6dlXXWy8WB/ItKiv+9fgr84fb5j3r41cNmzg8ii0yI1A15C3dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798245599;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=AYiQK6uZ0krWB0HeVnmxvro9rMwD8+U9oikwZP2yaAg=;
	b=V4UzKMC7nHQ+N+bWAHmg1/Nk6UyggAuNGrHB6Gi+W01GsBl6sKfbU641K66xFdBrHDXe
	 xO+tRUjTvJhqftWjlK3R9o8jxVNTDwz9V1lRbibAGc0lPR3jYBfXLfat3c352CWKNl0YE
	 MkyhFUIwTyzKvVEP/fpWqqlH1gM2jyy6WxTAiUppBA4JBWMVC1+6Xdu9kvVFGf0iI+2ce
	 ZGCHVWGMP854/tay5uim/5csCr3UJn9bYyN1tagkOjcfVLnG8ZieNoOTng5ZlD1KVR6cD
	 75gr4pfVjOBafMhmwZuH0rDENgEnt5lYiKJNp/mM+yesccJmlKAZnVzOBrWvZ/HWNGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XjgWnQHZ;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BB56606A337
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 00:39:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BB56606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XjgWnQHZ
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so5353862c88.1
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 16:39:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798245598; x=1798850398; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=AYiQK6uZ0krWB0HeVnmxvro9rMwD8+U9oikwZP2yaAg=;
        b=XjgWnQHZEUzwNLvb8w/00pdatRjlaoJMkJnZHpYFSyIZ5oHujJEd4ZfjBYIm1/+jLb
         bIFxwmT61S8ibC0QENk3OoyvSReV/LUP+Pa5905wKzmNbyy49yQNr4SpEAXM8gbXujuJ
         f13NjbcLAdm0q9KJ3o49LrWn8jiLcjgonjKrk5isSUQvzQQpcpSfagKQy0NxbQ4kLX2E
         huHYdD4kRnoX3wTcTO730WazpKD3/BSu6i7xZ69Z6mWb8j7fzzc1V9Q2e2FnkI0XWqZb
         du7rQPr+khJUDreCj6YL7H/N6nUNp/7VCqySt5dXgNcHvu2Y6+1R4OqxYW0iS5xTg73Q
         jNPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798245598; x=1798850398;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AYiQK6uZ0krWB0HeVnmxvro9rMwD8+U9oikwZP2yaAg=;
        b=NuNnxUSzy4zXljNchN5fqNfZkGI/tUIb78PUNxo0l/WD4Ug9nOU/OwhZP64GwkRAgY
         Mp6srK7OQz8UZd0E1xjKTH8pvX5lV+UHw5RGrSHz/TKYFtZ1hzUwo8+WcRiG8ubvvKLG
         uVq4D4/f8oSWoGoVyQafcuAgM5GLUSt8lQywU71qr19zUqbkjVLlhTy1Jfef+E5Q4uUf
         tv/o9m/a3z+H8Aehn9xZLtxYoQ24rXNPH1RdPNKyNOqxjn2cHygjpBaz0eqROoGOWBak
         A5zFgH8hqwLf+/CKaKma9B+Wu1OLDdeTAmLFYqwSJClGtFoUQsNV4UzAJy+kw9EwL68T
         opaA==
X-Forwarded-Encrypted: i=1; AL+hErHEZRWaw3bRG0LZ+KuXIEQ37ir/zTDCR/758C0vCcNRVweuzrGTNM2h8Y+0diF5uL76wOPrvR88g0UnwlY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHAycrvUKb9RmEvTmA5f3lLvIac2MbIvwlDjZWLFNKrFX2P426U
	C/vLjoiP2lZ4otWZPD/L6f24ygJRImqV9fCaNTA3+soCkJXnWlrrnOgc
X-Gm-Gg: AZFdTZclw9UvmIoJ2pFHfg/OueabzX6ZDoHVdaiPvoeuK3oifuJv7Bw9jptafRu6LNp
	ICukcUDgbvxc5cXsubMwuEDQYl1t2Vrkz+aOyKxGAOEk03j7dwJSZzZ8Ol3VIT4ru2ExLedq7nG
	XLXzCwNsBJ2A0PiLFk7rUm0pYMDAaZ00e6ovZ2ajGfzGARQvHpcUfpyBG6weGyrvzObwd0l+6FC
	APD+78i6oKGhmjevlh2YoPr6JEI9jc1Nrk+CY19d+7i6Pb7txHxy6fx98xi/o8LI+6MoT7nwcWn
	J4ITNm7xJZlJ69tPDs7Z0DsN7PXjsNZmeeND51peCdWoEbVSYCg5TV6qhOoGTmnh3j9y1wRC5Lz
	GHfYTCT3VDfXqorePYl7j9ea4xEZc5FDBURJFdZfC8dJb2KXeeKYtVnjblCIG5XmfHFZjhj4Ciq
	XTx3xdiL6dJx+v08MvP9KYWpoOBbh6fHDjazXv1k4FE4+K6oU1YofY7rR9ZzQj2mH8GBH6dB1sp
	Um9mTlUSGxU/TGDCPQ6Vq3q0RydPUofsm5fRI04vRpNAIhGbR9y2tWHW3UaS0a4enKbGv9IHBml
	KpVi6y8FomxtO7FpRVyANSTPU6kc8cGJKLu5oREHhgzx4RlsSxyYPRtkixpRtsfDZ02DwlGoWB3
	RcunYRxhtsUBIb3Oa5w==
X-Received: by 2002:a05:701a:cbdd:20b0:1b7:7637:2511 with SMTP id a92af1059eb24-1c9b731b75cmr12012474c88.13.1798245598184;
        Fri, 25 Dec 2026 16:39:58 -0800 (PST)
Received: from nb-x1-03 ([181.120.128.18])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c16074af22sm61708765c88.14.2026.12.25.16.39.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 16:39:57 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Martin K. Petersen <mkp@kernel.org>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH v4 3/4] scsi: target: core: Allow VERIFY and START STOP UNIT from non-holders
Date: Fri, 25 Dec 2026 21:38:20 -0300
Message-ID: <87b215a3-a769-4fc6-8c6e-d4eb85413c55@gmail.com>
In-Reply-To: <7a36a63f-cdf0-4453-9243-0214b6a0b8fd@gmail.com>
References: <fef5fe27-c0d0-4588-afc4-fea4e30a6811@gmail.com> <7a36a63f-cdf0-4453-9243-0214b6a0b8fd@gmail.com>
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

core_scsi3_pr_seq_non_holder() leaves VERIFY and START STOP UNIT to its
data direction fallback, which lets Write Exclusive non-holders issue
only DMA_FROM_DEVICE commands. Both are normally sent without data, so a
registered non-holder gets RESERVATION CONFLICT for them under Write
Exclusive, and now that the fallback treats unregistered non-holders the
same way, so does an unregistered one.

The table of SBC commands allowed in the presence of reservations
(T10/98-164r1, Table 3) allows VERIFY under Write Exclusive like READ,
and START STOP UNIT with START=1 and POWER CONDITION 0h under every
reservation type. Linux sd, for instance, sends the latter when it spins
up a disk. Commit 1ecc75869226 ("target: Allow Write Exclusive
non-reservation holders to READ") let registrants read under Write
Exclusive, but by data direction, which does not cover these.

List the commands explicitly, for the backends that use the SBC
emulation: it completes VERIFY without reading the medium and accepts
START STOP UNIT only with START=1, IMMED=1 and no load or eject. A
passthrough backend (TCMU) may use the opcodes for something else, such
as LOAD UNLOAD on a tape drive, so its commands keep going through the
fallback. Other no-data commands stay refused: the same table lets
non-holders issue SYNCHRONIZE CACHE and SEEK only under the Registrants
Only types.

Reproduced on an iSCSI fileio LUN, initiator A holding a Write Exclusive
reservation: VERIFY(10) and START STOP UNIT (START=1, IMMED=1) from
initiator B return RESERVATION CONFLICT whether B is registered or not.
With this patch they return GOOD in both cases, and START STOP UNIT with
START=0 still conflicts.

Fixes: c66ac9db8d4a ("[SCSI] target: Add LIO target core v4.0.0-rc6")
Cc: stable@vger.kernel.org
Signed-off-by: Ciro Iriarte <ciro.iriarte+software@gmail.com>
---
 drivers/target/target_core_pr.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/drivers/target/target_core_pr.c b/drivers/target/target_core_pr.c
index 0d8452a2f8..27885d0a2b 100644
--- a/drivers/target/target_core_pr.c
+++ b/drivers/target/target_core_pr.c
@@ -470,6 +470,25 @@ static int core_scsi3_pr_seq_non_holder(struct se_cmd *cmd, u32 pr_reg_type,
 	case TEST_UNIT_READY:
 		ret = (legacy) ? 1 : 0; /* Conflict for legacy */
 		break;
+	case START_STOP:
+	case VERIFY:
+	case VERIFY_16:
+		/*
+		 * Decide these only for the SBC emulation, which completes
+		 * VERIFY without touching the medium and START STOP UNIT only
+		 * with START=1 and POWER CONDITION 0h.  A passthrough backend
+		 * may give the opcodes another meaning (LOAD UNLOAD on a tape
+		 * drive), so leave them to the checks below there.
+		 */
+		if (cmd->se_dev->transport_flags & TRANSPORT_FLAG_PASSTHROUGH) {
+			other_cdb = 1;
+			break;
+		}
+		if (cdb[0] == START_STOP)
+			ret = ((cdb[4] & 0xf1) == 0x01) ? 0 : 1;
+		else
+			ret = (we) ? 0 : 1; /* Allowed Write Exclusive */
+		break;
 	case MAINTENANCE_IN:
 		switch (cdb[1] & 0x1f) {
 		case MI_MANAGEMENT_PROTOCOL_IN:
-- 
2.55.0

