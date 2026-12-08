Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796695064;
	b=Yh/5jV+taxg5PLaI8mn3EJ+XES/LmMEb2++UczlXzuX+fTHtnrtEnQs7hSng7DuF9Hya
	 sriFYyQwYg6tnpmoXGJzb/FE2suXiN0BIKVrJg+wP/t/GskHuqk/U3sfJiyqMJmyO1iDt
	 BsUgtdbmHWO5NbTD8VzjboNWiUT5kUheYu683YPyGM47n1ddZ8eq8v4xgCN2p7WiXMis/
	 BxNEhRqdLTjWWLFqMRXwVQmoHlTM7rdI1Xjq2tCWS+Yl2g1hcbCMUPk3bL3XIh3himFQH
	 4EF9yQw/1rZU6TY+OWokZfyySjT1fsWoypcFU4H3tJry5ekxAoz7Rpkx0P1rnj+dbaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796695064;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=kR1oON+fIflNhMkBPCccGDBgWadd8E1dAJaoPi07oao=;
	b=j4beim0AQp5o7B9Ya7/RQV3Y/arCStx1x3Mg/1EwCh4LTPFnnM1SZKY1ppslzvpT193B
	 DfND3Nd6MxMjfBlsMVN6RVE79MhHdjoEWFN09QWi0rv7etXLs7C39u93gXeVfgRDd5wdq
	 yIZNcKv0uCKshXf/zPAkofv3bYsPB/2/o3p9kRkqu3S7cI0lekXHAQmadXoNFa5avcpg/
	 9PPSPjEw24TIlRYJ82uvpM20p7napq1z5oE+J02bp51PM7irEaBKjE760f6SOJ/TqWwVu
	 +JPJSGI1Y/jgX8DJYSR6TnhGKd0cjE6NXbWn0qbR7geIW2BX/YRsSfMAc2uKg5QMGWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=JjWocOaP;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 975C9606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 01:57:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 975C9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=JjWocOaP
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so4813271c88.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 17:57:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796695063; x=1797299863; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kR1oON+fIflNhMkBPCccGDBgWadd8E1dAJaoPi07oao=;
        b=JjWocOaPn8897+xPpno9Nt9EjHjmthcz6quaTwXXDfv4nNloCisbELQ7cU78Q434Lv
         +F9Sxze4bChTxs2TUMmOExE1qqIbkkup2FyCDV6B9jA9TLSczkDX+Jl/6cIGj0W8NsP8
         T/yGdLJNP7rQmfHko0P3wjzewehOMuK6Un50c=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796695063; x=1797299863;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kR1oON+fIflNhMkBPCccGDBgWadd8E1dAJaoPi07oao=;
        b=xzyCKVBoIAC8nZfBq+jIwYhT/kvajWhTBh1/HMr+A3cvq+SI5fETMi3GqMtIjjUmsb
         HXuKfiyJtePmXXXTP78awecjUUeNMpUjuu95YoajIxRq64OTERW6JOpwT7mkQT97hZUV
         WwI6WQZ1AWX/YYDFDkC+GXTzquiLVOJ5r+R2a0PaCzxfSNVGDJOwXoVu0dt4ZETlblM2
         dXrlTwXnL/CcPTNJZKxOvQZQTMKB5+St8F9lORKrZ3FnNxO09LJPhFzV3cmzAY2S2SOP
         t0thrQQTK8wnI6/HBSlB42m8qT6AgTIk4V5gBwgHL+B0ZxihPwEoMqxRXiUUsjwzqz2m
         3x4Q==
X-Gm-Message-State: APuU4Z+OhVhxDoF9lkoL/fk0lC/PbxCAljJRae84P5cgmS/aJI3xdi2H
	cg/b1ZoFWq8AiCFLyk9F1taQag6sx7bSyk2tm8xvslhEE9bRNrGDQ1Q2RG53ZcvotVOsx49QTLD
	J/WS8WQW2ow==
X-Gm-Gg: AZFdTZfnBg4zC6xkB5eE3ZetU9KglTPM0TnimOB7+yLbYWw1j7WuPIYjlhqWwWMTCWk
	a1fM/93FO1GlO7E18zLpAYJjwAWM+VslpXtXLBuXeEylYhl6GfH6HNk8zWVigdoTswzJSRwIaGF
	zyhxOWYO4fF8kivuNsWz2mpkKXLXpT+y228h4ATIcgfh5R+iv0CvYStvlZ9nEu6ew9oPIbU+qyw
	Bx/fBD67DmZ4kfkebtHVL7K/r0Nr9o9Sc6IvRxaN3wTbHPbZJHDUDyMT2cTXY2pMA1x7h9fjOub
	infHd700QcfJNKzV5qjStqQ4MTIR2wC2cgNuVAtH93IW/opPCCPmwqDhS2PAgbh62Uvw0XHp3Wr
	ihYwFNvRy4x8wmjSNK9GK9W2jacanWnEofcYmIsJ0gjuQFEcf6WbV8UUbJsulOyxsS8DasK0ky6
	n3Vp/Itl1aG3Zx7x4jkBEhnmdh7j9BxcVeteyjSkjfmSu0yPL2runVEKVklppb34dEiSbOKs1zf
	+hp8P03DL10P4BVeTJfvUnDpr6bm2Q5lW/LjboI2mj6UhFvjgRTTiBO2fyoTo4Rm/3I+/qJ3JVL
	lXpYYYtm6JBspi50hAmZBFbNp1U6OteE9NooIvnC5LBqqWtFPxWDgOpEKe93CqJTsbHXU4wuC3k
	iaESkUz9s5wcoscJG+rrPjBFS6YohAFTZV0jddb8lzQwFqFAp9QDS8SHpMSZRpPTx
X-Received: by 2002:a05:701b:450e:20b0:16c:3408:760b with SMTP id a92af1059eb24-1b5d71283abmr12228703c88.32.1796695062599;
        Mon, 07 Dec 2026 17:57:42 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d63d04e7sm40001302c88.1.2026.12.07.17.57.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 17:57:42 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
	ntfs3@lists.linux.dev
Cc: linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: [PATCH] fs/ntfs3: bound the client records copied from the restart area
Date: Tue,  8 Dec 2026 07:27:38 +0530
Message-Id: <20261208015738.3129989-1-piyus@iiitd.ac.in>
X-Mailer: git-send-email 2.34.1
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

When the restart area's client_off is not offsetof(struct RESTART_AREA,
clients), log_replay() copies ra_len - client_off bytes of client
records to ra->clients, 0x40 bytes into a buffer of log->restart_size
(the system page size minus ra_off) bytes.  is_rst_area_valid() bounds
ra_off + ra_len by the system page size, but with client_off below 0x40
the copy ends past the buffer.  Mounting a crafted image whose restart
area has client_off 0x10 and ra_len 4048:

  BUG: KASAN: slab-out-of-bounds in log_replay+0x205f/0x8c30
  Write of size 4032 at addr ffff88804e0b4040 by task hunt/9480
   log_replay (fs/ntfs3/fslog.c:4179)
   ntfs_loadlog_and_replay (fs/ntfs3/fsntfs.c:330)
   ntfs_fill_super (fs/ntfs3/super.c:1470)
  The buggy address is located 64 bytes inside of
   allocated 4048-byte region (log_replay, fs/ntfs3/fslog.c:4167)

On our 7.4-rc5 build FORTIFY_SOURCE caught it first ("memcpy: detected
buffer overflow: 4032 byte write of buffer size 3984") and hit BUG().

Fail the replay when the client records do not fit.

This was found with syzkaller driven by an AI agent; the fix and this
changelog were drafted with Claude Code and reviewed and tested by us.

Fixes: b46acd6a6a62 ("fs/ntfs3: Add NTFS journal")
Cc: stable@vger.kernel.org
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
---
Needs a crafted image.  Tested with KASAN on d70570cf8003 (fs/ntfs3 as in
mainline c3500c5ef648): 2 of 2 mounts hit this before (also with
linux-next's fslog.c), 0 of 3 after; the rw mount now fails with EINVAL.
The same image with ra_len 4000 (the copy just fits) behaves the same on
both kernels.  Reproducer available on request.

 fs/ntfs3/fslog.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/fs/ntfs3/fslog.c b/fs/ntfs3/fslog.c
index bb8d40bb5869..8241992cf77d 100644
--- a/fs/ntfs3/fslog.c
+++ b/fs/ntfs3/fslog.c
@@ -4175,6 +4175,13 @@ int log_replay(struct ntfs_inode *ni, bool *initialized)
 	if (t16 == offsetof(struct RESTART_AREA, clients)) {
 		memcpy(ra, ra2, log->ra_size);
 	} else {
+		/* The client records move to ra->clients, at offset 0x40. */
+		if (offsetof(struct RESTART_AREA, clients) +
+		    le16_to_cpu(ra2->ra_len) - t16 > log->restart_size) {
+			err = -EINVAL;
+			goto out;
+		}
+
 		memcpy(ra, ra2, offsetof(struct RESTART_AREA, clients));
 		memcpy(ra->clients, Add2Ptr(ra2, t16),
 		       le16_to_cpu(ra2->ra_len) - t16);
-- 
2.34.1

