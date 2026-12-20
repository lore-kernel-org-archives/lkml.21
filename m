Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797778585;
	b=5lOceGCg99O7rOXcOVkom5JdJ+NiEGb1uEXYXUgM/MQHGStbssfEKi3+Ebasfx9QZaDq
	 YB6kCT0cZfnBhFLiFB1zkuAo1wEJ58R9370d60q2F99zkCiPc7oQnt+K0PBratdCYT0qV
	 rJOmnwvO8cDXa9Ez2SoDg19z0k+DisOLEiX69a9l0UNN7oNEXXkBd1SDdNQEDAGFCxC7U
	 I1yw1a8KOJpcfQIswPPROtNm12QEU3BQCO0mWXfETqxZ9CGMYmep5mF2KcwRhu2o6zqA+
	 X4iZCNK+UBUcJTkbRz3S8W3jjMQG8/5euY/bgp6sd3t5yh/UMfHVBuVPyvWCogJIMLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797778585;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=RJPZzMVVGMX0E7jupjBJxPkUKYInzht5zXLTaOIr5Do=;
	b=C/hOPFPRYu4DyvapYa+TpGe26U0Ocv7gP7w2SzCXVK6/e1TOO34+IHloFm452+cQRqdE
	 YEMVH7mONKSTO3URs0jwLB9qYXYe3WiFxyeXe2jtH4Be9Ykekqhqwd6Gw/z6R6nYv6w5V
	 DUbkG6jmguiHjTjFGsWsml7No6Mk4juwwb0gv4HgKsNpZ3ERKHoo+jgDidhKMpHnEjaZZ
	 nZuB18c8Yy/KVWMSQRopCVKe6ZAnoywnG0SHLAt9dh2zHP/JK9BJLfjrTGrBq3oGyi95R
	 Va4vMdKs4/DiIEj0+p/9NYMjB7Qk6deQ+7yayoa2gMI+VtgfHFHtyqdATGbczb2+VxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M8YCNEAJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 702CA606A325;
	Sun, 20 Dec 2026 14:56:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M8YCNEAJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A0BE11F000D9;
	Sun, 20 Dec 2026 14:56:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797778585;
	bh=RJPZzMVVGMX0E7jupjBJxPkUKYInzht5zXLTaOIr5Do=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=M8YCNEAJkBDDd4VsTJ6IM2rO1PETUTiIgKAa18ll4l13H3cFRu17RQFXzAY0qU/8o
	 e+k9zdELzimkduaQ2SS51bd/oo1ZSqlgKPNRD2X/UEGBu5hJxa4en4XGftTyq+go8W
	 niw38o17RL5u5/S380R8t5LXeSuL/3k25Hw5W61syMHu/LFBj+AbjO6vavOkP9HSMR
	 KXPnyu3N6IJqicqQ1DwyHE5LFSHBmRzakl0P+U+HaG7lEFswOrnEc2N6slBA6+Agk+
	 Z2GYrO4OKlWQeN4m3DcUIRT7I9yDUgfxpydHJtOPhyM55nCErP1Bjsg4jL6klSDz/i
	 4uWxQj6peSKJA==
Date: Sun, 20 Dec 2026 06:56:24 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Meghana Malladi <m-malladi@ti.com>
Cc: <icheng@nvidia.com>, <marco.crivellari@suse.com>,
 <kees+treewide@kernel.org>, <laixiangwu@cmss.chinamobile.com>,
 <arnd@arndb.de>, <horms@kernel.org>, <afd@ti.com>, <parvathi@couthit.com>,
 <haokexin@gmail.com>, <linux@armlinux.org.uk>, <vladimir.oltean@nxp.com>,
 <rogerq@kernel.org>, <danishanwar@ti.com>, <pabeni@redhat.com>,
 <edumazet@kernel.org>, <davem@davemloft.net>, <andrew+netdev@lunn.ch>,
 <linux-arm-kernel@lists.infradead.org>, <netdev@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <srk@ti.com>, Vignesh Raghavendra
 <vigneshr@ti.com>
Subject: Re: [PATCH net-next v11 0/3] Add Frame Preemption MAC Merge support
 for ICSSG
Message-ID: <20261220065624.42f8cdf0@kernel.org>
In-Reply-To: <20261216160344.166468-1-m-malladi@ti.com>
References: <20261216160344.166468-1-m-malladi@ti.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Wed, 16 Dec 2026 21:33:39 +0530 Meghana Malladi wrote:
> v11 adds a preparatory phylink migration patch (patch 1) and
> addresses all v10 review comments from the sashiko automated review.

Still lots of findings. I haven't checked if these are pre-existing,
because we need to wrap up for the upcoming PR :( Please resend after
net-next reopens next year.
-- 
pw-bot: cr
