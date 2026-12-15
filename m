Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797325087;
	b=cxIecB60r3ogDAR0h2YKWFgEFr+FxgvmJej1Yg1Y0JtpCY9neSE/IYvUfTKttXmVh+eb
	 M4GP0MnX2Lc8wGnEoLsmguxn0wwQR/lTDlXfmuaRDa5vwOwx5uCpEE8d+Nw/LBoopkPV2
	 OK5OrKr2CAjwb3Xo0KHE6Byqmgy83zDKzeoCAjb8bR5eWKTIgRk6YrZ9wBiQKHFFJVZ+Q
	 NvLTI617YahXK1aNU1UHC7IOD3F3D7uBlEaRr9BwXGoQGhjjDu6PKqpZ84ygcmUE5pSx3
	 +8AILMickPg7dYWDOBu1zxsJlDtFqRJ19ps292q4gl+nqtqY31NCIe2Rnqv009DeOWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797325087;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=BIUrtD9XWsrtjTBaiK4y+1zmrR1VTN+Nw4st6hTIkRI=;
	b=cYtoCAMjv5PX0l7eUeNXROORd+pOMoVWZORFuRowyHyH756nxoAZO9eOy75Vuyya/hYq
	 5Lhei7L17edlzwO3nCCgy6WwOPxFPU+87rV85k5mgIGZT1N0hqGLu4vI7AaTzPyFGfq1X
	 Zb3DgVGQ7F/SxwIYbzJ14DBZEFMrVG17kOcd8pO50chkZkJSVDQ1XISyy+H/s3rY/fh0y
	 4z0hDzxAx2H0c5kr3sWa41ROSF/LhPDxsalj0Dv0IaTkcIMoSXoMcrbjFldoIpCbAFR/b
	 bt+cFzOar9P1TwNQ20Qop+AofXQvHZIVxHZDM2zrpJaWkgOsqMjKb23uHhNEU/t6AMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G8qFzKI0;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6E62606A32E
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:58:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6E62606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G8qFzKI0
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc1ec9e134so2715225e9.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 00:58:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797325085; x=1797929885; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BIUrtD9XWsrtjTBaiK4y+1zmrR1VTN+Nw4st6hTIkRI=;
        b=G8qFzKI0dpeLgVZTYEygX1W0fcPSwWZ0JysdYQDapWGC2V6FHuv2fY3Ed9AfQ/MKxn
         lXj1dJDNvGi7aMw7Zpn+8xMzFrLvKT85QS4SKz72DEWWl2JhNTF0mX9cRd6kyoUVR8YT
         xbgMBoqH5o3gBndQuhjnMFRPeRZnDcDvhZNwFEt6NoKa3Ad0W62xyA9A+Is+169a8AA7
         Jn1neN4V3fKZnYaEKKxTYxhqowCuUCn8ca5u4t81jb+p/lAjDCQy63hdFy6JP+hkT46v
         l6Bvv7/6vkAdKpgVcYWOOJPkkoAZzXZV8Vr6xA9SvcGK7i3Uod3dFENL3yP9dlXUcdu3
         Eg/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797325085; x=1797929885;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BIUrtD9XWsrtjTBaiK4y+1zmrR1VTN+Nw4st6hTIkRI=;
        b=JnlHK2/OtaBc6snkR+KlY0qw4YJyPdnEhc4zABdEOJqtCVml/Crsivvjwr7LeSYj1u
         b6vcIQECZneaFl7b7dEpfn00kr/O/oJo8KwdXkgxTK/NzPw0dRLJ/ycSuuAKNRbesQ6K
         LsvlSmBop6X6jzW8Q4Med5TeqVBFydApulT/F+J57a4LRAqQDM1/PjgIVT3IJAIjCBjh
         zC26yPpofLGfHTSQOW0Av6GcwdV+ULkiprDO3UNbmfhmJgwItK/70SjrN2db3jwLUKlS
         ZicAB7l50gvDvNzymP+NliZ3Cl1AwIYCyT9N1+qpjfOopKlnomDNU/ysA2LRdcNRexgZ
         qszg==
X-Forwarded-Encrypted: i=1; AL+hErFAQCZudcil6DAp3lPIaxc2p+4EHtGdgB/w6l4EcivvbL5Hx7GuR3nKMc2pVw/nO9C1O+2h29ON7/cH8e8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8OVtPvI3xCwpC58RY6lVZXGFCkwsnV1iwm0SGcxEkJu4ixUodz
	+JwHp20e6zT/JaqTJ8sj5elcNLi0YOBYhEbSQ9IqAhEyACWpB0QpYLoq
X-Gm-Gg: AZFdTZeD5r6rJYLp635hKjEzz18dgjOEz1D4OVLYwS5GIrk28I71Ex2tiS5CmC9hD7C
	k9fHXlXlRkKnBZ5DiFIy2z2XST8PSv2/jNvYTf/398+adUg3DMyu06I11VMsWejQBobjpDD4d/1
	QzEt420xQiMXrE3blVmITr6tuCh78jXSo9LoHidfj4NBwd3SkZSW7ta5wcZJI3T6zAYbgQTki6B
	iHCcCUbXW9aiNJAXa8uLfq/cylC6eTlKYxqn2Kxprrbay0ahkDEXTW2unjg/0bJuoq7lIWRQMfz
	4yesKM5zEd59tQTkXQngGBtzvgNP4EldKvQUYzfiMVu2F2I/D5IgW/hGBrC3SUNfhApVYoAigPG
	BGzdOkg6nT5knFhGO3AanK2uJa742kjjWGpQnRuUWDqISDQDHxvXLm0wnPdPxL4GT25LT+trd+w
	q17ibBqlC66s7AGB+VKBiCVR+Jo2Y8y8/PfN4DGbwHS3Qw+6YlS4Di/+jxpeQNyvMwUhvUJft2T
	7DsCcXWh0WoIjClqz2jszhzGJ3idxPKs+02D/Nx8JeDMkGBp0nA/zX27Vb6IcGhjGuA+rsVJRyg
	XVdVSLpzJc6pJeyZ0N82JlKqcuPQYrWnrrYiXQSWWAm3ErmzwsexroW1CL2ndfHB5w6jzV16PWG
	fBTkknwuJQynsoIDdHBYz9a0ZC6bUOOUXVEogf+WrWQyDwCk+9Yc=
X-Received: by 2002:a05:600c:4f83:b0:4bc:13e7:f9f with SMTP id 5b1f17b1804b1-4bc368cb864mr151457325e9.23.1797325084807;
        Tue, 15 Dec 2026 00:58:04 -0800 (PST)
Received: from RDEALENC-L01.ad.analog.com (24.206.116.131.netskope-rdns.com. [24.206.116.131])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e51e8a1sm2259931f8f.17.2026.12.15.00.58.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:58:03 -0800 (PST)
From: Rodrigo Alencar <455.rodrigo.alencar@gmail.com>
X-Google-Original-From: Rodrigo Alencar <rodrigo.alencar@analog.com>
Date: Tue, 15 Dec 2026 08:58:01 +0000
To: Jonathan Cameron <jic23@kernel.org>, 
	Rodrigo Alencar via B4 Relay <devnull+rodrigo.alencar.analog.com@kernel.org>
Cc: George Mois <george.mois@analog.com>, linux-iio@vger.kernel.org, 
	linux@analog.com, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-doc@vger.kernel.org, Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>, 
	Michael Hennerich <Michael.Hennerich@analog.com>, David Lechner <dlechner@baylibre.com>, 
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>
Subject: Re: [PATCH 01/11] dt-bindings: iio: frequency: add adi,admv1355
Message-ID: <kfm3rmlpr62yitcwhoh6jqrqpretsbe4u35blb2r6mdbrjwxuv@yzojepsz2mgd>
References: <20261207-admv1355-driver-v1-0-4d025b50725c@analog.com>
 <20261207-admv1355-driver-v1-1-4d025b50725c@analog.com>
 <20261214041146.48b5f226@jic23-hlaptop>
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
In-Reply-To: <20261214041146.48b5f226@jic23-hlaptop>

On 14/12/26 04:11, Jonathan Cameron wrote:
> > +  clocks:
> > +    description:
> > +      LO input clock. The clock rate must represent the actual frequency at
> > +      the LO input pin. If the clock source is divided before reaching the
> > +      device, the divider should be modeled with a fixed-factor-clock node.
> > +      When absent, the LO input is driven by a source that is not described
> > +      as a clock, and its frequency is provided by other means.
> Other means?  How?

Well, it could be a PLL or a DDS output or simply a test instrument. The LO input
could be hopping in frequency as well. Will have this description text adjusted.
 
> > +    maxItems: 1
> > +
> > +  clock-names:
> > +    items:
> > +      - const: lo-input

-- 
Kind regards,

Rodrigo Alencar
