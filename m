Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797764872;
	b=U4djj9aLzoBsONJ6PnsfbY3OyxcH3vrGPd4/uegA+kSOP04VQ2V4ybvXXovVmLzqGmMh
	 6eRTNxteu3hnuBiosPRNpKZGkK3gN94wBdGrFwzFqZpeXl7BOz2IW5DfpFxdCSC2Clf2Q
	 +Hu2zKIABe8SdCSzoISxVuH7dcTNHCVP7rvTJX6cyYem8sbE3j/yGUUFZMhVOissYJq7a
	 qnh/3COJJjy/SpBautEJSGQhxWUv0HDTstUz6vhs93mu5HayHhUAcx9qWCMG6u90mmk71
	 rolWF0xSC2QSiYbsWUYvwvl9zzc47d2A9JovAa2YgjlVNuR4sefBijUw/pEW/LiMUCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797764872;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=tzi954EkC+6m5ah1nCbV0c8/3BkBUgOM7UMwKCjTyZw=;
	b=RurfUc6Fu8Wnj+DW41hfTCXhzs38kGXHeIN5nZDTTCASB+k819HXzcY3m3dYD8DnsqNr
	 6uV/DJs6FMCTduA1pPLm9aFGu4iHvFcfboBogiK5qsOAmXsW7HhGB08XybTH3Qzy3dvmK
	 kfNgQPMHvhRl8053fVLOvFna0qb4Z60Qw7GTuDVZ6nIW9vMQfEp5YxYjhU6FBfNNakzYs
	 Waf+xcZpCza08VlFvvzrJQoyzG2j8RFyH8e8nhYCSDW6J5LTpYbkQEpwJiCA3ApscMbQP
	 E+kpsIAGj9HhaWUx4XtTE1ahY3+gaNFRR4jLLY1y02FLOf1VWzHZXOs/uGMRdsMJHZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g5jarBok;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE1A7606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 11:07:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE1A7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g5jarBok
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-ce420ef6a49so364495a12.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 03:07:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797764871; x=1798369671; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tzi954EkC+6m5ah1nCbV0c8/3BkBUgOM7UMwKCjTyZw=;
        b=g5jarBok8oLwxaDUWv8EnC8ypNZRdbSLEuJPGJRFzjt9yZl3R+eTTJExfZcIXRZ9AE
         YAI/xsZ0eOwAs2DpQ22z3+qcIlUdEjpFADiXzp6j9tZuzxI171Z6Aqq+V9J4reXMs5EJ
         d3DrDB2K11NNCWI7LisJv1CLzE17xISdrLZCjvm5wXVmhjQqaBoGehKlyF6SO0Nc2g3o
         LtWUC1BS6sW/6AP7KwbovSp9SmjdImTPT3m2tmw1IJ9c+QxfwjSSGfkl96cEXMXiVzpV
         /kA7Tww+gxjyJXnhLDYZYhAM5EMBIi4//VkyoY6kWmmv3duW/R53DPp0x6shwcvTg4+L
         cf1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797764871; x=1798369671;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tzi954EkC+6m5ah1nCbV0c8/3BkBUgOM7UMwKCjTyZw=;
        b=nUMoh4IA2Maxf4uQ6qwKKwTzN15Na/i98/TM+YgbBkM3a4zQKjZHRjyJB4okot3v7b
         F4fV5GbUadq68mVKmjNRvBgdCl99bAv+Lqd4oQFMFE8LQTYRuFt8FMFpP8jURWUPTycq
         nl4ZTfi4K7ndvVtWt31s07OlnJAz+XrGpx3bkiysKJRz0KBfXG+DHq5RtiyRlrfZ8mFS
         xNmoYoy3OlcUHU/ZS2L+0nqI03mVKdYr2PD4BHUa4ZlrwS3IpqmSRTxgtJ8QLMrinAkp
         u5oV4Ntuk1oUKCsGM4BGexbJwzNhS0F1a4cSYgswqU62UrAeF7Tvb9zny7eQeHRNW6K+
         A1cw==
X-Forwarded-Encrypted: i=1; AL+hErGbZ2YoU2cIpeSCA6ccl9vDu3ZGpl858UcBVrEpy3NZtGhn6+k9OeUwbPgboPJmcMeLiQxV/rjVUG7gx/o=@vger.kernel.org
X-Gm-Message-State: AB4q+uFADo9rIvsBR7M8dK+erXHzCyzJejIXFyon0QaIFRp33m6hw3sh
	IVPLclCgVw6p6oaQPclbyVnXPr4XZOq8cDU54OFlsYTe0WaUZBK0XFRO
X-Gm-Gg: AZFdTZcMLrUuKP+O08tkOlyQxf0iF2a3ecAIDfy7OVvIn7ZydXWZzr66+6+qikuAiB4
	Q1LoeNAAuixc0ELMOBtIHqGIcV7Pwc/9KZ223NDcTV8Rv8qLhJbdOH8wNAL+9kD4uxGph/hUDpy
	hTAhUHlKmmaZ1o5RmGqWl/RkJ9yaYniunZxbVyDtDI+eX8wYYrXIgfre99NI0J4ABv+2DA1AYfu
	UY/SUSvQSbcFyEMWuN7CEQ74TifGdVBuOBLbD/kHS8uRMdbtD9S0ECHaDH+Iby2G4FNUqcETD+q
	PKplI2y81lVV+hYJ+x81Pp770YMjFe8p8pIie2xnO6amEiQ9KVXMlNEbamOwK6/iuQwnjcJPurU
	m3HuNlKwn6xsbldcbCEvAzcmlTCR3bsuMDXYPlpAZGOFBvovoq8uNNFBEWlZ/pSNSycbM5hj4tv
	fayajgcZoIqi4FKVWtm6PTlYwhICnd2wwNcoh2g7KB7Shpq97iwP6mw+tpGxga7CQXgpFH9awGn
	W5BOFNpLDvnG3syFYfJzSSwJ+Z+oV343PBeyb9vCQGW/VTlFFuKFtu5MnQeTgtKAIYQNkFCYHNh
	hgLbbTODeQZ3+psQSLqMpRv9i6s4fDyMpGel3RW8vUzSDTZSM9Bo
X-Received: by 2002:a17:90b:3b91:b0:3b0:9310:b255 with SMTP id 98e67ed59e1d1-3b9b421ca12mr2487497a91.36.1797764871245;
        Sun, 20 Dec 2026 03:07:51 -0800 (PST)
Received: from [127.0.1.1] ([155.69.199.57])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246098215sm2951980b3a.8.2026.12.20.03.07.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 03:07:50 -0800 (PST)
From: Kaixuan Li <kaixuanli0131@gmail.com>
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>
Cc: Denis Benato <denis.benato@linux.dev>, linux-input@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH v3] HID: asus: check drvdata->input in asus_raw_event()
Date: Sun, 20 Dec 2026 19:07:47 +0800
Message-ID: <179776486701.1401462.8287230315139545418@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Since commit 7253091766de ("HID: asus: do not abort probe when not
necessary"), asus_probe() succeeds even when it finds no usable input
device. drvdata->input can then be:

 - NULL or freed when HID_CLAIMED_INPUT is not set;
 - NULL while HID_CLAIMED_INPUT is set, on the T100CHI (MULTI_INPUT),
   if the descriptor has no mouse report (ID 6), because
   asus_input_configured() only stores the input for that report.

asus_raw_event() still passes INPUT_REPORT_ID reports to
asus_report_input() when drvdata->tp is set, and all reports to
asus_e1239t_event() on the Medion E1239T. Both use drvdata->input.

In the touchpad branch, return 0 unless drvdata->input &&
(hdev->claimed & HID_CLAIMED_INPUT), as commit 1badfc431922 ("HID:
alps: fix NULL pointer dereference in alps_raw_event()") did for
hid-alps. Return from inside the branch, as report 0x5d would otherwise
reach the LED echo filter below. In the E1239T branch, check only
HID_CLAIMED_INPUT: the touchpad toggle key uses tp_kbd_input, and on
the keyboard interface the claimed input is drvdata->input.

Found by a static analysis tool; the patch was written with an AI
coding assistant. Both NULL dereferences were reproduced with uhid on
a KASAN kernel. With this change neither occurs, the T100CHI report
still reaches hidraw, and the E1239T mute key still works when the
input is claimed.

Fixes: 7253091766de ("HID: asus: do not abort probe when not necessary")
Cc: stable@vger.kernel.org
Signed-off-by: Kaixuan Li <kaixuanli0131@gmail.com>

---
Changes in v3:
- Return 0 inside each branch instead of adding the check to the
  branch condition (Sashiko). In v2, a 0x5d report that failed the
  check reached the LED echo filter and was dropped before hidraw,
  which I confirmed with uhid.
- Check only HID_CLAIMED_INPUT in the E1239T branch (Sashiko). v2
  skipped the touchpad toggle key when drvdata->input was NULL. Checked
  in the code only, as uhid cannot present the E1239T USB touchpad
  interface. I did not add the drvdata->input check in the mute key
  branch that Sashiko also suggested: the keyboard interface does not
  use MULTI_INPUT, so once the input is claimed, drvdata->input is set.
- Correct the T100CHI description: the input is stored for the mouse
  report (ID 6), not the touchpad report.
- v2: https://lore.kernel.org/all/179775657898.1401462.14078411280509014962@gmail.com/

Changes in v2:
- Also check drvdata->input, as asus_probe() does. Sashiko pointed out
  that on the T100CHI (MULTI_INPUT) the input can be claimed while
  drvdata->input is NULL. v1 still crashed there, which I confirmed
  with uhid.
- v1: https://lore.kernel.org/all/179770272814.4150581.6504016845978002323@gmail.com/

Found by Facet, a static analysis tool we are developing. Claude wrote
the patch, and I reviewed and tested it. The tests ran in QEMU on a
v7.3.9 KASAN kernel built with clang 21, with uhid devices, reading
evdev and hidraw:

 - E1239T IDs (048d:ce50, BUS_USB), a vendor-page-only descriptor,
   report 02 e2 00: KASAN null-ptr-deref in input_event() from
   asus_raw_event() on the stock kernel. No KASAN report with v3.
 - T100CHI IDs (0b05:8502, BUS_BLUETOOTH), a keyboard descriptor whose
   only report is 0x5d, report 5d 00 ...: the same null-ptr-deref on
   the stock kernel and with v1. With v2 no crash, but nothing on
   hidraw. With v3 no crash, and the report on hidraw.
 - E1239T IDs, a keyboard-page descriptor (input claimed), report
   02 e2 00: KEY_MUTE press and release, and the report on hidraw, on
   the stock kernel and with v3.

The stock-kernel report for the first case:

        BUG: KASAN: null-ptr-deref in input_event+0x30/0x80
        Read of size 8 at addr 0000000000000028 by task uhid/68
         input_event+0x30/0x80
         asus_raw_event+0xcc1/0x1000
         __hid_input_report+0x31b/0x3c0
         uhid_dev_input2+0xaf/0x130

The freed-pointer case was not reproduced. The patch applies cleanly
to current mainline and to hid.git for-next. Denis's ROG Ally series
(v20) adds a branch right after the E1239T call. I can rebase if that
series lands first.
---
 drivers/hid/hid-asus.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/hid/hid-asus.c b/drivers/hid/hid-asus.c
index baa8589..569a451 100644
--- a/drivers/hid/hid-asus.c
+++ b/drivers/hid/hid-asus.c
@@ -499,11 +499,19 @@ static int asus_raw_event(struct hid_device *hdev,
 	if (drvdata->battery && data[0] == BATTERY_REPORT_ID)
 		return asus_report_battery(drvdata, data, size);
 
-	if (drvdata->tp && data[0] == INPUT_REPORT_ID)
+	if (drvdata->tp && data[0] == INPUT_REPORT_ID) {
+		/* As in asus_probe(): NULL, or freed if not claimed */
+		if (!drvdata->input || !(hdev->claimed & HID_CLAIMED_INPUT))
+			return 0;
 		return asus_report_input(drvdata, data, size);
+	}
 
-	if (drvdata->quirks & QUIRK_MEDION_E1239T)
+	if (drvdata->quirks & QUIRK_MEDION_E1239T) {
+		/* Without HID_CLAIMED_INPUT, the inputs are gone */
+		if (!(hdev->claimed & HID_CLAIMED_INPUT))
+			return 0;
 		return asus_e1239t_event(drvdata, data, size);
+	}
 
 	/*
 	 * Skip these report ID, the device emits a continuous stream associated
