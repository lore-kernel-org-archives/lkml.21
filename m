Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797623330;
	b=QRjIpVKlHO+1O3qV513To9fZEzlgryxyoSVFuaYTHG/zNbowgdKEFVmCG6PPN4HRGQRo
	 cIzPwwn+upm2VcTTEmL5QGcfBwb2LKSMK1Qd/qXX94XNefGdmnJtylfUeWeKpptyuMYec
	 ajpZWkchr2JygR78Mir9opfWBR7sGCGL2e7V33eQh2i+jVY+0rHRJE0b5xNKyOgtC60H4
	 sLqYtEIAKjfZDddcvuRE6PacRbmsGn3qM8H/5RINi0WzcWwzYgpy3xvQ7zF/z4AIo1Rtm
	 IgRZaSqiOJpO82DRQjsL1Le46u9ZKYhXuugE5dEhQX4pLzYtEEl6yG9vIPf1kbEd4lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797623330;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=jzkQUhAP9EFiDIcsZjt1H9LZiZ2xje57jFKosuv7KBA=;
	b=nNUnkOCPMnUYJp+pZbSFKlrDyEsndjYRqnFtyTgkpkDdMq2fAv91HL1gH2F8YSgZnfsk
	 8rlTvyXSUz1MzVt+Lz7KNm1kssOY8Gu4woNmTPYDAJ00sCn+I1xghtm2GHb21MEf4dN75
	 MBB4ugGPc0A4NeI5Xf6N4njddwRBxZ5+wXh4JClfI9vfpejLeuqDAQPlTZXiioUEOaSxx
	 puM6N8beVwrMBCmPaIQAooB1BYXksyy7aVh2F+/pUUCyVoNz4If9wufSUlsdUgHhY6mPV
	 edWzbIwtpMBeXaDUKIP/STik2yxAqq+RbB2WrY/krLuBd408yjPjf39OyjrhF3zba7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HNqhhFyj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6460606A32D;
	Fri, 18 Dec 2026 19:48:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HNqhhFyj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 08DB01F000D9;
	Fri, 18 Dec 2026 19:48:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797623330;
	bh=jzkQUhAP9EFiDIcsZjt1H9LZiZ2xje57jFKosuv7KBA=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=HNqhhFyj1ttQMvsyWIVjuE6sR9MZjOYMpf23RO/f7Hi0PK1ASUxjB52c+VXFoU5Z+
	 /1Y9hZ9XkOeWyjFO12217JAeGk2zDa2QmJ78B5PsmE85Al9hosQ6zyCA/FlzSKQ2Wy
	 lwWbqfsjwNYiVC4n+6ppjyvOfXuZP/8L5fFJoChyTItVjEiNB6eTxc3y4GdSTWLNGS
	 96psKhhvgIqrVsad1gCHHeYwyDLtIKfJqAcFA9iDCl10AktzwO1h4qsfTMqKgxzG8c
	 bc/5JtWF4BsXiSb0rD3ntuuu4lsQiX30nAoJBCEWB+zdP4Fu2TSvng1Es3PlSm9/PE
	 EA2GPJorRgKEg==
Date: Fri, 18 Dec 2026 11:48:49 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Tony Nguyen <anthony.l.nguyen@intel.com>
Cc: Alex Guo <alexguo1023@gmail.com>, Przemek Kitszel
 <przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David
 S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Paolo
 Abeni <pabeni@redhat.com>, <intel-wired-lan@lists.osuosl.org>,
 <netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH iwl-net v2] ice: handle 200G PHY types in media type and
 PHY type dump
Message-ID: <20261218114849.7e7887f8@kernel.org>
In-Reply-To: <fb49e96c-1d94-4bc4-a57d-5c1a7ca35cdc@intel.com>
References: <179670319189.1332326.8872307673988752534@gmail.com>
	<fb49e96c-1d94-4bc4-a57d-5c1a7ca35cdc@intel.com>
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

On Tue, 8 Dec 2026 11:04:36 -0800 Tony Nguyen wrote:
> >      Changes in v2:
> >      - Also add the 200G PHY types to ice_link_mode_str_high[] (Tony Nguyen).
> >      - Drop Alice Michael from Cc; the address bounces.
> >      - v1: https://lore.kernel.org/r/179665804477.1184304.5098156870738807181@gmail.com  
> 
> Thanks for the changes.
> 
> Reviewed-by: Tony Nguyen <anthony.l.nguyen@intel.com>

To be clear - I don't think we will directly take patches tagged 
with iwl-* Please take this one to your queue
