Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798103206;
	b=VYaoXL0N3bPzVDgNFi4rbdd/QGjVUxOo0/Sb4enylHKFSecK5PusflKgzgVl1mIeCD1t
	 lIDOYktlnvYrJVpT92CRqZr4+8y00PPmSSFRohbp+ZW/dEOGBhV1+BcLHZLSzfGdc0avD
	 29kt5DJ8EOvrHgzWzRyGgfUaZ0qUxu/j3vAployUOZpE13rmCeTBbxqNJyhPSbtl4ZVEU
	 KGfPUPqdJPnALLSqupQXhttwW4XDMI3Yh9VXbEaNsPGodFX6WLEs7w/wOV8G41qvQJ1Vk
	 aOO46D3EEd9LaDDy1CXxaPP2TE0dcCmi9aekFsoWX24zrHuIoJpQ9PqFDVN9rbBs9Mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798103206;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=qHAEJdyW9SLkD8nOR26M6AxNisZY4hnDll8NU1OwShM=;
	b=zsR9RPwQdP3Ea3UNnCBNfH1FtEHdox8ffTQqkl/p+ucheZXSgxX6cXZCOLNmVjnMZU8n
	 Plbusd9O9pF08JC8b1aOTsSYeKI1zj39M+ByfhDA9/+44OLwN6frULiSSkeYukPt/MuAe
	 4WOGmKC+xmuEPPIWpz72owdGt2UQZ3Cnbt/0/QOCM/hbWqFqoH3fgK9rfAEXe/aQ/0rO/
	 j+Elc1dRK8hSYzEkInYHnY+nEqkbihw5EK8jny/F99SlKXeZaKbaS0b031woRpF5oXkOg
	 nuAA+rZK5Dns4X+EPaIWj+5kynNKZgxMidNVQ01GaiJKYmPIDelGUELn8ix2K1HgZzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=MrVI2KvC;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C91C606A31A;
	Thu, 24 Dec 2026 09:06:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C91C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=MrVI2KvC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version:
	Content-Type; bh=qHAEJdyW9SLkD8nOR26M6AxNisZY4hnDll8NU1OwShM=;
	b=MrVI2KvCLrK0P9VHmob5JnQWYCDDNgSY8f4RhgjuFwVgUhn7gXkavfBw1iMdL5
	WjPYSs24gBmwl7k7w1XglTsk2CpH95U3vcICXf59ATLo4YrAeyLX1WN9EnAYrY/X
	1kpn9FhV3m3fNsQdwnuiD90IguKpugm3pDnLx1skQc930=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wD3P3d_4CxrEdhZRQ--.52922S2;
	Thu, 24 Dec 2026 17:06:08 +0800 (CST)
From: Junlin Li <junlin_0118@163.com>
To: netdev-bot+sashiko@kernel.org
Cc: aleksander.lobakin@intel.com,
	anthony.l.nguyen@intel.com,
	przemyslaw.kitszel@intel.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	intel-wired-lan@lists.osuosl.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] libie: clear FW log state and guard data path on init failure
Date: Thu, 24 Dec 2026 17:06:07 +0800
Message-ID: <20261224090607.230612-1-junlin_0118@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179799696702.179043.9579507087947767031@kernel.org>
References: <20261220093448.183432-1-junlin_0118@163.com> <179799696702.179043.9579507087947767031@kernel.org>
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
X-CM-TRANSID:_____wD3P3d_4CxrEdhZRQ--.52922S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxUa2Q6UUUUU
X-CM-SenderInfo: xmxqzx1qbqiiqy6rljoofrz/xtbC+AA+0Wss4IDxIQAA3g

On Wed, 23 Dec 2026 03:36:07 +0000, netdev-bot+sashiko@kernel.org wrote:
> - [High] The fix is incomplete.
> - [Low] The patch now sets fwlog->supported = false on the two
>   allocation-failure paths of libie_fwlog_init(): the rings…

Thanks for the review. Both issues are valid: I have sent v2 as a new
thread to also clear fwlog->ring.{rings,size,head,tail} and
fwlog->supported in libie_fwlog_deinit() and keep fwlog->supported true
on the post-libie_aq_fwlog_get() allocation-failure paths.

pw-bot: cr

