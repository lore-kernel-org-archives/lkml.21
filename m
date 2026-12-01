Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796167259;
	b=OrX0SJqRPlTGfieWVOL5XJz+2PQBOUiH5TOi3HPg2OHQmiz2Y+S/6kleqF5o9ixNXneV
	 2nk8wNaeeoPWnk1jL3j5DgGQ0npUL5I3Flup23L4YkeWmWW/tjlRzwIxGf4BLo3QEshl+
	 ZQziKY6YYNhxGFws9gKvE5H8zgJZq3mg4Js4XAk7QC91hH1TajVv1V+T/lRr0dVq2WU6+
	 tZkXTWNX4tdCP82RfqAPnCvnAItPEyNAwwGt2FMOEStPlQ4E582X8lDjBNMxP9N8J39ZM
	 nIvAD5bp2CoN4JELxCG+4MmcCee/sN2Q8jLAFKzKyh0CyA1MDitccIpLzaW3B/wtOlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796167259;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1XdumMp4djUPvrZxe+dA9LU49fKb9fYYbIqY7wCB5WE=;
	b=zNoNx9P1KoFcB7E26xFOm2Btwl5AV/rTACUTOlXWz8TUOnZjnVx4eTc04Kxg4WNKcrU3
	 n/+7xC2m8P/U8OURGrjPrYKJi5J1RqkerCN7CxWrriPI9CjqmInF9PYHIkUzQXrjTta8T
	 UdH+glXPyVBY82p3+qr4bLR3sQGFbvhlJNNo7RSlzgWNac8UE3dF/NYFwVP9giCCOkiDq
	 uEQw+3Io1yidn41+pb3sKEc2GPaVa+cWA5qGnGl7MLQl54ouhk3kZgSYz5RWhzXnuozEI
	 nn8J/Ot2eMSbEeSJnAn/q38MCBP2WXmaB1k4Dez+AugEIT/YlTgpBpMsjqDwAp5SH0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q7Cl4Lcy;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F81A606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 23:20:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F81A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q7Cl4Lcy
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb9d8e8e90so92920735e9.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 15:20:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796167258; x=1796772058; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1XdumMp4djUPvrZxe+dA9LU49fKb9fYYbIqY7wCB5WE=;
        b=q7Cl4LcynPy6zIaGAQQqZpWxh9UOqseEB0lpVZ55URRRC9x+crsMvCDVhLeT0/hItB
         IgWE/cTfZ4iVQ0o20mrOKSo4rwt/soAbUuEMW9n8IJDuQMm4yRgb5k3Dk0op7bqbX1cd
         A1VfztSyIrSjeHgBMHfWhLB7XYhM5uKT4iFPY+zaq0HBnngQiauJxohSbRRuU672EMTR
         v1G2a/15nLfOchlDe1LbKCL/XIxIJxlrruGzvNDg/EOJGB9F96kLtvT4j4/cGV7CD1Wi
         SJZSx/1OY/Raj5dN+e2U/jIfo8fMuMqLRhC4c4vWU6IEAYmpqRt8cNluY/mnq8uHE1Uv
         +RSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796167258; x=1796772058;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1XdumMp4djUPvrZxe+dA9LU49fKb9fYYbIqY7wCB5WE=;
        b=bkUAdJU4JMgBUHJwRw5M13jZrsOs4NSMfVUwzMaZC94EyENtYqrLsAirFqDVLkCW7m
         Mhv34+0JWlB3diC26fnl3RXBxrO8aCA5NKjhz7quCY4dXuaV1HS60F2raIHILw9xD7MB
         77AGSD+rHEm4tAsaFJu6ZQhnShUpXCwN2Zpe2JH3VODBP9iFFNDKGxw/IkhJRexn3AgS
         QzZLy57ofvJxmE03Eo7welCKNyljluErjs8A7ORbKQ0U0YhclkUyxhBD3MW7UQVjp8+d
         KkGxsAjnZNSH6rFnxVrqDR4+8lyJr62eoVRhkh2kd66smSH0RKZHSUpwxuNqNCRexk7L
         06iQ==
X-Forwarded-Encrypted: i=1; AL+hErFdE0L7B65A0BZbLy7Sh/WyCA6I9FkIq7cPyGrpUZxxCrpBZPQyDQLFFzyRCFYnoIqppLkRiCZZ/bFZ9+0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8zJnqquyjDVyYEFjzOYvvkTuKMfi5hQJcKRnbAeM772hImyJdi
	ZZSfuzF2HNwFO2Aqn2U4Un+c3TpSygHy2mrbQIGNpRhxf9EssmjuskqNSiYLbHKF
X-Gm-Gg: AZFdTZdxfYOz6HkTaxQXQ3pTvNYgtnK3ZM87+r0CGPEpQXvJ7z4Ly3Y49pq0kyE2zSu
	7oDj070nHIJeOHY0qFzo05GHIsTb8bUu0AjuvSgt8n4wxUsf+/lMUZbreG+qtr0MnRlNeWLqY7B
	jYRK+RMVve+Dpagkn+9ddPGySgzlbSg0vWqQ5y2wVHEHn8XBFmFh8lE3ZykLYSdkUQcAMqqKMIM
	LLe5JKWiSwbNZZ3xa2rz2oK8eEPHTf0nXvwxlKF743LvoRI3KgC0NRmofF45rs3qokd+yAey9J9
	9BFbdN39TB7sbNwyjqojxn5zpj0VU4D1zgwk9lcNwdfhD/0dDossQX1FoHAMAAxKsvkIIpKmrl6
	NPM2OVxvpElydaeLMVoAyGEplP5XejrAA5diShZ4Bb/o7CJsfDThuY5MlddSxy0pKCRQQT7BAFY
	HPW9c87xXR57q1/BxMCNvGHzJAeIRbc3ScTgZHIF1PtcMy+nlKmkOZKACVTvEC0DyL1hUR45PAj
	jOcfKNxNYAcMvJ+hEFzbPcq5kY3J9+A1m3TG8NVVLVBnmV9r5fhzxLhuwYscbsHjxgQTD+RE0Qb
	FpCnyCtTFckM2pj8xMIydhuMa5Qag2ktV7krGI+Pkr/d6xuUsi2+BMxdkGAyfkty720kH0bOQQs
	sRusLBT4LW51UE/h3pTEt
X-Received: by 2002:a05:600c:a087:b0:4bb:60bd:53b2 with SMTP id 5b1f17b1804b1-4bb887fe7bdmr784522715e9.6.1796167257586;
        Tue, 01 Dec 2026 15:20:57 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de. [188.245.103.18])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853a9687sm1171897045e9.10.2026.12.01.15.20.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 15:20:57 -0800 (PST)
From: Vladimir Bely <vlwwwwww@gmail.com>
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Jeff Johnson <jjohnson@kernel.org>
Cc: wcn36xx@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH ath-next v2 0/3] wifi: wcn36xx: enable MFP (802.11w) support
Date: Wed,  2 Dec 2026 02:20:51 +0300
Message-ID: <20261201232054.412368-1-vlwwwwww@gmail.com>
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

Changes in v2:
- Patch 1: add Fixes and Cc: stable tags (suggested by Loic Poulain).
- Patch 3: collect Reviewed-by from Loic Poulain.
- Rebase onto latest ath-next.

v1: https://lore.kernel.org/linux-wireless/20261128233157.966718-1-vlwwwwww@gmail.com/

Vladimir Bely (3):
  wifi: wcn36xx: set RX decryption flags only on encrypted data frames
  wifi: wcn36xx: track WoWLAN GTK offload validity and skip with MFP
  wifi: wcn36xx: enable MFP (802.11w) support

 drivers/net/wireless/ath/wcn36xx/main.c | 49 ++++++++++++++++++++++---
 drivers/net/wireless/ath/wcn36xx/txrx.c |  8 ++--
 2 files changed, 49 insertions(+), 8 deletions(-)


base-commit: 92adc530e9b0c1f680a3b78326e069b55ccf2029
-- 
2.43.0

