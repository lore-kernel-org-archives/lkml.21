Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796017373;
	b=NibWrxuaa2fjxNszcH7kFeltf0XmQM+SM/okhKgPqSFHyhLMX0O4TqM6PY6Sl8mEo06q
	 QBR3dzWd0DjccqjC4Noixvp1jwIUG3j8v2DpI3/afpXiWaAzZmGAfY4fVFuynSWi17s9u
	 iQAFz6MUacWlsoersvfVzs9tCZzmBBsqpAHGPbKVf7bozZJp7lF0ss5XylgZH4OseCEpg
	 0y8srILs+UkASKxTYYvJx6QZa+tEyxxICqQvsRLpweWd/GV56r1WTZceixWrsXng1Vb/P
	 mnVdRCCE5peq4nCLvehKeJ6u7gyQVyU2AH3IZUKcLdYWEYo+5Kk4MljJ7Hsu2eJQq9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796017373;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3d4cDEZXwAB4RQ6dP5vkVqzD2NuLeZOdWB614fLuigM=;
	b=vc3gOGIUUXNdZdOZ0pHxK3BQYLSZZ1s90lb4RKi+D1Kf3dvusH6D2aGjrMXATMq4VJ67
	 m+Rr7PvfURd/freW/jJHPtjMIdyrW5W8XJf9B7XypGC0ds4Neahlg8YOujqnF491eR7v3
	 SSZATq7H1PIsk7xpjIcZUi9wxmdFtuOXSF4Tqksh3OXVT2Mm9YaCHVU7r06WLOT9lofjQ
	 4Q/l8CyamHKcbDkNfqXwr/8h2Xlgkm3Oucg8Zca6YenkR90BJEud0HyTwNNEU8E/iLhph
	 U5naTYILGYQHaG88LTo1fxiOzKrjxzKYLn1E4XvBwX15d2QILXLVTi2PILdeoFQP20Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xSFGSCwr;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41641606A335
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 05:42:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41641606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xSFGSCwr
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-cdb75699c7cso3797637a12.2
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 21:42:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796017373; x=1796622173; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3d4cDEZXwAB4RQ6dP5vkVqzD2NuLeZOdWB614fLuigM=;
        b=xSFGSCwrROcMQT1Jpf93U4vOa7pZmD1Y3Pp4RvbYL6lVlQbewiW9r4AAxyJEkPrBQT
         h2Qgnzo4/usDVrmqK/6ROHJbQ4KK38WphH6LaU+CEI4ecdb+3IxMT+VG2toFiiGg4RSu
         Z2kpekxAOaF2Joa9gSgT761OJb3you2zOvnaWpkqhK7vVdVSIn/7lElx1YuGGWuPnpGb
         9+rGQEfSDA0t6Muw6VwwrzgcqzS60GoO8/oOxzMdUve0+2nF1vTllR1hIVPfKAxKMgrJ
         6i7jp5q/5rqFugiVsAyZGOfr3w777ewwcqcr3QlqBSiMtDlNQjTxqk5J0oWGDNIUdgP7
         z7tA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796017373; x=1796622173;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3d4cDEZXwAB4RQ6dP5vkVqzD2NuLeZOdWB614fLuigM=;
        b=m+ANnT1A5qIMDsVBFHL1eqyisYn/d+63sVgrq9Vdqo8/GFbUCaRy6cpxnRyroVTM8T
         7J9Kqf+YwhUp1tcdqcyPWsO06AUDZIhyjJ7svuHInlHj1JPYjXM6QtH7aBBhWwCUTlnO
         fxe74m2dce/wCFk+/7yrA1MmEv10aw9j19v6YZfOgmc728MuAJ1mhiUC73NnK9VhW5Hk
         Ova5OjLfZ1WjD3JkzprOBUdhY7eKpZAQMbQc5U+YYjQnczAuxJIMpDng7KcAwYirhOOq
         TITISyziXrgc4ksi62oeqjL/jwSYVTzoyhvWspsyBnTzDDE9hnp1rzRnFl/uucZk0n8O
         EleA==
X-Forwarded-Encrypted: i=1; AL+hErHm93I2x3J8lwXrO/m23Nd9S6CmcsCCe/FZoYoOrKn0r4LUyPqhRei1UJb9/pCZtjRG4s60/Ztlgygowk8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+4eYctzkydCuWbxsdM202sZlIcCRio0+oKkqXEaAB4NPEAjJRw
	VdRPKorF3c9rDA7XtRpne3V+6Ghl52I/s0Au0e0afYgNe09JK9LMwAyk
X-Gm-Gg: AZFdTZeVj4XPTsaO1+ZUDbWjhMkV97H/8Uc/J5xMPoy+MI33lrFwwCPHU4jruFOEPVd
	qEsEPareR/ayNZCouVDR26RN9XSpge/s43lI7y3UHmTmmmKXlAMayVgmD/A83AZdsgf7ocOHBe7
	PNSDZ2qDBY8nt5xbpAJaHBVVFXG91o6toqgsMv4jWIva0pd3qvxNkfZuahAGLh4khmgmkfru5Im
	oXdgJZHLaexbG5agbk9IH1E09Fj5Nlbf5hhfsVKGoHFl7ggWMvWRQyksm6htsEqLrldSiiqdH8E
	rnRRq1kNXM/+5kn0ThCZAKchCPukv2BaYSB3eaZT/AXTvaVYiylN05/+QMSdDRwt/QLjg/U6i2J
	fI7/cH3yzr4/iB6FQ1KyU/W9BXr3orlhNql+3zhAwG7QXMR0c2ioz2P8FUPMp1oh1iPZt/6ssCB
	9sEOixu/TsXJtLWQbEF3lBKTn4Us0Ag6mMg/2Onz0QHtIRhJrt1mOj4AsA47jJ3+XcER24tpo0V
	pUFb2//sSezQZWZTTG2Nd4gudBBuaZVvf8WspQLGyOZTyWa22sf6UQ0ECpeyokd5Avk2jkMnDLA
	l4Uqdd25hvBCcetX8KKh2BDPhFTSplbcCavpgY8WFggjvS201z/Smdi55lZk+fbnRhQNS5oIN/5
	8zMgFC3RGdE9KOBGYtdsmWTxz61hyD3uvbRz56A==
X-Received: by 2002:a17:90b:4490:b0:3ae:a531:4e73 with SMTP id 98e67ed59e1d1-3b41c7b606cmr32937409a91.7.1796017372166;
        Sun, 29 Nov 2026 21:42:52 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:ba7e:5b43:81b2:edf])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405d63728sm57059306a91.8.2026.11.29.21.42.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 21:42:51 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: linux-input@vger.kernel.org
Cc: Lee Jones <lee@kernel.org>,
	Vojtech Pavlik <vojtech@ucw.cz>,
	Guanglei Zhu <zhugl3@xiaopeng.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/8] Input: adi - bound two-stream packet merge in adi_move_bits()
Date: Sun, 29 Nov 2026 21:42:39 -0800
Message-ID: <20261130054245.2215181-3-dmitry.torokhov@gmail.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
In-Reply-To: <20261130054245.2215181-1-dmitry.torokhov@gmail.com>
References: <20261130054245.2215181-1-dmitry.torokhov@gmail.com>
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

In two-stream mode, adi_move_bits() merges the second stream's samples
into the primary stream's data buffer at an offset derived from the
expected packet length, without validating either the length or the
resulting buffer indices and combined sample count. A zero length from
the raw header or an uninitialized primary stream produces an invalid
shift and offset, while overly large offsets or stream lengths write
past the end of the primary buffer into adjacent port state and allow
subsequent bit reads to overrun the buffer.

Reject non-positive lengths before computing the merge offset, and
reject any merge whose combined sample count or destination offset
would reach or exceed the buffer size. Invalidate both streams on
rejection so unmerged half-streams are not decoded as standalone
packets.

Reported-by: Guanglei Zhu <zhugl3@xiaopeng.com>
Link: https://lore.kernel.org/r/20261103111714.472080-1-zhugl3@xiaopeng.com
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/input/joystick/adi.c | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/drivers/input/joystick/adi.c b/drivers/input/joystick/adi.c
index 43c2e60fcb1c..3e34210de4ed 100644
--- a/drivers/input/joystick/adi.c
+++ b/drivers/input/joystick/adi.c
@@ -162,7 +162,7 @@ static void adi_read_packet(struct adi_port *port)
 
 static void adi_move_bits(struct adi_port *port, int length)
 {
-	int i;
+	int i, offset;
 	struct adi *adi = port->adi;
 
 	adi[0].idx = adi[1].idx = 0;
@@ -170,11 +170,24 @@ static void adi_move_bits(struct adi_port *port, int length)
 	if (adi[0].ret <= 0 || adi[1].ret <= 0) return;
 	if (adi[0].data[0] & 0x20 || ~adi[1].data[0] & 0x20) return;
 
+	if (length <= 0)
+		goto err_out;
+
+	offset = ((length - 1) >> 1) + 1;
+	if (adi[0].ret + adi[1].ret >= ADI_MAX_LENGTH ||
+	    offset + adi[1].ret >= ADI_MAX_LENGTH)
+		goto err_out;
+
 	for (i = 1; i <= adi[1].ret; i++)
-		adi[0].data[((length - 1) >> 1) + i + 1] = adi[1].data[i];
+		adi[0].data[offset + i] = adi[1].data[i];
 
 	adi[0].ret += adi[1].ret;
 	adi[1].ret = -1;
+	return;
+
+err_out:
+	adi[0].ret = -1;
+	adi[1].ret = -1;
 }
 
 /*
-- 
2.56.1.839.g22a8290db9-goog

