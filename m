Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798235801;
	b=JMq/acYtMLGhSDufbIBKcttYcabxWcPO3TVtrLftdRTUuKzUzUxZylJkJOH9WdoqTF+y
	 nkL7aTULJXU3a9xHP+adooKfqGAADGTOdHFXl1TotrbhLR3jq48eGr+TMv6ULEOnC9c6q
	 SyYgSDeBTMGu4uc16M3XHeC7fe+6xJWNr17Agr4+xj7ewT6unhC5sLs9oXUWII+YF3Vdo
	 u7plraEon5PYdVGyjVC0jQZiId3UjMtg8y84IxWM+j/HNwveCLIpOx3qyYAwyXTleuTL1
	 ckcQhQF6JTcZMBlPgYPagGFIS0c2/usidrkYcjQM2aI0WUlbUPrCy+q1zj1/bb51msA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798235801;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=/CDW5emPrZ7Iw4r6hlfbPDeEuqZQg/8E5q0BEzqDrcM=;
	b=X+r1Wtc0rm+hsoDBPWh7I4jh3NSUiOaSrITYBLVaZdRSqe8whdOjnbn6IILvGq7k1RYn
	 L2ugNEKHk4P4L8H1XBdbr03Bc0Lsk+z95e7m59yLy9N41+iOhsmk5INkvCFe/zc583woV
	 5IcJ5dNXHzrD/MAchtUkozWlfIYvQtE7zF5i8AgE79omukdjLV56kMAcOwHqo56o4EfOG
	 K0HFATHsV9Khe539pfsIlGYEoGRJQwQWAXB9kaQn9MYHz3cf8xnf1ioqmjF1K3U+9VpOO
	 F6kMqN/qNyS33LNj0R910LM0YLn9rPU/XWuHCiUViFnBuROd0va7OGQwjY6l6gVDAXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K0Nn27xN;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FD0D606A320
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 21:56:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FD0D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K0Nn27xN
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-33fb4680717so5275712eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 13:56:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798235801; x=1798840601; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/CDW5emPrZ7Iw4r6hlfbPDeEuqZQg/8E5q0BEzqDrcM=;
        b=K0Nn27xNlJqtYXp9Cq6YlTAM8nxVC5FT1s08xkiKIDaFRy+pFEjQQtZcMGx1ZEOYcR
         I0gWGP1wBmrsOwdA/OFQz2uUAUAwirbR2tc9IwDHP12Oh+7d4igGmoMBzi9vVpDuhDRV
         HBOdtiG54KtzbIwvw3gWs3dvz4WrcWeoLxAxNNEOJNlhfA8hpXcWcCQZH2DQmAK6HNTF
         ++L6QEm9aPZrYD59koQwZ3Nl0u/lL+Qc7RzDdCSJWGuJVsbGn+nP2cQ++fBUWH6MDAVB
         Xw7YTHXYch/NlNB4M86grYN19K5TceXHHJLSk1H/DI2tdZ/rdaNksvoTuPPm8vSO3dYa
         aUaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798235801; x=1798840601;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/CDW5emPrZ7Iw4r6hlfbPDeEuqZQg/8E5q0BEzqDrcM=;
        b=Q0ApQouL4SngXK74IGQKE2Sr55SymIxbMCldl2jv3uJDPl2fXD5aaCVsnxiPmFD9v6
         YYtD5xXeoOU3MC1A6I9zu8vhDQlP7oNZmC5EibSscsMrYJeJcG0ai55mH2xDTTrMbck6
         t4ooEMhRMvzw2GOlgaj6r00JfhAkVDerF6xPS2NGlJnlIy7f8QeaOeiASNcQ/Cuz83gy
         J3wpqQL6wmPBn++gcZrrGqxFOV6P6mopYwsKv2J8HX6bJJngicigBI6EsrlDcPMzWRE7
         L3H2JOqCKojo1BnQtvC7W8UzNBkl3jDPWkUSIORC+Zbzw2ZxGSMbvh0IGk4OFygFbhMz
         gXEw==
X-Forwarded-Encrypted: i=1; AL+hErEM5lAjRAsHVAdvi8QUYq2lcVG+f695lvkeHm8jzPhvQtZIj5kUWmxJHwqhpz+4aUEkIDYwioy229HMOxE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFOQNX160+yrHzW4jgHv5g8/wFqNamIU6GBGmkmxV4BVz4H093F
	P2JbX0YN9ZY7TjPjknV80u/wkyHv4r44tIk0sPtDLE1rVN8GychvOEu0
X-Gm-Gg: AZFdTZeVY/LI3XTQTw55K2OZEcD4XEtM9zZzrH631AVCfe/iJuDkP1xZif4wf9lwCnO
	zj5ca9CpbsmkjUhrq4QVVlcUYYJjW0H6MCZ+jkZufLUSWmjqx3LXOp0oeWl4Mr2Kh7cSpi3nDaA
	qzVLD+ZLs9rhCHgRWiYQDN8MoJRb7k6KOvjZuuud1vV/19+wuq3Q6uszN/NEt4W8OVSVSnDt/1Z
	HniUIW+tylEC/XKmAtREi6FAfnO2p7OMJ1JiuWv0UlRJIVsWYuWGvFZdpKxIMpeamsomomAazr/
	dIL5FV6VFYG9cuu5jomXvwHYRNttGnQKKE6MdesaCjlw1QQoJ/8vOrrpStnuXhLXlVB2G34akbg
	uWgFs6HQLQdB6RG96/o8Y5j8gpG4OAxsh5XE9UqjwKt/xow9bIlO1OLBRqiTqGZxSPbAlqZ+/b6
	6g/oQDG/W9sh0A4rXG/ZUhWYtqvVZgA8z9PWxVptulgGnqEAVmbA2tSD4ExGDeVj+TyPUE1E3ho
	2+UwBGEWVzR4na9nzvBSpQjokTBPTKXIZh9/+pKS4NfxMGoxv48dbxFYnrRPOupcpKVCu7PubTn
	EHD9s2In+uFPgrEtB7ScZBLqz56NP8fCamBx3gBuIgf7DOLGac5KMq/0vJyGO/sY4D5cVYUIlDW
	+TpE2905L+HFSIDWa41Xs3xO0mNEwspidwXltsw==
X-Received: by 2002:a05:693c:2281:b0:38a:c470:1ed7 with SMTP id 5a478bee46e88-38b181eb94bmr19179229eec.1.1798235800612;
        Fri, 25 Dec 2026 13:56:40 -0800 (PST)
Received: from nb-x1-03 ([181.94.226.15])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm70265465c88.11.2026.12.25.13.56.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 13:56:40 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Martin K. Petersen <mkp@kernel.org>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH v3 1/4] scsi: target: core: Only let reads pass a Write Exclusive reservation
Date: Fri, 25 Dec 2026 18:55:36 -0300
Message-ID: <348883b7-8133-4b5d-80f3-dd1bcf97c1f6@gmail.com>
In-Reply-To: <fef5fe27-c0d0-4588-afc4-fea4e30a6811@gmail.com>
References: <5813530f-317e-4164-b85d-9e03d36290b3@gmail.com> <fef5fe27-c0d0-4588-afc4-fea4e30a6811@gmail.com>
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

core_scsi3_pr_seq_non_holder() decides the commands that its switch does
not list by the data direction that the fabric driver reports. Under a
Write Exclusive reservation it lets a non-holder that is not registered
issue every such command that does not transfer data to the device. That
includes commands without a data transfer that change the medium, and
DMA_BIDIRECTIONAL ones, which the ramdisk and fileio backends execute as
writes. With TCMU, such commands (MOVE MEDIUM, ERASE, FORMAT UNIT, ...)
go to the userspace handler unchanged.

Reproduced on an iSCSI fileio LUN with emulate_tpws=1: initiator A writes
a pattern and takes a Write Exclusive reservation; initiator B, not
registered, sends WRITE SAME(16) or WRITE SAME(10) with UNMAP=1 over that
range and no data-out buffer (expected data transfer length 0, so
DMA_NONE). Both complete with GOOD, A reads the range back as zeros and
the backing file no longer has those blocks allocated.

The fallback also runs for the commands that the switch has already
refused (ret = 1), such as PERSISTENT RESERVE OUT with RESERVE or
REGISTER AND MOVE, because only an explicit allow returns early. A
request of that kind without data-out from an unregistered non-holder
passes the check and fails later with a different error.

Use the direction only for the commands that the switch leaves to it,
and treat only DMA_FROM_DEVICE as a read, for registered and unregistered
non-holders alike. Registered non-holders already get only
DMA_FROM_DEVICE commands through this path, and the Registrants Only and
All Registrants types keep allowing everything from registrants.

A read for which the initiator expects no data has no data-in buffer:
iSCSI clears the R bit when the expected data transfer length is 0, so
such a READ(10) or READ CAPACITY(16) arrives as DMA_NONE. Unregistered
non-holders could send it so far. Keep accepting it, now from registered
non-holders too, for READ(6/10/12/16/32) and the SERVICE ACTION IN(16)
actions READ CAPACITY(16), GET LBA STATUS and REPORT REFERRALS, when no
data is transferred. The opcode alone is not enough: the ramdisk and
fileio backends execute a READ whose direction is not DMA_FROM_DEVICE as
a write, which here has nothing to write.

Other no-data commands that the switch does not list (VERIFY, START STOP
UNIT, SYNCHRONIZE CACHE, ...) now get RESERVATION CONFLICT from
unregistered non-holders, as they already do from registered ones; a
later patch allows the ones that do not change the medium.

Fixes: c66ac9db8d4a ("[SCSI] target: Add LIO target core v4.0.0-rc6")
Cc: stable@vger.kernel.org
Signed-off-by: Ciro Iriarte <ciro.iriarte+software@gmail.com>
---
 drivers/target/target_core_pr.c | 90 +++++++++++++++------------------
 1 file changed, 41 insertions(+), 49 deletions(-)

diff --git a/drivers/target/target_core_pr.c b/drivers/target/target_core_pr.c
index 7b0a328766..0d8452a2f8 100644
--- a/drivers/target/target_core_pr.c
+++ b/drivers/target/target_core_pr.c
@@ -342,7 +342,7 @@ static int core_scsi3_pr_seq_non_holder(struct se_cmd *cmd, u32 pr_reg_type,
 	unsigned char *cdb = cmd->t_task_cdb;
 	struct se_session *se_sess = cmd->se_sess;
 	struct se_node_acl *nacl = se_sess->se_node_acl;
-	int other_cdb = 0;
+	int other_cdb = 0, read_cdb = 0;
 	int registered_nexus = 0, ret = 1; /* Conflict by default */
 	int all_reg = 0, reg_only = 0; /* ALL_REG, REG_ONLY */
 	int we = 0; /* Write Exclusive */
@@ -515,6 +515,27 @@ static int core_scsi3_pr_seq_non_holder(struct se_cmd *cmd, u32 pr_reg_type,
 	case PERSISTENT_RESERVE_IN:
 		ret = 0; /*/ Allowed CDBs */
 		break;
+	case SERVICE_ACTION_IN_16:
+		switch (cdb[1] & 0x1f) {
+		case SAI_READ_CAPACITY_16:
+		case SAI_GET_LBA_STATUS:
+		case SAI_REPORT_REFERRALS:
+			read_cdb = 1;
+			break;
+		}
+		other_cdb = 1;
+		break;
+	case READ_6:
+	case READ_10:
+	case READ_12:
+	case READ_16:
+		read_cdb = 1;
+		other_cdb = 1;
+		break;
+	case VARIABLE_LENGTH_CMD:
+		read_cdb = get_unaligned_be16(&cdb[8]) == READ_32;
+		other_cdb = 1;
+		break;
 	default:
 		other_cdb = 1;
 		break;
@@ -530,42 +551,7 @@ static int core_scsi3_pr_seq_non_holder(struct se_cmd *cmd, u32 pr_reg_type,
 
 		return ret;
 	}
-	/*
-	 * Check if write exclusive initiator ports *NOT* holding the
-	 * WRITE_EXCLUSIVE_* reservation.
-	 */
-	if (we && !registered_nexus) {
-		if (cmd->data_direction == DMA_TO_DEVICE) {
-			/*
-			 * Conflict for write exclusive
-			 */
-			pr_debug("%s Conflict for unregistered nexus"
-				" %s CDB: 0x%02x to %s reservation\n",
-				transport_dump_cmd_direction(cmd),
-				se_sess->se_node_acl->initiatorname, cdb[0],
-				core_scsi3_pr_dump_type(pr_reg_type));
-			return 1;
-		} else {
-			/*
-			 * Allow non WRITE CDBs for all Write Exclusive
-			 * PR TYPEs to pass for registered and
-			 * non-registered_nexuxes NOT holding the reservation.
-			 *
-			 * We only make noise for the unregisterd nexuses,
-			 * as we expect registered non-reservation holding
-			 * nexuses to issue CDBs.
-			 */
-
-			if (!registered_nexus) {
-				pr_debug("Allowing implicit CDB: 0x%02x"
-					" for %s reservation on unregistered"
-					" nexus\n", cdb[0],
-					core_scsi3_pr_dump_type(pr_reg_type));
-			}
-
-			return 0;
-		}
-	} else if ((reg_only) || (all_reg)) {
+	if ((reg_only) || (all_reg)) {
 		if (registered_nexus) {
 			/*
 			 * For PR_*_REG_ONLY and PR_*_ALL_REG reservations,
@@ -578,18 +564,24 @@ static int core_scsi3_pr_seq_non_holder(struct se_cmd *cmd, u32 pr_reg_type,
 
 			return 0;
 		}
-       } else if (we && registered_nexus) {
-               /*
-                * Reads are allowed for Write Exclusive locks
-                * from all registrants.
-                */
-               if (cmd->data_direction == DMA_FROM_DEVICE) {
-                       pr_debug("Allowing READ CDB: 0x%02x for %s"
-                               " reservation\n", cdb[0],
-                               core_scsi3_pr_dump_type(pr_reg_type));
-
-                       return 0;
-               }
+	}
+	/*
+	 * Write Exclusive non-holders may read.  Only the commands that the
+	 * switch above does not decide are judged by data direction, and
+	 * only DMA_FROM_DEVICE counts as a read: a command without a data
+	 * transfer, such as WRITE SAME with UNMAP=1, ERASE or MOVE MEDIUM,
+	 * can still change the medium.  A read for which the initiator
+	 * expects no data has no data-in buffer either (iSCSI then reports
+	 * DMA_NONE), so accept it by opcode when nothing is transferred.
+	 */
+	if (we && other_cdb &&
+	    (cmd->data_direction == DMA_FROM_DEVICE ||
+	     (read_cdb && cmd->data_direction == DMA_NONE &&
+	      !cmd->data_length))) {
+		pr_debug("Allowing READ CDB: 0x%02x for %s reservation\n",
+			 cdb[0], core_scsi3_pr_dump_type(pr_reg_type));
+
+		return 0;
 	}
 	pr_debug("%s Conflict for %sregistered nexus %s CDB: 0x%2x"
 		" for %s reservation\n", transport_dump_cmd_direction(cmd),
-- 
2.55.0

