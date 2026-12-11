Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006172;
	b=LG7davyhA310IcwGiOzFPK8SY5S3clMWQDuKGad9Z248b5HXjk4dHQ16n7+sqK/odiI9
	 bJk4xWlsMC8Ug9rrxKV5GtqX7hKn6088wVXI2GPh8oS5K7scUm160WnizlxV8qeUCoo/B
	 fTxaCF5vIwdjnMzYjEhSr/6lHdHEBCjaAyocPik/uf9aHxK8t/GSlTeY0cAzeVQWdY20S
	 4aK58ymf704bFD+9HbsGmnqRQfz6wMM32CetZzLoYWhVo++sOsSUgoNyi14fmTaGIKVla
	 xfGMqYv5gfBDEexGQleV70SsGP8BJ0YVrG8PjcMRv9M13TvSxROz0DjQCaV7kVK1YCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006172;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type;
	bh=28AcI1JmX2TdX2obbvZJN+2hN/bRKumaMKifoMYBYVM=;
	b=ucdnYQdKrYaZvYyaZzTl6SM3Ewl7DYbHIc1xAbrdptsiOOp8oL9VcGf/DPrZKYTnkDN6
	 1lBkCBkZhXxjhAxGp5C5fIjAHhJi7ghJaSYemFRTCR7VZtHPCUdIL3HlQW/9OoFX/Dh8v
	 URjo7B6QCDPDs4PCAZSoESr5H48RL/zQASOYqLAu2imE9R9r73aFgWLbEAClS+73y6I1n
	 yNivJoWmUdv6aqrnsOFMQ/cVF2/Q9Il6fEC7DaiJe+Kn/t2P5u176pPPM8GX9iqw1k3v4
	 Z2bDxvadDRmBvuD80CmmZlVmUJPYMAtpdOMUgecbjclA8eopZah2sTw4Sktg8RvTBig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudflare.com;
	spf=pass smtp.mailfrom=cloudflare.com;
	dkim=pass header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=KNeNScbO;
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D284E606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:22:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D284E606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=KNeNScbO
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6b8a1f59d5eso1236279a12.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 08:22:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudflare.com; s=google09082023; t=1797006170; x=1797610970; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:user-agent:references
         :in-reply-to:subject:cc:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=28AcI1JmX2TdX2obbvZJN+2hN/bRKumaMKifoMYBYVM=;
        b=KNeNScbOXf7s51glcelGujHRFC+46TjX4WYePgREPRvsEz4LNAm0Kwq5pgi0ApkLra
         /bWgd/N/S4EgakvMT3IKfByEaaVDLcIheD9fr6/S0RlYYtcKRyMaUpxTVDsVoCy1zqZ/
         CHIiGjgF2G8UvMkP4bJqOqNRDucsvjBL/NrKKp/rLnArewNdwcvspgtfzVP7uBsEwZCp
         f9yrEsEXI38Shpz1oieOskOh4jw5kEmXOJW5krLx7ZNR3mHM2jev98yAbTPZkkBk0EyW
         Kf8gjenntCZlXeumLb7xl8DWlYEl3OsPHQUNz5E0GNTOFJxyaB/mxrcMS6DeoHnvrT2h
         3rCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006170; x=1797610970;
        h=content-type:mime-version:message-id:date:user-agent:references
         :in-reply-to:subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=28AcI1JmX2TdX2obbvZJN+2hN/bRKumaMKifoMYBYVM=;
        b=1fKlkgPzcZc+JzeG/SLJCY9wOxSy6RdUdD32rOdgDatnnpbN6cbAwMkd3RN26mzL17
         trZLNMXNsnX9N5voLT9OUMBcz9DiVUNtF4vbxewUvuTrCgP3CYwYS5oHDB1/mGL5l1O5
         L2MpI5czBD/pIpgykJINGkItD9xjO1JZRXF1N2MWlp7uLQgg8Urj8o3pTcSbwxprCuNG
         1RohMI9ThHfobJ8kujF7cYzgk+COwGIfdBuhOXXaf3vzgrrI1jLRhC39ybSybf+DqetN
         0x7P3jsSueCilu/0dd2SBIaLeVsW3AwCyCUi6ht1cG8myKaRFy2iqTd4dRcUFJajejtw
         vFXQ==
X-Forwarded-Encrypted: i=1; AL+hErGurhDwvfSx6RjaXjPFtS2wUDxUEUZ+d21dkFUoERJp1ewl1wKk+ikDjWHGa8wwbUyMDKonkkD8mLqXkPQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHDg7glpHQUGkGX+8UdSHNsQfW1tf53EAmzkMoPPaMwCVggy35Y
	uXshPEvUXFUCSryRqY2F5DwQA93dVTim7tDyda9cIdUasoGWWJadomvOhuhfQYSrBMY=
X-Gm-Gg: AZFdTZcRSyxC4IYIWVPIZKz1GIMXj0+8zWgja3Hx6SNNaBPKqeN0gHpJAC9WHi6RO4Z
	CcxK+q7g3N6A+Q1w3udglxcnVz6kgYpcGYNyI/EBgC03bY6Nfdyhq67/Wo0I/RQiIiu2JJI6MrU
	tgd6B5e42yV8CV+2dngXi7GRB+X2whEmDo8Q/yUDiDNzuVbv9T+ZNfLkZS4KDi86fPPr/rjRDtl
	cQ9pvEv2VEvoZjqpvP59XoVxO4W0EMhYqQ9Kizj50RU3KIlA3GaGZav+d7TqsK5T0oMLnUY4vz3
	XGAKfK0/QOEZOlRHvwCRLRt1mxL6PTfGEi4GngAzgL63EhSy0n8u/hgYnRiYKoDq0mO/4hjD3zy
	54Fk17aioQ6U3iLqHjQHwV7qM+ZLJPeZrNnJSl1848JYfWGiBBJgkgGeGLI9wlX8fRYq1zdFLwX
	0HQ76n7ST4qldntImRsxouxjjRJFKtrW3hlcjLhIYYCGORwbfqIFltJFoGACt8MjVcQT/Bj3/Yt
	xLxJKFArkrqPPG7qHS3DsBMYcjUO9BdpLQ4ks1x3AxZTKGWJpj3paFzzS8+KzJ0mO1awAi2QWg9
	eVT8GKP+mOO2QtmYweZX
X-Received: by 2002:a05:6402:a50e:b0:6bb:d5d7:8c50 with SMTP id 4fb4d7f45d1cf-6c16b16dd36mr1542981a12.7.1797006170233;
        Fri, 11 Dec 2026 08:22:50 -0800 (PST)
Received: from cloudflare.com ([2a09:bac6:5067:2432::39b:6d])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c16094371bsm856712a12.23.2026.12.11.08.22.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:22:48 -0800 (PST)
From: Jakub Sitnicki <jakub@cloudflare.com>
To: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
Cc: "Jiayuan Chen" <jiayuan.chen@linux.dev>,  <bpf@vger.kernel.org>,  "David
 S. Miller" <davem@davemloft.net>,  "Eric Dumazet" <edumazet@kernel.org>,
  "Jakub Kicinski" <kuba@kernel.org>,  "Paolo Abeni" <pabeni@redhat.com>,
  "Willem de Bruijn" <willemb@google.com>,  "Simon Horman"
 <horms@kernel.org>,  "Daniel Borkmann" <daniel@iogearbox.net>,  "Andrii
 Nakryiko" <andrii@kernel.org>,  "Eduard Zingerman" <eddyz87@gmail.com>,
  "Kumar Kartikeya Dwivedi" <memxor@gmail.com>,  "Martin KaFai Lau"
 <martin.lau@linux.dev>,  "Song Liu" <song@kernel.org>,  "Yonghong Song"
 <yonghong.song@linux.dev>,  "Jiri Olsa" <jolsa@kernel.org>,  "Emil
 Tsalapatis" <emil@etsalapatis.com>,  "Ihor Solodrai"
 <ihor.solodrai@linux.dev>,  "Shuah Khan" <shuah@kernel.org>,  "Sechang
 Lim" <rhkrqnwk98@gmail.com>,  "Michal Luczaj" <mhal@rbox.co>,  "Mattia
 Meleleo" <mattia.meleleo@coralogix.com>,  "Kuniyuki Iwashima"
 <kuniyu@google.com>,  <linux-kernel@vger.kernel.org>,
  <netdev@vger.kernel.org>,  <linux-kselftest@vger.kernel.org>
Subject: Re: [PATCH bpf v2] bpf, sockmap: Disable the stream parser
In-Reply-To: <DNHCB1ELJQSW.A9T0VTSJJKCI@gmail.com> (Alexei Starovoitov's
	message of "Thu, 10 Dec 2026 12:37:11 -0800")
References: <20261209094532.72177-1-jiayuan.chen@linux.dev>
	<DNHCB1ELJQSW.A9T0VTSJJKCI@gmail.com>
User-Agent: mu4e 1.14.1; emacs 30.2
Date: Fri, 11 Dec 2026 17:22:47 +0100
Message-ID: <87fqw3vlbc.fsf@cloudflare.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On Thu, Dec 10, 2026 at 12:37 PM -08, Alexei Starovoitov wrote:
> I think the maps have to stay. sk_lookup progs have no other way to pick
> a socket for bpf_sk_assign().

sk_lookup users also have the option of reuseport_sockarray, but there
are a couple feature gaps:

1. reuseport_sockarray doesn't allow single socket to be linked to more
than one sockarray at a time,
2. there's not hashmap variant.
