Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796037953;
	b=PaqYl0bidTcKlWV9W7Anr8cstbxTG4pRml+wqCeP3nk+8gjAGN/yKb2ni9conGJRe7O2
	 XnIct+Mv4VeOMbsk7k1aUXwtx73STjuwsjy/zCOx6wUocIS9KJz0xsQCTqMajA/j0q+s8
	 xYJEkl1z4A76yAGL6GmZTdZWzMExLqxMYGRLFNskML7UM5WKEU6nlokG/da3JfZdS4b2x
	 rdD3uXzoUlFq8yN35KgumRh3DcODEsH8mCPIrvVu+WoVwbNffsPP2uWwFXeSiPv7jpW1h
	 +8ex7OIkm227A/8wWQV18Tq54oJDuvpVT/nAtaoqd1s7H2KfniaKiGB+CsOhUKAM8uQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796037953;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=67p42Ur4a4Bar066ZWMmJIoHasjU5SPFeoexw1QiZaQ=;
	b=ZAYdla98IiOQG0oCTo6ID+q/M1JFdNRGt8nI+5U+KHE1aVnB//oY4HKlZHWU9B+CUhyw
	 x/CMUyvv2uqdFQ+B4g0syM9XM1MK+Oyj88LNMkg16yjl0j10gH/1QthYofqFSNYaBW/F5
	 G+48lDxIF8bvPmFr5EWWdfdCvS4R9DI653Y/50V9eW12TOwTIDyLVBVRc6QrYaIkQIvWF
	 XTCLJJnbuBysY57RIbrMMxJXDACtlnW9rIyWgjAE8Rxk3rjaeVMExAsTbo1jDA7ld3OHm
	 40vvvCXU0P6kYGI1R0fL7yK5yGPcU9/EqK/G7bJkVIXFRE/zncoforSB2WFVJ0vP0Mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dcLnFkNj;
	arc=none smtp.remote-ip=209.85.217.54
Received: from mail-vs1-f54.google.com (mail-vs1-f54.google.com [209.85.217.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFBC6606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 11:25:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFBC6606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dcLnFkNj
Received: by mail-vs1-f54.google.com with SMTP id ada2fe7eead31-7d2c8141dc6so5409462137.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 03:25:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796037952; x=1796642752; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=67p42Ur4a4Bar066ZWMmJIoHasjU5SPFeoexw1QiZaQ=;
        b=dcLnFkNj0eLKS9geCK1nryXPtBDWIqKCz4b0fXhqOaaLa9Gjpc/vEHrfqxOZpqqsek
         e+m9Bma31oFfngooTPpJtiBmdkZgA0n7HSu44uCeif7XDv/dQlrqOnpyC8k5UmE60A8v
         T281eHvEtS8RlXNol2+NE2sL027Uyw6jsN5k0cu4pQwx8XU/aDqUBb5EEVwb6EDWR3PE
         HOe7xkXXYnLMVAOe45RvgkbLtyA41JorgVK7lPoPCu7khZU69oIBrrjqXa9s6hXwEUwK
         SGL/1LtWwzGJ10aDc/Ea8pWkLYkCVbUB3Nrdc1p0cKLmLPfEx1E4gvPw4nFLtxJailvY
         lGpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796037952; x=1796642752;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=67p42Ur4a4Bar066ZWMmJIoHasjU5SPFeoexw1QiZaQ=;
        b=VIypH1Oun8pOadmvYLgFKWkZefh0MB6JOZQ98zbbNrJu3NGhRddFpBCDJbMuqM6uMd
         tvjwNGZiaQJrbtwYXlSpdFJOLWweZrGcPqU3ojnpTKR1p1XxcxAOxu8cYnS62m7K+AVL
         jyFfQDO1jBD/HJotpZonD6J+HP2ZCyKqY6N1iISCcaVIRw07jXakyytr8SH6Dvh5jWy1
         5ZE0AdhyGv3obeIz+Y806Cg2l03Z7UgRPitl8ho3sTtEEiT1qWhS1N3KFDAG6x5VaNPN
         +8iCpNFfU9q2y+5jREZlNVcYiw/LSt++7JUh5t31krJd8RWqAoo/1BIGGcyxRfGyFi7F
         qgew==
X-Forwarded-Encrypted: i=1; AL+hErGtU/CTd1QVJSNcfHBYddLWDvmU5JJn/IgSQo4DyqB5n1fhWveheb5GsXWufnoNZC3/Raz47Tqyd9idpDU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/7icd0lGZeseodw+07d4hJJlPJgmPqJuBWtGLbUnzAjqpjyHy7
	qtJkvM1/AYDnH67whU4rrFN129l2owLa1gsa+PFe4lbqMh4umg7Xb3dt
X-Gm-Gg: AZFdTZejag9Jg9qLfa6AlhKZAtuo4GnmLGgQUOwc4zOUDTFP1rTtBIECoBZptPRIIts
	UMDSW66eKvNCTO9PUqGUySA3E6c+DzxNlENjs2D6hxI1J6JUq+n9xfpJ/fldVNeToNMOVkFtRZA
	w3v+s2j/aw2O4NpTNLGoW9jXSK7BCy0IWos9v4LAGeWX3mGDjMavK1fegAK6GaXgcQQ70cWluuW
	32hNKvk1JUbizQXOgmACKvHWStTuLxzLFoigGpEMlNBrVNZazR1WMUgntcSLASSUI8Iza724UeM
	SYh6XpRliG7omc4taJGqVbx8pt+7T8hCgz/fUtF8mRJ5IGk6GwXwffXb8T5z5dwJ+0y2cqC57pp
	rmQ4CcfPsX2Qe9htY04iYFyfuzkoNSNETRcNUNmggAt8g6mVP4TXLgIjVnaq3N+coXspy7OyfEh
	awmVtika1mfUEBz1dg9j5m8CZ9IorBxD1FJeK0ENnrdx1AZRuYvPHpMa2i/xzmy77Q1UqDEEJkR
	3X65OjB+w2nQ/MoccC1OhneSkDK7DHqgdnhR3tIq14oCo2XSNIZ7z3l/6kYKRyj4HPC2o5Dm686
	84JcWnLctw/7M4W5fD/Mvg77PzPq9FsGki3C0WvhKATRh6hruBoyhUMIql0InZ1UD5kIyH+Wiyp
	fYEUWE5XeiBYdkI0gCJv712aAY71kKYFeaLhGZog12Je87wvI
X-Received: by 2002:a05:6102:580a:b0:7ce:6289:314 with SMTP id ada2fe7eead31-7d7393fd96emr20346647137.14.1796037951855;
        Mon, 30 Nov 2026 03:25:51 -0800 (PST)
Received: from localhost.localdomain ([2804:1b2:aa42:d9ac:ea7b:56e6:1aaf:485f])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-99e6e08a02asm33582313241.11.2026.11.30.03.25.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 03:25:51 -0800 (PST)
From: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
To: Alastair D'Silva <alastair@d-silva.org>
Cc: Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Alan Stern <stern@rowland.harvard.edu>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Ripard <mripard@kernel.org>,
	Andre Przywara <andre.przywara@arm.com>,
	Daniel Golle <daniel@makrotopia.org>,
	Enzo Adriano <enzo.adriano.code@gmail.com>,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 4/9] phy: allwinner: sun4i-usb: Add Allwinner A733 support
Date: Mon, 30 Nov 2026 08:25:37 -0300
Message-ID: <20261130112538.48119-1-vinicius.eduardo.pedrosa@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130011623.3475209-5-alastair@d-silva.org>
References: <20261130011623.3475209-1-alastair@d-silva.org> <20261130011623.3475209-5-alastair@d-silva.org>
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

Hi Alastair,

On Mon, 30 Nov 2026 12:16:18 +1100, Alastair D'Silva <alastair@d-silva.org> wrote:
> Enable the PHY register bus clock (bus) during PHY init, and keep PHY0 out
> of reset and SIDDQ while any PHY is active.

This overlaps with my A733 USB PHY v2 [1], which adds the same
compatible and of_match entry.

My patch clears SIDDQ in HCI_PHY_CTL before deasserting the PHY reset.
Your PHY0 reset and SIDDQ handling might be complementary, but 4/9
doesn't include that early clear.

On my Cubie A7Z, the current order had USB1 enumeration failures in 3/40
warm boots with a separate local PHY tuning change, and 1/31 without
it. The early clear had no failures in 60 warm and 10 cold boots.
I haven't established why the order matters, and the comparison
within the interleaved run wasn't conclusive.

My driver patch has Manivannan's Reviewed-by, and the binding has
Krzysztof's Acked-by.

Would it make sense to base your changes on my v2 and keep both the
early SIDDQ clear and your PHY0 handling? I can test the combined
code on my A7Z.

[1] https://lore.kernel.org/r/20261116105544.669029-1-vinicius.eduardo.pedrosa@gmail.com

Thanks,
Vinicius
