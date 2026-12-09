Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.167
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796843196;
	b=htCz2LBxDbteKkv1sF7damZFGJRH6Gvbupluj0uuYEkSwuqscsCkdRiYuNmhlP9V/KQ3
	 ZXCB8B2+KQtzqCL1rBbG22VMTeRX8AAPFeSW5Lgo5h7BZhr22zkyLZ5niTjRQJZWBPUy0
	 CyPx2Vnt0piC1SShVX9tJ/dV2DZQDcaIfMiRDndtCiN1VZJ2Bu2/gSnjlspg/GLO9LG/o
	 UBQuPNLnYD4kPfRISEFTQP+2ld+mis3joUn2INkhK1a8iBN6ST/XYpNTXgUMZ69ygwwCM
	 ZAN51jEyZb0h+5zeXeMkxcIBe3mTsP0F7ZjBZUdKRlBJx9E/0iFDPyFLk9f/KWBqQOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843196;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=qKg4/gzm6r3m8uYcOJiiFP8q175ITFN2v9BSOJi861I=;
	b=i4gSVwwP4byz6ySwFRwLhysDr7I7GTjyrHsGHbtKOOeLpczvoQl8y6p0I2fHVlIuxTHm
	 Qe33Js5UqiZVdLtW08+G/exIIgI91PBeWuKHeJIy1Vw16nQgsZU4++eQTONQ+0YOsUHH3
	 KoMOLNJoTZY6t5f5PWcxyRkd0B2XFUAaI7D6ZmmXc+84xCsNQPTsJZrOXUtKmqLGYfQKo
	 96zXo1H3uszbBTqATE4Kt4q9kkAlaZgtYIFAGhtXm45Qeg3qosAqqzgFOsFF5VXsywq/s
	 nwLYfb+k/jcl4vWu4cKLDxDK9gd8qTkcyVfY7uX2XcHjWrD60qT9psej/Vc0dATPeig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=l5waDpmz;
	arc=none smtp.remote-ip=185.70.43.167
Received: from mail-43167.protonmail.ch (mail-43167.protonmail.ch [185.70.43.167])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 443FD606A330
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 19:06:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 443FD606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=l5waDpmz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1796843186; x=1797102386;
	bh=qKg4/gzm6r3m8uYcOJiiFP8q175ITFN2v9BSOJi861I=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=l5waDpmz9CiD9V8Ke+SUsBAPQGiJ01v62Jg3hfTEfakiOU99EFAZB5Ml0JM/c9faV
	 nkn35HOwm3cMmYERN8xdJRn5Z56wtwBYGUDCfM9mCxm0GnURRWgTqwyBHdqWnR+xAK
	 i8Z0gLwBGn0Q++sWp4FpOK+Zk3BgJjx9XRLteUsSJC1cOFpfF7d6I3HQFlpFOm/1Nv
	 ofr5A3Ssiv/2ey4TJs2MtHT9C9s8b3Eianeb9gWtGbKP1zblNHK4BgTofa3Yr/VwuL
	 KL+SEKvVrghBQERyY7O09mhtGqkn5GTYXPuJKauQrE36wFn6FSq0qDwtCEYjhG7lK3
	 sv8OFxvDMd6jQ==
Date: Wed, 09 Dec 2026 19:06:21 +0000
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
From: Djebli Zakaria <devopenm@proton.me>
Cc: Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] soc: qcom: smsm: propagate -EPROBE_DEFER from smsm_parse_mbox()
Message-ID: <_haG1p-aJnFt60rAsIITTtMkvqIrwFrU1kQx7C56JjttUiBSiYP_Aw-8KF-vCJzIeAvwO1WxPzl359dB6xXCU4tMe5_fNxkyFPmcc1aOQcA=@proton.me>
In-Reply-To: <b6150061-3333-4e65-832a-053cce744576@oss.qualcomm.com>
References: <20261208-b4-smsm-probe-defer-v1-1-617956f59a78@proton.me> <b6150061-3333-4e65-832a-053cce744576@oss.qualcomm.com>
Feedback-ID: 195534043:user:proton
X-Pm-Message-ID: ac5d3eb32ded77341005784852d2021d0d3f18c0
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

> https://lore.kernel.org/linux-arm-msm/20261203-smsm-null-mbox-v2-0-b4b6e2=
24b127@atlr-engineering.com/


Thanks for the pointer. Alexandre's v2 series only updates smsm_parse_mbox(=
) to use mbox_request_channel_optional() (returning -ENOENT for NULL entrie=
s while still returning PTR_ERR() for real errors). It does not touch qcom_=
smsm_probe() ?

When mboxes is sparse (e.g. <0>, <&apcs1 13>, ...), fw_devlink still skips =
creating the supplier link, so smsm_parse_mbox() can return -EPROBE_DEFER f=
or the non-empty entries even with mbox_request_channel_optional(). qcom_sm=
sm_probe() then falls through to smsm_parse_ipc(), which returns 0 when no =
qcom,ipc-%d property is present and silently drops the deferral.

The two changes touch different functions and apply cleanly together; I am =
happy to rebase on top of Alexandre's v2 once it lands if you prefer.

