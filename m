Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796111251;
	b=Y9/HgbsrIo1jeD5ZLhk76orxMNhovLKWSRf9IUgV8DSfasjCo12dNIbET/DQTUWazn2y
	 HPvOxH50HVnera5+tAlOBZZk5XTXFxIiGEz0vPQ3mORjWnb6gWnVU5rUpS8RgayTYxJqO
	 u4ZVMZzvLf5M9ciL/XM5KrDrg6eGDmFkmyn9DQhlrZuzr5c7CxQ9RMTvvvF+FvYgyxSYR
	 XGvZx2XgLyM0nIVnEN4LEvHHFA49Cx+wSxDQUUCb+S4bU27208auHM49Hf3yOIenUl49w
	 8aV7Rl3xJisWUDrY36KGvVDko2q9bvamVudTHXgezvxL3Aal7yjDwayjgaDFz+H6RXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796111251;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=AE/vpXWkvO975W+F/qJuSfFzN9Bhouvqo7hzXBJiQV0=;
	b=myrszSjI8kMdA2l5zLn7JFX6w5cRSbJN37w5M4tXYRBIQMU66+ykIxzfbTLDG7KEwNLE
	 2W9+y9raTzu0PU/tsPIsEK17fTudwPjUZyJ6AKtxejsyrPlvJO7RG6yt4miHd9Lksaw4f
	 xviJITns1cqFk0NUmNRAtc001bi6Ld7hsUJ6Clg4nbyeN1csf+Q/W301XFLTAsBCD9JfO
	 PSo7TD2p2QU2yANdiqKqKbN0lLYvzgchak2kvQ9eVBfmVomM5xcdPjk58rATr20i+N2ED
	 h3ZC0JqZkQIfTqUzO8VJIb/514dVZLcIfOfhGuAp7sRMmr3wU2Tc7rqePcWsE0CxwDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=uEoJL+OG;
	arc=none smtp.remote-ip=111.22.67.151
Received: from cmccmta8.chinamobile.com (cmccmta8.chinamobile.com [111.22.67.151])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A8F97606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 07:47:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8F97606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=uEoJL+OG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=uEoJL+OGWVuV6GeTxdtnKua8GXTC/8RSLo4m/51h8gVJiJRxfoWtcW/YDOK9uaxgLAPmnULw02OGK
	 JSlD979FcvE7Lw0EqVvIsJj2WzOPg/kx8uZwpAMpIXtCTW5VX5SVNqQ3bagVhk9YUpMWAm3pUOqzG/
	 l373EkoOK/JSjPgE=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app06-12006 (RichMail) with SMTP id 2ee66b0e7b8cd80-50645;
	Tue, 01 Dec 2026 15:47:27 +0800 (CST)
X-RM-TRANSID:2ee66b0e7b8cd80-50645
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from DESKTOP-3K8GUTQ (unknown[223.108.79.97])
	by rmsmtp-syy-appsvr08-12008 (RichMail) with SMTP id 2ee86b0e7b8d4cc-15d41;
	Tue, 01 Dec 2026 15:47:27 +0800 (CST)
X-RM-TRANSID:2ee86b0e7b8d4cc-15d41
From: Xiangwu Lai <laixiangwu@cmss.chinamobile.com>
To: suzuki.poulose@arm.com
Cc: Xiangwu Lai <laixiangwu@cmss.chinamobile.com>,
	mike.leach@arm.com,
	james.clark@linaro.org,
	leo.yan@arm.com,
	coresight@lists.linaro.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] coresight: Fix fwnode leak on failed connection add in ACPI path
Date: Tue,  1 Dec 2026 15:47:25 +0800
Message-ID: <20261201074500.1803-1-laixiangwu@cmss.chinamobile.com>
X-Mailer: git-send-email 2.50.1.windows.1
In-Reply-To: <20261112021741.1803-1-laixiangwu@cmss.chinamobile.com>
References: <20261112021741.1803-1-laixiangwu@cmss.chinamobile.com>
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

Hello Suzuki,

A gentle ping on this patch, sent three weeks ago on Nov 12:

  coresight: Fix fwnode leak on failed connection add in ACPI path
  https://lore.kernel.org/all/20261112021741.1803-1-laixiangwu@cmss.chinamobile.com/

In acpi_coresight_parse_graph(), acpi_coresight_parse_link() takes a
reference on the remote device's fwnode and stores it in conn->dest_fwnode.
If coresight_add_out_conn() then fails, the parser jumps to the free label
without dropping that reference, so the failed connection never enters the
platform data and the fwnode reference is leaked for every failed link.

Is there anything blocking this patch, or does it just need more time?

Thanks,
Xiangwu Lai


