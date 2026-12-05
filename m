Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.30.211.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796470998;
	b=eSDEDF3O5jOSIg5M1lZ8YaOX3/4i2MKJGRd4Ebc3O2vxhWkIepXutdQa8GLftSL8kXD1
	 s2bfURFbTSj6m/M939szCxLbe1C9wvZUQcq7aKL8G/4ApvOSBvYSh2fbMTYqY3XzSZi6D
	 5KeJaLW5qmcdxOcEJVDZiko/BM2tHS2in5tLgMe4s+Sw8f2dM4TDf0YHyzKFznfzTpC1j
	 TSa0ARsmw1LrdsTEAKLpBEnLJBMNjuzE11+G7+ilttJWFDM6mVhBjOERDc1mrz3vRn4h0
	 E3+aAuXbZpLjfknNJoHDufjVeIAD7Ls+zaYFwon6d0B9lOhHULXPsnwMUfFrJtH80JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796470998;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:X-HalOne-ID:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=18HTqtYLNTWeZjV1qRXOPqd8GyhG1RdDePN71JSDdy8=;
	b=5AQZSFilP2iOwFIhLFlx7l9Qrur0MuXHQjChPwsQmQVqgoG3ZrCLnG1XXTvIIdcE6iZX
	 Q5BiBzgbbiRNmjQash7Gh7M5zj2rksE5bl0iOBT06jbIywwqiO3CaHtuWdSlXV+qH19x5
	 LmtgfM1lw8OlCXrxPXHNE2IhllFT5v41abZmHWDaxnEeaUXdpg4GVB34x2CsmO2Bmlh9H
	 414J4gg+1wOgrF9Id0KxqRMoZrXcfSXnuUW2wZNtygMxJ3ciODOY8HqBQsZIhqU8ZTVaz
	 kfEeqQpDwGUJwdrUpgNwLddhTN8BtV9YnyVngnRbr+pk5RflRUuasd/WeN7pWhFbm8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sudmix.de;
	spf=none smtp.mailfrom=sudmix.de;
	dkim=pass header.d=sudmix.de header.i=@sudmix.de header.a=rsa-sha256 header.s=rsa1 header.b=hzFl+ihd;
	dkim=pass header.d=sudmix.de header.i=@sudmix.de header.a=ed25519-sha256 header.s=ed1 header.b=37DATN5f;
	arc=none smtp.remote-ip=46.30.211.176
Received: from mailrelay-egress1.pub.mailoutpod2-cph3.one.com (mailrelay-egress1.pub.mailoutpod2-cph3.one.com [46.30.211.176])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30A38606A322
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 11:43:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30A38606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sudmix.de
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=sudmix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sudmix.de header.i=@sudmix.de header.a=rsa-sha256 header.s=rsa1 header.b=hzFl+ihd;
	dkim=pass header.d=sudmix.de header.i=@sudmix.de header.a=ed25519-sha256 header.s=ed1 header.b=37DATN5f
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796470986; x=1797075786;
	d=sudmix.de; s=rsa1;
	h=content-transfer-encoding:content-type:in-reply-to:from:references:cc:to:
	 subject:mime-version:date:message-id:from;
	bh=18HTqtYLNTWeZjV1qRXOPqd8GyhG1RdDePN71JSDdy8=;
	b=hzFl+ihdSa3P0TsWw9/azXRlwHPxKmAajznmu+nxdsz3+0QePmW/rTI33R2OiWVRDTu317JhsPtmb
	 g485+VVBAv2eHBw2rGY/YPxXPs7ftuGUY3nSKKDRR9Cr4pxgAfDHf7W6S8TvZK9NoQC9Q8RTKnX24d
	 BXm52RMJda70a6/HvlJESTlc3wk7IZ0ZoSoz+1bbeuQvKvhtaSjIFle/waY3dXsMkXwORBu1HE03po
	 FcsavrZG0bsu/BmBFl24u45AjTZciGs09PeZ9JGGTYz89hx9mdR9XT11RRdX/DUvAKYWFv3q+pUB6O
	 XWodg9+WyA4cqAweqIp7ve8MvnaloVA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796470986; x=1797075786;
	d=sudmix.de; s=ed1;
	h=content-transfer-encoding:content-type:in-reply-to:from:references:cc:to:
	 subject:mime-version:date:message-id:from;
	bh=18HTqtYLNTWeZjV1qRXOPqd8GyhG1RdDePN71JSDdy8=;
	b=37DATN5fEA3w0WoO08b+OpNbfRZW8xnn275lXXc/8nYr6Yq++4asBwBOzm/Bi0P31A5VWaAK6lW4v
	 p6QBYzaDg==
X-HalOne-ID: 08cb66a7-f0a1-11f1-9410-2383db88516b
Received: from [192.168.0.225] (unknown [94.31.108.188])
	by mailrelay1.pub.mailoutpod2-cph3.one.com (Halon) with ESMTPSA
	id 08cb66a7-f0a1-11f1-9410-2383db88516b;
	Sat, 05 Dec 2026 11:43:06 +0000 (UTC)
Message-ID: <c6120042-0982-4a19-a90b-6459e3ae4ad9@sudmix.de>
Date: Sat, 5 Dec 2026 12:43:07 +0100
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
Subject: Re: [PATCH] drm/nouveau/gsp: skip address-only I2C starts with MOT on
 GSP-RM
To: Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Dave Airlie <airlied@redhat.com>, Ben Skeggs <bskeggs@nvidia.com>
Cc: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261021-nouveau-edid-segment-v1-1-101dd5aa3ecd@sudmix.de>
Content-Language: en-US
From: Joe Finzel <joe@sudmix.de>
In-Reply-To: <20261021-nouveau-edid-segment-v1-1-101dd5aa3ecd@sudmix.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi,

gentle ping on this one. It still applies to drm-misc-next and mainline,
and it has been running on my machine (RTX 3070 Ti, Dell AW2723DF) for
the past month without problems. Happy to change or test anything if
needed.

thanks,
Joe
