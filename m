Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797496998;
	b=0vn21xBHi27BzMG4OtjaGRAoj9Ue/B53tnuqdQCc52cSuUapkMgrBq//V/JcqA1iwrNk
	 4tGgjAWZrKr/BgOmBRuBGojsJhld3ogXpbJ+WoB3NFYRJshiwcj9F5L7+wYDPDexUHcSc
	 BaWWrm5hRwsBlXHLH0tygmPcriV06fhh2bEHULaYjzhiaxWsfucJDjNBAqhdpatw3q/Mw
	 oikLiNFesgV/ONQ7+i7Bvxkg8oDaprJr5lSyykilpT923NyLv8MfQA5UYT/L31GKg6iJn
	 VN49BL6jFXrCvzKGoOCCEqBAzicbqvWfEaXL1gsmtGM2RNT5p9W56noW0TK1cfUPKAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797496998;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=fXMMWtSrhiT3m72bNE+Rz6XIxxeisMvZ2RhRXTm8c2x1o6BNEv1m4ihXnGD1pjYx+cQf
	 fJr7jUurQMkUQ3JT7DEHVw2Jt1c7mlPH9fLAaaoWwzt/m+6rWrXaF1j6ic8zu77/W5sLf
	 MMaTLvcfeIX2DiTnREIRg50z1rgT06O73jMJVvAsYezEhDLDU/D6HN6rOpJQi2ka4H4pu
	 9U+RptwydN7YkbMajvQ1clx0uYHEgcJFTACcIi4I0GDDyFiDYN75blnlaMyRH1sTvaMBT
	 ZQW/ONER1ZWj2KCg6gvF/sGUVIdPxSGBKZU4i8Po8jvsJ/TLbE3sMVP8jYjQfa0Suwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gkoKYDem;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FBFD606A68B;
	Thu, 17 Dec 2026 08:43:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gkoKYDem
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 630621F00936;
	Thu, 17 Dec 2026 08:43:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797496997;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gkoKYDem/LfAle0Fj1KnM645dMGwGpzLGydHjHjmpvj42MNR12HD95xl5o1JofS2F
	 aLCwln1sc3C3BMqQxmLt8e2O/F0oNlSw+nsLiCM3O+HI3k85OKiMXD2qaZBo9ROqUn
	 1KrviLPug+wKSdl4O+83xLlKdCTafFrCoeEFAp6z7xsuPU6UFw68v9NbBM7A2nY3E5
	 WM43A0LdEhtUjyCpNyJ2iF+Djlk14N+zAxBzOHBbpeIuLHRq9EUZ0X/eWwP2yr2P+j
	 gRyVLipuEjsGqXfW/unWKjya0vu6e7cvV3CYxlpjil2pnYXO0DItqHWCxmLludkgJE
	 W/mDiRRDErZ1A==
From: netdev-bot+sinfo@kernel.org
To: Bin Luo <luob87709@gmail.com>
Cc: Jay Vosburgh <jv@jvosburgh.net>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] bonding: fix 3ad UAF and resource leaks in
 bond_enslave() error path
Date: Thu, 17 Dec 2026 08:43:16 +0000
Message-ID: <179749699693.3303.18222162831486039855@kernel.org>
In-Reply-To: <20261217084052.499-1-luob87709@gmail.com>
References: <20261217084052.499-1-luob87709@gmail.com>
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

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
