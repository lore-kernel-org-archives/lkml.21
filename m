Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797393528;
	b=rdX5Y4Q2rzshMs/y/aZD8nabGNjCd0Dh59gw72AqxU4GchdBiihXFM037Dix2NnulrKB
	 reO7PhhPVA1bmOHPwZEv925vrBqOwpsb7HxeE4SryUGh6fOpu7uii/pBb6r+uh8YTLnIZ
	 fqJReNy0OOTup3wLetXuSfFSUWH7C6jmBZyi/eRiMzBFRNzAbU1iesDB2eEQgjddLE5Ur
	 Nt82WlCRy6uXcUPT6bQevDBvOsfI7/yboqdFpndVihokD6WGE3942ygs2sJuktwIkdngT
	 bM1cOaYPAGoGVWLI5XILcPstKEEIEl4Hj5/YnJ7FBUYAAE6C3yZmC19DmbBpGkQcFug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797393528;
	h=DMARC-Filter:DKIM-Signature:To:From:Mime-Version:Message-Id:
	 X-Original-From:X-Lms-Return-Path:Cc:X-Mailer:Content-Type:Subject:
	 Date:Content-Transfer-Encoding;
	bh=igSXBuGHzQM3HZp0cUsDC9/YSDKgm3VR8MBs23wUJE4=;
	b=th/7loS/ZV6diWYPIByiTxaycNxPzT3JkwZUdpYNSqf2U/PHu7WWTSulStLEnA1jbTh8
	 Wh5wICZaV1FvjzeoqEUX2xzdUSLWvm5zR1VMPD4hSu/8omuL+RuWfVnxTA/RaDWRFJpXx
	 MthRDYrF0ZPqDZzk8OOoeTrcCP3rCY4cLMZ5r2cAEMjOFrbgwg5Nsp1OBOPX6l4HF1w3l
	 R+skFWpDxW+NEenGMa0rqvEBpTMMLt29u20y5HY2x/94ze3ijTmwSTHlX/qig0FRxpwkv
	 FWOAtxm0YoV6gLcSjCnrDzbiAi3DxUbzPkldKx2LirtT/jHVopEKax8kTz271oWEwqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=jT++6BLE;
	arc=none smtp.remote-ip=209.127.230.112
Received: from va-1-112.ptr.blmpb.com (va-1-112.ptr.blmpb.com [209.127.230.112])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF92B606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 03:58:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF92B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=jT++6BLE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797393522; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=igSXBuGHzQM3HZp0cUsDC9/YSDKgm3VR8MBs23wUJE4=;
 b=jT++6BLEt6nYovdeqsFMo7m0B0DFHPAXhRsAEd836SUC7+8wpBwLUn2LgWs/o2OJ73ciil
 D68d9ZnwVSmO24MT/tCbsRvUc8humq/wMdM5w/toTjzagH+FcmKHcdBk4Zjpeu4yFbeFAu
 qxsdbky4K029pMus/PCQlGbADUPSo30imk+Gd13FtFurf02EmnhT5ICnuvSdv9D3qrxiqA
 Pv84hJWVb9mEfd/GNl4gyGbnQn71BGe52I+L838A25c1yWt8nESEcsS3wKJpQ0lFCX22v4
 V3yA0DjorCmyVHgIVXuSNoBl33aQ+tKbHmrgtxXy6IDzQPQ4VJe0gp05/tc+Yw==
To: <mkp@kernel.org>
From: "Zhao Gongyi" <zhaogongyi@bytedance.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Message-Id: <20261216035824.85032-1-zhaogongyi@bytedance.com>
X-Original-From: Zhao Gongyi <zhaogongyi@bytedance.com>
X-Lms-Return-Path: <lba+26b220c70+74fb6d+vger.kernel.org+zhaogongyi@bytedance.com>
Cc: <James.Bottomley@HansenPartnership.com>, <Kai.Makisara@kolumbus.fi>, 
	<linux-scsi@vger.kernel.org>, <linux-kernel@vger.kernel.org>, 
	<stable@vger.kernel.org>, "Zhao Gongyi" <zhaogongyi@bytedance.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
Content-Type: text/plain; charset=UTF-8
Subject: [PATCH v2] scsi: scsi_debug: Reject FORMAT MEDIUM on non-tape devices
Date: Wed, 16 Dec 2026 11:58:24 +0800
Content-Transfer-Encoding: 7bit

FORMAT MEDIUM is defined only for tape devices. Its opcode table entry
has no attached definitions, so scsi_debug_queuecommand() dispatches
it without checking the device type. On a disk, resp_format_medium()
can then call partition_tape() with a NULL tape_blocks[0] pointer.

Restore the device type check in resp_format_medium(). Use the device
type of the command's target and return INVALID COMMAND OPERATION
CODE for non-tape devices.

Fixes: 5b0cb8c984bf ("scsi: scsi_debug: Move some tape-specific commands to separate definitions")
Cc: stable@vger.kernel.org
Signed-off-by: Zhao Gongyi <zhaogongyi@bytedance.com>
---
Changes in v2:
- Limit the device type check to FORMAT MEDIUM so tape LOG SENSE
  continues to reach its handler (Martin).
- Point the Fixes tag to the commit that removed the FORMAT MEDIUM
  device type check.

Tested in arm64 QEMU on 7.4-rc6 (07aa4b02beee) with the same config
and QEMU command line for both builds. Disk FORMAT MEDIUM caused a
KASAN NULL pointer dereference on the baseline. With v2 it returned
CHECK CONDITION (sense 05/20/00), and a subsequent INQUIRY succeeded.
On tape, FORMAT MEDIUM returned GOOD and LOG SENSE page 0 reported
pages 00, 0d, and 2f with both builds.

v1: https://lore.kernel.org/r/20261210112830.87485-1-zhaogongyi@bytedance.com

 drivers/scsi/scsi_debug.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/scsi/scsi_debug.c b/drivers/scsi/scsi_debug.c
index c5c4312e23aac..fa2dbbd48dfbe 100644
--- a/drivers/scsi/scsi_debug.c
+++ b/drivers/scsi/scsi_debug.c
@@ -3719,6 +3719,10 @@ static int resp_format_medium(struct scsi_cmnd *scp,
 	int res = 0;
 	unsigned char *cmd = scp->cmnd;
 
+	if (scp->device->type != TYPE_TAPE) {
+		mk_sense_invalid_opcode(scp);
+		return check_condition_result;
+	}
 	if (cmd[2] > 2) {
 		mk_sense_invalid_fld(scp, SDEB_IN_DATA, 2, -1);
 		return check_condition_result;

base-commit: aa4c3f7f1c683cbe2da332774e439376d651faa0
-- 
2.39.5 (Apple Git-154)
