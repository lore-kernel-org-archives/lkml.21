Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797522012;
	b=h5J5IkNG8W4rH8P92ttFkijbKacMyqv7pIrtooMwfp6xUwklKcK82LvEkAw9i1GmOOzv
	 682RT0bq4Sefub0pPaDvauxdDXlozdAnhq4gaY/G0bCj/DxN53J+8sKFhT8usLQEkaiew
	 WyN5qmafrqamnk1frAwlpxij1cHP1eq/IbG6fX41AbilZBqqDVVpx7OYR8o3+zRiQFyFw
	 75IIIQ6IkCZPTOxRy2QDHlFlKL0SIP2nS3jkVp1cxhR3bAuqt31jsPtQ/5ugxhIzgLmwI
	 DLsQcrC55VCgpZ9L7znyQ9Z508axgjSX6ApokePmJ76UFShD8xRlDjfqzpgIEhAOFdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797522012;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=GsQ19MoKmRsNYz6WnIvqR0cyoCrs8zVOl7zuqJDVI0M=;
	b=2m7B2RJkGTge2KmcFqrYun1GIY2uBQcil4UsFSfWuv3Bb/tzYQCzoki9GDp15bdYV6bI
	 daNDemOX9eSEkJhrjmv31jcNjCaUVvQaTYiE+Vhu5WX2NpV5RCwtzUknUiebM6O0ys7ft
	 j1/jOQbTFxyKHQavLoQ2b/HdYbHk8k49bwnPEV9NabGh1TLY4qPru96HAEUZvnL0ahTnA
	 4iS09Y9V2ZJV0/MNotfkB9mNZkVhEPeq8F2ss581XhlWiBhBjXeQDvzjrxzG0dRKm7M0C
	 FUSD9EDZkcjZMe8es9NV2pAugrj7dFOHyRB96d6lt/ypsfwSuvENW+yeVpr4ZjwG6YA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=OfO0DKvR;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F3DA606A323
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 15:40:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F3DA606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=OfO0DKvR
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 71A7C4E419FF;
	Thu, 17 Dec 2026 15:40:09 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 3E4E3604ED;
	Thu, 17 Dec 2026 15:40:09 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id F347B103C1C62;
	Thu, 17 Dec 2026 16:40:00 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797522008; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=GsQ19MoKmRsNYz6WnIvqR0cyoCrs8zVOl7zuqJDVI0M=;
	b=OfO0DKvRic52LtMUud5N2ACbk2CTrmU64srW4nuNCLVNI9wHzNNFkBO0xub6pqx4DmgG/7
	H+LaYX7ZWC6JSMMW9GsATk1X1e+dQ0D+q9I5JXknfNC5lPD70a8mKOM90b2xfcl1aQ43bN
	C0+CRi9Hu95IbH1BI2DN7QT2wc99ZkdYTrb7hsVCkv3Hu9JGnCam3mYYY5G+uwk0KFJ39M
	KSPiyte1P8lYCAAoEXcW+2w4oDhlyLQtYQMvc8BI6+0k34tA2KiNCd1dPavn2J+8QsChQn
	e68GZMovcI6EEK9cwlJXSNTCnuF6DU2NPy2dmRSXDUF6e/Eoofh9xoAOlYbTSg==
Message-ID: <1a35769c-c31c-4b94-882d-5d03bc2e8c56@bootlin.com>
Date: Thu, 17 Dec 2026 16:39:59 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Betterbird (Linux)
Subject: Re: [PATCH v2 00/10] Move DRM helpers out of i915 driver
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Jani Nikula <jani.nikula@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
 Tvrtko Ursulin <tursulin@ursulin.net>
Cc: Louis Chauvet <louis.chauvet@bootlin.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Mark Yacoub <markyacoub@google.com>, Sean Paul <seanpaul@google.com>,
 Manasi Navare <navaremanasi@google.com>,
 Drew Davenport <ddavenport@google.com>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
References: <20261125-feat_move_i915_helper-v2-0-aa04d39bc415@bootlin.com>
From: Kory Maincent <kory.maincent@bootlin.com>
Content-Language: en-US
In-Reply-To: <20261125-feat_move_i915_helper-v2-0-aa04d39bc415@bootlin.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3



On 11/25/26 15:01, Kory Maincent wrote:
> This series moves several helpers from the i915 driver into the DRM
> core helpers.
> 
> These helpers were first sent as a preparation for new DRM features in
> the following patch series:
> https://patch.msgid.link/20261022-feat_link_cap-v4-0-a4f3f6e8cad9@bootlin.com
> 
> However, as these features will take time to be discussed and accepted,
> the preparation patches have been advised to be sent independently of
> the original series.

Jani, you asked me to sent this preparation series standalone.
Is it ok for you to have only one user (i915) of these new helpers for now?
It is standard, so I think, it should belong to DRM core but I still ask 
for confirmation.

Regards,
-- 
Köry Maincent, Bootlin
Embedded Linux and kernel engineering
https://bootlin.com

