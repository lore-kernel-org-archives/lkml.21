Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797711376;
	b=l2qYU8kDWK8zsOnJmAqm5Lzu9VHK8Mr10ln0jhBZxfzQYwnwFlx399FqmBx2Rq5w6fnd
	 CJ8Q/CznjtBa6pF3ulBlzEZPxNvn2iLVT9h0+lthcybSaIWDHKTaPWi+YQC+BUqB0BnJb
	 VTwMUEyMWNc4otXNg1kf7t6EwIg3lPK3GMnNlPkg5me8ZUkzBZFa5OansOGvYtk6xli/C
	 yLIw0kFW+F1TmCYGd8dEYcikrXNhQ9RvXVsqDrEDA6Z6aVo7fFN2IJivpE31Ox0vvJHpX
	 9Hy2hcLaEfl1N47r/2w1/eVuOCajgc/mWx8Az7lIGQg8ePhH2q+4iw1mZ3txycP8Lng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797711376;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=TZN6u0gU0KMKUWuQhhAv80NSiCfuzRaNhg43/XbknKw=;
	b=4w7hwtlBD5CM6HSJlkOi/LkFQfFasWpcfKRdAnVHSjg6Wr6ycY7YDhykhFqAk8DBPeBp
	 PgKx32giDqZamR+qyqBuY7FVN/EVeSu0FSKeaoODD/Cw8Vgmx1eZORKtyd332P+rvok7w
	 2o6uG0c1e/XXrRPOkQQpEmg6I1xHOaS3fBR2F9nJLLebdr8QC3QqRSbOzqku+iAuQHAst
	 AVwGBxTaZGOLoB6rtI0pz2TaFHz01wpEbvnpfxV5LS+Gu7G+g7WOU/5B5HYj+tM4TDGY1
	 oiBvdUSrl1M9Qg4ygr3aZL2hsEjFPelRWfE60ZL529qza3XHssyNxkUg2yjbVGCpKoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UD+0gHI9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A927606A332;
	Sat, 19 Dec 2026 20:16:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UD+0gHI9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 94BD81F000DA;
	Sat, 19 Dec 2026 20:16:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797711375;
	bh=TZN6u0gU0KMKUWuQhhAv80NSiCfuzRaNhg43/XbknKw=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=UD+0gHI9Ulox1Od2M13u7OWeLYKgTL2OM8J4KM976q9wzCYn1ck81Wf218ARMsisr
	 2crBNOstFsO7WMT7oe5UDrgMeFdTqq2PVAd/HS4IPCg1NLw3Vk+fMSPA0/u0YYQJFf
	 bHOdUCR6LSn0twCot2otPcdI3NSS+MvYX7BWuILZ9pNJKw0ENhd1MpJXPP2cy6TRMT
	 fhmc8vhESohzS1XGKlix6zqiCD0ZzPWqwprvetn8YrVFwwFMvJE3v9ZQeET9V3zPH5
	 OzyxAVQYgU27XF+DqjokK2+sWdK4i+O1liysnSMwrvhtQmKIdQU22TNx0/9ZSvpGHj
	 NCKjN1ENHtHSQ==
Date: Sat, 19 Dec 2026 12:16:15 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Junlin Li <junlin_0118@163.com>
Cc: Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>,
 Russell King <linux@armlinux.org.uk>, "David S . Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Paolo Abeni
 <pabeni@redhat.com>, Richard Cochran <richardcochran@gmail.com>,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] net: phy: micrel: protect rx_ts_list cleanup with
 rx_ts_lock
Message-ID: <20261219121615.05922075@kernel.org>
In-Reply-To: <20261212105440.82930-1-junlin_0118@163.com>
References: <20261212105440.82930-1-junlin_0118@163.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Sat, 12 Dec 2026 18:54:40 +0800 Junlin Li wrote:
> @@ -3305,6 +3305,7 @@ static int lan8814_hwtstamp_set(struct mii_timestamper *mii_ts,
>  	struct kszphy_ptp_priv *ptp_priv =
>  			  container_of(mii_ts, struct kszphy_ptp_priv, mii_ts);
>  	struct lan8814_ptp_rx_ts *rx_ts, *tmp;
> +	unsigned long flags;
>  	int txcfg = 0, rxcfg = 0;
>  	int pkt_ts_enable;

reverse xmas tree, please
-- 
pw-bot: cr
