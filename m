Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957018;
	b=cdbYyk19kU3tiO/x8X3k0Vd64Nt4VT0UFBsWqqk38nffufkyLmJSg04m5OgnA8XWlMaZ
	 8bzwm7sUEaiBMQ99uT8KAuFECVA2zUAt8qBFVzOazPUoZMoyG3vZYmaCAfSYR+YfCwO5+
	 VWXmSUKu+uxtOs62uasWKvQg00/s7ikR9Ok86A+rJdU6jYZSy0yGnSl5aUFi6LT2onCpg
	 zni868ko4n1F3sAPCZJs+ctwpceoNQNwA7vkosCbR06+ZFqOQPEu5/UcvJ/P/Cg44y0Bb
	 7sp9paFPHyAzwqzqLB00HNkXkR7Y5089C/Zsew0S7pGOR+m0zSVJ23J68somt75vGCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957018;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=nuil/mo4hdkJ2+Su443T6RfirZEe7MyTX0w3je/pdGA=;
	b=S7OmD0LVEQ5qQHysLWIA+oclChK7dbwzDAoYaPi6c8NjwUxBVc6Aym2JOMob/WNDKgrI
	 a3cvuPUzvk7cM4ZuKYElEDn+I8+V0b93dGoE2tvAkIQJqhnXMtBxFCr7aTSazuHAO2Mus
	 bYjp2i7kW1S7z9JWCCFODMvy3BUdsE04eFvcPlF/MOKKshIl/FgA6JpbZVp8WW1zGuUuf
	 bLixWHQCeZg8/8iem1PhuLv1YSmwQUr/b51pUDzpoXFd/S2AbVv/XD5Pquxtk/65D2LNB
	 nTwccRnW3QBasMs1U0iYINOx9C3xuJ48iT1hDDmURhIfVlugVreJium8LoRdEcFUc1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EKklWtjF;
	arc=none smtp.remote-ip=74.125.229.5
Received: from mail-dy2-f5.google.com (mail-dy2-f5.google.com [74.125.229.5])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49003606A329
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 02:43:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49003606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EKklWtjF
Received: by mail-dy2-f5.google.com with SMTP id 5a478bee46e88-38741546de9so130785eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 18:43:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796957017; x=1797561817; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nuil/mo4hdkJ2+Su443T6RfirZEe7MyTX0w3je/pdGA=;
        b=EKklWtjFflYfZq3uWCbTuay5eav9dLB/PxzhS7S0FBovCqy3BvXdJvFFGcM/4jvL6a
         BgsczsQgImlpp+d7iJ8GzY+GdlQ7h7GL5UHdxzhvD9oL59rR3xbNOTOgG4nnTtfJrXEl
         c48MXVWW8QTzUvNunZauuN1pZT4TSCOOTeZcHhOAFm3L0kwmCJVW8X+9RlsXrnuFNynL
         eHb1eJKMxAmPhtU6VUeGYMy1htLorFJ3j7YzPTjmwD4Aac01VHd7mlIgdn/Lbi8KakF/
         oSvxvYQfMH0PLq8ih/LU1o9laL0BufhVJjE3uYPKEuZBwvkVQlnZNpNv3BqozthvOcIR
         va1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796957017; x=1797561817;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nuil/mo4hdkJ2+Su443T6RfirZEe7MyTX0w3je/pdGA=;
        b=odh5hFrneGSkaGFHpPm+RsHK+Wsaz9xxl5N4jL/wDWUYp7DjpD5DniCCtNgJiyzMzL
         1YOW5qbHR8HrTneKZH3++KjTdNhgXctCBB2NT9m31xtMcT4PuEHLF8q5unmg7GL9Gee2
         aFb49oIaNu9d3YQvDX1ehPfSmCZfRS3OtqjnZTjk1VaKTv5WsnVruGQAW8ZyDdjz7mZP
         eYoWyRyphpIm7L6/C8Ueb5SRBLwhd6BD/9Z87Tb94ht+xaSfCvkzaANX3dqoy+88hU5l
         +R5T9V7vtVX+tCFbdZJJB69Xnklo0FniCwBkxoRq5KLM6EqMcuUA4IYuw0o1d+0v6/Ke
         yAmg==
X-Forwarded-Encrypted: i=1; AL+hErEy08b5mzof3+IZBUQjxA91xrAG1P5pNu14sPzZJSogxFVUWvk320ZAVT1e2bus2xCitKZeshIdiArYS7U=@vger.kernel.org
X-Gm-Message-State: APuU4Z+LNKLCY4XpMbeTNwzSxkvat6nbD1xlLc33yFwjUoXP2MWT3ZnP
	tYHw0gP34k8m2lwP9cOnn3LGqA/w/5KYq+3nHAsQs3zACxWXqCCcR/Hr
X-Gm-Gg: AZFdTZdcQOuAfwYAhNkn3Cm0QWqICA0SYxPLndo5EJvlkwS7bhUSC2KGo3DRd6fR3Nf
	GAj/iOZSF3HptcbX2fJ+us08pk6UTkjbamYfysXMTAY7EJyhLAe3CQ/lOi37zxh1JTeJsL81/6r
	ij05GgLtnWOoGP5GngrfGSclDfc/6VoZXjdPppWdEvIeq7ud7UIEGchlO0JBnhZn7zzcJ5zxhjb
	cs9Hj3P3bmK/lPqxtrOumcuszXYYQyfPUJqF6fywDA8kp7DdYXd/XV01Rf4xBYzbzB+snnUpxiZ
	A3Nz4unfQTWdXBVkxveHp2cYFS7RUUdrfI/4qPCd9rHdPfY2w4oyGH2cOThLws2LnGAN1PRvK+A
	kKSfKsXdRgK0dioyxafe+9My9GHAUrHSQZy42mcyfqggpfKs3NMKEI32U13AnsLtwWQ9gm/QrEK
	COysTy8nNiNZ9pzspAr49r5MMPO3cYWk4CJa0hOJGYXvGEjHoJ1wZfY9BvlfRyNn6Tz9kgKE1I/
	p3Wv1QexPB/VSNBhrasRqUMuq8VfD496HditLU912fOmsnEECLLvzaDfEuaJ4ZvpO2T2a/IH02v
	Hi6GpAIZJ9FTQ+jkh4W64yrEZQJYQFxY+z5rdcRSQy2iEaD3kGKUYqc5KjhSya5JW82tp2OC5Y8
	t9tqzeDGFnW/ipQf2FDGD7Ho2IfoY5WY4X2naw0ysmkgs0v6RsOxEng+3zuveX/tVSi504N/wv+
	pyfDpCzq7hE0k=
X-Received: by 2002:a05:7022:7f01:b0:1b5:f6c7:1069 with SMTP id a92af1059eb24-1b614ea022cmr1397406c88.15.1796957017123;
        Thu, 10 Dec 2026 18:43:37 -0800 (PST)
Received: from [192.168.1.16] (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618c09b34sm686022c88.8.2026.12.10.18.43.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 18:43:36 -0800 (PST)
Message-ID: <9cc9971f-8e06-4192-93ad-8dd4167294ac@gmail.com>
Date: Thu, 10 Dec 2026 18:43:35 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: Missing from stable Re: [PATCH net-next v3] net: starfire: fix
 ioaddr sign-extension causing ioremap() failure
To: Sasha Levin <sashal@kernel.org>, Simon Horman <horms@kernel.org>,
 Ivy Lopez <skunkolee@gmail.com>
Cc: ionut@badula.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <bbf1a2b9-5fc7-475b-9d70-efb969bd37a1@gmail.com>
 <2026-12-09-1-daily-reply-0013@kernel.org>
Content-Language: en-US
From: Ethan Nelson-Moore <enelsonmoore@gmail.com>
In-Reply-To: <2026-12-09-1-daily-reply-0013@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi, Sasha,

On 12/9/26 13:21, Sasha Levin wrote:
> Queued for 7.3, 6.18, 6.12, 6.6 and 6.1, thanks.

You're welcome!

> What you did here is the way: a mail to stable@ naming the mainline
> commit. We cherry-pick the commit itself, so the authorship stays as is.

Thanks for letting me know.

Ethan

