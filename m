Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796515471;
	b=cTMZAugB6xccHuq4zXu2BTmVzGr9KtrjHWr0YBcqDCPY67IeXkuOTECO8YhvJU4YKLm1
	 sNDP/ZDahNniiI+Rz/ONz//+7JdkjcIBJ7Zj+PPXJpa/RgmVie9JQPrAK9usrLo9CI9nF
	 OsUBuLgk6QsbgHw7mOy9nNcK8NP0rZk931Fn4faXY10UxsjWQygnojOjk4VE6tBgSa93q
	 xhzHqGm7t+juM2ez0ggKW6axOeTOS9tQWknHKkrvkChsM1xQnab7GWqxBW6VlKTVJAa1L
	 igsPFHUBITX5FKOX0qV3dcXiDmmogsE7Z1ydUEGQTwWFGJcOM2x5K6KE0K9GBgCZ8vA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796515471;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=jUk7nmQrDZH4odEwQqSq8haBBsE1dsPlY7GsSnbI4JU=;
	b=jVQ3ATPsW0tOkWUm89lvqPTrCT4h2dbsFWDijUBtc9OLJdBr+TX6rgCx3egBKURoXLt0
	 cpVuEpCO8zefMdXkiwGLlCnAJJ15LNZ1PONQ03H3q7kWZp9Xf0qWJzfDmKPU61xY+8tNR
	 0itKHluY8xzksrEsxwn0+VdKYIw2Ka5WKy4t4asaaJ3VqGeu4B760mcpfg4bKBGbL2wL0
	 h41a+IQaNczEISr3GeV/qz72M2s9EDDjyuvhKh2GQNfal3lj1Kn1z/3oRiB5vRse6eVow
	 /yZVf5KoIHj0DHhX+18KIltS9XM7oKunMdIxK8MdIPJQQ3p8WE7PiuEUTnOo8C4ETfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QSLmXzc6;
	arc=none smtp.remote-ip=74.125.229.5
Received: from mail-dy2-f5.google.com (mail-dy2-f5.google.com [74.125.229.5])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54812606A322
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 00:04:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54812606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QSLmXzc6
Received: by mail-dy2-f5.google.com with SMTP id 5a478bee46e88-38748027e51so2183490eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 16:04:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796515469; x=1797120269; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jUk7nmQrDZH4odEwQqSq8haBBsE1dsPlY7GsSnbI4JU=;
        b=QSLmXzc6gHiHVAbyjpazbWWp3bOTbCGy+BT8eWo1gSPT1ZcLQIw/BzLT1cZdUFObhE
         G7+NHI51oIsFlNrBT9sGY60ecmAq/rXqr/bAK/jrfAgytPF9rFyPRJ7iVQxDFmoRZ4rM
         4+6yvFyJzjsb72HRF9ceEdoZ1RbNBtPLbgrTSD0kVxzXk1ZixqirMLy13rrhH62UD6T2
         lV6SbPzrTPJ4Ctvxp4Ut2uMYxs+cRobpvl3+nDrPTJxkzvQbusqKvQBTqnCSFcaqbTz3
         mCxvmgm3qzRYFtwVwyckcXkdgCq03w4NoHkYM0NIYxjU05kwTKzGxpTUkRs+A/RvMWSn
         IsLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796515469; x=1797120269;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jUk7nmQrDZH4odEwQqSq8haBBsE1dsPlY7GsSnbI4JU=;
        b=OIBlaCqhJQraZPxYz6j3nIPXRIIss4hutj8ogXUTmkOqThb3b/7a9W+Sx7iPmK31eA
         cbqdn1IhMMxSjwvXTo4xf4FamJyK2iT0S+9vL5lCoCvhX3byw4znUcxcY1Xpccr+kznc
         Pmk6r2Vxr57Kb56okxKv2B0BFszWqlutT6L6BTawmcNfHaz11dFevZWGuZpdOYHBc+1y
         UFSdGK6l7qoy+V4cHEZXAGLs8PsheP8+1eWZAgj+DBSiK6ZdaCk4MoP7h1Q8aYx3vDL7
         wiAZTa+EQ5Wn6jRhJ2iMSHCITE/FovhRMZ5POfUIsC91MLvFL4Pw5BgEmAMDekI1Shov
         cXQg==
X-Gm-Message-State: AB4q+uHS+/uYs7hOf1GW9ZhSX2azV7ctMKoY+qne6G/U77YkXN4ym1H0
	OiFBPFpHf2JgP1THoZQmkIUmu8h+oHBEU7AxIaCLowyLifIOAWKt0qsw
X-Gm-Gg: AZFdTZdY/386wxIMGleF1GfqPT/adLfoqiqnCuT/WFCcl6275dWR1CXhfvlRrYk3D8e
	SiiR3I+KDhcWGfRYvKWeKD5DS9JQ+hX/Hj0mxe7ZnuWjcYX+pYF/R7LjoR99RnthHIFJCi8GoqX
	MkWy/YewtvBfvO2iYxsQooVY08/sfntm7lNvh8jCEGm18QdELTy/Oq0thLlyjiOPyuVplLP+qpx
	Gf2OxTCROLcGfQkLNEWnyqXXGKHx7Z2o0yKzFWkgITsPXiY+F43tk8oFhbvrmKvKxGv3MYAwfQu
	V2PdbMfAreFYO9hkYUx6g2T4P4eoT/fRNSn7my3/jtPpsaC4nQCAdt6o1Do3W68vOQU+qj79XdD
	LinuLjEGljXzhOI3aZaCBWcGuVUm7ax1Jlq18m4GbW7ZrXNMancbVcyt6y6mK3741eV38WlOgPv
	I5MYrjnnDsH2DWGBwxVS9neuCgmVZ1dMHVGTnPEsVn7szB0bkqDbyXsWNg9OOoMgBRMBP1w0jHj
	Djv4BB84eydt9ymAzO/Bjb41wdS3GkgpAus8JTbrmOkaNoTuZ8Q7fycWtp4S1DUJilgPbiuPliO
	VE/FrHIQbmf33ssocBFHMi6rYOvcfSex6FeNa7cb2nsXBl9uHkObvi55N1QG+pU36MVKX0kyGHS
	wzK1OgFQRGagQl1v3OxA49YU2E4kU4sfDvSlyjUR+IpBBf/evUAoR4KoE8HSPTgu/Zd26qehPWD
	G2A5W/V1UNNMAkbvETAXkj6Pk1SkCJwDI=
X-Received: by 2002:a05:7301:279f:b0:387:4ea2:b362 with SMTP id 5a478bee46e88-387521de23amr6622312eec.30.1796515469355;
        Sat, 05 Dec 2026 16:04:29 -0800 (PST)
Received: from [192.168.1.16] (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5c89sm38320144eec.18.2026.12.05.16.04.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 05 Dec 2026 16:04:29 -0800 (PST)
Message-ID: <bc0047b7-b1ea-47a0-b73c-2e7302952189@gmail.com>
Date: Sat, 5 Dec 2026 16:04:27 -0800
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
Subject: Re: [GIT PULL] soc: deprecated platform removal for 7.5
From: Ethan Nelson-Moore <enelsonmoore@gmail.com>
To: Arnd Bergmann <arnd@arndb.de>, soc@lists.linux.dev
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 Russell King <rmk+kernel@armlinux.org.uk>, Vladimir Zapolskiy
 <vz@mleia.com>, Aaro Koskinen <aaro.koskinen@iki.fi>,
 Andreas Kemnade <andreas@kemnade.info>, Kevin Hilman <khilman@baylibre.com>,
 Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>,
 Andrew Lunn <andrew@lunn.ch>,
 Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
 Gregory Clement <gregory.clement@bootlin.com>,
 Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>, Frank Li
 <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
 Daniel Mack <daniel@zonque.org>, Haojian Zhuang <haojian.zhuang@gmail.com>,
 Robert Jarzmik <robert.jarzmik@free.fr>
References: <7d052ff3-6d0a-47ff-a1cb-b7864ad2c248@app.fastmail.com>
 <6e65b544-ac64-42b4-a204-8bb2ea0008a7@gmail.com>
Content-Language: en-US
In-Reply-To: <6e65b544-ac64-42b4-a204-8bb2ea0008a7@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/5/26 15:48, Ethan Nelson-Moore wrote:
>> Link: [2] https://git.kernel.org/pub/scm/linux/kernel/git/soc/soc.git/ 
>> log/?h=board-remove-7.4
> 
> This doesn't exist. Are you planning to push the final patch set there, 
> or did you mean to point to https://git.kernel.org/pub/scm/linux/kernel/ 
> git/arnd/playground.git/log/?h=board-remove-7.4 ?
> 
> Ethan

Hi, Arnd et al,

I noticed that this patch set removes mach-rpc and the Risc PC drivers. 
I submitted patches to the ARM patch tracker several months ago to start 
cleaning up mach-rpc and removing special cases for it, but I have not 
received any acknowledgement of them, and they are all still listed as 
incoming. They can be seen at [1].

I also have other related patches that I have not yet submitted because 
I don't want to submit even more patches until the ones I have already 
submitted are handled. Crucially, they include a change to detect GCC 
support for -march=armv3m instead of checking the GCC version, which is 
necessary to build the kernel with my lightly patched version of GCC 16 
which restores ARMv3M support [2].

 From looking at the list of incoming patches [3], it seems like other 
people's patches are also sitting in incoming for a long time.

Russell, are you still regularly using the ARM patch tracker? If not, 
how should we submit changes to core ARM code (which can't go through 
the SoC tree)?

Ethan

[1] https://www.armlinux.org.uk/developer/patches/search.php?uid=4435
[2] https://github.com/EthanNelson-Moore/gcc-arm-retro
[3] https://www.armlinux.org.uk/developer/patches/section.php?section=0
