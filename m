Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655330;
	b=aGb9IfXCuYjrd5vktQLY2nAbEE0PcUdYXqrBERpt2oyPrr8sRQK9Hi/KjZxC+DPFOg8o
	 2pD/TshptaWfYzSmQNOZPmxycMCvm0CY3mJA+ZMIGhSb32kQrRGoheDZ/NrRJfuT7R1IC
	 mtlr1zV9Jt3NvaQWy/I40OfG/fvTULyWL5QimmZsfD0+ZKtYkgG/0h2JV3RmRKtQM5hLH
	 3xC45Uwe66xrClQvnuijNWJSxEBFls1KUthvP6sH7t7kfUeBD7U5pfjLOWKDlDqQea9o4
	 hzhO4Dt5081GlN/2Ne5xd7/tA+OEUTZRwXh8/jnTWG6o6n2+XTOUsUEUEROExnycm6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655330;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=5rCx9FrAs278H/jDnCfcGJ1xfdbDRmERZ9nM7M7Ap6I=;
	b=PwnN9TMw9yLaIVTDWzMbGSkBG8hFnTDe6SRzCaHoZLmMQTd1HrN7DybUkai6P0iU+4KS
	 BsxpAY9jje5kfGbMA5Y1nU4xYzShpdZWHPhtm1Uzmb7vwudTrJ1JmZJXTkO3HIWivaMV2
	 GX6vuVwRjpmsNAf7XwejtRJdxVCYchS+vpAFVU89CYKXleCcc0IoBJUm93AGwVx5uJBeI
	 K3dRD9KxcPrPOlQF7Hu5GIAvZldYa9I09wLpIk+n3VrvGqNmYFViCp9NW59vmY3cxqZuT
	 77nkHpeonhK5pKG9Va3C3f0cyNHxy8hVEJ2Q1T9gRiHPa4RvfNuSNkCTVH1YZbhJ0sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b="Oi0Q/Zat";
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B10A606A332
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 14:55:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B10A606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Oi0Q/Zat
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4a5177d78c7so34828315e9.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 06:55:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796655319; x=1797260119; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5rCx9FrAs278H/jDnCfcGJ1xfdbDRmERZ9nM7M7Ap6I=;
        b=Oi0Q/ZatNG3Z8/CEDdq5bGqyOTjrHbKEDtqBeLH8KQiQ8EV1t2NaI+Jj/Mig7GM01X
         2ykJlqo0dlA5/T8fDTZd56ftowHr+Ocf3mguO9Y8hmpQ3XvILCMSnIhd30oS36H9nlXr
         mxvSIPtc8HGOb4OtGHEnOcBc/J245cAwjIpFNsX4fp6y36uCNKuS5nQIh3o5sIaMktcc
         raF8HCeyIzsQfqTdPyugwVthE0o/KZZ0H7jVwpSRdxBur88/nehQtXw9e2GXSjBA9oLt
         Y9LAZ7QRgqdTLIA+Gat+3jbHrBpXD4mUKD5AZWBnzXPQ0k5gOJkTmhPTajWrzklnJhu/
         z0YQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796655319; x=1797260119;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5rCx9FrAs278H/jDnCfcGJ1xfdbDRmERZ9nM7M7Ap6I=;
        b=NdsLIeYgAznMkidXHEeW/vA9hyQ+Wp8GIlTkrJ7/UcFQCNAIMEvA9T0HcPSL8LgEpy
         m6A94bPQ/IvNiKkduw5CT9JTxDzj2ScboO/GUzUheB0Y3Zg6pwX50VKq32Y32rVSXGOa
         gR+mj1nelN52E/stUICjZAqq/51OK7jAMxXowUNxO5lHF7TYR2FL2I5mBmdS8IvpDeU+
         R05sKb9JXn8zb6h3yQ/zWudfA61CwCYKyFk1hxIJvPnqqL9IIYuff4BIWX+JPkBqfmLg
         FaOGGzyiaf3H4/MyI0Rapvl7aSmU/4ZqXyVuGevTyvMRaH2JnUioKAkIOk4h7ombjcsz
         UkIQ==
X-Forwarded-Encrypted: i=1; AL+hErHKePpwvUuQO0z67Wnh/EoYii3VPSUlMYL4VwG6AA53GO9xmEhJGCOezFHmOSw4SGH93+dhSHGOiSeTWcU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+5U6d+wzTcrhnhvbMNTlsRBOjkUBlrss2lgHXC8Anfzjmxco3a
	r0n59Lq2fI0Y2vk32EnMmA6ZM1SkzySL0lApLuFfIT6et/hsUUPoJWcqi+pUkT9p7rk=
X-Gm-Gg: AZFdTZfefxSPFzTe9BTMiJn28rFftUtVhbXUvFxlsTcc5eN978R+cHpsTw3iW9yZUb1
	1j6yh/Yv5esDGey7dR8PC2hFFMt9ZTAqocQB2kcy24kcDqIFqn6S8HqBOVsui8mLCg0wWuAPAPi
	KLwFfvXKOFYNlPINnNQCszmiChixDz/8HqQvFNK2QwO/KWAYH4xYU6JUEMAfZpomLMETZPggJPu
	6h64jP9m3+SLfFx/tt6192hZ/8eFbvY/fU2cXV2xFHN8zsHFO3Ra14w0btG7n3FvZ30svKREJbY
	PYj8t5J78iZZNs1chDv+Dr18jaTY1VM1aTtprWDJW1m2++XY4Krs4z8yY/WffSgUjxrp28ArYl1
	sBSeNJbWdaE95txK7wMTq3N9ZgzGyDWqQE8ecwjMOpLi61pLYdWTiEI3I8Clxjdk47juj82EEGG
	yK3eFYTBk+3Z6sWiA/bDTApZF+Qv7gAJzlCMNwY14OqCK1ZryxizUh1YwpkA/w1UgvCe4Nc/onZ
	YRTgJxgNgjiCHele9GNLjYuXThbZgXTjyaTyu02BQWGQbjRt+tawQrZxfYagMbpW+JjBHaI+tJx
	IPln43CFaKa1wYpvnGn/jAQSEJ4u73e1JCA+4wfTNt5MaknepV7U6jWZzhjS96RPMJW03FfiSWd
	UN5UzjynKcQ==
X-Received: by 2002:a05:600c:8581:b0:4bc:5e8:80e6 with SMTP id 5b1f17b1804b1-4bc05e883c6mr3931205e9.29.1796655318843;
        Mon, 07 Dec 2026 06:55:18 -0800 (PST)
Received: from ?IPV6:2a07:de40:8100:0:89a9:fd0e:583d:4a53? ([2001:af0:8000:1409:193:86:92:181])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea25cd84sm286255515e9.3.2026.12.07.06.55.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 06:55:18 -0800 (PST)
Message-ID: <f4f574c3-672b-42aa-8a7e-3af46a5bbbb3@suse.com>
Date: Mon, 7 Dec 2026 15:55:17 +0100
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
Subject: Re: [PATCH] module: Clarify purpose and description of
 elf_validity_cache_copy()
To: Petr Pavlu <petr.pavlu@suse.com>
Cc: Luis Chamberlain <mcgrof@kernel.org>, Daniel Gomez <da.gomez@kernel.org>,
 Sami Tolvanen <samitolvanen@google.com>, Aaron Tomlin <atomlin@atomlin.com>,
 linux-modules@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261119-module-elf-validation-v1-1-69a74a84552c@suse.com>
Content-Language: en-US
From: Petr Pavlu <petr.pavlu@suse.com>
In-Reply-To: <20261119-module-elf-validation-v1-1-69a74a84552c@suse.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/19/26 5:25 PM, Petr Pavlu wrote:
> With the advent of LLM agents, a number of recent patches and bug reports
> for the module loader focus on its validation of module ELF metadata.
> However, many of them are misguided.
> 
> Loading a module is a privileged operation. The ELF metadata can normally
> be trusted, just as the module code itself is expected to be correct. The
> checks in elf_validity_cache_copy() are intended to catch accidental
> corruption and basic violations of the ELF format, rather than to provide
> exhaustive validation. The only requirement is that enough of the ELF data
> is validated for the module loader to safely reach the blacklist check
> without crashing on a corrupted module file. This allows a broken module to
> be blacklisted and prevented from loading.
> 
> Clarify the purpose of elf_validity_cache_copy() and otherwise clean up its
> description. Hopefully, LLM agents will take this into account and the
> number of validation-related reports will decrease.
> 
> Signed-off-by: Petr Pavlu <petr.pavlu@suse.com>
I've queued the patch on modules-next.

-- Petr
