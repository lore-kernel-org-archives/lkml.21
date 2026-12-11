Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797033574;
	b=3H4a6F9+2uzFp1Q4frFBg/CrnEEWI250POMa+c1P21nyAl8iyhe3XzQN73JE6sP2CVn3
	 3Iazrhi1li459ehLBzf+8mizCjxsPOBwS2RJZLgDot+h+1JBAbALNjW8X9srtCn+dx3Cm
	 /Uvcr25eti9oGD6EtH5EsVqdBJOIy3+KaWQWyN/tJPSsCjKxXVU1Z8YZAenJVixtUNLGO
	 pK9M+aBqZNAjnZjBSd18D40JD5v67m5xrAa3sOxWf3gds4P4VNVSHqxG7QzSaSce1/0fS
	 ksJIsX3YDSj9Rh7hMyAT6X+0y8kNr6G0zqm6Lb+kZLIjG/cjvuTLAR7tXMxZZ4AYonA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797033574;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=wwI1tkdG8VQEd7kQjrVV6nASH7HOdP5DlFMwbwW4LW8=;
	b=ura4JVIpddAhzls86+4ya1az3+vRy4h8DtOHSJUDhUBowtjso1kHnJFewnsyXu/CkLP3
	 AJKBVy14O9hbLuq5EQK+ru50gsUCiPL0Jl1C6VSN7ecnr3SbqdB3gPV0amSkUVh8LrJOH
	 wb6QK/z92JBEJWhdzdoLr+NTYLBjh1CieIsI6OBotRC7Awe3j3AOffjpMJuBcggYr6dem
	 hOhQ/FwSFDNRouGwsHFL37LE/xdN5rrJIpMSTHIwwXQdp+t7fSULA1/fTVrmbi8GwZWHb
	 6d7i/djsBF6Wy96SXK1WPC53c93SIqwhwL6ZpIqDu4xCz11stTiKFaoAcuMfJ4LyQ8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=edRmvy7Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88B44606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 23:59:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=edRmvy7Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 62CB31F01563
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 23:59:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797033574;
	bh=wwI1tkdG8VQEd7kQjrVV6nASH7HOdP5DlFMwbwW4LW8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=edRmvy7QnbiWrLaU8zqJjug9ufp+5cYG7biPSCuJwttN0mrc+d2RtUFB9Xir9ESPe
	 nRHvyumEWLr8a2cDI1s4mDEssIsDRknjBUKO3agoISuQQMdmdWUFS8Hfpmcsk9hnrm
	 ZNfo0xbbKdlei+ySM+PgQ8wKXpuyZyw94U9Zaoio8jAGZbGeCb2rxAlg2S84iV7V5F
	 rSVedxqzrKTDyNTE6oAgNzdZVSRIA/A+kuYsMVpafRpN4XpsiTLSS9EfRgVbkPiZ3a
	 +ZRsZGT1LGGw4DmDKddtXVsc6tsRsDMLVksN+CTGoJNJpV37H8QraNl+E5A7u8GtwP
	 RdifCgnYS59fw==
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c5273da69b9so283109166b.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 15:59:34 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG3R93mAdFq+9xwJ8ocsh2UQUKTwFMClAztuIDWSm21fpAuhchuARR7sdvfT3fJd573rALsWVwLo1c4PdQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHUe2jfvUYIB4D2oGSwpp87Xn9mUnh6ngCIIy/TbnGV4NlRoMs7
	vOZ4261mrEHLFmUDdXS/vx753FO/kG+0OXPnJ2QkuL/J1P6ecs0Ff2iMwQnzk4DFZ/pyD0GSDmE
	KLPYV6IRX7JhnDIuremPmVJ78DZfk/8k=
X-Received: by 2002:a17:907:944e:b0:c46:8913:d89d with SMTP id
 a640c23a62f3a-c55d10f1abbmr305330366b.14.1797033573119; Fri, 11 Dec 2026
 15:59:33 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209140737.3261698-1-metze@samba.org>
In-Reply-To: <20261209140737.3261698-1-metze@samba.org>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Sat, 12 Dec 2026 08:59:20 +0900
X-Gmail-Original-Message-ID: <CAKYAXd95R2nnDcWrQbKApE8U9dz=0g4cumbkqkPSgsR3TJOWSw@mail.gmail.com>
X-Gm-Features: Aa3M54pskq4uxriCpdBbp30SRssKXrea8W4yTeBdFS18I5YOq3iYkteLawnuuSg
Message-ID: <CAKYAXd95R2nnDcWrQbKApE8U9dz=0g4cumbkqkPSgsR3TJOWSw@mail.gmail.com>
Subject: Re: [PATCH] MAINTAINERS: add the trees of the SMBDIRECT entry
To: Stefan Metzmacher <metze@samba.org>
Cc: linux-cifs@vger.kernel.org, samba-technical@lists.samba.org, 
	Paulo Alcantara <pc@manguebit.org>, Tom Talpey <tom@talpey.com>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 11:08=E2=80=AFPM Stefan Metzmacher <metze@samba.org>=
 wrote:
>
> The SMBDIRECT entry has no T: line, so neither contributors nor tools
> that pick a base tree from MAINTAINERS know which tree the patches for
> fs/smb/smbdirect/, fs/smb/client/smbdirect.* and the smbdirect headers
> go through. E.g. Sashiko only tries cifs-next and linux-next for a
> series that touches the smbdirect code next to the client.
>
> The smbdirect patches go through ksmbd-for-next, client side changes
> sometimes through cifs-next, so list both trees, ksmbd-for-next first.
>
> Cc: Namjae Jeon <linkinjeon@kernel.org>
> Cc: Paulo Alcantara <pc@manguebit.org>
> Cc: Tom Talpey <tom@talpey.com>
> Cc: linux-cifs@vger.kernel.org
> Cc: samba-technical@lists.samba.org
> Cc: linux-kernel@vger.kernel.org
> Signed-off-by: Stefan Metzmacher <metze@samba.org>
Applied it to #ksmbd-for-next.
Thanks!
