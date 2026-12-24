Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798127660;
	b=ox9WdRPAisUfwP2t5nmPdglM4v0HpT80G7k0wVY0mQAHf2tw449PmErayJyO79Iepe4U
	 LNLtl2Lhc2S72eITzeV8KNQ6kbxhRz9FO9vnxlQKVvxJ2GdBoTTMLQuwSTVEmtG2LQWIS
	 FhSoFnLzZTXj6LF4YuaJinZCGFgNni9wZynq14krEIRg5sBuRC+dSmFAq489aboh+7dBD
	 cLYSE/hwd95CnhADoO40+blz9q2ZvI3FLPA8sSxB51Cu4WhlLVuGmolnzeg4+ggGWYBhi
	 q1zfqp9kx0TiNMgj/HRzZD79OybaYoYd8bSYJTIyGsaAENEvMMrmHUT6P4CHQCYhWug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798127660;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Mime-Version:Subject:From:In-Reply-To:Date:Cc:
	 Content-Transfer-Encoding:Message-Id:References:To:X-Mailer;
	bh=KGZLXPH9egl+Yy4JXChcPgdWr2Jm9CYIHP9kcTJiuYM=;
	b=H7ZhUFoQMPiLoi9skzVya4jtPR44a9/+09xRIEOFR8q1j1Ab83FnOo6+ayKrZ2WBk8yg
	 HLDAYxEUDxJhYtGUHFpeMW1ojABjvFz65ajdqNes56KtoYhp9tYXSWZbw1kw07v+v07qF
	 i/Hrc6y3vYFeo9kulZgXuxVTHSZQa25WBPZUT8rrQ+idunrncihpPqfydK4Pt+qaWx/Iy
	 TPkmbHANTO9jdjvBjvbvY97px41RajlVzqfPW227Xel43hGKFvHTPeqfOtAc2iyPa+nq/
	 yhDSOiuPNUkunMEcGt9vKhcpdGBhDrUPem62MEEq1rJO4HtODbiEGzoe0z46ibXXgdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vGJsumZM;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5464606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 15:54:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5464606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vGJsumZM
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so20375615e9.3
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 07:54:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798127658; x=1798732458; darn=vger.kernel.org;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=KGZLXPH9egl+Yy4JXChcPgdWr2Jm9CYIHP9kcTJiuYM=;
        b=vGJsumZMWUEAP06qx0AWGV6PE6XBbjVOoNphnemQYG/jVykmkpGMRNea/0IDMB2mOr
         mHQa32/8F4MfeeKrEOzd9VQYapRy9UhGb2QQqXYTRNvrYnzZxaKV3pDfIFC+uvMltofj
         Pop9e4iu60nz/HMXqQuA3QwWI8XoRIfb2d0aHW2hGm9bygaYwbgVRD0NQXk33LM8TmNN
         WsHel4DUA7fbjlWtBZbH+h32fa0sIA9wxyYJMMaf8a+iYGJTnAucUnyIdvYIS7C6fWER
         rEPSG9E6FQpyFp0EvHKa9rsKzLelB+y0OMQo4nj5e0yiu0ao6uTI4M7zL2jIx/+AhIzs
         n0uQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798127658; x=1798732458;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KGZLXPH9egl+Yy4JXChcPgdWr2Jm9CYIHP9kcTJiuYM=;
        b=iFworuOUsEgza0Mp7wsN1Ad3hPwHXSLSUa74pDcwdINJJ0/zxqIxNGlXs1Hp56Huf0
         7ChxQUAuhMeYJLKqtHjRUst8LINVo10agHxZi3Q4ahcJGPnsuJxNeiT7VDrSrlDmR5D/
         eiFLJBUtgqxvjVGvInKrrkKtkv93sJ/agCo/gcsre0FWroC5NW+/JooKTJJYQ0Byhhk0
         BtOSR0Nf8qWpjyn64AiR6LZVBEAHQ694FJp1RW12bvHQFzS2Io7QRJUxm4qboze9TU4q
         vn4UIm/9WPMmgmlN1L/CxiPCh6dvftlGEIp6zSiuHSp+c0gux7mAtkukF5j0Pcb015kx
         Zrvw==
X-Forwarded-Encrypted: i=1; AL+hErE+M2qCqmdzVmZOnX9FXqGJ9KmkXUz8jEEj1mSPv9BeG0Ct/OLPssSWSz9y8Lc0cCAaUrrD9fT8JRCfoXM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHHm5T8CyDh8joev4XzdfgCbeMDIb767rvLDf9myj7fHWpTP5vQ
	NNPIV2iBDcZfNjmYLN3EPfIjjlkoDs+b98yNq2aUnXECFkzKideGZKeS
X-Gm-Gg: AZFdTZf8/GZ1PuLWINoxagpH5V56ewGAaPAavAPB81uIgZw57Ij0ory9EGgYG0eRj+F
	Q2917lgesBTEepPyAWXEwraG9Tt4sTTPZJsyee1FZEr9W6OQja8yY7O51fNL+5gdspB/i6T9e9c
	dI95ef9kJDn+JloGS1Fyc4M/NbmKFd/W/wSYHPIaGi3YFRIDdltBsqq0EqRZLVkBCCtHuYSjvuX
	UEw43Fzk+nNJi2A2qzh9kYVlZL2GdlUueNpHkRYRnxvgCeAoNwzdNAAYeF6X3fer4iJtwTi446H
	h8dJ8XK5oZP/QwgHK7vMC0D2tc8e2ZLP59vyanqBkYS7UQSNc2kS9D9WajQdMrpKoc9GBQqJ37a
	5EEkHk9rfv48eCa7PYA6EZgVYI8RTpyIEAzZEblO4UX5l6PJgDFk0iwLNOhasujbjTrQenOt5Eq
	dPX0PMnovlxydtWOumrBU5sgf3Og1IkTX6RQY3eqqE+hhvyx056TLtoJZvTWMfx2Ljos0+zcONe
	xYDb6Mj/xJRn3/Eg48Kcdo5XCli6O23Wp3QOSjZ2XR/WmICDezlG+Ih+wZTD7M2kkyH51OCJ8Q5
	SmfVc7WMSr7eGKbz6aapNZBq2d3irhsEuvx4wKpSWd705AJorgSpsIY68Q==
X-Received: by 2002:a05:600c:3e19:b0:4bd:b783:56d8 with SMTP id 5b1f17b1804b1-4bdcf8b913bmr153413925e9.26.1798127657856;
        Thu, 24 Dec 2026 07:54:17 -0800 (PST)
Received: from smtpclient.apple ([45.128.223.51])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e93f2sm449341665e9.5.2026.12.24.07.54.13
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 24 Dec 2026 07:54:17 -0800 (PST)
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.600.51.1.1\))
Subject: Re: [PATCH net v6 0/2] net/sched: cbs: fix 32-bit rate conversions
 and slope tearing
From: Jack Wang <163wangjack@gmail.com>
In-Reply-To: <20261222215348.740ffaed@pumpkin>
Date: Thu, 24 Dec 2026 23:54:00 +0800
Cc: Jakub Kicinski <kuba@kernel.org>,
 netdev@vger.kernel.org,
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
 "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@google.com>,
 Elena Salomatkina <esalomatkina@ispras.ru>,
 Simon Horman <horms@kernel.org>,
 Jesus Sanchez-Palencia <jesus.sanchez-palencia@intel.com>,
 Jamal Hadi Salim <jhs@mojatatu.com>,
 Jiri Pirko <jiri@resnulli.us>,
 linux-kernel@vger.kernel.org,
 Paolo Abeni <pabeni@redhat.com>,
 Victor Nogueira <victor@mojatatu.com>,
 Vinicius Costa Gomes <vinicius.gomes@intel.com>
Content-Transfer-Encoding: 7bit
Message-Id: <6F3464E3-3804-4F75-BD12-E94A020B81AF@gmail.com>
References: <20261209121301.66308-1-163wangjack@gmail.com>
 <20261222125056.04d147c0@kernel.org> <20261222215348.740ffaed@pumpkin>
To: david.laight.linux@gmail.com
X-Mailer: Apple Mail (2.3864.600.51.1.1)

On Tue, 22 Dec 2026 21:53:48 +0000, David Laight wrote:
> I do wonder whether there is just an excess of precision
> and there is no real requirement for 64bit values at all.

Fair point. Either way, it's not worth doing that for this 
edge case, I'll drop patch 2.

Thanks,
Jack
