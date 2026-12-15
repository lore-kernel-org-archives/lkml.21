Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797301247;
	b=Jk8BIQSQ7YskHBI+PX0VpAYwdJ6gSVQPZDyY89fe74iXswq0QnHkJan575VaYGZDb6hF
	 5ado8tNE2gbzQ2ED+hs3DOncJUKs9WxshXQCLYQurMd+6apB29A4i3A1rjpHNaqH/zqEP
	 3yz6k+GezUgVujlmWnYKKjf0wyiXgL1276OPLt3XYyTE2DDZkgXmER1PFN0dLXUYV6dLH
	 vVGZsT8mbaHR75GoACxtSBRihKcf3KFxLzpDm89UKaqzrIm3bd7sQPxSklJrD4bHoliRV
	 syhexFhK+4+OX0PntDemKwxjAypOfz0++554q98XeX2kMO5ybeQUyKv0gHpNmTEIecA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797301247;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=1N2iBBZQTPsFjCPrOukukO3gk1zhTcR2jiMXNTPvgUI=;
	b=yaEesv8kNYZ16epjvDhNyzXTMOzycg5mpfj6AQ6ooymLiAAuOfitFQ2jMeA4v+2FDcet
	 XNnt00rX494UCqKzPB7gYjZ8q7q3yVS8dbehPPDD4Oem5Orb8YZzDCeJC5cRbkc+9qaZz
	 EIVb7NU5HHyjjmuDfToKSW25H+zG2jLy769JhgJsMxWQXqYlXP8ryxTDJHKETnmBRKoTh
	 3YV8mTWdr6hFVYq2cCe+8qgH3A8ZMrbS4Qtl6s9O1jEI3kP6VVB3X7LfaL0tEIeAw/tC8
	 efH43bZ0E6Cnq7LyJQiMa+3pMpi6L+lgPLb4I3PxBrZ9mqpYEpSkGyc4t27pgirl7mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=hI5bUqH9;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B04E606A31D;
	Tue, 15 Dec 2026 02:20:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B04E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=hI5bUqH9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=1N
	2iBBZQTPsFjCPrOukukO3gk1zhTcR2jiMXNTPvgUI=; b=hI5bUqH9QX3Pf9IhzY
	Vql9g+BxVTAT8wOPzz9rt9O7vpaIcd0RW60FRxVbFjS6+ZqO05rpKpzsT/c66Yds
	rE0zNcvqUvZRtMsDaD77q8XjsDZ1x9P1EprMz60HxzsBj2vG+cPHiNIlU3oz5odg
	M3qDrSg01NUOZeu2D9GlcTPck=
Received: from GHT-5854251031.localdomain (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wD3v6SuoyBrP9kXPA--.9492S2;
	Tue, 15 Dec 2026 10:19:30 +0800 (CST)
From: Wanquan Zhong <zwq2226404116@163.com>
To: netdev@vger.kernel.org
Cc: chandrashekar.devegowda@intel.com,
	haijun.liu@mediatek.com,
	ricardo.martinez@linux.intel.com,
	loic.poulain@oss.qualcomm.com,
	ryazanov.s.a@gmail.com,
	johannes@sipsolutions.net,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	linux-kernel@vger.kernel.org,
	zwq2226404116@163.com
Subject: Re: [PATCH net 0/5] t7xx: validate DPMAIF RX, handshake bounds, and CLDMA teardown
Date: Tue, 15 Dec 2026 10:19:24 +0800
Message-ID: <20261215021924.24124-1-zwq2226404116@163.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796279181.git.zwq2226404116@163.com>
References: <cover.1796279181.git.zwq2226404116@163.com>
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
X-CM-TRANSID:_____wD3v6SuoyBrP9kXPA--.9492S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjfU8hFxUUUUU
X-CM-SenderInfo: h2ztjjaswuikqrrwqiywtou0bp/xtbC9BL3T2sgo7KcOQAA3h

Hi,

These issues were found by Google through a Gemini AI review of the
t7xx host driver. They have not been triggered on a live system: there
is no runtime reproducer, oops, or kernel log. The patches are
hardening based on that review, mapped onto in-tree mtk_t7xx.

I will include this in a v2 cover letter if I repost for other
reasons.

Thanks,
Wanquan Zhong

