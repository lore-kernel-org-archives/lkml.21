Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.119
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797483914;
	b=vlymJ/8wiNN1rfgHRmBdKQRJAkoxpnrrdvxwKfHkStfU/2114KpesKkne9cBVIXZ6Zkc
	 LKRV9T5F70ccjS7iGvtoQmnfNmn7LKktGt70cM0jA22wThrfdDyNfthccsc3VYQ35Mf3g
	 LIm5F4nU+8aHc+PZmJv00T16+3/pnsxBikjLNJAb9M2jhWA6SGk0aC2++r4ws4Snfo3Wd
	 J7sm59trKDtfjayUmCwq+Mo4OBLSKEF8SodHLLR5lHn2N4wquShu59YjiASev2syU0xrE
	 eYJN9SSL06Ai4KDY4ZJOwSNIMx9RqMdajv29Unt2LjwutqcJYImKbeCdzwaHySGMpXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797483914;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=wcEyu4fLktkW7WsWcLfBR1WW0FEGcZ5+HDd0WqorD3M=;
	b=vVVLXG5T1q3u5bu0PFizr0eZrEVFQ2ACi+4xSQyiFXhkyu2QoS1hCUxPmq82GpjGpchd
	 fGPLd1PBGDv8+daC6w3HA9BEoI0hivDIyhEHXA82Gu4hg8cGCUWt1ejb3eLK4mtHlgQ0q
	 NFVhHdrglQng09oD61n6S7OS7CAFdrSnVpgDcZEW6sZm2dpDwDjLqX+xyDEIsZ3usksRx
	 BTIOU/sHzAlQhDO0MjthuYxGzTh8WKcpqN0R2/DaUD0hA0HXktMKPOTZxloRo6ekKhTtx
	 n9RUP5Agz5m1FKmrfrZRUmVbdrCEkvqpmUB7bX/UbzRAstLH/XlC9XTIpIqke3EPl2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=bfJoLwrl;
	arc=none smtp.remote-ip=79.135.106.119
Received: from mail-106119.protonmail.ch (mail-106119.protonmail.ch [79.135.106.119])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70B30606A320
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 05:05:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70B30606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=bfJoLwrl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797483908; x=1797743108;
	bh=wcEyu4fLktkW7WsWcLfBR1WW0FEGcZ5+HDd0WqorD3M=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=bfJoLwrl79wwe+/l5SD5mQk8wPuFBQMNnsenSt8svyNgaadA3elz7rRe1KhxNi0kL
	 lJ6iz0pb4nVPGFQ5dGubAiIJAkxs5cpZ8NvsK3wvhzK+wsvqKxLzv3meyP3kFgZ8FC
	 +E9dAlp5zBvawr0qeePPpRKZ30nMeaLTbD02kYfFfHIrYU9j3azECSek6LN+0XHOG+
	 ra8P7dbJ0EKEswSTluhBUDEpehXHqgAfssVtxaJBtMiNC5gl3tq6UT+tKmzqf5Z/UW
	 2FNHl1S6zDtAAyo5fFlweRkp4pb+NdIko6vPFGn6zf5bxkewIW/PbbUADWlzsYHybO
	 KWf+RTAU9O1QA==
Date: Thu, 17 Dec 2026 05:05:03 +0000
To: erenozen@protonmail.com
From: =?utf-8?Q?Eren_=C3=96zen?= <erenozen@protonmail.com>
Cc: Alex Deucher <alexander.deucher@amd.com>, =?utf-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Nirmoy Das <nirmoyd@nvidia.com>, amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 0/2] drm/amdgpu: count both wave limit writes in gfx8/gfx9 compute frames
Message-ID: <SeEyHbrY-au9fKktK-R-N-OVEwCNGwk0t8aMaQ06MobRSAl-D0Fb7tN7s8xLHKfgtB-5DpplqVU0f11szvH0IbUe09-jMQWd9CkS1_xA2dM=@protonmail.com>
In-Reply-To: <20261203-gfx9-wave-limit-v1-0-8575fdbae19b@protonmail.com>
References: <20261203-gfx9-wave-limit-v1-0-8575fdbae19b@protonmail.com>
Feedback-ID: 19860221:user:proton
X-Pm-Message-ID: 8cd3c72aa16c2ba1a6d051994656704ecc5c1499
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi Alex, Christian,

Gentle ping on this series. Both patches still apply cleanly to
amd-staging-drm-next (e7b61e848adb).

Thanks,
Eren

