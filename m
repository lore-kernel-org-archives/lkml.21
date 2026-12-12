Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065755;
	b=R23HmQ2/AsflgEcZ4NS0/xmJprUHdaYW4CsbWWtgAFChB3R+EcGoYuatFbFlOiM8/y0T
	 6Y+xcK4bOOKcj3fglKadbHe0pRsyoX5GXC0xOz43jrPNv9Ku3uM1Zg+BDOTso+4iX+esL
	 HQqOZkf3gxrQ4QJv5UOrKrLAPCB6m/6u5r4PpB6WCaDFaXgf3L1SPACvkQWaNE6vdgHYH
	 rf1dLmbgsb2S0JDgy4lkKU/o61mWUNMX+FmSsgRuEb39JuV/yj6VurZZLucvfzGjr8f98
	 om5mxM660+wGRLa4Sg5Bh8Krulv86od84c7TEvNR1Dd3pT0fahpqfvAVW29xht7gwbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065755;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=DcUC7LS67hiKvo+6RL4RBHxikJIVpAsrcjslTbeVock=;
	b=jLrX2LkUr7hhKn6rmXrW4B+Bz+BF0p5XBczD9KLS9/zV0RkJ8/aB47i3v257h/WSNzee
	 op5wfaeaC6UFlw0lyjv4hwtQPonab9qiHQe9qjWeqjfPH6jHx32rARoRjFVbwTx5bdo/n
	 YcWdUZzESIOJkn2IQ8AV418Ttxs8g0NXcAyp17HQqBiTe0jO8knTJgryxzR9AWzZKpdac
	 4y/2I8KmuO4OAK3bEtZRlGvaa7iDUBXuaCN8sBdtv0FocIH6MjYd9SKwdTj0NVYHFjHCL
	 /znhL1QaQ8aCCOzn9Ezn4u/YW1IgKyDwipFwQU6CVP0C2EdFfE/eXfxiEQjLf8PxuIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=GuCZTZWo;
	arc=none smtp.remote-ip=74.125.82.228
Received: from mail-dy1-f228.google.com (mail-dy1-f228.google.com [74.125.82.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 784E7606A325
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 08:55:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 784E7606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=GuCZTZWo
Received: by mail-dy1-f228.google.com with SMTP id 5a478bee46e88-386ab9ab619so2693882eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 00:55:55 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797065754; x=1797670554;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:dkim-signature:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DcUC7LS67hiKvo+6RL4RBHxikJIVpAsrcjslTbeVock=;
        b=pk8rOJlf13ORZ5GbYin3BVYiheF9oUHqcg+fbKoE6ozbsVfelc65xs2tqGKGuspHhC
         88Ycmqjky9tK6ggxpN7+VrGUrJDd3qa4a3Ig4CIe/A3X9ynOBpKEFN4Ukz/rvC+YxKR2
         wow4DQeqlduzoonXRjjuUKQHj3M9tbUZVlh6RzA1gNU7phqhUoRSzNkfWs74PE1BSp3N
         jjrVEW6w6HdR5aZZcuHpecLFiVgBK6jVzHzZpTRU9t/1yMg+EP683Kx8os0cgHWKrQtY
         3zZPlXp17CvDJaLT66AuIvccTb1Gh5XtpB3YQ4O4vEE6BHOkEo0RV56fJQXn6/krJ9pY
         8tnQ==
X-Forwarded-Encrypted: i=1; AL+hErHObxDSe63ZZDKtj6QS2dl+ES51HimKHYHxTShD8Xm6Vbavm9PuLySIKXm7TNh0ftTKpbh3IfT/jGljfTg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFxKm5QlWHt2HFqh2j87LjCRbr7RGrAHb0sTzaQI5GsgR5yxcIU
	hCNAddnjYt9OUVwc3M3wTc5k5+g0/c11dDPOSkHoKG/K0065ZM19Tp8s9bs7mMnHfkIs3dsM0B4
	jlyC+AlzYCf7gFqfWUGV81yqmt/zejP86ehxUBgeKi67C6ug6FuOLMS8v2G3zE/dZ7b0Yxa/lR+
	HMCnsiL60yfnL5Mh16vlmfEc2YC81X+o7/OAjJxs4nC4yctgCIOaaHdv6WLCV1trhrMg1MTUtom
	0e6MKd/2jN+BzzgIA==
X-Gm-Gg: AZFdTZd4QVB08p7R8lSifX9dMASIdPi74dNdMnDS/cQFtNrMRSzouaf6jMIrODqq6Eq
	KMcG6aDGOZYxkJIGM5CzKSAiPnLAH1EN5/ScSnOuOf2MLHegzIJcYUXT79oHyEPu5zMacG0BKOT
	VgHks0yLRZauzirmVe86zXMr809V5wtU+Po11OlmPlIOFVDSqsa5jcAiqY6QqlkTwuPiQUiEKYP
	6HJCMZE1tGF3VB26qK+opQa6P+N+2P4lui4FMI5HHPCh0RdI19eM520dNLFVQ+vFPhSYt6zYqjA
	hNF+Lp1NuxFmJlsfd8lehyIL7xFVr9dMx51I1Bn4N0l/GyqiIT84iOrawf49TA9Ku/V8DoCNk5g
	CLcYuyja0k0E5qgKyHRfB4JHMVeb2y5AczeaH4udSl7OFc6Oz2HMpeWc+k9YYEOIu+vnxS+iBvI
	mUGeV0qdtcXUh6Iz/HPmiWFChUzBylAMssbA==
X-Received: by 2002:a05:7300:e402:b0:386:b070:6f1c with SMTP id 5a478bee46e88-389f63830c1mr1542839eec.21.1797065754261;
        Sat, 12 Dec 2026 00:55:54 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-20.dlp.protect.broadcom.com. [144.49.247.20])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-389f770d717sm165282eec.21.2026.12.12.00.55.53
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sat, 12 Dec 2026 00:55:54 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-383ec96a7deso2886998eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 00:55:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797065752; x=1797670552; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DcUC7LS67hiKvo+6RL4RBHxikJIVpAsrcjslTbeVock=;
        b=GuCZTZWokm9M9Si0rvzbY5h7okZrMTTi9Ukq8vjFFdEYl8P3agFbm5nj+cg/JywXY1
         QO0jVQDzBulaBfPTJyOfc8wq+hLoZ/i32jl+fmtnXg+cJk2NBjJ7LZfviokvUpV7+rvy
         gQjN00URvYX+ilZmSCmkl0F4MvpS6WuQRi1Mw=
X-Forwarded-Encrypted: i=1; AL+hErF2eLJvpX+gpf9kFPRwnIhquXaR/Zgu9C+DNqB+jTfa6qHWAM0726xnnHfnrbW2KRbkdDH8VWoKEY6E2Xc=@vger.kernel.org
X-Received: by 2002:a05:7300:b584:b0:386:c6f9:b56d with SMTP id 5a478bee46e88-389f6341b3bmr1375850eec.16.1797065752358;
        Sat, 12 Dec 2026 00:55:52 -0800 (PST)
X-Received: by 2002:a05:7300:b584:b0:386:c6f9:b56d with SMTP id 5a478bee46e88-389f6341b3bmr1375817eec.16.1797065751700;
        Sat, 12 Dec 2026 00:55:51 -0800 (PST)
Received: from H5-S1 ([192.19.203.250])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f770a967sm5557193eec.26.2026.12.12.00.55.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 00:55:51 -0800 (PST)
From: Vikas Gupta <vikas.gupta@broadcom.com>
To: davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	andrew+netdev@lunn.ch,
	horms@kernel.org
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bhargava.marreddy@broadcom.com,
	rahul-rg.gupta@broadcom.com,
	vsrama-krishna.nemani@broadcom.com,
	rajashekar.hudumula@broadcom.com,
	dharmender.garg@broadcom.com,
	ajit.khaparde@broadcom.com,
	Vikas Gupta <vikas.gupta@broadcom.com>
Subject: [PATCH net-next 0/5] bnge: restructuring and enhancements
Date: Sat, 12 Dec 2026 14:25:32 +0530
Message-ID: <20261212085541.500764-1-vikas.gupta@broadcom.com>
X-Mailer: git-send-email 2.52.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

Patches 1-2 change the resource reservation policy so that resources
are reserved only at probe time not during open call thus the driver
no longer reserves resources during ethtool operations
(for example, ethtool -L), so these paths never request resources
from firmware and cannot be starved mid-operation.

Patches 3-5 split open_core/close_core to handle OOM gracefully.
open_core no longer fails on OOM — if a required allocation fails,
the driver keeps running with the existing configuration.

Thanks,
Vikas

Vikas Gupta (5):
  bnge: rename bnge_napi to bnge_nq_info and bnapi to bnq
  bnge: remove resource reservation from open
  bnge: keep NQs across open and close
  bnge: split bnge_open_core() into phases
  bnge: add ethtool set_channels/get_channels support

 drivers/net/ethernet/broadcom/bnge/bnge.h     |   22 +-
 .../net/ethernet/broadcom/bnge/bnge_auxr.c    |   21 +-
 .../net/ethernet/broadcom/bnge/bnge_auxr.h    |    2 +-
 .../net/ethernet/broadcom/bnge/bnge_core.c    |   46 +-
 .../net/ethernet/broadcom/bnge/bnge_ethtool.c |   66 +-
 .../ethernet/broadcom/bnge/bnge_hwrm_lib.c    |   47 +-
 .../net/ethernet/broadcom/bnge/bnge_netdev.c  | 1539 +++++++++--------
 .../net/ethernet/broadcom/bnge/bnge_netdev.h  |   83 +-
 .../net/ethernet/broadcom/bnge/bnge_resc.c    |  971 +++++------
 .../net/ethernet/broadcom/bnge/bnge_resc.h    |   50 +-
 .../net/ethernet/broadcom/bnge/bnge_rmem.c    |   46 +-
 .../net/ethernet/broadcom/bnge/bnge_rmem.h    |    3 +-
 .../net/ethernet/broadcom/bnge/bnge_txrx.c    |  128 +-
 .../net/ethernet/broadcom/bnge/bnge_txrx.h    |    8 +-
 .../net/ethernet/broadcom/bnge/bnge_vnic.c    |   54 +-
 .../net/ethernet/broadcom/bnge/bnge_vnic.h    |    1 -
 16 files changed, 1655 insertions(+), 1432 deletions(-)

-- 
2.52.0

