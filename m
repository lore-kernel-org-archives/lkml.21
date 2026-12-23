Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797986827;
	b=1gsKpBKfYucM3NRP03739Xjs/7PhD+0221rCBcAonqzszp0hQ/AKcb3w5oN67J2VR7vG
	 5Y4gDyr7z98giyjuTHf2SCPh3pupjFmYUwSoVKEtf0lluU08J4BScGhmZfWmRjig62zPf
	 8fbeeoY1Z3hsEJJRBvjpID2FDXMImoB379OjwJ1TyheWCRN7D0aqgG+VGkTnJztoBWSdt
	 0y+o/t2V//kDFTtnLGyvLSaLbG4gfK+IUxOIxODxLHeVif2yOgRKt4FRffSbzsBlXFzPB
	 ICrLlARJENhcC4t6UZsLOQZMBZj60/s7rNUGwGM4XhH4ag5J5rMMDl89jAnf+2YDDig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797986827;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IqIy3lBLMXG5p1CJ0KIGLW6YAJt9i+kiwGLwbyLy534=;
	b=5ELtiKcWOO0vmZG3ikkaEsX6Oz9iXHVhucdcWHfMHkZr9c9+Y6xYNmfcsIdAzGTEfXLe
	 Y18rCPg2D2FnL7IM5ybcdDgePuvNPYiVKki/u4YJuURXyflfbU5w8hLCSh8TkXgviqn0V
	 FwrBbM4C0lUwv/GtUmA7YQeK8EZasQQa0xwtWWTlIE+pSgIB6dWQisyZU16QI/mWugFKq
	 /p1BQmlYdhIlhXcPsEiOfAWGooU/2/6GkDKBFI9DtdSCHOOhJXHTqNYChRG/tkSeGjtn6
	 IGnWRWIs5znFfdxBkLd0oSm6DYkYz07F0Ev3X0AuvBxycA+R3d4ytfLi4x3TIWMnYAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PniBcQ2E;
	arc=none smtp.remote-ip=74.125.224.135
Received: from mail-yx2-f7.google.com (mail-yx2-f7.google.com [74.125.224.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E408606A333
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 00:47:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E408606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PniBcQ2E
Received: by mail-yx2-f7.google.com with SMTP id 00721157ae682-8b91f27840cso2447327b3.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 16:47:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797986826; x=1798591626; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IqIy3lBLMXG5p1CJ0KIGLW6YAJt9i+kiwGLwbyLy534=;
        b=PniBcQ2EAQNyZ2XYV7GEt8Z9nlsAFz10ZzXXP10tPi5AlbPmpMQDER55OJ9oIq8JZR
         cC/qQXxxxY+nBoFK7vB1Q+UP0grno2cUTmQ4gBJQ8a95YfyNOu71l/J3VRFO6Gymz6Rg
         HRAABg8/CvHKzv1zxOZdfEGtHh7r1ajrB6S5jBh5bdGoT4Q35HGX9TleL2O5UeMV6Y/r
         6OrKxv4MPXT3GPiAe6IX7y3sdANc+AN3WnE5hxYYZwWC46A3RJTv6ppd2Rhz0MDmQUtN
         1gHEOSRIuiLCahiCQhBfGQdPUUgXQAndhESWo2fXxEdVIqZPlvQVyigGnGAI0OJ754Tt
         3YEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797986826; x=1798591626;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IqIy3lBLMXG5p1CJ0KIGLW6YAJt9i+kiwGLwbyLy534=;
        b=mmy3UKCTRtfvEQIMETt+NWpLwlrgtlM87WUKcudhawx2AWoqE+9KzNMF8sZMIwablF
         7yDUTVWopLYPyEnlzL3gwe/42n4X42ECpId1iUfdJegId3NYJIJZe6fbIsSEx1g4wWlG
         6ho/U4eBy5wnMDmU29zO+33idBpCjgaJtPKGKKXOzwa8NsurcgW0pbESxuN8gxNI566a
         V2iWf67I1qEtHvnDcONI/wwHU5l2zmo7dyxneQiBtFuYl53YC+fpYL6ILPqi7cnbCyxB
         e+rdyEFlHYNTa2cyMDfS3gwke6BJoIbN0pzD2++6N0Kk5LijHi61sX7uTIXE5DqVlX2T
         tmgw==
X-Forwarded-Encrypted: i=1; AL+hErHRr0FnIVac815DPB5Y0UjN3TJlnDAfOAhlMvf1Bs2C/w6DziZMg+fWpJEPOXecd50D0dzqxCrdwm5/Erw=@vger.kernel.org
X-Gm-Message-State: AB4q+uE3bsPCof3p9MyLCF1gMvc+rpsfJWtgWneKauhAlVhmfbn08aMS
	1CSI+4GZO72tKdPVacCkqsBo/YLr/K+aZirhgb3Uk2+fduOBfJUnuS8=
X-Gm-Gg: AZFdTZeRGsrZgf0ZO3iOUJVIAQ0dtfe3Ab3cVWYKux2DLNkvF1QTAdiDUe66YxYr0SU
	hdUOzwul5jDlHOyOoU7SnFTL6UNDmoEa52McMPDkXLjuURJq2n3oSOHUW0l/4VTpWlo+/Ocw3AR
	rGvfoY5iEYuYT2nwxs2VnEn4uCJqI6s/OfipTT1a67hPU3ZON4Z46DUdjuZj3RwmPrEaQoAYjdz
	acGN5M5V3fNElMiM51A47/boJLVg57u9QJT46POAnoin9Xwj45aDLEmIFR7JdnoP/R9heqDBSTA
	9JQLS1GipeGaKBYcNQPXlL9b55vxC6k08Z954ItsDHE0ydlxjLqROOglWqujruYcsp7OI5AP/0i
	Ex3evQKECmzQ9PL+0hzCtqMuIOGnna1+mWRVODxxISYQuqhY7Vnz9b2XQsoOzO68Zmo2dFPY928
	KBLwoJpQNLesIiU2QYalgoUBEZI+xCAKL6DhQeqMvhv/FnnbxXjtwt4qjbxC/ZWoHpd5Oq57FmV
	80V103p6Roxbmo/MDF3ZBjsLgXfvabaMKCesZBhCZ4ExWqon/tQ45KuAGhqoEoo69wnmsX8TqQD
	b+d4wkQ5y6REHzc7ad6evhcSqFmBB27nOnwYch03vvOwdncURLlf3YsvrcnF+Pc9cDYzcrPHtlp
	y948FtM0ND6Glc93PbtAImoHTjdmaLiyMyTLU5oFK
X-Received: by 2002:a05:690e:13cc:b0:682:1116:dbe3 with SMTP id 956f58d0204a3-6821116dfeemr1448059d50.91.1797986825909;
        Tue, 22 Dec 2026 16:47:05 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:f035:d760:a593:1c71])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681e24219a8sm4383429d50.21.2026.12.22.16.47.03
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 16:47:05 -0800 (PST)
From: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
To: SJ Park <sj@kernel.org>
Cc: Ravi Jonnalagadda <ravis.opensrc@gmail.com>,
	akpm@linux-foundation.org,
	dave@stgolabs.net,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	gourry@gourry.net,
	rientjes@google.com,
	weixugc@google.com,
	corbet@lwn.net,
	bijan311@gmail.com,
	ajayjoshi@micron.com,
	honggyu.kim@sk.com,
	yunjeong.mun@sk.com,
	akinobu.mita@gmail.com,
	lianux.mm@gmail.com,
	kunwu.chan@gmail.com,
	jic23@kernel.org
Subject: Re: [RFC PATCH v6 0/9] mm/damon: PMU-agnostic hardware-sampled producer
Date: Tue, 22 Dec 2026 16:47:02 -0800
Message-ID: <20261223004702.99759-1-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261220225447.112200-1-sj@kernel.org>
References: <20261220193733.65292-1-ravis.opensrc@gmail.com> <20261220225447.112200-1-sj@kernel.org>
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

On Sun, 20 Dec 2026, SJ Park <sj@kernel.org> wrote:

>> This remains a prototype until the ABIs are explicitly
>> indicated as frozen.
>>
>> Questions for review:
>> - Does reports/producers/<P>/ align with milestone 2 for
>>   hardware perf samplers, overflow PMUs now and Perf-AUX
>>   later?
>> - Should reports carry cpu/write fields for probe filtering?
>> - How much naming should the kernel do for perf events?
>
> Unfortuantely I don't have a very clear answers because everything is subject
> to be changed at this stage.  Hopefully the milestone 2 completion will make
> things clearer and stabilizied.

Understood.

[...]

>> Changes from v5 [3]:
>
> From the next time, please do following though.
>
> - Post a new version as a new thread, instead of a reply to the previous
>   version thread.
> - Take time (~1 day) before posting a new version after the last message on the
>   previous version thread.
> - Add full changelog for whole versions.

Will do.

[...]

>> Companion patches, posted separately:
>> - node eligibility core filters v2
>> - damos_quota_goal tracepoint v3
>> - report queue helpers/tests v3
>
> This is unnecessary information.  I'd suggest to drop.

Will drop these.

> I think we already aligned on the high level direction.  And apparently this
> RFC is not changing the fact.  So I will skip reviewing details of this RFC.

Understood.

Thanks, SJ. I'll keep the interface provisional and follow
up once milestone 2 gives us a clearer basis for review.
I'll drop the companion links from the next cover.

Best,
Ravi
