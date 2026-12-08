Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.141
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796740383;
	b=P10swqrl0vInctKwpkMQ6Ez0DC6juszgzCVr+zJGvDCy00yBXaVAvosJAxU8XhfxNjTc
	 WdKm3VSljETJqH5PPThF0r9KZxt+FxR9SdqxL+w+VFd9lGlvacwc74li6i6ern0Ga+04B
	 y4C/FrT1UGd2LF9+bHPvKxnYz6LV1fBTxVuDlYSDPqSaxC9KANEAfXOWqXA6lWEpCvHBW
	 xvZnqVzo2NpddXUNl7jfkHpfCElZNHAZnCP+c2AxHYyc7jXz2/TbjU5ORpmNVR3JSAXRl
	 5cxJTXFL5mfQ3670SxOnN8vLlCAVCHw0DS7sy4p8PH30DvKVRTxkGSH/NO0/a50sQ+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796740383;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wviq2NX7saRfg0zCRLUoGz4qOf/WQoO4yaKDQcbuj3Q=;
	b=q4IqpwVVJXC+gFMXGtTRoUhXKEEfymMNI9i0KgFGoAa8XscZvE+xLr9IDIfHW1JRkekt
	 VjycRU+M+W4omDK6/lnaBnlzoFbj89NNRcvnkMioF6pSEEzNZpo8Q7aMkmb60IKkDKHaH
	 UKiZxt/6DxnaAOcC+3Xb6KiC2SW0NwFIqtjXJIYRTfoeB4pfR5O8wxVfRM0MyrOf2dHl5
	 t0TL7aTyjsi1SgO9eq/mnbssuJiqR8sPS2/BFVpJiIpFRhvrx/bSusGShpnjjq/N5/vwW
	 qhPnpjZ+qGYTMI13LACr+R3ar6Jj0Ay8MIAao3buvTvmm3KrVojbDWCvjd0p8sT68yQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=eastwillow.dev;
	spf=pass smtp.mailfrom=eastwillow.dev;
	dkim=pass header.d=eastwillow.dev header.i=@eastwillow.dev header.a=rsa-sha256 header.s=fm1 header.b=lNNldyE4;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="rMrxe/Tq";
	arc=none smtp.remote-ip=202.12.124.141
Received: from flow-b6-smtp.messagingengine.com (flow-b6-smtp.messagingengine.com [202.12.124.141])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 358F8606A685
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 14:33:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 358F8606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=eastwillow.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=eastwillow.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=eastwillow.dev header.i=@eastwillow.dev header.a=rsa-sha256 header.s=fm1 header.b=lNNldyE4;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=rMrxe/Tq
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailflow.stl.internal (Postfix) with ESMTP id B1CDF13009A8
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 09:33:01 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-05.internal (MEProxy); Tue, 08 Dec 2026 09:33:01 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=eastwillow.dev;
	 h=cc:cc:content-transfer-encoding:content-type:date:date:from
	:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to; s=fm1; t=1796740380; x=1796743980; bh=wviq2NX7sa
	Rfg0zCRLUoGz4qOf/WQoO4yaKDQcbuj3Q=; b=lNNldyE4l8pcLmG5tkce29u40W
	Dxyeb0p5uLR9rk+uo732NJLi9aEDHbWuAFz5n22lMUJGUdxzw/ttn+joiDQEXvmS
	ne5B0XuILBPdLq5YH5P1seiMp9GjlVKKJ/ocxLiuj8MfL5o4MuorsnMKSSMr/uA3
	RPCv597AvbNiE8DhcZTNLaFG3T4IgInzb0h+Qx6HrhxZTe/WkTHi/ClPTjQ10s1h
	htPqQneh7vYSJP2NXKRxLzzwsqvCCguoNd/2mB/AcAtJAL67t2IFAd3G/9INMYBv
	tplbgoGCiu71mKmQFF6RDBnzuJ9qyjGPsMzg4Eo6qEaVDksdcMgii/HOZohg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796740380; x=1796743980; bh=wviq2NX7saRfg0zCRLUoGz4qOf/WQoO4yaK
	DQcbuj3Q=; b=rMrxe/TqTx2IX2Zn/tpG7XR8ELzTusBYs4x0or+A7ttDg77o4VK
	K+TntlS27HOToggdztMoJsEb4e8xcdeAxfOgkpA+zT2uaq1d+5jMJIvo7R+cf1sK
	dtpkvpaLMv9uoAAtUm3jeSsZvORh3vmEf6/GXk8TNeBiiloMpwFVuCU+sBiAC2Gh
	IcHGdntrhioR4shrCz+pzFjA9LfhBV7wDMjZUVyZw1U9TQp6H0Cp+OARtm85hYCG
	EmvtT79eo4tHZWVeH2DX8vpiCm00ZL+65lRGx+4A9ouTaZb5mHz6ZUPGzTU8b8a1
	hkytkj7cm4bCuuMn9PQhSk3nXTyHGvtpU2A==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=eastwillow.dev a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796740380; d=eastwillow.dev;
	mf=PHl1dGlAZWFzdHdpbGxvdy5kZXY+;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:KkxzHwSwABq2u8JIDHj87Af8jysZ5OYkGHHq3TXKdT/h1/L
	KoMkQ6s9h1I/jnb4kIBDpHpT1SYTMEo/v/32vTBAy6d7MXhH5cWZA7ClftRCYGgA
	UpKur6q0mbiLoDATmiELWXMBfQnUtl0xHNUyFwffkIQ3q7oBbqiSounDrOOQLpnt
	zoVRlhJNvrfeOpmqGsCl+1enifJSpXMtY2Y9Td/P+yP51v2baYqXulfDygZm+x1b
	emidohhKpUrMFnD3ACMOY/BuJ6inxFGiEWCCt1H95nPOaCtmKnqlunMxYI5VLIx7
	dF43t5BdWFovoCmwAQmaJ360VEMxD+VtrrUdLdw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:6BCs4gxjpsIsGnl38a6+O5E1IRYvRM+S2fBX/YGkbPc=:EjMfS8tJQ9xkeb9Dc47JGue9PfqVOpzYy2eapPhuMyQ=;
X-ME-Sender: <xms:GxUYa2x04AUa-NhlK4vaGJYVSc4scLrXoRWwU8mFb2ufH7WiClTZAQ>
    <xme:GxUYa3NPRzIwVuk-q_5jicVq7sdRusvGY8ZaWNL7I2XrKy4DuT9u-SK5EBRYyAOk6
    1aXGjdYsYsAG2YO67aXJKPjz-yWkBGBrsaRxZJ-5VMG1EQewGKb6HjW>
X-ME-Received: <xmr:GxUYa8lVQvPM4hC1u7hvCQY0WXSRHKRE4ER6CDRC3rChATNJD0BlXToikHkp5OZ-O3OFza1eqt8FtaugkWkWawAvLQnHMdHeiIrXZVw>
X-ME-Proxy-Cause: dmFkZTFQOQQY3yP1wYfWFRM4/egZifPR4OqgzKZ2GiBbBzOfibClCciVJySxpEEcBwkogi
    giOrq5D5VFut+HTRq+WnDvTggGR64iZAwWMjbFkIESRhh2dmAM87AUFcA23S00MsG4UYRT
    XB/w/N04Oty1Tly0VXEOAOdD07bTB0dWoRML/Fxw7pZeOIvpcPymcvzl+fIqeSGXpmCFQW
    tdRnBwki6QY3dKsF1ULzy7F8Sr3aqm2BW+SnVzuu1sCKHeUHeTHjeCLMx0U3dDODOtxrz4
    7FmlcmojWb8EVCnC4XORnEnFw9ozQsyZzCrFgSzCbNIYZK9zZFNfm1lDo4+krdTQeXbLbe
    j5gEWdFy8PEf2F97p+/jQgj/eVxi++dn/d0mlWvrk6ZHzcY08BG9AsQrZQ+zFEcoGAUEM2
    cJZv5e6eX1hiPTPBEVJgVXhPHWqkI8ikZKVOtL0vHw3GLjgXaJuRvnoXb2Nx3MBZVmNkrE
    TdqI70eMXtbXMyCKEo2IgYUuMMRZnB24U1gzuCezb4xodEuaNYPuGFEAQBgDiZ4e7HV4wS
    n7WZ7bYvZwA9ETrXhzNXm+GVskVzuMCCMBd7UcYPHGBtAZvFn9hPig8hL8qJ8TXjgTR1Ga
    d91Owt1iUou/lVsRGN39wvlPQngaI8jsNadeivEEZAniZgIhlhJkbgTmWtPQ
X-ME-Proxy: <xmx:GxUYa8TSPqHzbYw7Wt4dzveci7lC6T95ks6A3JTYxKeEfjgnya3qgQ>
    <xmx:GxUYa7XR0ibSvx5goOx3PXkobTC1hwkqxME8Qq1G_dMgDwhlZxddVQ>
    <xmx:GxUYawLP07AL2HzvgioqV0Nw3PGLT4RzWndpDYm0LAdsAyg2xLu1Zg>
    <xmx:GxUYa70oqZtqZq6ej2c8dSuHYXIXWY35FHE1zm19ga_o_qSEBw0y9w>
    <xmx:HBUYa1wLw956TROg0v4JtMuigCh48IV73rjnNsFsz47WfouFjUIzQUpr>
Feedback-ID: i2ab64a9a:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 8 Dec 2026 09:32:56 -0500 (EST)
From: Yu-Ti Kuo <yuti@eastwillow.dev>
To: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>
Cc: linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?utf-8?q?Stefan_Br=C3=BCns?= <stefan.bruens@rwth-aachen.de>,
	Arnav Kapoor <kapoorarnav43@gmail.com>,
	Andy Shevchenko <andriy.shevchenko@intel.com>
Subject: [PATCH v3 0/2] iio: adc: ina2xx: Fix capture thread delay math
Date: Tue,  8 Dec 2026 22:31:15 +0800
Message-ID: <20261208143119.679788-1-yuti@eastwillow.dev>
X-Mailer: git-send-email 2.53.0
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

Fix two delay calculation bugs in ina2xx_capture_thread() that can
stall the capture thread and hang buffer teardown.

Changes in v3:
- Put timespec64_add_ns() in patch 1 on a single line (Andy).
- Replace 1000 with NSEC_PER_USEC in patch 1 for consistency (Andy).

Changes in v2:
- Split into two patches and shorten commit messages.
- Explain and add an inline comment for halving short sampling periods.
- Drop v1 Reviewed-by tag due to splitting the patch.

v2: https://lore.kernel.org/linux-iio/20261207141441.7488-1-yuti@eastwillow.dev/
v1: https://lore.kernel.org/linux-iio/20261201172037.107305-1-yuti@eastwillow.dev/

Yu-Ti Kuo (2):
  iio: adc: ina2xx: Fix 32-bit overflow in delay
  iio: adc: ina2xx: Avoid negative sync poll delay

 drivers/iio/adc/ina2xx-adc.c | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)


base-commit: 2491ffb7ce9661fca8ecd40c74dd3e0e8dcef646
-- 
2.53.0

