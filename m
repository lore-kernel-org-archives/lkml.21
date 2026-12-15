Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797328879;
	b=IjPLpcNtvUNIrtOCSdfk0H2TnaKwoFpDhj/cCRJuaxMi4LMEOl8aHY66ZEeWP/zje0/U
	 +8ArKToYxZb3OlPszK9TGlFrZvPQ8xp7X+O02fQAfXzbRdk60AMJ57BkcIT+3YPGUIf8Z
	 i8g7LI57Zs+d/PVBMxrkbAHFlqhDCYEB2I6vjfa3/wdEtZS+FgnHAV+7HwoHVn1/vswM9
	 lvdVvF+k51B9NhtFHumoCelq+TjhspPMRAdLAJHZSnjvkovW/Wjm3i8k6T50g91Y10Gqd
	 M3E8Q5URraW+fT4/hsZ+I9CgyhxH/35KjD4H7sT+KYWZPOpoY8OFw7Ouk1X+rY7R2YA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797328879;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer:X-Last-TLS-Session-Version;
	bh=ZbkPwqSP+fB84pyCYpJhHFcu5ut2v1vswMOmhvmDFIE=;
	b=BR/wqsjgGYKSlcW4aqrZ+cgOh9bK27LU2fS0JT2VU6FEYRPlzfcvjnf4FCA+idZ4E+eZ
	 DM9kK/CFLArmYELkas4GnGJSYcNLuPuSYkQU4G+aWBEMKHlEWDuIK33PtRc7l3JPfiLfw
	 bv4WYm/oYnQsn0OdnSoNjTMh7G1WvpCOzdwLYCxbm7QOyPbN8wG5FNav2jLQw8QkG65TA
	 dMhqg9LHZjVhVwCUnL9+g+/r0Si1F89y7geCi8i8pXQE549BHXmA4B6ytmCIYmzJpeFUg
	 x4cviXv9NP8fyLRcH6os9kE2/sRPiZoQavzCPWt+LuHTHmOze0sE0hxCIyPsnlhtFDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=1IqfGJoF;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E363606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:01:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E363606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=1IqfGJoF
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id A23A31A1AB6;
	Tue, 15 Dec 2026 10:01:17 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 75D8B60080;
	Tue, 15 Dec 2026 10:01:17 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id C42D4103C1CAE;
	Tue, 15 Dec 2026 11:01:12 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797328876; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=ZbkPwqSP+fB84pyCYpJhHFcu5ut2v1vswMOmhvmDFIE=;
	b=1IqfGJoFtdKaUslQeJ83b6+gRbee7RNDVuytLdcNNNgoVU6zcrbdttmbSqPSZh8bg7mZMj
	txiQptW75U6/+keMj5URM6i4TfzhAv+vokvF7n3275iLillfiL7ugopwqPx/a+KDhkhql2
	MsumxpH5ImzpRvyXFOToFxsWvthC1pweDVsEU+qXLPHgZIbufW4AwmdfWvWHiX4amukBUR
	WIUWR5G3L0TqbmP8R/aGoO9nF5R7Zf0FKOFwArp36hwxrhKx2K0NzlRLZp4+d/o31FTPoE
	GwqdJrC91PpnRLN/EQTNarnoSYR8pTmcdzb77fr9aWMWSEWFXqwl7XRHhBYFtA==
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] drm: of: Fix drm_of_get_data_lanes_count_remote()
 return value documentation
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
To: Kory Maincent <kory.maincent@bootlin.com>
Cc: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
 Javier Martinez Canillas <javierm@redhat.com>, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 thomas.petazzoni@bootlin.com, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
In-Reply-To: <20261208150657.357452-1-kory.maincent@bootlin.com>
References: <20261208150657.357452-1-kory.maincent@bootlin.com>
Date: Tue, 15 Dec 2026 11:01:10 +0100
Message-Id: <179732887007.310364.15543941734105501787.b4-review@b4>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

On Tue, 08 Dec 2026 16:06:56 +0100, Kory Maincent <kory.maincent@bootlin.com> wrote:
> Update drm_of_get_data_lanes_count_remote() return value documentation
> to match the drm_of_get_data_lanes_count() return value documentation.
> The drm_of_get_data_lanes_count_remote() is only a wrapper around the
> drm_of_get_data_lanes_count() and therefore returns the same error
> codes.
> 
> 
> [...]

Reviewed-by: Luca Ceresoli <luca.ceresoli@bootlin.com>

-- 
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

