Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796060771;
	b=CS6xeZuP9+6Rqc78O/o+Bq4QzFctH4mFXQAn13VrVsqovxCtxeAImsG+vintCBftIqBJ
	 uBL7my2jfmfkJ69cupFeg5+xFjZqDauk7CgiyW2gQbyEmeoxskpvcVzbOiZLvZKEKeaPD
	 PnRQOPqamr/XckgiyB/qXAG67fw36etSXaZYyfXMnRt0jxruOKQsIbhbHC3jy8/kVVp7I
	 UTfYIv7NPzswruqF7dZ/UNvT9bi4Q7BjXAs9FWsroIXnnYGmfRtadGJLpv20E+cczFeQD
	 EZG97iIjL7fLY55enkwxLer/l0TrJ2bKZX/FS4mh0ePT84yiOgLT0/HKEyNfI4jM2zQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796060771;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2insCDfeOqEO9Bp1f3Tp6ntUMD1QDCPKoWnOPAgUNCQ=;
	b=hJD/Oevmv7ucXni3qInAWDIkmxchrpMYQOjvJY8r8zPRjnQQZSoaSv4UJad8prb8Zzic
	 bnqK4Y3e42ZEGpbQq+lGIywadHdZaXQk8xXOhUAw/y7XA+96d+2VyQe/fjKYsAuomiozn
	 r3Bn9HfWMq6b4AXF2V5bY5S4BGB9BH+SaHX9ttXbU3X4LQtrye5M2wcxxk5LrWkzFX/Ef
	 YYNDrVETddwxhyOQ98tajQH6OG9aqJvFKzNBfKCy95evyZRzJg4NETt7VD2kPYBivdrir
	 vWda9e1xhqCy4weO4ajVoz4nDfxoKJFogZaBJ8TKpyaQ6LN5ote+YwLKW6lsJtYuRxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LuHaeCxB;
	arc=none smtp.remote-ip=74.125.229.7
Received: from mail-dy2-f7.google.com (mail-dy2-f7.google.com [74.125.229.7])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AA8C606A32F
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 17:46:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AA8C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LuHaeCxB
Received: by mail-dy2-f7.google.com with SMTP id 5a478bee46e88-3869c1f4d19so2817633eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:46:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796060770; x=1796665570; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2insCDfeOqEO9Bp1f3Tp6ntUMD1QDCPKoWnOPAgUNCQ=;
        b=LuHaeCxBDYcFGMulBwVK/szswYjEto/F0et9gjswj4yool9oYUDFcIV2kmZSJVZinM
         mqngbf9UxnxGvX39R1fTvmflem9DG86oTIgFNbaf6+7sTstWLVL3DNWyPbOFyun6i6eG
         Ig05SyfrYHI9WohS6F9CDGAEC4tOG9z0kNNg8gnRbf84YoBoBb1nc51VaPHyCvu0mkLi
         9c1iXhY8nnHTBp8X0OQ+Fz9HYvELtD1VxF8NTIRCVAb69WN1ENt5oQySmVLNEAgEq74C
         SB0uSsPvzwbrE/5DN7D97V3JZjhVqv7BfSABVgQV8BBCZd6cm6cb/CqUiW6XpQs80xIx
         dg/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796060770; x=1796665570;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2insCDfeOqEO9Bp1f3Tp6ntUMD1QDCPKoWnOPAgUNCQ=;
        b=hi4GRYP5UmJp29doyUGIhw5CMy6tyHizVZj8Z24n0s4SswmSnJ6bZMUPZZkl0/FQQS
         wkKia5EKeblnlOZrJd9/HsFMseeQXU2JBfUg7dfx+UFeJYSjDwYZu8rsx6X/fK88rmqi
         9b7ljVUtTzCco0V9W2x3qx/mSTNGcXR6UChKUhVz/ywxi0G7qmgJARQTS1WH4MAIcdUR
         RnpXdHP3cgUpq7YotgV1gTB54C6oXnSEwZnUatarzBscy8Q4ssKyaek7oZgLUKBlS1f5
         5yzR8Q9h8ckzzSvn1pJ+3BjAQ8vvbSvd5uMUPDETi/EG2KeYYN1ac+gSiaWqsacZuk0U
         PNEQ==
X-Forwarded-Encrypted: i=1; AL+hErFVamF89yD/nGFBWMaOVwr2liLHDZ2+ZxYqtggIP4TCA6ESLmNx/TLDIZFo5zxO1jVppBeFjeCXbihD8cE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/LjoG9nWJvLLJ1NVq6Ev7nHKUwQChtUxwefAmYZH6UXIUNX4yu
	rp2EUF/nUTMHcMRpvYx0aISwF0DBh+VLkkRs6XKW2PuFa1zPknxLl5Qx
X-Gm-Gg: AZFdTZez2RIoyr0BZg7XE0KPGqqrTMGL5OzQNuakRSh8OdX/5y7DClbBEaEl0wTmlHw
	AoEgb0Pzh1RZ1896WYSmXlu9tXDBUBGlWEQP8RF924CBi/YWSRNlGBotJ5iPku+dcFCPD0XdDrA
	im0bz0CnsUZG4uxcmLRhTSYzxISCTds6/JKzB/L7dyL8Ld9ZhnoVSIegi8l6wkgr5hYMdWpxX2L
	vD5wipheu3N77PjwzpVqlUGLz8NwkqZTDk7jz5vWroRg0QGKGm+W6dizgSpd1JLicPAPcSuEYz5
	a6UtZa5oyE5fAGJrKYp+cyIOTqzhe373gqlbhYxl6sS0xjoHdKPNtBm77MoMi7AMqEjCPiBQ1rp
	F9zuddx7XA+t+XlUjQLns/pvBy2+45iYaUSEeoDc6wiyz5N4bMz80ahIxlLPpOASbiLAunpZSjL
	tJfOjSCdMTFqQWyrwkzXCC8EqIclVYXy1oterOQqz5dboVS4eZCcGh8+IWJ4sbT0QpRTKW33vYT
	sGnoF1ZzOKWZoYa0jBxFiPFQWdfJS6oBZiTiSoN/WOIV9hvm6yxIcyOKeXjq3atR0Xk/dwtMtJv
	VGlje64KAdygDVtM
X-Received: by 2002:a05:7301:6083:b0:386:a01f:a36b with SMTP id 5a478bee46e88-386a01fa8d8mr42471322eec.35.1796060770428;
        Mon, 30 Nov 2026 09:46:10 -0800 (PST)
Received: from localhost ([2a03:2880:9ff:41::])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567daaf70sm101986580eec.28.2026.11.30.09.46.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 09:46:09 -0800 (PST)
From: Stanislav Fomichev <sdf.kernel@gmail.com>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	andrew+netdev@lunn.ch,
	edumazet@kernel.org,
	shuah@kernel.org,
	sdf@fomichev.me,
	bjorn@kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH net-next v2 0/4] selftests: replace iperf with kperf and add RR
Date: Mon, 30 Nov 2026 09:46:05 -0800
Message-ID: <20261130174609.314114-1-sdf.kernel@gmail.com>
X-Mailer: git-send-email 2.53.1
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

From: Stanislav Fomichev <sdf@fomichev.me>

Recently added iperf throughput runs (918696-924166) have not been stable:

  ktap-metric-json: {"goal":"higher","name":"throughput","value":99.60508305201279}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":90.65816851430006}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":92.02795621872379}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":98.78863365714747}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":103.38157195808748}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":93.64137239021106}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":101.73578035463773}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":78.15304223077422}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":103.79536587818043}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":91.48843017237692}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":75.27885187718259}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":103.5323033205535}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":92.04284599832805}

Compared to kperf devmem:

  ktap-metric-json: {"goal":"higher","name":"throughput","value":185.588}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":185.63}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":185.606}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":185.594}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":185.54}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":185.594}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":185.552}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":185.561}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":185.616}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":185.63}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":185.532}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":185.62}

This is most likely due to --pin-off we are doing with kperf. So replace
iperf with kperf (add regular and zerocopy variants).

At the same time, add closed loop RR stats to estimate the amount PPS
we can take (so I can follow up with open loop RR).

v2:
- fix the ruff UP045 warnings (Willem)
- (trying to) send with matching From and Signed-off-by addresses (Willem)
- say that the first value kperf reports for each metric is kept, rather
  than the values of the first flow (Sashiko)

Stanislav Fomichev (4):
  selftests: drv-net: kperf: support request-response tests
  selftests: drv-net: add a closed-loop request-response test
  selftests: drv-net: add a kperf stream test
  selftests: drv-net: remove the iperf performance test

 .../selftests/drivers/net/lib/py/kperf.py     | 33 ++++++++++++-
 .../selftests/drivers/net/perf/Makefile       |  3 +-
 .../selftests/drivers/net/perf/iperf.py       | 23 ---------
 .../testing/selftests/drivers/net/perf/rr.py  | 47 +++++++++++++++++++
 .../selftests/drivers/net/perf/stream.py      | 40 ++++++++++++++++
 5 files changed, 120 insertions(+), 26 deletions(-)
 delete mode 100755 tools/testing/selftests/drivers/net/perf/iperf.py
 create mode 100755 tools/testing/selftests/drivers/net/perf/rr.py
 create mode 100755 tools/testing/selftests/drivers/net/perf/stream.py

-- 
2.53.1-Meta

