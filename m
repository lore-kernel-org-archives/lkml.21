Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.88.38.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796993373;
	b=TTjXBK6/MAoZi73zhocgiRIbDI4vX0wnndbsTbOUeaK9Qkk9+zlbBqwZJjpOcdBiuSxq
	 zr/CuB0XNUa2Pge6tBQ05HnVgDYt/Z/IsdKn5gQFyC5F5DfyHrsX+Ez6y8dZDVDDjm0DE
	 4OUydo5O5+bd7fugnkUthvZVPDreWQQP/9/I78+iWRJAJI4gig6Uk6BIjE0oe2rbYEclO
	 sf6EUz6SSpUmu0Zv1vefGpqHJ0ibMWwzpk1+abptPmWf3S0wJI+zmgXTAYqQHGrIf6bm+
	 Yr1P2OZOP/arZuA2dBSyMWfWe1GvdpiB8Awu/7D0d9JNLw3e67A2iokJgKNqVTE04SA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796993373;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=2Dq2/BAuh1/fUNAOOk5mrZehrmatnjlyV1ZQgaaqhmw=;
	b=O3ihRMsgKPcxug6r4GXOhDTxqpi91BlD1oszh0j0FXtCzV+X/fR5K6mOfuu7kMvvHDQ3
	 E+nFsTx8liPNHiPSv+skc+TcS+ndKOs89+5xmInp/yBMpRWtUeYb+96Kcg1dPZXGMg5kN
	 S9P14J6hBHdELWOJPy5EvniPbX0zkvSBl6Eug28pOKDghVZJMj2qPAzfLL7CfQKthMebs
	 p6ODyEmM770QAuh1Cuk18hD//F5OPozFpFMYuxbMPkQtmcpiulkUTSrHPREzWHwMqVivv
	 pZGNnxG3O26SjkUrrbcYPcR25KQmKups19S7omNZpr3REtistiI0+OOVRgHeGEgMpDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=simonwunderlich.de;
	spf=pass smtp.mailfrom=simonwunderlich.de;
	dkim=pass header.d=simonwunderlich.de header.i=@simonwunderlich.de header.a=rsa-sha256 header.s=09092022 header.b="cRass/IQ";
	arc=none smtp.remote-ip=23.88.38.48
Received: from mail.simonwunderlich.de (mail.simonwunderlich.de [23.88.38.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 5293D606A696;
	Fri, 11 Dec 2026 12:49:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5293D606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=simonwunderlich.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=simonwunderlich.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=simonwunderlich.de header.i=@simonwunderlich.de header.a=rsa-sha256 header.s=09092022 header.b=cRass/IQ
Received: by mail.simonwunderlich.de (Postfix) id 5C213FA0B2;
	Fri, 11 Dec 2026 13:49:24 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=simonwunderlich.de;
	s=09092022; t=1796993364;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=2Dq2/BAuh1/fUNAOOk5mrZehrmatnjlyV1ZQgaaqhmw=;
	b=cRass/IQ7OgINhFASfFglxl05jpFJG526q7gV5d7G/SxmSiQCwzdPB0ZOiNaEpLYRUcLJ7
	BL4/FNJR8XK7z+96lx9jRaXAbu/SmbaaG6358hSDHJw+5fbc3CcT9rc8PBiorYUrAHGJ27
	S7suE5JZpM29JjIpt8oPlt30itHi5oPPIYcQIbT4AsC6St9Jo8IN3Sx2BCWD0fTTDx5r3k
	XwWDjl/VUCSye8+bupOJuWeRejWVabWKAIGjD9/G35X3z9YyvnDU0Ww1816noGHZUGwuwU
	CttSVXLpBJk9I+70BWNPF5zkJoDRvdTD5zzwznYCKbBQXdThfdrP7TKmBjb9Rg==
From: Benjamin Koerner <bk@simonwunderlich.de>
Date: Fri, 11 Dec 2026 13:49:04 +0100
Subject: [PATCH RFC mt76-next v2 1/2] wifi: make ath spectrum capture
 format reusable
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-spectrum-scan-v2-1-7026ec84466e@simonwunderlich.de>
References: <20261211-spectrum-scan-v2-0-7026ec84466e@simonwunderlich.de>
In-Reply-To: <20261211-spectrum-scan-v2-0-7026ec84466e@simonwunderlich.de>
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Ryder Lee <ryder.lee@mediatek.com>, Shayne Chen <shayne.chen@mediatek.com>, 
 Sean Wang <sean.wang@mediatek.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Jeff Johnson <jjohnson@kernel.org>, 
 Loic Poulain <loic.poulain@oss.qualcomm.com>, 
 =?utf-8?q?Toke_H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>, 
 Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 ath10k@lists.infradead.org, ath11k@lists.infradead.org, 
 sw@simonwunderlich.de, se@simonwunderlich.de, 
 Benjamin Koerner <bk@simonwunderlich.de>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796993345; l=8833;
 i=bk@simonwunderlich.de; s=20261103; h=from:subject:message-id;
 bh=hBNdLWOtfqe7WmCPsytt3GO+Kic3msbOPVFu2TYgIAk=;
 b=SJdhVfXMUgjVFVdFWVmSNnkkqDkl12j1GUjb6LSyMRHMo4nViGTJz6b7ofGp2WWy8o5LMRMsj
 JhRnC0bjkhhBRGa0r4/vrlVgPmfbm8JUwPRCduZ5tnCrMFwBA0bO3CB
X-Developer-Key: i=bk@simonwunderlich.de; a=ed25519;
 pk=Dd/DPZ82OeVumY2cEyhZKmp8gPSUlDQq4ZNsviCZcss=

To be able to reuse the TLV-based spectrum capture format used for the
spectral scan feature of ath wifi driver family, move definitions to a
common header file and replace ath-specific naming.

Signed-off-by: Benjamin Koerner <bk@simonwunderlich.de>
---
 MAINTAINERS                                      |  2 ++
 drivers/net/wireless/ath/ath10k/spectral.c       |  4 +--
 drivers/net/wireless/ath/ath11k/spectral.c       |  4 +--
 drivers/net/wireless/ath/ath9k/common-spectral.c | 14 +++++------
 drivers/net/wireless/ath/ath9k/debug.h           |  2 +-
 drivers/net/wireless/ath/spectral_common.h       | 31 +++++-------------------
 include/net/spectrum.h                           | 24 ++++++++++++++++++
 7 files changed, 44 insertions(+), 37 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 4d56a30eb0e7..65e7307dff4a 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -123,6 +123,7 @@ F:	include/linux/ieee80211.h
 F:	include/net/cfg80211.h
 F:	include/net/ieee80211_radiotap.h
 F:	include/net/iw_handler.h
+F:	include/net/spectrum.h
 F:	include/net/wext.h
 F:	include/uapi/linux/nl80211.h
 N:	include/uapi/linux/nl80211-.*
@@ -19639,6 +19640,7 @@ X:	include/net/cfg80211.h
 X:	include/net/ieee80211_radiotap.h
 X:	include/net/iw_handler.h
 X:	include/net/mac80211.h
+X:	include/net/spectrum.h
 X:	include/net/wext.h
 X:	net/9p/
 X:	net/batman-adv/
diff --git a/drivers/net/wireless/ath/ath10k/spectral.c b/drivers/net/wireless/ath/ath10k/spectral.c
index 2240994390ed..5616c9c3d149 100644
--- a/drivers/net/wireless/ath/ath10k/spectral.c
+++ b/drivers/net/wireless/ath/ath10k/spectral.c
@@ -9,7 +9,7 @@
 #include "wmi-ops.h"
 
 static void send_fft_sample(struct ath10k *ar,
-			    const struct fft_sample_tlv *fft_sample_tlv)
+			    const struct spectrum_capture_tlv *fft_sample_tlv)
 {
 	int length;
 
@@ -82,7 +82,7 @@ int ath10k_spectral_process_fft(struct ath10k *ar,
 	reg0 = __le32_to_cpu(fftr->reg0);
 	reg1 = __le32_to_cpu(fftr->reg1);
 
-	length = sizeof(*fft_sample) - sizeof(struct fft_sample_tlv) + bin_len;
+	length = sizeof(*fft_sample) - sizeof(struct spectrum_capture_tlv) + bin_len;
 	fft_sample->tlv.type = ATH_FFT_SAMPLE_ATH10K;
 	fft_sample->tlv.length = __cpu_to_be16(length);
 
diff --git a/drivers/net/wireless/ath/ath11k/spectral.c b/drivers/net/wireless/ath/ath11k/spectral.c
index 03af39071839..b69a85ee0b36 100644
--- a/drivers/net/wireless/ath/ath11k/spectral.c
+++ b/drivers/net/wireless/ath/ath11k/spectral.c
@@ -646,7 +646,7 @@ int ath11k_spectral_process_fft(struct ath11k *ar,
 		return -EINVAL;
 	}
 
-	length = sizeof(*fft_sample) - sizeof(struct fft_sample_tlv) + num_bins;
+	length = sizeof(*fft_sample) - sizeof(struct spectrum_capture_tlv) + num_bins;
 	fft_sample->tlv.type = ATH_FFT_SAMPLE_ATH11K;
 	fft_sample->tlv.length = __cpu_to_be16(length);
 
@@ -686,7 +686,7 @@ int ath11k_spectral_process_fft(struct ath11k *ar,
 
 	if (ar->spectral.rfs_scan)
 		relay_write(ar->spectral.rfs_scan, fft_sample,
-			    length + sizeof(struct fft_sample_tlv));
+			    length + sizeof(struct spectrum_capture_tlv));
 
 	return 0;
 }
diff --git a/drivers/net/wireless/ath/ath9k/common-spectral.c b/drivers/net/wireless/ath/ath9k/common-spectral.c
index 5c8a6a120cb0..8d273f3cb651 100644
--- a/drivers/net/wireless/ath/ath9k/common-spectral.c
+++ b/drivers/net/wireless/ath/ath9k/common-spectral.c
@@ -27,7 +27,7 @@ static s8 fix_rssi_inv_only(u8 rssi_val)
 }
 
 static void ath_debug_send_fft_sample(struct ath_spec_scan_priv *spec_priv,
-				      struct fft_sample_tlv *fft_sample_tlv)
+				      struct spectrum_capture_tlv *fft_sample_tlv)
 {
 	int length;
 	if (!spec_priv->rfs_chan_spec_scan)
@@ -138,14 +138,14 @@ ath_cmn_process_ht20_fft(struct ath_rx_status *rs,
 	struct ath_common *common = ath9k_hw_common(spec_priv->ah);
 	struct ath_hw *ah = spec_priv->ah;
 	struct ath_ht20_mag_info *mag_info;
-	struct fft_sample_tlv *tlv;
+	struct spectrum_capture_tlv *tlv;
 	int i = 0;
 	int ret = 0;
 	int dc_pos = SPECTRAL_HT20_NUM_BINS / 2;
 	u16 magnitude, tmp_mag, length;
 	u8 max_index, bitmap_w, max_exp;
 
-	length = sizeof(fft_sample_20) - sizeof(struct fft_sample_tlv);
+	length = sizeof(fft_sample_20) - sizeof(struct spectrum_capture_tlv);
 	fft_sample_20.tlv.type = ATH_FFT_SAMPLE_HT20;
 	fft_sample_20.tlv.length = __cpu_to_be16(length);
 	fft_sample_20.freq = __cpu_to_be16(freq);
@@ -225,7 +225,7 @@ ath_cmn_process_ht20_fft(struct ath_rx_status *rs,
 	if (ret < 0)
 		return ret;
 
-	tlv = (struct fft_sample_tlv *)&fft_sample_20;
+	tlv = (struct spectrum_capture_tlv *)&fft_sample_20;
 
 	ath_debug_send_fft_sample(spec_priv, tlv);
 
@@ -243,7 +243,7 @@ ath_cmn_process_ht20_40_fft(struct ath_rx_status *rs,
 	struct ath_hw *ah = spec_priv->ah;
 	struct ath9k_hw_cal_data *caldata = ah->caldata;
 	struct ath_ht20_40_mag_info *mag_info;
-	struct fft_sample_tlv *tlv;
+	struct spectrum_capture_tlv *tlv;
 	int dc_pos = SPECTRAL_HT20_40_NUM_BINS / 2;
 	int i = 0;
 	int ret = 0;
@@ -259,7 +259,7 @@ ath_cmn_process_ht20_40_fft(struct ath_rx_status *rs,
 	else
 		ext_nf = ATH_DEFAULT_NOISE_FLOOR;
 
-	length = sizeof(fft_sample_40) - sizeof(struct fft_sample_tlv);
+	length = sizeof(fft_sample_40) - sizeof(struct spectrum_capture_tlv);
 	fft_sample_40.tlv.type = ATH_FFT_SAMPLE_HT20_40;
 	fft_sample_40.tlv.length = __cpu_to_be16(length);
 	fft_sample_40.freq = __cpu_to_be16(freq);
@@ -402,7 +402,7 @@ ath_cmn_process_ht20_40_fft(struct ath_rx_status *rs,
 	if (ret < 0)
 		return ret;
 
-	tlv = (struct fft_sample_tlv *)&fft_sample_40;
+	tlv = (struct spectrum_capture_tlv *)&fft_sample_40;
 
 	ath_debug_send_fft_sample(spec_priv, tlv);
 
diff --git a/drivers/net/wireless/ath/ath9k/debug.h b/drivers/net/wireless/ath/ath9k/debug.h
index 804e2a0a0c20..b7f051a42a6b 100644
--- a/drivers/net/wireless/ath/ath9k/debug.h
+++ b/drivers/net/wireless/ath/ath9k/debug.h
@@ -22,7 +22,7 @@
 
 struct ath_txq;
 struct ath_buf;
-struct fft_sample_tlv;
+struct spectrum_capture_tlv;
 
 #ifdef CONFIG_ATH9K_DEBUGFS
 #define TX_STAT_INC(sc, q, c)	 do { (sc)->debug.stats.txstats[q].c++; } while (0)
diff --git a/drivers/net/wireless/ath/spectral_common.h b/drivers/net/wireless/ath/spectral_common.h
index fe187c1fbeb0..6b66ecf746df 100644
--- a/drivers/net/wireless/ath/spectral_common.h
+++ b/drivers/net/wireless/ath/spectral_common.h
@@ -14,6 +14,8 @@
  * OR IN CONNECTION WITH THE USE OR PERFORMANCE OF THIS SOFTWARE.
  */
 
+#include <net/spectrum.h>
+
 #ifndef SPECTRAL_COMMON_H
 #define SPECTRAL_COMMON_H
 
@@ -25,29 +27,8 @@
  */
 #define SPECTRAL_ATH10K_MAX_NUM_BINS		256
 
-/* FFT sample format given to userspace via debugfs.
- *
- * Please keep the type/length at the front position and change
- * other fields after adding another sample type
- *
- * TODO: this might need rework when switching to nl80211-based
- * interface.
- */
-enum ath_fft_sample_type {
-	ATH_FFT_SAMPLE_HT20 = 1,
-	ATH_FFT_SAMPLE_HT20_40,
-	ATH_FFT_SAMPLE_ATH10K,
-	ATH_FFT_SAMPLE_ATH11K
-};
-
-struct fft_sample_tlv {
-	u8 type;	/* see ath_fft_sample */
-	__be16 length;
-	/* type dependent data follows */
-} __packed;
-
 struct fft_sample_ht20 {
-	struct fft_sample_tlv tlv;
+	struct spectrum_capture_tlv tlv;
 
 	u8 max_exp;
 
@@ -65,7 +46,7 @@ struct fft_sample_ht20 {
 } __packed;
 
 struct fft_sample_ht20_40 {
-	struct fft_sample_tlv tlv;
+	struct spectrum_capture_tlv tlv;
 
 	u8 channel_type;
 	__be16 freq;
@@ -93,7 +74,7 @@ struct fft_sample_ht20_40 {
 } __packed;
 
 struct fft_sample_ath10k {
-	struct fft_sample_tlv tlv;
+	struct spectrum_capture_tlv tlv;
 	u8 chan_width_mhz;
 	__be16 freq1;
 	__be16 freq2;
@@ -112,7 +93,7 @@ struct fft_sample_ath10k {
 } __packed;
 
 struct fft_sample_ath11k {
-	struct fft_sample_tlv tlv;
+	struct spectrum_capture_tlv tlv;
 	u8 chan_width_mhz;
 	s8 max_index;
 	u8 max_exp;
diff --git a/include/net/spectrum.h b/include/net/spectrum.h
new file mode 100644
index 000000000000..0ef47d9aa119
--- /dev/null
+++ b/include/net/spectrum.h
@@ -0,0 +1,24 @@
+/* SPDX-License-Identifier: ISC */
+
+#include <linux/types.h>
+
+/* Spectrum capture format given to userspace via debugfs.
+ *
+ * Please keep the type/length at the front position and change
+ * other fields after adding another sample type
+ *
+ * TODO: this might need rework when switching to nl80211-based
+ * interface.
+ */
+enum spectrum_capture_type {
+	ATH_FFT_SAMPLE_HT20 = 1,
+	ATH_FFT_SAMPLE_HT20_40,
+	ATH_FFT_SAMPLE_ATH10K,
+	ATH_FFT_SAMPLE_ATH11K,
+};
+
+struct spectrum_capture_tlv {
+	u8 type;	/* see spectrum_capture_type */
+	__be16 length;
+	/* type dependent data follows */
+} __packed;

-- 
2.47.3

