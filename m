Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796351310;
	b=ZzJESVuNNev1MwWSdkp3cVrFR95Bt1skkf3tWQFfieLpp2D2YEv/BghL6J7oli+SSaxI
	 1t6pkGNDPqIhMVwWKtRxMI+/LrGtSUM0HOqyCGtOMY8NUcnZf9VWyRbNZ/ad4zq1hizQv
	 gZWeq94Pj13dIxKXLviyTc3R5ox9nRycmW9zdlwIK+uybIZWZ+L7er7PR1E5fWVjT21TO
	 He2H9BhuLA7+6ezrrdpA4OHPbsITUrkwt6jQJaMfndO0Xi4sAMsL6kIwt9VIC0fVwLSUq
	 z2ke3UEUbfVWbnWs4toK3yIBr7CAcOqMqosma0jI/Bxu9cTQP2J2NBM5mVYT/9gxfxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796351310;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=FgSYTzpCKUFLomztkxtKT9ShGtidM6g0NWf0qlFcmio=;
	b=eP0YAq1t4Rk1f1ZTH9MMK/C+o9jyKkmKwzl4L1N4AW+08rVyI3dnVK0AlxAaeoCHsjXx
	 Wxeuo79a2G0otEwza607A+cy/ma/rzbYELKOUjOFmeY4dYGE1oZKKVcO4XctdxW3ueKwx
	 mgXTTAWCWOd+daGEX83N8EbQ6KQHtA7v6Fdcfg6oV+aZ2GtmHC2rHMq6CLZl5tKXrqYLZ
	 JN9/xYEenkPUJz1AlE0XD6wvtgx4aQNQRIHurgfFH8YRB6mqhKVwvMixq9Uuvjv9+CCxh
	 HDmCumSmKfdtknXDV+5LVajFgQCq4EJdk3YU+vkKxmNeDPSV28Jy01hCt+d8g+X59sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=i2i+m1cf;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC12B606A32D
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 02:28:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC12B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=i2i+m1cf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Fg
	SYTzpCKUFLomztkxtKT9ShGtidM6g0NWf0qlFcmio=; b=i2i+m1cfmaOGBTrmzO
	ABFnTBy9/h+weqPjHdlEUl0Ynfg1pUmlPD/H6UncwbJOq8qq/XxRthUDrzGJ9TRz
	Nw10DqtuHAY+bgSnGgO0QhS6LeI8DLAycGNomxXyGZ5YrW8g7+NrRjepb1susLMJ
	CVITUKUHL2V/SsTWuBNje8hBI=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wDXd0UqJRJrnIG1NA--.16457S2;
	Fri, 04 Dec 2026 10:27:55 +0800 (CST)
From: albin_yang@163.com
To: ryncsn@gmail.com
Cc: akpm@linux-foundation.org,
	albin_yang@163.com,
	albinwyang@tencent.com,
	baohua@kernel.org,
	baoquan.he@linux.dev,
	chrisl@kernel.org,
	kasong@tencent.com,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	nphamcs@gmail.com,
	shikemeng@huaweicloud.com,
	youngjun.park@lge.com
Subject: Re: [PATCH] mm/swap: skip devices without SWP_PAGE_DISCARD in swap_sync_discard()
Date: Fri,  4 Dec 2026 10:27:54 +0800
Message-ID: <20261204022754.3602255-1-albin_yang@163.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <axGdI7_BgsQhC54b@KASONG-MC4>
References: <axGdI7_BgsQhC54b@KASONG-MC4>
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
X-CM-TRANSID:_____wDXd0UqJRJrnIG1NA--.16457S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjfU1R6zUUUUU
X-CM-SenderInfo: pdoex0xb1d0wi6rwjhhfrp/xtbCzguyVWsSJSsOkwAA3I

Hi Kairui,

Thanks for the review.

On Fri, 4 Dec 2026 01:15:20 +0800, Kairui Song wrote:
> Maybe should be f9e82f99b377?  The per-device lock churn came from
> 9fb749cd1507, but that version walked swap_avail_head, and full devices
> are removed from it, so with swap 100% full it iterated zero times. The
> reported hang needs the start_over/plist_node_empty() restart that
> f9e82f99b377 added IIUC.
>
> And maybe need Cc stable?

Agreed on both.  I'll move Fixes to f9e82f99b377, add Cc: stable, and
send v2 as a new thread.

Thanks,
Wei Yang

