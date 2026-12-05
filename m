Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796501671;
	b=pGYbmCAwQxMbVwPonPHLhnNGwJSKpLQRR9yF/8Rf+7yLmS1+dWdp+yn1upetomNCjXDT
	 0WT6Ufq4T7NFsIGTHCV2i9GSx21e0vBiNKDx/xeMYvo8eb9mF8CCCi15alQ/R1I4bVPin
	 sXc+wOyzCoVS9Fy4jimGVycwEAGWDakgOcQM2jQ/h5Po9hLbRSwFKvihAQudrKjCIUUAv
	 8oSel9SlocKb7/pYBcDlr5KvP7gBNJEMKwobLWL/x4fjfTumQuv1tUso6TZXwJm4zdqB4
	 +nWXDuDnU3Y0VgwUSCJrZXmkKOPiFZh089Q+sWUkSUUUxHCfS4KPSsZEapbuftNxjOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796501671;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hnEcfjMKlolnm7KroLKzUNx1hEiI4caD3NsfLbHZrMI=;
	b=RJEWtCiItOeyYThkvIYnHn166Tqkiz/KNkC36uv7TE+vZX7gnSTEpMBMaIbRykGJUjsC
	 F+B7vrcGdm7BPxV4Q5IAcpuFE2CQT2Lr1AE8H8MzHi+Vt+QogTUSB+O31iHpnw++bSJu1
	 1m4mV/2ZAX/fQdkmjBCJ14clG26xNf5CQSD9PRk3H2LLiKlZA6Qa4uwPS8VBUVDSGXBlp
	 1P1F+nYOBbWE211Z68HZFvA0ijzQavnAS2CDP3DYpdYDN4WeB15yX721BD4FGS2F4jCTP
	 dDZmpTrfwAU/TA27KjsxQvuqxd2o479suD1Yw7YH/ICkY6e+NtHQL5nG5WFauRiOzXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=B3XXgumy;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2735B606A32F
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 20:14:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2735B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=B3XXgumy
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-387486ad5abso3358065eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 12:14:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796501670; x=1797106470; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hnEcfjMKlolnm7KroLKzUNx1hEiI4caD3NsfLbHZrMI=;
        b=B3XXgumy4379zwtsv1qeejB0+KPOSe1lwEyYC1LH4lXLlqInxJay9KObeZ/Lte4FFj
         hm8IPd8B5PjffT/sxqEWqkth9tv4jkFf8VYy1URQAcQcixFCLEYwwim8PmmBn/+VaZLS
         mvF6LrfWuFv8N/3S3Snklt8Abl/80QKwzEnyM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796501670; x=1797106470;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hnEcfjMKlolnm7KroLKzUNx1hEiI4caD3NsfLbHZrMI=;
        b=mJ/Z1aIFJT1EKb2YF/Ssax5eQxqxZCXcNno3UizqWW8pTxnp0dRwzT8pVoCUm9aXA+
         Cca+HmdonjvYOJ41Bep1rA4j5RWUuLYjn3kFbv9v1DK+6BfjthTcZ7r0TkcW+NofasBD
         dBdDK3d3Fs0y4MYvR8naeJ2QEEBqSoqqiiB+Awev6qropYfgs/chU4Cgwng5efe4X/Tj
         XZJW/h6Ivuw1OrGpXHyGXVfAe+gJobvtreeoLfFOC627jRsn5nK6QzAJ+mlqcod6HxLd
         5E9YtqwpGtRO5UA8npN+XY4UVEqXKUN4Snss8TSh8FFs/acEqcirvEjt+wp5cXVcinfU
         MZIw==
X-Forwarded-Encrypted: i=1; AL+hErFFBZLWVfotkoWk3gv7tdKPocgxa2IAkU6bGM3PFgfJPajs5PkRfLt2i9fQyNk02c1v44mhMrJvzf5B5ZE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFuPiGNLy97kDvZrKfb5ZotxkOQkJwR1gC1pMHDEEMm/QL1g9MD
	Vyf7RUqpgp8y852GjYN9r7PnUkX3axkmfHb+SDVehn4fw106yX9ssAMisg+8ro9zTB4=
X-Gm-Gg: AZFdTZcJZr82e12GdvsFp2aqpxYdLRTD32gskZHkOxYu9eHE6sgToqrunwe61ILQ/vv
	+/PrMnMo/dHWOOYhZBErnxAOU4GsJV2gb8mEQ9Jr/sZg8fk5We0RYaHri/D2YUtF+qEzM/owT7Q
	cpMjTbFKktd3kyCmYBtizUziJhaB+VULhsLlbmcovHZ6GHrASutDFNSCLqmV+xLcv+/vIpvnr0o
	hEIKZ+wFTknBsRKZT1lMx0GySJcncJ1eLh9Z15mdFKscWKfMJHumCb8fKcO8tevOBeMQ72EKVrn
	II7PPJydOZkd1KqpIhTOR/bODfy+8iP7XH3TwfjRa2eE1HJtHOdP1g8k7mDyMsUcP2BMoTZLbbB
	Z7TZZKJnTCYTUxGnkNyAlaIQWI6ptJE2WoQK4n7/k8NXr9AGGapfL7Icd50IKOZpqDc9FuMI/rJ
	lx2mnjl6tfloG/OZC+NgarsTd5AtJmaWC/YvEvjNDKq3fzL9af0p5wW5Ce+ehWuOvn+C/IusNTF
	InkRk9cMQgDnwoD81dAT643mcVoOZ9Brgvc9UWVSk74a2FdNpaAdVplDz1UmNCBcsFhA0k4bJXH
	vQ/IQx45Q/EdAV9oGNCF1MglyTSl77wRg0CD5Ig5KbjWXQz1zzoz9G3ABBnlKFxQ2twLnAM1o5N
	xUL1Ejc8dG5g6npKRpGTuoZp1SyXTWq5AgerlwtzVqmppt9Wi/d1tujFNFduxbhkc
X-Received: by 2002:a05:7300:dd04:b0:385:cf42:9b98 with SMTP id 5a478bee46e88-387521f7d9cmr6078710eec.34.1796501670254;
        Sat, 05 Dec 2026 12:14:30 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e1c55sm20207440eec.16.2026.12.05.12.14.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 12:14:29 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: Paulo Alcantara <pc@manguebit.org>,
	Namjae Jeon <linkinjeon@kernel.org>,
	linux-cifs@vger.kernel.org
Cc: Ronnie Sahlberg <ronniesahlberg@gmail.com>,
	Shyam Prasad N <sprasad@microsoft.com>,
	Tom Talpey <tom@talpey.com>,
	Bharath SM <bharathsm@microsoft.com>,
	samba-technical@lists.samba.org,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: [PATCH] smb: client: check the data length in SMB2_set_info_init()
Date: Sun,  6 Dec 2026 01:44:24 +0530
Message-Id: <20261205201424.526865-1-piyus@iiitd.ac.in>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cifs-set-info-overflow.20261205@iiitd.ac.in>
References: <cifs-set-info-overflow.20261205@iiitd.ac.in>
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

SMB2_set_info_init() copies data[0] into the request buffer after the
fixed part of the request (offset 96) without comparing its length with
the buffer, a cifs_buf_get() one of CIFSMaxBufSize + MAX_SMB2_HDR_SIZE
bytes (16588 by default).  It has been so since the first caller with
data of a variable size, commit 366ed846df60 ("cifs: Use smb 2 - 3 and
cifsacl mount options setacl function"); commit f46ecbd97f50 ("cifs:
Fix slab-out-of-bounds in send_set_info() on SMB2 ACE setting") moved
SET_INFO from the small buffer to this one, without a bound.  Two
callers can pass more than it holds:

 - smb2_set_ea() builds a FILE_FULL_EA_INFORMATION of up to 16644 bytes
   for a setxattr() of a user.* attribute.  Its only limit is a check
   that adds the OutputBufferLength of the server's
   FILE_FULL_EA_INFORMATION response, as an int, to the size of the new
   EA; a server that answers 0xFFFFC180 makes the sum wrap, and a
   16384-byte value with a 250-character name is copied:

     BUG: KASAN: slab-out-of-bounds in SMB2_set_info_init (fs/smb/client/smb2pdu.c:6000)
     Write of size 16643 at addr ffff8880436b0060 by task poc/9452
      __asan_memcpy (mm/kasan/shadow.c:106)
      SMB2_set_info_init (fs/smb/client/smb2pdu.c:6000)
      smb2_set_ea (fs/smb/client/smb2ops.c:1329)
      cifs_xattr_set (fs/smb/client/xattr.c:156)
     The buggy address belongs to the object at ffff8880436b0000
      which belongs to the cache cifs_request of size 16588
     The buggy address is located 96 bytes inside of
      allocated 16588-byte region [ffff8880436b0000, ffff8880436b40cc)

 - set_smb2_acl() sends the security descriptor id_mode_to_cifs_acl()
   built for chmod() on a cifsacl or modefromsid mount: most of the
   server's ACEs plus up to five new ones, which can be longer than the
   buffer holds (a 16504-byte descriptor from the server made chmod()
   copy 16676 bytes).

Check the length where the copy is, as commit 33eae65c6f49 ("smb:
client: fix OOB in SMB2_query_info_init()") did for
SMB2_query_info_init(), and refuse data longer than CIFSMaxBufSize with
-E2BIG, which setxattr() and chmod() then return.  CIFSMaxBufSize
rather than the 16492 bytes that fit leaves room for the padding
smb2_set_next_command() writes into the buffer of an encrypted
compound, and is the limit setxattr() already puts on a security
descriptor (MAX_EA_VALUE_SIZE) and SendReceive() on SMB1; a descriptor
of up to 108 bytes more, which chmod() on SMB2 could send before, is
refused as well.  The other callers pass fixed-size information of a
few dozen bytes.  smb2_set_ea()'s check is left as it is: with this, a
negative OutputBufferLength can only let through an EA that fits.

We found this with a syzkaller-based fuzzing harness driven by an AI tool.

Fixes: 366ed846df60 ("cifs: Use smb 2 - 3 and cifsacl mount options setacl function")
Closes: https://lore.kernel.org/r/cifs-set-info-overflow.20261205@iiitd.ac.in/
Cc: stable@vger.kernel.org
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
---
Tested on ksmbd-for-next (d70570cf8003), whose fs/smb/client is the
same as mainline's, with KASAN; this patch was the only change between
the two builds.  The reproducer runs a minimal SMB 3.0 server on
loopback and mounts it:

  before   ea: the server answers the EA query with OutputBufferLength
           0xFFFFC180, setxattr(f, user.<250 x 'a'>, 16384 bytes): the
           report above in 3 of 3 boots; acl: cifsacl, a 16504-byte
           descriptor, chmod(f, 0640): a 16676-byte write in 3 of 3;
           the server receives both SET_INFOs, setxattr() and chmod()
           return 0
  after    no report in 6 boots (ea 3 times, acl 3 times); no
           SET_INFO is sent and setxattr() and chmod() fail with E2BIG
  both     the server reporting its real 16 bytes of EAs: setxattr()
           fails with ENOSPC; a 924-byte descriptor: chmod() returns 0
           and the server receives the 1096-byte descriptor

The patch applies to cifs-next (9b62aa64ed00) and mainline
(c3500c5ef648).

 fs/smb/client/smb2pdu.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/fs/smb/client/smb2pdu.c b/fs/smb/client/smb2pdu.c
index fd7499c79664..9ed88b034ad7 100644
--- a/fs/smb/client/smb2pdu.c
+++ b/fs/smb/client/smb2pdu.c
@@ -5982,6 +5982,14 @@ SMB2_set_info_init(struct cifs_tcon *tcon, struct TCP_Server_Info *server,
 	unsigned int i, total_len;
 	int rc;
 
+	/*
+	 * data[0] is copied into the request buffer, which holds
+	 * CIFSMaxBufSize bytes beyond the largest SMB2 header; the other
+	 * elements are sent from where they are.
+	 */
+	if (*size > CIFSMaxBufSize)
+		return -E2BIG;
+
 	rc = smb2_plain_req_init(SMB2_SET_INFO, tcon, server,
 				 (void **) &req, &total_len);
 	if (rc)
-- 
2.34.1

