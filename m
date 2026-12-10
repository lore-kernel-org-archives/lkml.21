Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796902157;
	b=cmujAE7yXZUfH9fsvkRhKGG1P9PAMmbUpLUHLG/+3sH7FcyGhEXe+taSsoqqrsPXHCT/
	 k65vX9aJ2dpyHKFFZTlFc2vJWDtW4nquvhwFpRe6CBIKezK1im31MXOxNGhkxP5FLngfd
	 am6XKslauv1EhZr9iaHSYeU/UtCYXFZzsg3nxt2RSnfmroyb2bsvQcb7hKK8gPP37jDVH
	 QXlHcRCpU775kDgL/wK2nE9WQKY5BkbBtj9JbYCCGvvBhX20st/TRJRrOwgeYW7psdH18
	 Sick3Ml+/69SR41OC/xoRLzC3jYRuEadBJUYha3kJeXd3Z875iPj69D/b95oa7xBmNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796902157;
	h=DMARC-Filter:DKIM-Signature:Content-Transfer-Encoding:Subject:Date:
	 Message-Id:Mime-Version:To:Cc:From:X-Lms-Return-Path:X-Mailer:
	 X-Original-From:Content-Type;
	bh=TucbHqr/CWefoM7huDlGG8uuBwFzdRfj++M895Hfnig=;
	b=kncWDsdNKjJgSnAIsDaatjOw1jLRCVIRnTU1m6HZsFC+ivy8NJiZ+Vk+d0NsT2N9JDzN
	 3HWgPHbwZXpTa1auI2wVlspvpblqNXf30ProP37HGk0Yd9YgPLwKHVnpedm+gMh2ddwJH
	 RRWb/LWaveVB6UUNgAYNSzYkNn2cg/FXcvSwCY6QJAnlWH2eIdJyyY+27D7S/8Cw327BE
	 AFWbcBFwByoTOEbRKAOmTBlmjbts9CCTwqQjYlJcwf2C9mQn7lM3VbW2gBK9aEf5Acs7C
	 uYeE02GNV5ZW8ejiDbVp2uwZSHq7r9XwGEPYAmhsKcRUVuwxLWmG8WwFoYkbG7TjkSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=jaQGbESD;
	arc=none smtp.remote-ip=209.127.230.114
Received: from va-1-114.ptr.blmpb.com (va-1-114.ptr.blmpb.com [209.127.230.114])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ACDC606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:29:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7ACDC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=jaQGbESD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796902150; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=TucbHqr/CWefoM7huDlGG8uuBwFzdRfj++M895Hfnig=;
 b=jaQGbESDxIk12MYhfUwY/ozxKbm/f2/MW4kfLNE3IFEpmkpYfpl/H2gTL3JbTtnrWcfJ2n
 0/BS9xUniwPQsAq024zXsbzMXFfLQJ5wVGKDM0o+kSY0igSd7DwkroW+g7lUkQHM3K9TL+
 IaMtg1pmmF5pYmABeZA3wCIIClbYPl++EIs81WBS3bekUQKXHilCIt1d1u/kg7dm0JlEIA
 FWORAwSO2jP75WMJ6/H91sbx4SyYTDgAV2EgOxe7RYNHjisvZZFnWcA01EllgcpAEs7NJ4
 RLCwzkCqFvIlfqqD9wmomqwQj5DR9XuYGy3Q2shmMNsmLeN138qzvQkvtrEilA==
Content-Transfer-Encoding: 7bit
Subject: [PATCH] scsi: scsi_debug: check device type for leaf commands
Date: Thu, 10 Dec 2026 19:28:30 +0800
Message-Id: <20261210112830.87485-1-zhaogongyi@bytedance.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
To: <James.Bottomley@HansenPartnership.com>, <mkp@kernel.org>
Cc: <linux-scsi@vger.kernel.org>, <linux-kernel@vger.kernel.org>, 
	<Kai.Makisara@kolumbus.fi>, <jmeneghi@redhat.com>
From: "Zhao Gongyi" <zhaogongyi@bytedance.com>
X-Lms-Return-Path: <lba+26b1a8d05+59b420+vger.kernel.org+zhaogongyi@bytedance.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
X-Original-From: Zhao Gongyi <zhaogongyi@bytedance.com>
Content-Type: text/plain; charset=UTF-8

scsi_debug_queuecommand() checks the device-type mask for opcodes with
attached definitions, but skips it for leaf entries. A FORMAT MEDIUM
command sent to a disk therefore reaches partition_tape() with a NULL
tape_blocks[0] pointer:

  scsi_debug_queuecommand() -> resp_format_medium() -> partition_tape()

Check the mask for leaf entries and return INVALID OPCODE when it does
not match the device type. This also covers other device-specific leaf
commands.

Fixes: 23f4e82bb9eb ("scsi: scsi_debug: Add support for partitioning the tape")
Cc: stable@vger.kernel.org
Signed-off-by: Zhao Gongyi <zhaogongyi@bytedance.com>
---
 drivers/scsi/scsi_debug.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/scsi/scsi_debug.c b/drivers/scsi/scsi_debug.c
index c5c4312e23aac..d1108f82ea97f 100644
--- a/drivers/scsi/scsi_debug.c
+++ b/drivers/scsi/scsi_debug.c
@@ -9749,7 +9749,10 @@ static enum scsi_qc_status scsi_debug_queuecommand(struct Scsi_Host *shost,
 				mk_sense_invalid_opcode(scp);
 			goto check_cond;
 		}
-	}	/* else (when na==0) we assume the oip is a match */
+	} else if ((devsel & oip->devsel) == 0) {
+		mk_sense_invalid_opcode(scp);
+		goto check_cond;
+	}
 	flags = oip->flags;
 	if (unlikely(F_INV_OP & flags)) {
 		mk_sense_invalid_opcode(scp);

base-commit: aa4c3f7f1c683cbe2da332774e439376d651faa0
-- 
2.39.5 (Apple Git-154)
