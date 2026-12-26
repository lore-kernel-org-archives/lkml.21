Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798316213;
	b=DLO6DGiuDY+mcj2qGydnMK0R3Q06Vfz7UOYSGzbp4prralA+dXgYqWIXfJJOPZqTD4Zz
	 K6mn0iRwrsG7FU54MsFJYT3qYnZkXZoV72HH6C7cdrYZFumeAUb3yMxI4SmUgMsocsA4J
	 +ARDnAlmUzPAhvoPDQWXiwoVtQhpYP9sM7Qm8IIdZYgIP999UoZ90e0l2yHvkiwJs2/tc
	 2wAcC2ZqQwrfqbMVHolDzfQKhWZQuqBKB9ZzHSf7gL9BfX5dzYsVkaw9r90lrSC265rIq
	 MLx/ApeVqM7XaVnz6/8m6JgHawyLVxTktF+9qGyxRe90lmpCe4cy2LQSDracto5Xvww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798316213;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Content-Type:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding;
	bh=aCGmLgRIDTTDTr1aR+KDHF57Kfybez9BjHgKEncPuE8=;
	b=Eu/o2007uItzXbpYDTXt5kGYb0borUElnw0l7aK/hXR+d3EGz/O6N+QpJnVIrdX6F6c2
	 CLtGN7XnuoNABmPG9ybIx5uf8kr8dXR+CoNt71adgDrXNyuneFhvfmwiQ3/kL5kRXOHUw
	 MgKBb7junn4LD2E/pguLvhChwkyqQlrXmL6rEyZHkkI9G+hfz1mWjCxqLe9ligbMvcHK0
	 jUYeFCRdbCmW11tcuUPjgH7RUkwsnZLucZdUHpSzuQ0omFU9Sbmk8iVuKGjATw7SA2aGE
	 DSDGVJZ5LbPvkjNomUag+pnA47RDIIkYmlcswQa6hh3Fbn0pMBZIWcPFHootWVbHQ9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=QNpOZPCX;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8F11606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 20:16:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8F11606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=QNpOZPCX
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c566b9e2899so678765866b.0
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 12:16:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798316211; x=1798921011; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:content-type
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aCGmLgRIDTTDTr1aR+KDHF57Kfybez9BjHgKEncPuE8=;
        b=QNpOZPCXJHNlL/L0GVU9gI3o+phPkwY/0/rPwYjjhDHy7a23NsP0k+tf/1iOo2kNm1
         oS4wucDmk7ZnjKi65Ou1D4tMqtvpKCC/qn4zz86INrVRtsx1JhYXx3knVizOw4w6X0qx
         hRuL9gINOxRulDTLkO9ldsFrHKK+BAeFT+Gs5vrVabW9H11Yo+1cyzpjAc+dheQcyGdF
         Eax10NBRhO/LzX7ncwVDIhL2erKt5xkVdXuk+p/5LVp++tRdaRMyjDqPjMsjQatXI/UH
         gtwEufp2vVF6D56rpxe/AqBpRC64XKLuuvFYxotUFg2SEKlR1LLCP/FhpRvG5WdHkLIp
         kh2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798316211; x=1798921011;
        h=content-transfer-encoding:mime-version:message-id:date:content-type
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aCGmLgRIDTTDTr1aR+KDHF57Kfybez9BjHgKEncPuE8=;
        b=OhP85V7ntW3qIGMKhxCRLXsdzciWB8zymk6d3gR+BrwZ1gqIlMSsSbdzHiubK/yVaA
         7ZE6N+2W9dDcYV1IHK7dNVM2CD1VWN/AHhxJAfr8iGnie8fDoS7PXoiqkBz4UAq1oqH3
         jnDbXVNPJhlTAUhmb5WUqJF5/+ZSvskEQKkY67toZDePiIiZFzX7GYyGNxTw2re68TqN
         1tfIgjTtqMXdxpqAkBxXIuYEZslIj+y/7PRNi+DUwECWliHRxmbSLUqQPVkyga5en8qT
         eviYGRjOxpnzE+vvQSR4SQH+eVvavlupwuxDmIf40v0Znil827AxELeSNCG701muRZdC
         1/Jw==
X-Forwarded-Encrypted: i=1; AL+hErFAS0SHe58k1JPKI4MO1/z9ksxFrSaDbMMTvgctESlOYt98ts+LmJO8j7hOfEYLP5Kpjj2h/bgT/5Dzbhw=@vger.kernel.org
X-Gm-Message-State: AB4q+uF5JZYwhIVoXUt33MMOJSfK0pO0MxGFZ9BCCNmA7XHYkmqcIqnL
	PCBB9eR1NOs5r98chlI1LsSbBzGzAOWXRbEJN4JqidmXNe3zkWGI1h6xlD8NpEr7ng==
X-Gm-Gg: AZFdTZftTXJabKDSf9QtXvtTGWl5hKVJV7hTvBTKSpcRW7j4uFPMl9iJeVF+r6Jx7Pu
	wxEqjz/yggSD9o6ys+SiJk9ZWQ+Mo8us2NTfnkqur0ZumQkvVQK3PrX1+AQXt6J0GcBKYl1cUpF
	tD1felCxyoBSEBHuMLYEQZxAqzWv4deko4/Hp+CTwRiKGrRcogtOQ12h/hnWXVb/Lose0JqoM7w
	cZ3974duPKgYZMOiTyj/V+kiTKCTokWF40QZmTVfROaNC4qILc6wrbyLF5GdooKu27FgyZP4HgO
	si19K8s6/Al+eRrVsmRmOOjOJx8kZwx7kCpF8MnKZqx14zYgvpbSr9PXo2sPzhtHT8FrVxNUZZh
	7eALw6hq98simV+qK6Bgy+xHWeHZyW0KuMqruHyYPZ2rmC6n9LnY56KgE4tXhntBnjkgPRhVU1T
	vVvJyTkyfxAiQRz+9DQdbkng2VEVPVh0gSOjilUkwUP2kYWKeJZxu2QYVeCeZudh6eylY78uI4v
	gTjhFoJk4DRj0VjUYvEw8GFJhNzXjqb5615lGBytO+q6oDKOA+PBWJtwhH7Cif3Pb0i6zeA4ERi
	PKpGuOFwS9ONVAhnMc1UluGB1qkjrCq00Q975qH6Yudnqvw9JyoH2uwtPwUSwSOspDfTdgxElQ4
	LmPf22ZCGXtLiCBaS5+O8U6jlmbW3z+Ju5Rr1lE26xSsmZcwWtTzTiV9UNgIk7BohC2ErMLqagi
	ELNsiAWbf2AJaHkBJKSaUSWB8rHwbDhx/SJwGHmHJrQyQ8BrGiii6Ah+sicMTjwloEvRHBmjlq3
	eKzelXuBWoXVoYwp+ISOln+bwfufW+Ndvm/cYZEuXY8p69fNRmyiistmc7WErp3vO2B/3FM5AaU
	3HESvzDBvTxRlh3nOmlq3wIlbKMdWV6iQDMEguCLxUBptHswFbHsibWnYZ7oub6FhCq2hqIrloU
	=
X-Received: by 2002:a17:907:940f:b0:c56:5714:9b79 with SMTP id a640c23a62f3a-c59ea82bfd7mr930538566b.29.1798316211255;
        Sat, 26 Dec 2026 12:16:51 -0800 (PST)
Received: from [127.0.1.1] (p200300f247324800dea632fffe500eda.dip0.t-ipconnect.de. [2003:f2:4732:4800:dea6:32ff:fe50:eda])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65ec05sm633983366b.76.2026.12.26.12.16.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 12:16:50 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: lachlan.hodges@morsemicro.com, linux-wireless@vger.kernel.org, ath11k@lists.infradead.org, ath12k@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH ath-next RESEND 00/12] wifi: ath11k, ath12k: HTT statistics fixes
In-Reply-To: <cover.1798028779.git.julius@bairaktaris.de>
References: <cover.1798028779.git.julius@bairaktaris.de>
Content-Type: text/plain; charset=UTF-8
Date: Sat, 26 Dec 2026 21:16:49 +0100
Message-ID: <20261224-01-1252289-julius@bairaktaris.de>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

On Wed, 23 Dec 2026 13:26:50 +0100, Julius Bairaktaris wrote:
> Resent without changes.

I withdraw this series. Too many of my patches are pending. The fixes
will come back as part of one bundle.

Julius
