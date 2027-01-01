Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798809930;
	b=LY5en4uEIuptcb+27PZRYFa6mstlrCnOmk34ejBGJr3+dckoqG6T6wmNrEZYoF9hiuTm
	 Tz3R5NEe7D/7bZ2aqnNkfgXFL7YMRPYBeI728I8y70HTAN9gb78bfo+YLLgqktNR/mNsD
	 8hOqzKlN4YRs7+4WIKMbR4UMmoldLRAalRYVY8Ai7pL+VIULvwI2e+QOTTrKOPF40NE1H
	 CCovStX6LoWU9GxPLnXzZ0QI5Sr0SdxkHjdPZYnNoNMZuJgbYdQpoVurBHxUNcnkBrdNY
	 pCqUTBThLmvAtlwZ3JbBag/Wf90A8rbUdd+V1tzjDEfMqHbPQ5Vd8YQTvRB/DjakCHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798809930;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mkBcHFnO3V2cwxFD5rdZaNsKGnTaMaF9J25+2nMrsxo=;
	b=l5jL5mq0tl02ktFZUepy5LrepV3Wh7Bgzbft6IYmyZsvoesXfFinq6sqiTzeXmRdByu4
	 G/FfQG6/8m7qqsUQK6Z6u6LR9sYS9HkDXmnygfkW8M240NEKthStFyYSVS4cw/k57HBwL
	 0Z1Ij0NphN4ig/Hrcu2qupiD82RlWt1ijk05NhN35bTq3ZKNprfjZ23KhR9b7TgtDqYh7
	 ciRyHgQfsScEfOtW77BKstwL+rtFDUfyUWRbtUESE6/Cc9CM/6+bRvj66qkPqhKlm40nD
	 FM3hujXSFE7A+sfGuZ7MP+E8yy50kZWE9R1XxYQJwP6vi86ZXwhvYhVQSQmgdavbV6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Al8t2SXA;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59FE8606A684
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 13:25:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59FE8606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Al8t2SXA
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4eff2ca98bdso5357801f8f.2
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 05:25:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798809929; x=1799414729; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mkBcHFnO3V2cwxFD5rdZaNsKGnTaMaF9J25+2nMrsxo=;
        b=Al8t2SXAsxeK3NErvcxkeQGA+CLY4sgYLUdCVUVcYEuMfq+NzJalvGtAI3qFu7fHmt
         OL6DKENykr6RFjx0O+yPh81Jjs+aPAVTeNiLbUKwsW3lp8bJhmUDmMeXTNt6/2LM5X74
         dILuWEDaE2Hkvu+CH6MStdk3zM2n6ZY057sOYG4qtL2F4Je/U9kp5LyqlBszqqK1h5EJ
         6KcO22+Yn73+TRQ2VdJMUsQuNH+h9bEm0JIONX/XzZXLhIwbHIJ45AjFjmPDbU3UvrJF
         5F4hiqCTaRuNXt0kmx3MHop49xwbgEEikjsJ6drfqkgdO0CP/a7pWOdA3QwuQZa8H70m
         mWlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798809929; x=1799414729;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mkBcHFnO3V2cwxFD5rdZaNsKGnTaMaF9J25+2nMrsxo=;
        b=BNNUjl1ZJhu9ixmnY3yzd1TeGbZeLAAwxyLZAQzwCO75ik2lEjwZI+rt/hiLy1HeQ2
         Lur9tpoV9JhEb/LNhOU5RcclbsbLaxBrzCwDNP2V6EaDReqkR5WJmmvypfry5CzLsjuS
         cB1xeAtZtr+bvd16Mk17r6gM/m5G/D77kfploSFf5JcvX3yic9MJJ/CbtEWFDdSv+NZg
         PmK0vnanvD7G9SpluhFarXiragkKDvlY+1dR9juTzGlfQxvAt2h/WV+mdmY/hkdZ2NP1
         d2O2gaHPzx5XuJPmyO6C6Ar5/oqaXYmafB7FOeqpLKlg61ehfMi/5M0hb5UEpWBzKRH2
         jDFg==
X-Forwarded-Encrypted: i=1; AL+hErEraaq3mm0m+UXzT4JwTJkwwCA57j87vZTKMqjFi4DrJbsotCbEbq1WUH9Kv6t6vGZAPU4iXK55xP0k8I0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHoQxK/aAIRjIZY43l/fZ5v/c5cXSOL/41AcH0hbw+oSpqm30VB
	5lKXckUxq+fJXyjxFJt5Wv76bMSN/DWbSUWYib8gQHsylOjFLm8I9RadIrOFew==
X-Gm-Gg: AZFdTZfPx7bmQWcWGaTPkGoeaRIb84OQ4+VCKDovRtvf45Vg5OK/z/3grHq83cUKLpY
	PvMqs1YhVYEtLK76lwdECH9K5QI3aCQHhMAt06hHPruV0yAk7oPncA40O5LVuoD8ZuYPk4pxYV8
	lNW3+DuIdxJhHLItRVNLs4jz1tsA26V2mal6oyYEHqO7qJkTrPfS2bRtmKqMnFROiyydGOL3xBY
	EMGlmpnqckGtLT/065Gq476Zudnj8HqHFTCcsnSbbkhclHuMpDCnGBH9gJCElJ4ZgZnk0rTBwa0
	CtubnC9KVRRMqY/ljtb3bERjHbJnUl6LBTPGfMPGMnoWDMLovAoacUvgbJ3MzkuY4kQeX/GkKjq
	pKgBAUr5OSeYIq9LGrcZ4RXUqb4So3PSDydiBcin9NQGzOgHTi3NeLYBzfDJe/NqDc0LAoxiIrU
	nIjwAR5WCAadvGkwrrCRNhIR3TkK/hbYgA0ys4KhOAwBZXM8DPJYXX2Tz0Fha/VqWKDU1mqkzm0
	XItPaqlctnrNUgbsp7ryP3u5KkSF3zCc9aQGk/nCrXrpKnoFSV0rpAaszAJaZajdypJHZy+3DH8
	zLFFiNJqWkdn+52I4gmNMGQSDeTTzSXpkWOhCGEHVb6Ypa+YOie2K7ydvTymtHFEi0yK/k5b4nz
	8chWYiYTJ0wdtDWCyJPHCFg==
X-Received: by 2002:a05:6000:188e:b0:4f1:5768:1422 with SMTP id ffacd0b85a97d-4f157681706mr37260865f8f.39.1798809928625;
        Fri, 01 Jan 2027 05:25:28 -0800 (PST)
Received: from ideapad-amd-linux ([178.99.251.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0e76c8086sm59104780f8f.55.2027.01.01.05.25.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 05:25:28 -0800 (PST)
From: Jacopo Labardi <jacopolabardi@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: marcel@holtmann.org,
	luiz.dentz@gmail.com,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH bluetooth-next v2 1/2] Bluetooth: hci_conn: Stop retrying exhausted eSCO settings
Date: Fri,  1 Jan 2027 14:23:39 +0100
Message-ID: <20270101132340.340272-2-jacopolabardi@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270101132340.340272-1-jacopolabardi@gmail.com>
References: <20270101132340.340272-1-jacopolabardi@gmail.com>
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

A controller may report Unsupported LMP Parameter Value for both
transparent eSCO settings. The synchronous connection complete handler
asks hci_setup_sync() for another setting and leaves the connection
pending if a retry was queued.

For enhanced setup we only discover that the list is exhausted inside
the queued work. No HCI command is sent and the destroy callback only
drops the reference. The waiting socket has to time out. Legacy setup
already returns false on exhaustion.

Check the number of attempts against the selected table before
queueing another enhanced setup. Return false on exhaustion so the
event handler completes the failed connection. Leave parameter
selection and the legacy setup path unchanged.

With vhci, reject T2 and T1 with completion status 0x20. A blocking
SCO connect with a two-second send timeout previously waited for that
timeout. It now fails with EOPNOTSUPP after the second completion, as
it does on the legacy path. This is reproducible with
BT_VOICE_TRANSPARENT and the standard mSBC settings.

On both bluetooth and bluetooth-next, 21 of 79 virtual controller
cases exceeded 1.15 seconds before the change and none did afterwards.

The change, virtual controller reproducer and changelog were
generated with automated assistance to investigate retry exhaustion
and compare both setup paths in QEMU.

Fixes: e07a06b4eb41 ("Bluetooth: Convert SCO configure_datapath to hci_sync")
Signed-off-by: Jacopo Labardi <jacopolabardi@gmail.com>
---
 net/bluetooth/hci_conn.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/net/bluetooth/hci_conn.c b/net/bluetooth/hci_conn.c
index 1556cc3a2..47bffb3b7 100644
--- a/net/bluetooth/hci_conn.c
+++ b/net/bluetooth/hci_conn.c
@@ -484,6 +484,21 @@ bool hci_setup_sync(struct hci_conn *conn, __u16 handle)
 	struct conn_handle_t *conn_handle;
 
 	if (enhanced_sync_conn_capable(conn->hdev)) {
+		unsigned int count;
+
+		/* Queuing work tells the caller to wait for another HCI
+		 * completion. There won't be one if the table is exhausted.
+		 */
+		if (conn->codec.id != BT_CODEC_CVSD)
+			count = ARRAY_SIZE(esco_param_msbc);
+		else if (conn->parent && lmp_esco_capable(conn->parent))
+			count = ARRAY_SIZE(esco_param_cvsd);
+		else
+			count = ARRAY_SIZE(sco_param_cvsd);
+
+		if (conn->attempt >= count)
+			return false;
+
 		conn_handle = kzalloc_obj(*conn_handle);
 
 		if (!conn_handle)
