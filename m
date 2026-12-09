Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.105.79.203
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796842595;
	b=2j8vVnUmCQknl/zdFtaLSfGdKbOdMFFGAAY9Nhp8+84EpshArPq51JGBhJQQiDmrPy5d
	 87JXeFBbHrObk/6KfSN19dV4Tq1GZqvtXq0Oo4Lx6Phz1wU3Tc1Dp/0Psvp9B5rorkQLR
	 rdwvj/iFILrQSK7KYTGehL0na+geHGVqqzl+95XT/eh//J9S7+GBUTvn1Fx8uMHf9R5H+
	 pHqHtqcm/h47v0Pv8KSiBkEPaDokVLGi/Gujs+cl+xp8NEb+k84vxMx/6AVggMx76kH8z
	 sRL+ljg7CujV8PShe3hC3q8bXoU0/FvksJcv/nRnibeyiLMVBgM/Vkw38joYjw5XIJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796842595;
	h=DMARC-Filter:Received:Received:Received:X-OVh-ClientIp:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:x-ovh-tracer-id:X-VR-SPAMSTATE:
	 X-VR-SPAMSCORE:X-VR-SPAMCAUSE:DKIM-Signature;
	bh=w1cgGmsKgsFgXjnVklCilLEJy0QZDCQSqgmfpoUBKq8=;
	b=tmLOpDPIh2mjWhhbHSsn/mUviRh79tgmKPtyrcWqHQaJ5qFinnIkv1lUUFeHOpIpQQDb
	 1prYTu8HGo8QcG50aGwCJeooZHKK8GdXRStHDcYsXDY0tUM0LuLiDV+8/kZeZB/Jxbjca
	 Fonmz7lNPZXvlQqnsfxgP1bfsaEBt4Jh5ksMFkGeJvBG28MHbdCbRnmQSclkdna230rzO
	 a0IkeVcVlIvPGtBKVpA3/z4T3Dj01qrYOkrlfLZYUivksmDFrzs1tdI2IffdBgmhQLr8I
	 uWobHBVvwKIlEJmCHf42tWgDnv9ToFKA7eZ4dFu5ktH6K3sPxK+CPjv4QBefgsEHgEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axos-project.com;
	spf=pass smtp.mailfrom=axos-project.com;
	arc=none smtp.remote-ip=46.105.79.203
Received: from 10.mo575.mail-out.ovh.net (10.mo575.mail-out.ovh.net [46.105.79.203])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75EC6606A329
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 18:56:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75EC6606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axos-project.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axos-project.com
Received: from director1.ghost.mail-out.ovh.net (unknown [10.110.37.5])
	by mo575.mail-out.ovh.net (Postfix) with ESMTP id 4jl4n70mP6z5xVh
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 18:56:26 +0000 (UTC)
Received: from ghost-submission-7ccd8bbbb6-gnqgp (unknown [10.109.231.55])
	by director1.ghost.mail-out.ovh.net (Postfix) with ESMTPS id 51EFFC1299;
	Wed,  9 Dec 2026 18:56:26 +0000 (UTC)
Received: from axos-project.com ([37.59.142.114])
	by ghost-submission-7ccd8bbbb6-gnqgp with ESMTPSA
	id S6ofG1mkGWurRi0A/cY0UA:T2
	(envelope-from <ardox@axos-project.com>); Wed, 09 Dec 2026 18:56:26 +0000
Authentication-Results:garm.ovh; auth=pass (GARM-114S00852982dd5-7893-4d31-af2b-906d6dc74de1,
                    6BD4AAD100884CACF8FCF518D06D915DCB440ED9) smtp.auth=ardox@axos-project.com
X-OVh-ClientIp:88.188.1.141
From: LeVraiArdox <ardox@axos-project.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	Jonathan Cameron <jic23@kernel.org>,
	Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
Cc: linux-input@vger.kernel.org,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	LeVraiArdox <ardox@axos-project.com>
Subject: [PATCH 1/5] HID: hid-sensor-hub: Fix pending buffer race and unaligned access
Date: Wed,  9 Dec 2026 19:56:30 +0100
Message-ID: <20261209185634.144123-2-ardox@axos-project.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209185634.144123-1-ardox@axos-project.com>
References: <20261209185634.144123-1-ardox@axos-project.com>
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
x-ovh-tracer-id: 11842778170747185898
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTEpj/BQ+xfVL2pyYF/JAd+FSaV8CnlXmIZ4Udr6iz2M6kDgrN45Ods4tfzccdIvaWtdFbO+Rzt9KVTjr+5bdiUFBSzU9yH1i6JBZSRQaZpQ9xeXD7EiSsR+fn6Pldz4LPnq/K7CvBhLo7cES1Db0u8L7otFEY7RidSRo24ixxa7FyO0lVaLRJ0ZXOLrxURVoKLmdNFN2/2QbxfzK0OF895HzPpYKy/3M88xHvKE+hLw84Fnvn8S1kX/POKS2UW0t8vfbFWCc3v7HFgucVDHaKj9njdvDTA1soLJImztLxVJA9aq99Z1ZnfAV29/e8hASNObUbIZRtIzLyZoEVLkgFQLR0ucsX65dA3KkAeC41sISb/46vcfxJ3ejONRzd9gETpOGscp/ZElf2DqiLtmx+7t2qk8iL/op3wmV+ZNRF76Lqrm7pCknSwBqn3ltW5gSJ9f1Yj+3nn6SjPPbZLPLtj+GofSDh96SxiFzYsigiDcM0Ju72Lgnpx+KQ93ji9F9i56jW8UH/aA5QCIi8pur6er4HP8jwgHwKIleFhSe7OLg7nynrnn0yHr/SiGVmSR0MDLZfv9ta6e1vd7NO2I34qb5ot95ud3y7/ho5n7Iasvy34iZZ5t22TH5WEVYIfvLxXCvs9TliIwbGh0DkOEtFle+jd2XJjYwI7uJhaCKgeTng
DKIM-Signature: a=rsa-sha256; bh=w1cgGmsKgsFgXjnVklCilLEJy0QZDCQSqgmfpoUBKq8=;
 c=relaxed/relaxed; d=axos-project.com; h=From; s=ovhmo-selector-1;
 t=1796842587; v=1;
 b=QEoqX97zcgrNwKS/UBUI/nkoABmHg2mphXz0NGLfI6FspEzE9U6Uaug8IRxtzymNRxYv3WtH
 1EWFfWBaGpPkReyyCruShutd05+IscHijgb2GXN9oWdtR4UjnkGvwmq0YRG4CPVNzE5P3wNeL1M
 dEnRLiRSmodH/tA4LiaFo1SUzAqQxef4bJ7Q/75PWPRN7xipvVETjTAHdTzT9rNrvSyJQOgL9Ex
 oluj8L50XExBFAL1jylpx57cu0/yQyt6sw2SaosVGKXcGTwmi2pIE3QIOvU0qSs8ucv4XAkzbHy
 WGxYzx6bnkQbctWzdBZHJ8pN91t8A36mUpGq2GZvXPvaA==

In sensor_hub_input_attr_get_raw_value(), hsdev->pending.raw_data and
hsdev->pending.raw_size are read and freed without holding data->lock,
racing against concurrent input reports in sensor_hub_raw_event().
Additionally, dereferencing raw_data directly as u16/s16/u32 assumes
natural alignment on a kmalloc'd byte stream.

Snapshot and clear the pending buffer pointers under data->lock before
freeing, protect pending.status clearing in
sensor_hub_input_attr_read_values(), and use get_unaligned_le16() /
get_unaligned_le32() to decode multi-byte values safely.

Signed-off-by: LeVraiArdox <ardox@axos-project.com>
---
 drivers/hid/hid-sensor-hub.c | 55 +++++++++++++++++++++++-------------
 1 file changed, 35 insertions(+), 20 deletions(-)

diff --git a/drivers/hid/hid-sensor-hub.c b/drivers/hid/hid-sensor-hub.c
index 6470a290e..1905c1dda 100644
--- a/drivers/hid/hid-sensor-hub.c
+++ b/drivers/hid/hid-sensor-hub.c
@@ -12,6 +12,7 @@
 #include <linux/list.h>
 #include <linux/hid-sensor-ids.h>
 #include <linux/hid-sensor-hub.h>
+#include <linux/unaligned.h>
 #include "hid-ids.h"
 
 #define HID_SENSOR_HUB_ENUM_QUIRK	0x01
@@ -335,7 +336,9 @@ int sensor_hub_input_attr_read_values(struct hid_sensor_hub_device *hsdev,
 		else if (cycles < 0)
 			ret = cycles;
 
+		spin_lock_irqsave(&data->lock, flags);
 		hsdev->pending.status = false;
+		spin_unlock_irqrestore(&data->lock, flags);
 	}
 	mutex_unlock(hsdev->mutex_ptr);
 
@@ -375,29 +378,41 @@ int sensor_hub_input_attr_get_raw_value(struct hid_sensor_hub_device *hsdev,
 	hid_hw_request(hsdev->hdev, report, HID_REQ_GET_REPORT);
 	mutex_unlock(&data->mutex);
 	if (flag == SENSOR_HUB_SYNC) {
+		u8 *raw_buf;
+		int raw_sz;
+
 		wait_for_completion_interruptible_timeout(
 						&hsdev->pending.ready, HZ*5);
-		switch (hsdev->pending.raw_size) {
-		case 1:
-			if (is_signed)
-				ret_val = *(s8 *)hsdev->pending.raw_data;
-			else
-				ret_val = *(u8 *)hsdev->pending.raw_data;
-			break;
-		case 2:
-			if (is_signed)
-				ret_val = *(s16 *)hsdev->pending.raw_data;
-			else
-				ret_val = *(u16 *)hsdev->pending.raw_data;
-			break;
-		case 4:
-			ret_val = *(u32 *)hsdev->pending.raw_data;
-			break;
-		default:
-			ret_val = 0;
-		}
-		kfree(hsdev->pending.raw_data);
+		spin_lock_irqsave(&data->lock, flags);
+		raw_buf = hsdev->pending.raw_data;
+		raw_sz = hsdev->pending.raw_size;
+		hsdev->pending.raw_data = NULL;
+		hsdev->pending.raw_size = 0;
 		hsdev->pending.status = false;
+		spin_unlock_irqrestore(&data->lock, flags);
+
+		if (raw_buf) {
+			switch (raw_sz) {
+			case 1:
+				if (is_signed)
+					ret_val = *(s8 *)raw_buf;
+				else
+					ret_val = *(u8 *)raw_buf;
+				break;
+			case 2:
+				if (is_signed)
+					ret_val = (s16)get_unaligned_le16(raw_buf);
+				else
+					ret_val = get_unaligned_le16(raw_buf);
+				break;
+			case 4:
+				ret_val = get_unaligned_le32(raw_buf);
+				break;
+			default:
+				ret_val = 0;
+			}
+			kfree(raw_buf);
+		}
 	}
 	mutex_unlock(hsdev->mutex_ptr);
 
-- 
2.56.1

