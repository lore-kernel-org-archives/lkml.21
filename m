Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796575525;
	b=xxulCVw7tMb7PM1QNcpSsul2oWEefVldE0G5+latQX/cdNeRpiPlnrL6sZG6na3JqG2J
	 kdmXnEjA+2UrYQr+WT8LSGT8kBn/Dh3XTpDHKs1qnsAJtlcHj6EViphxTj7zgShOymlQ2
	 P2XNA7SWcNBns5BzwWea5dc6O1rA32h1PVqaEpksZaJ7AMdW4d1xhNXp59vl3Ckz8R4xg
	 o59cgW8Qr0zHhUgYS8C0YRS8aS3gEs790rMvNlkYG+YZ9ESSBu38QIyAV/vgigE21smKp
	 jD7A7ykI+/uSeCGAaNeVHkOKJ3nPQvuKsEEWaj5N8o9/7G+TG9qcYc2cPe02oYy5qTQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575525;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=WZljFcjv72wQz0cU5P36MOc8i/lzNuR6pjx0Vt5rIVA=;
	b=moILhB11LW15sTFPfX3oNN/GE4f83TcNpyToMxCTNaIxwvLUudB1w45H+xOerWeQTvS9
	 RgPtGxjW6Ut/eI8AYm6zvmOC5ocq/yci6Y3JdFpxOWYc9XV5BrgpCOTdom1E9M1n7kOYi
	 9+Jr5xUVmCjmRz3HC90eXXkEb/nN4AaAi1yBFfotETSNBD9LeRJTygm3J03P53GhyjBu4
	 0wiT/1A0/mmg7cNwGdodp3xf7QpjfEraDt7NhY50G7uK5sM2NG1QRCKJ+FnhyNL9Wrgkf
	 zzqJlpUKKrW0zsOrwMbZzqR0mxc+mLzKJefIU3GgcvuYjg4lSfzB0GAqFxddUE41C7Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=IPNSczPn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8846C606A324;
	Sun,  6 Dec 2026 16:45:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8846C606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=IPNSczPn
Received: from ptx.office.stw.pengutronix.de (ptx.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::109])
	(Authenticated sender: relay-from-ptx.office.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id E83642027D6;
	Sun, 06 Dec 2026 17:45:22 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796575522;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=WZljFcjv72wQz0cU5P36MOc8i/lzNuR6pjx0Vt5rIVA=;
	b=IPNSczPnzKs583oYvquNQM1W4xqIO2Ymiy059yX0BNtS3k29d6zUHJeD4FGjCGvjQMMfE1
	oitFs3Xja9HIa0xX+SKl9UZCcytSPw+//PY3E5B7eKLfGWmA8hch5u1TSTh+XG54nvR23C
	mRHO4MSzVuK65R5pklmOW5t2i43nH8LZZzL3FGhfA57cCqzzH64Q9RupEkxvspQzT8rg3a
	bjG3XIb3ptjXAWTUSpedvNG1VzcRhMxWuiQW2nwqtFOGtZKnFfBPkqqjOlYZlnf5Gj1J7G
	Q4HAXRV50yoWSnwKQAee5bwVZnvpadxNPuFI+BWtEJUIiIW/Lo7vSjJr4uK/nQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796575522;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=WZljFcjv72wQz0cU5P36MOc8i/lzNuR6pjx0Vt5rIVA=;
	b=WCSuffGWtJKTkRE1l3I49fxdK3E5A8wB7JosNAPHCIQo+CUg4cl7ewxHfPTz5D3URhVo2l
	01WdAEzCc11IvF2lMOzFcMCHmjKleEhSAiPF96dcz8q4kK0aV3vLEKjgCtP49kNWPP5L5m
	Ii9gqPqvjihIcSl2ZVXsKw2y04iQsftqV38rA1N/Dykc6rn9XhG5oKOlAjiK38IFsCi7iw
	nIhKF6i61fSCXgT6Tx8WXo/pQXrhL5mDZsq/UbhGhH4VJvVXgs8+Dha5Kpye4sux9J2hNw
	otNQL0WASn/vswJf+Oj8PYXUwjjpN4hTVrDcPnN7ncLKSuaXcK+hO4ug1gnz/A==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796575522; a=rsa-sha256;
	cv=none;
	b=XJP3LeJmrbnq9itypA1OOO/PzOi2d5Tv6tIWDVAv4Y4OlLVNaABkvoSP+ytFZUZ0jtxK+7
	Y7ClCxe+htvQkcIoCzMkz9/4TkVsbkgSICkH0DX7hdZ6kAXnhEs5mLj5ZunyXppvyrU/is
	tcIONup414wud8Na47J6/z7bsuWu9/3PAxDKLqOUW8KcODtIPPkB7qau4o1fETyMs1EMsQ
	7ohlG3xjn5mfaOOuCJ654kLo+KkKdn9vBN+s8qqpVXOfjwXBnMGcpzyc8OVBxQaxgxHaQ4
	MtWlvV+eRbaYbXHnXIutCyU1U2NvdDuePv4NbloM1H0zsBVN0ejTPvGZS4cQxw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-ptx.office.stw.pengutronix.de smtp.mailfrom=ore@pengutronix.de
Received: by ptx.office.stw.pengutronix.de (Postfix, from userid 1058)
	id CCA401BF919; Sun, 06 Dec 2026 17:45:22 +0100 (CET)
Date: Sun, 6 Dec 2026 17:45:22 +0100
From: Oleksij Rempel <o.rempel@pengutronix.de>
To: "Kory Maincent (AddSecure)" <kory.maincent@bootlin.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, roman@damex.org,
	maxime.chevallier@bootlin.com,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
	Phil.Edworthy@addsecure.com, devicetree@vger.kernel.org
Subject: Re: [PATCH net-next 5/8] net: pse-pd: tps23881: Clean up register
 defines and comments
Message-ID: <axWRIgK_kiLgeeQd@pengutronix.de>
References: <20261202-feat_tps23861-v1-0-7d8320369817@bootlin.com>
 <20261202-feat_tps23861-v1-5-7d8320369817@bootlin.com>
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
In-Reply-To: <20261202-feat_tps23861-v1-5-7d8320369817@bootlin.com>

On Wed, Dec 02, 2026 at 03:08:12PM +0100, Kory Maincent (AddSecure) wrote:
> TPS23881_REG_DIS_EN and TPS23881_REG_DISC_EN are two names for the same
> register value. Keep only TPS23881_REG_DISC_EN and fix its use.
>
> Remove the unused TPS23881_REG_CHAN1_V and TPS23881_REG_TPON defines.
>
> Fix the tps23881_get_of_channels() comment which talked about managers
> instead of channels.
>
> Signed-off-by: Kory Maincent (AddSecure) <kory.maincent@bootlin.com>

Acked-by: Oleksij Rempel <o.rempel@pengutronix.de>
