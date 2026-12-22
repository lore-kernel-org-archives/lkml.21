Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797983192;
	b=gP9i0t0wQTILV76MG2mGEYk18PUJY+Rq7YEadFH3tYcpn3FKp+cH31bB7eAJfpv5TREH
	 1QkSVf+7f2ECj3qyuWOSe2Ri9gIvDkBWHrd50P2zXVd5lwkET9qe3WZxy+NgCk7bt/CfM
	 aOnqsXon9C7RBFEu6MTAdUgCo3SpHX/5Gr2J7K3NofInulLIi+dpqWalO1t1/EBHiXCjF
	 ad9hDyAysyQYeKFBux0qp4Qd6HnCSqjnuCHBCIYP56bqFZ7AYxcctUhGqbjTMapcU6JGR
	 VMA3LTMeQZwW8OwXpyebukYmM5WWvjQhRSiME9PjRIwYfub8xCnvrKfe9DnBdxTAD9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797983192;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=14c4u3voQ6tY9az8xA0ILjAPhEgiLS7KCDUOPJEDs/0=;
	b=tdChDyI6pRAJwKBScZx/MOEmLOgnSOMk3G6Hnut7cd0efr4ZxQb25qK0aiKnvbqMRdlL
	 wCo9q/rT1vCWXaX/ZltYcvPtxKC2ktFcHkVONqfrGxrJXy1wMfbukOQF70U7WfmIBSQux
	 zLyTFalNuHo3YA+q8POnBiw9E3OOtlxd3mfK/T8unx8tI4lIyM9S9BIJ64BKc7YbY4IVC
	 ER8i9Q3bn1GxAaNlctbY+bO6a3NUK+jQKur2QBb3VXIa1z657qRLQLPxyIDUUJgvTS2iH
	 aEFrpjBA+64CAc8w3nJP+MD//GD1v0zX0knEFmWWmXxWfe0BOvNt9nGCsgWWqRptyEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="pdKjO//K";
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF60C606A681
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 23:46:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF60C606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pdKjO//K
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-3869f03af6aso1499446eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 15:46:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797983191; x=1798587991; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=14c4u3voQ6tY9az8xA0ILjAPhEgiLS7KCDUOPJEDs/0=;
        b=pdKjO//KNbJaXsT48Qt91H+b91kEwMt8LT4qYDrdE07wKNmhMvZqeMZvPp1gHDMLQ5
         XHYTBdp76nNcVX1DTjjwZfpiEBwvduepiofOC6wxkIxLmDsZQvEFma5pfZBrh/Jaj1HD
         qLhDUGZfQuS0fK86JMJQnUez0VvF52GIKJbKPwpXzWjRACLT2a90MIiugLbmuina8p1k
         fnkcX9ILMOP5wa/YZ44gg+ie0NSc1ydhNpgI1i1gh2NqtNpDYgJTi+d2vDKs0ZrGa5g3
         IGY8dTSbA9x1H8BQSiXH9FISflDbswh91LFUM1IJsfHaiKNU0W5I+xN3pcUDb2NJ6hVd
         1IXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797983191; x=1798587991;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=14c4u3voQ6tY9az8xA0ILjAPhEgiLS7KCDUOPJEDs/0=;
        b=zuPihiIbq/wmnxuayrHRoGHriEISUGFY3rLFc8Huo7tNxWG9beY6On++aO7rRTx/hK
         xLmZSKQLZTdTx8Nbs6tL6dp7Pr73ZChMlvbx6GHkFuuqHayNmvGuQTLYazr8ZY/fqb6Q
         +OSxc1rSv6fx6Qhcxtbd579j6xfuJrc8RGjXeAhRfR0RE9nCRUXdKfo2uzLB/oZ8/BI4
         G04db8C4gS6lpXlID3BkOCcvb0Qw4ssozUd37eJGAvQ8ZfTn801y7LvG13w8rEvA73nt
         HgQmAKIM4XMpC1eWlgCZOOiR8OfVA2Ds07rbX9U1zOpyugAL4vdQ7cRV5tL7GVME2sI2
         SFnQ==
X-Forwarded-Encrypted: i=1; AL+hErEiuhOz+sTbRSSpBF9pnO96yqlRbOqFj4zRfSgEbf3s/CrQ0CL3UZpOIzXYxrn5idRM0rYes60mN2/vKic=@vger.kernel.org
X-Gm-Message-State: AB4q+uGcPVCGUzWz/e9VS140xcAW1xGXDXwI4MgEmqA039epR27Ix/UV
	F1yVe2cVMbuX94OFeBiLdwO8z5T1ixvhhMEixmqFZPb3bCrnt0TUpZbB
X-Gm-Gg: AZFdTZdwWeObf3rLzsP2Sf6h0Du1jODo3A6YsJRpK9EkYJgsiUgkHQik2z9gzDG5Umu
	6FxHTatnr881pje3kw1wV8E4tT0Xv2cZE3Jzq/tML5sE1qzmfjCrSrN3ynElQBpllbml0pdSlv2
	dA0hkijPgiFtwMvjn18b0njUA1ZHPJKRR61UbJupBffwgZHEeHGwJmoNBUUJimHzQNRCKs5l4PA
	o/7uCB/iuyAKYNoiQq9E4U2EameJrylOEi4ZBazf9yPM79yU+P/UuQsGmiVseNqZ1iBWHtYNvWw
	4SI2/DJiMBx2R1m1cyOmkfk+5RjG5QI9GhFzhTZfu3f+4GsFfyrjk//bvob3zvLP6DuHWl6pbTN
	ETUWsm+77PCWU2AA4+ADyqeI6nVhQieaz+HvME2Jj+7Wt+0oEP5WIjc4s67ZV70CaP1vqcX7Hlh
	ULfXn9NSNW3Qx3hr5wwSlosBlGtVLm0qt2RR0JtTaax2w8zinouYyhMaDiBDoHNnfv1j05R4EAE
	yYQ8BnkC5kudQbJtcuwHpDXraR5sucS3BBrVrnroTXun2I/Dk5Ti2gd/HICO6NjXth/TN62PSAH
	lL83iakDJzwaSKWu71ez0L3CGhiiCPn5f/ATllH61q5k3pM1SkH9obbV/QyBRMAux3N4Nej+GZq
	BMzeN5lznm014B8wCiA==
X-Received: by 2002:a05:7300:6d22:b0:38a:cb9a:8a8a with SMTP id 5a478bee46e88-38b278ae65fmr5400313eec.3.1797983190765;
        Tue, 22 Dec 2026 15:46:30 -0800 (PST)
Received: from nb-x1-03 ([181.120.128.18])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a366873sm37179459eec.18.2026.12.22.15.46.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 15:46:30 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Martin K. Petersen <mkp@kernel.org>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH v2 3/4] scsi: target: core: Allow VERIFY and START STOP UNIT from non-holders
Date: Tue, 22 Dec 2026 20:44:23 -0300
Message-ID: <65e24827-0578-40e6-91ac-e9b57459cbb6@gmail.com>
In-Reply-To: <5813530f-317e-4164-b85d-9e03d36290b3@gmail.com>
References: <3b6ef252-c1c7-4f71-8c40-0acdf84a8c7b@gmail.com> <5813530f-317e-4164-b85d-9e03d36290b3@gmail.com>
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

Fixes: 1ecc75869226 ("target: Allow Write Exclusive non-reservation holders to READ")
Cc: stable@vger.kernel.org
Signed-off-by: Ciro Iriarte <ciro.iriarte+software@gmail.com>
---
 drivers/target/target_core_pr.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/drivers/target/target_core_pr.c b/drivers/target/target_core_pr.c
index 479d075d42..7d024a49ee 100644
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

