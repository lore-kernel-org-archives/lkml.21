Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798102822;
	b=eeUdqCc9FL0JT+QxSprKI+3qCIFzquoxAr8iK63no6xs7gbgVTmXzmPdUi+fuo4me1F0
	 Q9oTIJp1W7MDtMtXbvft32tqTo5GmEeEj3/AaIgkd7EhgHjytUrybtozwfGefE05S6hsy
	 7A3loCVSsDGkGeddrnEcmZbDlPgzdmcHb/JY/R1scoOYTvc4mYxnBZSlEBedJQjL3J9wE
	 GXymsfryYxeg4dT6DBJLsTIsHcELZ2egzX6wLktlKXPXPScweY+WbeH3kD1UsgKbmu18F
	 fgIM4cx/LpUg5ViV4fkTpZZ/yYFaeFEFqzph1qugpTWlTlhZRf9vOcY4yQmuQppMz9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798102822;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=hEAaTBbeFc20Rlq94usZSZnf3B5ZmLKp87wPHT2H5UQ=;
	b=tiPBY7ki1l9KGyrn9oVkeC2sgvLdYstjGErohp82dVh2q4g6yRGbOeas1AV8s1vzQHUM
	 7yQM8zO0NU/xoV5dTlsiK3A2IfaoJenWOjvOrVyhp5ISx98UizpuHnbSy1MLLh+7hqugp
	 hOjxQVQdXVLEG9BXfhQLXmqdVxrAMTCIwgmgiobbIQ8V+WFrhiOScOGKz0jVPFudNbIET
	 B9AgKhPKgm+zvvgOVmIUPWUYJsnw0QVlg4xNxx882IBVE6i7yeb0FAyjHbwHw6qiT5d2P
	 Zlj/aoVD/qvaYEb4chIQCvlqQD9rX626szo1Hp8m8VmnJREIrj5QZtOLNoD85KtmmTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=GVlik4z0;
	arc=none smtp.remote-ip=115.124.28.169
Received: from out28-169.mail.aliyun.com (out28-169.mail.aliyun.com [115.124.28.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A37ED606A31A;
	Thu, 24 Dec 2026 09:00:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A37ED606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=GVlik4z0
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1798102811; h=From:To:Subject:Date:Message-ID:Content-Type:MIME-Version;
	bh=hEAaTBbeFc20Rlq94usZSZnf3B5ZmLKp87wPHT2H5UQ=;
	b=GVlik4z0b2e61cW7VOYLh+l39HFgA3USPUoRGYyqkkfxuc73dsBgpFriabNmek963rvDKpQMpt5VMamA8MFd+2C2b0DekAmGyTjrndYlZPTMn+3Ew2oW6OOSo5S19Mq9dIbIkxPC9bAheW9jDQZQ4HzNyi7P7xUBE9eTIBvaqwQ=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.116064|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_regular_dialog|0.014321-0.000204239-0.985475;FP=15992506930258054774|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033024159255;MF=guozh23@xiaopeng.com;NM=1;PH=DS;RN=9;RT=9;SR=0;TI=SMTPD_---.kV5lOPE_1798102809;
Received: from 127.0.0.1(mailfrom:guozh23@xiaopeng.com fp:SMTPD_---.kV5lOPE_1798102809 cluster:ay29)
          by smtp.aliyun-inc.com;
          Thu, 24 Dec 2026 17:00:10 +0800
From: Guo Zihao <guozh23@xiaopeng.com>
To: netdev-bot+sinfo@kernel.org
Cc: Lino Sanfilippo <LinoSanfilippo@gmx.de>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v3] net: slicoss: reject transmit completions that
 name an invalid buffer
Date: Thu, 24 Dec 2026 17:00:09 +0800
Message-ID: <179810280976.3177773.10885468321566028113@xiaopeng.com>
In-Reply-To: <179810187608.3287.1347052888376211537@kernel.org>
References: <20261224083823.2951452-1-guozh23@xiaopeng.com>
 <179810187608.3287.1347052888376211537@kernel.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi,

Same answers as for v1/v2; v3 only gives the completion loop a
SLIC_MAX_TX_COMPLETIONS budget of iterations instead of counting the
completed frames, so the discovery and testing notes are unchanged.

 - How it was discovered: an internal static analysis scan of the
   kernel tree flagged the missing bound on the completion index in
   slic_next_compl_idx(), which was then confirmed by manual review
   against torvalds master: the index comes straight from the status
   descriptor written by the device and is used to index
   txq->txbuffs[] in slic_xmit_complete().  The v2 issue (the out of
   range index being reported with the same sentinel as an empty status
   ring) came from the netdev AI review of v1, and the v3 issue (the
   skip path not counting towards the loop limit) came from the netdev
   AI review of v2.

 - Hardware: the change has not been tested on real hardware; no slicoss
   adapter was available.  The out-of-bounds access was reproduced with
   a userspace copy of slic_xmit_complete() built with AddressSanitizer:
   a status descriptor with hnd = 0x101 makes the driver index
   txbuffs[256], past the 256-entry array (heap-buffer-overflow, READ of
   size 8).  The same copy with the bound check applied is clean.

Thanks,
Guo Zihao
