Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797876156;
	b=2554KsUuQaSSS1EZqWNcLGfQ4pr/kp4WpFrkdE/DBGDkzJYsvDtOmhQX+wjAePuqTPAA
	 gr/w1t89HbFpLHYFBUzlOnnzyXagaT/wcwTIRKRk6nwuXyfdDQPouIDf9yKlgLZIpxJ2B
	 +/5Vc2R2gD6hiaNWR5m3pmvr02gB47BYy73j+cu/VcS4JSh5FRQGuj5SFEq1B8PI83t2U
	 Q537tbwBxmwQDZWc6UGI7VlLbGMJc4r+6Q+kWyXpjSeQbycUaQsQ+gUozdVfH25VPSyMG
	 2VgGnHLLIZbEaeNoEbXMnQ45zjNENra/vPWYkzd6H2sVQqFjQrlw8OFjjhV/KdhSd5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797876156;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=cAQ+ds+Cfa98opuZv0x7yYxFSjP7RQDfRQs7hvnmdOY=;
	b=LOKDWpwOgxL1pYx0Bd/1e9/xtQ2YMcHxw7oZbX18vMFykEtPC+Z6I6YQhopJfpPFFL5s
	 bSjICyDb8p316QlXNK4h/Rqz9qUiI9CXhUwjuFD/PXFiEAvLENvP80V7NU56Tze2LEQ6b
	 ZtZIUtwXaEGrGMfQjXPGTAW1RXZ085qh+NJ+OB/TUphs5d6QYV0esyWLB037z4g5djFZ/
	 bQhhOBFXqCzn1Q7vh/teecZ0jGwo9CVwRK5YzQcCPRRmfppXqctdeFLDaBSqQHLD1V+vi
	 jdGblslKScCDn0HA66yAw1zEVA4qxqzL3Kn5H3vGQM+F7ZIdTfrq0lAg0vPINznKVYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=ZEkNGhJK;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55779606A33D
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 18:02:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55779606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=ZEkNGhJK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797876154;
	bh=DJs8Tbvj6r6Z9sE6CgxTVQ8cqcKIeUhNIGJcTu1gNFc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=ZEkNGhJKIdwhxjkNRNhtV4DhHu/O2a9EWrpC0Vt6cACIWMU2Ubzyl4WmM5UxavrwZ
	 zCz5Qs9TqvePD7ubCDzosRRyhBua2OMzcvieEdU7wX72qiqyiq3ZRC9NDmhHr3a1Kg
	 dB4kgUjoqDtKzDeRwrxBTMmQWnt1fyM+IC1SoseRruqws0/LtbfWDDI1w2mcc3vIFi
	 /ClNx5DkJUBftdTc2xq++roBzpyrhhT64E8Z+3/EyuS7KF80ebq5jPAcyG+w+jH5l2
	 9ePxTAnwNG18E0ef9iwX7GB9wi7+hrwXGFduMiExNWCtgtPaIOWwTuO3G4omV0F1nl
	 71LHVHNy9f6Hw==
Received: from [100.64.0.241] (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 3F89017E0DBE;
	Mon, 21 Dec 2026 19:02:34 +0100 (CET)
Message-ID: <80fe498d-36fc-46a2-b99a-f31a3ae6867c@collabora.com>
Date: Mon, 21 Dec 2026 20:02:33 +0200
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
Subject: Re: [PATCH] drm/edid: Add a quirk for sinks with SCDC but no
 SCDC_Present
To: Alexey Charkov <alchark@flipper.net>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: Jani Nikula <jani.nikula@linux.intel.com>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261221-edid-acer-v277u-scdc-v1-1-63b6c2a0ac48@flipper.net>
Content-Language: en-US
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
In-Reply-To: <20261221-edid-acer-v277u-scdc-v1-1-63b6c2a0ac48@flipper.net>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/21/26 3:22 PM, Alexey Charkov wrote:
> The Acer V277U claims a Max_TMDS_Character_Rate of 600MHz in its HDMI
> Forum VSDB but leaves SCDC_Present clear, which bars the source from
> scrambling and caps the link at 340MHz. Its preferred 2560x1440@75Hz
> mode then fits only at 8 bpc.
> 
> The monitor does implement SCDC. With SCDC_Present set through an EDID
> override, 2560x1440@75Hz came up at 10 bpc (371MHz), scrambled at a
> 1/40 clock ratio, with the sink reporting the scrambled stream detected,
> all three channels locked, no character errors, and a stable picture.
> 
> Add a quirk that treats SCDC as present, and apply it to the V277U.
> 
> Signed-off-by: Alexey Charkov <alchark@flipper.net>

Reviewed-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
