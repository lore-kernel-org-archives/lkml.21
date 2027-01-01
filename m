Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798821413;
	b=g/352MDULi3vdNPPlUy/lCwQc6UQMOKteBs2pDYve9AqztQqWIy+b4uOQSp7xJO+azQW
	 Oad2DYzUcSPEIgrDWQ7pEzPFXuIhwUMRTKsiA7GTA4AE8khoLxpNuajZJMouOFdxHuI++
	 vF3+0CQX6wcZPwvmECDyvkqjcZ6bTa0QU8i5NG1TEB89G574cJ0VsNElFOK204IUgGrIv
	 KpzC1EBwRQrb8cR6icbevN+PD/tOvclRuZkXYXoRt+8aQOaKB3dQl56Uf1d9I+vw+2BJg
	 WR4TarJIReExlLKXG8dyg8d5fsHqRCSvNBBqZVb1NdGSUx0WkNOgXxFeu618DstOphA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798821413;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=QGM56Y/AuLWHwX258MAwzJr7P1ICrB2dlbqytIjkLh0=;
	b=KYyrCdo8JArNFj4+Ecvg4O0jdAs4u1GsemGyn/oMXHEQF5kVmUtAlF5gbNiUkEQd6+tG
	 EsZ0zcFEqfkXaLdro2gR1y02YAalLF0twv8PlAWBpkyObDcywrzPSGKbJb3lpmfl1/ks4
	 iSL5WpovKQANMYIWlFKWc/tLwDEHXmnUQ2qIVAedlbmqzXPXHj7+n7Yz/nCH4Wzxl/TmK
	 sgO/I7k5mrfknP6RkaVphwrwc4XS8/hRlwwVMHWX7hbgRn+eeBfHP+GOFgxAGmIr6d1zH
	 xw9UO2HMqV9fSup5Oe34QNzhBHOySu3TdMIomtpObTJZL+pm9A332hwaDbsiyH2tb0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HqXy2jLI;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 594B9606A683
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 16:36:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 594B9606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HqXy2jLI
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4f152bd44b5so4647385f8f.1
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 08:36:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798821412; x=1799426212; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=QGM56Y/AuLWHwX258MAwzJr7P1ICrB2dlbqytIjkLh0=;
        b=HqXy2jLIjS3kDMsiqnldq8FjdxbQ4q/9xpoowrCoRK3OrMiu9q0NCvKJQddsAaJvyd
         uNDcR/IIeOFbqX2GhWJEpTddZ+5CvxHcDZAR/maNLO7ivqJRkgaeBKHBBGhPOEbqURKj
         ARHV5AezFu5OgDyTTvtuDFMq1e0Rn80SK5NgIFCppYo/PuwoJHtmIpsUjV0L30bX1bIc
         6FVExELCZUWLL3hL+bnZ59LR4/PDdw/d7k2Qo4mV3driuOI2KlnwJO6zjnq74FW7Ls25
         r1n3w+ybgQLvwzS8k9KgMnoRidhwRYx74wTj2AViDu4DlLPwr9wMNh4tArmwzVHXnCq8
         eYiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798821412; x=1799426212;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QGM56Y/AuLWHwX258MAwzJr7P1ICrB2dlbqytIjkLh0=;
        b=P29/oXu8vJjbZcg0Ej8bJJT/EHICJbJF5E678isb1p0rBTaCo8y2f6WnlvCSYPWxnL
         GtU6DSdzMLvWUMzU/gnCoiDeB7+4oqbIRQ7edxxdU3ZIpvc9HhIJqBQl2eM9YyBPuora
         PVVIhByF8aifDoMHFdHpke0JyvzHP9K2lRjhRfNVrBddFYxnpS6MimZt0zJ5s+m64qPQ
         4bLcj49KRFlnstHRsJls4SmdJSq113v3fzc7Eqgc5+AaRhwd0W3wFJ3GPfJUTeTRRnP8
         X2MSuLcbvC5p9DodeDumNABOu+Jr5VrjyYz7/Rb7E8niK7IWRB43hSnZP40aJ+sRR6RV
         I2Hw==
X-Forwarded-Encrypted: i=1; AL+hErFv4OJy+Q32g74Y9skr16nDEKzBjJZ6SagXOq93UPqhQENbzrHxv9lC9huYE04y04id3xclHtF3yK1PP/I=@vger.kernel.org
X-Gm-Message-State: AB4q+uF8oK7kI76YSk5hLrV8m2v2qGZ9PIt2Hast7QktZc3ffLCOl4T5
	33bHc5FBgx+P3W1ly/q88q1GidDUfWd+Wx/YZCnCFzWSXI/iAGRkEXMY
X-Gm-Gg: AZFdTZffyu3LwVxrjHdbYfjV4hyRUmLhIvfPgiaVXLShSdInzc2piVtQrLTxAxJVAH4
	RMPsq7rRkYBlIYsfVjxTLvXStHmOc0+Isl+PZXqN4t6IVvHZJ3KTK5ryG99wXe/mUlFoGkWr3X1
	+WNJEPqy5iTMmHaaM94/pjpcw2gfY6oiJHGrwfz/asyj41gsfomfAcPgtDEFI33Bim4eMJMV06V
	n1AOZLvKDfvYCi/Y7NfwmJxa+AHkQAZS7zUt5oyNNsiQGYj44Ae099wg0YQ+oe25j3PWjdhilTv
	vsQ6ZZDPDLlVgxuINgZxn0ssPRm5v8EFS5U+QbTOeke0z5GpfB5Oj45YyWeV0mNz+d89YWZJxpK
	rnxje+IaL5mCStopkzIgq9H0v9e6JPd/ODv9/C32qzabV4IN0h3K3G1KnOPMsv07SU338Tgzh23
	zTDV9nlwSgKh3Eag1rcIkWzmZ+hmkZZZi7bXyQ1nFA8zSgmcjIz+OsoTrTdBGcDtJwuiCKynJ3d
	TChc5ptWyN03r9atm6gog4m4XSGp/1HkLp9jYaPry5+680XQMmi6ZouJHf77Y599JyhUtXdRESS
	Z4oQgjliddFFbohJvAPw3tj5bA/Wv0nt4Pl2SXYXIg3wMMg7fCTgbvR6ViSXeGKS/f4sxG3J6A/
	Xs88zYv2m6MueDPLpdUWkulDuJcYQegh3+tg+5Q==
X-Received: by 2002:a5d:5887:0:b0:4f1:5df5:4fa9 with SMTP id ffacd0b85a97d-4f15df55293mr35922039f8f.13.1798821411392;
        Fri, 01 Jan 2027 08:36:51 -0800 (PST)
Received: from [192.168.1.11] (a109-51-194-97.cpe.netcabo.pt. [109.51.194.97])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13ddb8cb2sm58026461f8f.28.2027.01.01.08.36.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 08:36:50 -0800 (PST)
Message-ID: <d20d46776a750eb0e5361a7d346bd8a9f9aa980b.camel@gmail.com>
Subject: Re: [PATCH 1/4] dt-bindings: display: panel: Add Samsung S6E3FA3
 and S6E3FA5
From: Vladlen Grachev <webholt@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, Jessica Zhang	
 <jesszhan0024@gmail.com>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>,  Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, Rob Herring <robh@kernel.org>, Krzysztof
 Kozlowski <krzk+dt@kernel.org>,  Conor Dooley <conor+dt@kernel.org>, Bjorn
 Andersson <andersson@kernel.org>, Konrad Dybcio	 <konradybcio@kernel.org>,
 Abel Vesa <abelvesa@kernel.org>, 	dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, 	linux-kernel@vger.kernel.org,
 linux-arm-msm@vger.kernel.org
Date: Fri, 01 Jan 2027 16:36:48 +0000
In-Reply-To: <20261231-conscious-quail-of-artistry-44f82d@quoll>
References: <20261230-op3t-panel-v1-0-86800fa5ea80@gmail.com>
	 <20261230-op3t-panel-v1-1-86800fa5ea80@gmail.com>
	 <20261231-conscious-quail-of-artistry-44f82d@quoll>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.58.3 (3.58.3-2.fc43) 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Thu, 2026-12-31 at 11:36 +0100, Krzysztof Kozlowski wrote:
> On Wed, Dec 30, 2026 at 07:50:17PM +0000, Vladlen Grachev wrote:
> > +properties:
> > +=C2=A0 compatible:
> > +=C2=A0=C2=A0=C2=A0 enum:
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 - samsung,s6e3fa3
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 - samsung,s6e3fa5
>=20
> Missing actual panel compatible.

The panel model names are not known. Would names based on the phones
be fine, like samsung,s6e3fa3-oneplus3 and samsung,s6e3fa5-oneplus3t?

> > +required:
> > +=C2=A0 - compatible
> > +=C2=A0 - reg
> > +=C2=A0 - vddio-supply
> > +=C2=A0 - vdda-supply
> > +=C2=A0 - enable-gpios
> > +=C2=A0 - reset-gpios
> > +=C2=A0 - port
>=20
> port should not be required, if this is DSI only.

Will drop it in v2.

Thanks,
Vladlen
