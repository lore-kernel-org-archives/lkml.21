Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.31.37.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797390653;
	b=QTOlWPTJCmZ8ZcvULMGBI4EeWekEBjqCSfvI9SjcmHdRqro3LR6viu3A6t+SsItLlFsj
	 +eJT6iGXBYUApYHy8xrx0hSdfQOkR9AeGuc9F94K6r+I0BojYgkNM3DRdrVIN5heDQYOG
	 MrNkrhsK+apKhjDFMaGM0qXSm3N+kvDpXazE3i1xWDFDljiW7HxdEvNLIKWAMPTvpuLvd
	 zjOA5KEqi1qOWf++fGes9CcfR1/yKUHuXFGEh8zkEWzTBWpWoBXFOQERF3ohcWy5R+1d+
	 W+a3cLSzpzlEVwkjTFEeDkcH+RYpkTKRikQGRuFHGwr1TL4WlHjZn5tm0Z0EaCdRgIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797390653;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Report-Abuse:Feedback-ID:
	 X-smtpcorp-track;
	bh=4SooZn0ohbGQBDF0/RvHLF9MB+RIiDYe9Aydy3xNols=;
	b=b5PNfvhGXsIj9rfxX40zLSn2woaJJUOG2nrQTmB0EMUyWkNLU1J6uezmeF0/4Kmj8jiZ
	 9bNKYfWfQse11dT2McqdPXbVzvEsJoy1IEjBSUzZ7COk5+cJGzomY5xR++fk++g+F1nRU
	 Jzzr5gP9S0oFwtCrfcie6H4UAppN7TIZXA3lhMibOb8H7Jb1gA6xNLgS6yGdAB5Zh2ICx
	 PndEL1H4g2ry/dpy2TPbSLi071WgDzwnEhwR+U5s2KH7R0dp5BBCr9lf/e8YZ14RprOQu
	 V7SQyBCZUVwfmpdCD0iduJj+wEJT6ynvlz6N+8pPCa/7De9c/I+LexfwWUoQsB9S5+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=garrettmesmer.com;
	spf=pass smtp.mailfrom=em755781.garrettmesmer.com;
	dkim=pass header.d=garrettmesmer.com header.i=@garrettmesmer.com header.a=rsa-sha256 header.s=s755781 header.b=b9fTWbgY;
	arc=none smtp.remote-ip=203.31.37.123
Received: from a3i379.smtp2go.com (a3i379.smtp2go.com [203.31.37.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05AB8606A321
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 03:10:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05AB8606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=garrettmesmer.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=em755781.garrettmesmer.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=garrettmesmer.com header.i=@garrettmesmer.com header.a=rsa-sha256 header.s=s755781 header.b=b9fTWbgY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=garrettmesmer.com; i=@garrettmesmer.com; q=dns/txt; s=s755781;
 t=1797390645; h=from : subject : to : message-id : date :
 list-unsubscribe : list-unsubscribe-post;
 bh=4SooZn0ohbGQBDF0/RvHLF9MB+RIiDYe9Aydy3xNols=;
 b=b9fTWbgY6LSARSkX46I1zxBgyCt9C19VgjaCrbqFPnKjiE2PHUizNaHmrp7Oef/u3FnKp
 HEtbeUmos368OjCk+Nct8Vz/6UL29f5sGl2yDkOznqDRIyR6HJ/CFFGWmG36zy4YCc+gDIg
 s/fFC+atZGDNDJb07G4yrnYRgbPG9Qw8Vj5CtVZ4F/ssb/gUBn5wkKvF0XvbmD9OJQk+3MP
 WcuV+du0ngy+0nT+8kx7qvhEaVvt0bk/XB5S2RkHbsujZyHdUn8dgbT35a0wCNEK/f3Wq+b
 8JnMbC4tcpLyTDMlhbDYe0iFej8Hvhh6SBWYmVt6UxBj7s2RxUSmyuiEjf9Q==
Received: from [10.215.242.251] (helo=garrett-desktop..)
	by smtpcorp.com with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256:X25519)
	(Exim 4.100.3)
	(envelope-from <dev@garrettmesmer.com>)
	id 1xdfPc-AIkwcC8uxGB-mj8J;
	Wed, 16 Dec 2026 03:10:40 +0000
From: Garrett Mesmer <dev@garrettmesmer.com>
To: richardlanedev@gmail.com,
	alexander.deucher@amd.com
Cc: airlied@gmail.com,
	amd-gfx@lists.freedesktop.org,
	christian.koenig@amd.com,
	dri-devel@lists.freedesktop.org,
	harry.wentland@amd.com,
	linux-kernel@vger.kernel.org,
	mario.limonciello@amd.com,
	simona@ffwll.ch,
	siqueira@igalia.com,
	sunpeng.li@amd.com
Subject: Re: [PATCH v5 0/3] drm/amd: Enable 2x1 tiled display support on Apple Intel Retina iMacs (S3 resume leaves the
 secondary tile unlatched)
Date: Tue, 15 Dec 2026 22:10:21 -0500
Message-ID: <20261216031021.444381-1-dev@garrettmesmer.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214001317.461407-1-dev@garrettmesmer.com>
References: <20261214001317.461407-1-dev@garrettmesmer.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Report-Abuse: Please forward a copy of this message, including all headers, to <abuse-report@smtp2go.com>
Feedback-ID: 755781m:755781aEzQDjJ:755781spEQWyBtaj
X-smtpcorp-track: AL94ZTmqTbaX.sEjE8RGje4ph.Mvo_TQNgNsi

Hi Richard and Alex,

Following up on my report, I have now tested on mainline. The S3 resume
problem reproduces on mainline without my change, and goes away with it.

I built on the latest mainline commit at the time of writing (0c96cc29d540
(7.4.0-rc7)) plus v5 1/3-3/3, which applied without conflicts. Kernel
config taken from Ubuntu 26.04's.

Without my change, the first S3 resume left the panel stretched. 0x4F1
reads 0 on the root link and the secondary's AUX does not answer. 12x
"dpcd_set_link_settings ... failed" plus "enabling link 1 failed: 15". This
matches what I saw on 7.0.0-48.

With the change from my previous mail, the issue is resolved.

Thanks,
Garrett
