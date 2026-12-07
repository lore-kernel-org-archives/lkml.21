Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796651892;
	b=5QUMjgtrMEzJarYSNK65ye0uyZBEeaDaWrClGoUyZB6MNp50tT7LEboviZnuhVJAKXN8
	 gLzEE3GEqN2St762zJ5hIKHEelw9PEj6nHYHkozs5KMr24Wruj/b1c6KK/RtCoxaqYs4q
	 9jh7eFgmcWHOkQGCz4kWpXDWQxXV5wzce7AcqUDwagrCvH99YM1BHtTDCSGOui2pTpXlD
	 cLOJATIOfDHFC/tejjiBkGBjamlSDgUanQuQ5J0NqqK9KhOI331+z2I2IW1kTqjpUY1PI
	 EvY25sG5s+0e/eEPqiD8XzuAyvdLy7LNnQ6SflBcSem5iKCv5LgI/qwArqD+kA6upBg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796651892;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=TiXGxAJ7TbOgwH8zsZ6AuY3INNzF2dO30/smq4mY4rE=;
	b=GP2rSm5uTyy37RkNYuV826u1wnQ8vomfdZBqCWuapxC8jHPnsE9x+xBnAxtaqSKu+y0g
	 5L6CzTJa4aUIHTozlmZ3TL602Qpu+rGraoKqkbdLkT7YLXeWQXu9R7zPLKlGWXOzLo1aE
	 rER64sk1Oz/+nN3OFIHmgLKwsqqYw+M0SryzF6rn0IlZtX60Nlw2d8WcolzTcMaGO2On4
	 vCdkBessMMALyRGqagZvkMnuXCIMZ0qxKOoYrpo+Ot+f1Osd53IStSUgb+J6pNhC0rh+D
	 98bvxkRpWQZzdXoo4cRi6hju6THC3HKQDZNlSmBL0sYpxOvhUEkg1YxYzH2yiF6aqgw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ti8pIgzq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F29B4606A335
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 13:58:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F29B4606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ti8pIgzq
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6b8a1f59d5eso4133427a12.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 05:58:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796651890; cv=none;
        d=google.com; s=arc-20260327;
        b=aRcrNuJwLXxGO8/5DMfRP294r4EikMF6ISNRaFa9gKCEACV9Eo0EPBgUWzNNnDSMnd
         Tv0Zy664RSgrYoF/ea+cDNAM8mHJmmPO5Y0c1VVKulKm0Ry2TETJws1VOla4cUOGwlol
         aWNvoMGBMja/KFYK474h1JaqLSstkGCxgYG7SwRtmlL98cFgLdG5ai5c8ycDUCQ6lz79
         Yvi3Xzod9XumT+x1RE78nXV0Kb4rPM/gsjm1CGwXHaMjA5oeW8lRM0EmGceL7e+pMt4G
         YePbQzZoTwEKzbA15uEv0UpvtkStqaVe75H3XKSRyPx7OssJrKVWd4hOgsr6Tw26W2HU
         w71w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=TiXGxAJ7TbOgwH8zsZ6AuY3INNzF2dO30/smq4mY4rE=;
        fh=mhqQEUxlhhjFXd6veStVLE1X5mITXXA1wgbltN2Fsl4=;
        b=qdgO2tMtGwPF7mLyn/nMM0exwUf56xRtumqGCV0bMpQW9hnoLUJHcoqB2VWgIv4NGt
         VrcwPrVmMS8v97W030UB96yhKlbkrOPdVg09c4Rx0Z92XL790AioW9aTaBLhJOkN/p+K
         HjIGSrXhBc0DA+QLnZia28gmkgPE8ZrW/LrzEcVf/2ejc8sZsbgaFtNNSDSQWFKYLVtX
         lY7ccjtIDTKc6pXK57m+KyrPGK6DH5QBs/+SvRgQ0GKwuip/NdXnzUiphKR8HdHk3idj
         rSKhtJIA2GU4R+2xla28fJugcnW/CckR4zMl74cQvl/MZY7IHqyjfwXwNpeKPghpHvgz
         TvwA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796651890; x=1797256690; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TiXGxAJ7TbOgwH8zsZ6AuY3INNzF2dO30/smq4mY4rE=;
        b=Ti8pIgzq2nrhngCf7sqfhSt1lmkimOHn8SOoaI78phkMZIJhTDLKR67v1Cnhaw6l/B
         HYqRuTEp6aMGejvcrG9NhVKhLVvrhjt+JE1q1fe2up46i1Q3z6zmrCycqd0Z8Qp7vGS4
         VaiGnuL22ZvlweGWXus0fKocIYyhbdUfbyplnGwoL6y00PcWZIzerm76RF3u6jhTXWC1
         OZRyO7dpn+e+h6oYQB4B0B81uv676m4iZ7T36wMi2BIXG6ZkE/SnVQnwq57UYFHSVCKL
         uAqTdDKSaMxhuzJECBEKl2uBDEv4f//OSXjLrX/U7UOjZN9P9IGSkoICX08WxpPjmwiq
         Pptw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796651890; x=1797256690;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=TiXGxAJ7TbOgwH8zsZ6AuY3INNzF2dO30/smq4mY4rE=;
        b=FBJO2kw16f2E6ch/k/o3ZjDQbMaqCVqJfGW248Npz2sUC/+H/5c1tVZsG2Kq8BY/qr
         OXTWd/2+1FxJ2VyQKgSxFg7xHO+L9skH+5pFLfgNl9cP9+9Y0ozScRi8fHLgiC+tJwnU
         rd2i72fUq93RUFC4HZpMVvIn0jnrWwDwHxn/reo1d3UYrItSkkSqLNW+Jaj7g6NfiTKa
         ApKroSbG/Mw0MUbAJ5LrO6ECGj80f6TdXHB4Kq2ghBMEHK0G1+lC+42IU6M3d1RpLZIK
         OvuOMG0Y4V7jz9lJBi1b4ycYsXxueYD+7lG+Dzw0n9+SbGrUWzf9tAOp1JphQSI6OVdQ
         Y/oQ==
X-Forwarded-Encrypted: i=1; AL+hErEZdlkOBrit/++vv5acGWZKEdARdsoyNMAXYpbJaXjZ4vlE7Bt3kknKVntLiHU4mJIg9PX96B7hD2Puk3M=@vger.kernel.org
X-Gm-Message-State: AB4q+uGyamJHHzCWyDw/Q+yZfI65Rj2hih78n6lJvZQedKdbNoSjFB1k
	XN5n9TSWp6eDHXMlfpavCglrQ9S76cAoGuJ58zQc+xirH1BpYE2+dYRw6RNpP72drrMXG2RAa1t
	UA7A6GnY8YgnWPb+sTwdh06aM0DYQO5A=
X-Gm-Gg: AZFdTZcuMqmlqcH5cfp0bDfbcmWaChZIFulfJNOkVcPGXdJtYakXoKk+zMJ5F4a+y/g
	CMmTafJYYy0DpjSFx/MmZO6qq/id3K0+TDJ3wWIwYdlmGyCI76PlFVxVkZO/pyfJoKPATjfetL1
	C0bBb3vjbduBIyFF5H7eLYOWEJnE8SYQtTVzHAP6o7ORmoSfaM+lo1SEkrOPqz79d3gkwWUbOAa
	X6qqHWhCVf+4kxz03WZZmmRXjVpAfrB+YJC3WDMpSL2cjTFV1F117dwPFh2LrrmokQb4LRK1AvK
	jIgaYU3/etrGWdx4vSAGFURJahdVKe73eQNUZkf2heq5bDPjFvEjmXm2xTiZgD4amajjEzx02zN
	9GIOfe9CWi21BAqVGB0/7FRaYKt1HErXmnUL/BwI=
X-Received: by 2002:a05:6402:c9e9:b0:6b8:a703:8ffe with SMTP id
 4fb4d7f45d1cf-6bcc04e626dmr5424088a12.5.1796651890090; Mon, 07 Dec 2026
 05:58:10 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204204400.87468-1-technoboy85@gmail.com> <49123dd6-86b4-4e3b-a9c5-47d462f49954@gmail.com>
In-Reply-To: <49123dd6-86b4-4e3b-a9c5-47d462f49954@gmail.com>
From: Matteo Croce <technoboy85@gmail.com>
Date: Mon, 7 Dec 2026 14:57:33 +0100
X-Gm-Features: Aa3M54rtZE168Uzn0BOqBIGCfQZXMFLNBb5Y1uQRtuQbSMbDIPgg4Mlzdsc-LZA
Message-ID: <CAFnufp01Ogc+9U6s7WAqZfMWRjgFtTgK=cezc3DQUfMrCaPCQw@mail.gmail.com>
Subject: Re: [PATCH net-next v5 0/6] e1000e: add XDP support
To: Mohsin Bashir <mohsin.bashr@gmail.com>
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>, 
	Przemek Kitszel <przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, Jesper Dangaard Brouer <hawk@kernel.org>, 
	John Fastabend <john.fastabend@gmail.com>, "Nemo D'ACREMONT" <nemo.dacremont@dacremont.xyz>, 
	netdev@vger.kernel.org, bpf@vger.kernel.org, intel-wired-lan@lists.osuosl.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Il giorno lun 7 dic 2026 alle ore 07:05 Mohsin Bashir
<mohsin.bashr@gmail.com> ha scritto:
>
> It may just be me but somehow I do not see patch-5 in the series.

I received a SMTP error back, I'll do a resend later.

Sorry,
-- 
per aspera ad upstream
