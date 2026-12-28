Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.38.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798474661;
	b=FZdvPkI8ViXHDyuXhdTw23jigRSm6r3YOXb7MkjOPRy9OQ5RwHZnSL9MqbWdeM5oYsr7
	 vGe03rGqsPDfl8rP0Fnayb8iJCt31nBQXzMvmfRv4TLsuiR1Y0//DqrzrGZNqme2cwPet
	 d5UuzLaWsCqcMJ82g8eLpdE1719iqP/ehEw3T/+kSyUyjOLler5vgrKyUgD0luevrrwSP
	 sMRRuu9yTx5xYuhzvGJJI+FsHnuRthkAxWi8R49NNNI3I/LugmjQkvIh/0em2ZPp17Jtp
	 IVyLVznGrBu9p+J/N29GPyVWSaAQWpuD3mbyHqfq5Jk0Hj8vwbW/wbV1SFqrEvEHkSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798474661;
	h=DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version:X-malware-bazaar;
	bh=aBNb7P9AgrM3UGPoFDUoOQmjW2xa9949SWsfcCMoJHQ=;
	b=vUZj7RvUvf6EnPiiDCklw4lwIJLSKTSy/kExG9oYL4sFwhUrSQK0TTd4tcG5kdx2HXqG
	 2r6gJrU79NB1kXgwgHUpQSYr+9Um0pQ9hKbboo2mHsNCb2FqSdmSxgVB22GIdGhQQyIE8
	 /EIN+BeWjpUgHFLwmI7lblPdeTk3Ok1a4O8RLB9LLsn1FryHICC06Jr3z+IXXAZgb3nAI
	 FvkuUDT4kX4q0jG9rHyvv2wtL+rBSAEe1xo8KYtTcNZ7sZzjys1iT4PM8JjBmcF1R3REu
	 tnolMMrgFEaqUAeXY1WOMxziOEp7DZCJuF1ar9reeLYkinFwDFQsEMInokGvRCV8erA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=permerror header.from=sipsolutions.net;
	spf=pass smtp.mailfrom=sipsolutions.net;
	dkim=pass header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=LxCPzM54;
	arc=none smtp.remote-ip=168.119.38.16
Received: from sipsolutions.net (s3.sipsolutions.net [168.119.38.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBB0B606A31F;
	Mon, 28 Dec 2026 16:17:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=permerror header.from=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=LxCPzM54
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=MIME-Version:Content-Transfer-Encoding:
	Content-Type:References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-To:
	Resent-Cc:Resent-Message-ID; bh=aBNb7P9AgrM3UGPoFDUoOQmjW2xa9949SWsfcCMoJHQ=;
	t=1798474660; x=1799684260; b=LxCPzM54BJgzk2o9bJOdjua3W+5sppcUm3gfQ9Ei83H83FO
	BWc6oG2TVqOvfdJWSnFmkv0/NZht/9MnWSO9PluEFQwxhDfe+gHolC2axz1bbtCCuNv5dqb7XD76i
	kTujWbBtE5gA0JTT76FIU4L957l2lhXAV70cjN088oySLoakfl5X6miCpcLXjtOlrVVXa1b1upq3I
	burtPSzu13tWTRvcwREwP+f9aBTgl2JdWjDVCm0vKMUuRtNcz/bSQ7voqcF+GDs70xxTF/WiaIWQK
	CtszUdXAN6StX/AFJt89cG6BXfPvuK8gZFXxy1k9YurLbYW95EPz5TnfGSa3tpNw==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <johannes@sipsolutions.net>)
	id 1xiDPm-0000000DNE6-121x;
	Mon, 28 Dec 2026 17:17:38 +0100
Message-ID: <eab9319d37bad32d6b3d0e07258d378284b1f46d.camel@sipsolutions.net>
Subject: Re: [PATCH wireless] wifi: brcmsmac: fix shift-out-of-bounds in
 wlc_phy_compute_dB()
From: Johannes Berg <johannes@sipsolutions.net>
To: Arend van Spriel <arend.vanspriel@broadcom.com>, Yogesh Gaur
	 <yogeshgaur.83@gmail.com>
Cc: linux-wireless@vger.kernel.org, brcm80211@lists.linux.dev, 
	linux-kernel@vger.kernel.org, brcm80211-dev-list.pdl@broadcom.com
Date: Mon, 28 Dec 2026 17:17:37 +0100
In-Reply-To: <1a2bd6af4a8.2873.9b12b7fc0a3841636cfb5e919b41b954@broadcom.com> (sfid-20261228_171041_314007_D4BA3EE2)
References: <20261208125930.2171-1-yogeshgaur.83@gmail.com>
	 <20261218195020.1911671-1-arend.vanspriel@broadcom.com>
	 <CAG6enPzWO06vZBPaExG+Vtuu=--+QHFZ8huBYu-2-E-oGyyR+Q@mail.gmail.com>
	 (sfid-20261221_050122_600170_D3BFA0F5) <bfd682c9d50cc17cdabc1b2251a27a10dff751a3.camel@sipsolutions.net>
	 <1a2bd6af4a8.2873.9b12b7fc0a3841636cfb5e919b41b954@broadcom.com>
	 (sfid-20261228_171041_314007_D4BA3EE2)
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-malware-bazaar: not-scanned

On Mon, 2026-12-28 at 17:10 +0100, Arend van Spriel wrote:
> Op 28 december 2026 14:14:48 schreef Johannes Berg <johannes@sipsolutions=
.net>:
>=20
> > Hi Arend,
> >=20
> > > > This long-standing issue should target wireless-next rather than wi=
reless.
> >=20
> > > Johannes, could you please take this via wireless-next. Thanks.
> >=20
> > Until we decide that it's OK to let LLMs apply patches unsupervised,
> > this really doesn't work any more, it still means I have to read and
> > review every patch thread related to the Broadcom drivers.
>=20
> Right. So do I.

Sure, but we end up doing it twice :)

> I guess that could be arranged. Does it matter where my git tree resides.=
=20
> We used to have a Broadcom group account on github. Would that be ok?

Sure, that's fine.

> What are the requirements for sending pull requests?

Not really all that much: have a (ideally signed) tag summarising the
changes (so I can further summarise for PR to net), and don't defer to
the last minute before release :)

Check out the 'git log --merges --author=3Djohannes' in wireless/-next, I
guess.

Thanks!

johannes
