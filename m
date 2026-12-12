Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.119
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797116152;
	b=FkKYlmOfeZQR2h4jpZdWBz6/euIySqTPweEkGwRPTzYkJvXqNVt61Sxixhm6F9DhU7Ln
	 I0SBFb2CQauczCqo23QpRbDX9shwR/3/sbctz5pLV0eeyUSHvbgHg34P9fKW/+KhnBm2Z
	 Q/mQyrcpdXVl8hoiA1Loswux9ke+XhDn5QP2T8zTnqDUSAt9R0tZt6Cs+aDvkvajRLOsw
	 VmS2AeP++063ggVr/82+j1jqIyL9ncy9SdlZBkYqtWj3WyTkJpiJ+hGXzkMyVtVS8Bz9d
	 OtnknqV0YhdHUW/JElDRN84cKuAuGnrAEUdBEkoHbJhtkuvTnrW0yYPXSN5TO08QR5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797116152;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=n79Fg9BAD2PHu0Zt8w3AJl+Sq9ePP+3JUWNArId4jFo=;
	b=c/F9sHrlDSSouGi26DzEMf5bGrbcn+S2tWX3NIXzLgGLfWVj0UNynXUMhfWSaN36WdD8
	 GnyEdmYi2W49o3QRttqNpA99eMbfV4AtdfVNZEMhDy4BRndUbmDsURPNEo9MFTWbNmFRt
	 bbUz9rxlTMCqdJP2bqEY6Kku81cWc4B13j9NajNpVLQ/0Yln8tW8hKBNSb0ndpQc8ieEo
	 +o8JaQI02GZfmXgM0z/MA6YSaaiNNWnDv9ALDO223L0f7J5DBkRz5LSeWRNkUtFkwcBAP
	 UQbYvWdZfAzC+TmH0MwX0fZ4a6JbCTH99FJ1gwMKqc1b3niF16uPGmRM07PsR+l2DeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=GZnl0vXs;
	arc=none smtp.remote-ip=79.135.106.119
Received: from mail-106119.protonmail.ch (mail-106119.protonmail.ch [79.135.106.119])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0C6E606A335
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 22:55:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0C6E606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=GZnl0vXs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797116148; x=1797375348;
	bh=n79Fg9BAD2PHu0Zt8w3AJl+Sq9ePP+3JUWNArId4jFo=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=GZnl0vXsYSqIPJhk/RR/jG3iT2AiJVfIbO0tFj9fXVGXMLW2/1UpwSX8tQOP9LV27
	 BhJifHPdLMVvFr50cpIk2rfEX2rEc8X04Q7wScmL+1FBCwbHX5QjVJUMUICKX0iRBT
	 sPX9V0+LILFjd9KvjHMd4TPPD1G+1TK1f+4pgFwlYFmK/tVfUPToIpPS4Gft6NlW1I
	 ryQfR1cBe2eOIza6hSc4KG+SluKAyvdQoZzWuI/ro52luGsf3I7VpsfDHYJKdwcARe
	 T1BGx7iYNFg93l2Tg5LmxlOyxOF8vpKM3FLrlNoem9NLEoRaZSiwBo7YIkq/wuPaSS
	 tnuuUxtNeWrGg==
Date: Sat, 12 Dec 2026 22:55:42 +0000
To: Hidayath Khan <hidayath@linux.ibm.com>
From: Bryam Vargas <hexlabsecurity@proton.me>
Cc: Paolo Abeni <pabeni@redhat.com>, "David S . Miller" <davem@davemloft.net>, Willem de Bruijn <willemb@google.com>, Alexandra Winter <wintera@linux.ibm.com>, Jakub Kicinski <kuba@kernel.org>, Eric Dumazet <edumazet@kernel.org>, netdev@vger.kernel.org, linux-kernel@vger.kernel.org, Nagamani PV <nagamani@linux.ibm.com>, linux-s390@vger.kernel.org, Simon Horman <horms@kernel.org>, Thorsten Winkler <twinkler@linux.ibm.com>
Subject: Re: [PATCH RFC net v5 00/10] net/iucv: serialize the HiperSockets receive path with the socket lock
Message-ID: <20261212225537.1457731-1-hexlabsecurity@proton.me>
In-Reply-To: <859f6817-c7a5-414c-a394-62829c6666bc@linux.ibm.com>
References: <20261203-b4-disp-8029c32d-v5-0-0bce531e20d0@proton.me> <859f6817-c7a5-414c-a394-62829c6666bc@linux.ibm.com>
Feedback-ID: 199661219:user:proton
X-Pm-Message-ID: 3acc68660702bbd83a6dd0c527b982e356fb2793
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

On Wed, 9 Dec 2026 19:43:34 +0530, Hidayath Khan wrote:
> So 10/10 does fire on
> real hardware, and the retry it gives back works.

That was the part I couldn't get from an emulated adapter, so 10/10
stays. Thanks for the full pass on both setups.

Bryam

