Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797929891;
	b=e4ZJQ7eQ9M7svwvaH404loCTbuej+t2ViAPiJ8moXck7fPUFvuIyul6Yjcj4/jIh5Kqx
	 Ldr8r0yHhlB8FX5nqk86sjnr5pJongsOGGjMocqfz5iGRO2mFKJj+QZpsvAmnUY2mAc5M
	 qlvM1tOPXoYXJuWrC/emBBf5DaMc0JVhcn4TblWQH6HU8l362nUbpdMV9kJXkUDttEERH
	 c9ohtYQewfMYhnr3SZqYlJ2HZxT3Inh8J3JdxEZpPLjb3NG+a4YA/iQXgUDiDm1qFNtP2
	 +TpXqvMFKqrCw3aQQxKwhVGTyjL246fYADqLLyUrRm9q4azkZNH2C6Foo1+rN770JwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797929891;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gA8WJALPlu0DEaSb0hjIleXl8zk3tb0srquz/0v1Vkc=;
	b=qolK1m194KZV8+TkpS/6XMDmwhNWYH9Jo86dxmLk+s1DtqMAEwbWdg7fDZmXIpL5IJP4
	 vzUGjZTEstWJYKCTcAyv4J7w/ChrHbB3yf77T6leJyg4JgdK0ruAU4f4KVASzrrSEdnuC
	 hXh81biX2oOeHAbtTzY7EQHX6kmP2bwzXLT2sYAOKNzHlFeUx72eouF91cFZfhqRjZpFT
	 gZ1G3rwaJ7wNz5K7PDTmoqeGuxGJHHRHB1jeLXWN5x/DxPzHzMAAcx6fV9QK+j/48nJpx
	 hDqBNe0wbhgg5LHufqxMp7kCqW4tQCRjzzVYsRjiaQiW3w1gK5sFLUbuP6wxECSHy/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aIdzA7ud;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84A37606A334
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 08:58:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84A37606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aIdzA7ud
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38d01d7e090so45182eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 00:58:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797929890; x=1798534690; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gA8WJALPlu0DEaSb0hjIleXl8zk3tb0srquz/0v1Vkc=;
        b=aIdzA7udg8i6YUIBZvJ0h7yD0R6EKZFTDwV+EG1wZ0e6uTd6jmFKiYpg0EwszQqSTp
         XiDHk6k/EIQqCR4Buc0qF1ZdPj/GJ05rsbODw7OxLtzieHzHymT8bHRvOJTsyXumfyuF
         lAyFJBceENbTtwA6tAJ8OT/1hSXr5PYgLRa5iFruXxhpWkijEydjIYYYb0AYWokdOb16
         6EY4kbtvlwIbW70sKSmf5/4cb9t3GV0ndtrB3hXaMIXcl22eV7dbSoBVc+Y7Pjg39DJ5
         WcDNExnMv9WSPCMizyQSVrXyzKdp3jBRErJ9kXCjaaP3MiK45uMDvdiJMREBYZgEg2K0
         pIGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797929890; x=1798534690;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gA8WJALPlu0DEaSb0hjIleXl8zk3tb0srquz/0v1Vkc=;
        b=UuyuzO4+JHzMrOGYa/qxwCZeDuiAJ965oYV8eqq2twgAumf6Gc7OADMqyJmYsGC674
         wsMVHkXhf9GIDn0NXqcdms9wLmtytvSw9+kaQl6O3GRcBleReeJ6iGdddqjoIHGHdCXf
         sIvkcKjfciUI8G7a6Uy3pA3p0B8ziCsPQv1/LI8OIBZl69UTeONWKq3KYxwM/aSrTdpz
         ZrdT3E63j4yqUG3KTRMfbQ39En008086g9qCdXnd3zhRc5C5rp1MmU/XTn1qIy8Ld6UY
         CYIqKMjtxpo1tswEG1DFq4Y+elzLWn9ADwEb6YTSSRcSDFGuqHsDC8Sq1O4C9qiAk1lW
         h5Cg==
X-Forwarded-Encrypted: i=1; AL+hErHqCCDY6jn4peToNzYz6hr6UXpvHT72SMX8GkkPQA8U7ZOxMP8MHZp++IQUkTDNKmNR7iu2X9JDZJDQyb0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHNzWe1FX+wTAUGYV8Pl6dMfBVZuxSgO7ecl4aEcQ7OL+DKwrkQ
	U8D6bRynjWDKVq7EKWwbFDfbMHzJm0i1N1xwXCKi9PACzdyc3Yfvh8RI
X-Gm-Gg: AZFdTZe3BSaIFkGXWqwNCdGme68gjCUQ/Fu3mwpexUNZpRU/NBGWUik4CVvqadLBFIZ
	vf3kr60bx+XoL2CWEfyEo5VQMmPD4C6b0QxB/7VzAxR144hO/ls3+jEQuFeHikWuBidYmA9AZBh
	2442/pn/P5lGCwZpIXRKQNt8mTO4q7XDbtuWZN8LcPF+cWhjDGfH+q0017R94YE6aeevf+Xlkoy
	d9rzUkY/HmtPO2KmkiZ2PesRiLcjlkMIl1pViOZPa06Ffcb1aO5DrQn2IHPOiHQwjEDoNOPZ+zc
	ii62YV+l8ZbdI2FoI9AwXmkSBpxoxnzcFVh3jQioZNkZqtIHVv2vyqm/8JI7s5RZ1fiM5kTj1gj
	q3DelDcUur9q5HMufc2zLK6jw5eCdqGXMflxfUj01YD8aay9uG4kCEW6dBK/rsPA3sI0siryl/o
	Rj9mVk53T6lWzvAftUJ6E2N36DPUbwvLEkfsCz5rK607pKPdJWlbWEIOZK2CLRdvLbjuBzKZA3R
	oYrnPN3BtqtEYF9sBYnkYkro4csPU8kjFGwQv43pUVHM1AIVpEiRtUS6mVwRb6aBFXdfpkj8h0h
	H4+t8bulxfI1pjQGHZyPf68rlQB2PAleJ9BapPhlQk65Wrcnf+urX1+sWR3c0pEF6XDlM5qrg7O
	4CMPUsIxuIIsK9atTimOdI5fI5VG1TxtD1BKbkw==
X-Received: by 2002:a05:7300:56a8:b0:38a:a7b2:5ee5 with SMTP id 5a478bee46e88-38ad4a6ed1dmr3087088eec.6.1797929889409;
        Tue, 22 Dec 2026 00:58:09 -0800 (PST)
Received: from fedora ([2400:2410:5f2b:700:6bda:eb8:32f0:3372])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a366873sm31932513eec.18.2026.12.22.00.58.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 00:58:08 -0800 (PST)
From: Vishnu Sankar <vishnuocv@gmail.com>
To: "Derek J . Clark" <derekjohn.clark@gmail.com>,
	Mark Pearson <mpearson-lenovo@squebb.ca>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: vsankar@lenovo.com,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Vishnu Sankar <vishnuocv@gmail.com>,
	Mark Pearson <mpearson@squebb.ca>
Subject: [PATCH RESEND] HID: lenovo: add fn+F7 display switch support for X12 and X13 Folio
Date: Tue, 22 Dec 2026 17:57:26 +0900
Message-ID: <20261222085726.8339-1-vishnuocv@gmail.com>
X-Mailer: git-send-email 2.56.1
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

On ThinkPad X12 and X13 detachable keyboards FN+F7 reports the Super+P
key chord, which behaves differently from FN+F7 on other Thinkpads.
In particular giving a shorter on screen display time making it harder
for users to select their preferred display mode.

Newer keyboard FW is now available, allowing the keyboard to be
configured by the OS to provide the standard FN+F7 KEY_SWITCHVIDEOMODE
code as used on other Thinkpads.

Detect if the capability is present and enables the mode if available
on initial probe and resume.

Suggested-by: Mark Pearson <mpearson@squebb.ca>
Signed-off-by: Vishnu Sankar <vishnuocv@gmail.com>
---
 drivers/hid/hid-lenovo.c | 71 +++++++++++++++++++++++++++++++++++++---
 1 file changed, 66 insertions(+), 5 deletions(-)

diff --git a/drivers/hid/hid-lenovo.c b/drivers/hid/hid-lenovo.c
index c53e2143c6c7..f010ac9a1efa 100644
--- a/drivers/hid/hid-lenovo.c
+++ b/drivers/hid/hid-lenovo.c
@@ -45,6 +45,7 @@
 #define TP_X12_RAW_HOTKEY_FN_F10	0x00000803
 #define TP_X12_RAW_HOTKEY_FN_F12	0x00000403
 #define TP_X12_RAW_HOTKEY_FN_SPACE	0x18001003
+#define TP_X12_RAW_HOTKEY_FN_F7		0x00000815
 
 struct lenovo_drvdata {
 	u8 led_report[3]; /* Must be first for proper alignment */
@@ -608,6 +609,34 @@ static int lenovo_send_cmd_cptkbd(struct hid_device *hdev,
 	return ret < 0 ? ret : 0; /* BT returns 0, USB returns sizeof(buf) */
 }
 
+/* X12/X13 folio Fn+F7 reporting mode: feature report 0xa4, [id, mode]. */
+#define TP_X12_FEATURE_HOTKEY_MODE	0xa4
+#define TP_X12_MODE_DEDICATED_HOTKEY	0x01
+
+/*
+ * Select how the X12/X13 detachable folio reports Fn+F7 (display switch):
+ * a dedicated vendor hotkey (report ID 0x15) instead of the default
+ * Super+P key chords.
+ */
+static int lenovo_send_hotkey_mode_tp10ubkbd(struct hid_device *hdev, u8 mode)
+{
+	unsigned char *buf;
+	int ret;
+
+	buf = kzalloc(2, GFP_KERNEL);
+	if (!buf)
+		return -ENOMEM;
+
+	buf[0] = TP_X12_FEATURE_HOTKEY_MODE;
+	buf[1] = mode;
+
+	ret = hid_hw_raw_request(hdev, TP_X12_FEATURE_HOTKEY_MODE, buf, 2,
+				 HID_FEATURE_REPORT, HID_REQ_SET_REPORT);
+
+	kfree(buf);
+	return ret < 0 ? ret : 0;
+}
+
 static void lenovo_features_set_cptkbd(struct hid_device *hdev)
 {
 	int ret;
@@ -791,6 +820,10 @@ static int lenovo_raw_event_TP_X12_tab(struct hid_device *hdev, u32 raw_data)
 		case TP_X12_RAW_HOTKEY_FN_F4:
 			report_key_event(input, LENOVO_KEY_MICMUTE);
 			return 1;
+		case TP_X12_RAW_HOTKEY_FN_F7:
+			/* Fn-F7: switch/extend external display */
+			report_key_event(input, KEY_SWITCHVIDEOMODE);
+			return 1;
 		/* Power-mode or Airplane mode will be called based on the device*/
 		case TP_X12_RAW_HOTKEY_FN_F8:
 			/*
@@ -933,11 +966,22 @@ static int lenovo_raw_event(struct hid_device *hdev,
 	 * Lenovo TP X12 Tab KBD's Fn+XX is HID raw data defined. Report ID is 0x03
 	 * e.g.: Raw data received for MIC mute is 0x00020003.
 	 */
-	if (unlikely((hdev->product == USB_DEVICE_ID_LENOVO_X12_TAB ||
-		      hdev->product == USB_DEVICE_ID_LENOVO_X12_TAB2 ||
-		      hdev->product == USB_DEVICE_ID_LENOVO_X13_TAB) &&
-		      size >= 4 && report->id == 0x03))
-		return lenovo_raw_event_TP_X12_tab(hdev, get_unaligned_le32(data));
+	if (unlikely(hdev->product == USB_DEVICE_ID_LENOVO_X12_TAB ||
+		     hdev->product == USB_DEVICE_ID_LENOVO_X12_TAB2 ||
+		     hdev->product == USB_DEVICE_ID_LENOVO_X13_TAB)) {
+		/* Existing 0x03 vendor hotkeys (8-byte). */
+		if (size >= 4 && report->id == 0x03)
+			return lenovo_raw_event_TP_X12_tab(hdev,
+				get_unaligned_le32(data));
+
+		/* Dedicated-mode display-switch (F7): 3-byte 0x15 report. */
+		if (report->id == 0x15 && size >= 3) {
+			u8 pad[4] = { data[0], data[1], data[2], 0 };
+
+			return lenovo_raw_event_TP_X12_tab(hdev,
+					get_unaligned_le32(pad));
+		}
+	}
 
 	/*
 	 * Lenovo ThinkPad T14s gen6/7 snapdragon version filter out spurious
@@ -1572,6 +1616,12 @@ static int lenovo_probe_tp10ubkbd(struct hid_device *hdev)
 
 	lenovo_led_set_tp10ubkbd(hdev, TP10UBKBD_FN_LOCK_LED, data->fn_lock);
 
+	if (hdev->product == USB_DEVICE_ID_LENOVO_X12_TAB ||
+	    hdev->product == USB_DEVICE_ID_LENOVO_X12_TAB2 ||
+	    hdev->product == USB_DEVICE_ID_LENOVO_X13_TAB)
+		lenovo_send_hotkey_mode_tp10ubkbd(hdev,
+						  TP_X12_MODE_DEDICATED_HOTKEY);
+
 	ret = sysfs_create_group(&hdev->dev.kobj, &lenovo_attr_group_tp10ubkbd);
 	if (ret)
 		return ret;
@@ -1682,6 +1732,13 @@ static int lenovo_reset_resume(struct hid_device *hdev)
 			lenovo_features_set_cptkbd(hdev);
 
 		break;
+	case USB_DEVICE_ID_LENOVO_X12_TAB:
+	case USB_DEVICE_ID_LENOVO_X12_TAB2:
+	case USB_DEVICE_ID_LENOVO_X13_TAB:
+		lenovo_send_hotkey_mode_tp10ubkbd(hdev,
+						  TP_X12_MODE_DEDICATED_HOTKEY);
+		break;
+
 	default:
 		break;
 	}
@@ -1774,9 +1831,13 @@ static int lenovo_input_configured(struct hid_device *hdev,
 						hi->input->propbit);
 			}
 			break;
+		case USB_DEVICE_ID_LENOVO_X12_TAB:
+			input_set_capability(hi->input, EV_KEY, KEY_SWITCHVIDEOMODE);
+			break;
 		case USB_DEVICE_ID_LENOVO_X12_TAB2:
 		case USB_DEVICE_ID_LENOVO_X13_TAB:
 			input_set_capability(hi->input, EV_KEY, KEY_PERFORMANCE);
+			input_set_capability(hi->input, EV_KEY, KEY_SWITCHVIDEOMODE);
 			break;
 		case USB_DEVICE_ID_LENOVO_X9_MOUSE_RECEIVER:
 		case USB_DEVICE_ID_LENOVO_X9_MOUSE_BT:
-- 
2.56.1

