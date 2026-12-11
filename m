Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796993547;
	b=eCnGpJ5MK2p7b89XAjzi0Zfx96pjPMSABmLaNPPJ3HObei1nocq4Anr6xkRAnGt/Xjch
	 rXJXhZFrguz8Bk8JbnrkBV1jz+VD7VjiV/TT0d92o9y9TITAs8aRdgHjkP0oAkJwEDVHa
	 kfR1OmwYTMet1bOQ3XXM3MQZyFr4xRAEhSh/jojqCmPQIbhOx4mwE1JNG+j2CAHbNh47Y
	 nSRcus1eDvmVM4sWOqUIHA72W2q4r3Qg36kBzGwnoSJ+vA/fdx8v3ob11IiHKmBkdgEkJ
	 IxiZ0qLPb0UafEbBtjshg9L5kk7+FNG8RcjtomMj8zGpJ5aP29uQy5JHvrflveW/o8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796993547;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6ZSelyW/QrGgWCP656XkJkY9ZZTQdwxMriylLASoqYY=;
	b=tbLdYt/o0o6etaNydqAqTbLzQ0gORiCIMg0OIMTZtTv+b5ll6gUbzYdbmmW03TJm9ajC
	 q0gh8ETzuOdO9oMN2EMoA2lQAz1jjo9phlphBfQZPF8unUS54jWzFxXz1RfV4s0ULTdKx
	 SCHXy0gTcRR3zOC9AblC+TUBQYuJ0nEYRdE07IVvoLKJMt6ZVsSZr1TLIFGfVYbYCJqeI
	 SdD7syQx8qqYvQJoIvRFN6UAbl6pQfrjnOL7EL1qdkL2CT1jxM6FajGPeBCVl6yIsv+YF
	 qy+5H79XqLcMkLZi8mT5+3qFcTKQReU0ZPsdRVRDvcAQTBRZuJCiSUQST37rpeyJHfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nln8OgU+;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DC97606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 12:52:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DC97606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nln8OgU+
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-3282db206d3so1701769eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 04:52:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796993546; x=1797598346; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6ZSelyW/QrGgWCP656XkJkY9ZZTQdwxMriylLASoqYY=;
        b=Nln8OgU+A04oFQVKpXP4qlqClrWtxO2M/EDFWxxKFaLIwNUWH+9uDsf+mTgeQrC8Cr
         ac720NncE0visQuIzS6meRhZe9sgN1nPB3B11iF8p9bjC5tXgxfBmw63LGvyyQvYdRUQ
         FRQNBDTnNs5Z+KXacdrBfRtCjWy+F8HCIU+F2Yeu68H2YR8YzEHR2ho4ieHoLLvRxIHQ
         4hnE+HwpKlUusQpOlacvWZXBILNZAVlPNNgJ0ua36v72cLNLbdDAuAOAiVLtTJnhyIea
         Cg7aLM3YaWkGKoOSXpTuNhXZ2Pw6kjPEZa6/3snIBfugX0M3lTHW3IatyYUGku3Q+sqJ
         JpUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796993546; x=1797598346;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6ZSelyW/QrGgWCP656XkJkY9ZZTQdwxMriylLASoqYY=;
        b=uyIXMEVT3m17N1NcffsVnyanale9NL393dfhW3Ds19STVgad/sw8q7rhE4oji43VOM
         ElM3nMiOLFrlzjMeWFbX8Ly7GY80cr18T369kjbSa+SYYKumG5J8eQTSviMHC560hfyC
         hm3m6jypzzr+jkeENBH2cg/1Rdsu1hcLi1WXtgYAuE3u7qMnPLOPn7zgjT05tNH6aSJj
         YTc9x7L6ujMkgMQsvJnyDW8k5YyG7E5ARY4vN3YbEOXyTvcNDRkYrORwl8tBmt+Yz/Wi
         QE+qLew0o5BsmxmX55UkDekitoFala7A8ILuRVfpnVOF8oD6NYjTmoyf8H1Uhnkg4J4j
         r+0g==
X-Forwarded-Encrypted: i=1; AL+hErHKq5sj4dV3Tzq1SuNnu9tT2aG6I/+92FPhRlHuwRH9182iug1p5RTbpjvCOBm9MjMr53cz/QSivmGpDho=@vger.kernel.org
X-Gm-Message-State: AB4q+uFqNTpuWCJ+9kGwGFF3OGLqX7tiRJESusUFMi6h8x9G/Z2kSauT
	BnUR1MqkEmIQmp/IegGs6QLo8Sfw24sGuzMVZrftNL2u11a37BlFLW06
X-Gm-Gg: AZFdTZfGwXYyHtCVrXrTp6JCFFZyANIc7klbsYe5+87/Gz3/pw/q3F8C6ra9tVxU9Ww
	XQY25SNSzeKJ2Q9LU+lXF8tBx9nRwc7pqtABdG4A3g6NQ+9dDArxhQ75vlv2oUgR5L/YnOujZH/
	05dO3fs4LRNoEzUctaACc17Mn+Suf8lkzEDeCOg2POEYDCYEqPBLbvvCsPNUMboLsDDs4GqRnuv
	yIzjSZSGOGSw5kvDSzAjhKf/b9V5qVJsYOI7iqvzxyEiaknWXB3ee3kt4cCLOBKWmVSJcuEuVBk
	btSYB5bsKO5t0S80xdhbGSRZkGYQR0BDeTL1Ex6wQ3DRaX3kRT3LdV2U1YI9SAV3c9j8Ug62y9A
	VLMfuv7JC1zS0Cr8X4MjMMI3PDMpfN0P0b+WlUbMIIggUOKYwOB/KTNeY3w1Hqz7RUB/RnGbUZ1
	pdtAniNPcNpYj/xonizMggcW+D07AQ83b7eMUoh+UlTXZ07lr7/nyt+2pMRQxv6c9dxYPQuX34+
	o4Ky1P5FdLztLT+dkGKtP7nHQqywVhqY+2PD0qin6Bo+bi9m79IDw/BLy5zO6hN7Q8UAf0XPfzB
	Rubw0jQ0OP1cIVRBlTKiwvY49wS2Q6XUbwj1AT5qsHW3/F29bPvKklm1JsTky13Y5TfgpmxpCXW
	6Wz9I+Zv+EjyzQnjl/gjlqvE=
X-Received: by 2002:a05:7301:580b:b0:387:4c2a:ecf4 with SMTP id 5a478bee46e88-389e368c136mr2724362eec.41.1796993545411;
        Fri, 11 Dec 2026 04:52:25 -0800 (PST)
Received: from localhost.localdomain ([2804:7f0:b101:e75a:68b3:965b:6ae8:f2fd])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e77f760asm5460095eec.29.2026.12.11.04.52.23
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 04:52:24 -0800 (PST)
From: Joas Antonio dos Santos <joasantonio108@gmail.com>
To: linux-wireless@vger.kernel.org
Cc: jjohnson@kernel.org,
	Joas Antonio dos Santos <joasantonio108@gmail.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH] wifi: wil6210: validate TID from extended CID/TID events
Date: Fri, 11 Dec 2026 09:52:21 -0300
Message-Id: <20261211125221.14077-1-joasantonio108@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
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

Since firmware with more than 8 stations is supported, ADDBA request and
DELBA events may carry the CID and TID in separate u8 fields
(CIDXTID_EXTENDED_CID_TID) instead of the packed 4+4 bit cidxtid. The CID
is checked against max_assoc_sta, but the TID is used as is to index
sta->tid_rx[WIL_STA_TID_NUM]:

  wmi_evt_delba():
	r = sta->tid_rx[tid];
	sta->tid_rx[tid] = NULL;
	wil_tid_ampdu_rx_free(wil, r);

  wil_addba_rx_request():
	wil_tid_ampdu_rx_free(wil, sta->tid_rx[tid]);
	sta->tid_rx[tid] = r;

A TID of 16 or more makes these read a pointer from past the array (into
the following wil_sta_info fields or the next station), free it, and
then store NULL or a newly allocated reorder buffer there. A malfunctioning
or malicious firmware can thus corrupt memory and free an arbitrary
pointer.

Reject TIDs outside the tid_rx array in both paths.

Fixes: bf0353a67491 ("wil6210: support up to 20 stations in AP mode")
Cc: stable@vger.kernel.org
Signed-off-by: Joas Antonio dos Santos <joasantonio108@gmail.com>
---
 drivers/net/wireless/ath/wil6210/rx_reorder.c | 6 ++++++
 drivers/net/wireless/ath/wil6210/wmi.c        | 5 +++++
 2 files changed, 11 insertions(+)

diff --git a/drivers/net/wireless/ath/wil6210/rx_reorder.c b/drivers/net/wireless/ath/wil6210/rx_reorder.c
index 5841098ff8f98..963aeb14c975c 100644
--- a/drivers/net/wireless/ath/wil6210/rx_reorder.c
+++ b/drivers/net/wireless/ath/wil6210/rx_reorder.c
@@ -329,6 +329,12 @@ __acquires(&sta->tid_rx_lock) __releases(&sta->tid_rx_lock)
 		goto out;
 	}
 
+	if (tid >= WIL_STA_TID_NUM) {
+		wil_err(wil, "BACK: invalid TID %d\n", tid);
+		rc = -EINVAL;
+		goto out;
+	}
+
 	sta = &wil->sta[cid];
 	if (sta->status != wil_sta_connected) {
 		wil_err(wil, "BACK: CID %d not connected\n", cid);
diff --git a/drivers/net/wireless/ath/wil6210/wmi.c b/drivers/net/wireless/ath/wil6210/wmi.c
index 479b2418ca340..43c3970787dc1 100644
--- a/drivers/net/wireless/ath/wil6210/wmi.c
+++ b/drivers/net/wireless/ath/wil6210/wmi.c
@@ -1335,6 +1335,11 @@ __acquires(&sta->tid_rx_lock) __releases(&sta->tid_rx_lock)
 		return;
 	}
 
+	if (tid >= WIL_STA_TID_NUM) {
+		wil_err(wil, "DELBA: Invalid TID %d\n", tid);
+		return;
+	}
+
 	wil_dbg_wmi(wil, "DELBA MID %d CID %d TID %d from %s reason %d\n",
 		    vif->mid, cid, tid,
 		    evt->from_initiator ? "originator" : "recipient",
-- 
2.39.5 (Apple Git-154)

