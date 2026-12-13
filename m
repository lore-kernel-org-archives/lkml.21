Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797140878;
	b=j7QNDyzb87d3329lUfED7xPXvdrRYkPWASumIZTzP4T4gwLtVDE89W59muvG7h14KDKu
	 gxtQlVW61+/bgYa+OdV5bCH6ONNs7CgG4TVe06yTubaXo5/ktON3MLw1LoaFG+5Sf7qwQ
	 9NudkHBNdW31a2jh8cwcQlfOtDDPmWtjejYM171hWcsTcOv96I1b5nZ5uWrVAzTMqzv1r
	 BFy8XSRz+A/s6w5wPeA4LGD9TLVpUbBpn1vP5NeBzvA1ugYSf//5kc7LLTa0nOBXppSmH
	 Vay936qNnJxy8gzCMT81Cr1SchON4l+Kj7hxpy7YXIu71yCOMy7u3VOw7QluuXpEqwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797140878;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=pt7QfiG8RgPAlaVka4ct2NYkbryaSlVKlIdw05wtLAE=;
	b=0b48PZxv5wu9231mKeR10jyMqPVQ38u/K62Oo/y2rRXZBWmcNV+b9b0e/wnD3uS+kVeL
	 4F77i5qWlfX/BM3lDcEm2GMS7oLEL1/dLOHYuA0yepYbpgQj69H6jm1VXjYg+bi8LOg6u
	 AtrIjoI1C2fJbQu2BOGn3Yz4ruFBGC4ZC0zfJ0NDlzCXu2SXo169ue7wTNY0Xc4lreI95
	 hfJ3+mV5UPumuArDNFBeJeARbq0hq5xo2fM7bB1a51XVmNmNw13heo9zvHhdgOQGH+1GG
	 l1eURVYIMrXrlHETvPMuyof8r2tmF9H+rQ7pcKRVPHNh5iR0KVniHkQeNteDTPmyv2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=onurozkan.dev;
	spf=pass smtp.mailfrom=onurozkan.dev;
	dkim=pass header.d=onurozkan.dev header.i=@onurozkan.dev header.a=rsa-sha256 header.s=protonmail2 header.b="AzvjcB/L";
	arc=none smtp.remote-ip=185.70.43.172
Received: from mail-43172.protonmail.ch (mail-43172.protonmail.ch [185.70.43.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B8DD606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 05:47:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B8DD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=onurozkan.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=onurozkan.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=onurozkan.dev header.i=@onurozkan.dev header.a=rsa-sha256 header.s=protonmail2 header.b=AzvjcB/L
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=onurozkan.dev;
	s=protonmail2; t=1797140874; x=1797400074;
	bh=pt7QfiG8RgPAlaVka4ct2NYkbryaSlVKlIdw05wtLAE=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:From:To:
	 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=AzvjcB/L8xBLeMSSsEhaCGKZTezWxcs7IG/7GBAEHMtQkfjCz8QsRTlT6b0fmQ/LT
	 K9sFErRbyA5hNje0/LCzbQowJTUMJyKoi49pyiRNR5/iX+QiK+8GDGZAoRTk342KCC
	 bDGk49GQil282AlbR2vWIhg9GVUdtXrUuK98fXbeSg0Qac5qUDBgOIReDdO6279YD3
	 mOSvXwWsCxAwTxpMKHMLZZ+f71eVIUco2mTPCcwSVd2hEpTGrM/SSr5KXFoT3kI1Qk
	 CYq9Wwb2EhfgkA3CvmhllsJN928itDKJfAU9QxX69g3Kqn1O+ICW0irh+oDrRDO+YO
	 2oDohj003Pf4A==
X-Pm-Submission-Id: 4jnC5J5WRZz2ScNr
From: =?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>
To: Danilo Krummrich <dakr@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	aliceryhl@google.com,
	daniel.almeida@collabora.com,
	airlied@gmail.com,
	simona@ffwll.ch,
	ojeda@kernel.org,
	boqun@kernel.org,
	gary@garyguo.net,
	bjorn3_gh@protonmail.com,
	lossin@kernel.org,
	a.hindborg@kernel.org,
	tmgross@umich.edu,
	boris.brezillon@collabora.com
Subject: Re: [PATCH v10 1/2] drm/tyr: add GPU reset infrastructure
Date: Sun, 13 Dec 2026 08:47:45 +0300
Message-ID: <20261213054747.54690-1-work@onurozkan.dev>
X-Mailer: git-send-email 2.51.2
In-Reply-To: <7b006d3b-29eb-4bf3-8bd5-f86fae07a79f@kernel.org>
References: <cover.1797054767.git.work@onurozkan.dev> <10208302f3dc352f4132bcf040d1c0d7c637412d.1797054767.git.work@onurozkan.dev> <7b006d3b-29eb-4bf3-8bd5-f86fae07a79f@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Sat, 12 Dec 2026 16:03:26 +0100=0D
Danilo Krummrich <dakr@kernel.org> wrote:=0D
=0D
> On 12/12/26 7:33 AM, Onur =C3=96zkan wrote:=0D
> >  pub(crate) type IoMem<'a> =3D kernel::io::mem::IoMem<'a, SZ_2M>;=0D
> > @@ -70,6 +65,12 @@ pub(crate) struct TyrDrmRegistrationData<'drm> {=0D
> >      /// Parent platform device.=0D
> >      pub(crate) pdev: &'drm platform::Device<Bound>,=0D
> >  =0D
> > +    // `ResetHandle::drop()` drains queued/running works and this must=
 happen=0D
> > +    // before clocks/regulators are dropped. So keep this field before=
 them to=0D
> > +    // ensure the correct drop order.=0D
> > +    #[pin]=0D
> > +    pub(crate) reset: reset::ResetHandle<'drm>,=0D
> > +=0D
> >      /// Firmware sections.=0D
> >      #[pin]=0D
> >      #[uses('mmu: invariant)]=0D
> > @@ -87,29 +88,12 @@ pub(crate) struct TyrDrmRegistrationData<'drm> {=0D
> >      regulators: Mutex<Regulators>,=0D
> >  =0D
> >      /// GPU MMIO register mapping.=0D
> > -    pub(crate) iomem: IoMem<'drm>,=0D
> > +    pub(crate) iomem: Arc<IoMem<'drm>>,=0D
> =0D
> Why? ResetHandle is pinned in the same struct, please use a borrow instea=
d.=0D
=0D
I carried that from the old layout while rebasing. Good catch, thanks.=0D
