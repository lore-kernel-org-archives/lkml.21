Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796950754;
	b=YqDQPjyriUphReqjGcu6SGAU96BMCBR15l+SsPni1/F8oHiRheZ8Fe0fo/D9B0tnrL7t
	 ItMTOscRtcPOe5TVwPiLTPN4lC/UcT05aBheIY+IHmHY1prXAwqQGdVnoxj0CjGSx9Tl8
	 ZzgBiYJOCExUqLzYf5LMtbzIfk7l2JbloOTelPLu7T9AJkHFNyiR3QJp81ItFp1JUWaoB
	 dis4RWXnsCbo7q0ZKKsJP5J9D0w6BhiXIQYVkr2pVW/Nv898XIpG+wroIuZVq4UnbShCb
	 aBF/eUi3XKwL0yCsBFXPFDu1i/+Cdutovjrhcb2oxw+lj22l6pSawpjsNLgaNLAL+uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796950754;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=No6EtTxtUtu2ZEZYkGDdw94nbYAdLGerFuOFe2pkfPs=;
	b=oHzF3JR0mRmAHEmRazIjE4rJ0A5UouJPo3L4Boxknfb8njpCiRmU+lAWl8SShVr2dbOx
	 dK/67cusTUaFdFr9mqtnt2EVFDc0c6tj4ummrJFsdFmdtc7w0HD2r13teXof7EEBlG1o1
	 lDgKjEdFLLmaWQiVoQ7Uev+Wxyv66BEYm5GPD/NFvutrun2yjgg5VyY4tLdpJv6v6YSAZ
	 OhwPRXAuSXLE1DgTP4rQVpZtuO9/rpKOT3DDy8NrQ0lsIb8AAjXUgo/A8j1k+f2Rs1ETF
	 xsUKVR3VgVB0BCWYhLeSmBSWsUSh3o0by56wFilJf7NIZIILipRSBpnJ4qnNvEhSWoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=peDqtUHN;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3744D606A33E
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 00:59:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3744D606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=peDqtUHN
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so945475c88.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:59:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796950753; x=1797555553; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=No6EtTxtUtu2ZEZYkGDdw94nbYAdLGerFuOFe2pkfPs=;
        b=peDqtUHNDDnvMAUXNeZvO3LbCUryCpGn480+S7useQ7zLE0cXKNoajAiCKDYeVBbk/
         BKraLWr+FK8H+5W4rLQK1sGJ6ZXU0beQrpX2vFr2jj97pxua271oEcvyNnvxChb97q+p
         ML1ocD7J3/zrfUTVToH6sR7X71d9Lgi6yyHnv849xm1h7oFSW9rfFWcKFIeYEIUbaBwX
         Yv/ue3Rzo3DhuGsGcsV1bXQ/jNoj9MwtbJLxIHZuAgslEdwtRqYJ7fZcM94nfZOBNRs2
         EschA9zV2g8Jqfier2oOM342d8I7kATOZ5RxEjXcjybJ1E6YbEUJThrWL7fxeFMFveCk
         vSzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796950753; x=1797555553;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=No6EtTxtUtu2ZEZYkGDdw94nbYAdLGerFuOFe2pkfPs=;
        b=Fp54R7VLNcDv/1RjybIESWOCFxDLAunWc5GUQ5SrRcwjbVpEURj0VPzE+d6BEsHJ6f
         ie/ZeHGidTQ8SyEMJPKVXLFmPlLexkvChdID2f3/qDqyMkmK5pD/xNH1Oeu/P4wEVIPg
         v5509XlVSR9LDhlvMkZBPE+afxVkB+mJvj6SsCI58DdZTWmwC6XwgqdU7iMbE7ExPKXH
         1/uMmGZYlO3G4E1w4a8aeArhla+lJg/VUDzswQaffC4yTvqRBWJLxMVdcni08LkUHg4s
         kbPkcSlHAXqg/2jMHyawCUOji5hOv0lCciPSNdcxwkSDwCrkeNZuuf12BagrqJYxktQB
         gcsw==
X-Forwarded-Encrypted: i=1; AL+hErFKKDB8+eo8zeeZZGV57JIUb1nw+b9CidvxdZnuH44atxZzen1U4NPFWGYc4nqrseXgnT9DaVSejXNHHAk=@vger.kernel.org
X-Gm-Message-State: APuU4Z9oGtLAp9lZN/z8Ygq0hzWLQ0TTH/hZ0IZK+Y9bm50xaC3fP3jV
	ecjL3H5Ht9MuXoQayUA7HXbH+0wM13Prr+xHv2suWlt9u8loynOQiQlx
X-Gm-Gg: AZFdTZdh4WH+ajrUh7yu2HTGooxCF3bmMJzfh+rkLDN/IpR779iNo0BE0gBZjj1B9h7
	litDyKqLXD3AjLWY80Hdo7aCRctOgKOKsj3Z6hIKqw970HzoH5c/nGRGorLKmqlU9U1KfgsDuz4
	KuKOO0ujUJv/bgECusZRN839H1ikcsOhrpB8uvq1+t2MskaShrGi9Tzn0UZPbLsB/mtGAwvkZmB
	1cD4Ox1kmrtQzgtcNitOJ3wPN8CRNzj3Em/jc6Oa2WHCPa2qIVbsqcbLOVCP+E/2Wou6cm2L841
	QAk0uiiOk/+XJcps+A/uoBN3gtEHc+cIF+XMb6mAviWTCzhKGoRZMjO9qOEdpnVXh5tyXOB3xJr
	2Q9/GoNOE03e4Bv4HISQyZKzAqwnPfU3qCeL5u77brkbJI7KaVDWsRzORAGm3VqLgiNR7Ikwd2x
	awHEFC6qOAvcsDK+J8IpZfTd/SLQNfOJXJXLXNStYtsoWiBpP3vT97BTAw2jxASbv3QmkgZdwVK
	IW/39jXtRChJBk9i7aIOeL34l/BKp50gJ4uiMMm/+kkrmLm9DPTgf1AiBI6UT95Al0+fPOkNPBY
	3cT/iBcqU43BcNTDIcXKt12oy33zForp5qjnck1qal6wFYz+BZXt4WdteZKEDAx0Jj4yPo2Icp7
	NLaGmL5TnuTKfwvMDbjTlQaEdxDSxojU=
X-Received: by 2002:a05:7023:e52:10b0:137:5b9d:cf87 with SMTP id a92af1059eb24-1b614c19e38mr1033347c88.0.1796950753316;
        Thu, 10 Dec 2026 16:59:13 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618c3c203sm99542c88.13.2026.12.10.16.59.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 16:59:13 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: "Pierre-Loup A . Griffais" <pgriffais@valvesoftware.com>,
	"Derek J . Clark" <derekjohn.clark@gmail.com>,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	stable@vger.kernel.org
Subject: [PATCH 2/6] HID: hid-lenovo-go-s: Mark an orphan reply only when the wait expired
Date: Thu, 10 Dec 2026 16:59:04 -0800
Message-ID: <20261211005908.1162868-3-derekjohn.clark@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211005908.1162868-1-derekjohn.clark@gmail.com>
References: <20261211005908.1162868-1-derekjohn.clark@gmail.com>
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

mcu_property_out() marks an orphan reply whenever the command returns an
error. A reply that arrives with an error status from the MCU has
already been consumed. Marking it as an orphan makes the next command
wait 25 ms for a reply that will never arrive.

Mark an orphan only when the wait expired or was interrupted. That is
the case where a reply can still land after the completion has been
reinitialised.

Fixes: 6224755416e627badf69b330afec9ac6b85e5098 ("HID: hid-lenovo-go-s: Bound stale reply window before reusing send_cmd_complete")
Cc: stable@vger.kernel.org
Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/hid/hid-lenovo-go-s.c | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/drivers/hid/hid-lenovo-go-s.c b/drivers/hid/hid-lenovo-go-s.c
index c33cdf71926d..8363ad726633 100644
--- a/drivers/hid/hid-lenovo-go-s.c
+++ b/drivers/hid/hid-lenovo-go-s.c
@@ -463,6 +463,7 @@ static int mcu_property_out(struct hid_device *hdev, u8 command, u8 index,
 	unsigned char *dmabuf __free(kfree) = NULL;
 	u8 header[] = { command, index };
 	size_t header_size = ARRAY_SIZE(header);
+	long t_remaining;
 	int timeout, ret;
 
 	if (!drvdata)
@@ -506,14 +507,15 @@ static int mcu_property_out(struct hid_device *hdev, u8 command, u8 index,
 
 	/* PL_TEST commands can take longer because they go out to another device */
 	timeout = (command == GET_PL_TEST) ? 200 : 5;
-	ret = wait_for_completion_interruptible_timeout(&drvdata->send_cmd_complete,
-							msecs_to_jiffies(timeout));
-	ret = ret > 0 ? drvdata->cmd_status : ret ?: -EBUSY;
+	t_remaining = wait_for_completion_interruptible_timeout(&drvdata->send_cmd_complete,
+								msecs_to_jiffies(timeout));
+	if (t_remaining > 0)
+		return drvdata->cmd_status;
 
-	if (ret)
-		drvdata->orphan_ack_pending = true;
+	/* A reply to this command may still be in flight. */
+	drvdata->orphan_ack_pending = true;
 
-	return ret;
+	return t_remaining ?: -EBUSY;
 }
 
 static ssize_t gamepad_property_store(struct device *dev,
-- 
2.56.1

