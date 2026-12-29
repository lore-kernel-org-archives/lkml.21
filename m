Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798574249;
	b=GOZ+IXaY2Ia2/4j2h/pmVMbLhDGH1XjCn5CagKD9dCzLFK1ZYA3r8Kvp3u987QKYKYXA
	 3Rk7zR0K3hN2gcuyLFiYmVg9aunYBKUnV56Z2LCPZRH0BpKkiFtXuwra8QRhzoDoaxU5H
	 6omM/pDl9XqWObZi1EQp6phwtKuO8BkAY0MY6INaNaQIWeKRV+4l7sFttCNgnLPZthwxq
	 qHcZMJkXUBAHL+RIeWWK9ZpX1HW34owfZZ1urKAAWH2VfYjjds4gcM7/KZph8igHffC9k
	 xqnct7I3EKdPk4MGrGq242M9a+QR3wmP0X1alJNsIxLX2MC4j59y3fzvpKeYMvXsS/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798574249;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=qcVnsDKD3KMPEfbVgqq1Wn2gx3ozpdKYWbUf7SckZLo=;
	b=PCsmQrNspLI8qbgiN4EYC5CcQMGcHCJ7UBBi4LTTb/mAMy9GLTQplbZaWSq3kR3vJ0rY
	 HUacq3agb/ON3GVaQOkeE/Rybe4EytxlL+WG/oYv1IkbteR+o3aEkJKwX2a55aty6yF0h
	 tXZgvB9UXtXM/yVanTTn+i1EwWxPIFClvtZ8vYlIoDKZ5pb8liucM3k5wiyq+89t84wMJ
	 peF68jcid7mKHcvlOvlftUVpAJ2okhsc+l1KbLyNxY9+luDF+ES+aqEVOjV1jWSTuGDi2
	 IowVMHOOgc+mtGc/aaSgPg1h+9vQ2Du9P2FsZ+DpAGLCjDLmN73kLUs1d6z/KI/ZNew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eWTdzbCK;
	arc=none smtp.remote-ip=74.125.229.133
Received: from mail-dl2-f5.google.com (mail-dl2-f5.google.com [74.125.229.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99371606A335
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 19:57:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99371606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eWTdzbCK
Received: by mail-dl2-f5.google.com with SMTP id a92af1059eb24-1bd2ee5d04eso120578c88.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 11:57:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798574248; x=1799179048; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qcVnsDKD3KMPEfbVgqq1Wn2gx3ozpdKYWbUf7SckZLo=;
        b=eWTdzbCKv9Wdx0j8MVG8VWeZJovjNYaLcgEt/DryZJaLFCa36hgUAE6OaJ/hyqp93L
         dz6zI6jrciBtPG8So8h/YWKN8eoS9J10BlDDoEtlB+uWvpNgRzO6m+nU72JIjknipeFl
         n3FLMdIxvyH07n6fe1v7Ufk3clBW0ZIOsJM/AeXE9d8mPp+QGNjzo6oTAMNqhh52LJxY
         Ddzd1/cLi/b6E3JufDkrW0fsfU30/ADNuYzJhP8g+JyVK3lPi+v5CzHuY0KSgQo5kGSq
         GBvdTI8yL+n8UA+QSyHjRJiZNVoSC/WVLrhmbQEqlX+6r8fsjoR0lGxMXMKIvaeIO8Nl
         jyHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798574248; x=1799179048;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qcVnsDKD3KMPEfbVgqq1Wn2gx3ozpdKYWbUf7SckZLo=;
        b=aPMeabmrCCZUmYaFmStA3pOLgWDV+SHhYAA+JqEOwdKaZWAyiNonsSslBZXIc+MzGE
         L4hzRctMl7rSeDc8ay0bAbxJmEPgsR/mwceIFBUlT5zMLVVMae8EXm+mDFW0Wmjamxlj
         70fotJXWBdNlvyLHTvkzyRZuWISAba0gkqUySgmB5WEU5mYBpkTAN7xJtL9v3F+SkKEe
         yAKgu6owTw8WlXDj+sVcChPLpXNCuEJNPAW2GkfILoS6CN8wlkIjYCy+z0TAK+Vi66CO
         bLT62QPED/UfEE9Y5dwmEenPvU4ThUjklPhkQp4jl37g+3dCf3HmIumh4L6ek6R/F4VQ
         rUwg==
X-Forwarded-Encrypted: i=1; AL+hErEcDw+gGoTapmZ2Ngv6+OxTDLzI4nEvOEaDHRHPYQJsq+P8NT7rgjX3xB7/fJo9BUlPD1fEmnljBlwAaJg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGrXLqTY55k8OB6lP2Yi2jiTgeXr5iz1EVpO1Pl1gqVrnR9EqW6
	r4pv9sqFUGbu2wx0qcCHFdnL6nOfsuOmxW6FDsZklxah6FUf2qR1Bo+X
X-Gm-Gg: AZFdTZeIkcgxIJZTF8RkCYcxFjDKmbIRxJ7Kxf5Jl53FrWTCyyWLbQQCr5qwSXn3aUY
	6Ung8e1AQnQMBUl4hVm8RaUUqcxgyvTRpNP+nMoBBDfAmwQ4UjxmEz82y5hiNehQ97L79ekyhSu
	FG51vrB0IXEGNs9tSUlk82MOIQUb7/l9Xy5BhoEYQNwyaxMQqOcP7bAk2hjJ0HnsuczIsMdWNQT
	3DJbPMQPWh0iSnEJcBsrlFJFVGyQ//HzNdEPD1K/o9YewlnG8dCDoa8SWeGlK5acDvM7Y2G9Zbp
	7Y2CZrfN94V7+eciwH23zE0RCoTxyuW79Lxn2Nw2Z2Widna0ZX4VPYF8Wt3BdBSOFWOPHVP3Our
	jsZtGPNhasStG6o+cQ3lOdI58AkfiBiEgauQ9nQ/U1Qvbibd7m/1EhEXamO2bbLXD299ke++mT1
	+jtT/sYlz9N8kqmsUXUgYKJlq9+0rSVljseim9E1S/5XoTwTFWIe3gln91XchmY0qnQyREjQVdk
	yg+y4M+LhrGjjarljVsH6xsphfq0AO1swOTE3MTHyb4A+65INNpL8RUfCxPjr4Z5qKsvQ6CPytF
	5iLbTJAs0oRxjKXFh0hasS+eZEZndW8eVob06sWQYRWw
X-Received: by 2002:a05:701b:4583:20b0:1b6:15cc:b7ef with SMTP id a92af1059eb24-1c9b8c2a1d4mr22703909c88.25.1798574247408;
        Tue, 29 Dec 2026 11:57:27 -0800 (PST)
Received: from localhost ([2a03:2880:9ff:45::])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm106470458c88.11.2026.12.29.11.57.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 11:57:27 -0800 (PST)
Date: Tue, 29 Dec 2026 11:57:21 -0800
From: Stanislav Fomichev <sdf.kernel@gmail.com>
To: Eva Kurchatova <eva.kurchatova@virtuozzo.com>
Cc: "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, 
	Simon Horman <horms@kernel.org>, Sridhar Samudrala <sridhar.samudrala@intel.com>, 
	Sabrina Dubroca <sd@queasysnail.net>, Cosmin Ratiu <cratiu@nvidia.com>, 
	Stanislav Fomichev <sdf@fomichev.me>, Faicker Mo <faicker.mo@gmail.com>, linux-kernel@vger.kernel.org, 
	netdev@vger.kernel.org
Subject: Re: [PATCH net v3 0/2] net: fix self-deadlocks syncing features to a
 locked lower device
Message-ID: <azQPhj54yxrCfHyJ@devvm16445.scu0.facebook.com>
References: <20261229011252.4163902-1-eva.kurchatova@virtuozzo.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261229011252.4163902-1-eva.kurchatova@virtuozzo.com>

On 12/29, Eva Kurchatova wrote:
> An upper device that lacks LRO disables it on its lower device under
> the lower's instance lock. Two notifications can get there from a task
> that holds that lock already: NETDEV_FEAT_CHANGE of the lower, and then
> NETDEV_REGISTER of a net_failover primary. Originally triggered by
> enabling mlx5 LRO on a host with VM macvtaps on top of it, an identical
> syzbot report was found. Does not reproduce with the series applied.
> 
> Tested in QEMU with lockdep and KASAN, netdevsim as the lower device.
> The net_failover runs had Runyu Xiao's net_failover fixes applied [1],
> without which lockdep turns itself off as the failover device registers.
> 
> [1] https://lore.kernel.org/netdev/20261220102809.4083760-1-runyu.xiao@seu.edu.cn/
> 
> Changes in v3:
> - Skip the lower's lock when the notifying context holds it, instead of
>   a trylock with the job deferred to netdev_work, which runs without
>   RTNL since commit 5a81c72ef9ad ("net: run netdev work under the
>   ops-compat lock"). The feature is disabled synchronously again.
> - New patch 2: the same deadlock from NETDEV_REGISTER of a net_failover
>   primary, which v2's trylock also covered.
> - Rebased on net.
> 
> Link to v2: https://lore.kernel.org/netdev/20261027140121.1192299-1-eva.kurchatova@virtuozzo.com/
> 
> Changes in v2:
> - Send no NETDEV_FEAT_CHANGE when disabling the feature fails, the upper
>   deferred the job again and the recursion overflowed the stack.
> - Run the deferred job on a detached device too, instead of dropping it:
>   before the patch the caller waited for the lock and then disabled the
>   feature regardless of the presence.
> - Correct the kernel-doc of netdev_features_change() that it may disable
>   features, and explain its locking.
> 
> Link to v1: https://lore.kernel.org/netdev/20261023000951.237641-1-eva.kurchatova@virtuozzo.com/

Sorry for coming late to the party, but have you considered a direction
similar to commit cd1c188db109 ("vlan: defer real device state propagation
to netdev_work"): make the upper's FEAT_CHANGE async.
We'll have to fix each particular upper (including your example with
macvlan), but at least it is gonna be consistent with the direction
in cd1c188db109?

Also, you mention the reproducer, would be nice to have it in the
selftests tree.
