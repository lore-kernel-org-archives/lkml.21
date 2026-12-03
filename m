Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796302288;
	b=FgxyPsrR5Wedj+nzG2uw+2pvBMVZA757Vs2Zd3k4Vx0B893EVIP2Ch94hr0xv2uaPO3/
	 3MHBsShi3daD2GjsMoBx9YAeHfhc3dkAymAqfel++Sdx3sehqP+CAkmF021XfXT6AK+nb
	 lyMhkbshnLQSULGRZ+Ni4TgyRUqbFnIgn2/FVIbYpxYqowS0pp0FCcwdcAQDP6vEC3oOK
	 ZYJthyzrEPfJOhdFNENOwSsU+PkU1wm7wKaF7P4HiE14jm+4s4m3tZQ5aiSFivvQEU4aZ
	 a6+t1rRrnrsMXJIxzBSuC9ajpSIHdgyUJPIt1tIu3ySXof2yDRuyubqOl9+bHtwy3Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796302288;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FAPXjYvraGHKIqrvvBIRv5B3odhK+DGpR2mOwTLQkwQ=;
	b=o/8mz+HkdKVasUQfvjTZajMzc6auvPs96hVoWviz5lRD8XM8XEpc5pCGhFxkCpC/cumo
	 9DgkXftrI1JZrOP8Icf8bwYPs925O3FIVZS0zUDR85KnRROESe6TVSjomnKEpeMEK1/Wg
	 MuXV649fmR2LkhdQEjMnqvrez0ZkkSSDuzRZzcCVyuAhdZCEaqcgUH7miRpqsYjyaHlHA
	 zAjtvVyjI2mLUVDNLP0XM491MrVUyHsJ9whBvLmfVkEsCrURvVJp+XB5OrRu8umIgiwi4
	 NvxU5cavAywee4xc8inMjUh23EobDykWaVcTHS0QFaDgSzMWaz0iATio83SAckem1BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L2QHMZRR;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE3A1606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 12:51:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE3A1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L2QHMZRR
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4a5177d78c7so148248255e9.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 04:51:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796302286; x=1796907086; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FAPXjYvraGHKIqrvvBIRv5B3odhK+DGpR2mOwTLQkwQ=;
        b=L2QHMZRRYFS5RezxvU3Ib3G+75efZPy0A19D0bHj8TDIStEZYQMTZlCFezcrB5QrOF
         U3Da0hQ4vvEncdmgK42Ccy7y/4GX/5C1ICElyWR7PLrs1YXtrE3CzAxoCuxnNIR40cFd
         0E6wEC6/MTDGYFcAUxNfkqfeMLzam7HFGpruQzjgGbXZEhy9ePJSNV09n0XCKTBUc2Wy
         A5rtR8FXSvATC3KwgOBLfOP39Hwxivbdsq3k3+plYZS1rW3HJfnhyky86W2snah7F//p
         KbRA+mBmjynd22+pDqiqFllwQqwrNTv28OUY7o/PwYxZxA7GqZZbo85//d4EOA44odhX
         LRjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796302286; x=1796907086;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FAPXjYvraGHKIqrvvBIRv5B3odhK+DGpR2mOwTLQkwQ=;
        b=lRjsYd2v8+iwfUl/SWDxfOpnRIDHzXAnEMxRG/8vdDDvR4L6K57cXL8CmxAFCjiJq9
         7qOP3vUxUy9TFj9EwgO9ez7yZYrZP7EcPxZ1o3pRPk1zve16G79AzvmdmrpvlcOnCXuL
         G3Ij2Kobw0rblgLXTU80m3pu116YLm/yEuOOnFnr70HfzZ5sYJ5IzM2KWP47bwC+72GU
         V+MAQBZsRpXOaJJLH8GZ+mH7Q1Db7nF/fEI2Qado/2sO7KmH1XTDlHKtBpgEbNyKzH8a
         aDklfp/wXbwzSKDYyNadHr383OpPWFPsBLC3ukajsA5a3rWJu7d2dB5q3pPGYFQG8oat
         D6rw==
X-Forwarded-Encrypted: i=1; AL+hErFBAhW5rEvNoaufKWvGSrp/i9w7hZDPzIwam7GuMqxO48jH9kYDxGMKs8+Uy3LRibvPbpZha2giIsxeYnM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8cHgYcEigv3KepmGgC5UEcESV9FKoRhraVZ6lMeowO3elCB7E7
	6bB+ROe+uAlKEnr9B0i/+zArQZ41z6UnuL/a3qbuFbOGi3xUSDkXMg4R
X-Gm-Gg: AZFdTZfEDt/OaEWJnu1g16v4CnDC/wu9fDTTXTRuqxXkSMsLdM75S7Q50JKWcAqShhb
	GilRE6ri3xdoa8CRMlE4YbgrAtsseACmQRwMxMeLtis6Q/j4RbLJ05hVYY7f3IU8ovmkRcD7Rw6
	96g7kyC93oaOCv82HEHH03rd17pNOGHYj7JDTP2oCFwFhvyi+HfhS4g4X7khhFMBBsEK9OHoSOb
	cmkIxEMrJYwbHqDvUfbuHVES7jJpin+KLEhLM4r/O0FqHKqv9mYFsS8I+29qdBzy/Q+7UWz/47k
	lEn/LltvH/E0YrTIi2LFJfvb+89I4kZRgZJvdUMcXb/hckc785vVD5oeoOutLlrZ03k2Hx/EhbN
	RchstdtiC3nB8zqlgq1+DJ3kXPs0oHM8dl1Vttv+kMVFn4x48YgoAUL4LMKtZv51MRM2gQ4Yhzc
	Rx8NrrQ89zG/7lywLNPJCziPQt9c8YvSh5esPA79W9hIJ6nB5uah2yRkaB0apKyWtJpRKlKa+kH
	cQ3j+OMXpP4mlk8acp4h9WOML7Me+mxwP95QypYzZJDpu3nN7H0aT8PJz7Gucv/ofmhYO0SgHPx
	m2oUItdeGulnJeWXjR9YlDZn0gbbwuLBl7RJXjYNtD8VvBiQBk88/64xCuctwzWzhcQk3ZqeAj4
	UBdLgbNdSRjhOlavYvQ==
X-Received: by 2002:a05:600c:5306:b0:4b7:6aac:7406 with SMTP id 5b1f17b1804b1-4bb887ca0bamr763659305e9.3.1796302286321;
        Thu, 03 Dec 2026 04:51:26 -0800 (PST)
Received: from ahmad-HP-ZBook-17-G3 ([185.224.3.16])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00792c9sm76430275e9.3.2026.12.03.04.51.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 04:51:25 -0800 (PST)
From: ahmad baghereslami <ahmad.b1995@gmail.com>
To: dmitry.torokhov@gmail.com
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	ahmad baghereslami <ahmad.b1995@gmail.com>
Subject: [PATCH 2/2] Input: synaptics - enable SMBus for HP ZBook 17 G3
Date: Thu,  3 Dec 2026 16:20:45 +0330
Message-ID: <223fcc5db06a1f50833790b60f7715024c94f75c.1796302238.git.ahmad.b1995@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796302238.git.ahmad.b1995@gmail.com>
References: <cover.1796302238.git.ahmad.b1995@gmail.com>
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

The touchpad on the HP ZBook 17 G3 (PNP: SYN3040 SYN0100 SYN0002
PNP0f13, board id 2706, fw id 2017334) reports that it supports
InterTouch, and the kernel suggests reporting it:

  psmouse serio3: synaptics: Your touchpad (PNP: SYN3040 SYN0100 SYN0002
  PNP0f13) says it can support a different bus. If i2c-hid and hid-rmi
  are not used, you might want to try setting psmouse.synaptics_intertouch
  to 1 and report this to linux-input@vger.kernel.org.

With psmouse.synaptics_intertouch=1 it binds over SMBus as
"Synaptics TM2706-002" through rmi4_smbus (i2c-i801). Pointer motion,
tapping, the physical buttons, two-finger scrolling and the pointing stick
with its three buttons all work, as they do over PS/2, and the LED in
the top left corner of the touchpad is available through rmi_f30.

Over SMBus the touchpad's reports no longer pass through the embedded
controller, which turns the keyboard backlight back on when it sees PS/2
input after the backlight timed out; touching the touchpad no longer
does that, typing still does.

Add its PNP ID to smbus_pnp_ids so it uses SMBus by default.

Tested on an HP ZBook 17 G3 (BIOS N81 01.62) with Ubuntu's 7.0.0 kernel and
psmouse.synaptics_intertouch=1.

Assisted-by: LLM
Signed-off-by: ahmad baghereslami <ahmad.b1995@gmail.com>
---
 drivers/input/mouse/synaptics.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/input/mouse/synaptics.c b/drivers/input/mouse/synaptics.c
index b007e642e..62765222a 100644
--- a/drivers/input/mouse/synaptics.c
+++ b/drivers/input/mouse/synaptics.c
@@ -198,6 +198,7 @@ static const char * const smbus_pnp_ids[] = {
 	"SYN1221", /* TUXEDO InfinityBook Pro 14 v5 */
 	"SYN3003", /* HP EliteBook 850 G1 */
 	"SYN3015", /* HP EliteBook 840 G2 */
+	"SYN3040", /* HP ZBook 17 G3 */
 	"SYN3052", /* HP EliteBook 840 G4 */
 	"SYN3221", /* HP 15-ay000 */
 	"SYN323d", /* HP Spectre X360 13-w013dx */
-- 
2.53.0

