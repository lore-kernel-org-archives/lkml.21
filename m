Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.251.229.89
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798751268;
	b=SnhY4Eaz0B6ngqxFFufAbjelRPnva5JwVya4UM0lQsw7UqZYoMz4Qzhsk7Gfiz237iI0
	 jBEilElZGTNNQQrSm9RDmGV2wgrvYTUKTEplXdyHsgS6UvHZP/nGZvdXfySmrLjwSlYbs
	 ke9pjIBYxbNmlPwSD4Lej+fvb/z3Ti67jcFddv7Wj6Sapxc85F+6TcLbXIvbzzfhd7JE2
	 t+hPbhCG0nxq0Hsb+cn0OdkzbTLwgj7Sii/smCFDzMniAQKMmzkEWoGUO3YzfKXgwcpUU
	 r9tqXpyQf74hhnMzz0olSDw3WuYf0C3HMQWjo4lisJviveW/kUkTTIxSOWHN2Nb+oTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798751268;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=Asq2dnjhNqx+D9kxbOtAPH6S9UOaiYzBsDRvVTn6GVM=;
	b=n4mbuHoapn57i9e8h+zqw7D1GZw2AKRMXUw7V1Bz6RG1fFJ2a2Mngjc6NbpI5WnKviR+
	 Ysow5tH7RdW2H3LNkxsuWUWZnLGVXWdbZ8IhHgJwkeiaKgRloMZjNgZGDcMSbnRNUM6py
	 WlZszFzvAPyUICAY3npVafLa3+MiQiH6ATjvq9H9h+R5n9TWTfaGJ7z6X5BNJBIPjNS8l
	 RHjEq71ZAAEtoiKmLhCo/rdVeYHaO+0+hvNxI0g964n8TxOkE/EP90kLTeFSZDIKps1/2
	 L0Z2IhwI+peTDtCBLvnI7GO1YCe9Z0de147qtTeYXrWOh3f8B3x+lRhd0t9Ysz2XJmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nabladev.com;
	spf=pass smtp.mailfrom=nabladev.com;
	dkim=pass header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=RXTPxAJS;
	arc=none smtp.remote-ip=178.251.229.89
Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E982D606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 21:07:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E982D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nabladev.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nabladev.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=RXTPxAJS
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 03A0710F02F;
	Thu, 31 Dec 2026 22:07:31 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1798751255;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=Asq2dnjhNqx+D9kxbOtAPH6S9UOaiYzBsDRvVTn6GVM=;
	b=RXTPxAJSChhYw/asdDFMsiuHp1p2YD1ty/Cpw8/J9TMpN11ZqhYuWJpVXqCKaffHVR6bKY
	hf5hxrK4gZoDYuFAL/KsuHg+Omfg+tNBLthdpbW6SpE3UlFK9BkwpY1zv5+Aq7QyNsToEA
	ZKuapCUdh6+XMZ98ycFw9Tsxng6cTWusIvSjU8mwaZGtrQJytjWqD8DbcyrGpFOSXG6Okx
	Fs7s/VK0CRjzeCKKkgSBXBVBle+qP0xdjT9O7g8FAM49UyBwrM5Yi/o5leIYVJ9+EJxUGc
	ZCKczXQHRNgnTviIyCNS7AIVrdlDV+QUsAupS0AxLn3GDifKyTUtkuQ/GJjKwg==
Message-ID: <37aa910c-ca96-4a5e-bced-7c567562ab84@nabladev.com>
Date: Thu, 31 Dec 2026 22:07:31 +0100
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
Subject: Re: [PATCH] Revert "nouveau: pci: quiesce GPU on shutdown"
To: Danilo Krummrich <dakr@kernel.org>
Cc: dri-devel@lists.freedesktop.org, David Airlie <airlied@gmail.com>,
 Li Chen <me@linux.beauty>, Lyude Paul <lyude@redhat.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Ole Carlsen <ole.carlsen@tutamail.com>,
 Simona Vetter <simona@ffwll.ch>, Thomas Zimmermann <tzimmermann@suse.de>,
 =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@debian.org>,
 linux-kernel@vger.kernel.org, nouveau@lists.freedesktop.org
References: <20261025213027.842978-1-marex@nabladev.com>
 <20261231204828.2678085-1-dakr@kernel.org>
Content-Language: en-US
From: Marek Vasut <marex@nabladev.com>
In-Reply-To: <20261231204828.2678085-1-dakr@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

On 12/31/26 9:48 PM, Danilo Krummrich wrote:
> On Sun, 25 Oct 2026 22:30:06 +0100, Marek Vasut wrote:
>> [PATCH] Revert "nouveau: pci: quiesce GPU on shutdown"
> 
> Applied, thanks!
> 
>    Branch: drm-misc-fixes
>    Tree:   https://gitlab.freedesktop.org/drm/misc/kernel.git
> 
> [1/1] Revert "nouveau: pci: quiesce GPU on shutdown"
>        commit: 4d4037e1b5ea
> 
> The patch will appear in the next linux-next integration (typically within 24
> hours on weekdays).
> 
> The patch is queued up for Linus's tree and should land in the next -rc release.

Thank you very much !
