Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797780264;
	b=Fv+VyJrqvPh9cAwBT5AVyafTradPIT/tJ2uqIoOoS4b6asqc5qxktvrfptiUvIwNTYg5
	 +Qpmi2kr5ccTxY5dYU51fe097dhYMaoar+ZAySXwi2B31TodYLGNwo3+eYGUs9Y9VYX8q
	 wIwyLLvN1/gasLy8zcs07UGZok8m4VH2o+M6UJOarF9z3kzUh2oocK+jso6Qy8u+cF1l5
	 I8ehMpvmhYUCJX/eDbH7C68GmkgH7BlPDFMPOkgNCxEvHKMRC+oSQZ51fdn3Mu/qf2Efa
	 Qc8AU4BUrBjt2NzmlJBNM5+HC1WoQtIziT20GGK7da1bNWTRfX2KjKdvQLZeSLQoGCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797780264;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=TriOyPpNg15wGGjaiEFF+YnSdMpm49haIOe5D75ytNE=;
	b=TrDGyr4gkwXGx1P7Cz1FYXCqx3iXi7hJfrpf8hJ0u51k8Hqn635ZeLJjQDjAsRMtk/1c
	 DyhFkIV6F/+rbEvsJ1zEDF0zf1ZvdAHt5H2z91pxW8Clen4aYyiCcLA6L17D6S8cdyME9
	 /nbh1DKhZMCBUOPFxYJbW5CN9nzp9HgbHk9XU6lmIM+ZjMMesS2h+S2JNQyrI4pYO6j+S
	 fnUpBoXOf0k/feJp/RRfR34Y5qq1ZLXOhjrTjPpuixn707I6nezkFxxoOmtWsaBYe/Ca1
	 2i0HJvWPVsr0DSt2B/kJPWKnaM+Vds5yoMqPP548A5tBDMnVhcCK5WGc6MzcqczaxBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=VBbBP5if;
	arc=none smtp.remote-ip=109.224.244.116
Received: from mail-244116.protonmail.ch (unknown [109.224.244.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3D58606A31A;
	Sun, 20 Dec 2026 15:24:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3D58606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=VBbBP5if
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797780262; x=1798039462;
	bh=TriOyPpNg15wGGjaiEFF+YnSdMpm49haIOe5D75ytNE=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=VBbBP5ifZwy/KLKFenst5QsUdl4114EXSHC6u3C7fUZVZnrvIYZXqaN1vm6WteOFg
	 fz1B1z3bFuO4zyUR0GpgFNe3OUhSjb0hqQ+F6HVT90XLSxGCZ3GM1yQXDKEcbpsIXd
	 26vN5C7zGC3/eP4PJ0R6oucJTSoo1D/CowwvafI6Oil66kKL/XH2Yqan+HiWeDY/xE
	 AKVLSNMiGgRS+IP6tuKojvV4BlQ5ARrc+pJBotsOGkM1higjMJJUWLvQmlAXrhSBFM
	 3iEr6ZIfOIU6dGV+G83pb/WVev/EPgJlHRQ9khXmWo3Y35ApYaxaLMfhAMyojzv3pR
	 j0pREi42xbjiw==
Date: Sun, 20 Dec 2026 15:24:14 +0000
To: Jonathan Cameron <jic23@kernel.org>
From: Roman Vivchar <rva333@protonmail.com>
Cc: Roman Vivchar via B4 Relay <devnull+rva333.protonmail.com@kernel.org>, David Lechner <dlechner@baylibre.com>, =?utf-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Zhiyong Tao <zhiyong.tao@mediatek.com>, linux-iio@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
Subject: Re: [PATCH 3/4] iio: adc: mt6577_auxadc: convert driver to modern APIs
Message-ID: <Biipqfs19eKDlLpQe4s04uCltEVR0mt8w7GH4qoFKiE_2dGoxUWCcOPgPgyD_JKYcphoReUy97Prla6bsQHjrHZmgw0Oy8gsOt27Z-gqDbg=@protonmail.com>
In-Reply-To: <20261220151525.30f92d68@jic23-hlaptop>
References: <20261219-6768-adc-v1-0-6f05e5eb6d37@protonmail.com> <20261219-6768-adc-v1-3-6f05e5eb6d37@protonmail.com> <20261220151525.30f92d68@jic23-hlaptop>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: ee7bee1ded15fb135bd093757a4c72a67f099191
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

Hi Jonathan,

On Sunday, December 20th, 2026 at 5:15 PM, Jonathan Cameron <jic23@kernel.o=
rg> wrote:

> On Sat, 19 Dec 2026 17:04:59 +0200
> Roman Vivchar via B4 Relay <devnull+rva333.protonmail.com@kernel.org> wro=
te:
>=20
> > From: Roman Vivchar <rva333@protonmail.com>
> >
> > This driver already partially uses devm_* APIs, except the mutex, which
> > is initialized with mutex_init() and never destroyed. Replace it with
> > devm_mutex_init for additional debugging features. Also replace manual
> > locking with guard() macro to get rid of goto and return error in-place=
.
> > Finally, replace &pdev->dev boilerplate with local 'dev' variable.
> >
> > Signed-off-by: Roman Vivchar <rva333@protonmail.com>
>=20
> There seem to be several different types of change in here.
> Generally for that we would break them up into individual patches with
> one per type of change.
>
> Here that would be one for the guard() usage + refactoring that enables
> and one for the local variable dev.  Fine to role the devm_mutex_init()
> into that second one to reduce churn.

This driver looks pretty small to split refactoring. If you prefer
separate patches anyway, I'll split this into (1) guard() and
(2) devm_mutex_init() + dev variable.

Best regards,
Roman
