Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.120.82.91
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797704714;
	b=xZnFz2Wx84RAvqAF92JJ6yfciIjoIArQhNsf7oHo9MvnsJexPaN4ZIVpK32rlXPKNrpZ
	 gMmOZaQEETPwt57fZBd3uSYCFCUe+0IUbA4r8KDMKBTX8xJEUo1Xhb+ZjYNUnmCa9t6wr
	 Ma7BfQw+FPY0aHgFTCoCTFIGm3oQt4BKZOFjQw4Z2oqJsjIJXsoqKfKaoOtqQPCps4IKM
	 uL2dGJvAMpK7h6BIJQ42WDY7Y4ixduw5fBkX52QENDwlLRW5dXj2SdG6i6kZyjLWrordd
	 FFfpXFHQ/V9S9kYYi4I8yXmupzC4x1s216v88AtueGU5VLpeLqoOciqpQ9YRGqESjkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797704714;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Report-Abuse:Feedback-ID:
	 X-smtpcorp-track;
	bh=81iQ87NdUHC/NyYUcNFNlBUmvFtzMRjM6LyAAMn5TU0=;
	b=xnK5LarZRPDi5XS7JPY8XIZWbVJ7EEjdHdwWsQORkNfw/b9meBzgpZ7Z2fRk4Iz6Hyq/
	 aZ4W5dnt0GTHyrUfweMT/k23LdZ6aSIYLU7YD9Nc1hXySqXRiL5F9+wQI9eDHvwaXV3G4
	 zAkamjgA59vtdxbQFOUZgsMzhT9vqHZDIguj41SeEarPy0z8/uledshHUrr7Sr2Pkn7Ch
	 eNR2z05zqEyBw4qy4JchAd6NJRfzfr/+iAKzAn8Yi7Coz+7M5uF5Us72bP0fs1qYR2Hsl
	 A6w/Smaeqwol7bVP5RanCPNmBFVb4OeVHf0oBcNHfMmwyleb9PiNwdosrZeN7c3xprw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=garrettmesmer.com;
	spf=pass smtp.mailfrom=em755781.garrettmesmer.com;
	dkim=pass header.d=garrettmesmer.com header.i=@garrettmesmer.com header.a=rsa-sha256 header.s=s755781 header.b=OxS6Nm19;
	arc=none smtp.remote-ip=158.120.82.91
Received: from a4i603.smtp2go.com (a4i603.smtp2go.com [158.120.82.91])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 683B4606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 18:25:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 683B4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=garrettmesmer.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=em755781.garrettmesmer.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=garrettmesmer.com header.i=@garrettmesmer.com header.a=rsa-sha256 header.s=s755781 header.b=OxS6Nm19
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=garrettmesmer.com; i=@garrettmesmer.com; q=dns/txt; s=s755781;
 t=1797704706; h=from : subject : to : message-id : date :
 list-unsubscribe : list-unsubscribe-post;
 bh=81iQ87NdUHC/NyYUcNFNlBUmvFtzMRjM6LyAAMn5TU0=;
 b=OxS6Nm19DsqAqbytrBIFLMOMI6BmC1gO8ygHzUbCMmY5KNsCVehrX+uatD/GJRkbDPqho
 R6P+XUBfWhvVKUR+/eaVbfwlpOJDwbNf6qIqr5itq89josHSDnUkWQO9R8uTvD+PumXB/I7
 HneIkSjz4FUErrBHDM5LM/jYss7/uhQzJKuHhzN2GuY+rJHcsfG0kAQ/Y3NPXqVj/5cBE7E
 op0DlRa2vbNKT9Dggh9zqG+hrGfZ4iQzt9541bpFBI3ycfdBzRP2Kl8/e/E9W5eoRb5i35F
 rkLq0px22QHcgsTXdsbis6AZ59vdTYlL0o/dUQrwgXDlkHEhSdxlDhFXutww==
Received: from [10.215.242.251] (helo=garrett-desktop..)
	by smtpcorp.com with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256:X25519)
	(Exim 4.100.3)
	(envelope-from <dev@garrettmesmer.com>)
	id 1xez71-FnQW0hPyH6x-wW9l;
	Sat, 19 Dec 2026 18:24:56 +0000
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
Date: Sat, 19 Dec 2026 13:24:50 -0500
Message-ID: <20261219182450.216488-1-dev@garrettmesmer.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <b8af5c86-09e4-4d00-a48d-2955922d13a8@gmail.com>
References: <b8af5c86-09e4-4d00-a48d-2955922d13a8@gmail.com>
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
X-smtpcorp-track: 77skLp-VptSV.Tat5TcEse_Fu.HTDhFg7O3IF

Hi Richard,

> I think you are triggering suspend from the terminal as when I use
> echo mem | sudo tee /sys/power/state to suspend I can reproduce your
> problem.

Yes. My earlier tests all used "rtcwake -m mem" over SSH, which writes to
/sys/power/state and bypasses the desktop. I should have said so.

> However the normal user behaviour of allowing Ubuntu to automatically
> suspend, or selecting suspend from Quick Settings brings up both tiles
> correctly on wake.

I see the same with on Kubuntu (KDE Plasma 6.6.7): without my change, its
Sleep button resumes with both tiles correct. KDE turns both displays off
before the kernel suspends.

> I think your patch should be considered as a follow up to support
> desktops /compositors that don't DPMS-off monitors before suspend.

Its also necessary for text consoles. Running "systemctl suspend" from one
reproduces the same issue.

Does the patch from my earlier report seem like an appropriate way to
handle this? I've never submitted a MR to the kernel before so this is a
first for me. Feel free to submit it yourself and assign co-authorship or
similar.

Thanks,
Garrett
