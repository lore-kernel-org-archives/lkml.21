Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796137926;
	b=Onz4STA/IAhyhuGfpCXCtDi2alfdTp3eWNWpVR6Qt3rinNjYLmIEMeLDFVYoD9NbKUB6
	 Wf5s3whUwZMmYXfMMXjhtzwk0coHzU5O4TuMF3cZkBJ4/GlDDQGNWPn5w/szkEqmWZ2o8
	 pJLOVst9qWQYJBXJU87S8l5+ljEnG7r/m++/68h+DB/Z420vFlGuFYzHo7ooPlOIMYK8D
	 u1QFwmOmQaI4XyONGQ7bVq6/T5AGzOiJ2+I7fy4cLRos0bSX2BuiEsW7WM4tv/PoAn1PS
	 kjPrZHL/qqs7XnKTDGLgj1qJo0rwZ0BbUgd+csMrmeekvqFvFJkGVrLcJVM2KkOt25Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796137926;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=5lRJIXJGEGQVwmJzMWdlAuz5SUFboJ/e5Ftuy1HPPeU=;
	b=ovUmgKmSea5OtxELLX12asyiTnQdMBNGPikrL2E1JxL+IzBei2poIt1ByiohAIC2pNu5
	 hPaNhUYKN6BxeLqKz9A3TFHkcz93ajg7fyX15w31oCc5MjWnpl9mp/RwO3CuYBxIRgfgZ
	 PmquuADxbk+fkUwXbN31yGC5cP3xzVRJtQBD378icsS6k5n75PXjY049qhoGdYShMRMj5
	 OzOowolB/GWIv2/2h4UP9ZCsQaIi9IqncDgazhG1oJIPZ7Am4u3n0zTKsWBtvoaQ503ja
	 XellSQisHlfK6aVBg5guDnddN+Q15TuFMjL1J8s+W5j4GyvcMtKx1knKpR17pRfAVTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=ZD5WV2R2;
	arc=none smtp.remote-ip=185.70.43.19
Received: from mail-4319.protonmail.ch (mail-4319.protonmail.ch [185.70.43.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEAA2606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 15:12:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEAA2606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=ZD5WV2R2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1796137923; x=1796397123;
	bh=5lRJIXJGEGQVwmJzMWdlAuz5SUFboJ/e5Ftuy1HPPeU=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=ZD5WV2R2I3x7WamIWFktPJmzoPRskUyx2B1qOk/WRooKQ9T8cOabIk8dZ7ByHp1uU
	 Wck6v5m6tE2hb6ITugl/ZW9j8c0NqQgiZ6kFEvQS380OmEPxWOSePOMOywIT+1i/vL
	 v3Ue0JjI7vPBqwv8cPZhfzIvnN18RzUUcxNpgxIDdki3y3vTeEfxeHm9AsxoMFnobs
	 Kx1a2uxtRkwLVNkF56eHn572KYQEv3E/ZkSjrVp7B1nDDfCC3I9XmFHzdJbaONfKGO
	 +3B7OKO6RW1waHWqBoyilxdstmnryVoH+Dxf1e/tAb3I+qrwaKb2icqwjyvY0hE80A
	 dSYqKOlZyXPtg==
Date: Tue, 01 Dec 2026 15:11:59 +0000
To: Luka Gejak <luka.gejak@linux.dev>
From: Ahmet Zeren <niko3x@proton.me>
Cc: Ping-Ke Shih <pkshih@realtek.com>, linux-wireless@vger.kernel.org, Bitterblue Smith <rtl8821cerfe2@gmail.com>, Martin <martin@rfdeck.de>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFT rtw-next v3 2/2] wifi: rtw88: honour the retry count and NO_ACK of injected frames
Message-ID: <d7YfQC1QaUx2bBXEMuyjSm5n_nXLotvsVgnM3lEOntwQX5NWu3ud6RuyfWXkNkCwl1c8d0Pf0KLSAhoi4hOEI5EK5viJT2-D6fjEV_CGh20=@proton.me>
In-Reply-To: <179610495596.388673.17226481768635307690.rtw88-v3-reply-2@linux.dev>
References: <20261130-b4-rtw88-inject-v3-0-d79a5bd7f7b5@proton.me> <20261130-b4-rtw88-inject-v3-2-d79a5bd7f7b5@proton.me> <179610495596.388673.17226481768635307690.rtw88-v3-reply-2@linux.dev>
Feedback-ID: 201311995:user:proton
X-Pm-Message-ID: 5ca151f12cecdb7a712c698353fb427c337b1abb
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

Hi Luka,

> As far as I can see, this reports a NO_ACK frame as sent on retry over,
> and NO_ACK also sets the retry limit to zero. Do we know whether that
> status guarantees that the data frame went out? The receiver result
> could also mean the frames went out and it couldn't decode them.

In Martin's other tests it did: injected unicast frames to an absent
address with a retry limit of 0 come back as retry over, and they
reached the receiver, at 6 Mbit/s with v2 (one copy each) and at VHT
MCS8 40 MHz with v3. The 80 MHz MCS8 case is the only one where the
receiver saw nothing, so I think it's that rate rather than the status.

Ping-Ke, can retry over be reported for a frame that was never
transmitted?

Thanks,
Ahmet



Sent with Proton Mail secure email.
