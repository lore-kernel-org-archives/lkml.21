Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.133
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797671865;
	b=P3X3sqf8H2RflMq6EM68nFcwtAI3tBikbODMLMiZ1P0cGhI9cejbaCekHoBcRPdbfhgG
	 n7B5C7+mPIgU2Ur+6RYHUoZvxUnI6Jii1y8IGCWA8VRgQmrmHjDZuPJNjlP/8uCERn4Y+
	 UM6+OQAOW5ftjv04rsai7hqZfXyYKmIQEchhRC2yi+kcDrd0tJP9nGkyW2cQNr1M9gyj5
	 uBE4BwdQdIy5OF7adlM4FHYyjEycLCeG0BGLCxfgzAtMtPRRaBQ2p583PpHLFZbvMr+A+
	 BHp4MILx8+Wv/vch1auiljYgxHh3m0PGvanFHFxRK9XmK36OdkWmwUmMlReq4XqdUmw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797671865;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Pkp4oC+aw4agAfZaN+cs8/vYipSkCUFztPQOBK+WOww=;
	b=H48lBm1JdGTAy4PB8Lnxqt60N4Q92OL0q1STk+uu36vl0X/E8L6131MQVBpGW0C54mRc
	 gOAwQsVNugRK6fCbeNzqLozV5A5C2Iqw9WLZNUyxLFROTpl6wHyUf5C+NU7ngu+ShHdOl
	 YK+9Jq/zIYU3tZgwQHZ0qov6kpPN2KiPgm5Fo/T0RwGBpBCxg/GpAdbTEPs/ClDl9eaO5
	 t7UgsvPpztWQIpTgT6WkyVqKpguNhywSchTDcGFh8vvlysMusMb7OKofFF/etoafcQ+ta
	 BY4dENXQkmHYyZm1h9us2NoXqcYIzmDUXwZghUEMZsBZx4nYzkD9eC6eW8uZpoJT4Qw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0ljFQdv0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.133
Received: from mail-yx2-f5.google.com (mail-yx2-f5.google.com [74.125.224.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C2C7606A334
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 09:17:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C2C7606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0ljFQdv0
Received: by mail-yx2-f5.google.com with SMTP id 956f58d0204a3-681d4475acfso58052d50.0
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 01:17:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797671864; cv=none;
        d=google.com; s=arc-20260327;
        b=pkvRL8hJe/uDwLVZJWZo5TYEvYWhjfGJER6+5ooKdIeBTDAyjjm+vz0CTOTXtC4SEc
         gXe/5ld9VjyLIL7ffVr0loXp0NcALZWCq7eokOAwMy4DzLC9md2M/5XqyfxzzAdD0PS6
         kmgAN7GoQC+vWc2K0nZMJytgXJcKuzLVOIlhC2aWYf+EvcPsWzpb5pzFtdJtnBZRKjG+
         tGHp+DIA3QJwokh31er0+nOWBEWfZuVss4uzv8gJcs2+YRz1PS7K547XOa75hMPJeUg8
         VJaL4TFY1nVOC+pYA9GBKQNQNmVjJWLg1uRHtG7ciTNaiAHeto7QT0c5fJC9G9Sn8hHW
         1JSA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Pkp4oC+aw4agAfZaN+cs8/vYipSkCUFztPQOBK+WOww=;
        fh=Ar+w/+UsI7o07h3UIEg7CTPET1ohQwlw+R0tBrIvVZo=;
        b=LBgIbZYD/yL3O7yymCgIXc0kGr/BSw2HUMacf3Ytp51gUcDdzCiu5ZkaqXUO0Am8xP
         AxtdS2/yzxyLDAppxKDmIpIupIqDeAOWXsLEssperU2+81mDxsAde3APP4caSGwXJBt1
         hlfAJrUahwLqA7xVVmwJW3zdiDV6i1ynvHJhQPZXOV6esx3mJkpIXhEfsZhxJzekQcyv
         N6kgzNS01aGugbWrejESwsIgGHcDAyd6jkQI2crOkqs5hNTM8kV/ibl69wS8j/xZHUuk
         3J/UPn+ZSgkNxXexb3UCkN+PXiUcs/+jyL0A8tZwMnnR8ZI6A7DkwzSl0/k34Q4adJya
         2vhA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797671864; x=1798276664; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Pkp4oC+aw4agAfZaN+cs8/vYipSkCUFztPQOBK+WOww=;
        b=0ljFQdv0dLYVqHLHysXJiahkTnkn2mWORB1o4/62PnP76GgmrOZxORyTneBYTQ0qpX
         KIyqZEnVcRdZDY3Ii8Xlgh/Ws27E37udfghR3/LxUuo7z53sIvtiXJTKtq7QMCUtKq61
         wOXe+850Mjdan68ZLGxn1pyeN2lENns7brVL+FPmMxymAfIQJjMaw5eJypWaciWN3Vqs
         TlPbtLApSIoTQrTuBPVy3mDc5reyEpxaj6gWXwSUT6+tl5wuFFhMBjLqytBdnJlzRdcy
         hwXmcl1x+U880g/f7soX1po62R7ptSIdLRnZTFzHTW8e5Z35CmvkTEdVd11vN5VZk19G
         wbeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797671864; x=1798276664;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Pkp4oC+aw4agAfZaN+cs8/vYipSkCUFztPQOBK+WOww=;
        b=F9jZW6PxasnXQzqQE2hHbgMuLoWPgPKBo3BUB1yIOoTbfa6w/P5WGNLZ7BG85HakRj
         5EvB9KObX7levKuskL/cdl5ovs/sjJQi+ZukLZGaRiV6WZQmZkqXv8EX9Us4XWUNY/OX
         HOKx8SOT4TFHtQDzDozvjcu8RfoYBt6o+7ml2gzOPtoVM0HPIDwF+Av1z6tP6u4UyP3h
         B8igMxWsdRWO60EZqdxaSuQhLaUeNa6w4GZAhfKvQLCoMlKj/8MAfJ6c721mrmQkbbLQ
         ywjWIwQQSHjgLRnj1y+XBsEc4Wlhxxkg/EbiplEBkFvxTsqQ1Lqo8KviL+K2udJXlRan
         faZg==
X-Forwarded-Encrypted: i=1; AL+hErEG4nilo+6D9bf9Q4hX2XA1ipbzvW1mRg4jh84gjGAyU+2qWlDyno7qVc8fbCN+t3ZFOeK6ZcTGA+WKxAk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHUVD/PH2bLSKjTS3EKb+lDreSxdJpMkz+N4ZCbR83StPXatbO+
	JzLK+gEoNbu/VSN/skWWqjj3qx565W3bturmZaDKPbkTHL+nH5wT0v1pMpOwU1ef8/q0qAxo5l+
	IAybl8Cm8cnaOCGO460bJX3bF1p93+5c=
X-Gm-Gg: AZFdTZd5z8p6GwhML9hZpAUfoUjLlNI07GWZPPkcBQEjC5QqTF629fw2oqzpruS0Qwr
	MdV6UBWIe9tlK6AwVgRCNAsgGKMU/S6H5LollaTMFLTWo7voJel6a+l0tOYvpOqDz6Ymss4HhOC
	yXA3GTCakpWoU9x/z2kCM6kKlEpne8xbijT9EnS4so8MDnsRdpigl5xwFH+cLraDcs0I8h/9h+s
	VSz7namvz5ydddf50p0nbpU5899zAJZQxkIQfuR6UKmZySCU4DgAO0sShY0U0lFFZ3zFA3f20bl
	drHJJIJKdpn2iC2X49Na5x1huPTf+4cKadh+apO/fqvrQB7fqPDUSk+aPCUN/Sl3FaZ2duTh4VY
	lIfGEzK+chyCDWK+TsP4ZOsZP3CpsCJ1rCoGwcco8W8cwjq2HA6Shm7Idiio=
X-Received: by 2002:a05:690c:4992:b0:8b7:c59f:3b41 with SMTP id
 00721157ae682-8b8e33a5572mr4988027b3.11.1797671864286; Sat, 19 Dec 2026
 01:17:44 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219044056.3893997-1-l1za0.sec@gmail.com> <179765548534.382735.11766589879776284597@kernel.org>
In-Reply-To: <179765548534.382735.11766589879776284597@kernel.org>
From: Li Zao <l1za0.sec@gmail.com>
Date: Sat, 19 Dec 2026 17:17:31 +0800
X-Gm-Features: Aa3M54oIywXt08Hn2fa5Fqzth-x7G8mGcOdgij0o_4v9ump08q07RlQbfsDtQPk
Message-ID: <CAAwbnpfZA6x5J0JuzBJOkQW-YeLOyNWGHG7WHv7YMX-NVDoQhw@mail.gmail.com>
Subject: Re: [PATCH] net: ena: report a generic reason for unencodable resets
To: netdev-bot+sinfo@kernel.org
Cc: akiyano@amazon.com, darinzon@amazon.com, andrew+netdev@lunn.ch, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	vadim.fedorenko@linux.dev, horms@kernel.org, itzko@amazon.com, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 12:44=E2=80=AFPM <netdev-bot+sinfo@kernel.org> wrot=
e:
>
> Hi!
>
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.
>
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.
>
>  - What hardware the change was tested on. For driver fixes please
>    mention the device (and if relevant firmware version) used for
>    testing, or say that the change was not tested on real hardware.
>
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
>
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
> --
> The evaluation is done by an LLM so it may be wrong, if you think
> that is the case please reply and explain.

Hi,

The issue was identified by a tool developed by our research group.
The tool combines static analysis with LLM-based analysis to identify
potential bugs in Linux kernel drivers.

These issues were identified through analysis only and have not been
triggered or reproduced at runtime. Therefore, we do not have runtime
symptoms or corresponding kernel logs to report.

Best regards,
Haocheng, Yihe
