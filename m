Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798598043;
	b=tUdAjwG1db56oY331H2PWpQspmvz556vJFWXnzSwDIKlpVQhhzq7+pnJBgLxieSVJhCt
	 QIh/+iBKJl8S0D6aa0l1Ri9WQAkwyXMc4ZKyfnOyh8/XveobyLIyu9ukBcVHzZqrccUSO
	 cO6yyU3t2Z+9wmy3EuukU3oquOCsh3e9LqolFGF/GDqNk+/lsNgCsIiNZbLVtOm6BaE69
	 cNoNMHGTlVd+njJZu4H9Ipoos307yQTyk+ZqQtzTshOhPDZyW0tV8HHwCt4x+O+vu0brJ
	 s7AsD1dwG7aoqPZT6r6pvkUOuf8G11m9RnX8RL51aGkY/QK7+eQIOtcHgJsuSnZqycw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798598043;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=dH6/YUXvsH3jYLQMLdjzQVvxb+ifyufSgBTz+qXFl5k=;
	b=Qn72155Nwwkqvp2sfkuP+gai2WC7VrGhkZ9VwJMOA3fxugDTnMo5zLjvEt2/Daf/8JAc
	 AkmLhYRwxCIc7V+iQ5L7W4NZgX5KAIN38m0AoJ4Iyjbz59Yx/QYzZ0NH6/t3qIUTL41ou
	 g3yPJmaUNVcignmXLvNjSNBYQsK/2YA4UKX81gKRSmFIjjE7fuX5PnKEr7juG+I9zM9Vf
	 6t7ri0lyc3hzjOYqWCLV8JMcsFBwGNS8TieKTIkulbXp1/Rzyir9smfdpym5is6O+/y7Y
	 MGKb7xX5lWsJZLkeWf/eYi6g7kPZAL+50tkW26euS2YdjoyTnMusd7IwJ9hha0IxuUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EJctCYAH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01BF3606A31F;
	Wed, 30 Dec 2026 02:34:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EJctCYAH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C4331F000D9;
	Wed, 30 Dec 2026 02:34:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798598042;
	bh=dH6/YUXvsH3jYLQMLdjzQVvxb+ifyufSgBTz+qXFl5k=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=EJctCYAHoRjJcQNTIOYZ8Qq/DptbElUdGXXTxhKss+Ppk6IA2N+/NrijvHqgP+A1+
	 dZra9Y40DNXpUdHLhNybtay7pblKekpTZXCl4FLWZoMvppSU+sMqWQpYO24e6WKIgV
	 nb3ibOL5vtKTGijN8Hw/JuWX/tRIht3IhykSrxXubc1fOxtYjvHS5iADO3uw8zWjaq
	 FB56AaIkTeT8SALo9TKGt8pFs6AkZ3YEq22laGNUlBy1LnBSzEEMDWxXrvNgPu0xx+
	 sLXEjO3AtQnZM9uk8AcDXUom1dYxknx1T+UWl9XP8LAtaDXU1aZQ9EI3s+XHITjgLv
	 0JI13cNAdcxjw==
Date: Tue, 29 Dec 2026 18:34:01 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Alex Guo <alexguo1023@gmail.com>
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>, Przemek Kitszel
 <przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David
 S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Paolo
 Abeni <pabeni@redhat.com>, Aleksandr Loktionov
 <aleksandr.loktionov@intel.com>, intel-wired-lan@lists.osuosl.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v3] ice: handle 200G PHY types in media type and PHY
 type dump
Message-ID: <20261229183401.4c7ef7c0@kernel.org>
In-Reply-To: <179800897210.3075337.13439309658448023989@gmail.com>
References: <179800897210.3075337.13439309658448023989@gmail.com>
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

On Wed, 23 Dec 2026 06:56:12 +0000 Alex Guo wrote:
>     It has not been reproduced at runtime. Compile-tested only (x86_64
>     allmodconfig); not tested on E830 hardware.

Someone that does have this device should probably properly test 200G
support and address all the bugs at once, not this piecemeal LLM stuff.
-- 
pw-bot: reject
