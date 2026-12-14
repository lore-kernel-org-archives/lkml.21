Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.79.88.28
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797263737;
	b=KzeimPqCqS7K3idzLJuNb8X6WhKkg1RZkoR6zfCQv1X/yFFP6UrgBrNsb1wVIS4Lslks
	 dxZdVVLOpTp3NWHP9EopzVrVjryJMCjUhXYUwRcYls3NbRgg0MlQAPq78H96uXa1RAAdB
	 gWvgzv6JT06xVReK1PLsg13JR1WNQyrgh0/3k0O5Dvr0lLNNBk+9ME9cmvFNfFbVm83jp
	 blAHDVq3Ncg2Oyn5vAbJxTsjVv79dDwNNWLGGNM+X8DzUn7arnuPIKB55gqxoVc5MAYnJ
	 FGjODeHS+CLZGQzJEDaqaLGSDJvvfIiPs0M+zHQX0krEZZbtHPoumUp4mrnl8/KEY1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797263737;
	h=DMARC-Filter:DKIM-Filter:DKIM-Signature:Received:From:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:MIME-Version:Content-Type;
	bh=nCuWeO58GkWwRJIDtiCz61AvYM7xbD7//AnPA2vvxV4=;
	b=3ZE93xQUbFmu7ghr45E9OlMHp1nhoYY/zPiAM6yTfTrQ/kUqL/nBXYG+4RrGmUnpX9Mc
	 hUCtapjtCv4pN+PzyFad7Ck3/dckTHmYCs55eCyEbD1hcR6+ts/hZ/fNcFDs+5hBHHa2L
	 /vcs5cp6RyxT7kW00RSxjjl+5WbDYE02iRiD/NYVdOqibzXC0g07twz23JPNUozIrWQEa
	 teJdnj82kKqBeGAjcfhekFI3dwiKJxshLOLKJfxySs80iOfOmDIeb984xFJh29F8e/H56
	 4oB+Ke6uyR3e4tUj35Nl2mAP+YcfiifgtT/rgJBPBCSnaVmb60ZnjSedPdmhpD9gjMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lwn.net;
	spf=pass smtp.mailfrom=lwn.net;
	dkim=pass header.d=lwn.net header.i=@lwn.net header.a=rsa-sha256 header.s=20201203 header.b=Sh1d7T4W;
	arc=none smtp.remote-ip=45.79.88.28
Received: from ms.lwn.net (ms.lwn.net [45.79.88.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A12A606A31D;
	Mon, 14 Dec 2026 15:55:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A12A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lwn.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lwn.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lwn.net header.i=@lwn.net header.a=rsa-sha256 header.s=20201203 header.b=Sh1d7T4W
DKIM-Filter: OpenDKIM Filter v2.11.0 ms.lwn.net 4A3D7410D8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lwn.net; s=20201203;
	t=1797263736; bh=nCuWeO58GkWwRJIDtiCz61AvYM7xbD7//AnPA2vvxV4=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
	b=Sh1d7T4WQYOyoYwEgqO9aAz/Q0lE3aLuTDDtH/bEt5PLXiEIvH4VTLTFHbcj+4Bvb
	 y4IBpcOvoT73ItQ4Y3uhPa4rdgyCI5VDrwb/2JCtdQRahkHztd13RzvhVV6DjLteUY
	 ysRyXx0SfYasILkXnkDCcmm/9A0riso07EI6x8hpmuWj1DbGOr31Q6fH8szyE/WYiq
	 LaE87wdE1kWrsX4tGg1tRjCLrwk7MaSA23X+b2sWiRTrCMxo53A6gwwS/fyChtjHIv
	 XGdVQoOsaZTFDyAYhxjwG+zsNgrLqKGleV8jZgiaeI4mgOTQnP7R4uHNjtlf7EUyJ7
	 AQ1zFU+VJJVVQ==
Received: from localhost (unknown [IPv6:2601:280:4600:9f::1fe])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by ms.lwn.net (Postfix) with ESMTPSA id 4A3D7410D8;
	Mon, 14 Dec 2026 15:55:36 +0000 (UTC)
From: Jonathan Corbet <corbet@lwn.net>
To: Weijie Yuan <wy@wyuan.org>, Chen-Yu Yeh <chenyou910331@gmail.com>
Cc: alexs@kernel.org, dzm91@hust.edu.cn, si.yanteng@linux.dev,
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 00/13] docs/zh_TW: process: add translations of 13
 documents
In-Reply-To: <ax93PbuIcWfS9Y0C@wyuan.org>
References: <20261123110637.172045-1-chenyou910331@gmail.com>
 <axFX9FWlnpyuoXUd@wyuan.org> <ax93PbuIcWfS9Y0C@wyuan.org>
Date: Mon, 14 Dec 2026 08:55:35 -0700
Message-ID: <87pkv3x3ew.fsf@trenco.lwn.net>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Weijie Yuan <wy@wyuan.org> writes:

> If nothing else happens, I will send the merged version of these two
> series to Jon by Wednesday at the latest, to avoid getting too close to
> the merge window.

It's already too close to the merge window, really; I've already settled
docs-next for this cycle.  I really prefer to see larger changes before
-rc6, and try to stop the flow entirely after -rc7.

If you get me something quickly I'll consider it, but please do not
delay.

Also, FWIW, I had somehow been expecting this work to come via Alex's
tree.  It doesn't *have* to be that way, certainly, but it's good to
know what the actual organization is.

Thanks,

jon
