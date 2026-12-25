Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798166316;
	b=0lVQClwaWWpnGosaGL2AS1VXysvKfAFb36UbvOlCEvjeYKo2IfvEMVi/TTrEUGFYA8cZ
	 9TzHofymRISbdEjCrqwDKBE3HDDtkSa5Vi3AqJXXEhs+J4khmnf7OLW1+sM72lTiy2srk
	 8mtAWqKWpi4AD8+9y1eMYwr1eIQqMsaqtOQGCdpSFngieOuFgrNSvwJv6eDrPo7N3rWyB
	 dVHYfTE2aITKAp40oMuNmx4SllGnd8ysxW25cvdKT3mBmSpPOr0A5MSxW5EJ8oMp/bweV
	 7nUuEi9D61QrC8vyj/q9cQwaTd/N6/DNj9ewjDHd12teV+f4psCZMOOlFT4UAQcgidA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798166316;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DV5fysltVxlAyVchoqla1ml63a0B41ccAE0L9W1qJts=;
	b=CzQBU88fjQX+ISw8Nyt4ZLHwNrEhzANTNriEV+GrN5GXoFBWhH88u6sGRuMktUNHnspF
	 Jt42a5PCUwnGwND1AsCHhVifo7OlvXr8i04lCPm62jEmlZWDIu/J7cmTxjvwtsASc+CHw
	 PUgYlnagY/OEXQmalB6TqFGsrhkCBrQqIbJzgEjPe9gibnCpvOoOtHK5F+UwTnJLjCwMQ
	 zAV1rhDpvxvsRF8tYcdSK+sFJZnfsOqchT1lCpQt3aCRJvc6kerkgfPHSMZ5LoutYGnDD
	 /n/54a4VwDvP2WhqljOy8mQbwjmUvmsGc4BlUJLZfwOAPQcDJAUY4Rr81ZN26tzhtBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GiRGNrOp;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE943606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 02:38:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE943606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GiRGNrOp
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso22935525e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 18:38:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798166314; x=1798771114; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DV5fysltVxlAyVchoqla1ml63a0B41ccAE0L9W1qJts=;
        b=GiRGNrOpArM5Fffhu2hRD4cjewb5TgtgCamtnelPeTENW6eV/wo4gjZXs5HTwP0jQt
         wC7WOXgBWAPhyzbhU939tXyUMYabx2NSBg8IjjygK0MasVpNbL0acBPdshPuKzNZgBdx
         LH9fbH5pOuRL+4zMfDC2Obn5bLJVnwJcL26owzzXMdClnb+qW2fFazNYqA6hS6mUGpeF
         /4j46K36OIHssrYiObyDeTeEwNn0/2eU0i7UdXWnLCdKVQMKDUk6M0RbXLVIOcZEChHF
         CU9vOVe7e5PxicMqKNImR4LsJOHg+yIIoDBnV92T7JLPe2Pwh1fXvHiwD90PkI9HuxBX
         cjRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798166314; x=1798771114;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DV5fysltVxlAyVchoqla1ml63a0B41ccAE0L9W1qJts=;
        b=Ul6xkvvKkmieSCLN5snZtPz++LVf0lCvbQqnFUs0TleaHBSkCnV4IRYvQPEuwV+mjU
         q9Axm/yfEK1uiJlXtFm9yu/3h7SQSlCyF1yKNmm86NH2JixiBWx0ei0zNng+/46VBrSq
         HE9ulYOvv9twZG/DVo76eoM/YsilZr73vmPZ8cf0q/jHqy+/Fd9nRhgtXZ854J3voJjv
         PmpbRPIrcgHzGg6NAfY/PYCD05n1LIO9fztCCZlIpjzjU4/r0kmC6Hmp3u9wbUwIqmRG
         gfQjuhodqmTK5vkx2Hr7IsqYsITRuSbuN7niCTvSSxVaagW+swmhpWDEq0tCYBVja85L
         wqcA==
X-Forwarded-Encrypted: i=1; AL+hErHOcQV9KXSXquprz9pA2uJ2xUf8IEGIV1hFpQqwQnEtSyXRoCJW2yI8HxiNK1JPW402gkpOumEQtknjB5I=@vger.kernel.org
X-Gm-Message-State: AB4q+uGCgLPb0XgGv00ETX8NW41QdWjYyQnQvyIKb2+6WYRsYMNayVGS
	fGagm36lDww3ryzn5hIHry5dq6/1Q5V/egBQeuxX5CHDVR6kgf28gi5WnVZbDA==
X-Gm-Gg: AZFdTZe2VVSVGb5t1e9iSppbMlKTx4bwZ/V9Nlq+e72fMxTvsVkzdRdhZn9p/i+jV5C
	DTnMmAv6fJDtKPw13vQTpk0XlXadWQ+dATwn3+kehlFUJdkCeg12ho+QNlu3uCJMM4eymUnmUHP
	gNAtHUvLFT5CC8sYyHmgpiKUnp/IFhZn6uBNX+BcJOMBxPPJMldKzOBa22A19k8cm5NdY5GHcGs
	U8mgbaTASEcUh3Q874/9f+2rBE6KKddmRMzzkz9qI5KK/EXHdo5ux0zRcYfBE+giulNh9fLDAAL
	8SWnRUCEXKW9/WiABq0uA10HX/iJreEDFv6mMsWaEOG1MiGyPnNV3duUCJW2HZ71uaEs4I5vh9K
	5DKzDEfYD9Oc43WIuJVNvLKpP+353I5b7tvyaAszCpYE+FDqSSS/atKy2AVvvrzg8iXB3GVoUVt
	WCrFHUsWf9LTgHpHLyAvNm/eeO0Dz3/sUaI3i+q+uk+Yn4N4BHWHoMqkY/QUdyZdGiDO9ZPfmwJ
	v2+Lmoc35IOsnppUVKc/rQjIdGKG8T7UmNPfgvkgDVOd33xY+KLAvmdEYekEf7pPg8CNqLcWcA8
	WBhNwTKHER0YXiJm8KEMErgRCupgk50mScMYEVvd3l9QdN+8qA6W/iE8PPE7RjCuJEYKMKBzmZX
	K+6TvFh6t+5dbA60=
X-Received: by 2002:a05:600c:a00e:b0:4bd:98d7:bc3e with SMTP id 5b1f17b1804b1-4bdcf8b222bmr202877335e9.24.1798166314038;
        Thu, 24 Dec 2026 18:38:34 -0800 (PST)
Received: from eray-kasa.bbrouter ([212.175.193.141])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1426d1134sm14756445f8f.35.2026.12.24.18.38.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 18:38:33 -0800 (PST)
From: Ahmet Eray Karadag <eraykrdg1@gmail.com>
To: sofia@schn.dev,
	jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ahmet Eray Karadag <eraykrdg1@gmail.com>
Subject: [PATCH] HID: hp: Report mic mute button on HyperX Cloud III Wireless
Date: Fri, 25 Dec 2026 05:37:27 +0300
Message-ID: <20261225023726.105514-2-eraykrdg1@gmail.com>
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

The mic mute button on the HyperX Cloud III Wireless mutes the microphone
in hardware. The headset reports the new state in a vendor defined report,
which the driver ignores, so userspace never learns that the microphone is
muted.

Handle this report and emit KEY_MICMUTE. Userspace treats the key as a
toggle, so only send it when the reported state changes. The headset
unmutes when it is powered off and the dongle reports that as well, so
the state stays in sync across power cycles. This follows what hid-hyperx
does for the QuadCast 2.

The state is not known at probe time. If the headset is already muted
when the driver binds, this is not reported until the state changes.

Tested with evtest in QEMU using USB passthrough, and on Ubuntu 24.04
with the driver built as a module for its 6.8 kernel, where the desktop
microphone indicator follows the button.

Signed-off-by: Ahmet Eray Karadag <eraykrdg1@gmail.com>
---
 drivers/hid/hid-hp.c | 36 ++++++++++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)

diff --git a/drivers/hid/hid-hp.c b/drivers/hid/hid-hp.c
index 723e4bbf9f29..a99c015334ae 100644
--- a/drivers/hid/hid-hp.c
+++ b/drivers/hid/hid-hp.c
@@ -8,6 +8,7 @@
  */
 
 #include <linux/hid.h>
+#include <linux/input.h>
 #include <linux/module.h>
 #include <linux/power_supply.h>
 #include <linux/slab.h>
@@ -27,6 +28,7 @@
 #define HYPERX_CMD_GET_BATTERY 0x89
 #define HYPERX_CMD_GET_CHARGING 0x8A
 
+#define HYPERX_RESP_MUTE 0x0A
 #define HYPERX_RESP_CONNECTED 0x0B
 #define HYPERX_RESP_CHARGING 0x0C
 #define HYPERX_RESP_BATTERY 0x0D
@@ -37,6 +39,8 @@ struct hp_headset_device {
 	struct hid_device *hdev;
 	struct power_supply *battery;
 	struct power_supply_desc battery_desc;
+	struct input_dev *input;
+	bool muted;
 
 	/* Protects battery, battery_level, is_charging, and is_connected */
 	spinlock_t lock;
@@ -264,6 +268,23 @@ hp_headset_parse_connected_event(struct hp_headset_device *drvdata, u8 *data)
 		schedule_work(&drvdata->battery_work);
 }
 
+static void
+hp_headset_parse_mute_event(struct hp_headset_device *drvdata, u8 *data)
+{
+	bool muted = data[2];
+
+	if (!(drvdata->hdev->claimed & HID_CLAIMED_INPUT) || !drvdata->input)
+		return;
+	if (muted == drvdata->muted)
+		return;
+
+	drvdata->muted = muted;
+	input_report_key(drvdata->input, KEY_MICMUTE, 1);
+	input_sync(drvdata->input);
+	input_report_key(drvdata->input, KEY_MICMUTE, 0);
+	input_sync(drvdata->input);
+}
+
 static int hp_probe(struct hid_device *hdev, const struct hid_device_id *id)
 {
 	struct hp_headset_device *drvdata;
@@ -335,6 +356,16 @@ static int hp_probe(struct hid_device *hdev, const struct hid_device_id *id)
 	return ret;
 }
 
+static int hp_input_configured(struct hid_device *hdev, struct hid_input *hi)
+{
+	struct hp_headset_device *drvdata = hid_get_drvdata(hdev);
+
+	drvdata->input = hi->input;
+	input_set_capability(drvdata->input, EV_KEY, KEY_MICMUTE);
+
+	return 0;
+}
+
 static int hp_raw_event(struct hid_device *hdev, struct hid_report *report, u8 *data, int size)
 {
 	struct hp_headset_device *drvdata = hid_get_drvdata(hdev);
@@ -358,6 +389,10 @@ static int hp_raw_event(struct hid_device *hdev, struct hid_report *report, u8 *
 		hp_headset_parse_charging_event(drvdata, data);
 		break;
 
+	case HYPERX_RESP_MUTE:
+		hp_headset_parse_mute_event(drvdata, data);
+		break;
+
 	default:
 		break;
 	}
@@ -398,6 +433,7 @@ static struct hid_driver hp_driver = {
 	.id_table = hp_devices,
 	.probe = hp_probe,
 	.raw_event = hp_raw_event,
+	.input_configured = hp_input_configured,
 	.remove = hp_remove,
 };
 module_hid_driver(hp_driver);

base-commit: cdda4107e5276348857a885a37ae9286d8cd97fc
-- 
2.43.0

