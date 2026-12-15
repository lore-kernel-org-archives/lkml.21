Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797371039;
	b=qgSayswHxo3g3s9x1yzAPJI1uLRYy2pQZB7nzsHtobA3lkZiBOfFYc9/aqSKi1w31OAd
	 vo0z733pPKDBBeQ1TydJ3W8dM6SXSDyYbk38kwMwfF8tWyKfrfVlf58bdZagLhqFVUOL+
	 pK/xV2FC5UwtXgQ7N8KAvtU1bqJv9dR7RGaK85cpT0EgNI4ex5XqSTNkwnJDqvszDVjLQ
	 LJy0Lse61f/3I8DPMSqX/R/y8XYBlTxyebRShTIRdJv4pyLwz2jwjkL+u9FqzmTcdAWJp
	 VDGuyArDG/AKgAga++F9eW+AB7dqYeZ09LPAS7ReyQtxt2x9cwBfs5mIarDXOUC0TLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797371039;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=bE3IUl6cNEXhoB+ZZIXwDH7xh15dDTaKCuRZyJu9FfI=;
	b=j1SxGvBh0dnVT6YLu2ZdN+4V3X7Y7OjRWdrlC5+oJT6lWj5QZBoKQgTT0GhzEpAI129p
	 NsdWi+55NNV0dA3aQ6kYtVCZXqg27KiH/Qs+yRu7fsD7zxLTmXmg5H7ixq5nsKO/PI0CV
	 ahn6k28mFEEeSyop1DAd8T8rwlhQZRyS1/qJDuEqGhHhM6YFuDTbU2p+3pLHH5iEd7pCM
	 34QDpquZM2rkQXUOma9jlZJOSiDSyaVm+IaHi13T1b1x96W7ETK5Kv3SlXW2Apc59R42h
	 Ojn293lmwEviXSFzWzyw1OfXVrrOkxxiMZLSEy4W7M/HQNGGk5oxFgN1G6WEb2uWTHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b="Gg/XthlR";
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD7BD606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 21:43:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD7BD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=Gg/XthlR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=bE3I
	Ul6cNEXhoB+ZZIXwDH7xh15dDTaKCuRZyJu9FfI=; b=Gg/XthlRVSglJOz8XMVw
	f1Sr1EUm6TZXggtOe4qWDhlzRdZmRW0XK8VRoKp1ZreZ9/81lpwM1XgJJ1+FqUec
	Ib1UsSfV+CQJgx39taW6etyDNdNMA6/9G8lNbNEy0Pm4T/Ak+nA4zwzn9V+2czT3
	Gvdo4lXZ4ejkAyLEkoeIoXzTz/feLTIkWYnvXe8ju8cvh3tu+ALJ24c8HE0GKq8X
	mBAUdGXNHCEf2sn8vMqMFBFZM/bOkw7xUrLroKOKbYe31uIizmgOrKN7fVBWPvnK
	YKc7dhgnHmEcho0ZrMXUbtk+kkVCThzgn2g7DnfobmfHCP4vf/Bca7jI+X52WCZU
	/w==
Received: (qmail 781012 invoked from network); 15 Dec 2026 22:43:56 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 15 Dec 2026 22:43:56 +0100
X-UD-Smtp-Session: l3s3148p1@T+sqDrNicqgujnuH
Date: Tue, 15 Dec 2026 22:43:56 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Yige Jiang <yigejiang86@gmail.com>
Cc: Andi Shyti <andi.shyti@kernel.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	linux-renesas-soc@vger.kernel.org, linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] i2c: rcar: release DMA channels in probe cleanup
Message-ID: <ayG0nBw49Jjx7hh5@shikoro>
References: <rc-vc182-v2-20261209-20f566d68802@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <rc-vc182-v2-20261209-20f566d68802@gmail.com>

On Thu, Dec 10, 2026 at 01:55:38AM +0800, Yige Jiang wrote:
> The out_del_device path in rcar_i2c_probe() cannot leak DMA channels
> today. Only a Host Notify setup failure reaches that label. The driver
> disables Host Notify on Gen3 and later controllers, and earlier
> controllers do not support DMA.
> 
> As Wolfram Sang suggested, call rcar_i2c_release_dma() after deleting
> the adapter. The call does nothing on the current path. If a future
> caller reaches out_del_device with DMA channels allocated, the same
> cleanup will release them.
> 
> Signed-off-by: Yige Jiang <yigejiang86@gmail.com>

Applied to my for-andi branch, thanks!

