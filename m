Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796861801;
	b=ZkO8ODWffY4pI8IFfG5GgU7+7+HDIO3SzlPfOHPxB3eSnBBHdQvoGCFuB5jMoYx7l4FV
	 cmRo8hu/fg1dAV4i7b+7AiTa7yjxXnahb5iYznO1Z6bjlvR4AcyVFzt/HOptcMOzKv/EP
	 bL25FF5i10jADgDnCjz3ic4sVsfsynm3kRf1+sAPwNjMnn7baXHbiTgpHXcAni+YpdibF
	 U6koqqSPDQGpW9gNPrvjj05e6lLARjrPfB3/nRMMUgG62yLJmePkN3AeG3wBjFZmtxrWw
	 lAcVrC0M287TZXq4V/9WM1Yj+x754hlRfXgUuxMq4NciZiwFTB19s8k7hrjQr0RCodA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796861801;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LAqOx260FCesL2kJThNm6AMYXRJcT7LWBKdBQQ7YdCE=;
	b=Cu9H0594KJu5dthZWoS6jrW8h7FyWERn+iwbYwkOkStLMZYzDPyRqRdhgJT5d3yQlRUt
	 W7dbCXbeVO8N2KEzwMILlqXyBXtnYWQSgykoCqyRzs5wamfsqrcaiCUCsXdZMuLAFnOye
	 Mzwb48einLpoIw6Wb2NiAP0iJ0AuciTb2Rf8ArpSeQhcqwdOyXUt8QNy60ZJIfM6kMG7Q
	 EitAVmCfA4VAYwZP/Ffu3oUgVbLEEiEzdjjYx6ezw4LfYbpiWEQPX3K+qGfvzYrBpL7Cf
	 PDFiFguLcKdph7zNiNXDTAxjKVlCUTQPk+0kKHGeBoDfT/jCLBsrGWwfE3AgnDGEYEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ybfBYxfr;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FE71606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 00:16:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FE71606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ybfBYxfr
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-3866a784546so2239924eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 16:16:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796861800; x=1797466600; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LAqOx260FCesL2kJThNm6AMYXRJcT7LWBKdBQQ7YdCE=;
        b=ybfBYxfr/nhl2db4mWqWLC4ixuRFs2E+Dn0ILGfDuNQmtFD3MSE9FuCR1H3YuiDv1h
         r+j/Rr9un0FDezt7xQLVY+5CTSM3u5DaEIcpADMQKZnBYppKtTs6QOHXYCvwmPRNjBGF
         mTQVy7HeGQhI4tehrV7kcrO2d9sdvVkQsSDFRIghzcPQEKvEsGQEanjsMX3x4kTJutFg
         NEcZ1obfz62yM6a2/6DWE0RUIJSOSs9QBc5RFAO7glUwnRAy3GRKusTF5lbIgKgm7HcX
         f3nAo2sNE0cQPL3aYKvVl9CL+6sdwKz+ch6Xes6x+913pocdvPt5otAVTNtuMkG9ovR0
         nOdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796861800; x=1797466600;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LAqOx260FCesL2kJThNm6AMYXRJcT7LWBKdBQQ7YdCE=;
        b=ye4Ci516qYaW6x/8/ObN+IDu44225DFCqlmouePrd1K5qQVWmnvw79BS0XHOICKUCg
         m5Ojp2oxXJ0TTyPqexUX0rGsJ0kkDeAOdNEc2nqKLUZl0HIv5bJaKwBGbm+nHpvEcuEx
         SP9KP678ue6Ti29MHhMWK3S+oL90EeaDfE927UpFTu0tVLchj11vXA6Hfn1NxVM1shuP
         o+laTEdyBj1R7mINFv/S6egmbTRPNY+RdYHeUO4xEthwenxZuwZkn3viK9tVUCTv/eio
         nQkO7QLQWHf6/gmY+s12k1RPUMo9YoS/PgvAk83teJtWwiz7thSFUnWOMNM6IJavLA95
         7y5Q==
X-Forwarded-Encrypted: i=1; AL+hErHT6QDo2Y1zZ3Q8QtuDwGoRYq8fQCYANMBIDcItEXDoyH6bRgwgdpJmmR2t8ORc93+aWjjUJfe8Woarp1M=@vger.kernel.org
X-Gm-Message-State: AB4q+uGULB79vjLvl7hxAVPyH8MTn2io8eWlqV6lwwGJcn4Q3wRyc7jy
	20R4Ae5khgcMBAOLhkTa+YjrglxJbvuJwDsZnV+Eq3MM+0cWk+e53Xm9
X-Gm-Gg: AZFdTZfVTYwYuRKj0LhCU1L16oO79mSLOo6vNrzrSeyOZCV+TDCi74cRByhReBwDDr3
	OjjlIBF+/38QPwwUyhA/AY3lAZ2YEd4iM/zBsp1mOYXXsPH6M6EtmlUOW0FLYMM9MJkIoXQFqPh
	hppsLFmxAgeET5OYmUz7+EhqXt8wcO7aXry+sPoZSDvPnwv8cKOZ/VGV0CEVdF+w2BG5VMS2B8y
	oTWL12ERh7uST1Ma33JfLwb39KxvRa4WC1w+xsc/I5yzLNYLFvqe1RhdgINph8RqQN3rdI6Bo85
	qs2p6Du/ONnJt1QelYN2HrYAVDyvGKDjLchMX9/E1QXtbZLVCo11Xx9+TGxsDqim3WLOzjA0UmA
	BBCP/c6Q1g7QZL26okgAp2crfRAVbfLHK2YvlpsrDiJtSbpgjO3VdcQbRIesHa/v47gXwFvh1rT
	ctdxsu2FOAcu4Gn/chyRDNa0T1XauRRdPVNGRmtrJHB7OZx37USWgidxgcKqFKRiSlpo0rlnvfM
	b9Ffv4KxakEKaTYGuOyGYwIg9jXsrizJMUbdrkYwDx/qkGZ1hdf4JLm0AmQ5PU/6ZXlVri5NG3F
	px6x6/SkY28Ls9IXs5qPmaDSXXTLl88j2ZZ7g+mREQdcRafQdTPQMU92dJNkp90M8gprZFjlKO3
	w5MnypbYUI9/lvwysaTxnMwFoxrvR5SnHcruY4dxmgH9CathltU48hwTKXXVV6GjUMvDOmGnsHn
	6Pcg==
X-Received: by 2002:a05:7300:8a9f:b0:386:548e:e533 with SMTP id 5a478bee46e88-389bc354d6fmr3489735eec.18.1796861799649;
        Wed, 09 Dec 2026 16:16:39 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef6b262sm11117161eec.14.2026.12.09.16.16.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:16:39 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Kalle Valo <kvalo@kernel.org>,
	Stanislaw Gruszka <sgruszka@redhat.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH mt76-fixes v1 0/9] wifi: mt76: mt76x02 fixes
Date: Wed,  9 Dec 2026 16:16:10 -0800
Message-ID: <20261210001619.110708-1-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Fixes for mt76x02 (mostly the MT7612U), plus one for the mt76 core tx
scheduling, for mt76-fixes. They are independent of each other.

1-2: bad-FCS frames no longer go through the station's block ack
     reordering, and TKIP MIC failures are reported, with stale hardware
     keys cleared so that they can't cause false MIC failures.
3:   rate control probes stay on the EDCA queue, so they no longer jump
     past the receiver's block ack window (large TCP throughput and
     latency gains with an MT7612U AP).
4:   reset an MT76x2U/MT76x0U whose control requests time out, instead
     of hanging the wiphy.
5-7: off-channel scans no longer stall TX for seconds: skipped txqs
     stay scheduled, mac_stop no longer waits on TX pages, and the
     calibration work leaves the scan channel alone.
8:   a failed resume no longer leaves freed USB queues behind (oops).
9:   the MT7632U ROM patch semaphore is released on every exit, so warm
     reboots no longer break the probe.

Each patch says how it was tested. 4 was only tested with an injected
timeout, 9 is build-tested only, and the mt76x0u and PCIe parts are
untested.

An AI coding assistant (Claude Code) helped analyze the problems and
draft the code and commit messages. I reviewed and tested every patch
as described in it.

Rosen Penev (9):
  wifi: mt76: mt76x02: keep frames with a bad FCS away from the station
  wifi: mt76: mt76x02: report TKIP MIC failures
  wifi: mt76: mt76x02: don't send rate probes ahead of the queued frames
  wifi: mt76: mt76x02u: stop USB register access after bus hang
  wifi: mt76: keep skipped txqs scheduled while off-channel
  wifi: mt76: mt76x2u: don't wait for TX pages when draining RX in
    mac_stop
  wifi: mt76: mt76x2u: don't calibrate the channel being scanned
  wifi: mt76: mt76x2u, mt76x0u: reset the device when resume fails
  wifi: mt76: mt76x2u: release the ROM patch semaphore on every exit

 .../net/wireless/mediatek/mt76/mt76x0/usb.c   | 11 ++++-
 .../net/wireless/mediatek/mt76/mt76x02_mac.c  | 24 +++++++--
 .../net/wireless/mediatek/mt76/mt76x02_txrx.c |  4 --
 .../net/wireless/mediatek/mt76/mt76x02_usb.h  |  1 +
 .../wireless/mediatek/mt76/mt76x02_usb_core.c | 17 ++++++-
 .../wireless/mediatek/mt76/mt76x02_usb_mcu.c  |  5 ++
 .../net/wireless/mediatek/mt76/mt76x02_util.c | 49 +++++++++++++++++--
 .../net/wireless/mediatek/mt76/mt76x2/usb.c   | 11 ++++-
 .../wireless/mediatek/mt76/mt76x2/usb_mac.c   | 10 ++--
 .../wireless/mediatek/mt76/mt76x2/usb_mcu.c   |  8 +--
 .../wireless/mediatek/mt76/mt76x2/usb_phy.c   | 12 +++--
 drivers/net/wireless/mediatek/mt76/tx.c       |  9 +++-
 12 files changed, 133 insertions(+), 28 deletions(-)

-- 
2.56.1

