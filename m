Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796196857;
	b=S+VJIoZS7lo9w+IOWk5NNjpvbMZypHrV2yptsN9VchSBEoKWCAb3xgJ+E6zPDEkPjDK5
	 Nz2v34SoZ6/vYUBhvYeI45vvhJc6QWUersWEj9gCYg1kxfhOlzpv08nw85g9jGLX21pfm
	 +/9lS9t3vUIDEtiYe3gDeavbYXM9s69FE4L7a7pA2MxlRITzHSVRjOTb1TeWgnogNqwHm
	 UwIPFeiX+Igbh6skMtnvgK/K+HkjSEsE86ntsCZ3vzx0aod6JXaaBg4GDlbOMxqgiMbKw
	 squB3lZ1Wid8h9xqcvvWmqE7w4pWjCbz3QjTwtE9lvIvZaowq+B9v3PzlPW6g8JhwkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796196857;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:In-Reply-To:References:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=3KSV/rbNGn+zps0S7zCCviS/T+yCnS+G9mEGMjco66s=;
	b=VMWXZ4sHuxQsXfI9MyRP8zzli1atKfePYRfQw8YRg1NBZC8vdoVANulFQSGGRiakUQhr
	 fiBkHpOaxjYivzE0kh8mA8Mll7uTI+fy37i1hFueT80W1oU04XKmImdd4eAxKP2vR5ipQ
	 WQ7f6OMp9x7QSae+GMF2RWpOAp/GZgycblu9v3Php0kIf+VnWvcCjonwmElSjNdS39VKN
	 jjPVu76fzxKGjcmPofHh9uMJ/Dicy4WVPX6Q6Ty7EelGi9nItPJK/oz7+sUB74TZxHdHj
	 zoSw7N7owjmXIfN2j0U47wSI0/15gE8HYDpRcIQvF7Ft3cfzMrr8if3jNfVLfqxN9RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=LsF7b1B7;
	arc=none smtp.remote-ip=111.22.67.139
Received: from cmccmta6.chinamobile.com (cmccmta6.chinamobile.com [111.22.67.139])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E493E606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 07:34:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E493E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=LsF7b1B7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=LsF7b1B7D3HsBDeYGd2ADEK1tSouz0al5HKUKixn0JR/LTk20EMPfxPBUW2E9u1Y6Rt2kj8vXUb8W
	 PZLtWgu5oApitKw0M4Y/G3CDRxd3CdS5xp542xQ+rVuCEjuzECe/55XY9BtyqAOIsmwEhiVOoMfVVl
	 Fgp1k3SAuOZvNu5E=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app05-12005 (RichMail) with SMTP id 2ee56b0fc9f7b18-8ad80;
	Wed, 02 Dec 2026 15:34:15 +0800 (CST)
X-RM-TRANSID:2ee56b0fc9f7b18-8ad80
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from [198.18.0.98] (unknown[223.108.79.102])
	by rmsmtp-syy-appsvr06-12006 (RichMail) with SMTP id 2ee66b0fc9f6eec-3caf3;
	Wed, 02 Dec 2026 15:34:15 +0800 (CST)
X-RM-TRANSID:2ee66b0fc9f6eec-3caf3
From: Xia Yan <yanxia@cmss.chinamobile.com>
To: Sebastian Reichel <sebastian.reichel@collabora.com>
Cc: vkoul@kernel.org, linux-phy@lists.infradead.org, neil.armstrong@linaro.org,
 mani@kernel.org, heiko@sntech.de, p.zabel@pengutronix.de, ayaka@soulik.info,
 kishon@kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org,
 yana06070@163.com
Subject: Re: [PATCH v2] phy: rockchip-usb: fix reset control leak
In-Reply-To: <aw9loPglDzKaZI6u@venus>
References: <20261201082805.50160d227cb63d84.patch@cmss.chinamobile.com>
 <aw9loPglDzKaZI6u@venus>
Date: Wed, 02 Dec 2026 15:34:14 +0800
Message-ID: <20261202073414.a9da63275a6d9eff.reply@cmss.chinamobile.com>
Content-Type: text/plain; charset="us-ascii"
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

Hi Sebastian,

Thanks for pointing this out. I have changed the call to
devm_reset_control_get_exclusive() in v3:
https://patchwork.kernel.org/project/linux-phy/patch/20261202073210.a9da63275a6d9eff.patch@cmss.chinamobile.com/

The deprecated wrapper already calls the exclusive helper, so this
keeps the same exclusive semantics and device-managed lifetime.
The driver object was rebuilt on x86_64 with W=1 and reset support
enabled. No ARM or hardware testing.

Thanks,
Xia Yan


