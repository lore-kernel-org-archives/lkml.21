Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.226.149.38
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796315720;
	b=ncImRHrdEEkQkj834N9PjwhZF3sXH9WaUAqsyqSHTq9DoFVpFD50cWBb0wjIOihecJVe
	 oYSWTJ1jWeSPt2i4Pwauu5/8BK3I45+I414pPxA8bVuq3WD7yQIPvnnAKd64noJZjVfSX
	 U33QwYldKyzMIBbVx56DJv8Dgq67WwbcHbVeX95+/ApMuHm02QBWW6V8sa+Ilv/9FTgAv
	 jMid3qDoHGli8GSGDzlkolSD3wpJSY6iyng1Hi6jNP+e2h1MxWt/cgyLGI65qIHLB0uD9
	 JMYr2ldX2JcbBa1Qa2ssWZW9DD9fgWQ9cvGnYm2eUyZuFfYaRhZt43kiszWoT3vlQ/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796315720;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Q4mrsQbkAh3pNXoyzv0Mo87KmIhevKoQYt4lbwzJTL4=;
	b=EzYUVXOoAdH9N0PlQdjfEQ9TPSTZKWGSCGtFfEES2RnfXV/vqzpePjnF+y6P9FtEHToC
	 r8it6YPD/Jnyp/H1q7C3TuhnA0BPpotjMXTIGFNQpTxoNFRB0WHl8/1+WpxrbIa4dxKRV
	 7s2pm0Dx8/rDa+ozFyC42PzhuAy48ws2LHoqSQpXscBa7JOu+f8LW0eXRQPYRbf0qoqSh
	 eaXnEiQbEYRkBiWZh3PFuTtezE1bpAjVyj/TIGJ3MwcTlG4tHmXz0ibhDDDg0+eCkCwRs
	 QKYazs88hb5aJUEY0iAaMDUls9miuHMY/MC7FrSAXpWkSvPDSiQGPi8+GFUnBrtRtWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rbox.co;
	spf=pass smtp.mailfrom=rbox.co;
	dkim=pass header.d=rbox.co header.i=@rbox.co header.a=rsa-sha256 header.s=selector1 header.b=FX4apOo1;
	arc=none smtp.remote-ip=185.226.149.38
Received: from mailtransmit05.runbox.com (mailtransmit05.runbox.com [185.226.149.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2779606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 16:35:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2779606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rbox.co
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rbox.co
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rbox.co header.i=@rbox.co header.a=rsa-sha256 header.s=selector1 header.b=FX4apOo1
Received: from mailtransmit02.runbox ([10.9.9.162] helo=aibo.runbox.com)
	by mailtransmit05.runbox.com with esmtps  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
	(Exim 4.93)
	(envelope-from <mhal@rbox.co>)
	id 1xZ9m3-0018Mp-Ub; Thu, 03 Dec 2026 17:35:11 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rbox.co;
	s=selector1; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:References:
	Cc:To:From:Subject:MIME-Version:Date:Message-ID;
	bh=Q4mrsQbkAh3pNXoyzv0Mo87KmIhevKoQYt4lbwzJTL4=; b=FX4apOo1duIbWeXtuUTtOaWANI
	9jhCHL1GVQP6SQUCYPX7E6TLGl5C7cW4kl68iCia//htfTx+tJs1FyA0IWHqLBuKDNEuF+rmu5eBR
	wOEiHxZ5kvOIymfq4g5TG1rrxQetT90a42+uwu/NxYec14HCon88ckEWP/Br00NPE9pVePRmD82CA
	NpkBa2O4yR//W9e2LFqv5jXgKFm/kOGxQ4/d08ZOLdX555RUaPO9RX0NeJ9PIBeza3yY/wIuCY5/s
	3MDF2XLnvxeE+f67BZshU5J2iMj4wHVkgKf2ky1ZCWjXwaiBCQBGUHz99x19zD2AKKUCajiVcv0xP
	GZTazLyA==;
Received: from [10.9.9.73] (helo=submission02.runbox)
	by mailtransmit02.runbox with esmtp (Exim 4.86_2)
	(envelope-from <mhal@rbox.co>)
	id 1xZ9ls-00023k-QW; Thu, 03 Dec 2026 17:35:00 +0100
Received: by submission02.runbox with esmtpsa  [Authenticated ID (604044)]  (TLS1.2:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.95)
	id 1xZ9lg-000rQi-W8;
	Thu, 03 Dec 2026 17:34:49 +0100
Message-ID: <01aa6029-f304-48c7-b4d0-03a33a1e8ea7@rbox.co>
Date: Thu, 3 Dec 2026 17:34:47 +0100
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
Subject: Re: [PATCH net-next v7 1/7] vsock: constify the transport in
 vsock_for_each_connected_socket()
From: Michal Luczaj <mhal@rbox.co>
To: Bobby Eshleman <bobbyeshleman@meta.com>,
 Stefano Garzarella <sgarzare@redhat.com>,
 "David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Stefan Hajnoczi <stefanha@redhat.com>, "Michael S. Tsirkin"
 <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>,
 Xuan Zhuo <xuanzhuo@linux.alibaba.com>, =?UTF-8?Q?Eugenio_P=C3=A9rez?=
 <eperezma@redhat.com>, Shuah Khan <shuah@kernel.org>,
 Randy Dunlap <rdunlap@infradead.org>, Donald Hunter
 <donald.hunter@gmail.com>, Eric Dumazet <edumazet@kernel.org>,
 George Zhang <georgezhang@vmware.com>, Andy King <acking@vmware.com>,
 Dmitry Torokhov <dtor@vmware.com>
Cc: virtualization@lists.linux.dev, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
 kvm@vger.kernel.org, linux-kselftest@vger.kernel.org, sargun@sargun.me,
 jlinbox@meta.com, Bobby Eshleman <bobbyeshleman@gmail.com>
References: <20261117-vsock-guest-ns-v7-0-7e522ea9dd9b@meta.com>
 <20261117-vsock-guest-ns-v7-1-7e522ea9dd9b@meta.com>
 <333652a2-6b2f-40a9-ac2c-660d57c63c31@rbox.co>
Content-Language: pl-PL, en-GB
In-Reply-To: <333652a2-6b2f-40a9-ac2c-660d57c63c31@rbox.co>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/30/26 18:14, Michal Luczaj wrote:
> ...
> I'm happy to post a patch, just making sure I haven't missed some good
> reason why not to.
Here it is. Stamped "RFC" so it won't clash with your in-flight series:
https://lore.kernel.org/netdev/20261203-vsock-constify-transports-v1-0-ed0c08ca9e0c@rbox.co/

