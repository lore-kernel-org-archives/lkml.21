Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796001621;
	b=qE2hup2DSWS+DASz7Rb/Oyt/AyZX8VlCidwPg5URIp2aZeWB4WZWKVu0/V1wFHmM730K
	 e69SZ1ndYQ6JwUfDzSggg3yjynH7ZsifxqCsoof7yvwpxzJF1ekVAN5bc6zSU7yOdMO3I
	 vs3Gfk62ioUFYCLLSDsy8tXqHIDBGFQIVnDwyuSJ1Rw3K0KReMq/DH/H7WRWsQcILucPu
	 /HHZEpy08YHS/MdS61lIEK48nyh5u4ONIEQzjKYwLEiafvsPCR/a2K7XOa7PykKNDepzM
	 SOwhUIYQtgvFVP7bMUM/F4miAjwJD7ou36KQOPIX0KASQ4yC8aiLepHX/62Zbfg9gtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796001621;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fMb5zfzpIPEq80+rrMS7/XxW9roEHLTUy6YZUPQzZNk=;
	b=Brr1o8H/tDqo1AvNkLWV2R8xQACwL76j4QLCTwv8Ou886XHzgbVRSBsUT5qN758KKWQ9
	 ZDHCUMzVbHLekAFHUxCf/b0UCAcRjOegzbwjYJUXKTzDIG/4vYcdViQfsNVZt2ZqWTHpA
	 dMq+OPcZS4/gLQsn8TTWv5NWGF+FPIZKC3FSa4FUMXWcwD2upi4HZl0SsWQTrjyIFBz+G
	 dLlA9KRvr91le+pAWr13NTrD+sWPxqdZi09LbOqld1P63KK3hA5o1B90zJnDky/vRyXrW
	 8wl+QuYSAoJBOjSa0qrB2Dq/AYkFewDUmhob8N2cpxNs9CqZXjYLVu40oc9xQ3RA0Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CwhdiAYs;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77ED3606A337
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 01:20:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77ED3606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CwhdiAYs
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4a214c5c4c0so95858945e9.3
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 17:20:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796001620; x=1796606420; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fMb5zfzpIPEq80+rrMS7/XxW9roEHLTUy6YZUPQzZNk=;
        b=CwhdiAYs1eTIMat5X/FjL44/du7HxuxMrnNnX6kiaQ2SH0l3HqBBMR9fy8QFcKM/VX
         wC2fGlK09HCnTGHrQbUTvaO2WGb33FWEJT/IgHO81rzGpIFkBQJQM2tqSJSxDNOLwK0j
         Et8FI0gmvhC83WPkizTinO/5by+Bj1kb6cn4mD9WHX03qDsqa/ZwP92r+6UeQx1kCdca
         451qJf2GAlQeIF1hUm1d33MgmR6OlHz3H59qtndRQyt9lqFaDM4cyGgjsjmhNvJriA5K
         rQZgnJQBYKYiJmbLCTNx1hg/gL4JIjt5FvLjowIbjBqTb+Efr3SMTdSAGy319YbQlMyy
         b3GA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796001620; x=1796606420;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fMb5zfzpIPEq80+rrMS7/XxW9roEHLTUy6YZUPQzZNk=;
        b=2yAuGL9GTLQ5cFk7w+Y2qZ4JwCjvuwSnCdR08NylonRuhKirh+8dteNTOhogJL5Wsm
         O79FEfpd3P5RcKyEi3Kzg8kfXmUrCdaCDYj+KzRomjzDYgvPYeoAfrJjZLTGh64pv0rl
         cXaT/NcTtlEpjvjvpdwTYI1BPAIbixobBwu/RFxbvUXhMB4fP6/Q7h1Xl2Nb7fvZ9F77
         W2wt3oCAsPKsZZ82mxZbc3qQzIEdn8tCyAU3AeB0vGrhnqWntskS7NBwcRkXO1LvH4ss
         He4j56KWrstf6h5U7BSOfP4dR+aaSBi8SyxqD5yOB8Xya/cBWDb5sNdjVpfAZuYui05z
         VkwA==
X-Forwarded-Encrypted: i=1; AL+hErGhc1gHsTh9Vq2D4/Dfc0y2wY4uIQZhJ82x+sUy7XvLFv5YZRxEXDHYmv3c//5ieZxJZ1r/bW09KdMP08I=@vger.kernel.org
X-Gm-Message-State: APuU4Z9pqPdyVDx0A2x8mXZIS3xEabccEwGL+caOFGsuoo+6sGGs1Bgk
	n77DtdsbLI9ukrci0Q/AaVT0yoPS9QwSgWNNUpCL+ECWnDBDjDSCo9U=
X-Gm-Gg: AZFdTZcXjAGmLKrCh48LmSX1CMU6A9DUrIfV4Ipef3nBdOGGsU8yPvM5rI0InLsaOMs
	Od/UUN2/QMRisKc8j6IkqQ3CitDLfbAC1IOohYnEFsS70UGAqCa5LPl/WOucZRBFtglk5ED/Frk
	4Te71JO/uHmWFFENEGGoiFCe5b3ToA3JfgWfBKKjK42KMdKCKjt3jbzl/rGZI2wq+h/GlTdmmH/
	NSNKWkLyz1WYsJw8+eareyxDxClshm+lXuo5LFXMwRPq7Rz2XqnsmSMQ5fv9cG8RwKw9nANrsX4
	J7IdCPelSZZ18d6F+GU7miAV7wlt9EMdbmmOFJ3HK+dd37B6Aps5tthZ+NrGS5FZLiGQJf8CFez
	SDVhoxraxCO2i/Qu5e5NKGyqAMrR3ncl15xPvu7NnsVf/TH/ZlnYLBcMG0/+oCEK5A0lGz0Lm1o
	EtT0oirqDSvvszHByqxolXMRwRtiqxqmmyrepg6q9qZT/u3BBMjfOwsZa9UDp6yQkHFj51/Bq1k
	y5w+EcFCxccAh+f+teOigGNd6ob+VcGTYklfQ8lq5LnaXhTOpolUyYph3IwSld66BbjQJSgRKx1
	RN16DoAkuLp5Gs2LY2dPvkxgwz1WPg0v3rnMwbVtwZ7xwcFhx0dtsSLQyHFrUMxFaDu0wMh+szQ
	=
X-Received: by 2002:a05:600c:5493:b0:4a2:8c5:5e5 with SMTP id 5b1f17b1804b1-4bb8881c734mr690728235e9.7.1796001619675;
        Sun, 29 Nov 2026 17:20:19 -0800 (PST)
Received: from h7015t.. ([193.207.232.28])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853368d3sm860513975e9.1.2026.11.29.17.20.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 17:20:19 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>,
	Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
	Abel Vesa <abelvesa@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Subject: [PATCH 0/3] ASoC: qcom: sc8280xp: decouple Arduino Monza config from qcom,qcs8275-sndcard
Date: Mon, 30 Nov 2026 02:20:11 +0100
Message-Id: <20261130012014.181326-1-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.34.1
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

Commit 4ba2678ad03e ("ASoC: qcom: sc8280xp: add monaco/monza controls for
qcs8275") attached Arduino VENTUNO Q (Monza) MAX98090 widgets, pin
switches, DAI format, and 256*fs codec sysclk setup directly to
qcs8275_priv_data, which backs the generic "qcom,qcs8275-sndcard"
compatible already shared by Monaco EVK, Monaco AC EVK, and other QCS8275
carrier boards.

On non-Monza QCS8275 boards this causes multiple regressions:
- Replaces sc8280xp_dapm_widgets with max98090_dapm_widgets and adds
  max98090_controls, exposing six nonexistent MAX98090 pin switches on
  Monaco EVK / Monaco AC EVK, colliding with max98357a's "Speaker" DAPM
  widget, and dropping the "DP0 Jack".."DP7 Jack" widgets.
- Forces codec_sysclk_set (256 * rate on MI2S, bitclock rate on TDM) and
  codec_dai_fmt (I2S | NB_NF | BC_FC) onto every QCS8275 board's codecs,
  breaking codecs clocked from a different MCLK rate or DAI format.

Fix this by introducing a dedicated "arduino,monza-sndcard" compatible:
- Patch 1 documents "arduino,monza-sndcard" with "qcom,qcs8275-sndcard" as
  fallback in qcom,sm8250.yaml.
- Patch 2 moves the MAX98090 configuration to monza_priv_data, restores
  qcs8275_priv_data to clean generic QCS8275 defaults, and falls back to
  monza_priv_data when matching "qcom,qcs8275-sndcard" on an
  "arduino,monza" machine so existing DTBs continue working.
- Patch 3 updates monaco-arduino-monza.dts to use "arduino,monza-sndcard"
  with "qcom,qcs8275-sndcard" as fallback (merge-order-independent across
  the ASoC and Qualcomm DT trees).

Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>

Gianfranco Mariotti (3):
  ASoC: dt-bindings: qcom,sm8250: add arduino,monza-sndcard compatible
  ASoC: qcom: sc8280xp: move Arduino Monza config out of
    qcs8275_priv_data
  arm64: dts: qcom: monaco-arduino-monza: use arduino,monza-sndcard
    compatible

 .../bindings/sound/qcom,sm8250.yaml           |  3 ++
 .../boot/dts/qcom/monaco-arduino-monza.dts    |  2 +-
 sound/soc/qcom/sc8280xp.c                     | 34 +++++++++++++++----
 3 files changed, 32 insertions(+), 7 deletions(-)

-- 
2.34.1

