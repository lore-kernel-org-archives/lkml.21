Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028510;
	b=BC8zXg0JMfyXfpZDc6EU1lZB/Gc5MRcXElUWjWkpKtDRa5frGumjaO488JLgWm6hNyWY
	 d+A2iBSwHcZAqYUhSgGCxeTKH54HbIUJdQimEsqxLvxJRPklmnXrp53WSXrBZAWsSUi3l
	 NLylZCW2Qx6wORWQu9v2h33snci6WoZoDYGk3OAphQ/LSjjKT1027/xfhoWLJ5cPaorVi
	 mkJX56Du7cW+c2LUVkLSbxjcVXWULs5enfrffWnaGSGaVviqN/N6N5S6ktsD8hhw+2Ipc
	 UvWTso+L0XhBSEAxZKa65/zlAvvRtx6Xi2rRmOLfrnfJLuOD1PDzQV2PO7Wx7ZdUHSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028510;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tnbV5qoe9+GEZgB/wgtL5UsZ5QCcZeMUJ7RBe0ZEpRU=;
	b=KxFOxLtRoB7ZooHAng/RZqStz54QwNDpjpsonZPn8Lj02twZDf2LsxoG+2FPDY+IiaUP
	 twG1eKckAZKrprTbenNns1lpqAzFMSzxWiXNFlzzLwzk6nTNx7pmyKf9BygmPm6I1LS+W
	 RHCCgJ2dOr/kCYp7Wt0qSgfYyL2LyCe6XYrs6fPBstgmYkRPijaRmy3iMPtCzc/qrrs0C
	 xKV+9hbD9sduxCMyTXI0s0wv40/pi8l50rpVdSFm72aXYWdpNHZgp6KHkBDzHPv1hSpRY
	 EwDzDMypqJTHa/qX7oV8utaBiM80Uxmy3kbVGdnFdmK8Ec+Y2YeQ30nthQzwyc/D/mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=VGNdrDty;
	arc=none smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 013F560A2607
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:21:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 013F560A2607
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=VGNdrDty
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6d0207e15b8so2454024a12.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 04:21:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028508; x=1798633308; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tnbV5qoe9+GEZgB/wgtL5UsZ5QCcZeMUJ7RBe0ZEpRU=;
        b=VGNdrDtyJSBmqHMRdfiHaNGC0wFCTEx0QQ4ryY/WW5T/G0SliMr76SVTE6K+fIc7G0
         ZeUc9PvJAA9dMpcAoOc+S02MOPEVHlJ1vb360SFsW+YsypCSGQTa+EsrLPb7lhiGkNC2
         MCtVe72WmoisAqKCTQBVqW80GpDjBTvFhJfhEwwp3vERGen5HunT42U7YIv2lWSiowG6
         qreo39yRVcGqfQ1oaFs+N5rv4K2Ipkgxt1FG4J/657PvlgR8e1EPFb3MNa6qjha3A4IG
         +faunVHYPC40zGYHeCsONRu9Hx16LQoeKCfGDhl2Z/I9AAAL4wgfuSlfq/Ewfg6dKYc/
         OFJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028508; x=1798633308;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tnbV5qoe9+GEZgB/wgtL5UsZ5QCcZeMUJ7RBe0ZEpRU=;
        b=Hl7d5HfXSi7CrHhDJvA1oP62aW7Lr+QjabaavkJpyTHOAkUZzAX/eqaWdPLxDYJ2u7
         k3jSI4iE5MIzsTtlRSCxIwsyZNz7IahZFo9NAamuDP8eZi6ZPhmUiWgFWWaMi9GUu8h3
         XISiifu2Q+2y5CV2U05OuOrO8p8RsVuuR3LtFLHWN5NvDnqKypsRViNlZefmTNov/LZa
         KI4YbkfOmbv2mfGtPADO8ELNLgrmhQgIKK1mnt3ibBO4fnh7/vjFI4r9sGdYCrsqNa8Z
         BzWuxLBCj2QieFdmUrc/741A3w/nCxaW3SDFquCjBqZDtB0PzW38CmDkrtnvm6fLmMMR
         nXqQ==
X-Forwarded-Encrypted: i=1; AL+hErFOnJrCC2ehRS9lxCJ3BV4EF04ctLQgA8PLxc4n5O3AWDAyRIgWfVxTiXvbQBhLwz7aY3acFIr2ape5Mo4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFLjzztBbM2UzpI0g6FqLzg/PPJsC5P2IX1IPF+QoYhIS8wirzV
	aNRLBwWJviBeM9X3Z/CRVRzfTN7+MuUrojA7THv5LgH+JwYX8c0V2/UDV89a1rYslQ==
X-Gm-Gg: AZFdTZeZYMpxSrHFQyEGem/qRDIGTHDCuhc0/AZdKQnXwXBsaWCWNNFAsdYOBzE35I/
	t5jVXc/7l8KvoaJQCZbzzMqLvgx5Q+5PfvkVpI72o6TleWwNsfyT6Kt//jHI4MKWFb9SayYFv3I
	rl/2r9pfYaBo8YYEMfDdR8ij7des1jrghAQA6n5CcvormiRcNNFhhGAzNeYpt2ck6nj2WeYrBra
	4v0xByMLMN9mT9ZkAEmAiy1kWhNLGCoOkSSrIpQb0xWsa5TrDvn5m3kA02OzU5SSLfuhmgsSApH
	IUoMdNgXNnT73VG/hmzEs471TfgxfJo+AKuUEPe41H2XG52R6gXGhFsECMkd6Qidsb5/qOSRHBW
	+odYL2WdSVfRfLcY0eBft0ZWS7T7wYt6ByyJwUIKWKc5DEpPxyXcg/Ihw/uTFaYG0Fss/Df26JZ
	aif6jhtMkZhqJAe6i6lVjn9QO8dWee+FM9UfBUzWvu1RB8LNnsdtewsFjDH6+qtaMpt2NIbTXj9
	b3qv46lMIlSKRIsRj646MOdrJilgAnbmh4iXCOZGudTTjFHiPDC/ODMdDzYcu/7bM0JAGC9713R
	lEoeQWlRBpBmKCiFrPh4A2ZFB4nim4+ue4KqH9Rwm+c8IkqXRxondWMYC0ElT4qFGBMY6mofvW9
	8s4F5QtfM8iMoSi2ysjrjXZSyualZZhYBZzIfESlsqKiB2rv+m2gqGbxoxGgmtLw2/N+WUFA+/5
	cpQCZMpG3i2fd1LrmX9CDpvVtiVdX2SkFcqssGXffW2QrzsFgY+tuM1IrrQA43Fz78FVHHQFi0L
	3+G1b06FLR/6o6fh7SF0IbgVc8WnrjhRCs2VGSc2D445vD61JYitGPLxWs4lstTBlGeVe2U/YZp
	glJa9AU+l6AivRyRrj7CXKlNteZ/ywaDiqQUJmWJF0e2WpanuS3nw/Q=
X-Received: by 2002:a05:6402:42d5:b0:6b8:7e86:3eb0 with SMTP id 4fb4d7f45d1cf-6d30083c55amr3158988a12.40.1798028508398;
        Wed, 23 Dec 2026 04:21:48 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cf94c8ecbesm3016221a12.30.2026.12.23.04.21.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:48 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Kalle Valo <kvalo@kernel.org>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Sven Eckelmann <sven@narfation.org>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	John Crispin <john@phrozen.org>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>
Subject: [PATCH ath-next 5/6] wifi: ath11k: check the length of the extended service bitmap
Date: Wed, 23 Dec 2026 13:21:37 +0100
Message-ID: <eddc0bf9bb4602fe83643ca33eb1a3faaf058da1.1798010039.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798010039.git.julius@bairaktaris.de>
References: <cover.1798010039.git.julius@bairaktaris.de>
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

ath11k_wmi_tlv_services_parser() reads four words from the array TLV of
the service available event. ath11k_wmi_tlv_iter() only ensures that the
TLV lies within the event, and there is no minimum length for this tag.
If the firmware sends fewer words, the driver reads past the TLV and
takes services from whatever follows in the buffer.

Read only the words that the TLV holds.

Fixes: e2e23a791745 ("ath11k: add support for extended wmi service bit")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/wmi.c | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/wmi.c b/drivers/net/wireless/ath/ath11k/wmi.c
index 82f85df481cbf..7c39f712083e8 100644
--- a/drivers/net/wireless/ath/ath11k/wmi.c
+++ b/drivers/net/wireless/ath/ath11k/wmi.c
@@ -8159,7 +8159,7 @@ static int  ath11k_wmi_tlv_services_parser(struct ath11k_base *ab,
 {
 	const struct wmi_service_available_event *ev;
 	u32 *wmi_ext2_service_bitmap;
-	int i, j;
+	int i, j, words;
 
 	switch (tag) {
 	case WMI_TAG_SERVICE_AVAILABLE_EVENT:
@@ -8183,20 +8183,19 @@ static int  ath11k_wmi_tlv_services_parser(struct ath11k_base *ab,
 		break;
 	case WMI_TAG_ARRAY_UINT32:
 		wmi_ext2_service_bitmap = (u32 *)ptr;
+		words = len / sizeof(u32);
 		for (i = 0, j = WMI_MAX_EXT_SERVICE;
-			i < WMI_SERVICE_SEGMENT_BM_SIZE32 && j < WMI_MAX_EXT2_SERVICE;
-			i++) {
+		     i < words && j < WMI_MAX_EXT2_SERVICE; i++) {
 			do {
 				if (wmi_ext2_service_bitmap[i] &
 				    BIT(j % WMI_AVAIL_SERVICE_BITS_IN_SIZE32))
 					set_bit(j, ab->wmi_ab.svc_map);
 			} while (++j % WMI_AVAIL_SERVICE_BITS_IN_SIZE32);
-		}
 
-		ath11k_dbg(ab, ATH11K_DBG_WMI,
-			   "wmi_ext2_service__bitmap  0:0x%04x, 1:0x%04x, 2:0x%04x, 3:0x%04x",
-			   wmi_ext2_service_bitmap[0], wmi_ext2_service_bitmap[1],
-			   wmi_ext2_service_bitmap[2], wmi_ext2_service_bitmap[3]);
+			ath11k_dbg(ab, ATH11K_DBG_WMI,
+				   "wmi_ext2_service_bitmap %d: 0x%08x\n",
+				   i, wmi_ext2_service_bitmap[i]);
+		}
 		break;
 	}
 	return 0;
-- 
2.53.0

