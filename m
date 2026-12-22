Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.219
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797911233;
	b=yPSBe6Kww0shU9mj2TMRYrmhYPsmxQ2GivkqhxqUHFoFVugpmGonyoPdBSN8kseyTiJu
	 H/cRSl6AEMRhMHOujqgaoTnr5H8rZ432DaDbD20SewdOBjL8EezXEyHE2P7StGjCArF6/
	 A1rRrN1bT91BpmiEOz2fiGCDmj2WlGMpGKxRUgE1d165/oN910qFHiuw/VldE7lGqLtpK
	 okYG2xtvCC+mwW5jw7EAkoION5ut0z24SbBDIIT+P4yhuJxzmKkK8E7EhI6YDKCrxcTKO
	 MOMVcw7wEiZJWih08VvKhBSn0UR+HKoSJnA09Rz2Wiw+IK1Xdvg0XQl2nuHpX2XDHlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797911233;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=djC5Bau1juOKsqKytY8EcjwPPPpHXHrCGkL18OJr8II=;
	b=g+gn8CbZzw0kjBO9NL+MdN95iOFTB27tXTsAn2ptpywi9AAcnSdZvxWZ5O7MmS1a9LK4
	 yKoO4EivpChm/6Nz2ZjveFaq1Zrxqg38GTcetOVkpd07FQuXftLqQDBOUq2Eh2armSxuT
	 gOcraEEvQ/mv6Q1eW5FXFzpD67ENrgbmDAFT3NcBYy7veWBEd2rlRkqIRCyY+kMEo5DeC
	 zkpI8FtShrBTlTibDvV/iFV/uMqTCA9FdWVdhC++VxiV26DisLldWEe9KRUG1R8F7TGOI
	 CgHg3q49BfXz4quzDSWyDlsg56Bf/fKd+855Ao/Am6hddH9YGnI8dokfZ9i3nh+mbxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b="L/nRrE6e";
	arc=none smtp.remote-ip=115.124.28.219
Received: from out28-219.mail.aliyun.com (out28-219.mail.aliyun.com [115.124.28.219])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC0A8606A336;
	Tue, 22 Dec 2026 03:47:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC0A8606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=L/nRrE6e
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797911224; h=From:To:Subject:Date:Message-ID:Content-Type:MIME-Version;
	bh=djC5Bau1juOKsqKytY8EcjwPPPpHXHrCGkL18OJr8II=;
	b=L/nRrE6e3RtSHq2aFRN64OJoXfAz0Os5W99XayiwOdAMow+gxh94WMvouLgKKe/5i2XsOs8Feu7M0y5yuYoUU9Z1m2Ehod9IcuuCP7z9u7/T8jOtuKu6P1faPIVmDqQ2NY9NBMsMc/Ou9RzacTq8/8j9wCqSWWfu6QQOQ8xhaOE=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.1081458|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_regular_dialog|0.174697-0.0113384-0.813965;FP=18438514479644901112|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033045005058;MF=guozh23@xiaopeng.com;NM=1;PH=DS;RN=8;RT=8;SR=0;TI=SMTPD_---.kTHyAR3_1797911223;
Received: from 127.0.0.1(mailfrom:guozh23@xiaopeng.com fp:SMTPD_---.kTHyAR3_1797911223 cluster:ay29)
          by smtp.aliyun-inc.com;
          Tue, 22 Dec 2026 11:47:03 +0800
From: Guo Zihao <guozh23@xiaopeng.com>
To: Lino Sanfilippo <LinoSanfilippo@gmx.de>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] net: slicoss: make the firmware size checks match
 what the loader reads
Date: Tue, 22 Dec 2026 11:47:03 +0800
Message-ID: <179791122316.2095056.3172654605803541711@xiaopeng.com>
In-Reply-To: <75e07724-43ef-47a8-9c7e-76a5f7f7ea66@gmx.de>
References: <20261218022405.136461-1-guozh23@xiaopeng.com>
 <75e07724-43ef-47a8-9c7e-76a5f7f7ea66@gmx.de>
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

Hi Lino,

Thanks for testing this on real hardware -- you are right, the extra
padding requirement breaks the driver.  Indeed both main images are
exactly datalen bytes long: gbdownload.sys is 98324 bytes and
oasisdownload.sys is 81940 bytes, which is 4 + 2 * 8 + 32768 + 65536
and 4 + 2 * 8 + 16384 + 65536 respectively.

v2 is posted separately and follows your suggestion: the padding
requirement is gone, the low and high instruction words are read in the
inner loops instead of being pre-fetched, and the second pass advances
the read index by the section size when it skips a section whose start
address is below 0x8000.  The fix for slic_load_rcvseq_firmware() is
unchanged.

One difference from your suggestion: instead of size_t, the sum is done
in u64.  Sashiko pointed out that size_t is 32 bits on i386 and ARM32 as
well, where the sum could still wrap; with u64 it cannot.

I have checked the loaders in userspace against the four firmware images
from linux-firmware: the reads now stay inside the images and the write
sequence of the first pass is unchanged.  Not tested on real hardware,
so if you get a chance to give v2 a run on the card, that would be great.

Thanks,
Guo Zihao
