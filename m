Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795908723;
	b=hpGLpOKusnqclNdJOZkvZ50XkeDt0Q4cwXJQ4/Olzicp8DhggK9VUms2cZCU6DBTFSE6
	 R3oyu5+8q+mr3ZeLIIIAVhKae6g3s7EssTRhwVE0jHvV6wTBH71cOP7b/G58zCCE1U2Al
	 WYvgxt48Nu69lc59XRUt4gkjwBMy1klBUrJcW1wLre1eqpf+wtc05bv2g2uf8ntbJKbIm
	 pXbrIg84Ez14XWijocaL9gQrtfVPiGSBhaUcc8CZymd3Bby3XGhXuR1YZx1Avu02qJiOs
	 5WNXvCyA3dQKI7I5Cn+BFCr2PKUFd6clygipoxvDbTT4czzjXt8u/LPJI1GoO9kV4og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795908723;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1942DLziFUPGtPaD3Gzuh6zanRFgCEjE6GBv/0rAIxA=;
	b=bom6qrCjlxtxqFpZvZBhOwCDppkQ/VYv4DyRDO0CRT4hMM9I2qpNamujh4nySmWMfUYa
	 L/lu9R/KDx4i/qy/FJhWzJowIBYisIQ1HvS4rvlBTxYUdqtYQX7yNbPkX8D7usMzoaVU2
	 ydxM8XMc10CXMWyQ4VRZXHWsf8bwBTPrJ/0yrMmGcjXyiW3zpIo6r5oWGc5c3kKlb0H6w
	 mdCFLGLBzpFMjqEP4LZUJnw2HO1Fa7lJlff4HxcftVqKjBM8Qw11icRMXKqUba25fzPzn
	 8Ou5HG5udHeJMx5Rwn7zGspDPJoMyGFV8ZBasRN9HiuduS+E0DK3uQDyeHxuSkreojA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M77wIyca;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5B52606A321
	for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 23:32:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5B52606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M77wIyca
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so5453787f8f.3
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 15:32:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795908721; x=1796513521; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1942DLziFUPGtPaD3Gzuh6zanRFgCEjE6GBv/0rAIxA=;
        b=M77wIyca/DRDaH/ydTwgwJE70lGeTXJNJlzGihgbvkVDatbR1oTILp+1fVZcugkqk3
         cXfmq7laRb2g8vU8+3LiWrejd12nVmRLEuLPr3DszFnfb85ENNxV/BvwbimJjqAX0V8u
         pAOvL9b8sSQuHxJxqlBT05T+MEuQIP3D/3fdWWMAJxQSMwjM1ruYxUdq0yfZV+8xKy89
         fIa5p2CBNxAf5bNrSN+D6cPB2ttGI8yGd0iVq3YjC2MiPxA0Ciq/809nIaNpFzLh2Ie/
         rHjVGlqbGVDFKv9cCY48Pdx+BgxtY37SD87mKmCJlJYyVJmjgQVkMsA6iTKGrO14Bw2Y
         JFnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795908721; x=1796513521;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1942DLziFUPGtPaD3Gzuh6zanRFgCEjE6GBv/0rAIxA=;
        b=h8w6x2/g9VIqAwz6IOiKJxtbiiTzYcNnAgjC06I/5XQjg31UAvemUbrfvtvHjcxOb/
         6vukHtVIByzpF882TSwM/MFBJWArFry5EvtUqSXO1oueeLPmi3RcCpvc0GmIv/lFdeCu
         OE4BiL+CTEPbfBNhMXWkRt5GNUBPMZ+y1+YHZkprGO+Zxk0OhfzQv/sSwe5B/e9XC0pD
         8czIvOXrpxoKdIaGvEzBTjD3QEQ/BcK1QFedl/qZMhnJSVQr8TYq6ldkNlwGBonZCyle
         7xYf8xrk8TcFws1jc6UdmSGF+hULnBDO+7lGrnq7d4g6wmzFt6Aykpnxjq4MtpjastxV
         LzcQ==
X-Forwarded-Encrypted: i=1; AL+hErHMUOqqnvKDUGTuk+8WdCMerB3HE6JI5OcQWWZ2lVSy2ageX6Ke9XjFMcqcIuSHrx9GceWLYRGUak9rz5I=@vger.kernel.org
X-Gm-Message-State: APuU4Z8h/fsw51ifN44HIefjwB/mdsI7n5QPykN/kRfdHHFoNt8jUVXA
	MNhJkfxPhpqS+zeWWU4mP07yqcd+MuakmelH+L9tyFTLpz+Teun7vfmG
X-Gm-Gg: AZFdTZcr5sGWjLqKZwc9KGeL73E32TPpGwQL6SpWczUEMFi1QKVDkVdO8f5fP2iOKrp
	f4NRlGa5Hh25bSCazpoc3cf8p0XFDdvUa7Def6S9w6s+d1hnkFIRYOViHVwqT34MDNyHylx3nrQ
	zK3mSjZsW5gVWX1fG3xvYpKf4RbF7CMItNhbjqmL1VTinygGDEJc5y9lJfJwx+TBAwpOCO4+n03
	E2wvocaaAVZSyOJ5NwHpMgok/V4k4CvOvQhl92zJNMIDmlK/sT5thnVAGL5ncGl05xpAqz5C7ef
	5LaWpNY+3JQQI6A1OMEa1+Vm0ZP64in+PuR7Mqz7REkd4fjOCJIz8qsAkNlpwh4/ZrHwCaFzyfK
	SDaGi9jTriVzsLDb63lDuOB+2/yO+v8EGcQBu6NXyIVcP3CIq8mi45TyjXoJls+qCq0G1ABHHen
	ytZnHHNUP+4LS07FhHRyeGR17cuoS8OkaO3gkDcooqhecsly7h6vlzhd6pLDE7MEJIgkUojMFUX
	TnB8yMHci/eM2bMOCyUcW6hsW/OQZPUUyz3WoJTckPndIvyTKeHBBltju6ztAIBJCaeQIkdcIAx
	gsx4FmDaqIjBjTDOzP2tMAm71fGgSo1KdiV0EgojSJg0eApBt07rWFnr5R9lWEeKN0Sd6aXOE/w
	=
X-Received: by 2002:a05:6000:29ce:b0:4a4:b2c8:c969 with SMTP id ffacd0b85a97d-4abb0e46a49mr39635867f8f.20.1795908720892;
        Sat, 28 Nov 2026 15:32:00 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de. [188.245.103.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4bef07f9e0dsm10540130f8f.53.2026.11.28.15.31.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 15:31:59 -0800 (PST)
From: Vladimir Bely <vlwwwwww@gmail.com>
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Jeff Johnson <jjohnson@kernel.org>
Cc: wcn36xx@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Vladimir Bely <vlwwwwww@gmail.com>
Subject: [PATCH ath-next 0/3] wifi: wcn36xx: enable MFP (802.11w) support
Date: Sun, 29 Nov 2026 02:31:54 +0300
Message-ID: <20261128233157.966718-1-vlwwwwww@gmail.com>
X-Mailer: git-send-email 2.43.0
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

This series enables IEEE 802.11w Management Frame Protection (MFP) on
wcn36xx, allowing stations to connect to WPA3-SAE, OWE, and
WPA2-PSK-SHA256 (MFPR) networks.

Protected management frames (unicast CCMP and broadcast BIP) are
handled in software by mac80211 while data frames remain hardware-
offloaded on the WCNSS DPU, matching the approach used by ath9k,
ath5k, carl9170, and rtl8xxxu.

Patch 1 fixes wcn36xx_rx_skb() so RX_FLAG_DECRYPTED/IV_STRIPPED/
MMIC_STRIPPED are only set on hardware-decrypted data frames rather
than unconditionally on management and unencrypted EAPOL frames.

Patch 2 tracks vif_priv->rekey_data.valid properly across disconnect
and suspend/resume, and avoids enabling firmware WoWLAN GTK offload
when MFP is active (where IGTK is managed in software by mac80211).

Patch 3 advertises IEEE80211_HW_MFP_CAPABLE and the BIP cipher suites,
returns -EOPNOTSUPP cleanly for BIP keys, and sets
IEEE80211_KEY_FLAG_SW_MGMT_TX on CCMP keys.

Tested on Samsung Galaxy A3 (SM-A300F, MSM8916, WCN3620, firmware
CNSS-PR-2-0-1-c8-00048) with Open, OWE, WPA2-PSK-TKIP, WPA2-PSK-CCMP,
WPA2-PSK-SHA256+MFPR, WPA2/WPA3-Transition (both PSK and SAE), and
WPA3-SAE/SAE-EXT-KEY networks, including encrypted TX/RX Deauth,
encrypted AddBA Action frames, and broadcast BIP Deauth.

Vladimir Bely (3):
  wifi: wcn36xx: set RX decryption flags only on encrypted data frames
  wifi: wcn36xx: track WoWLAN GTK offload validity and skip with MFP
  wifi: wcn36xx: enable MFP (802.11w) support

 drivers/net/wireless/ath/wcn36xx/main.c | 49 ++++++++++++++++++++++---
 drivers/net/wireless/ath/wcn36xx/txrx.c |  8 ++--
 2 files changed, 49 insertions(+), 8 deletions(-)


base-commit: 18d0bedbb5f0538396cb7f763ed9cd1dd69c5b23
-- 
2.43.0

