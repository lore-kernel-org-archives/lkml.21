Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798895460;
	b=mxKGsyeMXm4HvXGYZOpwzFCf4sRzyNtuRZsvyj9Z6dyNOcirYDTqwCQho8Qv2tyWVgSJ
	 KiKofe0dp5VTWW2n1Yobh/qUqGllEj9kTTQZglEqz1srId/6wm86r5Lw3bE6tNWLBf4/z
	 I24Byylq4FRpfnUeOo8d+I+BqTGGOJCICLnOYyReT20mQj6LSTmVzc0t2sAsstSSOx1/N
	 h9q/l4J8uwgDQMghdMxZCJ6MplyXHg7o79P/Yt0CKQEHfhFOiwphAROJg8XznAeN1Bb+u
	 tEAdtMyJJBsn2tCHLtH/VYcbEU5RxniP9avL8mWchDTETK+QPkT73KMEer0jAldJRdg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798895460;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=atrcS5jXJ+ZiSsL9hRQvhE5iGS21Bymh73seoznXSwc=;
	b=Z8sUIuChxrCn1u+kFJlTFJWwkDSa7QAQTCnKURsVmAnBtkmPKfJVRWicQhRLdL28m1Wr
	 rSq3VM56zdytdICN8iqDTWVRqdINSNWNG0/AEuEbRZNuE/6EFyp6evfNf2c21g+teWHA1
	 CvEbsGXPZH7Hz70xSpvzgqJ+kO13ZM2C5WB7cZk8ctZDHPlYGCCl773j56A4NgXrsnydB
	 v5455H2RhGWCd3vCX1Jps7s4MIxK4mlGWJO0XwDjXk1g3EaI00xQs+9Qop1sX/v2+wgZ9
	 9mcqIgMupWABc8G/p8D1wuJyd+1Nh8ioirv7GyVnmjljGnP9foXrKecQGjKnShmBmRw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="cypIY/DQ";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DF11606A684
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 13:11:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DF11606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cypIY/DQ
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-56241d72ad7so1140501cf.0
        for <linux-kernel@vger.kernel.org>; Sat, 02 Jan 2027 05:10:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798895459; cv=none;
        d=google.com; s=arc-20260327;
        b=kz3nNlsfxAgHDVRMfrxXOxJHnivUewqmV6DeoO58j0AEo0fojsHtpBWVppPNLlmvz8
         YkdywffscaGEr9byReXErEvC6pIYeglomfTIQXXuG5sjB0apWUf6Q+9rTTWLeKuAaP9F
         X3a5slevSN0F74RWqyNmf+cWYQrBRVqE5imQpNFI0vb0Khj3aE7DGu76H4ps0UYvJ7z9
         FYU075l0LuI/NmYVBT3upIh3YZfqPAr2yiwgZJekAdeqWyV203G5Q4sfT+lnym8zHD7N
         iRg1pRvmlei+9F+TsceixcWxd1ZwtvdF2refIdYxXOz2jTNOIRrjMcC9ObcpHBkjF30t
         i8aw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=atrcS5jXJ+ZiSsL9hRQvhE5iGS21Bymh73seoznXSwc=;
        fh=f32xol0YxRMK7MQi9RRBO+tArF1JMBf28B9JU0mH2hc=;
        b=L915VIV+ObvCu9ebo5ttjAO2A9amv64X8BDAT9zEmTO0ASP2GmEjPCBcebxYPL92gP
         uIa4Yo0pSzW96B6sEo8dCpw+DgFKEzPSEbPwqbJXoQexifPYJwFUfolKq39Uu7V2WykY
         lfS6sLgM8GQjL0TGIB7Cz1FtxdL5xKQoXP6JWJrd9+LsJQuwkhEef/3ObmGffO40ZlIn
         Dl7/vQ3kDobesnjn7EdV/awOGrlE5QkHmxYKrTjuA9Dxm/7Skmio+XloylA9Fx5EmuRX
         8DKG9pSvgnUSltVr/OnEPKvY/UACN85uScOSAtH7pLMwnv1LCIuj8vMM5D/RGpuDUFtA
         Gg5A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798895459; x=1799500259; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=atrcS5jXJ+ZiSsL9hRQvhE5iGS21Bymh73seoznXSwc=;
        b=cypIY/DQWToQ9s3LBA+dJ8dclVAAXYCaGnfVVYunQtzZh8OqS3IN6XC9ef71l29zP2
         TAvfaxGpvVOec7E7pJaBOxP8eZQB+TsR87/UNJcFlS96NbfpN32Uy8GSktl/cjouBoKO
         DAB1+jTl19Pc9ZMsmsCcGtjS8EhhSVMwmvevsrHtFVc5GqZfGQbVKFr3kmT3Ilv9aAI+
         mXlOkiqehlmlfgMKpMT6KGX0YeTxZWDrr3EcW5fCA1wowrV3kug/3y79MGenNp2tzM2e
         Wcd4P5NZyu/p++zqhJFRp/4ezLmjWLEmOICgBLh0zn9ZoO0OlyE8xEV8ik3AJOd/g9pZ
         vWlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798895459; x=1799500259;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=atrcS5jXJ+ZiSsL9hRQvhE5iGS21Bymh73seoznXSwc=;
        b=XcVQJRU2HKMMUvyEJEnUnPBcktjCaFx2A6F79cpTCwhRYpAPWHapP047sRbF/hHLXa
         DFoSgqwIg6YfTfO8VWjnhm9fsnTDl+DtAMBvySWX9Unf5/88n7OBN9xF3GZKAoECmcnx
         9oOfMhCKwAgoVumXHIsDDb1PPi3KCXCeVlVR5PZHpoYS1Vmku2bo9muRMpzWn7a1GSwu
         z/fFTysgXHROiSBaRu8YGHB6jGjd62iZGty+aMDPv6FTabkxLNTynTQPI+zCaSOo1IQ6
         k/mmMvD4IEyky/qde3kxjf0XLI4Wl/6I0e0nEThcCmHmh8WyMRVE8zkZoT5fNZhsTt+E
         aU/A==
X-Forwarded-Encrypted: i=1; AL+hErGyJiMecAiI/8IE2qcxYCoUj+2XeOeutUuy1vzRS6TPTjrjQXDPcqEqR510OZu57K4O+/goJDuBmhpjg9c=@vger.kernel.org
X-Gm-Message-State: AB4q+uHCLx8VfAEQvY2/KQbwDSieN1ptpE4+tuIuhTjWkDPGIMKDQA0z
	g3YMZ2nOwUG7ZCLrySMlpx95h2GTH1NQ4Fb20DUtA2CR2EAk9XYlWMKq7hIuCdPJqLinCRdWdx0
	GUgFhWye8CwtAg0vBlv58eD3vtD9vHkBPPUhScfvC
X-Gm-Gg: AZFdTZc8c0bDDOcbGLyO6og5ooHQsGMp47h/KQEiVXqQydZ4rE+rm8CD2EtO85OD6WL
	q3JKyRdnFq+EeCjxgmBUoc4QW6/U3x1B9o45ncC9m0BjT4bQBuR6WiNn9GP7jcwh5/VEoQCxi9S
	F+nbUQgx4SLNEnsLHd+n7CfNZFoqpWkxUn/TNoHtT6XX0v8RS2nFWRAfrqHMOU5G+n1gemUhUHD
	w3kljyunzpNfb0oUyC8er8Fh91iLt6TvQtWQIUAyehNynJJa6lKJbOOS1s6kqW5SEVBZnUT47k+
	Cep9qfNleUXqhHl03oK2OUmT+P57arp56mPeW3d+rnsqJbQjNnu3juS8/32TxdNh7TbT3FPDwAY
	bybsP3ohwuFqHsp7L67LdBc037xE/kEdl+DmVy7pzAEtm7ADCV4xbcW7TLqsmDpn0AtiSEUF0fg
	6w87OVUrrfFdyqSAiei9RMBfkTxOAv0u2ywT3St9QO0ymHAmyV4Zgn5+56O9vHGWT+Es4DnCc1Q
	Zwb8Q==
X-Received: by 2002:a05:622a:5a12:b0:52f:9ed4:8d76 with SMTP id
 d75a77b69052e-5608e4e55c2mr139621211cf.14.1798895458483; Sat, 02 Jan 2027
 05:10:58 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796635693.git.ralf@mandelbit.com> <1005DBBD-F3BE-4025-8700-3C3D367A627B@cooperlees.com>
 <20270102090313.90460-1-ralf@mandelbit.com>
In-Reply-To: <20270102090313.90460-1-ralf@mandelbit.com>
From: =?UTF-8?Q?Maciej_=C5=BBenczykowski?= <maze@google.com>
Date: Sat, 2 Jan 2027 14:10:45 +0100
X-Gm-Features: Aa3M54p8PRtId7MZFwiGnVnM7HALH0IuCqCH9uAp9Gq5hYh6r4ICxpKbf0x1XhY
Message-ID: <CANP3RGcPf-aUK178MZfbJSZdL-znO8Qqz160jkmUTLKDz=hVdA@mail.gmail.com>
Subject: Re: [RFC net-next v3 00/15] net: introduce ipxlat stateless IPv4/IPv6 translation
To: Ralf Lici <ralf@mandelbit.com>
Cc: Cooper Lees <me@cooperlees.com>, XavierHsinyuan@outlook.com, antonio@mandelbit.com, 
	bgalvani@redhat.com, coreteam@netfilter.org, davem@davemloft.net, 
	david@hardeman.nu, dsahern@kernel.org, dxld@darkboxed.org, 
	edumazet@kernel.org, fw@strlen.de, horms@kernel.org, idosch@nvidia.com, 
	ipv6@lists.monostack.org, jool-list@nic.mx, kuba@kernel.org, 
	linux-kernel@vger.kernel.org, lorenzo@google.com, netdev@vger.kernel.org, 
	netfilter-devel@vger.kernel.org, pabeni@redhat.com, pablo@netfilter.org, 
	phil@nwl.cc, toke@kernel.org, willemb@google.com, ydahhrk@gmail.com, 
	Goetz Goerisch <goetz@goerisch.eu>
Content-Type: text/plain; charset="UTF-8"

I keep on meaning to look at this, but it doesn't look like I'll ever
actually have the time.

In the meantime I'll ask an important question: what is the plan to
enable this automatically on kernel processing of a received RA with
the appropriate PREF64 option?

I was really hoping we'd have a solution for 464xlat somewhere in the
routing stack so RAs could just correctly configure routing for
ipv4...
