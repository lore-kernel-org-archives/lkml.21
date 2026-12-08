Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796763506;
	b=yYm80IFQZ/Ih7oPc9o5H0QLsgKDUjtXz4SKkDYaUcgVYFI/vX8JvGrTidXSqikiKf4C3
	 4PdcIuvBNtK2BPJntvSh21rWTvgjuIp0qEuMLgjlBR5iTDIdXCm/rHLdfXYDyiorvWlIB
	 1HNYCezHrp2sEJOLvWqLs5nXvcwcomkPrdJ0bbZ8Y13j/LKqz5/Dlf7r4kKy4G0Bsbhxk
	 SRBfb7cXZ3/v6KK5nhQuhv4t6ar3/4MmP094PCAaE1U4q1ebnI7LimTnT1BCE0Aehe7Ma
	 RuLH6QGsmTGIlQcmru6LcVygwpY1FEoRsqGJ88S8NJ+zD/K5Jt8i1wsfkci+zVw2bvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796763506;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=kTEIiuB/DWSveUPYfH+KhhL9qRC03K6kvLKDN/NSpSI=;
	b=U1Kkw7gf/AhytgOLIbwTAQyjIi41CeuV6iwyIyXxruO6bfIYCJrvsoVvTJi5ZQwFaytf
	 SFuLAvl9hfXX05aNUOa6fr92UeSD55Q5eJmQYjLd54l/hbAofkbUXW08QNLwcBK5v1psb
	 5Oj8nK8xCWzxt5XKiUJEOFq5t0VrzZl6iLD3HFmJrQIHi/n9tu08fsZNJOuw2BMe7tknJ
	 /LQs6Qbp9NRQ5pfzbxHzbAORybzAsrJSg/uy5QwBD5HNX1myiFKFeHFZ2Mx0QN4wEypx6
	 olu4tJYUH+FjU/d8QilFNKhYfTmFN1cw+JN1NvbgDAVfCQJO1unCjcCgIGgg5Gx9xzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DCmcMpmK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B08D8606A31D;
	Tue,  8 Dec 2026 20:58:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DCmcMpmK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 007F01F00936;
	Tue,  8 Dec 2026 20:58:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796763506;
	bh=kTEIiuB/DWSveUPYfH+KhhL9qRC03K6kvLKDN/NSpSI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=DCmcMpmKTprLfSu8dA3Z7p5Snj96VOBotMv9r7VqtX5MpdK8AtYezuq6K1aE0OULb
	 jkQXHftaNm+P/P1/cBKbxJqwsGuOdW6obDHn7Ri/m1W7z6EcuvTnWNWT1slKQslg0e
	 Re433js36CxwHksQXxg85IDwz4sQYDsbE7iBi+Ag6d4ZvrVyE+NJcQOl0rSr99pOXW
	 CUlbRO3/RZUonbfJlccstVVzm+IsBH98dI2z8pDpD97Hyvp7VmPxjD9f4/PpgzoT+R
	 +TWqghwCGwDqUmmwaSqIS/BhmW0Vs3ocLqZJltW9/Ui9J90VyRuXZfvmsakrS2KNni
	 fkNRsImvWL4sQ==
Date: Tue, 8 Dec 2026 14:58:24 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Cc: pantelis.antoniou@konsulko.com, devicetree@vger.kernel.org,
	saravanak@kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] of: unittest: Remove populated child devices on driver
 unbind
Message-ID: <179676299933.2453583.13162087770702135172.robh@kernel.org>
References: <20261208111734.2421614-1-202300460064@mail.sdu.edu.cn>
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
In-Reply-To: <20261208111734.2421614-1-202300460064@mail.sdu.edu.cn>


On Tue, 08 Dec 2026 19:17:34 +0800, Tian Xuechen wrote:
> The unittest driver can populate child devices for a nested test bus.
> Unbinding the driver while the bus node remains in the tree leaves
> those children registered. Use managed population to release them on
> unbind and propagate a population error from probe.
> 
> This issue was found by our static analysis tool under development.
> 
> Fixes: 6b1271de3723 ("of/unittest: Overlays with sub-devices tests")
> Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
> ---
>  drivers/of/unittest.c | 4 +---
>  1 file changed, 1 insertion(+), 3 deletions(-)
> 

Applied, thanks!

