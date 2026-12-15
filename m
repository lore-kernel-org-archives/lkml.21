Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797308298;
	b=rqqCiMHdOhBtF5wI3rBJ29j0HssJKlyHm1F3dkqE/eKfBsx6BKlZMosuzFYT06aDeN/i
	 bSOmpaI/J/I4GZRNlm2fhceQhqkM+i/V3ipTz2wJQSgiWatMUqJysnGgx4PZTsWbOO3yd
	 /NP53g/Q1vavh72pd7ohHItNefBiLx3Wbweuqi17XCcIYD5DNJK/wgbOUzSPxHKSR+53x
	 Mai+6L+jiiMcK+chlMKSPMcuBYB+A4rcv0Zp0BKHWG0aaOGYHwXaFAnlgQ+8svuqfG3SY
	 ba7JgsURZsvutglHn/9Uk5/8EQwkwxbo777I2yTTMZ+lzA40eSNHFaENkpUuaXCcSgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797308298;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=eCXDexatA3jNnAUNFhF22uLxm1U5iJd6DfMm6Tkh2T0=;
	b=3HXJwa9rsL5f7YFJtjz7tW5F+IVH75ekV+MLx9IQ2/QUFes/sWOZo4sd3RG6ZD3GWx/K
	 b+5K6voToh2TnkdD12wN9t9UdmB0vyslbvR7Od7Ansd0bohASawbbbFlHbn37FINnr6go
	 pKAlM9GK37Sd0FXUbZjoUdbALv3RX+/ipQgmYOanpZ5ZfwrJEZrR+zTPySJ1Zuz0Afe3Z
	 AL0/K1SfUA8DHNIJYR0CmdAZMveXE0/mjyefjA4mLdIHETl/hm6OY2/ftlgsSU5ooHeQP
	 laoGugXXBsXXumMa72NNNmtF5Dyiz6NSStqI9E/6QtnnuTKcmi2OO9GuX5OGRf72hhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="oK/JPQHL";
	arc=none smtp.remote-ip=209.85.219.69
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9FB3606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 04:18:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9FB3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oK/JPQHL
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-923e7acf45aso4546776d6.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 20:18:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797308297; x=1797913097; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eCXDexatA3jNnAUNFhF22uLxm1U5iJd6DfMm6Tkh2T0=;
        b=oK/JPQHLNB3hC5oyYv7mfskuDzp5Hk1A9PPxkca9LFHVdDuACIuGw22pTbqOnjBz6b
         Jiw/dMCHZQATZDA2/8tjpbjiZHLThcQv7jgAKMk6W7+e9FsbSpVtVd40RBDbFpIm8fhd
         4Cz8YAtpds57fz1MYj+0WiTTdj5gzDrEzjNLzoNUTgyzGZ3BwjpT4YjclFj6abD0BXGU
         7TEpgtarpfOTdgbXgxryQlYb4gtMGzk1lcqXYT2M0hwm7sRfHn5+57DBp1TzmtnBeyiE
         9WGrDdX7YdIhu2WDOhtPOBUo0W60Kr8gIyTBEAM91FPvTJul/bahISMbwcc99VfaZxIg
         k0DQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797308297; x=1797913097;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eCXDexatA3jNnAUNFhF22uLxm1U5iJd6DfMm6Tkh2T0=;
        b=NwFY2B8IlTEJ6U3iKzz64DycWAaOmKIihLYqppvDyzvkQW4upQ0m33vJHuVgZSfTtl
         JT85xJIbLhqEBADR34ScsMZY800p/5xoggSFdMW05DRZKZMYfIQOoO/COWfsEPybwVWB
         o6BO62t+YIOg6hFPORK2CNSuX31tY/Y4sp11OelASY2MIY0EokX022qTZ7cUnjqqzppd
         jqbMW4S1rZpy5U5neNL9BaQW3uhiJhxBuQ+LngVvRsUC+Bhmq/dGACzoJJnlud3sUlwo
         H9BlFHxHqopczyfet+jgFM0u6Cp2vZafzt8bzrqFG3hZOsX2opqQSC9PhCTT5vwzcjAr
         /jVA==
X-Forwarded-Encrypted: i=1; AL+hErGHm7gM9ydHMIzL9NCr5gi+CSnExTvUKnv3qMtytGCrUjJilERNQDryeGpWGPwP9vqlgEmH5v9aw162TW0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEMxGmEbC0PqFCdmOz2s5mDuVMBEHEMriKmwAC2lAKgHcnEHmhp
	C4lI962qklQkRq2JEv3qf97nOYhxFygnJfw/MFZXCrz1/OeF8CvMSpwkwKlNfF4gVj5iGdlps3Z
	xUCKN02qC5Q==
X-Received: from qvh11.prod.google.com ([2002:a05:6214:d0b:b0:923:c140:a440])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6214:328a:b0:921:6595:a2c6
 with SMTP id 6a1803df08f44-92423bdb55cmr16073806d6.21.1797308296597; Mon, 14
 Dec 2026 20:18:16 -0800 (PST)
Date: Mon, 14 Dec 2026 23:18:15 -0500
In-Reply-To: <cover.1796594604.git.chris@chrisdown.name>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <cover.1796594604.git.chris@chrisdown.name>
Message-ID: <willemb.3797069e8d1fa@google.com>
Subject: Re: [PATCH v2 0/2] netconsole: give the console of each target a
 unique name
From: Willem de Bruijn <willemb@google.com>
To: Chris Down <chris@chrisdown.name>, Breno Leitao <leitao@debian.org>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Shuah Khan <shuah@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>, 
	Gustavo Luiz Duarte <gustavold@gmail.com>, linux-kselftest@vger.kernel.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, pmladek@suse.com, 
	john.ogness@linutronix.de, printk@lists.linux.dev, kernel-team@meta.com, 
	Andy Shevchenko <andriy.shevchenko@intel.com>, sashiko-bot@kernel.org
Content-Type: text/plain; charset="utf-8"

Chris Down wrote:
> 0d97bae9abbe ("netconsole: register one console per target") calls the
> console of a target netcons_<target name>, but only 15 characters of
> that fit and a target made through configfs always has index 0, so
> targets whose names start with the same seven characters all register
> a console with the same name and index. At the moment that only means
> that /proc/consoles can't tell them apart, but with the per-console
> loglevel series [0] applied on top, the second such target fails to get
> its directory in /sys/class/console, and the replay trigger planned for
> netconsole [1] would go by the same names.
> 
> Patch 1 gives a new target the lowest index which no other target with
> the same console name has. Two such targets then become, say,
> netcons_target_0 and netcons_target_1, and a target with a short name
> like foo is still netcons_foo0.
> 
> Patch 2 adds a selftest which creates two such targets and checks that
> /proc/consoles lists a different console for each, since no test looks
> at the console names so far.
> 
> Breno, 0d97bae9abbe says that names can collide, so you may well have
> your own plans for this already. Patch 1 keeps the names you chose and
> only uses the index to tell them apart, but please do tell me if you'd
> rather go about it another way.
> 
> This is based on net-next, since 0d97bae9abbe isn't in mainline yet.
> 
> v2:
> 
> - Find the index in a single pass over the targets, and fail mkdir with
>   -ENOSPC once a console name has no index left (Sashiko)
> - Use Link: tags for the references in patch 1 (Andy)
> 
> v1: https://lore.kernel.org/r/cover.1796410817.git.chris@chrisdown.name
> 
> [0]: https://lore.kernel.org/r/84b8d91693e56f6026271bc40553bcb6657ab24d.1764272407.git.chris@chrisdown.name
> [1]: https://lore.kernel.org/r/at84qygscue8crQi@gmail.com
> 
> Chris Down (2):
>   netconsole: give the console of each target a unique name
>   selftests: netconsole: check that targets get distinct console names
> 
>  drivers/net/netconsole.c                      | 65 ++++++++++++++++-
>  .../selftests/drivers/net/netconsole/Makefile |  1 +
>  .../net/netconsole/netcons_console_name.sh    | 70 +++++++++++++++++++
>  3 files changed, 134 insertions(+), 2 deletions(-)
>  create mode 100755 tools/testing/selftests/drivers/net/netconsole/netcons_console_name.sh
> 
> 
> base-commit: d5cf954cebe4f175dfd834e1dc471a3aa203ec7d
> -- 
> 2.56.1
> 

Please address the shellcheck failure in patch 2/2 (SC2154 on ksft_pass
in netcons_console_name.sh), Sashiko's Medium finding in patch 1/2, and
Gustavo's design feedback on Lore in v3 (with an explicit net/net-next
prefix).

pw-bot: cr
