Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874295;
	b=e1qnDLcaRqhiuaBYR3T/VKSW1THork1FnSzHKQu5nBGq0+M4M1Fror0RTZJMLuJmMEhF
	 Yn7yRbeFdNI+KDF+FwDPd1BlO3pTMU1GhyudaC7RrjsnidKxJU5G6oIEfq5IYbS8K9j8w
	 6sRjVMCEInXQUCrJxlHdRKUYjvINBzsMzt4ewhu7XQqpSlvKAu0+zZ8DpiwXpUktvmEII
	 PM/SZES69HkysUcv2nTfiQ3+svibtjTNdpo66NhAruJU5rHkR2sndYgzwvyJqFIGm+wxB
	 v0FIv/J8D2b+sUGNQa1zhIYTGSQUu/JNR4aexn5g0MN1aNe4c2X/gUW4Fs83KzKvHlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874295;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=IC93PspPyM138nBB4c7VdJQso1GG0jLWXIoUfAsiG+k=;
	b=kCSxu/RzanIISympIzj261uVc5iSc41T2KD5go9Q2rMHhpuItj1njZ4xQKyrp18dOv9o
	 C8NpEr6uUz9wnYQf1sBXRQ5GJJimMepBQAFm2oUBLze4MszO+EFJs2WRQ/THrrqt6yR7a
	 6ZchJtMGJNI9rVDPI1iARblJBzdklLBHLsrxOWGaCAgYAUC469POPxjKimaTx0/FtFb5h
	 zatgcop/UwHh8AroigSb10+kp35OHRj644KtdA51C4a5bwOM3PYQKqlxVz86hHfTF4DZB
	 5McCC3qi52jHuEsMoIlwFDnfbgRhn4fRBNiODgBczPulOBWHzkZfNuiqsjugPJUlzrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=n8Wz0tb2;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59152609AAF8
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 17:31:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59152609AAF8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=n8Wz0tb2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797874293;
	bh=cFYVJn8zSNhkrkltzlY41hiLO49vkWceanrafBzJGhg=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=n8Wz0tb2YPcAcZJ9otpiRj+vxdPm/9kXSydA7lIbOOhm/3vVn6EEgfcd0uSmRYCDR
	 vrhg9svq4fwiBlXWiv6BvRxnV7RK1W9rVoyPxx5QKU6JBz/Fl79Jv/AYvAFMWPIMYw
	 fR2H0ZE93KlwS+FW704/XUhX7LHNUJn0u1HChTUs2P9fKRIom8ZHpRLqjJ7PiYw/Yp
	 YvRps0orJdPmrjDR5JfoRpqkWjXiRdlEDpaYM0bakC3lrUjUg4pSby6GQtCbmFm07I
	 y6vs1MEMHVfQC6eMQqjw9mltp0irtLaSAN7niO3gtb34XoRk+jKkwC5uF/Ll9uIcTy
	 3Wnr277BTY4EA==
Received: from [100.64.0.241] (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 6EA5F17E0311;
	Mon, 21 Dec 2026 18:31:33 +0100 (CET)
Message-ID: <aef9ed7e-aa61-420b-9764-4bf79192d5dd@collabora.com>
Date: Mon, 21 Dec 2026 19:31:32 +0200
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
Subject: Re: [PATCH 3/3] drm/tests: hdmi: Cover sinks advertising high TMDS
 rates without SCDC
To: Alexey Charkov <alchark@flipper.net>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261221-hdmi-scdc-max-rate-v1-0-d0c2a13cb690@flipper.net>
 <20261221-hdmi-scdc-max-rate-v1-3-d0c2a13cb690@flipper.net>
Content-Language: en-US
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
In-Reply-To: <20261221-hdmi-scdc-max-rate-v1-3-d0c2a13cb690@flipper.net>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/21/26 12:50 PM, Alexey Charkov wrote:
> A sink can claim a Max_TMDS_Character_Rate above 340MHz without SCDC,
> and thus without the scrambling such rates need. Check that mode
> validation drops the modes that need such rates even at 8 bpc, and that
> the atomic check falls back to a bpc that keeps the rate at or below
> 340MHz.
> 
> Signed-off-by: Alexey Charkov <alchark@flipper.net>

Reviewed-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
