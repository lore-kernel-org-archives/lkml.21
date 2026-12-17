Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528085;
	b=Ojsq5LFYm98ESnQreSGgnCzAvGD16CxB5T9n7VQ7j52s4FBNe0RnHiCR1S9EZB9XSwx4
	 ox5u8X5bwIm2L+uglNb58lxsRWEbw7IFjolO+P4Slggw0xi2CWNP91fskC7rXBouQf9fW
	 cudxzEXaUyl6OuyyE7mLbPILR1mrX61UXfT3++x0w/D/PeVASfxtyUnIZvoO5wWVhxiwR
	 H6MWva4jFg2pDziUqxB47Y7zmzYMLvAoXorIuxjkIXRip0qQvc7ROLVAPgfesanbpvWaX
	 yWQAy9ls/cGvWliAch4O2ywr51+DnWrgWmGeIbPkkSrc61nhykxTvz9wmjcgYitjEmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528085;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=bGAaGSbTeVj15Vx8VmsXITVKJKxbdj6+naUJp9y/L4M=;
	b=5Fpx0QxWSUPNkrQFDLnvFgPkZH95E22u4JD1EWgL9lIXT5f+7NBRP83xrluUbmh0HTii
	 nYnlGWcd7FYybBxbFnJVQabNatObeuGaEAWRvSd4SmNzpE+3byRzPpAV39+nXrLfKB6+8
	 jz/QpnUzAjXT2dCambHaq+1ztk/fbl+jWOHEU8AtLJpIF4RmQwLN15LaZOtyEDxLBBM1r
	 MI84p1gNlWj7FLwZTEf2n7D/7wzQIkdjnQb0QmfrLK60qJju79iL0QSweBmzj6PaZnl9D
	 Hldni4y49Hc1VtPzYQfxqAcmfpWHXJbXiAtgpBo2Ux1uWnrDcHgP+jrJLdu+XInndGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=e2otw6SJ;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 741A1606A681
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:21:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 741A1606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=e2otw6SJ
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4e8cea62795so553254f8f.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:21:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1797528083; x=1798132883; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bGAaGSbTeVj15Vx8VmsXITVKJKxbdj6+naUJp9y/L4M=;
        b=e2otw6SJhGElxkXlE/NcteBupvc6Vilwy9kpS2yjRFTZ9kFGt04CvFn/fO6375l77Z
         hO6Acc5X2FsFoewN2uJklAl7m1q3PfbHPG9cNEkcmoQ+UWlU+cXVqF686pyxVFL7ryj4
         Fv6mumG8QlyZxiKNvTdcPj2RaNO0YBp8knFto0Z9aHGojMptqD5Rh4QenjWAAONwpLJu
         mdiIr/GrEOZOoPYI39jMOYvp7zjNclwscTW/gxjYRoaRlmM8+PzpBU2Ov7s8xPnE/K9p
         CelaKTMK6pDW3G7HLTpTamPxSrBMeeVuyVs153hkTuVvg8RJs/4uRxN8ADC4Bcqf8Xiv
         G0xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797528083; x=1798132883;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bGAaGSbTeVj15Vx8VmsXITVKJKxbdj6+naUJp9y/L4M=;
        b=2P228l6QkkNlKBW1yedC7ymsfda0GQqPGSmw2TgEvn8W9av1ahVPMJeYW0zqekBTZg
         ELGGgmosBBC5DkUCTcuoVolUKBcYjn2iXvxaxZDuyMK1K+5wZHX5w95gVnvsKQCoxCve
         JxODgIlrzsOEZ1BQKzEr0y18IHeE2GOR3LSvXPp6EY/uNE8IFw6jjLKLifpgl6CYWrrN
         nxkM4SBQTKinsZa2tr5PIJhEvM24BGTKTmiuWOp9m9lBmJhqCvdgesDvmmRulmb6gaAC
         4njRFfizpoN49iOckFrk3Uk2SzQTDZcQP/Zl92d9FMOJPIoqA4v9xzlMihgCW7IE2aIb
         6SSw==
X-Forwarded-Encrypted: i=1; AL+hErHKWyLP3clwwDBF9GkhUJBx0RBMJepw1jfPmutQz4EH1g58NLuBfhUWmUrmNCvi8YjWfj2vuvVufpXMRUs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFclg4gNniV43ZKxUqjih3oKwxhXoD4LZARgyBu2CBg/9KvsZnN
	8eRLdIbEy/4XKmiHDLTXC6PLjfFGkQL3D+5f5y+LbE/mKIzSVGmWGISQBVIYVp9X2A==
X-Gm-Gg: AZFdTZfKbTn8MSJmtVdJwdYlB+F8Ce8uhQbR96lG0hsAlyOXGqHxJp/P5WGhVp+ZteG
	hMa7BoTLRi1DPFfU2eZTOTc74Cil3bsvg9ihx8lt5t1bDZRJljXFqwluEcUqGfSDRfrGaVCpDSP
	7WnW4106Z9NdnlFY3O9lr+qn/r6m0wmO5i9SKycC64fvlujVdz4DSvMLzOuBZWJu8/Q8KLwBkMl
	aFpBm/ua6z+46XYYcbF3DxkaVAZIlbzcObc0rGHYUm+wAj0gAIr4HwQHbYm9UZ81p4O0OCyo/eO
	+vqQmTwktWydsYmuDll3693d32mjJoEVcWefcGMffQNr80C+tE3H5tUXPgu95CKsNGIGoRcniQV
	IFEr9FcSyIMhMWzHicBOvsIAQsIJ39RhSQM/qHorQv7WKKhje5CgiK83WR6tt1W7eZV4xsw5wDS
	ubHZnnBBRa1mvtsljNX4W1LuAYuoD8loI/d10j6h26JomQPbcMd0p2xULR6JIQqhSQgBdEpg5R4
	ygJRSVFq2m2m7u6GOGhb3LTb4wnPi9T9hkzcPpTe1zogeNJS74TKP+tU/YbLmH396beHmxBtO35
	ufmf0Yui6oQmRUMO76r7NjqQo7Phc9APhpaNveVqxuKm58VxzYcH/HTiL3PVEvXXP5fBDhsj4BM
	hun4=
X-Received: by 2002:a05:6000:238a:b0:4ab:1d39:92c3 with SMTP id ffacd0b85a97d-4eb84e00274mr8485553f8f.20.1797528082836;
        Thu, 17 Dec 2026 09:21:22 -0800 (PST)
Received: from localhost ([151.241.171.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb6d1e21fbsm9918963f8f.47.2026.12.17.09.21.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 09:21:22 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 17 Dec 2026 18:21:19 +0100
Message-Id: <DNN6IVVJ7N2D.3GEDP49AA2LOG@9elements.com>
Cc: <verdun@hpe.com>, <nick.hawkins@hpe.com>, <p.zabel@pengutronix.de>,
 <robh@kernel.org>, <krzk+dt@kernel.org>, <conor+dt@kernel.org>,
 <andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@kernel.org>,
 <kuba@kernel.org>, <pabeni@redhat.com>, <hkallweit1@gmail.com>,
 <marcello.bauer@9elements.com>, <linux@armlinux.org.uk>,
 <tan.siewert@9elements.com>, <devicetree@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <netdev@vger.kernel.org>
Subject: Re: [PATCH net-next v3 3/5] dt-bindings: net: add HPE GXP UMAC
 Ethernet controller
From: "Michal Gorlas" <michal.gorlas@9elements.com>
To: <netdev-bot+sashiko@kernel.org>
X-Mailer: aerc 0.22.0
References: <20261215-umac-v3-3-8197af91cffb@9elements.com>
 <179743125681.3136.18174532911063210337@kernel.org>
 <DNM8ZTWZXPD7.2C7XZ731TKN6Y@9elements.com>
In-Reply-To: <DNM8ZTWZXPD7.2C7XZ731TKN6Y@9elements.com>

pw-bot: cr
