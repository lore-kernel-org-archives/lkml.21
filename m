Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.103
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796185715;
	b=KgBWZCwoWDcy1nSo+DgQ8E44r/G27QYbMCrflAWp9/mf6uHOaRbSwLSLhC/WPg1GBwyT
	 ueuE5EhgFQ7yLmn4xIlFUS6Bw+FvZvkbZ7SjzqHMm+nrtIM8DrckK/GDRJV6+jmwhlVCw
	 qLW7LkNcqIWXb3HTKUc13UZeGqHbgqN9g4vgyW3U3HmiqzIp6d3xsQ3ukGh8RiBLDoD1W
	 okek17ycpiSFu7UPu91FYhbAwSm0jTEuUi92YvwI4W2bdiLZm1tSfS0dHizWKI9q6X1z4
	 8JyVrr4R0rp+j7ulLNa5016e9tFPjeQiEYFEFyLe8jxzPTBOg0Pnaaq2IKXNWbuM65A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796185715;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=VzbDCxy5BbD5MaWUzQrvLANoBwiR2OphLeQD8tDVWm0=;
	b=yKG5Mhxc9OX0vk+kq8C5G5Yb39ngJip83yt7/IBziUg5Tm9NmhiLmiqBSoq1eTyEcSew
	 2uTSyn9oXAsMTcVn1iabDSgR8MsLrTFmt1X3snhyPQ7r4dXiNMRDOjzwWtpR4nJATHfAM
	 fy+Pkuj7lAj1hLraBLEPbQEGtSEpPLZ5+15GG1rp9gevB+Yvagm5liDdN2MmoTrE3OZLo
	 qI+hysnflGRs46dZOGkQ1NlUfcqv8n1EPe6j6DIW0PlAEdwRtq1kkYpb9HisMDZcfpbw1
	 mWc2vDuY5mgemzWFvI/Qu9wD5RO1Osg5h+ToW+AvemSNDDsn8v+i8qA/9iniD97McmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b="Q8qSAR/s";
	arc=none smtp.remote-ip=185.70.43.103
Received: from mail-43103.protonmail.ch (mail-43103.protonmail.ch [185.70.43.103])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF8FB606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 04:28:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF8FB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=Q8qSAR/s
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1796185710; x=1796444910;
	bh=VzbDCxy5BbD5MaWUzQrvLANoBwiR2OphLeQD8tDVWm0=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=Q8qSAR/seO+eED/EzCsJJn+iPCg/0aPw/sl15eW7VSt1voyGmj1OBuuewzs30MbSl
	 E7dPPIWE4Iwinf5RJNbaP79lE9uuh1eh5NcPBLbZJZctFcN0UZXlfaVQXn/sCIRbaK
	 5yU3RbnOpVm2pOiuxH1lvmEIZsQr/dre1CdDrNLhZMVY0OQfO5zXgf+TtYUjXSsRaA
	 L1ZhSzUSTep4qItSLJaUOT41loULnduBHTq+vTP7kL9m7lhQ2DpA/gEvkEaD5Qz5Qu
	 2boNSFzCRxsBuJk0lRlM9KMTQyrHYshY5g5zF03zzp8s40/YDRJrT4xqNfcptQrVJL
	 /wA6CoSQ6voSg==
Date: Wed, 02 Dec 2026 04:28:25 +0000
To: erenozen@protonmail.com
From: =?utf-8?Q?Eren_=C3=96zen?= <erenozen@protonmail.com>
Cc: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>, Rodrigo Siqueira <siqueira@igalia.com>, Alex Deucher <alexander.deucher@amd.com>, =?utf-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Fangzhi Zuo <Jerry.Zuo@amd.com>, Chenyu Chen <chen-yu.chen@amd.com>, Bhawanpreet Lakha <bhawanpreet.lakha@amd.com>, Alex Hung <alex.hung@amd.com>, Wayne Lin <Wayne.Lin@amd.com>, =?utf-8?Q?Timur_Krist=C3=B3f?= <timur.kristof@gmail.com>, amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/3] drm/amd/display: Fix FRL status polling work lifetime
Message-ID: <jNT18XhIEehsiVH40gY932we1bwhQj6XJAsPRTlvTI5sOD5VhSKx9OeZjY1WEDhLKcyBUjFVEXMivd-z1exo9ffyyYM9LtATK4GFhp8MoDw=@protonmail.com>
In-Reply-To: <20261118-frl-polling-wq-teardown-v2-0-957e61c0b698@protonmail.com>
References: <20261118-frl-polling-wq-teardown-v2-0-957e61c0b698@protonmail.com>
Feedback-ID: 19860221:user:proton
X-Pm-Message-ID: f4c91c8390c7cae8fc852c94378e956e32384513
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

Hi all,

Gentle ping  on this series. It still applies cleanly to the current
amd-staging-drm-next (38541b3d475e), and the full amdgpu_dm KUnit suite
(UML, with CONFIG_DEBUG_OBJECTS_WORK and CONFIG_DEBUG_OBJECTS_TIMERS)
passes with it applied, including the new test from patch 3.

One note on patch 2: its commit message compares with
amdgpu_dm_crtc_set_vblank() checking vblank_control_workqueue. After
f6e193e22816 ("drm/amd/display: Queue vblank control work to sleepable
context") that check is  gone and a failed allocation of that workqueue
now fails amdgpu_dm_init(). I'm happy to send a v3 that rewords that
sentence, or that makes a failed FRL workqueue allocation fatal in the
same way instead of skipping the polling, whichever you prefer.

Thanks,
Eren

