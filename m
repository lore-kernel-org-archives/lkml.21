Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797955712;
	b=MmV6fQT70Ho6GztyN22a83i9Fr4TlStO9f7L1ePsOghjJ8EGAQVmJhHfsT1hPPGSXvNN
	 94EFJ1+mSXLugEaGs442kcbSSGwDya0r+B3p4inbzO7JjwsP3cn4evSXVX+KEmjWFJovL
	 NhaoPzJmBjbLzHGZqrTF0L+Qa8KBongJD8UGe82+0tzN+0tb7oC+LOg1o1+BdST8DoM5k
	 AMrXEqXibR7Txh4IrC3dVaNTG03QuqjqhV6Ra388X5LZo+J2cF3NltareAIt6gbIoT0jM
	 rMrGkyScOyrWLKH8jotqVSEfKcLQMCTbFrZjjZj/seYOVFdlbvbk/4jwGlnkwb1jGcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955712;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5yXOZ5aq5+Mu/9jUyUUOx6NsSRORNIE5+ScpTLFsVLM=;
	b=g5gLspOD7i821Sgs+T0oUQ4xOcHbdHhd2sVOGmb6WCSi6i8jYPFPjDv3XMM6juKigQvd
	 Il4BbCYWhpb8NL2h6t5W0BV7UER1M54MANlKCF0sKFRT1CYZSfhox98iHsum2l/5azXgj
	 v4a/RQvxilqqJdtKV5k7XwHHDPOTnilsM7FFLP/cXl+CcUEZ1lEH8WUMJGo4kB08WJP4z
	 40JWtPJSMmXwIyZnlHrjJ0p/yrJ4bPzRmJR1sIrbqgRNjqlmCF+QSQnrGM3QQyTgvBVc6
	 qoaMJeI29uaoW2dZiDT3GhqjzCAYPUJ0a0jNWacNtqNubYJAL3ZHknYLbIT+ocE06Eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gJBIDklG;
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCF2860A383B
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 16:08:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCF2860A383B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gJBIDklG
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6d20e63de73so951137a12.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 08:08:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797955710; x=1798560510; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5yXOZ5aq5+Mu/9jUyUUOx6NsSRORNIE5+ScpTLFsVLM=;
        b=gJBIDklGw6y9LcGyEewQxgh5U0WaF50QAPbIid+Qy43WXSNpnGcBvIDxshaxp/aJQO
         NdvMDIpiCbQM1qvjmrq1moZnQfyr0q1mMB/c7PYvjG9gOi/Cpkf4Z0rmhzBHWmGfvPko
         DOsOOXTV5Hj9+RwoGjVlx5Kpzh9m7VAcI+dQjjwU3q08BTlxYpVl7VfJyls9WiWzXtSY
         i+7uxcdX3bN/YD0MQYet3QxNf49jv3Z+ExNQFdkmN/zSSiWgXSO3W/Qodylr1Exicys5
         IsfupfWcd17PIXsufAM2pYrZ0CaIOUtpYeVq+vMCxwr/lHqdU6ezmHW0GX+Yw8kAZErX
         cdNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797955710; x=1798560510;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5yXOZ5aq5+Mu/9jUyUUOx6NsSRORNIE5+ScpTLFsVLM=;
        b=2iqtgT2eDIkQcLKLcVi7qhT9MN1/L7l5PV+b0mJvh8ABJ0uy9qxjwH3+lA5/z9Zkv+
         HAmeg6b4/zmxDlJSSL5ZsqN2BRcdo37wbYiYMnIeoQNKGsacgG5jb4Xew1zGzAS+hWJJ
         ULI78bGXAvdnBEBGE21Br3EMz2iRB5UyGU6BonjdEYdcRIbT8wRE0lJgOa8V/VI/1sGc
         o+g6sYFLCOvXzRJi4T0Z7/w03/4KQUoKcxE7uGo5TZaqJT9013dUMDULxGub4IaQP+Pf
         aNK7gBqCcGXh0Jd/1rtHJ/YQWVpkRDnNUlA5qx7TbDTIxrhkntQPfhENjkws5WfHiLPO
         nWYA==
X-Forwarded-Encrypted: i=1; AL+hErFgF58BiPc3Gfnavdhfqcr3n8XG3ZNPLoF2bz8EIxSKFG5LrgYHIsJqhSqXR8dQnZrOevZ0GI1zktyxf7U=@vger.kernel.org
X-Gm-Message-State: AB4q+uHsNuyN5S/8MSRZC+AUWJQzdXvws3zXIzIrVV2dVXVwL+Rx7lvd
	iMrfvOT+XupfXP87+AZPKU/rwVwIvOOPT9Th53sMYSaok7J9WEeKrSbRyDVA6y8G7f4=
X-Gm-Gg: AZFdTZeOY7fNdM7Q61t5YD7mF1eIjbIvoSjxom7mPQtgN9Y7q0ksDiFEGj5yKNuH5e6
	DiM1+/36oU3m9vUrNxlYeuvEiApUqZCsT+qUpsnjxqgeFLPPC1qskxD6D68Et2SVu8+vU+XUFbO
	0Qtl2I3KncQcYEkH+mbC5Sy+glYCMSczEm9HEV23IXurk7Rr1wPOzQxlSM4wAGysrrG1lIq9RUv
	YT2cC4/5TzaujVh5uaKRsMTqZ/1dLAC7D7FR7Xs5+B3BePhGV0mWQQMhHSqfPRLL0UNYqn6qMTo
	lEv6OTqbaJhNH3H4fr7UOtPkE9dHPR/OAYF93XOqCstaS6cgGooXs7C0p5YWAJyymlUESz80CRY
	AlQAZ2fhq4fIOKzCsK1RYyxFYp8u3QYqTWieXxlAO8HfTnbm3F9PXQ0579ZilMMArJovSq188Az
	JJkpfDQC8PisatRzPX0RldMMCAo2HBIok6IjW00t/cdO1247vJUt/faUWjY3lAgWY56Ulka/sZO
	fJtuCdm078xObmLR3hDrFqQ0XGj1zdvUy6klDbSFFX+MPtun27TE/yVz5vLru++o9v1ISeYCLpr
	9eeg/1/kMfLIYbvC00uR1djGBeDsGbrrcFVLTSDbhBj/e7NbXJyaPQWg3c4yTdoiHQ+N5VREnVr
	6
X-Received: by 2002:a05:6402:5114:b0:6d2:95aa:b8d with SMTP id 4fb4d7f45d1cf-6d2ff9c7777mr1522809a12.27.1797955710179;
        Tue, 22 Dec 2026 08:08:30 -0800 (PST)
Received: from kordpc.lan ([80.248.138.39])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2c935e5a7sm793765a12.18.2026.12.22.08.08.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:08:29 -0800 (PST)
From: Kordian Chmielewski <kudzo51@gmail.com>
To: linux-wireless@vger.kernel.org
Cc: Arend van Spriel <arend.vanspriel@broadcom.com>,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH wireless-next 12/13] wifi: brcmfmac: add the version 2 scan parameters of PCIe-IPC firmware
Date: Tue, 22 Dec 2026 17:08:15 +0100
Message-ID: <20261222160816.946121-13-kudzo51@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222160816.946121-1-kudzo51@gmail.com>
References: <20261222160816.946121-1-kudzo51@gmail.com>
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

The BCM43684 firmware reports version 2 of the scan parameters, like
Cypress firmware does, but the layout is not the same. It has the fields of
version 1 first, followed by the version, the length and three new fields.
With the Cypress layout, every scan fails:

  brcmf_run_escan: error (-52)

Add the layout, which is wl_scan_params_v2 in wlioctl.h of Broadcom's DHD
driver (ISC license).

Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>
---
 .../broadcom/brcm80211/brcmfmac/bus.h         |  5 ++
 .../broadcom/brcm80211/brcmfmac/fwil_types.h  | 24 ++++++
 .../broadcom/brcm80211/brcmfmac/scan_param.c  | 76 +++++++++++++++++++
 3 files changed, 105 insertions(+)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/bus.h b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/bus.h
index ad37f766a135..4159db562bee 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/bus.h
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/bus.h
@@ -197,6 +197,11 @@ struct brcmf_bus {
 void brcmf_bus_cancel_reset_work(struct brcmf_bus *bus_if);
 void brcmf_bus_allow_reset_work(struct brcmf_bus *bus_if);
 
+static inline bool brcmf_bus_is_ipc(struct brcmf_bus *bus)
+{
+	return bus->proto_type == BRCMF_PROTO_MSGBUF && bus->msgbuf->ipc;
+}
+
 /*
  * callback wrappers
  */
diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/fwil_types.h b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/fwil_types.h
index 37d9414546d5..3c98bd30b010 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/fwil_types.h
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/fwil_types.h
@@ -461,6 +461,30 @@ struct brcmf_scan_params_v2_le {
 	};
 };
 
+/* Version 2 of the BCM43684 firmware, wl_scan_params_v2 in wlioctl.h of
+ * Broadcom's DHD driver: the fields of version 1, followed by the new ones.
+ */
+struct brcmf_scan_params_ipc_v2_le {
+	struct brcmf_ssid_le ssid_le;
+	u8 bssid[ETH_ALEN];
+	s8 bss_type;
+	u8 scan_type;
+	__le32 nprobes;
+	__le32 active_time;
+	__le32 passive_time;
+	__le32 home_time;
+	__le32 channel_num;
+	__le16 version;
+	__le16 length;		/* of the structure with one channel */
+	__le32 scan_type_2;
+	__le32 ssid_type;
+	__le32 n_short_ssid;
+	union {
+		__le16 padding;
+		DECLARE_FLEX_ARRAY(__le16, channel_list);
+	};
+};
+
 struct brcmf_scan_params_v3_le {
 	__le16 version;
 	__le16 length;
diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/scan_param.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/scan_param.c
index 43e0fd16f1ad..2b5372ba9a43 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/scan_param.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/scan_param.c
@@ -8,6 +8,7 @@
 #include <linux/string.h>
 #include <net/cfg80211.h>
 
+#include "bus.h"
 #include "cfg80211.h"
 #include "core.h"
 #include "debug.h"
@@ -235,6 +236,79 @@ brcmf_scan_param_get_prepped_struct_v2(struct brcmf_cfg80211_info *cfg,
 	return params_le;
 }
 
+static void *
+brcmf_scan_param_get_prepped_struct_ipc(struct brcmf_cfg80211_info *cfg,
+					u32 *struct_size,
+					struct cfg80211_scan_request *request)
+{
+	struct brcmf_scan_params_ipc_v2_le *params_le;
+	u32 params_size;
+	u32 n_channels;
+	u32 n_ssids;
+	u32 length;
+	u8 scan_type = BRCMF_SCANTYPE_ACTIVE;
+
+	length = offsetof(struct brcmf_scan_params_ipc_v2_le, channel_list);
+	params_size = brcmf_scan_param_tail_size(request, length);
+	params_le = kzalloc(params_size, GFP_KERNEL);
+	if (!params_le)
+		return NULL;
+
+	params_le->version = cpu_to_le16(BRCMF_SCAN_PARAMS_VERSION_V2);
+	params_le->length = cpu_to_le16(sizeof(*params_le));
+	brcmf_scan_param_set_defaults(params_le->bssid,
+				      &params_le->bss_type,
+				      &params_le->channel_num,
+				      &params_le->nprobes,
+				      &params_le->active_time,
+				      &params_le->passive_time,
+				      &params_le->home_time);
+
+	if (!request) {
+		length += sizeof(u16);
+		params_le->channel_num = cpu_to_le32(1);
+		params_le->channel_list[0] = cpu_to_le16(-1);
+		goto done;
+	}
+
+	n_ssids = request->n_ssids;
+	n_channels = request->n_channels;
+
+	if (n_channels > 0) {
+		length += roundup(sizeof(u16) * n_channels, sizeof(u32));
+		brcmf_scan_param_copy_chanspecs(cfg, params_le->channel_list,
+						request->channels, n_channels);
+	} else {
+		brcmf_dbg(SCAN, "Scanning all channels\n");
+	}
+
+	if (n_ssids > 0) {
+		char *ptr;
+		u32 offset;
+
+		offset = offsetof(struct brcmf_scan_params_ipc_v2_le,
+				  channel_list) + n_channels * sizeof(u16);
+		offset = roundup(offset, sizeof(u32));
+		length += sizeof(struct brcmf_ssid_le) * n_ssids;
+		ptr = (char *)params_le + offset;
+		brcmf_scan_param_copy_ssids(ptr, request->ssids, n_ssids);
+	} else {
+		brcmf_dbg(SCAN, "Performing passive scan\n");
+		scan_type = BRCMF_SCANTYPE_PASSIVE;
+	}
+
+	if (request->flags & NL80211_SCAN_FLAG_LOW_PRIORITY)
+		scan_type |= BRCMF_SCANFLAGS_LOW_PRIO;
+	params_le->scan_type = scan_type;
+	params_le->channel_num =
+		cpu_to_le32((n_ssids << BRCMF_SCAN_PARAMS_NSSID_SHIFT) |
+			    (n_channels & BRCMF_SCAN_PARAMS_COUNT_MASK));
+
+done:
+	*struct_size = length;
+	return params_le;
+}
+
 static void *
 brcmf_scan_param_get_prepped_struct_v3(struct brcmf_cfg80211_info *cfg,
 				       u32 *struct_size,
@@ -394,6 +468,8 @@ int brcmf_scan_param_setup_for_version(struct brcmf_pub *drvr, u32 version)
 		break;
 	case 2:
 		drvr->scan_param_handler.get_struct_for_request =
+			brcmf_bus_is_ipc(drvr->bus_if) ?
+			brcmf_scan_param_get_prepped_struct_ipc :
 			brcmf_scan_param_get_prepped_struct_v2;
 		break;
 	case 3:
-- 
2.56.1

