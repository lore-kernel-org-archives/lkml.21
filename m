Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797254258;
	b=1WdrZQqhdN3J96ozjFCgo8r2WVSoRS88ISeKvay5rP6mFQV62f2U6XV74Fq4jC6QZDWI
	 yf0GmKNfTolbo4JIwGd91Lwr/AyOOBroE62hCST7Leht7PDaAXBbepLiNvVxZPYzJ++sw
	 BAnNQZulcrTaKyDIV/kmBwNh1ZmYYJlLSdDFQ08zR8nVx4/e8SWQNdTD5PNUpxh24bYdY
	 46nss5nyqDHCaJbT5P+q9hdxZcYzcAwN8ynGCUtjV4b0pcL8tSTR/l5hm2tR9HHXWPJXD
	 sB90wUAfMP41Y5RP6FEfV4qRzCT2OeN4/rK+DLpnRQTrSF2ZeuqAIjyi5aAIfjGn5GQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797254258;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=l5cpjwOqB9td+Xl/abJHolPo+t4w2QKJetPfoFeHqJU=;
	b=TJxWWUydeYScLeQn3IIK/AjOyF7z8pRzkcFBpdjm3V3M4Abu6XC3Lug9SAoA7XbfbUZV
	 hx9N4XzEhwruK2ZnUEZfHMasvLTJ7S6xDabksLdxQbtnjWw/OXivCSeAsEmX5zvEEghgc
	 1vYYp+rVUMqFouVyEa8VDIZfObu7xWc2Px7vB6VC3yVU8ZWBh5BHHihDW9qnnhFtktHjv
	 VZNzYqEuQ2zmOYpe83Id3B7QVeMo/80fdYirAc83RU3wsVTkBh/Aonu5J5AtrgbaCqhBO
	 NhG+zigku34ulEisp+OaTy12sOr2hG4/stQeZas3WhJLw1snnKtNJUQGPATj2bIT/yQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=E6gtRe02;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hinPVTq2;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 959CD606A32C
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:17:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 959CD606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=E6gtRe02;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hinPVTq2
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHXsU3345372
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:17:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=l5cpjwOqB9td+Xl/abJHolPo+t4w2QKJetP
	foFeHqJU=; b=E6gtRe02q2K4MXoDfmWCtqSCgBNNg7upqv7n9xAT0xFEV+bIUqj
	AIyh1zaKURsofGLOzgfSqV4e5ptVY0CRjkEetSz0HREAHwh7QE1h7DpIh4Mk2tqF
	vvkcf+v53ErnT0CFfnj3anT6m2cfA7pGGSj8KoqIw8HWVk3D0GFLWrApGZt9bTC5
	CmuXpFTnCcE4lZjkT7Z7X4P6wXtYVeR19j2pfIgem/v4zDEGrwo4gsfthaY4+e1B
	juFfeQbxQeQsP/RZtBSxZ3brUzUGU20mrz6Qef+NfxKJcw26ZkhL1jr8HtwNDoYS
	fuZuupp0AnOJrHedJAb4PqFnRVhDNfnCGag==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf1krfrv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:17:35 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-30bcb065bfdso4808495eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 05:17:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797254255; x=1797859055; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=l5cpjwOqB9td+Xl/abJHolPo+t4w2QKJetPfoFeHqJU=;
        b=hinPVTq2I9w71NsNfcXMK0ul+SrepDmBA/7ME1NS2HPCiZr9FkxyFzBSNEjei5KXWd
         p5pW/NIoRqaIWAmZ+5GssC3A/HY+41mhdNg+38eYxOMqFrVP4lx8QFVrnpyXWNRgsADb
         XahlywZqm7froRpik6G/xeykUmWJmvSwtllWmiSWkTBY4nylX7L/w+Uj7yMhZQXDzPKJ
         2102S64hMuPFW1uxXMbqqfP8Mbu2AWL/1oZ48/CyE+y4DYqQvAV4MhEFTaFsyI/TdUJO
         3dejMOi4Bj52DzUxIEcDjbBM+Bgd4qmp/C73C5T2vQYlQCio3xO3tK5sCpYkrxKlUn62
         sIpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797254255; x=1797859055;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l5cpjwOqB9td+Xl/abJHolPo+t4w2QKJetPfoFeHqJU=;
        b=jAlDctczi66O1556ZZETCfJ6rJhmR+hI0gydDm301TlbaKbmmfuNqpsjKszZqYRcmk
         yhyyz5dbxG4Y8F2HiaQIKR+efHIxXuhD7gmTiqbjVKlVtvmlqT/czPMu9BChfr1+Imdj
         s5/TVBlhM0LkMTrSib/yMvVZh8gMk7W9Yh8Bz34EJl8N4jeL850TXsXhci4QR/a1oXu6
         uGoP0m/NFcn8y0AvjbnMbbTURaAzM4UXop8AaKpSb7jg7Ix0O9jRwvfS3Hfo7S+B+/6I
         6SuuD9vxRYx1Vkrt5H9l+KmmOShMvmHyAUqfxrww4w93Fzu59O6mTnyH5biSY+cXDh1b
         5kZA==
X-Forwarded-Encrypted: i=1; AL+hErGwf9b/FocUNMa7sPBCtHI+gZBFzGO1kjpIOtaqgxhMA9my25+pwMbqid++KypkKgri8SaHX2Wi8EI+DLc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFqmXaHHydBB1ID26c53CSWp4OqXs1oKaEP0dXA4MwhKFLQmg+L
	sjoiNuTRMlbTJpwBEgil8x6EmNOtBTRRBMD+MoH04WJZG1QBlASV6gdDSCV2gN8m66o9oZB2cfY
	C08WJEWCEEAHy5SWuSGU6FjuUTxrcRgiuGhCO1aqaiU7cUzBtsFh0/dbKAo2nblnrAi8=
X-Gm-Gg: AZFdTZcRs/wZYqUaChiODXnarkwH7KqyvBZRDqKkbzwCBr1ASEg79lm9EbHEnabc3jI
	pQ1HNrB9zFT58GrRlMFzxgBcOfIkB/g/qWGdb3VIxWfblzqhUEvaQCM5RyE3NfRJTrk4QY7/GGJ
	rLzoYhGXN+H42rqmX3N/VLhTtyAJBx4XqfMYvP0P7+kMdxe5BiQMkmwGGzNgcHxBcr4uAuwp+SG
	h/2bD9050XlXLL7nnCEniVsPPGVnpdXB5zAkiVJOlxajc151Tczt1I2kBPX2jEXqLSE3yGiQ/RO
	VyA38isAv7Tz7EaGOFGdmL86eEfAc8TNtF9vKvgirgfnM9JQILE2oN7ctijhz2xLG03bZVyIUkW
	a/MleERCOv3fulaA9ceAMH4E9oVyfnETpdmEgerN3RIgbisxKn50fuWbH1EvDmghtbIRmK4yalT
	Q1OWXFhOkS3eRj1wTWVsRIsv05ZyKvOvxs77BI/fmxAu2Y
X-Received: by 2002:a05:7301:4902:b0:383:71a:2b14 with SMTP id 5a478bee46e88-389f63943b6mr9250426eec.10.1797254254854;
        Mon, 14 Dec 2026 05:17:34 -0800 (PST)
X-Received: by 2002:a05:7301:4902:b0:383:71a:2b14 with SMTP id 5a478bee46e88-389f63943b6mr9250388eec.10.1797254254264;
        Mon, 14 Dec 2026 05:17:34 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758f7aesm42541164eec.6.2026.12.14.05.17.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 05:17:33 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>, Vinod Koul <vkoul@kernel.org>
Cc: Bjorn Andersson <andersson@kernel.org>, Linus Walleij <linusw@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Srinivas Kandagatla <srini@kernel.org>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH 0/2] Restore LPASS SoundWire audio after an ADSP restart
Date: Mon, 14 Dec 2026 21:17:19 +0800
Message-ID: <20261214131721.52837-1-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MiBTYWx0ZWRfX0hJF85jP8LEO
 3/FV5ZKlon1c7nrhRyBz7rGN0kxnhysL0vQi1BcV6EYIJHuhoLF3kY204drc8OO01Xogm18kpoP
 2SuPDa/OTYH1+MHOlrGoR/51edtYCC6NeNvvZJhp43AkoKCM8U6xv/y/DCGxGeWDLjKlzSsDm/g
 sUlMQhPSG3QKLRWPXcm5RHxpTiW9GAQMRx1dhEOcUJjG5m1VdQHobldStt1XnQJpxNDINNXaUUt
 T3I2TvnzMvw2vi/GOugcCuAEPlIIjyzsCqGZdTpQ9l1RmH3ooy7po4oVHNMFiLZCYOcynFDjH/N
 EbVNv5DxZPAhZb3P9PA/uZ7nudnV7HOhxd49S8skbMBHOlFP478S0yfmxjyeanTXECZKoLFn9LH
 Qin+fWqdDxJxQRLTt7wvwO8x9+Cv5Z+AXFDxqz17ZQcXU7YyyHE7wP6ky2TU/YPQGgLzZ2BbPwI
 zEt6AfYe8KrYFgJNZ8w==
X-Authority-Analysis: v=2.4 cv=VpS2kO2n c=1 sm=1 tr=0 ts=6b1fec6f cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=KxpRO07kI1sQQOrdmhAA:9
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-GUID: ueZfRBytFfCQXA7XtQJZ8kGbux5F18KN
X-Proofpoint-ORIG-GUID: ueZfRBytFfCQXA7XtQJZ8kGbux5F18KN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MiBTYWx0ZWRfX81M3+lqifDg7
 lun/WyNZ45Oe9CRk11/pejHFTwRT6s/aYrwC1T+0JQ86vOCbk7LAxVrdS/+PrSsTpwL4sDmwKwb
 yYL07G7zj0+LnB2lidAIq13PyBA2caA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 impostorscore=0 malwarescore=0 bulkscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140052

On the Lenovo Yoga Slim 7x (X1E80100), the speakers stay silent after
an ADSP restart (echo stop/start > /sys/class/remoteproc/remoteproc0/state),
even with the sound card back.

When the ADSP restarts while audio is idle, the LPASS is power
collapsed, and two blocks that the speaker path depends on lose their
register contents without anything programming them again:

 - The LPASS LPI pin controller. Every pin returns to its reset state,
   which disconnects the clock and data pins of both speaker SoundWire
   buses and drives the SD_N lines of the four WSA884x amplifiers low.

 - The SoundWire controllers. On resume they only exit clock stop,
   which can't bring up a controller that was reset, so the link never
   comes up and playback fails with -ENODATA.

Patch 1 makes the LPI pin controller keep a copy of the pin registers
and write them back on runtime resume if they were lost.

Patch 2 makes the SoundWire controller detect on resume that it lost
its state, and reset and enumerate the bus again in that case.

The two patches are independent and apply to next-20261211. For ADSP
to stop/start fine and audio to come back at all after an ADSP restart,
they also need:

- [PATCH v2 0/2]  misc: fastrpc: Fix dma-buf use-after-free across channel removal
  https://lore.kernel.org/all/20261213144138.99522-1-shengchao.guo@oss.qualcomm.com/

- [PATCH 0/2] soc: qcom: apr: Fix GPR probe callback race and teardown UAF
  https://lore.kernel.org/all/20261213-apr-gpr-callback-races-v1-0-64cd546c3a65@gmail.com/

- [PATCH v2 0/3] ASoC: qcom: qdsp6: Fix audio after an ADSP restart
  https://lore.kernel.org/r/20261130075333.43354-1-shengchao.guo@oss.qualcomm.com

Tested on the Yoga Slim 7x by stopping and starting the ADSP while
audio was idle: the pins and both SoundWire controllers are restored,
all four amplifiers attach again and the speakers play.

Known limitation: if the ADSP restarts while the audio path is still
runtime active, i.e. during playback or within a few seconds after it,
the LPASS is not power collapsed, the registers survive and nothing is
restored, but the link doesn't come back either. A later idle restart
recovers it. Handling that case needs a notification of the DSP
restart, which this series doesn't add.

Shawn Guo (2):
  pinctrl: qcom: lpass-lpi: Restore pin configuration after LPASS power
    collapse
  soundwire: qcom: Reinitialize the controller after it lost its state

 drivers/pinctrl/qcom/pinctrl-lpass-lpi.c | 99 +++++++++++++++++++++++-
 drivers/soundwire/qcom.c                 | 34 +++++++-
 2 files changed, 127 insertions(+), 6 deletions(-)

-- 
2.47.3

