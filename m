Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918965;
	b=4DJO5W3qw4Jz0lyt5gj4JFRPGwf+oE5rz7fswrQ0pWR9gNngCxiOqGeKe/STIzSCnbS8
	 scb75F1jel8OBmuFRjF1VXGhIIiOv7PAFKtxONwgFwQNJaliUVl8CFp/PVWRmZpackrrC
	 qKdPbuchhtn5kY4XiRwsw8o9Uc03aamGtKf/U9gELLp/pwC+9vXAksnfk1rTjcXgbzHCE
	 Qf0BxDlKw53r7DNRn+/j+fpoE7ZE5LiDNx9l4pR7+2dI4MJCyBTGvcZA6KWPKMxpmVofy
	 NLq6bWNKf9XMulXC8mkuMsGNRqyia0RVzT0vQbrGtfbfmBtrr4dth4e2r9Ic5dHn8fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918965;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=Qv8sOG4jYhM8eB3ctJY6rM+dik3KWQ3YuMqFLHw2kdn5HcEC0usIUT73yL+hDd0GUtcc
	 uJUzig1a+Gmlmz92cS+ZDsVcWsoLsGlI6tSRwos+MqflJsp2RlKtIKoFTu9RaQF5g/vJP
	 wTOBpAebrF+JO3TWMlNcTGF6eF4NXm8yyuMziMZndfreZeVDfJVAtGf29eDe7iY4n86MO
	 zIvkr/aihkXPNkYjMKSt63SMuvbs5fdwQzNoOmE1mj8HrLfP2cDTm4fuQklEgV7z4MJQl
	 /oPvz/dpgOs0F3f+ey8ctEurcLL0N4x03OJy814vbPX1Z8KWxGLR3PGVLhLWJoQZFEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K5FhHAso;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFB44606A31A;
	Thu, 10 Dec 2026 16:09:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K5FhHAso
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 48D231F0092B;
	Thu, 10 Dec 2026 16:09:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796918964;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=K5FhHAsoWFbZjTe/Mhrgn+RxVraReGKuq3vjlIXl1Alitus0AfmrP6h1joNzMF3AS
	 7c33UmFS+s7s+pE0u62U6OfCCYCzRKQD/0aFDIAO8pCBigkSggGh5PV9/Q8BIAWcSk
	 EIvyM5Zkez36b1lUtLBf+v/GEtcFGHvkN0DWo9k0ncM1rLo1/4tjlFF3DHvcExMyAo
	 t6w27KZUU2NicDsmkfve3+3czDCpGp5UY7d151k3tt2KX8Z+f5WyVrUdToecvgV3iV
	 VHmf51JRJ8jW8TW8fpW8z7eGqxbfF654uxG0R2fHI9Swc68WbpltsHgifjoAcm43R9
	 hC9In2o6zA8GQ==
From: netdev-bot+sinfo@kernel.org
To: nshettyj@marvell.com
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v6 0/4] octeontx2-af: Fix BPID handling in NIX
 backpressure enable/disable
Date: Thu, 10 Dec 2026 16:09:23 +0000
Message-ID: <179691896379.3307.9118909283922951840@kernel.org>
In-Reply-To: <20261210160712.2112829-1-nshettyj@marvell.com>
References: <20261210160712.2112829-1-nshettyj@marvell.com>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - How the issue was discovered, e.g. hit in production, hit during
   development, syzbot report, manual code inspection, LLM or static
   analysis tool scan.

 - Whether the issue was actually triggered, or is only theoretical
   (e.g. found by LLM and not proven at runtime). If it was triggered
   please include the symptoms, like the stack trace or kernel messages.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
