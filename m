Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797664257;
	b=xNtpG3W/8sWolGE3sjrQGKIfLFgClpnqyaGaLdA0nGuUXlAKvzJxJTbopJHk3Z06ZdZu
	 1xzN9U66Wy1CCvIbChlOKTd54RgnKSX35NfjJqH6BF0UQ5qCdBO7zUs/Ym0Y/Y4ut9YWi
	 L540CQL0wHEAXqyfH7OoEznoWo9ppOwGRv76us2eEMjmzGSt436qYwXs8/1jHsUmSdLwU
	 wmU/xLyUWVbwZN0ogjPHyTjIXLUvKhQ3YDp3GziXH/Y0+nBbdGfauksOJ1R0xf8ORrzXS
	 x0x6Q16Ij7ZGc1AcJMFRGIiVVDznTW8pnarEhn54plxKoXEEO7xrVcTnCmeRHD8FTSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797664257;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=R29GozejCQEX9Ubs1hOE7nwbU2vtuU6tB4bgsUAlKoo=;
	b=5Wm25JNj5X89wPs10IaeKeVAISqvNxBfaAwSfc7REryfHyFtlhKI3hKI7WxRiZVvhFPj
	 B5k50XACq1rP06BrVjWaNZZK4eTwK/JVv0kK64l4FWZAXyRUeNW9I9SZ/2akMBLLgf2pf
	 1rjDdBiNUuyiln9CO3MiwAAZr7b9P39fMfyxa8Z8XQ1wOUlE3IitVDQsSLAD4teDSG2lJ
	 qEzI5b5nbg/C14z+y5oysw26xS79cO5vRelFA+Fo/osW+vpQdCXSYDXe90vOXVnM3uLuN
	 Da+V7VXnBkgIpccjp01NjulNQGake7XxQifhVzlktkpkf2P0BYbGujMF3J6+NnrVxcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="X6V+/eJe";
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D385606A32D
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 07:10:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D385606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X6V+/eJe
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b40f4d4b5dso1121031a91.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 23:10:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797664256; x=1798269056; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=R29GozejCQEX9Ubs1hOE7nwbU2vtuU6tB4bgsUAlKoo=;
        b=X6V+/eJeRrFg/w2vnZlBq/LKRq3YvMN5is9goh87xRQIpfYhXN/pRJceyIAJjvVyM4
         EpSeCrmhnkOWz52zsZFMEIQYDxC9VbL8ee40g5NomlngJGiqArXuFbKhdIOQ0JIsziXE
         tQlK82F0jVayxTobynoxj3WQGgOidLuaqMnn0UNSo+rFOKfXQkkgNSaHb1iHODuRpv8X
         1qJtj2Lbu/RMx5tAxKpGZPJrkuIIxshQh1c5ROPdVren9VgY2y6R1U7wNAwXWptBg4GR
         m6Q67O67NqNTMk160Ca1C2XQE/GWap66tWrHyPDz+dYcO3JbRFyfDJ4wxKuk/FjvqyOn
         5+fA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797664256; x=1798269056;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R29GozejCQEX9Ubs1hOE7nwbU2vtuU6tB4bgsUAlKoo=;
        b=wEag6Gj/r9i+jLfPOWaDKiwowOIav7CCXhho7gdg/yJlTcJiLAubBTDbLcRJfAHqW0
         I/6KCcqrmGDTBJka4RpVr5oCHIysZNV3Hm/jPbmuk4kbZ1+qaer63sKUDes8cUYcdCiM
         pURfXctHa2x/+tYI8tngETPy98vHuAWtuODj+QVXC0lNx+RtIdijL1yfjVybwPxLJ+R3
         e/1D6rTRKEVy4b+YU1h0sF/Koi25sTEN6oHp7Az7Ka8Bqxd3YHYo4E373gCzfEQ6XcHr
         jzJiXwaNm2JyXo/ha/+da83+STteE7/AaJWDB9PbeNDD14i9+m5vDYn50HnEJ/xuFQRt
         zcBg==
X-Forwarded-Encrypted: i=1; AL+hErEmdoOuYIsZ7DmU0Vi/TfElBZsSYpyU7peCjuSbZpqNRCWtq/Xfgii4BzZWEZdLCtAiy39qv9S61bsFMQg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFuyO1/tNx1tWJ71s4Sp+ys5o91teWlcF8uCdE/AaflpmEtrshW
	ZZfOTauHnnN7NkUgvv8Gai66ubGlC2/Ze7aM+6L+ZkHuJVrPhyeCyM5l
X-Gm-Gg: AZFdTZcTeO+POvCrlrufgS2hS6kLG1CEYnkZmr+K68ohM5Gh0zE0p06FjcZ3n8xtgNI
	OGwZTf7xmI3RyveI+Q53I1wGJUkOuRF+aLpWvy9sxrQvwhAK9K0jKtFu5KRLG4Y7AdBPThdFNSG
	z3Pl4UJuY5hSbGVitmsriLgVLHewcdehZl3f9AOBTd580PQFyAVFM4nKa0PB8nb6cr5EzXrj6AS
	C+V2eFJJYKer+UV9mZmOyYUVWgDO9Ch/lARxgvB06Re/WqiqexOm8QWn5Fw0X6/5vyuzCg0x50k
	RKVbz1otoHUQIvw0wsTvZOtEk8jxwYrxOVnlMPe+qO1+yryzUP8GSKHIWCQlvByvW1WCRKq5g0n
	czk3d0JxCI3MAoL5/ZEM4Ip0++d/cD9QywU7UfqHn2tsP1y/KpSR+SrBGSTldIs7sChRcUH66GE
	8qfcc8JubhVPc18C3DRn3jXAXqNJI4S19TwMZsPTqtSiZJL6xXqsYcUJDflvNNXX7+qFFF1p/CS
	Zx+YFlMyfUcXTNRTM5YE9r8/SiYYH9QsHJX7s4+f+QoQHxL+y4EhJx7eZgbxi+F52wWTV+7Dw31
	HbuGydlRfOaahBve/FJXivB9soeR5/aJ/zoGo4V0y+pREAxEzv/RlA==
X-Received: by 2002:a17:90a:a88:b0:3b9:b44f:b797 with SMTP id 98e67ed59e1d1-3b9b44fbb3cmr574057a91.19.1797664255638;
        Fri, 18 Dec 2026 23:10:55 -0800 (PST)
Received: from localhost ([2602:feda:f39f:a729:2149:e0d6:f628:e5e])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6b43a6fsm2631325a91.12.2026.12.18.23.10.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:10:55 -0800 (PST)
From: Jiaming Liu <jimmy233lau@gmail.com>
To: Miri Korenblit <miriam.rachel.korenblit@intel.com>
Cc: Johannes Berg <johannes.berg@intel.com>,
	Emmanuel Grumbach <emmanuel.grumbach@intel.com>,
	Nidhish A N <nidhish.a.n@intel.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH wireless] wifi: iwlwifi: mvm: fix VHT NSS encoding for injected frames
Date: Sat, 19 Dec 2026 15:10:52 +0800
Message-ID: <20261219071052.77041-1-jimmy233lau@gmail.com>
X-Mailer: git-send-email 2.50.1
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

In iwl_mvm_get_inject_tx_rate(), ieee80211_rate_get_vht_nss() returns a
1-based spatial stream count (1..8), whereas RATE_MCS_NSS_MSK (bit 5 in
v3, bit 4 in v2) is a 1-bit 0-based indicator (0 = 1SS, 1 = 2SS).

Passing `nss` directly to u32_encode_bits(nss, RATE_MCS_NSS_MSK) inverts
1SS and 2SS in the firmware TX command on Intel AX201 (5 GHz 80 MHz):
VHT 1SS MCS 7 was encoded with the 2SS bit set (0x5317 v2), while VHT
2SS MCS 7 overflowed the 1-bit field and wrapped to 1SS (0x9307).

Set RATE_MCS_NSS_MSK only when nss > 1 so VHT 1SS clears the NSS bit and
VHT 2SS sets it cleanly.

Fixes: f9f5cc864533 ("wifi: iwlwifi: mvm: support injection rate control")
Signed-off-by: Jiaming Liu <jimmy233lau@gmail.com>
---
Tested on ThinkPad X1 Nano Gen 1 with Intel AX201 (8086:a0f0,
QuZ-a0-hr-b0-77.ucode, 7.3.8-arch1-1, TX/RX masks 0x3/0x3, with a local
lar_disable=1 change applied identically to base and patched builds to
permit 5 GHz 80 MHz monitor TX in CN regdom): probing
iwl_mvm_set_tx_params() v2 TX commands (n=3 per case) showed VHT 1SS
MCS 7 changing from 0x5317 to 0x5307, VHT 2SS MCS 7 from 0x9307 to
0x9317 (SGI 0x105307 to 0x105317), and patched VHT 2SS with explicit
radiotap ANT_AB encoding 0xd317 (same-window v3 initial_rate in
iwl_mvm_hwrate_to_tx_rate() matched; no independent OTA capture or
base explicit-ANT_AB re-test was performed).

With this fix alone, default-antenna VHT 2SS frames still receive a
single TX antenna bit from iwl_mvm_get_tx_ant() (matching existing HT
2SS behavior), and these probes only verify TX command encoding and
firmware completion initial_rate rather than over-the-air delivery.

Note: iwl_mld_get_inject_tx_rate() in iwlmld (mld/tx.c) has the same VHT
NSS bug; left out here since I only have AX201 (iwlmvm) hardware to test.

 drivers/net/wireless/intel/iwlwifi/mvm/tx.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/mvm/tx.c b/drivers/net/wireless/intel/iwlwifi/mvm/tx.c
index d3c2fe8..5a4823e 100644
--- a/drivers/net/wireless/intel/iwlwifi/mvm/tx.c
+++ b/drivers/net/wireless/intel/iwlwifi/mvm/tx.c
@@ -305,7 +305,8 @@ static u32 iwl_mvm_get_inject_tx_rate(struct iwl_mvm *mvm,
 
 		result = RATE_MCS_MOD_TYPE_VHT;
 		result |= u32_encode_bits(mcs, RATE_VHT_MCS_RATE_CODE_MSK);
-		result |= u32_encode_bits(nss, RATE_MCS_NSS_MSK);
+		if (nss > 1)
+			result |= RATE_MCS_NSS_MSK;
 		if (rate->flags & IEEE80211_TX_RC_SHORT_GI)
 			result |= RATE_MCS_SGI_MSK;
 		if (rate->flags & IEEE80211_TX_RC_40_MHZ_WIDTH)
-- 
2.50.1

