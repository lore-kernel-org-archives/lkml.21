Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797756583;
	b=IlLcPjxSbUWOE0KwhlcTa4W7AfU/6bzLSOg0qWxvTC7byfNtLEHqVF+41Ei7fXspAymc
	 N6waRvsWLECL/4/23yOQUhvwNGcvo59LJEmvf4M/af+G6zwvBhVODGl8elsJsm4vQgeCJ
	 dU7eg6TJsE29TJ83kMyEEksqXUqgktt/f2QEAkt5rEFt8g9EmQks0ZzaI3p6C7Q4tzOe8
	 UKJzNcc0jfZYD6w2lutJXpiMIerO1j5eVx2sQBPifpndq8VBG2+4sZzmJcgW1YmmnRnNd
	 YApJ2/wt5kY6kvglEj92/CCnU7mMFwTdZ7QCtUY2e35svZ+Uj6O3r1fp4p887g+3P8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797756583;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=vbQh+8A3xU7CLATjKG6yAkJ7cQYILisYjWn4dz3b9Hg=;
	b=jegy3urJegT1Z/sjv+bQxGF48pcWsfuXRxpvFwsrN5Dl+7+IRh6bT+FWyXayXnEMqadc
	 rVuv84jEjp1Ghe0McSJ1aG7h0I3ySjO/iB7YJyQ54dnKWddwSAlv3OOM5GIZBF6s+Bjx8
	 JkqhxdFeOsKLc6GCVDZKbWxHv+JkTcbogprY5pcCLu6qxpC4k+r2O3YHt5upFWVTPFhP+
	 x9buBwiPVyokTOs27WY42ztuf89kgJTxCgr8UrheHPu5aQAtTk/8hS1EJihCJR6nVh+RE
	 +HrPKhkB1r975W6+0pnPu/7/peWFiXPuagDfCvm8OxujyxNCylZBpb9JEMHUxLBY4Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="t5sXag+/";
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5505A606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 08:49:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5505A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t5sXag+/
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f02f04a426so24258865ad.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 00:49:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797756583; x=1798361383; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vbQh+8A3xU7CLATjKG6yAkJ7cQYILisYjWn4dz3b9Hg=;
        b=t5sXag+/c973EbmwwrWgWrprTJRvkCMR4uPTTg7Wum/l03TdAgXV7mJKzOfVbMmZkZ
         KSHke9nHQRkO57RuM77AHskQRnhNLmzJAEL1p5lF5L5NanpctSQX/oL4/FrDxWTB7Sbj
         A8L0+q2Bmo4iiVaroSMalTpJOrVcbONEfdtJzocfdzcuMONlsOsl5+uWjOkhmnacNueA
         KMPeoZNz+QcSJ41HzotTzFew1xa0B8tKHf3NDdu+SmrlGX8YFVqLPxjk93xSt7i2G7/f
         GygOyxh9TrzhUvmjKA4+XjUU2QdLC/3VF0cf2M80Z5yP4Ah3hnMolw6hjpwL7NWZc9HO
         TzZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797756583; x=1798361383;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vbQh+8A3xU7CLATjKG6yAkJ7cQYILisYjWn4dz3b9Hg=;
        b=wg2FJ+SOZDHduDluKcm66PEEVu9WnM27AwhKJTltcJyUQeEv0pufG0f5gMI2n/oOoT
         THBDa77mTQajUiwShPJV+yL+CfrkkRXRwHrWqDDMF5nq3lMOWMH7tLXL5R7es3Arp3RH
         tLlTlty1U/PFDtUoiXdhTgaMaAKNMupO967BmhJUpZW9BRsZYH0F3WrfubQPl39vaDzR
         Gz183XqzmEzutHGcn0BR/cgAqVjFzEGnW0r58g2BHBWyCgY5hUDrfm7UihFzguFFnh1/
         Sab23WDp1hBITvYLb3vbAP1HL9uRlQIZEjAWVw8vHVA+jbUeiivZNBL9D/1cD+nBsk0/
         FEsQ==
X-Forwarded-Encrypted: i=1; AL+hErE7+XufLKHkpcCxTqeh4w/0ws01qNAYhF8yQnOaGrs0zDWScUNC9hR4X83JvOAFmB+giT6BfWLBgqobJ20=@vger.kernel.org
X-Gm-Message-State: AB4q+uE/614IVFzGaChbkuwZBIvGJZ4fke8A3PywCznrUsFyJ06TaXfX
	yy7bOHV2Kid3Ve2VIJx7vuAFE+YQDL/wD1z/dd858Q6QkYaI7qNXaWzkppm+awR7
X-Gm-Gg: AZFdTZchOB5q4WQeiyabb2TyzhCAwUQGzjCiA/IPUAq6CKeYX8OigNFvVpYBinSebn6
	U1jNK6MmJL01gmx5SbsorTa22WNmbnLk2/jYg1WUmAGyEPKDbAYooO5h6UrNtcdKuglhu5+eRpo
	JL/h2Vn1qC84bOy9XibhuwPQyqp4lMqysZ8J9y5p8BaZ/bSiD0aJa1tYcsjWnlh0043tUkbA1Fo
	CxtbU3zrmzWXOYty9Abo6ftisgTS4ExYbJ9Dnnmtm5eHgR9eK2XPcuNoQngLvf1aLkDRDsIj/jG
	Ry15C5pEHpIJ+lZxMJ4iUb2h15Gz7FBp5EoMQwtHZkfRtbqbF2/8ZyQXfzaSqULXBXjmWjWSJFk
	+fPAqANPvNBiFFJHAyLE+Zlx7GvVFKTEF1BuwSlFQqawYbLBspvPHoILiC7GdzsxopL6ktHDYhX
	t56Yd/2faM0UgTiJjtM45C/xkL5V4a5YWkxBusa/QA8999bcP3vMgR4bXRaG5dUJe3cRKbbWDuO
	/hgeS/izh83BIuQwh+biXDFb5DTDwBVlSNo/FSWF0QYG3/iSp0A/p8RkcQpo//G0GoPf7vUApD8
	bIXpgraj8v7yUYeUxnCAWCJt0Q47HGAKfC8GSR86mD8pv0tjfkZ+k5lzQUaN0ha8WO0b/+QF26Y
	=
X-Received: by 2002:a17:90b:1650:b0:3b9:31dd:333f with SMTP id 98e67ed59e1d1-3b9b3af31c2mr2840610a91.28.1797756582493;
        Sun, 20 Dec 2026 00:49:42 -0800 (PST)
Received: from [127.0.1.1] ([155.69.199.57])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b060c855sm5909248a91.4.2026.12.20.00.49.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 00:49:42 -0800 (PST)
From: Kaixuan Li <kaixuanli0131@gmail.com>
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>
Cc: Denis Benato <denis.benato@linux.dev>, linux-input@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH v2] HID: asus: check drvdata->input in asus_raw_event()
Date: Sun, 20 Dec 2026 16:49:38 +0800
Message-ID: <179775657898.1401462.14078411280509014962@gmail.com>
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

 - NULL or, as the comment in asus_probe() notes, an input device that
   hidinput has freed, when HID_CLAIMED_INPUT is not set, for example
   because the report descriptor maps no input usages;
 - NULL while HID_CLAIMED_INPUT is set, on the T100CHI, which uses
   HID_QUIRK_MULTI_INPUT: asus_input_configured() only sets
   drvdata->input for the touchpad report, so a descriptor without
   that report leaves it NULL.

However, asus_raw_event() still passes INPUT_REPORT_ID reports to
asus_report_input() when drvdata->tp is set, and passes all reports to
asus_e1239t_event() on the Medion E1239T. Both handlers use
drvdata->input. A device with the E1239T IDs and a vendor-page-only
report descriptor crashes the kernel on its first mute-key report, and
a device with the T100CHI IDs and no touchpad report crashes on its
first INPUT_REPORT_ID report.

Guard both calls with the check that asus_probe() uses,
drvdata->input && (hdev->claimed & HID_CLAIMED_INPUT). Failing the
probe again instead would undo the commit above, which lets such
devices keep hid-asus features that do not need an input device.
Leave the remaining report handling in asus_raw_event() unchanged, as
it does not use drvdata->input.

Found by a static analysis tool; the patch was written with an AI
coding assistant. Both NULL dereferences were reproduced with uhid (as
root) on a KASAN kernel; with this change neither occurs, and the
E1239T mute key still works on a device whose input is claimed.

Fixes: 7253091766de ("HID: asus: do not abort probe when not necessary")
Cc: stable@vger.kernel.org
Signed-off-by: Kaixuan Li <kaixuanli0131@gmail.com>

---
Changes in v2:
- Also check drvdata->input, as asus_probe() does. Sashiko pointed out
  that on the T100CHI (MULTI_INPUT) the input can be claimed while
  drvdata->input is NULL; v1 still crashed there, which I confirmed
  with uhid.
- v1: https://lore.kernel.org/all/179770272814.4150581.6504016845978002323@gmail.com/

Found by Facet, a static analysis tool we are developing. Claude wrote
the patch, and I reviewed and tested it. The tests ran in QEMU on a
v7.3.9 KASAN kernel built with clang 21, using uhid in place of real
devices:

 - E1239T IDs (048d:ce50, BUS_USB), a descriptor with only a vendor
   page, report 02 e2 00: KASAN null-ptr-deref in input_event() from
   asus_raw_event() on the stock kernel; no report with v2.
 - T100CHI IDs (0b05:8502, BUS_BLUETOOTH), a keyboard descriptor whose
   only report is 0x5d (15 bytes), report 5d 00 ...: the same
   null-ptr-deref on the stock kernel and with v1; no report with v2.
 - E1239T IDs with a keyboard-page descriptor, so that the input is
   claimed, report 02 e2 00: KEY_MUTE press and release with the stock
   kernel and with v2.

The stock-kernel report for the first case:

	BUG: KASAN: null-ptr-deref in input_event+0x30/0x80
	Read of size 8 at addr 0000000000000028 by task uhid/68
	 input_event+0x30/0x80
	 asus_raw_event+0xcc1/0x1000
	 __hid_input_report+0x31b/0x3c0
	 uhid_dev_input2+0xaf/0x130

Other users of drvdata->input are only reached through these two
calls. With a touchpad, asus_input_configured() sets ABS parameters on
the input before storing it, so hidinput does not free that input as
unpopulated.

The freed-pointer case was not reproduced. hid-asus.c in current
mainline differs from v7.3.9, but asus_raw_event() and the input check
in asus_probe() are the same, and the patch applies cleanly to
mainline. Denis's ROG Ally series (v20) adds a branch right after the
E1239T call, so one of the two will need a trivial rebase; I can
rebase on it if it is merged first.
---
 drivers/hid/hid-asus.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/hid/hid-asus.c b/drivers/hid/hid-asus.c
index baa8589..0a5f159 100644
--- a/drivers/hid/hid-asus.c
+++ b/drivers/hid/hid-asus.c
@@ -489,6 +489,7 @@ static int asus_raw_event(struct hid_device *hdev,
 		struct hid_report *report, u8 *data, int size)
 {
 	struct asus_drvdata *drvdata = hid_get_drvdata(hdev);
+	bool has_input;
 	int ret;
 
 	if (size < 2) {
@@ -499,10 +500,13 @@ static int asus_raw_event(struct hid_device *hdev,
 	if (drvdata->battery && data[0] == BATTERY_REPORT_ID)
 		return asus_report_battery(drvdata, data, size);
 
-	if (drvdata->tp && data[0] == INPUT_REPORT_ID)
+	/* As in asus_probe(): input may be NULL, or freed if not claimed */
+	has_input = drvdata->input && (hdev->claimed & HID_CLAIMED_INPUT);
+
+	if (drvdata->tp && data[0] == INPUT_REPORT_ID && has_input)
 		return asus_report_input(drvdata, data, size);
 
-	if (drvdata->quirks & QUIRK_MEDION_E1239T)
+	if ((drvdata->quirks & QUIRK_MEDION_E1239T) && has_input)
 		return asus_e1239t_event(drvdata, data, size);
 
 	/*
