Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798763009;
	b=SEVnwSV15fDyULg2oZ8eknKIZJO5g+qDK9Fasy/2bpQDuo7JiUAKvXo00rKuseKL8rMC
	 HCJjrSXKA5fStapHCOkn34s8l8muQ2Gt11sxZsZaQZAL+YgWvyRykw02peTiguND3T5R8
	 30QjYsz1WO9/4hVyQ0eOC6Uv4yCaYCLpNS5yYx4EDNk1YrM4+qsTO4X2HodubYiXD6+TJ
	 kbkzVEV+84hsOQVjc+djfPs/LK3k9iMCe9xYgNMbU199hSmHDTC/BoqfrWeETlYjKpXY/
	 8EMH6are/ivOv27b4MJ0aJGdh77nn9+jVoeLnCac8TRaJpAiD1Qz1w+h2emy1WPvwrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798763009;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=BPfjbhu5JmTm5sa1OETgspCkV9k6EmadtjwY+fRXjQs=;
	b=Lrv+S0FbdukgN3Cl/ck5i8/b4UBDHSZP7i9gWpnypa5H4zGOAbFG2X2rkK2iYYtvx7gz
	 Ctfn5m3e5ci/WTaafL6Git1tHWM5p4wX1Jw87byJa9XhyhK7pZmrW1O+8fayQ0DBM61ak
	 L+wZ8zMUKHBf9lcBwVqW3XjccsepHKK6kxVS4PXiRp6WCyun+crPylY5KkwDLUJ33WNpR
	 fsf0ajpX5guYoT0fyi0lI68PZoI7OjDmdDPBrsISCx3fidL/dXyCP3YTncStYYZDu7J/r
	 12aD1FwVBuZAh8OE2e0UtrCqyRgqu7VsnInCCMgD33Kfw+rp+0lzh3T6MDMU+lttF+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VFcVEWEy;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DBD8606A31F
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 00:23:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DBD8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VFcVEWEy
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4eff3b8cf92so4685771f8f.0
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 16:23:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798763007; x=1799367807; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=BPfjbhu5JmTm5sa1OETgspCkV9k6EmadtjwY+fRXjQs=;
        b=VFcVEWEyy64f6Z1yjqNTSfAICijh7YDM/apwIsnxdIQMQQ2Zt/JmRpSPy76JJ3FR4S
         z/Xl73ti4JKWgAgIefMotAXMu1ttChPZ0n6fzTW9cD6kE4xfU7LGDg4GIKeZUORqZG4D
         nb2dH7TG2e0LNHFNdZsKe4A5ELcKEhYDe/ShK8rbbKNE0y7xVPHPeZGNuXcNOYj9C3ch
         Ee2PKbaEbMPEE4Sp4UKfBYoGBeZeSPN2uukCNKlWcu3PPK3z8JkCY1QM5tcrM3u+0apO
         kxOp4mH4twCCBOX2k4E9mXzUzQCJmrtxQ+JVXOfnMeJpnlCOatXogLjrH3U60gMSowOi
         v52w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798763007; x=1799367807;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=BPfjbhu5JmTm5sa1OETgspCkV9k6EmadtjwY+fRXjQs=;
        b=K+Etnenyp/Ezq31M13P/ivRoeHV2ZX/pWNyG+vsD7++mZiuMfpXlImwIN9PRCpbJuy
         MJI9ocu1Ck+D+LLju14E3HwhDfoL4McAgP4PLOr+xHPqWgZN2QvWrcnuTvYBko9Iq3Q6
         xrirWdfghcKlaQUaOOTg6EN1gMswdEEaMfML+DLP7S8k91M9WGSRRzlGHUehlNLO92U3
         VeXwSGdXLjzMotCb2YEHyQLFNTULMwnVZZD0kOHBcahga4cA11tz2rvrSOPrebRnmjIN
         zY6H/D/v5St1cNbPWL221cXbRaKXxIRrBWzX1C+ydv6sz8MNgPwp8gpYM0uLOeud8qmU
         oxUg==
X-Forwarded-Encrypted: i=1; AL+hErFifuxLTbQrJCfcc1jUCmQp9rySDAXJwRmZdfMyPoJxoi1s3SAxXViPnHuaoZRL2CireVYRoTEnGA4RXCg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHILIeLN2+gyfxUdv1W9zeF6B1yoDjBVEB8GBa21aBTN4jmzulu
	pHEOR8LSMhRAlgLy28oyu57pVYZp3D5D1SWLvShpHZ2x7v3ek+uAndYl
X-Gm-Gg: AZFdTZfou1785fPiZhUCg7SZl0vwMxUVcIG3IQXtr40p5MHGOFqnr1p1taKbAnzab8F
	JBkHSHzJUg9VjVNYsoTFpWBo+xa9R2qXwG4b3i72Tc22ZUC1MM38NXpy+h2ndKc89GpGKEyXx18
	+MMCcMBcis0F9JHsJUe8L1s9Hrf5eZ89+MX95nTHr8VIqfP5sGOAF46CVe0zyHIjC+63fbJYfXM
	NHX+KLBfuDK9C01+uDZGaJ/IiGbxAjKA+PWIwhz81VYZtQpkpWqt5uukx7SSGO+wFRGVyvKPT0I
	d/2NQMQNGaDTSar9JNWD5YCvt0P2owHv93dSUGOIpWu14fOPXoZlmElUrx/OoXfpuI35Mkuyt7G
	mtquWSfcDmnJ7zL0u0MeG404wpyJ7/zJK8tqDtRcWRL6l6q2DOx0P0IvTLjCWexbpt3gZ9vKUk/
	rRibqKWLu23TcXHrr88XQZr8D7G0XEM6q7fkUgdg9QOLkOdGEqZbriRQNuRRYGuR4Ax2buajy7r
	GqUOMMV0psOPfIBdBXScjOUZrPsi45qjFawWifyMutlqc4okIlYa+eBp8b00jVV6CZqMGXPKDtH
	n/o+axulDAxGZ07uruaY/z2+fx4MWdxgehkD91ZJq2X/mGAzQRWbvI9bYA==
X-Received: by 2002:a05:6000:430e:b0:4ee:223e:c7eb with SMTP id ffacd0b85a97d-4effbcc6e93mr39698583f8f.23.1798763007465;
        Thu, 31 Dec 2026 16:23:27 -0800 (PST)
Received: from [192.168.0.13] ([24.133.120.15])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effb00e476sm58941724f8f.41.2026.12.31.16.23.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 16:23:27 -0800 (PST)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Date: Fri, 01 Jan 2027 03:23:20 +0300
Subject: [PATCH] smb: client: fail SMB1 writes that report more bytes than
 were sent
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20270101-smb1-write-overlarge-v1-1-f09de1c00fca@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXM0QqCQBCF4VeRuW5h1gLBV4ku3PGoI6YxYxaI7
 95Wlx+c8+/kMIVTXexk2NR1mTPiqSAZmrlH0DabSi4rjhyD31MML9MVYdlgU2N5c25FEncXBgv
 l68PQ6fuXvd7+9mcaIeu3RcfxAeXKHJ14AAAA
X-Change-ID: 20270101-smb1-write-overlarge-3dccb0f40e0c
To: Paulo Alcantara <pc@manguebit.org>, Namjae Jeon <linkinjeon@kernel.org>
Cc: Ronnie Sahlberg <ronniesahlberg@gmail.com>, 
 Shyam Prasad N <sprasad@microsoft.com>, Tom Talpey <tom@talpey.com>, 
 Bharath SM <bharathsm@microsoft.com>, linux-cifs@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798763006; l=2225;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=K9yxph3MvTBcnFxif1FS9AgwNnB+ki/uEby1gSKL6jY=;
 b=Wx8uQPRw8/HxTj+Lktxz5kOfKH49pqa9dXhRDjsGrhWoGzMaZtMYTc3/1DpN7SGPupduIv8NY
 omEU3xpGa0/ANOv6Xez5UIkPTzRKoJosmdgFFLSRx8LhOMeIWhqMma/
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519;
 pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=

cifs_writev_callback() masks the byte count of a WRITE response with
0xFFFF if it is larger than the request, for old OS/2 servers, and then
returns it as the result.  The count can still be larger than the
request after the mask, for example 0x8002 for a 5-byte write.

cifs_write_subrequest_terminated() uses that result to work out the end
of the write, so the remote file size and i_blocks, and for direct
writes the zero point, are moved past the data that was sent.  netfs then hits the "Subreq excess
write" WARN and clamps the result, but only after that.  A malicious or
broken SMB1 server can do this with any write.

Commit f834c81f108f ("smb: client: do not let the server grow a write
subrequest") fixed the same count in smb2_writev_callback().  Fail the
SMB1 write with -EIO in the same way.

Fixes: 3ee1a1fc3981 ("cifs: Cut over to using netfslib")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Orkun Emin Sarı <sariorkunemin@gmail.com>
---
Found by reading the code next to f834c81f108f; not reproduced. Low
impact: it needs CONFIG_CIFS_ALLOW_INSECURE_LEGACY and vers=1.0, and the
result is a WARN (a crash with panic_on_warn) and a wrong file size on
the client. I left out the stable tag for that reason.

Based on current mainline (f69035c81d). Build-tested with LLVM=1 W=1 on
x86_64 only.
---
 fs/smb/client/cifssmb.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/fs/smb/client/cifssmb.c b/fs/smb/client/cifssmb.c
index ecfd31b0f6..c726dfe284 100644
--- a/fs/smb/client/cifssmb.c
+++ b/fs/smb/client/cifssmb.c
@@ -1937,6 +1937,13 @@ cifs_writev_callback(struct TCP_Server_Info *server, struct mid_q_entry *mid)
 		if (written > wdata->subreq.len)
 			written &= 0xFFFF;
 
+		/* The server must not report more bytes than were sent. */
+		if (written > wdata->subreq.len) {
+			result = smb_EIO2(smb_eio_trace_write_overlarge,
+					  written, wdata->subreq.len);
+			break;
+		}
+
 		if (written < wdata->subreq.len) {
 			result = -ENOSPC;
 		} else {

---
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
change-id: 20270101-smb1-write-overlarge-3dccb0f40e0c

Best regards,
--  
Orkun Emin Sarı <sariorkunemin@gmail.com>

