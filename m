Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798245604;
	b=sFVK/QoJ3KpjtoXFy0QKaYwUUJq4w+wMcd0i+NdzBYVN6j/G0K/9JdKxvpaEbUT+RwFe
	 pn3D/DfXImyB/JGRrC7ooQfci4l7trRSIX6k4B4rT5EE29l2HhxvLl09a4YHDog1qZjNf
	 S2N9QzqV0mBBHmINzUwkQxGYXOKoCXatVbFH1Hs9yz8oKRz0oDYduAspF3KOeNB+L1VBc
	 +Zg3RtCPy60Cyjq6iiTVJgeVumruDQSTTE2k/y6hvW5XzpeFMZULNAV0vyxJtdt7fBTP6
	 zolJl1P+YR6try7hJztrhZY3O3ByCXR0Q2i+wKkJ9jRDJhZx6mTMXoHZV8DWZoKkBLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798245604;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=RNhdAbAXAO+3D1cH6fhr8MU9Y0NFNAta4Tv2FZbruiI=;
	b=MG2WBSzNbiSoMYW6uxqk2FGQQGtNqTacHgX2GvicfDtw+ZtEZWLIGkpoQi1GmLYUVmPy
	 7IdNs7C6W9XSTOKzF6/XR+ru0ytssdhMOGmJLzHIeMozI3sNDtPzuGBJYFf4NH9n2gsSk
	 xcRSBzdRHX3nJpKGypUA7LniwcGXCb3wCNmGQUmvYyeTTIBI2Q06OewHH89UWnpOETVR1
	 sfXjLfV3kNOCDS3oRVcsgHJ7Q0Y8eRbaMwes8J8Dh5zlN78bIw1TLrbfgIFILjLSXbROM
	 KI+LrxZKlb7OSV7HwtN0UY2SusOYRJQ/1v6djAZutFsjATG6+mFMH8asWzlaeijRPnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D7+nesV3;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6C74606A326
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 00:40:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6C74606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D7+nesV3
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b546061d58so3109173c88.1
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 16:40:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798245603; x=1798850403; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=RNhdAbAXAO+3D1cH6fhr8MU9Y0NFNAta4Tv2FZbruiI=;
        b=D7+nesV3W0E4slji7xZCUMlwvA8cav+ltjkxJdMkvvplH63owt1QBDghAdeWHTz14X
         t2uDyms9Q5RlJg13ZFN0vDxZoPJHmz251KZ6MQn8G5MmP04+Msh9aFoJYvFvgyO3mizJ
         K0ixuE3AlaVKbewFdDzzoDEgcrv9V/ODrCooS3iIrSXuOISbdZ+iDlv2aGMD5tXBKzgA
         idNOPMCs2+Ti+C0s7x8q1ukegxxIOmZ4tNb/6BQEecnBhI9n6+JOmeYEvnFkkNnu7pT2
         39vNH2iQsKFsYdLff66RUlk2Jp8EVXgCJmGXfD2Nu4MqRyz4QaloYJOmCwL8I7Q+6s6H
         4lwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798245603; x=1798850403;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RNhdAbAXAO+3D1cH6fhr8MU9Y0NFNAta4Tv2FZbruiI=;
        b=mePtAcGItv3RMpSSdT9LjBPfqyh+zupcagTg/ptKwIId1uLQrixBHFGXybatEt9aVU
         MeCWbeFUkoltSiRQCJD24L+xwz5ZVZ2vuD+cqHwG6hdT+BDELJDqWDN5galKnrMpZ8by
         ZX9z4Jt05cvE6UAunaMloPc+6N5Gh5AcDwV1KhDNbmHiGRsf/43F6C0+lr5gy6Z3TzKh
         9iNJWaEKEQ2MrllV8QJ79FGgp5CFlN5ybN5K+p/shw9O1zXQ45hzEA8VfcPxp94H9dcW
         m9asJ975MifrD2/LCfJA9HCWPf1A4pUEv+qm5WS3y2Qvc3CkuM/7meXmatRSH5Tff6Sy
         z3EQ==
X-Forwarded-Encrypted: i=1; AL+hErEn1lX7P0EVTsfN4WLGJCh5eJFGZx9t/1pnirZ6d6oq3FucClAZ/rOqc+2otnMxHpPrDWz81rx6k8VnBqA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFhzRxXJKcjI3IKnclngIrP7O37l5aCpndQ8gAvvXAw76+Ea6xA
	MFo2upg0tCbiPnlMYPgB6PltsLF1GBBMy5R51wRn5I0ZGyWaD3EXeE8X
X-Gm-Gg: AZFdTZfo9y+nLOI7EPBZ6e1ALPW2tKyM55OeNigp5xxYMQ5evkOkE4g9LQYKIrLbBcM
	dPR46PSWRdSrsbCr9uUUHfjSGusGQS2lJdP/Y9B3Mb7pRUbD68POcvhKLum8BNA+91eJ0qez+Ei
	jXlysqjt7kOwdlKmZRgYk6jjxf/et/ZkqMzsZYn5MfYnZ0l1gAlLgJxzgbbRMQ+2lP6E4wh7G4M
	JzrC6X6ImlcYM9LIRxhQW9T960T4wRnOcHLLgoLWFALcsnyLAsVm3M+/pnajKHcs6PFPXQWEOUu
	SbQGI0N313PFtHR/o7RbrtEwnwXHnogj5B/dAFLvg/5o9L5gp1XoUXRM7aTRvI2h2f+HeA4GhfR
	Vk//b8QtTBKkIgQS3Mp1wB+eR2sV/ohDuTBvF2sOqI8A5N/dJub7Di9Jyz4RgWSBnRentTpId7W
	V9MIVXWJ+2yL0PEI2SZ+ISO8u2au2ClyFIe3/EX3ZSfqd+xGw7yrr/SdlZfr1yivmWpj++IfNGm
	WciDqIRbOnGRW9ISUIJZD5Pskki6lzlFrJuPRkot2scMM0YSJDAJ//EOuvQmIWCPocffAvDMqAO
	MUWBWIcPY9jZwKj/zp8iJpo7dcZ6ZBuj6fA07oT9FlllpQBE/q2WJvIJkqJTLP4ySt23qVixM7D
	dk5FtSTo3tWHqBj89vQ==
X-Received: by 2002:a05:701a:cc5c:10b0:1b5:8a69:cc65 with SMTP id a92af1059eb24-1c9b3738316mr12844077c88.4.1798245602743;
        Fri, 25 Dec 2026 16:40:02 -0800 (PST)
Received: from nb-x1-03 ([181.120.128.18])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c886csm65835632c88.10.2026.12.25.16.40.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 16:40:02 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Martin K. Petersen <mkp@kernel.org>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v4 4/4] scsi: target: core: Reject malformed ISIDs in iSCSI TransportIDs
Date: Fri, 25 Dec 2026 21:38:21 -0300
Message-ID: <e7734f87-4d0c-489c-803d-fc047aac2624@gmail.com>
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

iscsi_parse_pr_out_transport_id() accepts a format 01b iSCSI TransportID
as long as at least eight bytes and a NUL follow the ",i,0x" separator.
It does not look at the ISID itself, so an empty ISID (a NUL right after
the separator) or one that is not twelve hex digits is accepted. The
registration that SPEC_I_PT or REGISTER AND MOVE then creates has
isid_present_at_reg set and a binary ISID that target_isid_to_bin() makes
up from the text: zero for an empty ISID, and for other malformed text a
value that no iSCSI session reports.

The field carries the hexadecimal digits converted from the binary iSCSI
initiator session identifier (T10 03-203r2, the TransportID update for
SPC-3), and the ISID is six bytes (RFC 7143, section 11.12.5). Twelve
digits is the form that preserves all six bytes, the one in which
lio_sess_get_initiator_sid() reports the ISID of a session and
iscsi_get_pr_transport_id() returns it in READ FULL STATUS, and since
commit fb8fd1da808f ("scsi: target: core: Compare all six ISID bytes
when identifying a nexus") the only form that can match a session
other than through the zero that an empty ISID becomes. Reject any
other ISID, so that the command fails with INVALID FIELD IN PARAMETER
LIST as for the other malformed TransportIDs.

The parameter list can change while it is parsed: vhost-scsi maps guest
pages into it. The parser so far returned a pointer into it, lower-cased
the ISID there, and the callers later read it as a C string. Take the
ISID length from the NUL that memchr() finds, decode the twelve digits
once, and return the ISID as text rebuilt from the decoded bytes in a
buffer that the caller provides. The registration code receives the same
lower-case text as before, and the REGISTER AND MOVE ISID no longer
aliases the mapped parameter list. Registrations restored from APTPL
metadata do not go through this parser and are not affected.

Fixes: c66ac9db8d4a ("[SCSI] target: Add LIO target core v4.0.0-rc6")
Signed-off-by: Ciro Iriarte <ciro.iriarte+software@gmail.com>
---
 drivers/target/target_core_fabric_lib.c | 57 +++++++++----------------
 drivers/target/target_core_internal.h   |  2 +-
 drivers/target/target_core_pr.c         | 12 +++---
 3 files changed, 27 insertions(+), 44 deletions(-)

diff --git a/drivers/target/target_core_fabric_lib.c b/drivers/target/target_core_fabric_lib.c
index ccfeba6451..f69661e840 100644
--- a/drivers/target/target_core_fabric_lib.c
+++ b/drivers/target/target_core_fabric_lib.c
@@ -19,7 +19,6 @@
 #include <linux/hex.h>
 #include <linux/kernel.h>
 #include <linux/string.h>
-#include <linux/ctype.h>
 #include <linux/spinlock.h>
 #include <linux/export.h>
 #include <linux/unaligned.h>
@@ -293,12 +292,13 @@ static bool iscsi_parse_pr_out_transport_id(
 	u32 buf_len,
 	u32 *out_tid_len,
 	char **port_nexus_ptr,
+	char *isid_str,
 	char *i_str)
 {
-	char *p;
+	char *p, *end;
 	u32 tid_len;
-	int i;
 	u8 format_code;
+	u8 isid[6];
 
 	/*
 	 * The 4-byte iSCSI TransportID header (FORMAT CODE + 2-byte ADDITIONAL
@@ -372,41 +372,24 @@ static bool iscsi_parse_pr_out_transport_id(
 			return false;
 		}
 		/*
-		 * The registration code reads the ISID as a C string, so
-		 * require a NUL inside the rest of the descriptor.  Keep the
-		 * existing minimum of 8 bytes after the separator: a valid
-		 * ISID is twelve hex digits, and target_isid_to_bin() falls
-		 * back to the first eight characters of anything else.
+		 * The ISID is six bytes (RFC 7143) carried as the twelve hex
+		 * digits of its value, ended by the first NUL inside the
+		 * descriptor.  Reject anything else, an empty ISID included:
+		 * it would be registered with isid_present_at_reg set and a
+		 * binary ISID that target_isid_to_bin() makes up from the text.
+		 * The parameter data may change while it is parsed (vhost-scsi
+		 * maps guest memory), so take the length from memchr(), read
+		 * the digits once and hand back text rebuilt from the decoded
+		 * bytes instead of a pointer into the TransportID.
 		 */
-		if (buf + tid_len - p < 8 || !memchr(p, '\0', buf + tid_len - p)) {
-			pr_err("Incomplete or unterminated ISID in iSCSI Initiator port TransportID\n");
+		end = memchr(p, '\0', buf + tid_len - p);
+		if (!end || end - p != 2 * sizeof(isid) ||
+		    hex2bin(isid, p, sizeof(isid))) {
+			pr_err("Malformed ISID in iSCSI Initiator port TransportID\n");
 			return false;
 		}
-		*port_nexus_ptr = p;
-		/*
-		 * Go ahead and do the lower case conversion of the received
-		 * 12 ASCII characters representing the ISID in the TransportID
-		 * for comparison against the running iSCSI session's ISID from
-		 * iscsi_target.c:lio_sess_get_initiator_sid()
-		 */
-		for (i = 0; i < 12 && p < buf + tid_len; i++) {
-			/*
-			 * The first ISCSI INITIATOR SESSION ID field byte
-			 * containing an ASCII null character terminates the
-			 * ISCSI INITIATOR SESSION ID field without regard for
-			 * the specified length of the iSCSI TransportID or the
-			 * contents of the ADDITIONAL LENGTH field.
-			 */
-			if (*p == '\0')
-				break;
-
-			if (isdigit(*p)) {
-				p++;
-				continue;
-			}
-			*p = tolower(*p);
-			p++;
-		}
+		snprintf(isid_str, PR_REG_ISID_LEN, "%*phN", (int)sizeof(isid), isid);
+		*port_nexus_ptr = isid_str;
 		strscpy(i_str, &buf[4], TRANSPORT_IQN_LEN);
 	} else {
 		*port_nexus_ptr = NULL;
@@ -473,7 +456,7 @@ int target_get_pr_transport_id(struct se_node_acl *nacl,
 
 bool target_parse_pr_out_transport_id(struct se_portal_group *tpg,
 		char *buf, u32 buf_len, u32 *out_tid_len,
-		char **port_nexus_ptr, char *i_str)
+		char **port_nexus_ptr, char *isid_str, char *i_str)
 {
 	/*
 	 * The fixed-length SAS/SRP/FCP/SBP TransportIDs are 24 bytes; the iSCSI
@@ -501,7 +484,7 @@ bool target_parse_pr_out_transport_id(struct se_portal_group *tpg,
 		break;
 	case SCSI_PROTOCOL_ISCSI:
 		return iscsi_parse_pr_out_transport_id(tpg, buf, buf_len,
-					out_tid_len, port_nexus_ptr, i_str);
+					out_tid_len, port_nexus_ptr, isid_str, i_str);
 	default:
 		pr_err("Unknown proto_id: 0x%02x\n", tpg->proto_id);
 		return false;
diff --git a/drivers/target/target_core_internal.h b/drivers/target/target_core_internal.h
index f0886ea290..86f8856644 100644
--- a/drivers/target/target_core_internal.h
+++ b/drivers/target/target_core_internal.h
@@ -105,7 +105,7 @@ int	target_get_pr_transport_id(struct se_node_acl *nacl,
 		unsigned char *buf);
 bool target_parse_pr_out_transport_id(struct se_portal_group *tpg,
 		char *buf, u32 buf_len, u32 *out_tid_len,
-		char **port_nexus_ptr, char *i_str);
+		char **port_nexus_ptr, char *isid_str, char *i_str);
 
 /* target_core_hba.c */
 struct se_hba *core_alloc_hba(const char *, u32, u32);
diff --git a/drivers/target/target_core_pr.c b/drivers/target/target_core_pr.c
index 27885d0a2b..3d8639d58c 100644
--- a/drivers/target/target_core_pr.c
+++ b/drivers/target/target_core_pr.c
@@ -1530,6 +1530,7 @@ core_scsi3_decode_spec_i_port(
 	unsigned char *buf, *ptr, proto_ident;
 	unsigned char i_str[TRANSPORT_IQN_LEN];
 	char *iport_ptr = NULL, i_buf[PR_REG_ISID_ID_LEN];
+	char isid_str[PR_REG_ISID_LEN];
 	sense_reason_t ret;
 	u32 tpdl, tid_len = 0;
 	u32 dest_rtpi = 0;
@@ -1623,7 +1624,8 @@ core_scsi3_decode_spec_i_port(
 
 			iport_ptr = NULL;
 			tid_found = target_parse_pr_out_transport_id(tmp_tpg,
-					ptr, tpdl, &tid_len, &iport_ptr, i_str);
+					ptr, tpdl, &tid_len, &iport_ptr, isid_str,
+					i_str);
 			if (!tid_found)
 				continue;
 			/*
@@ -3211,6 +3213,7 @@ core_scsi3_emulate_pro_register_and_move(struct se_cmd *cmd, u64 res_key,
 	unsigned char *buf;
 	unsigned char initiator_str[TRANSPORT_IQN_LEN];
 	char *iport_ptr = NULL, i_buf[PR_REG_ISID_ID_LEN] = { };
+	char isid_str[PR_REG_ISID_LEN];
 	u32 tid_len, tmp_tid_len;
 	int new_reg = 0, type, scope, matching_iname;
 	sense_reason_t ret;
@@ -3337,7 +3340,8 @@ core_scsi3_emulate_pro_register_and_move(struct se_cmd *cmd, u64 res_key,
 		goto out;
 	}
 	tid_found = target_parse_pr_out_transport_id(dest_se_tpg,
-			&buf[24], tid_len, &tmp_tid_len, &iport_ptr, initiator_str);
+			&buf[24], tid_len, &tmp_tid_len, &iport_ptr, isid_str,
+			initiator_str);
 	if (!tid_found) {
 		pr_err("SPC-3 PR REGISTER_AND_MOVE: Unable to locate"
 			" initiator_str from Transport ID\n");
@@ -3581,10 +3585,6 @@ core_scsi3_emulate_pro_register_and_move(struct se_cmd *cmd, u64 res_key,
 	core_scsi3_update_and_write_aptpl(cmd->se_dev, aptpl);
 
 	core_scsi3_put_pr_reg(dest_pr_reg);
-	/*
-	 * iport_ptr aliases the PR-OUT parameter list mapped above, so the
-	 * buffer is unmapped only here on success (and at out: on error).
-	 */
 	transport_kunmap_data_sg(cmd);
 	return 0;
 out:
-- 
2.55.0

