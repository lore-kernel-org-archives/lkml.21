Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796010066;
	b=FGn886JqQOf/RBCjuwLzsBwH7BSTqiL2w5lM37so9p4agRWatxdP552SMA2TR7Kx3YZc
	 WLzjVx86EUtIacPnr1aE9DoXC1FRpTgTbqy7JfqoO7caDgAHXnk1nszlKhEa/bOUm5lM+
	 Wa1DcoK09gu10cs+agh6bRlLnlzFuPhxK6kwWy3OL1RQxncZVH+goWX+vQwM4d5ug5pSl
	 Bvkte6am8NSh32aUmbzNnLMqnhmRWHERtNz3kxkiQyOsPOViTIVIbvCJz98CycrJlSD6r
	 jeDpy2brwiXlrtlWWeEo+T2IpQ407ocIcaLg7DnEImoexLcK0uQLnsHqK0mzUNzT5jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796010066;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IP7mP8ntLhLhMo80XDqkr/knH2FpU8D0LKuEcHX0VSk=;
	b=PNQ2l3sDAkpxRx6jxNrYRZwq7U6KJFe6hmdusJC/Wtp/TSXkPECg6e/kaTihgLcVIUxd
	 udLkuHGc2oflXhkrGyU53A5f4d318Bb5WaDIrWSjMzr+z0pctA8WKbBcy3wrayV6pXNt1
	 9XwuNDIIxkyguV0kiozgtX1qOEPmWwno98BNhURmKfvzNehr/kQqkxQk/pLa2OcDKVc9Y
	 zLFEXhxDHleJYlcCY2qPBIL1L7pil6Aqt9eBJ4ElM1/D0RZmKz6QIccQOm2H8BWj17CeZ
	 vAwTWZCT0v9GsNS0WvqkT+oxziSS1RHJqz5b7aKmJ/aIpMRKWbYp3dRf0gGNzcwYbqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=hq0i7rko;
	arc=none smtp.remote-ip=111.22.67.139
Received: from cmccmta6.chinamobile.com (cmccmta6.chinamobile.com [111.22.67.139])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4794C606A33F
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 03:41:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4794C606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=hq0i7rko
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=hq0i7rkoPGqxY/UEQuek6sWeXnIcpru7GrlkY/MPT7uFAMsG6Gr+n3U24Gomygu+O106qjbYAe1IX
	 Xf7h8O6SV6ia02OI+rXVV7rWeSxu2hYQsEAcYd7iUA2buT8g1NxtLl/XO6UUzRm7p1VS0Tc8GXBK2t
	 p3G/kn8jl+9yoYyg=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app05-12005 (RichMail) with SMTP id 2ee56b0cf04592b-73a94;
	Mon, 30 Nov 2026 11:40:57 +0800 (CST)
X-RM-TRANSID:2ee56b0cf04592b-73a94
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from Z04181456177947 (unknown[10.55.1.71])
	by rmsmtp-syy-appsvr04-12004 (RichMail) with SMTP id 2ee46b0cf04661f-e4af9;
	Mon, 30 Nov 2026 11:40:57 +0800 (CST)
X-RM-TRANSID:2ee46b0cf04661f-e4af9
From: zhaofeng2 <zhaofeng2@cmss.chinamobile.com>
To: Sudeep Holla <sudeep.holla@arm.com>
Cc: Zhao Feng <zhaofeng2@cmss.chinamobile.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] bus: arm-cci: fix OF node leak in __cci_ace_get_port()
Date: Mon, 30 Nov 2026 11:40:54 +0800
Message-ID: <20261130034055.1344-1-zhaofeng2@cmss.chinamobile.com>
X-Mailer: git-send-email 2.55.0.windows.5
In-Reply-To: <20261127074222.466-1-zhaofeng2@cmss.chinamobile.com>
References: <20261127074222.466-1-zhaofeng2@cmss.chinamobile.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Zhao Feng <zhaofeng2@cmss.chinamobile.com>

Hi Sudeep,

Please drop this patch.  The leak was already fixed upstream by
commit 810ccc792193 ("bus: arm-cci: Drop cci-control-port node
reference in __cci_ace_get_port()"); my patch was written against
an older tree and duplicates that fix.

Sorry for the noise.

Thanks,
Zhao Feng


