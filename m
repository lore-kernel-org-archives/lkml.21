Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798625958;
	b=cxdM/StPqMgItvmA7piStVR0dSu7Ot+QWOd3yTtDh4yllja4rMPXsnvXchNWS5xfQgEi
	 SdYYh4o6yxc+qxxREZG/Q1uPF7b3XgL53vVByIeWiuzxevFZDnf9umzxgXzFRDSvfymWW
	 ahxBCTPZXH79IGNv/8IotWgk3cSZjGFqwPN80kunvJZA0WSZSzvPO2sYN9dbbjF7f8Lrc
	 3GkdOPOsvKimzvY9iaa4Z8Scq4xSBmDiHtVsAp1jarSibnoOTFbVROC5mm9OvAJdbL/az
	 HWJwqVvGE/DH8OZN9lUblcYOMWTmg3es30OZi19jWmOJ8H4oEw0GdSJPBug+uxbAgGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798625958;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=gBQpAndv5PavbPmxnfX/DVFoFxeT5i2bxKViulusxZM=;
	b=EH9CKUyhyLSrmvzTS9+hq6P27i3X/IsDZisvTtdlbq2wby/q4+0oeZd8G2efTwgZ99dn
	 X9A618fG20+Z3U6G4uKqiXY1u9eguwVfKYJyLaQveFUhUuyt0jkFrNE6Wb6C0HbU5Diz6
	 V5TJYnF17wW8KqfRalcwVecaxebEf6UnaImmftzvOl4TTKDXCMChKvSLzOK7sRl/fhAh9
	 vAIGBISZo704im5uVJqaDSO12Fa/WOzJiLQVzqXxpWHX3iekF1/h+fDcIB/6v1QN3XGkI
	 6Vh9egLawXRDAF/y8e2Zuu/fFj1JCBzbmP7QzraeF26ctKTUJY4jHG9knPl6ixA9C6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WZ+kZSri;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 221FB606A31F;
	Wed, 30 Dec 2026 10:19:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WZ+kZSri
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9221D1F000D9;
	Wed, 30 Dec 2026 10:19:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798625957;
	bh=gBQpAndv5PavbPmxnfX/DVFoFxeT5i2bxKViulusxZM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=WZ+kZSriBZQGgE2WH5QF1nZX+mjMx19/1eejXuUsKc4cjxz8uI4aHbuT3H154SUdT
	 5o1jpwfwB5H33tWSVfr/lzq0QpRW036nrVjQ1V+Gqm7x8exBAabfF2CkeekO8Mr1BO
	 R9WZQl8LmBgXdTv8PwIxnOmGDCYEUKKy/rk59ySwdhGbjeIzT9y6AmxeytU5rfK2zg
	 yc40M3fYWG7nTjT4qReRtiULTxh6NU4L4EjuwobI8SEWWekVJdRrQyt4LI6uM5tGAg
	 tqYmGjR+hnhpeozTYv2o6aKi+rGdvMqwJ7ofduWQxZxXm0DzJVKTgAIiVrV5sC3V2V
	 8CFTjuggnWnZg==
Date: Wed, 30 Dec 2026 11:19:13 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
	Jessica Zhang <jesszhan0024@gmail.com>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
	Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Jayant Shekhar <jshekhar@oss.qualcomm.com>, dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/2] dt-bindings: display: panel: Add Novatek NT37802
Message-ID: <20261230-delightful-lemon-bonobo-fd31f7@quoll>
References: <20261230-jshekhar-nt37802-v3-0-4dd8e67520a8@oss.qualcomm.com>
 <20261230-jshekhar-nt37802-v3-1-4dd8e67520a8@oss.qualcomm.com>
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
Content-Disposition: inline
In-Reply-To: <20261230-jshekhar-nt37802-v3-1-4dd8e67520a8@oss.qualcomm.com>

On Wed, Dec 30, 2026 at 12:15:30PM +0530, Jayant Shekhar wrote:
>    reg:
>      maxItems: 1
>      description: DSI virtual channel
>  
> +  exvdd-supply: true

As you explained in v2, EXT_VDD is not a supply, but input pin.

Best regards,
Krzysztof

