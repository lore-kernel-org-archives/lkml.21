Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798048755;
	b=TXL8nGV32Tp94ETpUoBSiZdSz/MvRQ38jkBcK4/vvECzI3axQU6Jpg+xxLmw/W5vf1Sl
	 DeqiXOfqB/lkdRiYMASxN55SqNomAakQOh48H7cYDhes44y9kZQLbKuCP3JTxc0nsLmcv
	 eNbSCYZVG+NBok0NhM5F7n6cRLfSU9bi+J7fFoQsqU1eWwHGIunAJZizeSDEzwdVJoWuP
	 32DdXB2DnKDzWBw8podaz0SsNMbANEVQuLz2nTc/OSryqP1H5nWxNkRO+R/xsNvlabDIO
	 hfoFh4kjdTSyCjgf3xXULQNBFoeQu9h+iVuUeXLY5xSaj6EqOsHs4biIjm8AaAPIv/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798048755;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vJpaq4/7txfmEfaJeH9QXLspesLMamEEmah5LlVbswA=;
	b=ZxST/UFvQfV1FqnA/T+nNCS4r2UneD/xtnFqQRd14Ji5ux3hDOAQAecLTTmDERFo01oq
	 JUk9f52hZiuTRULqrmVtUt54K2rGfcG4lRb2pw1OnmKpsGtOTtqOT8nPsIVoeR3l7g/M6
	 YnkhRBoxI/F4thJc9TZHBtv6Tbn306MreZlz/3Ag5rCWTKQJKG8/7jd+ODhVBRVjm/ZjP
	 czFX6ec7ph4m2ZNe983lN3BWD4nwsA3ux3AvkMp96/7/Zi3nEGhYZydMqg8+v3jy/rtfV
	 L3TmOZoskLuNZie9zsIJT3q6vmiJWt2EGcFTwTjyRjQuWbK+U4cxI6Ftl8YC+n1zoNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Szsab668;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DE65606A337
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 17:59:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DE65606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Szsab668
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38abd922fc3so3321951eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 09:59:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798048754; x=1798653554; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vJpaq4/7txfmEfaJeH9QXLspesLMamEEmah5LlVbswA=;
        b=Szsab668WECbiUi0G4qA4AlK5rKkrQshSsUODZGn91uFJr62S/H/NYE4zd4/VG/sK8
         WOQuxgzklzXjVMiqjiQ1IZzzrlKDluLEqQrirpX/1O45JkH61f6Y4rdc5fX5QKHlpMTu
         GmBQISdXUUiSLiWWwGaZ+tKNNpsIRFzpVzPQnYWsUw82suOPbqEVujytiGKjR3lZOX0p
         WEMF1kjJ2onlnI+AymPdbwSkzzPESwMf8isM6z46UHQ/6PZeF9RJNS2j+EbnWGmEnrvj
         hBetEj0xelKHNebx3DHOY7u/PvZsHZoRwlFnxKAnkhkbGeSnPzwycf4+veHhV+gxA2xA
         lCpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798048754; x=1798653554;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vJpaq4/7txfmEfaJeH9QXLspesLMamEEmah5LlVbswA=;
        b=H57LAWnB/8kT1Nzsk1oNNxyisg8PX7tBzm8HA6JVaAoDZg8M+58UUGUPZ2VZCncieX
         PxUCcs1K0Co9rQZUV4nuLQiks7Dm0u/1UyMQAWNKZEAkc8Y2kWt1YuDd2lTwzgU+VheS
         aTPHg0OMVZ6nehpd4aKqucL0QmUX95QKn87QtzIlQEaLTqj7nmxb6PLGk7z8RYODVVAY
         uhHdvMA+9g1MPeRRVJfw+3VuJZp1QWgOAGgLq7162d6H83Z36APlxyScFXe9RudClCiB
         bWsSCTHKelHT7Pmx9u9qgsg2vwjSllQhhhColNCD9YyBLHP4RjzuFz08qdQar0UUGW+X
         PuXA==
X-Forwarded-Encrypted: i=1; AL+hErFgG3Jf9det9Ve5mugaZ8BCUiEVDK1IgpnmFcXKffiELJDC25lrjICUbtamFGCqESrALeGOcNCR27QJT3E=@vger.kernel.org
X-Gm-Message-State: AB4q+uFmg84zA4QAJ6Ed6i3/6pdPtPJ+jKnkcbZun01QAK48i9Wdz2c0
	piwrE3i1DegroiP4N4dj3UZBeJz/U+aWlNGMCFaebdGO9UQs6TLUoFfq
X-Gm-Gg: AZFdTZdJEn8+xSalkjJ93NAjHTBwxuyKFORJr2YE9yzyX0aPhhyJzd5KnnLApoz0ZKu
	MsrO18AQc5Bz0V9eQycwDtBHewF7NwwDJHMbMD5BS1eiwI2adF0HA+PNboKRNUmIyZQv7J+udvG
	f3twP+71SvaMIe1nbVA0iRznvfgfXXAbFRNa5Y8HW0VQjZODyuuneBR4mqiCvCLPEOoij4b4T2H
	e9Oswkn9+CsDcwKFS6ap7DHuZ6y6Hly1GtFJzAQqnP+q9LHTU8I/d1zCNsH+rnf+TeS0bvUj8Jy
	8tTiTLXiqc5R+XTPOT+xTHbFwJInerp+ES0E/so3r4hZElKLjCETOarx+9a+JU2ntbLQz+bDV27
	bB5R2XMA4/gQj4cl4ILbmaQ9g752WXef+7heAYW8xJtuyieJd3VG2fRThDbapfm/DzkWdX7VMyD
	7upw11bhGP9h09yEko8BDYCqGKASam9bEWC4ymQwXJNtUthE2Z7MnbzPeO7KEMqcEr6IpbRg2HZ
	pC/+CkibT7mvoEeJQ/h172NqUiu1cxUqOKjutlFEupjgvSOlMM67z49m70fOU82/f+zggg19iDv
	oRJBHUN9nFuru4YXvB+8r4MgKdmK5kLL1H+Kjnr857I4wl62SdukKF4qcsEcXTMQPlRur1mU3JL
	7K27HtShE5wxD41M=
X-Received: by 2002:a05:7300:4349:b0:38a:c775:11b8 with SMTP id 5a478bee46e88-38b278484cbmr8533065eec.7.1798048754268;
        Wed, 23 Dec 2026 09:59:14 -0800 (PST)
Received: from localhost.localdomain ([128.14.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3652besm45791550eec.19.2026.12.23.09.59.12
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 09:59:14 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
X-Google-Original-From: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
To: Paulo Alcantara <pc@manguebit.org>,
	Namjae Jeon <linkinjeon@kernel.org>,
	linux-cifs@vger.kernel.org
Cc: samba-technical@lists.samba.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] cifs: reject large encrypted READ response for sync mids
Date: Thu, 24 Dec 2026 01:59:10 +0800
Message-ID: <20261223175910.94103-1-zhuruofan.zrf@alibaba-inc.com>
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
and return an error to the waiter.  Keep other commands such as echo and
write on the existing handle_read_data() path, which rejects them
without invoking their callbacks with a NULL resp_buf.

Fixes: c42a6abe3012 ("CIFS: Add capability to decrypt big read responses")

Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
---
 fs/smb/client/smb2ops.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/fs/smb/client/smb2ops.c b/fs/smb/client/smb2ops.c
index 54f6d54..5f51fb0 100644
--- a/fs/smb/client/smb2ops.c
+++ b/fs/smb/client/smb2ops.c
@@ -5522,6 +5522,15 @@ receive_encrypted_read(struct TCP_Server_Info *server, struct mid_q_entry **mid,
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

