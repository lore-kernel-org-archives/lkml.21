Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797885222;
	b=cKUGrAQpi1JCCmmzCeseznphjUP5d7hLEx5RKGy5+BwlVCwfot0PgHG8tLUkbzZoJNO2
	 CyoR1VQr63U1S9LXTmwJsZXzb9SzMb4MxXXm0GM7z99bo44f3vxvBKGhX1Uutb+yldp8j
	 3ehDWQhQPFyzoIcVAKEwZijKVwxcWsvdlHFB5nR1uP667qpiTTlgBy32qqBLelMiy1f17
	 CElS7/0gwJv0u7vxyT5stRjb7tr/WQpYV/5cuDNmYC6YSCPLFQP/xtot9uzX8+GrrIcQc
	 fxw+8Xw7hZF5rC2pD4BaUdJtTcnaKr14p7Zym+kryD7+YUj8bgpWzdKI6MFCxubZTpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797885222;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=o/6tPA9pdxGdW5QQe8INliOG1hmkm//wLG2u8Us4Ufw=;
	b=xLMGkBUSYxG+wsEPbTZNIJWW2dTkxNF3slvaXZXz4udkG8wQIkwBUjeWjnWSOT1T9Nyg
	 fOf8BMShGrjGZo5T6xeUd/FuneQgU8wVyWY84/EGLozT9KZ0Vbl+1ZYLMYnT8q8Pgs/35
	 aw79KqtUv6zM+h2WKyjUScbO4IO7OyjNySFCT3dISkevDfBQAwvAeFc8EEMbVcsClJ5Nd
	 nn4mxyUrxFZ1zFI5ka7du3Kj31DYClGrAuJlXwF5upIVLyU92ahuPix10owYma4zXUH9h
	 2XG3pSb77dx6JyKE+STJvIc4jIzQupJ+EeT1Kl/bpw1GO+ZrwXX66qW+zUCOFYr82OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C5lYddrU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D94A606A33A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 20:33:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C5lYddrU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 164DF1F000DB;
	Mon, 21 Dec 2026 20:33:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797885222;
	bh=o/6tPA9pdxGdW5QQe8INliOG1hmkm//wLG2u8Us4Ufw=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=C5lYddrUVPGuSPaALHDgf668NKCmqAUAG7CV5CWd582dexuptc7KF7D2mgfyYx3G4
	 or7P2eunh3fnmONxfca9ooYcq5irn8a2Do1hBfISGPBeMHadJ2Ai/eek2yLdNWEFhM
	 0fmw+fPcGHoZe1sMnYJYc1IT9Js43ekrgJrsm0+AU+hdbKGZR+C2A4J5kiH7PX15Q3
	 susu+CP5dNFi1Dpv1jhXnU2te4IirWJWDl16V/NDKFaEVQx0vW2kOTc9JNnFzJP5BR
	 BCHeuSu4QcLAGHMqRBiZYvbhuGzuYrRb/OUV1N77gmu0vybZnWvAivvqmUve4tzGZA
	 nwcaoAZUooEPQ==
Date: Mon, 21 Dec 2026 10:33:41 -1000
Message-ID: <c1395845d0e7dbed828791e4a7d885de@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: mahuixin <enjoyyourlife615@gmail.com>
Cc: Lai Jiangshan <jiangshanlai@gmail.com>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] tools/workqueue: read per-pwq statistics in bulk in wq_monitor.py
In-Reply-To: <20261220034241.38272-1-enjoyyourlife615@gmail.com>
References: <20261220034241.38272-1-enjoyyourlife615@gmail.com>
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
Content-Transfer-Encoding: 7bit

Applied to wq/for-7.6.

Thanks.

--
tejun
