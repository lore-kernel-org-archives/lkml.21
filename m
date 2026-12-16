Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413162;
	b=iDZTY4mE33f1IL6o4qZPbWSjoXjY/AQnr3rXhXB+y27O1CprkQpgVyeGQDLF2ao21/xB
	 qfgik8nMSNWrY6rD1014NcNqcNB+sMiyCe09n6NSxdaoDxeW+UZdx1Ludx7Q9DTXuEKyG
	 3MmumGRDlgYzfIZBfuCpJbz4xFCIeSxmEkPBSLpk3uorPXRhNp6IuSz3mVKU1y5JR/au0
	 7KcUguLTFmkQllFbPhRRmsQ2s6QbP9ilWROmXkKrEeyV/aZo4A6tYVmkNUCSjmlxje2Hf
	 3CaDEZ0SyTiapFQXnyBppoS0GqipgxD/Uz6vhchAhXqEBEkh+6lkXSSVqLivF0Kyasg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413162;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=9vL2JUyBBLPlq6NBl2rWF6QfljiIdDRTrwLssKseeFA=;
	b=UZ2ovCWgbeT8LHcRVTtiVisV0bfN/sIiJu1kVmg+v5aA6fiHZ37g3t1SdtED9otS2Ozf
	 K9nlz80v1WvBtwPCzobm6nbRqEoBDUf9WvR72Qsyu7d/MMuqClCeGntWGORzmFsRE8L42
	 4CM4JywFJvxVCqUm5FBrRlW8nhltot+4hiTw1pcNg3dXEOrDe1CXiL4fssvL4LJMecvcD
	 sFNkcPMkwSRVuAlUp01Ko5tbDJSPZ+hVF5MbBIGU8OYEnJaxxlv9M6HHvNubmpSdl3kHU
	 NyjCOcxh4VqON2cqTftb2ytqnkA+l7QWEhdhONaiH61WudWAYRpd1xM1myxBjG2N7OA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IDs9gDWo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39125606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:26:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IDs9gDWo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 15A7B1F01566
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:26:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797413162;
	bh=9vL2JUyBBLPlq6NBl2rWF6QfljiIdDRTrwLssKseeFA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=IDs9gDWomcNaZR3N8gCGs+HCRJ5h1k392E2+uFvRHlbfM8wS9K8EH+Kfscqz64pB1
	 N7rWqTmrWch37pbfVo6z9+hpNvE82FnBZ5n4Wwzi0YrOSbfwis89AEaRQtGpj2Ks0M
	 qz+nXFAe/iJuYM1lr8qKilMyHoAFLxto5xl/jSPeFyniVpKJqAkwE1P5P7eoY1xYg0
	 Dvsc4aW5QFruGBZCw+wECaB6nbws5t3E1IH5B6QoY7r7cZL5DpgRPm0W6fNxceE3/r
	 5rDDZFK6I0MEyqDbK3QRc1E6sErdFa/P3KZYDFW+1pV3cyVHsIbFmqSr+ANyOrBIPV
	 E/gzbY7kU1s3A==
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3ae5ab4fcdcso17091711fa.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:26:02 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHEJ+0oLFdICkvV6xtK5gXktsH8mi3bX/kMI2/ngoGA/TH6MeosQ2+4NLPh8phlXtRT5hK86EMgwxGeuAw=@vger.kernel.org
X-Gm-Message-State: AB4q+uF+fhnJEs2naa0N4S8xiX5M2QgjFLZ4tMwEktMs+H1gaXZTK1Ep
	d/cw3/OydHb/wDK1NTLEMNWqj4y4PNdjtnEA31g4TUVqP0w6QH7sz0+VWRdZj5ZRQrCo8Rfr/vN
	mdlIu7hCpOAxiTTqRDq3Dc+1ga/8muC4=
X-Received: by 2002:a05:6512:4012:b0:5c5:4fe7:f474 with SMTP id
 2adb3069b0e04-5c54ff73852mr311621e87.26.1797413160859; Wed, 16 Dec 2026
 01:26:00 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215163318.2861664-4-conor@kernel.org>
In-Reply-To: <20261215163318.2861664-4-conor@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Wed, 16 Dec 2026 10:25:48 +0100
X-Gmail-Original-Message-ID: <CAD++jL=c999Cfb06FwXLZaq80e809JyrpTHO4J0niAoxRFRdhA@mail.gmail.com>
X-Gm-Features: Aa3M54razXj_3JeM73YNwMOI2y4_pRCPL9VxjoybFwPwkY3CcpmdyZivoqj_xYk
Message-ID: <CAD++jL=c999Cfb06FwXLZaq80e809JyrpTHO4J0niAoxRFRdhA@mail.gmail.com>
Subject: Re: [PATCH v2 0/2] pinctrl: mpfs-mssio follow ups
To: Conor Dooley <conor@kernel.org>
Cc: Conor Dooley <conor.dooley@microchip.com>, Jamie.Gibbons@microchip.com, 
	Valentina Fernandez <valentina.fernandezalanis@microchip.com>, 
	Daire McNamara <daire.mcnamara@microchip.com>, linux-riscv@lists.infradead.org, 
	linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 5:33=E2=80=AFPM Conor Dooley <conor@kernel.org> wro=
te:

> Some stuff pointed out by Sashiko on my recent fixes wasn't worth
> dealing with (IMO) but these two are.

Patches applied, thanks Conor!

Yours,
Linus Walleij
