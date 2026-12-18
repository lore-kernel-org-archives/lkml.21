Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582971;
	b=mpiusPCmwrz2WDXi8ifFi0v+Jhm22/g/1sLAXJ15/ZoeUE9/k/Si9W5sv4gdGD7wqhZq
	 gw7ChoSNEk0I6hZRQjmkvTuZNta2/G2wEo/vJYbIsuUR9KBNI/jiulS0QO+nsC5IySBT9
	 zCWuSWl1wYdqIoUY4fOf0LuF1n6A+WLlPtGyhkMlvaniHESuU52aNv2f4ctOhSD+BemJV
	 BC6nO4idvuYI56o0WZcwGyxgZMEJedh5W7iCVwwc45MwqD1z5WI9uizMAuc0VIY9ak2nO
	 hEAbkJ0Gl0gtzWwJGQPS5DSJoen4b5HvktJtAXNgCRH4ObC+CKugYw8fK17OqUU0tjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582971;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=2G+syLnUdnhhKrzH4xynJEIk2uklShJYvgCKEtWOeGQ=;
	b=bNDCLebAmCw6ghstottA6ax6H/iBzUkskyfOqCe7PsHvPeJWlNj7AHTNyZqaOVe3w+ZM
	 2ysiyVNV9UHxYVy8qKGRe+7qgZxxwB+sDn3rSyomZS4ooOys1bDCN4rYBWVCUk+ENmbTt
	 ccp8k3oHVJBBbSQNxoSKT3U6R3Q3EAsg/7+IIdBI8teUJj/MQloBJbhBWIq4klJjPqC/A
	 p+f/u175OeecVNQEvJ/kJlBaf2F/4j+QO6Mv2wDat3ZRgaPDkalk7Z8j+5PKOI0hwrZTb
	 XHNXC90xiSAb58srh6hsnZOTjJtclGkKCYdWJzvV3XcWY1/rzwL+mx754IY5esGLTDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=T4xBf17j;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4C4A606A32F
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:36:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4C4A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=T4xBf17j
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=2G+s
	yLnUdnhhKrzH4xynJEIk2uklShJYvgCKEtWOeGQ=; b=T4xBf17jp6bfn9x6kqKo
	JELfveTu89x2tr1jNztKFQviUkkyAt2EQwDk1W0tVux7BkoOMOE4tYeix9JjDQYL
	Kr9nFSc52o755jOdNqaUV0apFGewVIjNpLASy/7AGuqeS/E4O3cwCJtHkk5eCpi1
	08tUEEXf0GGOgmJ2b57hFA4vXWaXEdtxL4fh8DUaD3J5Nn7Zm35I5hvpBx0zDEf0
	yzGkJcFIiebfvBPWmMX3urBKNvSxiuVRwxSKvK5HQxBVFIpF56fyp9zOWvwScjaE
	tgRTQp0fLp6O9gIgefPk8/Q8TXYfY2FeRJtLNGMCYYl9zd2bbhCDEFxDMQultHKM
	nA==
Received: (qmail 218466 invoked from network); 18 Dec 2026 09:36:05 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 18 Dec 2026 09:36:05 +0100
X-UD-Smtp-Session: l3s3148p1@1GQcZuRiqrwujnuQ
Date: Fri, 18 Dec 2026 09:36:05 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Marcus Folkesson <marcus.folkesson@gmail.com>
Cc: Michael Hennerich <michael.hennerich@analog.com>,
	Bartosz Golaszewski <brgl@bgdev.pl>,
	Andi Shyti <andi.shyti@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Peter Rosin <peda@lysator.liu.se>, linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v13 0/8] I2C Mux per channel bus speed
Message-ID: <ayTwdT_tktKzde8a@shikoro>
References: <20261015-i2c-mux-v13-0-778a12cfe93b@gmail.com>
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
In-Reply-To: <20261015-i2c-mux-v13-0-778a12cfe93b@gmail.com>


> This patchset has been used and tested heavily the last months
> on a custom board based on a da850 (DaVinci) platform.

I assume the drivers you changes (ltc and pca) have also been used in
this setup?

