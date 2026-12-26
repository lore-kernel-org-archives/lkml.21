Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798253519;
	b=TpQa/nTeKRHG8JW58xefdb5bg09Md8hikCiIFRlYmxQgcDXvXwGOIySfdQNeI/Li3Brj
	 Mf1v9d0qiXXe5Sy0G28T+6QIJCNJoPT6kn8T1+809yOgB+hGI7prp1lBUIpSWTKeUAMac
	 bJFofCqimSZCse5WehRr4vDjOUXVTi5CwWHFTx6J4TMP5Dov1FKRbfFlh7UJoljSGU5pN
	 e6bT7MRSTaPWoEdOXWqTqsl/H3z9R0tp7v41yNvaHpHGnmCp2lPEwU3iHo3q28a7cACQe
	 IUevoVuHZDOKXM0VMcaS4Wu8+XcLf4gnnTAvyp0dcSeKfuEimZpG4vmUGeAf1XU1Ntg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798253519;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=LREE4wQXFkZa5oL3T3dyXaz1p0uFBxDnkqFNSskqA8Q=;
	b=SLCIc2Mme7WllBFl01nwGquuti3Y4BlO67oJr7dEA1NM6QpY00jiCxSeIWI6sE8u+9GI
	 ztKPSy1HCJeBwbqkfUun3kVqLpG2EOGVzdbuCXpAzVdXKOTNnUgK95t/gQp411IW9Vt5B
	 xiBHpCTFyi6UMjCmYKtJwDCmbH7bEHIfM6PQMnKLGGViWVqtzdYtjCrdQNqFIcinm1D02
	 z79TqkEyN9xNCJdtZAEdlIJqigIAW1t1JzOj18k3ow8f64WEzAHwfv22KheNZMQWR0EL5
	 OeFUhr+oaT5oQwBFYCvpHrxUdwU9rOhWM1CGk+xcLKtf/Uo1xDIbmCIv3/57Xjffhtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vpOqMRQL;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87453606A31F
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 02:51:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87453606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vpOqMRQL
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38ab8092b33so6043703eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 18:51:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798253519; x=1798858319; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LREE4wQXFkZa5oL3T3dyXaz1p0uFBxDnkqFNSskqA8Q=;
        b=vpOqMRQLfSwRA/YFTeo5sOSozest/QqO5k8aBkQJBasYA6GzINRYkaOsVyNgvo3ngl
         yrOS5D1Z4mV+eik2ADdtoXEvNlw+nM33DOIC1PYDanqwRuec1cC/CevinHHEGqSVxjWV
         /1mdqr+/rNz7rEjwlxCcQaDUAGl4QhN/LXX2TAJMRjX8Jlh2CKRKTnXt+ZBNZDS54lsL
         tZAAmCKQQwftbiIVHW7efVnx6WGLF5h+0AhszJtGkbNW0/C9BeXnMy6QAm7lhJ9qAnFh
         zax7bcmob3cX54KVbw2K8+Ad4tHmpayWnPwF23NL8lNq9vh7JSjtR24WWHxh7SArHRDB
         O1mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798253519; x=1798858319;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LREE4wQXFkZa5oL3T3dyXaz1p0uFBxDnkqFNSskqA8Q=;
        b=YGeLFyi5ZOpuvIPzV6E68J45L14h3j4Uls/vAEwMOkSGH15/D8lDmKjHGtt5huZICe
         fYGdMSjycNB1IyR23bQ5vr0q+HvglNhLzf/CGC+tr7pFd3vDVEAVFF2HXyrNXyOeFLK5
         DH+VWUeaSsjEwvgMwKnpUP4nesrHendAnC+o/j7IqdWDK4iBzItKYmIE7xvQX3mbLdaH
         UVIfcsZg0X5/jvcyxvO1i+kaEOse+KKgZTIqnqpTqroh27/Mg9k119wISraXU6F+qYru
         n3il8x2dvLwQtKIa2kBtCBVWju0tbRppnAIDwveoME3jHR7mV85/fbUvmYKZIZJ7kQac
         AnfA==
X-Forwarded-Encrypted: i=1; AL+hErF+GkqXR2+9hqepfZnczgeSrposb0ChEux1Bmhw8DT1OAZHnpo20lcP9c2VuV413Sym+V0+XXnMY9DHGcw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHFCt72MBP32GhgvYDoX6iFwaEqCgmyYueZTJewSbAiTEsRQcq5
	JQw8eQ4P6TDZZwGlWc4hmX+AD/NBkboDhq65bfp5gq55wCv03LroKN0C
X-Gm-Gg: AZFdTZcMKgGUq4OdOQC9KHYkAr4prxWRMRcA1DWaJ/POnO16DqllPS4KWXRNZ//ziYO
	IuKDXGb2NFePWqSxgtQqAyqOVX0sidtFdllPzk2fS/s6vbdwtOgPXh+bcvS5L7yvPpJN1TING2a
	FWOLFpYi7eNkGdxg2ZoaOiLms3TFycCfX4A8fhOO7d6Ivu20PLhts10mUDqEywUvka+u05nF369
	AhH/30McUovBm978oWIZsHjWW7q6lcUKhCEr5xhx3o8dP6nFJvfEUoCz1L4Hr0rG/YMRHpnQE/n
	WUAOX1tawpSdXCYJZ9B+l18VqLHXttY2L7kPWeS9SRlIoE5dPDEydCGSZc7IMuhewmH2gRZpOdO
	JjSh2cc9jtBM5kFscEjExkhqg2GCdsiS5fQ9u7KlR4cARTjysnD8LvgpBmDqovMgujmy5m9zVKb
	ZkuqS9c1aGT1MkLO3+4L38Ymgp5ihUXY+mkl2C9xzcWlD6xHEoT8VoVdKwkKuG1wNTdhV6QEWFO
	I19XMhZyHamqUMeTYbnT9zxk59yKVZlLReKGFiiRb9O8BkkXEXSSQjhX0A1iM9lTnbyca4yUWGY
	pzuvqBAj7zfK9ztdqfxGr26yLQPmKmuCcS4d+a6xNZrPAFuT3BEGDwk=
X-Received: by 2002:a05:7300:5408:b0:387:3248:15d4 with SMTP id 5a478bee46e88-38b181e807bmr18589540eec.4.1798253518612;
        Fri, 25 Dec 2026 18:51:58 -0800 (PST)
Received: from [192.168.1.10] ([138.2.227.22])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d11f40658sm29193198eec.28.2026.12.25.18.51.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 18:51:58 -0800 (PST)
From: Taiqi Ding <yinshibai114@gmail.com>
To: Paulo Alcantara <pc@manguebit.org>, Namjae Jeon <linkinjeon@kernel.org>
Cc: Ronnie Sahlberg <ronniesahlberg@gmail.com>, Shyam Prasad N <sprasad@microsoft.com>, Tom Talpey <tom@talpey.com>, Bharath SM <bharathsm@microsoft.com>, linux-cifs@vger.kernel.org, samba-technical@lists.samba.org, linux-kernel@vger.kernel.org, syzbot+ee68e8ce9c27df02a299@syzkaller.appspotmail.com
Subject: [PATCH] smb: client: zero-initialize resp_iov in compound_send_recv()
Date: Sat, 26 Dec 2026 10:51:38 +0800
Message-ID: <179825349808.21532.13476267572433461306@gmail.com>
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

compound_send_recv() initializes resp_buf_type[i] to CIFS_NO_BUFFER at
entry, but leaves resp_iov[i] uninitialized unless a response is copied
out at the end of the function.

Callers such as SMB2_negotiate() declare struct kvec rsp_iov on the
stack without an initializer, assign rsp = rsp_iov.iov_base right after
cifs_send_recv(), and pass rsp to free_rsp_buf(resp_buftype, rsp) on
the error path.  When cifs_send_recv() fails early (for example, when
the server resets the TCP connection during negotiate), rsp holds an
uninitialized value and triggers a KMSAN uninit-value report at the
free_rsp_buf() call.

Zero-initialize resp_iov[i] alongside resp_buf_type[i] when resp_iov is
non-NULL so all callers observe deterministic NULL/0 values on error.

Fixes: da502f7df03d ("CIFS: Make SendReceive2() takes resp iov")
Reported-by: syzbot+ee68e8ce9c27df02a299@syzkaller.appspotmail.com
Closes: https://lore.kernel.org/all/6b2cad19.eb87b31e.378437.0018.GAE@google.com/
Signed-off-by: Taiqi Ding <yinshibai114@gmail.com>
---
AI assistance: Antigravity/Gemini assisted with root-cause analysis,
auditing compound_send_recv() callers, reproducing the KMSAN
uninit-value report in QEMU x86_64 with the syzbot C reproducer,
writing the fix and changelog, and verifying the patch before and
after the change.

 fs/smb/client/transport.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/fs/smb/client/transport.c b/fs/smb/client/transport.c
index ea1f4fe42..0b1ac1e0b 100644
--- a/fs/smb/client/transport.c
+++ b/fs/smb/client/transport.c
@@ -929,8 +929,13 @@ compound_send_recv(const unsigned int xid, struct cifs_ses *ses,
 
 	optype = flags & CIFS_OP_MASK;
 
-	for (i = 0; i < num_rqst; i++)
+	for (i = 0; i < num_rqst; i++) {
 		resp_buf_type[i] = CIFS_NO_BUFFER;  /* no response buf yet */
+		if (resp_iov) {
+			resp_iov[i].iov_base = NULL;
+			resp_iov[i].iov_len = 0;
+		}
+	}
 
 	if (!ses || !ses->server || !server) {
 		cifs_dbg(VFS, "Null session\n");

base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.47.3

