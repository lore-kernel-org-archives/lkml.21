Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798074959;
	b=Xat+QiPDCV8O41Wag20dbTBhkdlYz0tzzI3BQfjrq/99xJu4Iy29d/IaLqwShMIkLmFD
	 VxS5GUMvL3ktvAyde9oxSSCXhMgU6E2ON4vllH2/AfSSyNcKTU8CnjiM397UMBDQ0U5P0
	 3vfVaxmbHqjl21Fa4rQR2HKLDBkOo9eI9jL0O9MwX3471p0vdODRxiKqIHizCAKr5y6cd
	 9G1Iep/w3C3+PD5Ks7bTume0al46hbBcUg+nHLNi1pj896Syhsgta92ndimd6ByZo/uTJ
	 0rDwZU32r8fH5zWtg9+1LpAb6rEQS1egntoKvsQdRPan1l3owh7M0mOQpwNRZQ7s8GQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798074959;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Byqa6Nbq+3HPuRmqBSETc/LtKOAOKmL9cGzaCmD6/oE=;
	b=z0S8KO4ED9cTLJjJTC39q2eHvNRhchFMJ+HFFplUwhkkDOxF1vk0UX0pqGQPaWDvoUl1
	 0LDCjWqSsyx9dhkTbUREX3qsX6zmWF3gkBeB97VuRI/v+9QtxeiF188aQXa17kjYyVvbV
	 zSOKtMNDGOlNxnoXXbK3AswSvyb619lFfjkdk8/YKYaLVi7PZ4As6z42+CfcN+wvU21N8
	 KWxi067ls5UsDOHq9obpy/HOHL4PTHN/N//lhluoStJB6cDFsSLn95R4qOkpcCakiR8XY
	 y2ROfz+85NH22znualZVd8bHpK3jgwdkSWemH7XnWc+UDBc8F7Ch0Pwa+4bfBXzHSkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C1mvkneY;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E4BF606A68C
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 01:15:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E4BF606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C1mvkneY
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38a3a7cb097so4658947eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 17:15:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798074957; x=1798679757; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Byqa6Nbq+3HPuRmqBSETc/LtKOAOKmL9cGzaCmD6/oE=;
        b=C1mvkneYgKOB5K3MOqRf4rpke2nDUATqjQMufnNQYVi/OwKGbzTSiGsp8xuIsPV5y+
         J7Wzy/ipS2xmuFwT3b2lFVLA7WdFGBMTdQLHC8ypeztGZvScRL+Wmit2Bt73gAwlhdZj
         M4QUs3cJgwK0YBoF7Pc2X3ztgd7Qgc+vH67Y5uc9c8XwvdAKaauSpLT7i7O7QDtOP3cs
         raIrWlBdwVY5UEyU21xEa3SjQOzlph/FdZjMjP3i1dDN00UI/NcWsy30JLt6U4oBZAWq
         fYHXQesOd5gGfgaZk3T2CQNp4kFgRWjVjh/JH2M7+6RXytpsV9nl3BrbGL55ByHIY96W
         pf3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798074957; x=1798679757;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Byqa6Nbq+3HPuRmqBSETc/LtKOAOKmL9cGzaCmD6/oE=;
        b=x3blfKCqPL1LcFW5b08+H2snRK1lJ6o/6wIRRLPOHnjIxbeuQ26TmA09/wAXCa2CMR
         LTZY6n7mKugP+N78beNMSfHkq5bSycZMxPLaq0L8n1gXaZ3HOOiwpWuhvRVgqlko/4Zn
         FtgJio2S/LNEysSW6tuWGlrNtTphuRaMofYaldjpYd0y8HSjY12VekKLGi7460p8EpJ6
         3EyMehH4ekRpEw90ZhckTt5VwJC1IUCg+QPIPQ17p/XuwJLAOil48MuKOfYZK4BF8vhQ
         IINXgynnXf/U99e+vPO9l/LlqDZMRsjYS6feCs1JEbIQrTb2zbz2asrQvM2PaOmBbE/0
         my7g==
X-Forwarded-Encrypted: i=1; AL+hErHP0jf+AP8RPyheQEpK5LieIl1QJpAuTVtQ+QYGiDB7JNkbCVVLdbkor6pLjj4pknSHe1SruXjXmpqVU0k=@vger.kernel.org
X-Gm-Message-State: AB4q+uH28OnAVL5ILNKaNmxpIWo+LWK0oKaLbAgMV6jxxF8cWoZZpgR3
	rxCk+CDPsvMBfn7VcWjbglQ+hKiYqYBr1QLz1z5izAoX2VFyAt9q4hkT
X-Gm-Gg: AZFdTZexxDuBcq2z2Ix3r/GLAOGbp2pcjChxDObtFUsECFgt4BJ+5K211AB/rELv4FR
	1JC0uTEzVQnvCyVT5lRFf1wrpu8d3NZK/tTlMR/brReE5qjE3L8KuBnzFgCyFlXaDobXWxaQpEE
	M8n5aQYao4SeloQKcWmSRZYTkW8rLWhA1EoUFKJyXPw/b8iFus9FwCQX3Q0eqzrDYKRCYFyXNh/
	0sXHlQK8jRxAwmtWmfLDG+VjZSOB4jI1eRDQMGiFLOPIvdu/yQ4biFflXQLweMwziLL0CU9SCSi
	YqjNxubZP0hgccQdoaWM3xIoF1+pk/jbRP5bskPGcX/L2XNdUIGJa3ITThKw5Pvcfh7QPbYl5Ik
	ZsGHBttT22W0UpqOLzt8Bc7Hvd/tmNHjI4MBtNPINZFqBY+DHppWPhs1y69/0dJFX/OD9wU8Rf7
	uXJRZvoebbt0LpObZl7F8/YdJ/oGUdA41pFfJpkmYN75kKazZXFuQtmpBGz5bjZuIK7NToCnjD7
	vy0QokL5a2arBu/DEhvpTGaVvFXyK7KnSdtYKcSC5k5yOenD8bgkftcoIv6ng/jb1yzueuolKDU
	s4RWNQSlaOaWBiiFeXvnuzbhDgjUopsXKtfbvxAJGw0xc2+Z6X/GGn16eW4fxfdjVAn15H7/sS8
	7d82mItbbZ+J7LH4=
X-Received: by 2002:a05:7300:7313:b0:38d:19f9:e110 with SMTP id 5a478bee46e88-38d19f9e322mr1948533eec.23.1798074957201;
        Wed, 23 Dec 2026 17:15:57 -0800 (PST)
Received: from localhost.localdomain ([128.14.31.134])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d047cd103sm16078076eec.0.2026.12.23.17.15.55
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 17:15:56 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
X-Google-Original-From: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
To: Paulo Alcantara <pc@manguebit.org>,
	Namjae Jeon <linkinjeon@kernel.org>,
	linux-cifs@vger.kernel.org
Cc: samba-technical@lists.samba.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3] cifs: reject large encrypted READ response for sync mids
Date: Thu, 24 Dec 2026 09:15:53 +0800
Message-ID: <20261224011553.59370-1-zhuruofan.zrf@alibaba-inc.com>
X-Mailer: git-send-email 2.50.1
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

receive_encrypted_read() assumes a large (> CIFSMaxBufSize) encrypted
READ response belongs to an async netfs read and passes mid->callback_data
to handle_read_data() as a struct cifs_io_subrequest.  For synchronous
READs such as the related READ in smb2_query_mf_symlink(), callback_data
is the waiting task_struct, so a malicious server can make
handle_read_data() write I/O vector fields into task_struct and corrupt
scheduler state.

Only route the response to handle_read_data() when the mid has an async
receive callback.  For a synchronous READ mid, complete it as malformed
and return an error to the waiter.  Apply the same check in the
decryption offload worker smb2_decrypt_offload(), which dequeues the mid
before calling handle_read_data().  Keep other commands such as echo
and write on the existing handle_read_data() path, which rejects them
without invoking their callbacks with a NULL resp_buf.

Fixes: c42a6abe3012 ("CIFS: Add capability to decrypt big read responses")

Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
---
 fs/smb/client/smb2ops.c | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/fs/smb/client/smb2ops.c b/fs/smb/client/smb2ops.c
index 54f6d54..02438f8 100644
--- a/fs/smb/client/smb2ops.c
+++ b/fs/smb/client/smb2ops.c
@@ -5389,6 +5389,17 @@ static void smb2_decrypt_offload(struct work_struct *work)
 	if (mid == NULL) {
 		cifs_dbg(FYI, "mid not found\n");
 		smb2_add_credits_from_hdr(dw->buf, dw->server);
+	} else if (!mid->receive &&
+		   ((struct smb2_hdr *)dw->buf)->Command == SMB2_READ) {
+		cifs_dbg(VFS,
+			"Unexpected large encrypted read for sync mid %llu\n",
+			mid->mid);
+		smb2_add_credits_from_hdr(dw->buf, dw->server);
+		spin_lock(&dw->server->mid_queue_lock);
+		mid->mid_state = MID_RESPONSE_MALFORMED;
+		spin_unlock(&dw->server->mid_queue_lock);
+		mid_execute_callback(dw->server, mid);
+		release_mid(dw->server, mid);
 	} else {
 		mid->decrypted = true;
 		rc = handle_read_data(dw->server, mid, dw->buf,
@@ -5522,6 +5533,15 @@ receive_encrypted_read(struct TCP_Server_Info *server, struct mid_q_entry **mid,
 		cifs_dbg(FYI, "mid not found\n");
 		smb2_add_credits_from_hdr(buf, server);
 		rc = -1;
+	} else if (!(*mid)->receive &&
+		   ((struct smb2_hdr *)buf)->Command == SMB2_READ) {
+		cifs_server_dbg(VFS,
+			"Unexpected large encrypted read for sync mid %llu\n",
+			(*mid)->mid);
+		smb2_add_credits_from_hdr(buf, server);
+		dequeue_mid(server, *mid, true);
+		rc = 0;
+		goto free_pages;
 	} else {
 		cifs_dbg(FYI, "mid found\n");
 		(*mid)->decrypted = true;
-- 
2.50.1 (Apple Git-155)

