Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796088629;
	b=GPovQ5dKDPYCd9h0sfjV/CBmAwLKRyaT+1Kd1GXConFvBpqm3MPu3Fq7sLnrDUNUTbsy
	 aisaFt6eaKwF0RQLCuGt00nngJcrC3u+4mzotOmOi3U2LJeeI3C05IoWiglfih6dAbBEO
	 87qjpe16iohpykZOQBKITaSrcGkWWvkN5mTxkQsZa9UcgT8vRACvPpFKgG0EuBCBRKniC
	 o5Hs9vqKPkhdLiOh5yDbPNcIjwcSN1xDY+n2o+ajZJtiIpJ23XB4a7RQqyrEGt7vJggXh
	 hVIwWP8dgpdHZIO5UnwB+uNrYPXOBa2DX214FkcJYH4x4YkmJxZ9xAp/iri3tAZ0ZaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796088629;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 Date:Message-ID:To:Cc:Subject:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=gAqOCtDbfCve6Nh3FmyTY7iaBdEpk/ZmyJ0dAASKzWQ=;
	b=UYLXrdV0CNK7mRBlbnSXvt8misH+ItMIPJNhVus3zx/EVAgAC8J5JmPSwcqLz0uvHdNo
	 qTKajVwxKPXkdy9HR1678kpglgoKb2c2MWZ/tbHXygqZ104+wCvp3mGCDEk9+SCyXVD4A
	 bE5QgCPddEdjYtVeALi4TUR+OQH1ksPYtG22EOLTvsSn4IrDZGhrd+MEgzoQcMzg2dts7
	 Yh24Azh9UGpRH4pGrh3/M+Q1KRpELW1ZlkKxH0RXIwY2Jyxz1anJtYXxFYikuc9nS0t8D
	 mbiqhRuvFUGDS2Z1Uh0g62WwfKRgLWGEB5jwoz6G+PS9FykAPUR6H8hhnjdemRVe5YA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=ezNoEeWQ;
	arc=none smtp.remote-ip=111.22.67.135
Received: from cmccmta2.chinamobile.com (cmccmta2.chinamobile.com [111.22.67.135])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 03652606A329
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 01:30:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03652606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=ezNoEeWQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=ezNoEeWQkdeC/TYSTenW0T9S0TPr8W4DB5sKqNOVAqAo3uGbtUGi8qEe5VGaNQRLl2G6bg6U/AXnU
	 EbrIKfcE2JjU+aO9Sflnn/f8BjY6HAmeO7o+YlQtg6hAr6xRX9Ag0JNLjn+jtfcxygnSiUjGQHUR6N
	 p3jaPx1tpC2vUc6I=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app03-12003 (RichMail) with SMTP id 2ee36b0e23314d2-4ba8d;
	Tue, 01 Dec 2026 09:30:25 +0800 (CST)
X-RM-TRANSID:2ee36b0e23314d2-4ba8d
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from [198.18.0.31] (unknown[223.108.79.103])
	by rmsmtp-syy-appsvr07-12007 (RichMail) with SMTP id 2ee76b0e233061b-08d43;
	Tue, 01 Dec 2026 09:30:25 +0800 (CST)
X-RM-TRANSID:2ee76b0e233061b-08d43
From: Xia Yan <yanxia@cmss.chinamobile.com>
Date: Tue, 01 Dec 2026 09:29:58 +0800
Message-ID: <179608859851.20706.4670687392642504600.hisi-inno-v2-review@cmss.chinamobile.com>
To: Manivannan Sadhasivam <mani@kernel.org>
Cc: vkoul@kernel.org, linux-phy@lists.infradead.org, neil.armstrong@linaro.org,
 p.zabel@pengutronix.de, lpc.li@hisilicon.com, xuejiancheng@hisilicon.com,
 shawn.guo@linaro.org, shawnguo@kernel.org, kishon@kernel.org,
 linux-kernel@vger.kernel.org, yana06070@163.com
Subject: Re: [PATCH] phy: hisilicon: fix UTMI reset leaks in INNO USB2 PHY
In-Reply-To: <179578227492.13164.6236523920077624562.b4-reply@b4>
References: <20261111085942.159625-1-yanxia@cmss.chinamobile.com>
 <179578227492.13164.6236523920077624562.b4-reply@b4>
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

Hi Mani,

> This is not a critical fix to backport. Please drop the tag.

Thanks for the review. I have dropped the stable Cc in v2 and added
your Reviewed-by. I also wrapped the devm_add_action_or_reset() call
to address the 80-column checkpatch warning.

v2: https://patchwork.kernel.org/project/linux-phy/patch/20261201011859.16873-1-yanxia@cmss.chinamobile.com/

Best regards,
Xia Yan


