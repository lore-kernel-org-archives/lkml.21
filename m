Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796013658;
	b=o/ZNuOibWGAQ54Zu1Mhj1wkaMqdkA5iLEncbExeDsHE+GfTcQ6fhScund8w+IkVqKPGi
	 Kxfv22m0ZEIV/GO0j0MYHM/Bq426Ih+QzXiK0oskXkKb5AilGDdW/GGkDnfb2kgAnOKS4
	 Tpwp9IuoWp8b81OH9hMqXiYjnhlFSMtx0fmQQApQO6zqPZom/O7qCb3XDDwBP5/bh4afx
	 fB73sa58R5Y4DJW5CDIphzZnwesg7a8FId3ihJgnHwK5w6oPEZGnVILFAgf10bEutiv0/
	 8BWXSuhomh4uQkY9oLjBpXNNUML9CiyKPMq55gIOaqWLecuNyyL/YJsPXDYtC3bRqkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796013658;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1Ep+ZNnVU+ERyZD8xzPmPW++F1Sb1A9EU5Y3w5xZBJM=;
	b=cGhu4pnsWCxMN1HYcMhuvQp3WeNwMSaKKyfun9kLx1p9l/UUvGhP0AoRvxdDp7laCbne
	 GqrhBnX19xXOMGyBpfEq4/a35aa0l8yPw6wU2h3J4Ca3xDyKp8887sXw8NTIqEeczzK2Q
	 LvOd+RCPIViC8iFFF9UxPaj2jOsXPXv4vEJFKu6hdlb23zl1LskhJ/tXWE7T6iHmQ0h14
	 6DfYcBv6CvMkt2IDBKpdQ/rzKvFybYtwLa9ETTYd3CzFYH+8tFpg1+d2fLAd+Z4QcZZSe
	 NsPb88TvOv0LMkksbmjLoKUxItMsdS7YatWzpUt/YlaydNqs//w7eXZc4nyvAUHV0OA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=Kfy58YxX;
	arc=none smtp.remote-ip=111.22.67.139
Received: from cmccmta6.chinamobile.com (cmccmta6.chinamobile.com [111.22.67.139])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 15955606A31C;
	Mon, 30 Nov 2026 04:40:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15955606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=Kfy58YxX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=Kfy58YxXABTwJDlyCwKMb+NJpHZayZ8xHP2VABqTCpiUqQNhrGU4k8uES6RVJP5HrvabK8ek4U5RI
	 S6j8v7GOUeGT7pmx/0KP7l3RMDfV9yoohkrVpMfevfy6MwvyRMW/TWUABtqiVVi+V2Pk8IJnttiF7i
	 4X8x4AHd1FB2eAXs=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app05-12005 (RichMail) with SMTP id 2ee56b0cfe560d9-74243;
	Mon, 30 Nov 2026 12:40:54 +0800 (CST)
X-RM-TRANSID:2ee56b0cfe560d9-74243
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from Z04181456177947 (unknown[10.55.1.71])
	by rmsmtp-syy-appsvr03-12003 (RichMail) with SMTP id 2ee36b0cfe544d0-6ef6e;
	Mon, 30 Nov 2026 12:40:54 +0800 (CST)
X-RM-TRANSID:2ee36b0cfe544d0-6ef6e
From: zhaofeng2 <zhaofeng2@cmss.chinamobile.com>
To: netdev-bot+sashiko@kernel.org
Cc: Zhao Feng <zhaofeng2@cmss.chinamobile.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] net: ethernet: sunplus: spl2sw: fix OF node leak in spl2sw_probe()
Date: Mon, 30 Nov 2026 12:40:52 +0800
Message-ID: <20261130044053.2022-1-zhaofeng2@cmss.chinamobile.com>
X-Mailer: git-send-email 2.55.0.windows.5
In-Reply-To: <179585308901.3135.3807804002976380282@kernel.org>
References: <179585308901.3135.3807804002976380282@kernel.org>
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

From: Zhao Feng <zhaofeng2@cmss.chinamobile.com>

Hi,

Thanks for the review.  All three points are legitimate:

- [High] Correct - v1 only covered the normal loop exit.  v2 also
  drops the reference on the three in-loop "goto out_unregister_dev"
  paths, and the commit message now describes the actual coverage.
- [Low] Fixes tag added (fd3040b9394c).
- [Low] The diffstat was indeed written by hand; v2 carries the
  correct file name (spl2sw_driver.c) and counts.

v2 respin sent.

pw-bot: cr

Thanks,
Zhao Feng


