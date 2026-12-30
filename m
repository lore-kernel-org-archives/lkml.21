Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798598196;
	b=TNCW8xlIYVOVTimOFjEjIJ51F0/vmd2LulxbDX+tFmlcNitpo5MxvUg90GOR/dufAD/6
	 4WQWtUNOfywQsjqiLwC5p4Zhg8ijyWzvt2FiN0OOY2Ad4VQ2Zmoada5qUkoYOQoI/xGu6
	 XeiE3SE8GCcLpIv7Bdc1WX5rNxPrbXzJIG6rNm8pkMV7cO3P0YwvSrpJ5TJ4UVO03HOx3
	 dXzyUkeGWEXk9lvlOv3jxdmLZuPrK20qyGellsDu9kTFjGxOXScEs0nODV2age9odwO0h
	 4eYf7aj554qaDw89BThA+nbY8BTeqj2HLtlO+8EEh1TK9/zejIrgoSB/XDS35joXUrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798598196;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=PA5mjqQqfUaUFMPi78NVbuaRlI/RMEwnhLPUGOH8xWo=;
	b=YFFRXz9j4rIKfxiPK/sjmpf9glX6+qXzftfaKPfgy38MvL5m1MuA/1QCWyySycswXh3D
	 hFsCJ47yYcy/UUEtggJqJEWmq7TCt/huiCzN5EuphllgNVEbQw46a0Qthu0FV/XllDq6B
	 WsCvjXvJatirUcFTMvfbbv2MFAU7jmqh7pMGo/pGTTtgvycx8+Xo6u7inD8k+M0gZI5IU
	 wIp2nco+s4a1EpWUPMi+selYja4RVD5JsIzH+M2giMxVHH+gzaVVuHWXrFGZYQFe4J9Yp
	 rRfCHOlz9vYYoT3GxEQf6Aw5J2ShP7w1zxI5L0oNscDDdP8VbsDnCS42SMl/6dATxaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nnWaRSVF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 402E5606A31F;
	Wed, 30 Dec 2026 02:36:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nnWaRSVF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D5D81F000DE;
	Wed, 30 Dec 2026 02:36:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798598195;
	bh=PA5mjqQqfUaUFMPi78NVbuaRlI/RMEwnhLPUGOH8xWo=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=nnWaRSVFIljPyK/kRQgXAo2eo1xbmedydAohTgb9zpUp8wFVNwS3Nn3yLSE/dzuR5
	 /hrQPF0Cdgw4nX64guwlqz053BkSj0CFE+DEMv/ih3WeZ59Pq+FsuTHPTg5Wb7/b9p
	 8jfmahr4NwMBVNW8KK/qrruyoo6c6hjqbufJx7sR3fkEdQyjvx6oyGEPXR5LMEbc+p
	 FLspAAs1/qUIp9ObG6q133V8ZorJkDo+tkEMAL86ffd0SY4QK90U11GR10AQkYu5Uj
	 IXx67k3B7TqvGPFe18eJplGD8/40elUudPNe+XjZCPT/CJb5iyNl7nRNJ3wa7f7V45
	 KH7tjye/EMYJg==
Date: Tue, 29 Dec 2026 18:36:34 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Alex Guo <alexguo1023@gmail.com>
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>, Przemek Kitszel
 <przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David
 S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Paolo
 Abeni <pabeni@redhat.com>, Aleksandr Loktionov
 <aleksandr.loktionov@intel.com>, intel-wired-lan@lists.osuosl.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v3] ice: handle 200G PHY types in media type and PHY
 type dump
Message-ID: <20261229183634.3b7fb636@kernel.org>
In-Reply-To: <20261229183401.4c7ef7c0@kernel.org>
References: <179800897210.3075337.13439309658448023989@gmail.com>
	<20261229183401.4c7ef7c0@kernel.org>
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

On Tue, 29 Dec 2026 18:34:01 -0800 Jakub Kicinski wrote:
> On Wed, 23 Dec 2026 06:56:12 +0000 Alex Guo wrote:
> >     It has not been reproduced at runtime. Compile-tested only (x86_64
> >     allmodconfig); not tested on E830 hardware.  
> 
> Someone that does have this device should probably properly test 200G
> support and address all the bugs at once, not this piecemeal LLM stuff.

I see the other patch now. Ugh. Once again, please try not to submit one
patch series to linux networking at a time (or preferably find another
subsystem to experiment with you LLM on).
