Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207661;
	b=5kSQT0VLo7xK9H51stQJlht5ZEi0kFDkY9hz2PV+9Wp0Iikd3Jd8Av8Cax7rNRc8W7tc
	 3PZZ0rF8/nCWXRuf7zr3LWCVKpPvgNa+Qa2HA4dwSTV6A7ANahC6FR0WhK4fUee41HBJq
	 1kU8Bkr0BKETvcGYoDY6BBbXP5mgoOVkFuRY6t8T7Y+gFDvya73K7US6PothH01tqDUKr
	 YwY6Wug+pXhq+DYqFnzeTfutAm+SBDMCEPk8Oa5JO4Hqd2RvC3fgNXeXtWpK2VVHPHDv0
	 heNcpa7xAxwKJdv9mpf3ldrVO5l4TId8WgD3XD+0yKy5JqfoK16AK6HR2kihaioDV1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207661;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=EGXbTkZQ4EXXJvGRiRekSejYYkwW+xyjTUP1UJt0szU=;
	b=cfGeKza99CRsecMo5GmNKW8dbbk6ManwgQl695XzWnMhHHaBV2+OnxIr8YioZoQtc1af
	 b7pooL+0LjlEwS+od5bOr8B1LWziIMBJtFU1yUSU5DMwWHAC61GkQxJCsJXiNXahJjE/9
	 sL3LLTuciV2KhF+GmrLAlIK5mTrAU+3JhJtMpzxzdt6TYO3Y1GtKkjeNcyzr0E1syOt63
	 nI9Zhimjtn7acU47ZaW6Sg52yjXJrWQmVvSVaMNfqMw0MFBQ2lLYiQ+pa16AwIltu5Tte
	 fn2oNdXg0p64U+Ti/iN4wpO9SbEzjJgMZNy2j2oiLNPmihAc7UjBz1r8IK0hFg/tzdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aheymans.xyz;
	spf=pass smtp.mailfrom=aheymans.xyz;
	dkim=pass header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=lJAAuUfj;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31D69606A323
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:34:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31D69606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=lJAAuUfj
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so10715392f8f.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:34:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aheymans-xyz.20260707.gappssmtp.com; s=20260707; t=1796207659; x=1796812459; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EGXbTkZQ4EXXJvGRiRekSejYYkwW+xyjTUP1UJt0szU=;
        b=lJAAuUfj8gLH8YA30yD9/KVoSRzUCE/lDOeaTp1adp7LUZb0QLMBU8eS692r+h0jXz
         avreXoWE5xqKWss3WADQn+Qymm6ABoyr9yhjQQrrzrnUcmpp+0VwrgT8vLyzUN3tQ1Qn
         InKWVJ0u5dpW5BxigLZn9H68+noFDXEYxX+w+uEaZgU8PoRfjVr7tioSV8suK4k0ZdTl
         pKc4pfMgulsLJu/2nOqvr5sDqTdAqNGM/ARVGyv47wYIW3PNWn8TC087vKg9I02BB5HV
         bfT+ZPgozMkHWIFrWXZvFFm1elMccp64VoqssQlR245x7GzgUIXKoYNUw/nEWN0F4OnO
         fXBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207659; x=1796812459;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EGXbTkZQ4EXXJvGRiRekSejYYkwW+xyjTUP1UJt0szU=;
        b=gla/KfuM8GorMglb/Rz+I93iiJ9eAPJW4nRgqihvSVizoZZg1jCPty24ceYW1TQBBt
         1yajJzf0MePht+i5tO1oF8KyWPZmxvyU/ysG9TjHy+A7c4GTYMqp5MTvAiKoHYRLrFSQ
         nwCqH3cvM+75E3DsXr8NB99fRscvyAeVfx1SJ/hg/U7mX+CezF04tvYsGRZfqE4fO8pH
         kjV63Ok3e7CXbx4IvK+lHEVOyzB/D9w93ooCxOxVNtvnt7EPc6XCX0B63+gUeyv0vIba
         JbzP+0c3lnvGUAdcGupoGSGmJWOrpcRJseEEohVV021Q0uhh6SznnxpAHz53r2LfFYC/
         u8vQ==
X-Forwarded-Encrypted: i=1; AL+hErHjG/ODTb6Q5vhy5YZAHZ4zIY3mJGXHNguNQLbJQscBPhiRqTdPgjgzDMkPCoXnZRIyLW+xEBvHqllWovs=@vger.kernel.org
X-Gm-Message-State: APuU4Z/PWNIwuJYjI4J49FuBrFT2sglkG1V/QrF4xKV4lTPYJwx58PST
	kOQjKW8kPVEJlr/+qRI/7eiGmUXgPZPaNcMEhAdYE6XVAwSESMg7w4Uev0XoG2EYOA4oHvqEBCJ
	4Pwfz2SI=
X-Gm-Gg: AZFdTZcO5SfcKGAMcoPkokt6+rzqYFOcXZsTsL2ukgW8h3mS8g5wnvk+RXHU04FoOZS
	05xgJYpPY2DjbkNXU2e6/CBBIx+8njJEgie6jzF8VAO6mhVml5a9buq/wVILk974zkBtDXQq1Pm
	dHeHyf3XoY9HGi3qFTn1VTF67YdxH2Osmm2w+KEEsiSvlW1piXxbqyGK89ufD07lnurm9CU03js
	o8/bUs7PsbdY2HoAnYVRfjHSBhbHcuV5+M6Y2lEa8c6k960OXFzRVpAAuJhy2yf0yegQ8c+92E0
	Yw72D5ms7lelxzxUF1rmMbzt4x0z7FnVmzn566IJ2p2g8v7nqxD2YY5c7UGz5L8ge9lPoMy/oJK
	Kw6qklFedhDivGYrF1fvcLrWaO6ZTV6osB5Mq1ks8jlk08lSe4GnxlyJoeEd3YXCwomkrv42BBd
	xvaAER9jzcGTOR8ykfbD3XYpaADr4G77CgLsUNBB4uoESGJzv19gfgJJxc3GWpO8hHFbP8aV3uw
	iWHPDixGrW19VMYBsl9cuWigeyvZRDdmPen3Gyjy/ebhUvtNG+Kidhxv7c08XkO+gO5b6dE+xnz
	5QGrbKSFYAD101MjIjPeh8QFRM4xZJTWGWZ3t8esm8i0Vo2Wr8XZ3ihSy4rxnL4ovs79kQfM/Q9
	R09FwaSZ78o0SX1BthTOGprJQEmhomtrAmSQC2GreFXY+OfsLZjHSFxeX9TRhdXs+CBKQBSWVdc
	XBc4bPJ6cuvNdqs8VjFSQDw7PrkY3gsPVIltdOqGh6/vnP0z61hMl2rao2QR4lSI4qDg==
X-Received: by 2002:a05:6000:2dc7:b0:4a5:bb9f:9c3c with SMTP id ffacd0b85a97d-4abb4c7ac0dmr88885398f8f.53.1796207658881;
        Wed, 02 Dec 2026 02:34:18 -0800 (PST)
Received: from localhost (2a02-1810-b422-d400-cd2f-cdf9-6b2a-3429.ip6.access.telenet.be. [2a02:1810:b422:d400:cd2f:cdf9:6b2a:3429])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c61f558sm78473354f8f.58.2026.12.02.02.34.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:34:18 -0800 (PST)
From: Arthur Heymans <arthur@aheymans.xyz>
To: Conor Dooley <conor@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	Johannes Berg <johannes@sipsolutions.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	Ulf Hansson <ulfh@kernel.org>,
	linux-mmc@vger.kernel.org,
	Solomon Peachy <pizza@shaftnet.org>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH wireless-next 07/10] dt-bindings: net: wireless: add XRadio XR819
Date: Tue, 02 Dec 2026 11:33:30 +0100
Message-ID: <20261202103330.1-reply-conor@aheymans.xyz>
In-Reply-To: <20261201-stoop-dilation-9eb0563bdd6c@spud>
References: <20261119175002.458988-1-arthur@aheymans.xyz>
	<20261119175002.458988-8-arthur@aheymans.xyz>
	<20261119-cyclic-shoplift-fde1709c7180@spud>
	<20261201083900.1-reply-conor@aheymans.xyz>
	<20261201-stoop-dilation-9eb0563bdd6c@spud>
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
Content-Transfer-Encoding: 8bit

On Tue, Dec 01, 2026 at 06:20:57PM +0000, Conor Dooley wrote:
> > should the chip's supplies and clocks still be
> > described as optional properties on the child node?
>
> I think that's probably a good idea.

Thanks Conor, I'll add the optional clocks and supplies to the binding
in v3.

Regards,
Arthur
