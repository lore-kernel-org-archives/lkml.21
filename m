Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798169357;
	b=Aac35ZLPQCsh3WmJRVYOImEuBz8fu8u5aIgElZbQrcytWM19j/XmJxpxQC8YLLm+oZoC
	 owMiBaoKYKokqee8PgD890b6gfCyImCWamYqCZA1+fwZ8vy6UxpJIJdhFbuGa/y8g8Arv
	 Z4BSnhHusceo4nhdtFgbylZaIBDQG6XGK4Z3xWj3nx9nh0HsEvaUTjyDi90jZTrd7mnnO
	 aG0RQpn7IV1J6UZD8ko1eVPq619Xo6l9ijFiKWSuveHC1MWRGtv5MN9r3dZOsCSfwg3LF
	 4DyxphcyicKqthIL3Wkzn9oEbx1XXE87rx+fG/qaPbFOSYEPHMv1AX8yozNIuZERPqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798169357;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=cP7qrW7hg2mxXc7kILdcIoyEV0e4myn3DC4FvW35ZiY=;
	b=FRIKv3g7yyNKHzCA0jSXX+gO+YsilQUPxbi4XWvR/lrSYu8r9JDNgEmV9xHwe35NBtfS
	 ozsRUDotUrnSZiUbcwxsTyRQ9RPMbSbTh5PmBUD75kIgYNBIgx+uttbcXFU/4QtUepbwp
	 UB5EfPC/pqFdzd9qDecQwg2t7h8gPC4LuUAdxR6K0UIpoefezN8vxuuGASLykN53LEn5T
	 vSQPtvYq8zelrnHbrJ7VHBpd+6zZfuK6lGAkgETKoMfaYqGLNxR/7nEotXi+Z7EUN++HJ
	 aVoFs3/hVCWrV6B14aYAiSQCxpJdv1VTjHD5us6OLELn5nmd9N95WXn+DTxUi62LFbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=ne9pQ3qi;
	arc=none smtp.remote-ip=185.70.43.25
Received: from mail-4325.protonmail.ch (mail-4325.protonmail.ch [185.70.43.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A930D606A31A;
	Fri, 25 Dec 2026 03:29:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A930D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=ne9pQ3qi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1798169353; x=1798428553;
	bh=cP7qrW7hg2mxXc7kILdcIoyEV0e4myn3DC4FvW35ZiY=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=ne9pQ3qijJwPr1sPa/UdzgMi/2PUGoE2SQ1nUZeKqOtmeHrbU3dlHdhHhy/dPkdcv
	 QRdnLmqHzACSDOcIiO1zMh9pEKczopYABhsyHajCmfyOI31W78xzWpflaIigzMLFPq
	 qqMK0WR4mMNXyIoQs0HPjfUiezWr18Q6yZMS/PZiLCTQbkWrVhHToGi4SCO/xq+wQo
	 PX3dyJsy+x+HoT3G5GaXB7VLfO032Z6B3ZC/MEyP/Zvul6S+P9FSbL4BWoW+XyYbJs
	 29bIznNYQN1COSsQnO/9EvwBobEkVy8vOs9NyBvzUK5JoAYz/JnICd8J320bBsFc3/
	 QDMZfqDXXbiGg==
Date: Fri, 25 Dec 2026 03:29:09 +0000
To: Mark Brown <broonie@kernel.org>
From: Devon Openheim <devopenm@proton.me>
Cc: Liam Girdwood <lgirdwood@gmail.com>, linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] regulator: qcom-labibb: disable OCP IRQ while regulator is disabled
Message-ID: <YMNgG2XqBCo5CEEXp3NOCl44lqm5WjgyD5zBKR2iCnINe4HyN5QrOlOJSe5lB7L3t0PDU6GGC-oYjBXibOMnjXwb_Nnml_P9ruzJB71EdDg=@proton.me>
In-Reply-To: <179812818956.962067.1837538421615360033.b4-review@b4>
References: <20261215-b4-labibb-ocp-irq-v2-1-2cebe432aeb2@proton.me> <179812818956.962067.1837538421615360033.b4-review@b4>
Feedback-ID: 195534043:user:proton
X-Pm-Message-ID: e72f70835081245f63297737857bea4886496fe7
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

On Thursday, December 24th, 2026 at 5:03 PM, Mark Brown <broonie@kernel.org=
> wrote:

>=20
> How do we ensure nothing else is running while the recovery worker is
> running?
>=20
> --
> Mark Brown <broonie@kernel.org>
>=20

Hi Mark,
Thanks for the review and for pointing out the Sashiko report.

v2 does not serialize qcom_labibb_ocp_recovery_worker()
against enable/disable transitions, and the Sashiko findings on
regmap_update_bits() on W1C/W1S registers, genirq state sync,
IRQ/workqueue teardown, and error rollback are valid as well.

I am reworking v3 to:
- track regulator enabled state and counters under ocp_lock across the
  full enable/disable transitions and recovery worker checks,
- synchronize the threaded IRQ and cancel ocp_recovery_work on disable
  (with ocp_lock dropped and emergency disable split into an internal
  helper so the worker cannot deadlock against itself),
- use IRQ_DISABLE_UNLAZY and let genirq manage INT_EN_SET/CLR and
  LATCHED_CLR (avoiding RMW on W1S/W1C registers and mask desync),
- roll back on enable/disable errors cleanly.

On ordering with Yaohan Li's qcom_labibb_setup_ocp_irq() unwind patch:
would you prefer I rebase v3 on top of his patch once you apply it, or
keep v3 independent against your current for-next?

I will test v3 on MSM8937/PMI8950 hardware and send it shortly.

Best regards.
