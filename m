Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798097455;
	b=ZgQmXuDjnB3eqrrgxOohmx28TG9dSE3juqJFMtV55noiOn3PAySYSKvhFcWW+8mEgpZ2
	 H35wsWwzf8S0a/yWLSDGjw2vU2G8df3fwMxkBW4Ueh8P+YoEo7OdFrDQW7Juf4IDV4VJj
	 20otz5Ghs6LMuzQBx9ILNUpkEfhI6KOVJx2+2V1egQQzfHL3IPIfWZlziXxNwDP4ZMyoO
	 JAfaFCQJyLItvq3kw7MZdXXT9957Wgsdh+a081aFYaNihE+t4IBl9qMPROl7DCe6Boz+P
	 Twxt2IADCrmDij9H0uz+GfcAY3YdDvc+21g1hlbpvOQnpc8/qRHGd06obgukiE+k/Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798097455;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=SFc05MqFFS0hNajyU6mDDUqpKEqQSeWOFYaha29NM8Y=;
	b=S0z+/b0ny0YiiHS3Cz/X68qkNkeZoe5Uv2JD9qVdUbFWBpDGJZMoOrCN0HO6Gf7QleHa
	 IasYsAqviqFyMuW8m8vt6+dT3m30RtR30C5Pe6ZkAMzPxhn4kibKMRL2HgdcqL5wS+jrM
	 NU9jQqyRb9RkVrts/ENLLLqzc2uHfIlfczFmuHn6lllPWyuDHXXWyJX3AelTpp/0Ej2JY
	 8vf/J/jKwE/6Nc2oYpuu1VeEOt7H6wOrQRm2R7144fEWQIjfxD5/2vyT36v9pIB1mvMvZ
	 2GTZ4TOEKM1RR+f+fe8CMxQ/FVy0uCk/zC8q9/xU9sG1ufSh0WGuP5mnHOEhG6286/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IKskrE3q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 214D2606A322;
	Thu, 24 Dec 2026 07:30:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IKskrE3q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F51E1F000D9;
	Thu, 24 Dec 2026 07:30:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798097454;
	bh=SFc05MqFFS0hNajyU6mDDUqpKEqQSeWOFYaha29NM8Y=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=IKskrE3qMM2cY2pQjiJg7AIhK16I59ZSHR/6PaBTnx2il6er6VumqZnZhQa5O/TCT
	 ylFiMf0mZs0D4W6xpqlOA0JIpNjK8N+T7vYGLGP+sX8btVV4asG8Zp566SzP0SXABv
	 LSE3HJ8pMJl+QelYAxmlc70at+XyqZXkfUb67YH4s3R4UbWcHSC9A3CT5XIVSUQsds
	 X6qEiCzfFh4oLfBcYNmgfYSlyAhKnWGQI59Ly/88fVJiYP5lNI+uV7Dau4m5gDdk5n
	 cDCz3u1PXp1tFf+47KoCVfeic8Bv29NQ5dBwc0Iwp6WtHMDq6fXuIn99OKLcMgvykO
	 u1s2MITbMPVfA==
Date: Thu, 24 Dec 2026 13:00:44 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: =?utf-8?B?5qWK5pm65oiQ?= <jason98166@gmail.com>
Cc: Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Heiko Stuebner <heiko@sntech.de>, Guochun Huang <hero.huang@rock-chips.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Michael Riesch <michael.riesch@collabora.com>, 
	Sebastian Reichel <sebastian.reichel@collabora.com>, Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
	Quentin Schulz <quentin.schulz@cherry.de>, linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v9 08/10] phy: rockchip-samsung-dcphy: Support the new
 phy-type and direction binding
Message-ID: <ayzJz1ROTuDeNhDG@debian>
References: <20261204-dcphy-rx-v1-v9-0-fad1cfe7f536@gmail.com>
 <20261204-dcphy-rx-v1-v9-8-fad1cfe7f536@gmail.com>
 <ayv7V6zJ4fMbToWq@debian>
 <CAPwA33+ejvFMgDmzwk3+4hZELTry6SxqTePT=4GWQeYn_if15g@mail.gmail.com>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAPwA33+ejvFMgDmzwk3+4hZELTry6SxqTePT=4GWQeYn_if15g@mail.gmail.com>

On Thu, Dec 24, 2026 at 11:45:25AM +0800, 楊智成 wrote:
> Hi Mani,
> 
> On Wed, Dec 23, 2026 at 10:18:52PM +0530, Manivannan Sadhasivam wrote:
> > > + bool legacy_mismatch;
> >
> > How about 'type_mismatch' or something more descriptive?
> 
> The design comes from the v5 discussion [1]: phy-type defaults to D-PHY
> so that the existing DTS do not need any change.
> 
> This is also what leads to the mismatch case: a new DTS that uses the
> PHY_TYPE_CPHY cell without setting phy-type.
> 
> I would prefer to keep "legacy" in the name, so that anyone reading
> only the driver can tell the mismatch comes from mixing the old and
> new forms, and switch to the new form by setting phy-type and the
> direction.
> 
> How about legacy_type_mismatch? It keeps both meanings: the mismatch
> comes from the old cell, and it is a type mismatch.
> 

'legacy' doesn't give context about 'legacy DT'. So use 'legacy_dt_phy_type'
maybe?

- Mani

-- 
மணிவண்ணன் சதாசிவம்
