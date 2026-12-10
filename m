Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796868723;
	b=ibw+n3UVr4TZZ1D4pjSB8QX2LN36GgUCSS3/gs7AhxByMCtff68VCiMlH2Q1WYJibac+
	 le95vmNSw3st6FjdT934EPWcCDu4v4VrGV6VNrbadWjOHxclerYSGQ9n12VzC8O345mzW
	 aftxt1/bLzlY4pXdk63dwxFEUf1wb5hADrrxLF88PuFcE1J5qV80KWrHNC8k5Ba6CMzWO
	 T/TaP84hMXDU2dzsIn7CwFdqXNGaApebGvuf+KFfmQCcVXwvvFZNuhCIO8stV1Jlv4lGE
	 /or1re2NlBCH27kwKekLbcgkCVU5T9Y+Zddd3KME1ihKiOdCOqfPsFl8cMvtFNGXuXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796868723;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=rvy3t0LuDW8AdXrz+wW/j9G4WLqeIwQ2CHEUeUOtVl51eaCyKMA0xRAK0J+uT+268S1q
	 RaAMVRinC3T5923t4PPzH9LSbYwtaJs1fz8Sbn1lAys/sw0VAUrTtImHjERJuAEUU02wK
	 aT/sXK3knQQToOuRsFjJRSOxwJ/AjSbZ0p1wcjgQDRN60etl121Oz5kdXvNWgJ1Toj6YS
	 mRYI/3RymlHqDPOhDKP6iqohWKQMdbqjDlyDSunf/qSeqShzJUM/ncFleXFarfi+hLRhO
	 sR7J1aLO6MQnx6BaH0lFT1pCrU0LGjJIGCQ9FNShTmcKrucn87+vVIaPmtbPt45JCuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=luvsG1pN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE8C4606A31A;
	Thu, 10 Dec 2026 02:12:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=luvsG1pN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E865F1F00936;
	Thu, 10 Dec 2026 02:12:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796868723;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=luvsG1pNewnMM5vEgN5+nKcpbZqLc4a3Sz+xDfvdsJuzLEDkzKJ18iHrEDDuIJ+Zc
	 nS9RhLIoirnHpCdEgceMx5TwhXk4ed52R86uKlf3jXsl4r/RxN8PxUCJUXhy3aljwm
	 imsX4SgVdN8LJVDxJoPZbNZmD4EJJlFsqOg17PPWqCnwAvBvH3PZNitjmmyjz4KMGh
	 ZH0UR+LjadthfRAxpqTi4Mum5hrgQzgkthrNDv1tWGGE/C/DbXykEpIdn9TFtjBh2a
	 KsUOiAS09dk25F2l+6aZVz5v2EP1U3HysRpFyxD9/O7ddwp4MqWLo7usrIUjH7wx12
	 tTXqbUMGBszfg==
From: netdev-bot+sinfo@kernel.org
To: javen <javen_xu@realsil.com.cn>
Cc: hkallweit1@gmail.com, nic_swsd@realtek.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
 horms@kernel.org, netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v1] r8169: use new Tx descriptor format for TSO
 on RTL8127A
Date: Thu, 10 Dec 2026 02:12:02 +0000
Message-ID: <179686872246.3307.6910801047594673669@kernel.org>
In-Reply-To: <20261210020726.607-1-javen_xu@realsil.com.cn>
References: <20261210020726.607-1-javen_xu@realsil.com.cn>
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
