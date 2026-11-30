Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796021886;
	b=Zi+WXtAWyVg2twPKTYic3rnRkMcWHr27NoeJWnlrXauDLlU7U7z8l5HybYjILV2QmmsN
	 vsJtorZT6S0EqmPvraV9L1DHaPkOvMS1WLkrHVGmXvrZ2nyfWGHI/MBXqZNzkvPQA0mVd
	 CTlNubUGez0tt+nl2t0R4sKGrgFSJnfJDbOSugdONDovV8l8H/hKGWs8TKk7pTqVyTcgA
	 RxiLIT6z/SJznnyRIL79nVH5/WEYieOgF8AIY/DLvLKkQtUoSmW+jnhifV6p2MNJ9Ffe1
	 B82wWE1G3qx+v3ua+IjzCvsVlylqVTEDaW95SmsyeV+Lo30OrQCQHEyX97zAY8gpViQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796021886;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Wq6K9+MT8ragRxtjkGqMYkrrGtQSAbRvP3tF1FvfFFg=;
	b=3mw7eqLQlsZQUCKpQhIUn7OU0CDZHYzudit8ZihjNGc4wsp+u2KI0XqAVetVqJsTTGPw
	 XqXCX5aWxVBttsMNqrgWO6TA5SWo2UAGKuF6cBLE+mSJPswnDLP8hLCm4afE/baPU0Bws
	 5R7VPQRNCOjWNAl2mPX9/901YHDjy2YUFPH7tcQauoMaawFSFLD40zwGtIh0xRqQqCGLi
	 KDwmnGv5S7S8SYGA2uS9DzzjWX0ct/fKGBjMSZOadVLw/nArvpPIA7zMEXYNxPYr2f8+F
	 w+Be75FrtdEcN10g4aF545zc8XO+caoXhnqBKGuZiGlZLc/zW/ypmGVnxT90zKWFGTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=motor-comm.com;
	spf=pass smtp.mailfrom=motor-comm.com;
	arc=none smtp.remote-ip=115.124.28.123
Received: from out28-123.mail.aliyun.com (out28-123.mail.aliyun.com [115.124.28.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92260606A330;
	Mon, 30 Nov 2026 06:58:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92260606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=motor-comm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=motor-comm.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.151943|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_news_journal|0.0240173-0.00685457-0.969128;FP=9076230835574704082|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033045038069;MF=kyle.switch@motor-comm.com;NM=1;PH=DS;RN=18;RT=18;SR=0;TI=SMTPD_---.kD9oDTn_1796021868;
Received: from 10.10.26.192(mailfrom:kyle.switch@motor-comm.com fp:SMTPD_---.kD9oDTn_1796021868 cluster:ay29)
          by smtp.aliyun-inc.com;
          Mon, 30 Nov 2026 14:57:51 +0800
Message-ID: <d5fba1f7-bddb-4c0b-a4ea-397f0337c0da@motor-comm.com>
Date: Mon, 30 Nov 2026 14:57:47 +0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v28 2/3] net: phy: Add support for Template
 Control register for PMA
To: Paolo Abeni <pabeni@redhat.com>, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@google.com, kuba@kernel.org, robh@kernel.org,
 krzk+dt@kernel.org, conor+dt@kernel.org, andrew@lunn.ch,
 hkallweit1@gmail.com, linux@armlinux.org.uk, Frank.Sae@motor-comm.com,
 netdev@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
Cc: ming.xu@motor-comm.com, xiaolin.xu@motor-comm.com,
 jianmin.wang@motor-comm.com
References: <20261104060636.3901918-1-kyle.switch@motor-comm.com>
 <20261104060636.3901918-3-kyle.switch@motor-comm.com>
 <c14fb8f4-82b5-4aac-8c64-a2dadb210e9a@redhat.com>
Content-Language: en-US
From: Kyle Switch <kyle.switch@motor-comm.com>
In-Reply-To: <c14fb8f4-82b5-4aac-8c64-a2dadb210e9a@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


On 11/10/26 23:00, Paolo Abeni wrote:
> bly been discussed in previous re

Thanks for the review, and apologies for the delayed response. i will

replace it with the plain hex value(0x...).

