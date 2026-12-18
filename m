Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591428;
	b=WO/1RUzDTZGf5Xp1muJTv1J5CrkQysPN6EGa+3YUMxmM7j857uNR5r3SJXseU/R1O2Bg
	 P2WVf5dF7yg/UePa92KsNE2mYdHvSAqA/+dfve0B+pTA7q+cKlwVGL+wabnZcZlsqAA7p
	 4JIPHU3X2CJzMb5mUeTAe2H7YnXrgU7xN/rXOU8tj7Ah670Zc85W4SmGCU9pi/qGKX105
	 ZrEullu3zZKLIOxq1rgZE/x9QLdf14GRMkAMNIxdIRcuK0fu+lUxo+thK4uGAsYSH7WrP
	 l1Y6jP24XtiDYW/ctXiz9TZHRkF+IlGnttlK9W3OyjYqSUi4bmNjWWKnk+7ErvFKsyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591428;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=/AqeGCyQvez3lYLCar+3fVEAEM9jHwLQMlycLOSyNn0=;
	b=nIUuWIp2IPgQGWB3AYb3mB17isF/EjrAg2nOb02IsNBBGhI5jaRoy6zYzFzD/nGmPREO
	 zTPWjpAvH9rYC8PeOlIpeZSldPP6bqNpkVBPg5VnBB9oAgPf9iY0C7lhJAsPOnQl0YWA2
	 EhoZBzydoaQCVZPSvTYwt7x7cTNcgp/g0K5yMSqPvfFPqS8A0jfpJGfw3FaVWOY8PqqZ1
	 6+S+qQa4WtOK8guUJSdjxPGifaQtpQLfakOEi0bxLww+cECXA6MU7uV9PzMo3UQ0y1vl2
	 GvwNd2hkRmmkLJaN+ZYOSZjjsICKS8Zcx3L9iAZTXHaPfK1SxUc87OKFotYwJMbhrOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OUc0PvU3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 8D7BF606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:57:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OUc0PvU3
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 3ABB51F000D9;
	Fri, 18 Dec 2026 10:57:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797591428;
	bh=/AqeGCyQvez3lYLCar+3fVEAEM9jHwLQMlycLOSyNn0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OUc0PvU3zbMiEQ2o3EDwTDR7JqJ4IqaiGK4yMekKCmNzJ4bwkqsjgIrddp5YKSIOp
	 0SEWv6rcTvjw8AFTaABaKLMfue0gCtzmkgn1sxV/dAbgwkFuO3lhzjO1OzIGvm8c4Z
	 db5o9au3fAPCUR/6/cnTR9swgOVsWDEabejC7E/gxpLgOWIK5VAIBbrkgCjOyG60uf
	 LJS9qRMzLqXb0AzWXUdJ5TfOzBhg3qJ8tH+LkCfamU1FhzbWgb9A9jQ1oXx1wINCMj
	 mn2s2ctE7wMD5I6qB6EB8gFeUqIzq8dwb1RC72UhmzhOOG3bNfVDpawz8+pAaAW9CV
	 cNVFS4wJuUAlw==
Date: Fri, 18 Dec 2026 11:57:04 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: Srinivas Kandagatla <srini@kernel.org>, 
	Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>, Michael Walle <mwalle@kernel.org>, 
	=?utf-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, Michael Walle <michael@walle.cc>, 
	Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Miquel Raynal <miquel.raynal@bootlin.com>, 
	Paul Cercueil <paul@crapouillou.net>, linux-kernel@vger.kernel.org, linux-mtd@lists.infradead.org
Subject: Re: [PATCH v7 3/6] nvmem: distinguish layout cells from provider
 cells
Message-ID: <na6hyksatuxamelbgvzi3ojmcdlbzvupcsmoyuwp5khgdmkhiu@bo3lw4kkmkrz>
References: <20261215-submit-nvmem-provider-lifetime-v1-v7-0-091482ce6831@gmail.com>
 <20261215-submit-nvmem-provider-lifetime-v1-v7-3-091482ce6831@gmail.com>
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
In-Reply-To: <20261215-submit-nvmem-provider-lifetime-v1-v7-3-091482ce6831@gmail.com>

On Tue, Dec 15, 2026 at 05:50:04PM -0700, James Hilliard wrote:
> Layouts and providers currently add cells through the same interface.
> Record the owner when a layout adds a cell so removing that layout can
> leave independently registered provider cells intact.
> 
> Add layout-specific registration helpers and convert all layout drivers.
> The fixed-layout driver was the only user of nvmem_add_cells_from_dt()
> outside the core, so remove that exported wrapper. Keep the shared
> U-Boot environment parser usable by both its layout driver and the
> legacy provider, recording layout ownership only for the layout caller.
> 
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
> ---

Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
