Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796858882;
	b=g7v2T8lnKa+2LcwyKwY89D2KjmCrs1h3DKB5Fp/8LS6jAkF/oDZhKKdo8AjbiHI0vvw8
	 jrkx9MokER+t0eF9DFvUfpFOuNZYZIiJ745/7+mGnBZ+gdPQ84qrFlrQVxJzoZM6Ac4Dw
	 FFx36tWnDSH+5onCP6gpIAZ5WQ+mrP1u7KOJfcA3HrI9USZUN077aelGUBbpBiC0G0T5Q
	 Tnb2rd4HkM2g6HiC+EG61K7PiUIu5p4kd1dDidagv6naengJp7ckA5pY+HSUErTgR3osx
	 bp8Qp+4w0P+FEqvyOktCxze8ZY5aFcCOPPkTTtdXfpuLdGCyICzflfBNV7Pf/he7ECg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796858882;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=P/FJQVelJJeeMyId0S1iuqKXS0CUG+BVxcn9mhaP2ts=;
	b=y68Cg+SNy0AWFr+c+b00hFOZtTL5ac9RVdyPpFV7CG4bdUuEjNWCV9hf0/wdHdGsHZ/W
	 Wy6VyH/bnfEVUvDtZrq86ValafwzpARHrhBWksDr9QCBhwm/e1Gv4eIogpdnH40eNWcts
	 hHSnNdtrFX10pJKFfYnsg4I/fR7VSSXC1okqUX+4B8jgbGrf3hsmm9w54LNoDTqVOjt6l
	 xXCVbTDApRHxLjaJtDcmFH1xqpy4SVTgYGEy5HoQv8pWuW3mmNxRPNvQ327QM9TAe4eOE
	 lp0/5jnpYBmrg9N9z0UUPqEymAlN1hBSNkLo73ta4zjD5Rf7z/3cqWerBjzSDsR92kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pfxaz8rh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68728606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 23:28:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pfxaz8rh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DFF501F0092B;
	Wed,  9 Dec 2026 23:28:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796858882;
	bh=P/FJQVelJJeeMyId0S1iuqKXS0CUG+BVxcn9mhaP2ts=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=Pfxaz8rhdH88x4PrgrSEJmjtFs5cixwtIyXAZiT9BDdRg/bl8ED81inlMtRstSHJE
	 k4AcPzZ+UTdcjQT6OVcBUcsEUPb8vulHJdSrbq7ARBRsubBH1Uvmng/zuawejv+hxI
	 UNmS0ur/NCWwPCXIXivcvqHKTZQ83LZidg//Fuly11vJg7TOcUWYBS2lv8qtQg2X/Q
	 njCez7EdD9UKIe7Yc2J1WKgAnVpTIGhb4qMfOoPRkp4+3Vw9WrL5XKtfara6sE1nyb
	 5xlebdthPcQfmYfYQdlSgZy4DU13Q6ldi7AUfbF/KWFGqZLzD+i8Y8sOWwSQvfDzlK
	 xvFd5joO/ypHw==
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] regulator: act8865: Tie the power-off handler to the
 PMIC
From: Mark Brown <broonie@kernel.org>
To: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Cc: lgirdwood@gmail.com, broonie@kernel.org, romain.perier@gmail.com, 
 linux-kernel@vger.kernel.org, liguangshuo@mail.sdu.edu.cn
In-Reply-To: <20261128110234.875419-1-202300460064@mail.sdu.edu.cn>
References: <20261128110234.875419-1-202300460064@mail.sdu.edu.cn>
Date: Wed, 09 Dec 2026 23:27:58 +0000
Message-Id: <179685887866.65207.16368250261423786149.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=745; i=broonie@kernel.org;
 h=from:subject:message-id; bh=Iqgscele/i8mvnnVrlMfqj+2GNjMUOdbY4tQ0UX7XcM=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIlH/9f8u7nWq3Nti8XTk06MkVyxRkH/cIFET7FZzpvy
 U04Uej3oaOUhUGMi0FWTJElLov7ZX3J6zV8Bxe2wcxhZQIZwsDFKQATKT3FyPAn4S/LgSVLF9/9
 PU/m7FdvHSfpphT/jpLjHhXhSpwfGP4x/LM9sK/OwTmUSzBlUtiBymL9LULPOJRdjL4tf2Gh4B3
 KygkA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

> The global power-off callback can outlive the I2C client on probe
> failure or unbind. Register a managed handler with the PMIC as its
> context so the callback is removed before its regmap is released.
> 
> This issue was found by our static analysis tool under development.

> +static int act8865_power_off(struct sys_off_data *data)
>  {
> -	struct act8865 *act8865;
> +	struct act8865 *act8865 = data->cb_data;
>  
> -	act8865 = i2c_get_clientdata(act8865_i2c_client);
>  	regmap_write(act8865->regmap, act8865->off_reg, act8865->off_mask);
> -	while (1);
> +	while (1)
> +		cpu_relax();
> +
> +	return NOTIFY_DONE;

How could we possibly reach this return given the above loop?

-- 
Mark Brown <broonie@kernel.org>
