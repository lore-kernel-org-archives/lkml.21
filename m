Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796745328;
	b=QLHoUfUt4a/hisxam4/YYL1S9jfbHliBJ5bRAKA5wqOr9l21K8SBTywR5KJMaPF+d9Fz
	 ROc2kwRD62G0YABRmzaDrPauKFR3MLx6kURjgAvQSIm2bNeFUr4kP+VC/FfkxK0mG6tgv
	 wL1/ZV/AlbWFMHHWTf5MqU8bKfiugQUwLtRoL4unWgCLgaVRGi2cXRWrANVzxVFwE+YBG
	 nuN/FiaO6lRZiUDx3VCSJd1/Fvnth+yKDZca8QF/1VrsvTUb1XXaTxxZwkkenQmC4SA3X
	 ghYbIvfLXb1Lv+Tv4Kf8ZnYwz6mEfhz0KpBVeXkKo2yXHfX759QQFucDoIXvJ/S5zew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745328;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=b6ZKsBZD6HqorCIc468N8LipwigtRQvDrXcIsWHEebw=;
	b=KjHx8KgD2g0ELlK+WcKZzyqbW+RG4vSOwh6IjemJV1NILF6DLiUvtjOD8dvVYyhwNgdc
	 ROydhR5Jhfe8XoXDC9uzNSeL8k17jZ4Zx2N05gQVGi3ahQc5x36UbIenYTzuT11QvY6YJ
	 2k0CiB8MpRGFum7ChPy/ObOXZXgKIzq2pwPnMlfB0xiWSrNrBs4/+l3QF0zM6NlXl5ms2
	 +Qtm4dBAoF0fT2n6BWVqScGf22Wej5vlDTkRFhU3Qb4v/Mw2ZHmFsohNbXc681oi7ZuER
	 VAv5Y463ab1CdAE0StP9BHww5Ttgbv2CPiN9/gYY24oi1Fol0TMrkkjUm3XT8Wkh/Jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail2.sysu.edu.cn;
	spf=pass smtp.mailfrom=mail2.sysu.edu.cn;
	dkim=pass header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=GfBSwrn5;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5174A606A68B;
	Tue,  8 Dec 2026 15:55:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5174A606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail2.sysu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail2.sysu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=GfBSwrn5
Received: from localhost.localdomain (unknown [121.15.210.154])
	by smtp.qiye.163.com (Hmail) with ESMTP id 702ddc75b;
	Tue, 8 Dec 2026 23:55:23 +0800 (GMT+08:00)
From: Juntao Hu <hujt25@mail2.sysu.edu.cn>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Juntao Hu <hujt25@mail2.sysu.edu.cn>
Subject: [PATCH 0/3] wifi: ath11k: fix NULL pointer dereferences in fw stats TLV parsing
Date: Tue,  8 Dec 2026 23:55:20 +0800
Message-ID: <20261208155523.34570-1-hujt25@mail2.sysu.edu.cn>
X-Mailer: git-send-email 2.54.0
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
X-HM-Tid: 0aa2565de50d03a1kunma333471f7762
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDGUxIVhpJHxlNT0hOTBgfSlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKSUpVSk5VSUpLVUpOT1lXWRYaDxIVHRRZQVlLVUtVS1VLWQ
	Y+
DKIM-Signature: a=rsa-sha256;
	b=GfBSwrn5V9eK0ZmQTUkSloLc0g8qT5h8d8MiYGX2COyp70Lue2nSSrQFSk5CfFvXw2tF1kVaAvC94ZsE1tSSSZWZjh0tiXx7ZSNR8ejNOPVnfipgT6LUUJknN/vU0M/+1twa9tR5UZ9suHzel3hB9ecV5MkRKZVMsQsJTwDsFNI=; s=default; c=relaxed/relaxed; d=mail2.sysu.edu.cn; v=1;
	bh=b6ZKsBZD6HqorCIc468N8LipwigtRQvDrXcIsWHEebw=;
	h=date:mime-version:subject:message-id:from;

This series fixes three NULL pointer dereferences in
WMI_UPDATE_STATS_EVENTID TLV parsing in
drivers/net/wireless/ath/ath11k/wmi.c reachable in softirq context:

1. Check parse->ev for NULL before dereferencing parse->ev->stats_id
   when WMI_TAG_PER_CHAIN_RSSI_STATS arrives before WMI_TAG_STATS_EVENT
   (and validate WMI_TAG_RSSI_STATS length in
   ath11k_wmi_tlv_rssi_chain_parse()).
2. Check ar for NULL after ath11k_mac_get_ar_by_pdev_id() in
   ath11k_wmi_tlv_fw_stats_data_parse() before calling
   ath11k_mac_get_arvif().
3. Check ar for NULL after ath11k_mac_get_ar_by_pdev_id() in
   ath11k_wmi_tlv_rssi_chain_parse() before calling
   ath11k_mac_get_arvif().

Each patch targets its corresponding introducing commit and is suitable
for stable backporting.

Juntao Hu (3):
  wifi: ath11k: check parse->ev before dereferencing in fw stats parser
  wifi: ath11k: check ar for NULL in
    ath11k_wmi_tlv_fw_stats_data_parse()
  wifi: ath11k: check ar for NULL in ath11k_wmi_tlv_rssi_chain_parse()

 drivers/net/wireless/ath/ath11k/wmi.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

-- 
2.34.1

