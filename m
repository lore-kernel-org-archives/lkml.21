Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797950685;
	b=t3/5O9ni/45CtGxD3QrWvwq8wFHwSKpQxotrNkG4BOgCzUKhbtZO5aADdFPoceP/rVIA
	 Q3Ou/7Pk5idyun5W62Pdzu924HF3emth/+8YnWNqUC+Gs8aiYkbKWrMdnA1jwPA9cqCkH
	 zjoFJaJGaEWnY/3+Apa4aG6n6AYqpXBsHh8mS/1/3TUa5OtQuRLrg8D3KnMK+LtmUuGWd
	 AdS6QFYw64+gSO5sxv2TV7HfQd2uZ4TjvgTzgbE/Z+pWMuzWf1ASzQAqShdGzJ3rLIjl3
	 KxKG3Dt4WTaKqkNjvJ27PoaeWv5BXupV+oAU0eM65mkTHfP3jFN3kmqlEtKvi0d5ZQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797950685;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-MBO-RS-META:X-MBO-RS-ID;
	bh=SuodfL8algqLClyB8Jh5pdP622vr8OFPxhxu33M3JSQ=;
	b=vSwhkhp1BKe2/9nbbeF1KCOxhP065AwLKl3z/DibtgGLEp1e09sjexV+6EN7gcjnh0nH
	 D+CcHNw7Mn5nadOuYGW2LvUSC8al9n4r5JkK0qI09M+hQdy5iYgG3w4UUOl49nNIqaRe8
	 KFOQD9oEaW2dV4m38sx/k+BHGO6PfbiwboT9usO1GhuS6z/kLLYWxtfTe9u3WUHj0bajG
	 v8U3tjF2lG0IHY9s4SLqcI8168JFcGi/g3d+sl4WChhWehOj12WWJc+LS/6Ey9Z55l306
	 Wbda3REpoaxjzdU5yKZaD1YGayk9us/GR+c0QFVJNX6TzahyCfLQCjHYXONn1fyIoFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b="qpB/e51Y";
	arc=none smtp.remote-ip=80.241.56.171
Received: from mout-p-201.mailbox.org (mout-p-201.mailbox.org [80.241.56.171])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC0FF606A338;
	Tue, 22 Dec 2026 14:44:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC0FF606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=qpB/e51Y
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-201.mailbox.org (Postfix) with ESMTPS id 4jtyZW2lYSzMlql;
	Tue, 22 Dec 2026 15:44:35 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1797950675;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=SuodfL8algqLClyB8Jh5pdP622vr8OFPxhxu33M3JSQ=;
	b=qpB/e51YP/kWhOD3t2vDvCNxherlT3+D+1WCXqTqztvS0p02b9KjVS1cH7jUVHpTQ0o0jc
	LtQz6C4Ki+14yKxvqKaXKKGy6H2GY+0/bcpk4/nRy8C29qZZdlxGqNCe6xbulut+RIRFi3
	eP8e9/mFK1NTJ0k2yhJHrrXAj2LJRMHUDSb0jKnhgPFKHoKM9bn2vxKzyfxru3iUhPUE3/
	W6CY6lFw/dxyNn/81lrnwvByzDG8u3569+LolXeY8d1V8cc0StfrhP6BDCgJPwWaZHsVON
	2bOVrUyRRRBK9J8e11HoRy39HaHoO0DLcVoYtRlCafumhjC9XzrLHdCHOHCk3A==
Message-ID: <127f812b-6b7b-4c09-ba71-ace008091ec1@mailbox.org>
Date: Tue, 22 Dec 2026 15:44:33 +0100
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
Subject: Re: [PATCH] drm/rcar-du: dsi: Support MIPI_DSI_MODE_NO_EOT_PACKET
To: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>,
 Laurent Pinchart <laurent.pinchart+renesas@ideasonboard.com>,
 Tomi Valkeinen <tomi.valkeinen+renesas@ideasonboard.com>,
 Kieran Bingham <kieran.bingham+renesas@ideasonboard.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Geert Uytterhoeven <geert+renesas@glider.be>,
 Magnus Damm <magnus.damm@gmail.com>
Cc: dri-devel@lists.freedesktop.org, linux-renesas-soc@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261222-rcar-dsi-eot-v1-1-9fc83a0133d8@ideasonboard.com>
Content-Language: en-US
From: Marek Vasut <marek.vasut@mailbox.org>
In-Reply-To: <20261222-rcar-dsi-eot-v1-1-9fc83a0133d8@ideasonboard.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-MBO-RS-META: 31td69w6yprzc4jofhwiag3btd38xjun
X-MBO-RS-ID: 423b10977ae62d1cadf

On 12/22/26 10:39 AM, Tomi Valkeinen wrote:
> The driver currently ignores the MIPI_DSI_MODE_NO_EOT_PACKET flag, and
> always sends EoTp. The hardware supports disabling EoTp, so add support
> to handle the flag.
> 
> This helps supporting certain DSI peripherals which do not like EoTp
> (e.g. lontium-lt8912b).
> 
> Signed-off-by: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>

Reviewed-by: Marek Vasut <marek.vasut+renesas@mailbox.org>

Thank you !
