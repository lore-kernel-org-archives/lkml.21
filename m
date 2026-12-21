Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874244;
	b=X9UQZsGoq/kjKr58NYsA8Lb8Wkk0ew/0TfvHe6Z6cnyhF7Z3ISoctZNC77iNCtdniEu1
	 8yCsVm7uOfQfqz+TYI64c1a8+q/ZW7ac+lNTAS9jhKAcoY4qtKrwiF6u638CmiaJy98Da
	 d8r5lxpefATr8bKR+PoG3ZQtORc3KojIdO6V41Yhau3fXoiHn2IWvETWA5/Ses4SvhgeG
	 ofdgKVFewuBYVm6dDn72cb4mpWy04eZJF5J2DthdoIU2Auo3BQgdDOkPHtOYBLaMEdg9G
	 hIIdhp5zOXGrItknyhTNZhtno4uWuFg2zDeLy33b6XqQ9Td622xMr9SEuGr6pBIkTmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874244;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=mEtzh28E0hVdmHa5OrKgLJno7I5K8N/cx36HUU7mfbg=;
	b=qAGe9b2UYK9ent9w3qf/N60Ba5u+w6AOZ9OB/x3e3L7s8vSYIa1MHrOm40HidQ/P48G8
	 y95s4IBe+26Vx5ptZmO5mXxwcYsp2H7KicKduRLqu4DA4U5V+b7G7+Rw35RhBQoTdyPTa
	 ygKR5oOjLDkaj/TJkT2CK4PlA2HKzFc2argoqPVxgMLrRTz02F625M/npZEoF6U8PoJBE
	 1N56S1zyaF32iXH1GQZVuqb7hM9lPapJNohP+VU7+CugfurjslnR4W9gRZ0v/pGh9djxz
	 +mijLimgYxgv+xEDmPBsoPSTYvv6h6iHkc9kfxMNrRyE88XyhVmN9qLAz+L50Z4OMBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b="db3Mh/Z+";
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73C8F607A080
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 17:30:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73C8F607A080
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=db3Mh/Z+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797874241;
	bh=YCLcYC5U7wEWH0aoabh2xthRDbkrH99At6UVRiZLntM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=db3Mh/Z+p38MYvsziPmYznTKvjHvzOeunqTdxLgCAmbS76nbs/ChR6zIp78JU2Dqa
	 fhzsWyK6Ai6ebcX0Sc0daSlYI84RjOh6juiz4oeBmrEtxLut2tqIpgrGhSEvxCzA4N
	 OSh8TyzchnHtVqTt2k6byYssRK+OCKjkEEGmUjmJWvfKEWLt882ivyaGvmcFBlvjR4
	 gGVdjX4IOIYAb7Bcr/yVXNDWSRm4E9uUQ6mseBCqy2Y2wbCUFzXWTFp8innevrIrRg
	 UR5igcvAUvaOzc8eTJMyKLDLuGNrGPWXzJzHsHjOvG7tbOocPsk7ggJlJHkd9fpxoO
	 2R+JEaVa5Yl2A==
Received: from [100.64.0.241] (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 948DF17E0311;
	Mon, 21 Dec 2026 18:30:41 +0100 (CET)
Message-ID: <f57c3016-0487-4fb5-bb14-fc1a2939930c@collabora.com>
Date: Mon, 21 Dec 2026 19:30:41 +0200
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
Subject: Re: [PATCH 2/3] drm/tests: edid: Add an EDID with 600MHz TMDS but no
 SCDC
To: Alexey Charkov <alchark@flipper.net>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261221-hdmi-scdc-max-rate-v1-0-d0c2a13cb690@flipper.net>
 <20261221-hdmi-scdc-max-rate-v1-2-d0c2a13cb690@flipper.net>
Content-Language: en-US
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
In-Reply-To: <20261221-hdmi-scdc-max-rate-v1-2-d0c2a13cb690@flipper.net>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/21/26 12:50 PM, Alexey Charkov wrote:
> Some sinks advertise a Max_TMDS_Character_Rate above 340MHz in their
> HDMI Forum VSDB while leaving SCDC_Present clear, so a source may not
> set up the scrambling such rates require. Add an EDID with the VSDBs and
> preferred mode of one of them, the Acer V277U, plus a 3840x2160@60Hz
> mode, so the HDMI state helper tests can check that such rates are never
> selected.
> 
> Its preferred 2560x1440@75Hz mode fits below 340MHz only at 8 bpc, so
> the atomic check has to fall back from 10 bpc, and the 3840x2160@60Hz
> mode needs 594MHz at any bpc, so mode validation has to drop it.
> 
> Signed-off-by: Alexey Charkov <alchark@flipper.net>

Reviewed-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
