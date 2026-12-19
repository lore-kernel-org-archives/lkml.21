Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797694365;
	b=xmXWB4KyCWpBYRv+F3m9pMJxdUe8UsThPxQnSwtYkEarRvo3eXD+rWktWgXZFicYCcae
	 zccwTf7oNlXEDCHnZk8IbCbHqIZmogGZ4WGFjkekb+ZBKBUqB8KwC0GOuxlFzhlmF6UYB
	 CfiIWeStzgX3TxYWKkUqiTsuOanMYo4XC6wMlnbOMn7aLxELM/htgO5ZtecLzSYxzAm28
	 ipCjV3+PmusZFk8bPFypC4yLAglY6idbI5maD4I2ar9FFPOJ+P3VhY5KCyXqxLSF4zcRp
	 RppsnCpj3WX9zVyIjFPET16xX2k8j4P0D/TahQXRsdjUuBolTCe05YC+FEqg/4mwPOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797694365;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=MN5cKCwFIn9efhnRrsG/5NmFLM0JI4s6DsmxHQA7JS8=;
	b=m2uDi6DxfBiv70pUms4F1/NhodDHXvO0jwLl/AeAL8RRYhwg7mzZ8v3PbiKOEPRvERug
	 5NcUhg2KfuNxuZVnB683Kb0KLYAjZeaVGLN8GHlZGrPnPw57C/CRFH6WW5UtXBOeMUvrR
	 RA3olO6nOzJr6aMvS9BJBSH7ljejr5GctlJOZWl5zzMT34GaiZcmyrvN2/lB3kRH6ntKk
	 Tba5FBvUOgCE5rrd6peGdTkA3Gv2RjG7hLx1B8Yg0PcsT4ZsMx/tOO0nugfpmtzh8Oe4R
	 zF/32kd/L46m5Jih36XFAhCNR46GnL3VWsQqE9ujnCDqu7+XpSxoR78uTWBw8DRmQiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZOmha7Qy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C913B606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 15:32:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZOmha7Qy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1652D1F000D9;
	Sat, 19 Dec 2026 15:32:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797694365;
	bh=MN5cKCwFIn9efhnRrsG/5NmFLM0JI4s6DsmxHQA7JS8=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=ZOmha7QyFemWw2mimXVXwqqDGlC/bZNp+w6Rv2HPqSSwU0qZQrGiArPb+FTeoGWyb
	 XSYjquevi/OiMwL+z34NbLbyRka+1TxZCM7coBNDA3LqsfKAi+vi/Jpw572bsKOb6e
	 S+eVl1/ggxKcU02ywM7uBqKCqAxEgY1XEVDJBlNAGNDsg7pcUw2iu2HP9Qys0h5K0D
	 pkm2AxmcBfZCaDp2EMEW43q1vzZN2NuD1Gi9pqxeiEc3F4eczc0MUQJP/8lCt9PfTI
	 x69Fhxcoj1y9WtYfVI8XHFEU+fmR+Gk1OseIa4zzyCfBoah5XVgSNav8j3lY/sfkXT
	 ctS5dghhHihgw==
Date: Sat, 19 Dec 2026 05:32:44 -1000
Message-ID: <d79b9b53cb748ac0a30199c4a024abe9@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Christoph Hellwig <hch@lst.de>
Cc: jiangshanlai@gmail.com, linux-kernel@vger.kernel.org
Subject: Re: [PATCH, resend] workqueue: improve the draining/destroying warning in __queue_work
In-Reply-To: <20261216073837.818978-1-hch@lst.de>
References: <20261216073837.818978-1-hch@lst.de>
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
Content-Transfer-Encoding: 7bit

Applied to wq/for-7.5 with a typo in the description fixed.

Thanks.

--
tejun
