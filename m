Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=82.195.75.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829684;
	b=Qn4+D/VRPnu880i2xcmJ/XJH4XPuAQGiq+RbH4EfQa6ke8p/T+kPOHTew0P2Ctn9mROs
	 7bbOM2roSfPkbIVvvcTugvlVAVJZgsDPQ/MbVLFzZgC6g5pZTvQQnVL3smiA3dXsF7Yf1
	 Mxks6Nxmo3Deh64F1BmYZjHb1+fzHCwYi+vUDV0PSgrPN4dUKKfJ3nPOjx6ahzAPP/WII
	 kAjd8pkBkOEERusDxpII0YvKo8wSSlPrxLmC+q1IT2AR0FqtP+Rc2kwxSDwoM7mFI3tcG
	 q2VEeT1QcXOD5LFlgw/De7B5N0DWssPuKyDF/ffDzFR9Yy+EKr7jk4CHo9N+txueuLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829684;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Debian-User;
	bh=cIla6+jMBgkC/NiS3cm+6cn/HmvK8B90By1ZADM03Qg=;
	b=0FI6BZqMtZkapKbzSsMEQ4m9wsDN1bf2alo8gH8Rcav5wOSvExy3xSlv9GN7+QTGlMgK
	 oCVp6O+N+sfKdbwo2yqfIuEJWClExQerZMmeHQB9Jh/rVOlIbsiNZqv07aNI+/6hKlkaC
	 lxx3C/Z7KR/ylkW/by9FuOg7M/EMxnm6rQgeri/48T4mwr7xSDpXh18wlTnEjETfRuumh
	 +i5s8BHzswmCOruH4r1HeXE+x7B5Ed3nRpleY9E28oYawdE010uvXs+Dkf1Db0utDuUSL
	 HX8SBYGDwiQP+6d5sc8HqDcbMmtrj6uit8dX7LPckexCMr9dCTohgGCI050utTyMsbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=debian.org;
	spf=pass smtp.mailfrom=debian.org;
	dkim=pass header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=d6nipS9R;
	arc=none smtp.remote-ip=82.195.75.108
Received: from stravinsky.debian.org (stravinsky.debian.org [82.195.75.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0956606A338;
	Wed,  9 Dec 2026 15:21:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0956606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=debian.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=d6nipS9R
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=cIla6+jMBgkC/NiS3cm+6cn/HmvK8B90By1ZADM03Qg=; b=d6nipS9R+a3/LE0Wp3HuTSqNqS
	MTj1GvfPStUP/r4ygclY7EMU3RR4yPii7HmAQxmDMDkNLoJWR1a2yv3Fh/ev2hcWvxF1/Ian9u+jH
	ULBEHTWot0LfCROWG4IdjiVkTVVWSTLdRCBRdn5XmKBs2qPTEawKsNbWgIHKQ8VF9pih4nbtlHEHp
	GPyn4UAFvOJkM4c9cxCs4MslJbtFaGHSzARQTNK6nk3jn7Mdro4FLCzLfPY/72pomRWd2orJGEnJc
	hrhsMNkNk5HkLF4kwRly/V7AgrP4cBsA05G64iVVXzV5S4VISKohNNTukUvMkRNRsmk5IBGyjzAxR
	4KMIymxg==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <emfox@debian.org>)
	id 1xbJTp-00793r-0q;
	Wed, 09 Dec 2026 15:21:17 +0000
From: Emfox Zhou <emfox@debian.org>
To: daniel@thingy.jp
Cc: arnd@arndb.de,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	krzk+dt@kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	robh@kernel.org,
	romain.perier@gmail.com
Subject: Re: [PATCH 0/4] arm64: mstar: add the M7642 SoC and the FFALCON 65S535D Pro
Date: Wed,  9 Dec 2026 23:21:05 +0800
Message-ID: <20261209152105.8-1-emfox@debian.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <CAFr9PXng9w7uwU7ZA6Aff+2mGsfU=WmSn_sZOVLrRpWzctvfgw@mail.gmail.com>
References: <CAFr9PXng9w7uwU7ZA6Aff+2mGsfU=WmSn_sZOVLrRpWzctvfgw@mail.gmail.com>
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
X-Debian-User: emfox

Hi Daniel,

On the IP question: they are not the same block nor a variant of it -- I do
not think a driver could be made to match with small changes -- but they are
clearly the same series, and a lot of the behaviour carries over, so your
drivers are a very useful reference for the M7642 side.  I would be glad to
help with the cleanup and maintenance of that pile of commits, but I have no
hardware to actually verify anything on, so for now I am of limited use
there.

On ethernet: I had a first look and did not find anything flushing the DMA
path, so that may well be exactly what is missing.  I will dig into it
slowly.  Thanks for the pointer.

Best regards,
Emfox
