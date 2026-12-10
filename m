Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796900803;
	b=Q958BqLXAGKzI/bucTaB475p8Qa47vynKhfTD+j+iL6eLpihrwogQ/BTHLqSux4t2U4U
	 DKn6KjIHSGo+BVG+Q8m4JvbBLQTcypb3DDDRDZnEceEEm+EoWTabApaoB4Pj0aMnxJs31
	 5rXPVZgkSCjVzWqp5kA7DF5v3GDHtwsuArPTCr2PhPpIW4f+zlL9JBis7qZ9sgD3RVJaH
	 fmV+EKz1eLwLsJqljJ+DLGxBN+j8MWNN9QLYM6AEbH7+2hJAf9UPSDvzbBABZwCXf2usr
	 5Q7+KBMnqXILAdQH7SDPaoZIAXOkw2+4IcsAv13F6m5fBJnd68gFrTlBdiAavQH9NWA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900803;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=LQOcBnpNR9whEH1r4WpzyKJV0DxDAnsbNqQf3A3Aetg=;
	b=W7nP4rFgnd9+LVXTSmR4obClr5UIg/f6ojJVG08YjUA5eCpsn24m/UH6RpWMw5NF2J9t
	 VjF9B00TdqbOx18vaeP1yQGx4o6gN+/k47BiKaPYH9+hbm35jfL2E+L7qhAOv0eX/yJQp
	 k3JVvwe3TvgLzCuoEhjyqk6kaDoq/32jb9jwNsyBA29cz1o38Qf5F9tNAtf4bmcdk7E0u
	 CRk5sDbcK6+yMzga6O9HhXNY5IJJbFr/ST7YH/aw/ZmV/ca2LZY66DwMVi2buv8beC6dN
	 g21WcLO4P/CDgIXhU3P0msPrm9jIXpFPDX8rgSeYzkcMsOLTl7oldVHiHtiTGbrCJ2A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=OTiTtKmU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C76D606A323;
	Thu, 10 Dec 2026 11:06:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C76D606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=OTiTtKmU
Received: from [IPv6:2a0a:edc0:0:900:1d::4e] (lupine.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::4e])
	(Authenticated sender: pza@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 5F82B2004C1;
	Thu, 10 Dec 2026 12:06:40 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796900800;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=LQOcBnpNR9whEH1r4WpzyKJV0DxDAnsbNqQf3A3Aetg=;
	b=OTiTtKmUQcZzsVwWH+g7y7EmfplkY7D+JtUxHYcTGlV9BRIH/tdV87gSyI/3BW92W0oZDP
	QWoNEm7onKcKAsFL6zh+5nFt2/5fA/hhmqjPF35c41ZnLEyZYYxP+ieiti6tvA9AJoC7mn
	MfKnxfWGT+bIqhcDZsm3OwAZ+I62WUcKwL+oehw+RZwaEu9Sj9J8qbsQZ1fr1Uvo6CMTMV
	YXHtNZJbG+7YmoK6DD1fCddTuFzw4aeZOoWPF9DQkbi+9lI+N+LLNVCMEvLK608AgDxhlw
	JE7hZwyG3502o5FfWAP8T+9MH2Zmx5zRI6599ZjlH2AXz9SgJwbIgLkJ2LqhFA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796900800;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=LQOcBnpNR9whEH1r4WpzyKJV0DxDAnsbNqQf3A3Aetg=;
	b=Mb3hQD6mA77E92xbFo3XZ6g4KiolWAHRNbaI6+g+cugsFVZ4riumz7mzskvr2MUXv98Fl4
	4PlLXMQ8GP2Fovts357+WUr0sFEW/BMUI3GqF5VPkJuGDC3IXvS3oKVOtnsv9XfUsJsmRU
	CELj3FC3qxHI3QfTr995relNuJYJ5iOFXYK5nOnbRFoP0CPLmgeDex39f9FC8TzUlHT4Xt
	RNzZK36adDqC+/Tp2vwxXnk4q37UQMC51VrmEq9XP3xvlTuL1cavC6tX6CTWfS55/pgF/z
	fX8Xn8MlWQp1rM+/s7JFHhmfm3P4mx1WskGdd0s4OmTPdnT9oyZmsgdFpzii+A==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=pza@pengutronix.de smtp.mailfrom=p.zabel@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796900800; a=rsa-sha256;
	cv=none;
	b=TbnQ5mwqYOo1vGfvZq7XvTFYqT5OE5+NHHLQI1sMhW7iKio3SaW2kQQHyOtBhySXS4AGcK
	dazlm31UjOWZ2D5KEKbOi/foiNqX3mHqjk+Jo+UI6WZDJmc7y4hxfYelXwi1XGLA9lpj6h
	lh9LCs0s+IyTOIKUXZ+A+EbgJKMoaT9ABIWe2B3OfYJ8ARHrPlcGWQ2zM1TweIlz4I5M2q
	IYS1Uy6OE3WPPxEq3v8ORZwEJL7bhSYDgnyLSsLMiGK1HT7FyCfwmCzmgBKgeNmb6l7F7r
	z+C08FZKYCLLLwypJ2eirWfVSP8gqfKUIdqvWLnXZThYihpH3HMjy7h7HVBc+g==
Message-ID: <f4ab4068b91c71b786eda4b3f1c79dd938017acf.camel@pengutronix.de>
Subject: Re: [PATCH] reset: remove incorrect reset_control_reset restriction
 in doc
From: Philipp Zabel <p.zabel@pengutronix.de>
To: Paul Louvel <paul.louvel@bootlin.com>, Jonathan Corbet <corbet@lwn.net>,
  Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, Martin Blumenstingl	
 <martin.blumenstingl@googlemail.com>
Cc: linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, Thomas
 Petazzoni	 <thomas.petazzoni@bootlin.com>, Ralph Siemsen
 <ralph.siemsen@linaro.org>,  Miquel Raynal <miquel.raynal@bootlin.com>
Date: Thu, 10 Dec 2026 12:06:40 +0100
In-Reply-To: <20261210-shared-reset-doc-issue-v1-1-8107a445b1ad@bootlin.com>
References: <20261210-shared-reset-doc-issue-v1-1-8107a445b1ad@bootlin.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Do, 2026-12-10 at 09:56 +0100, Paul Louvel wrote:
> The kerneldoc for reset_control_get_shared() and its of_* variants says
> that reset_control_reset() is not allowed on a shared reset control.
> This has been wrong since commit 7da33a37b48f ("reset: allow using
> reset_control_reset with shared reset").
>=20
> Remove the sentence from kerneldoc, and also update the main reset
> documentation to remove any ambiguity.
>=20
> Fixes: 7da33a37b48f ("reset: allow using reset_control_reset with shared =
reset")
> Signed-off-by: Paul Louvel (Schneider Electric) <paul.louvel@bootlin.com>

Reviewed-by: Philipp Zabel <p.zabel@pengutronix.de>

regards
Philipp
