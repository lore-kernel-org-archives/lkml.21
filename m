Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796020273;
	b=tZkcQVGFUepw/t3t2e+tLE3YNEs6WnXaab7CztZdZYE7i/WSUAO7GV+S5L1BIIMzgSan
	 vQSkMbB1JHLabIxxWiveoiSSmX3Xdf16AAFkJHI75XOuylfOL6FpH2swPUGZSBeqQ39Ld
	 1Jj//Qlwso4JhACuYuXdkBx4clqTO75qNWNpihxdC6b/rdlk46nixQy25FsvQPF/rw7Z0
	 hT2Bkg6Fm8oL+84QYUWO59Kmhjc4LHaL4u+pf+H+RmzxaOnoZIcypi9bhUrEqE60Ka8Kf
	 1yZeg4z1OqpAgWVaIKjeBNgcqiRq6sQDNjRu4e+8FvKnymdVxFB+MWfvCa9B26bo2mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796020273;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=guBnP2ZnkvBY0ZEutsX9AHATH2imQR21XRV70iY3n2I=;
	b=l4Ozhc9UHBxgS5LQfs1KAAuS5//G0eHVPCpTQJ0/lMKXUxY647Ba6dqhfkLpTq5N4XOe
	 G7yJjcUyAX/Tf6H9+EU9V7fCKQsCj5Q7Kk2Ltj5BIi2T2gwHJwIPCcvxA7s6eogvH3Cx6
	 INu9P13A+yq1YL2dK9L8bE42/vX/Wy/vzcSyTirT+cfmWrVq++M+Rjg1/cOycDMbqd1RL
	 3OP6/A29ftarLKQvGk6cOnJI0VsUyIJmGrOm8wW2dybsuN2btfal9brcKuDCb1/l0EpMB
	 ICjAQE9BHfohECI9S4ZsFcCtCaDAlpfRj6e3w0kOSPybO7rCWZPNLGSehHUQHjPJ44g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--atifashhar.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aakv+2+k;
	arc=none smtp.remote-ip=209.85.214.199
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52BB3606A331
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 06:31:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52BB3606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--atifashhar.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aakv+2+k
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f04053e460so85914455ad.2
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 22:31:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796020269; x=1796625069; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=guBnP2ZnkvBY0ZEutsX9AHATH2imQR21XRV70iY3n2I=;
        b=aakv+2+kHLr+HWdqHZZ6Z+e/okI8BOPlMdBjWky62vIlf5nGYsTe820GJBdH/qZO/C
         qzmg76H7wTFcY9SWF91NJ/VNwpAB2tHYCI4V95pZXL6sBYHQHHn+okLZ8P0eSM6i11ph
         vnu/JT0+HconweNwlv3+bPsU0BMxqinjrw9hH4i3Lj2fBnV9ZOxcsbgxwZQ59FgOA9tn
         NOzHB0EvYcEuA9EiV1VxB6EgE8YKytuKaSseBm1HqF7skBOIciMVLvAnkY25wniUErfi
         2hWOtUaqWaSBTIaJGe0N0X4B4ihBWop0vxvslDCxLImn/UJtR98z34JZLoEZK+tuAXxR
         mkKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796020269; x=1796625069;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=guBnP2ZnkvBY0ZEutsX9AHATH2imQR21XRV70iY3n2I=;
        b=jts4iGLl4xJc3bJLXBXPmscRC76Npj7ynsBQ8rtaXbYQLWelR1eRLRhjG54i9yElCU
         8Mr97sUsAqx22HK8jQJwpvRIBnQ3kvDqbGtVafhYjJHv3CyJS3WxiE4/PamR+OmhzQnW
         mpECMHu+rL05yjN6l7CNyojymfjNT07/3wIZKVuyyIzjnYhMaSU/mY251IWRD2CPwkfu
         9wZH/ZiWf1rKt8+M2bQ0tNYwk3QtMfSxh2ozCdn5zm7Yxdt/KxLvMnx4lhbr3GRiQ3Y9
         lVXZdKiF52bgr4gNHSGRO9k4o0MBVBhlwWHQYXFhKXL0T/fkT6xJm/YKafnh9e/crxZ9
         CoRQ==
X-Forwarded-Encrypted: i=1; AL+hErHp20sxR5QvTxEk+TuHoPdlpHVEUAorxfphxLiJGfLpoCuLR99IO0mGP8Bp/gEzdh0ghB5zqCjGbn5SOaw=@vger.kernel.org
X-Gm-Message-State: APuU4Z806bC+0Zsk3wQ7mjwRwuhEP7FbxuUXiSKPcBRWS9sSq/vYe8qa
	bLHtpFsadsd9AkDOFhBgAVAl7YhaNbHHnutL5h+m/tpbyGtq/9luVeAKuHGJqRv1EbXSF6CbU98
	fiSKPXTar+nOWYepUShXq4A==
X-Received: from plog24.prod.google.com ([2002:a17:902:8698:b0:2f0:2741:753a])
 (user=atifashhar job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:902:d542:b0:2e9:6790:212c with SMTP id d9443c01a7336-2f03f190776mr338342515ad.30.1796020268333;
 Sun, 29 Nov 2026 22:31:08 -0800 (PST)
Date: Mon, 30 Nov 2026 06:31:07 +0000
In-Reply-To: <20261120125631.GJ229695@black.igk.intel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261104133745.1432212-1-atifashhar@google.com>
 <20261112145238.3736264-1-atifashhar@google.com> <awBCclrtdWSNHl67@black.igk.intel.com>
 <20261120125631.GJ229695@black.igk.intel.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261130063107.3947458-1-atifashhar@google.com>
Subject: Re: [PATCH v2] i2c: designware: Release slave SCL hold in __i2c_dw_disable()
From: Atif Ashhar <atifashhar@google.com>
To: Andi Shyti <andi.shyti@kernel.org>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
	Mika Westerberg <mika.westerberg@linux.intel.com>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	Jarkko Nikula <jarkko.nikula@linux.intel.com>, Wolfram Sang <wsa@kernel.org>, 
	linux-i2c@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org, Atif Ashhar <atifashhar@google.com>
Content-Type: text/plain; charset="UTF-8"

Hi Andi,

Gentle ping on this v2 fix now that both Heikki and Mika have signed off:

On Fri, Nov 20, 2026 at 01:56:31PM +0100, Mika Westerberg wrote:
> On Fri, Nov 20, 2026 at 01:52:02PM +0100, Heikki Krogerus wrote:
> > I don't have time to test this unfortunately :( But it LGTM. FWIW, if
> > it's okay by Mika:
> >
> > Reviewed-by: Heikki Krogerus <heikki.krogerus@linux.intel.com>
>
> Yes it's okay, thanks Heikki!
>
> Acked-by: Mika Westerberg <mika.westerberg@linux.intel.com>

Please let me know if anything else is needed on my side, or if this
looks good to pick up for i2c/i2c-fixes.

Link: https://lore.kernel.org/linux-i2c/20261112145238.3736264-1-atifashhar@google.com/

Thanks,
Atif
