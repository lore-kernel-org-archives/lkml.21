Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797584372;
	b=PBXkeVheqreGjTgV2rFmrYUEe2kzQyvvCpk7jSL5c1vEipB86SUMA0NV+zQPHKs4vwLd
	 wIaGoLOxVhqmXiL3Hm7Dli3X9ED+SjUUv7dYJP2r2KWIZ6mhf49NAudpQhUR61P9VSYGB
	 fFwFzHKCOZN8ddyQdVUK4FPMKBaiTl92xYJojGQA9X5GsXMNgRhwn2xyoO8IEIKRIhz+4
	 cqB9b93qoB1qZn9TjmfsTps6/ycEoQmYJKlixdzRvCpKp24USTw5A0SE08MGr9os0tEC/
	 6QDOJH33lgHXd/EjaEo1LdcXWs83gt8Whnhc4IEKK0eicI1GImPGC53z1MK8slb3dxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584372;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=ONYf6Dk/P9dMQFy8LdwEbAP1Ov6HOfGot7plwyzK4NU=;
	b=cEQ6mTdJuWoI2MNHwrpiMZqCgJHQa2GiCt8Uw1Xd3Cbb3c0Y8Y7VbSkrvJ34lSdMofV8
	 dYz/lap9i3TBFEzHRa7uSSBMyg0Aw8n4sqZ1i4GVitjMUQwm3RPtP09unUQ/c2xki/Xpc
	 87+tdyB2NjuqtmWsXVy+UUTwV7xicJWZJc30J8ajUhi8lsH3zabOLWp+XV63yTvFSdGya
	 jU8r721YjnjiRR9h2cTefe6OQB0iPRgJ5jqZEJ/+BW7eGowDY0p7zWLg6njCfgwC9GN/3
	 fASA/ozzGkYG7BI/NcgjuzQjQMqZP4dC/tABTOvzmH7urL+RlVZyOUYvKAQmsfZTveQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XLtHU30f;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68E52606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:59:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68E52606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XLtHU30f
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4ed0a2d5196so103654f8f.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 00:59:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797584371; x=1798189171; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ONYf6Dk/P9dMQFy8LdwEbAP1Ov6HOfGot7plwyzK4NU=;
        b=XLtHU30fcIB46vGNz70gl5MBVqh3cQJRdZ0UEX8BPyxveOPpPB9mikDOoZIXXTkvrv
         oWTfZFJWZkDn+aQi5VjqL2S+j4nvBvyJ9Q7LohsTy2AguALHy4ApQHB7TSk7qeiYDjY5
         hh5+blBU8qF8e4sTYPg63KdGo3K/a3UJCk4LCXLJ8m+6QPnE4/DnzcIGA0EGV6AcylSz
         HsECxAf9hPNmGNntpG1EiXZY4EPZ6/0n2vNdHPU0IQJfQwEMnLE5T3zI/gVufc9IrOyX
         SXEhh7Mki9W/V9BtZ0VCb48ssDlrX7qYDnonmEsqCPCt2qFvel55wQblGsz1wIAPEwp4
         T/7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797584371; x=1798189171;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ONYf6Dk/P9dMQFy8LdwEbAP1Ov6HOfGot7plwyzK4NU=;
        b=JFmKH9W1sv1YE0WzXPePiZ0+HxYFHMozXxzIwL7W0qlGVzqUFaZcwuD9kCVKsPNuPB
         tt05dndwuEu7Xt5jT9LGA9Oux4U1OM8flJ4GddLm0KEca71f5mWzF4XZIDrYbzyOAvmQ
         KsOpQMaS9JI6etYbCLUBnjqLl2OBt6LBXld3I6up/O2+bZ3GzJk+D7e2QwOyUGQYbL4m
         WfHtRwl3NAXr5bEyEUVCmCucwFjt3udHFLghjmPRAAOdY/Ck19QhRndPNUhyKbiXXRls
         XRbc8GrYJns/H2PYEzsOQcqRfJjn6n0cCz/keW/bkcXlyQErref9b5ebwN90yYcPggnZ
         bn4g==
X-Forwarded-Encrypted: i=1; AL+hErGIhnIHCHVIa1WxTlc1TIo740M36INWwmEjJX0gVU3MYK9zEOm2nVwOqPKe3dSkqNGOddlX7r2iAC1eK4Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uHysil5SuYeGSiqf1CaMIUIUHc2mktQk8GKT08MKuztyKH7yvqO
	qQqeydUfGuyJU0QPuMTMOe2FSMqK/jtqad6EG8Bp4vYd166pjX5+FMNh
X-Gm-Gg: AZFdTZdxJ3NKrTSW+/2ZWqeUcuuiDxZZ75bIbL5/wY94Gk6G6Iw77YwVolDD1BBfzAW
	xgiKPiailnOy4Kd6VzLPGM84bjP4SvYngiKQeOw8CednkugRV48Yb90aX7dIzX7oOwtC+8Tyoe/
	tAB1qbCB16bKrVPXxMpm4ucldy6KthqPxLT3v/aP/cU0+THnp2xVOVhdYbh1bnG39dcjn/VBGTZ
	ueZWiifkIK/2eDDiTHBh+wKe9TJh++nTiBjihRp+Z7VR19Dwj4EfP/jhC1hdbBI0QLx2l1CrSpj
	xD57lMvNkUGDTNtcLf7DYqa259zSS+icZwzFomxfPWaVcTyypWLWTMBrGNmfYQ9adNWHvUJKqb2
	mSzQFPQUxn+gD6eEWpidVfxL4mwevahWuTSscC1rzltPMTM/5VqQWNlujHVGsuJ6z9QN0Gd1IUa
	5vZqTzOIkCRxf2z+LeBCNO0/3leO6rrDr45mHcOoR6HlV8qTlmaO2Djvr+JhRn813Ae6XBLyNd1
	q8k0LLan76LTEr+whwWWTjRTntK6NJEXR4agrPKRuOPFNEHgvtD6SqRa9tNxhPjamS1mFufEUuQ
	mfkjnK1E553oRWKVVwhy9oDhFNkvjA6s/4jDPtR9TWqQt1AJb9WOcxmIsq7FGKCN
X-Received: by 2002:a05:6000:310a:b0:4eb:6b22:7a05 with SMTP id ffacd0b85a97d-4ec17b5f881mr7867786f8f.0.1797584370543;
        Fri, 18 Dec 2026 00:59:30 -0800 (PST)
Received: from skbuf ([2a02:2f04:d204:2901:99f9:151f:9cb4:2a0e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec0ebf1df6sm9128050f8f.56.2026.12.18.00.59.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:59:29 -0800 (PST)
Date: Fri, 18 Dec 2026 10:59:27 +0200
From: Vladimir Oltean <olteanv@gmail.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: theo.lebrun@bootlin.com, Andrew Lunn <andrew+netdev@lunn.ch>, 
	Conor Dooley <conor.dooley@microchip.com>, davem@davemloft.net, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Madalin Bucur <madalin.bucur@nxp.com>, Marcin Wojtas <marcin.s.wojtas@gmail.com>, 
	Alexander Duyck <alexanderduyck@fb.com>, Willem de Bruijn <willemb@google.com>, 
	Simon Horman <horms@kernel.org>, Russell King <linux@armlinux.org.uk>, kernel-team@meta.com, 
	Stanislav Fomichev <sdf.kernel@gmail.com>, Bobby Eshleman <bobbyeshleman@meta.com>, bjorn@kernel.org, 
	Dimitri Daskalakis <dimitri.daskalakis1@gmail.com>, Daniel Zahka <daniel.zahka@gmail.com>, 
	thomas.petazzoni@bootlin.com, alexis.lothore@bootlin.com, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next 3/5] net: dpaa: Let phylink manage the carrier
 state
Message-ID: <ayT1oOO8QHCRytk1@skbuf>
References: <20261216105015.599270-1-maxime.chevallier@bootlin.com>
 <20261216105015.599270-4-maxime.chevallier@bootlin.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216105015.599270-4-maxime.chevallier@bootlin.com>

On Wed, Dec 16, 2026 at 11:50:12AM +0100, Maxime Chevallier wrote:
> DPAA uses phylink, which sets the carrier off in phylink_create().
> 
> There's no need to set it off again afterwards. The comment is also
> outdated, as it still mentions phylib for the link management.
> 
> Let's remove the call to netif_carrier_off(), this should have no
> visible effect.
> 
> Signed-off-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
> ---

Reviewed-by: Vladimir Oltean <vladimir.oltean@nxp.com>
Tested-by: Vladimir Oltean <vladimir.oltean@nxp.com>
