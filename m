Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796184017;
	b=F2veyRtJS+VlERCYR944Tr9Og15KKuwVFXmySu5yrey82agLkDbcdhKQ+szzc8mqjd0v
	 DHF+VGfS9CfLPKql1GKW6hNoNsv9ormIg42WhueoQz+eszftyQOI47+ccr40KeAZ1bwCF
	 Bgw41ol+EdvHJUx0qeXU5D/IU55rcp42zi7pZM+aNb3yNiKJWCpaiBBFMnSfhvS6Z/FTm
	 SMOkUa2hHrdthUulAgW6T74Jcj+W1p41fbZQIzUdDby6ggxiCkFSw5TvUP7Cm1NcC260n
	 Isv2YFmITrbsYl3gBr797VqkczugcTnFy3O2NVet/H2fxOhNiBmUEZofro9NnctCzBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796184017;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Subject:To:Cc:
	 Content-Language:Content-Type:Content-Transfer-Encoding;
	bh=+8K+H/Zdw1jYT1DKLXEDnOqVmibPTAm5zy895aEICc0=;
	b=RrNZcwCcmdj+xrUVNxVJoY4yisxfP3rhNGOIjpDeqykMDQJ2tBEkV/XIdS7l51QLqibo
	 drqmlFI7OnYjZGhJcGkgjm1AdZMigXZ777R2do5XYSbpWMhj7t7BxpI2TuvTsDvkQ4qYC
	 x/0E2MUNFn8pOXj7I4k87OVyUqEk2IhLAt5JTzeR/SnznYVDQZZraosC6rZJPw9EWesqv
	 kbNg5yXsFAdOGZEsZqbhUGjvuSNuCDYCevVb6/Yvvi2iqT82vA9YE7QVJstwp9yYKtR5g
	 rj82vLWlL40hrflE4zflGUH2ayEwuroxdj1BzoV1VbxI2QdzR4DPw/+TurvJOoirJJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rlR4BGqD;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BAF6606A325
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 04:00:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BAF6606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rlR4BGqD
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-380c28f9e35so13229850eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 20:00:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796184016; x=1796788816; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:content-language:cc:to
         :subject:from:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+8K+H/Zdw1jYT1DKLXEDnOqVmibPTAm5zy895aEICc0=;
        b=rlR4BGqDuElzOvMTBWkZpzsiK/iEPLZsNOhPm5SYjp5q382KbP3O3FYvNV5xZ86bn7
         59Ka7ui5QilB+A9XK+ToeXIga05ZYa4ssMqu+RVHeySTEFBFRcbiD5cyCikzWnFfe8+o
         R4i7BFawMGFjoX9FjYKffZB4YmS5XlRw2QttroVweeSWSErw0/eQmlav5utR0FTtzedc
         y3C0sjjvJvmpoY/P5nLUb+VMRcgheURv5wpy0CA/c+BQrfUYBRo2FrRf/woylsyxpVSb
         RUGyTDk9dXPcTukp1X/OloLytoQ4ikSrXMJGc3FIbYLEhb9xAp1IWwO14RKwWQX3OmEg
         g3ZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796184016; x=1796788816;
        h=content-transfer-encoding:content-type:content-language:cc:to
         :subject:from:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+8K+H/Zdw1jYT1DKLXEDnOqVmibPTAm5zy895aEICc0=;
        b=xnk9TLcxdifaAXKI2NEGs3hgdnrGhi012/9eykmMsO9vqpWzvsF2wJ5Z9ezd0/jgSK
         K3+SCGlNd9K/gpYVWAEw1GZswUA6jWAUagiIC462pbT7jF84d59u54Hxmz7WdY6C3+Wr
         CMPgul9PN3xorEQ7VYhuZbDJM7tZ0mpAnPVDpxl1w9WaD3snQo/g1ym7BTlBaD9m/fKO
         RkBLMg3aH6mj0Z7iRyk18C5iukUvPFTGQnaVnKAIMRbmx1fZEzKZSw2Ad8e6NGD4n1AM
         dxfiTMfOY8KpbUAUig7JYfa+1x6bs7rSaic2HQXCLxwTw13PBRCYQRAxtgJH459nGCQJ
         hlhw==
X-Forwarded-Encrypted: i=1; AL+hErHVfuOTMpmK8Q90jbfNdZhrKN3C87r3ZQ4W6iOVP2QgiqO3yOe+6YyyeyptPc1MEpWsaUO95xQApQCeRS0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/tzhX1VkW0FFx8mJA0dTqKs8CmIUMRsL82y9w9pqo+EYGY1yvM
	BMD1foSVR4BJdrsOooiOqJS6xqlQnh+UgNSiayNRYMF24izS01Rphn9R
X-Gm-Gg: AZFdTZedb7wkbRCG/Cmt8Kzmj6GGRAfkrimMDHlb/TwZ410wdLrIdMGkMZzJ9JiYgvu
	iiZWD6viCLM/o8BxJLNA3tcftqhFOd22g3XMoSB5si9pnkB6nEE5WgIasNK6JsjQNcDaB7NRmTK
	T/+ijICtSHXBq6k8hqcNT5vM3Sq6T7k1s0jzNc25/PdsAatXwtBJBFmvnipnaadSk+zRs57Ja2i
	XzYzXB0At/mBTTjS8GdeuyAow51AfAyVM7YZlP46X8iH4zJQ8h0Vl8iaZhWN5QG73w666Q/M2V8
	oMvHx6vud2IcLp5OxHyCuuwLowIB8MK41Sy0ohkF3ucembB3j7I8+jtvxiLKFVUSgC7mG1Xi1X9
	xroiUeijgwDehuYzARj6tnaI12qEqn8SS8mStXn+nIsKxyNSF+aSu07X4e8VB6wvw5RRHCYCoT1
	fQksf4kQNpeDvl76q6Ujd8vvVJ08e5BHPK9MINdAU3j/FdjC9N7bh9A8Iai5PnAb4bR9KhVS2ct
	1LYp6PzaR2IpakU/2QQk5hCmjm3VbYYOoDDZibzxR05WSK9HIYZXywoyHnTJHz4vjoJ225vyB6I
	w9SJaAwFAtHISs1uMAFJ2Pc1mmOywHgM1GS9FfDTZREuyl5EdpuCk87G1nE87/Ov/IN3kw3ekh3
	zkEJmMiVL
X-Received: by 2002:a05:7022:1504:b0:1b5:6e28:a2a6 with SMTP id a92af1059eb24-1b56e28a3ccmr30771156c88.9.1796184015461;
        Tue, 01 Dec 2026 20:00:15 -0800 (PST)
Received: from ?IPV6:2607:f598:b3da:290:d166:e547:104c:84c3? ([2607:f598:b3da:290:d166:e547:104c:84c3])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5566c3052sm88145221c88.1.2026.12.01.20.00.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 20:00:15 -0800 (PST)
Message-ID: <90c6fa9e-6f3a-4618-af97-e39d8daf18ed@gmail.com>
Date: Tue, 1 Dec 2026 20:00:13 -0800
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
From: Bozhen Peng <bozhenpeng93@gmail.com>
Subject: [PATCH v4 0/4] platform/x86: bitland-mifs-wmi: Support WUJIE15 PRO
 HPT
To: Ilpo Jarvinen <ilpo.jarvinen@linux.intel.com>,
 Mingyou Chen <qby140326@gmail.com>, Ilya Gladyshev <ilya.gladyshev@linux.dev>
Cc: Hans de Goede <hansg@kernel.org>, Armin Wolf <W_Armin@gmx.de>,
 platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Ilpo,

Thanks for the review. I've split out the preparatory changes as you
suggested. HPT support is now in the last patch. The final driver code
is unchanged from v3.

I build-tested each patch with W=1.

Bozhen Peng (4):
  platform/x86: bitland-mifs-wmi: Allow per-model hwmon configuration
  platform/x86: bitland-mifs-wmi: Allow quirks to override the power
    check
  platform/x86: bitland-mifs-wmi: Add a quirk to hide extra controls
  platform/x86: bitland-mifs-wmi: Support WUJIE15 PRO HPT

 drivers/platform/x86/bitland-mifs-wmi.c | 134 ++++++++++++++++++++++--
 1 file changed, 124 insertions(+), 10 deletions(-)


base-commit: 9c82959c37bf69c2ace8a0f975cf2129ec1fd982
