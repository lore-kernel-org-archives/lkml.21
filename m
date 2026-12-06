Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796568643;
	b=RfWxURFz6lwRvSF7+ri8MEaCrTz7+Lk3ZTbHLMnxAfFsQ+HodO9MIrLEMSZau45tbXwS
	 MhztMxTcgeVLmsU0o6rC0/o/WveRp+euvCzb/eKCTOSxLWIBV9GtW4Pzgybq8JqXk84z5
	 yBkesPe1nhQBPB1pAahVzIoffGUFT0huPPJN9Nzbsdu/N/ylqhwK22woxJ2YedEHbBxec
	 yJjYYE7WQJUmE9GGhlRnQ+sjqHzxJWJMVgqusdoMjs+7wsBClXqFZTh2sLWMjail4Onow
	 4OMmg9FnsjK98VeEWHkwQfl71bDqLTWm5moTroUJhtka1m2HD6Tuml7hUHc3oLeC1ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796568643;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=LIFNWOGQPmGNKOtBOP5OR5pMcxs5Zh55HcUc6AK7+Vc=;
	b=sqSqa/Zky4d2uw5CGpQv4N0Yu2CZ6UmWmTWZEWQe4WTmjYBJlPUtNWHLZ2+h4B6HBpUf
	 0dtIOTZS/Dqj6B94Xxrinj2Ex5lv/y2oMpO66SNMzp8iEdB9g/fKZMtgq60xkATCZI9lw
	 sblXYh+SN9u/TstM6jSaGqCfzby9dSmLbUvO3BeixQ5QtlE67VE343AvO99xRP2s+KII7
	 1AKYW9yImxIIc2ABuBv3IYZsj1P0cqOKBPkgOzawS0qymGK36hE8zTZ/5062Mjsjd1aN8
	 pgrgaMzHzLoqY9Le5317JPa7IGp2OC2I1gN3J20+8YbfQsyXoiVRKZ9PhmAQhGvgscQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pyhFT99p;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85F69606A321
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 14:50:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85F69606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pyhFT99p
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so4222096c88.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 06:50:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796568642; x=1797173442; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LIFNWOGQPmGNKOtBOP5OR5pMcxs5Zh55HcUc6AK7+Vc=;
        b=pyhFT99pqziMZH8fTq+yNEnNFregFdSe2zAG81HaoDPF5rV42wlYKNMARR1s/MY0xe
         bmaAOoYxO8y5PwMrUQnRN0FCLI3rLvqqPkdNKWmGDznIAOxFqlBkRq+H+yuK6bYgRqZE
         Ox0g08mU6fixz650TZFvS6OtvRUKlcP+Jnzob0DgRet10pMH8CH/x2PTZ8TCcDJ7J/gc
         jl3licq1Xd8z3Rsu7GMpaTs6S0rjvsQAensQxjzWejLl8/HVxK/XJsmxtpjKBh73ssB4
         OZKbHnnK/pmq4OkUK03Ci3JFu4s1soEww00KPtUkscTtxo8wlDE08PgLpldcJ257PiT+
         HV+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796568642; x=1797173442;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LIFNWOGQPmGNKOtBOP5OR5pMcxs5Zh55HcUc6AK7+Vc=;
        b=a4YhHgpIFQz84VtR0ftGdGeFeWQDvbQwSn7crkJZJBKybP74rsr5+f3dgLAgxM3OzV
         aJa3U/ox56/NDDoPqVEnhVqkgJmJZH8segYspoFb2akaC351vBiASaCin69q2rJaWgET
         h2xnB76QH59oiWkEBNMmczwOnr5L++fuEVQ0/H3CtuOewkBvS68YZTQFFnqHx1uexBv1
         vNKaxm7dTl/5ctFhmTJBo7uj136546GeYjvfubvGcWzb+G8HzoxbxesO0AKajOuGwc3t
         vlwH+d6y+pLuY1z03WLT7zGjxPx6vitbePGrdh8e9DuKUj9sp4qI+rLh/ExfYbNpOBuD
         Y38Q==
X-Forwarded-Encrypted: i=1; AL+hErFOncDf/gYkurgaPWmQptEO/xXy9Dle9qXOEaJ9ILZvp1B8QyGt8vko0PD7Isbacjj7k4wg5gRI7hjZnQU=@vger.kernel.org
X-Gm-Message-State: AB4q+uG6jZcguLb9xH0wevmnALg9Enlp2sWdFZAK1X0WfLfs0V5iwX/K
	85BHzCwUsNDiVJK3/1KARn4/9Qz/Qgp2i9hUab4DGUkZH3idKSAxA9ym
X-Gm-Gg: AZFdTZdZQTt1KDqDaKianHTIfedSPg2q9QWvliKgFxaWoq+GyI00hdspedMn26ovzbW
	caGE6RofW2CngviF4K05su1mm//TtvB860sjyjzEWKwPpoiqiLgXRH/HsU9ng8cDlAeVCWSgcU2
	6B5e9ElIbOhSRLGJ7VzodLlYmVtqz4E2meCftI/Qxz9Q9pFzICvvKt1I2nCFYzI7XJjOOUmUl9n
	wj9sZHBJRGzNkTcmgowEowSuNkWE0HXiOSzwpxFlZe3ZD6JxqbKqUhzn/QoUnIphXaXbpRXHha5
	rloYClhrJKlq9tHRCgtGb2ruVfBusjMWmWr744U0KjzoAZ/O/CpWF6Qg39AjPajjB2sW5LYHxqs
	d/fH9jQ2OWnY9bI08DSmNhWVjvXuwriiWcc6PJ+u2SLfeqadwCia+KmH9NLg6ZnZIYmmfhYU1LO
	anoAAPgISCRDRbJgwDXgSgQ8VORywiB0flBiwwMBPoXBBTP6wHY16Gv+yDvgAAwDj4Sf5cCpJ8G
	aHiMqcDYc6GuFKQAkepE6h+pfbNXWKzpmDvXDK90Md0kirNI08G083hr5hyXvZA6Y2s+ua8aqot
	Junq69fCCO10WmsPv9qE8FwAraWAFDaVqQ==
X-Received: by 2002:a05:693c:2183:b0:386:5adb:ac25 with SMTP id 5a478bee46e88-38752186620mr8467944eec.22.1796568642430;
        Sun, 06 Dec 2026 06:50:42 -0800 (PST)
Received: from user ([2405:201:c052:b08b:98e7:3869:1e42:af48])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5626sm28404733eec.17.2026.12.06.06.50.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 06:50:41 -0800 (PST)
Date: Sun, 6 Dec 2026 20:20:14 +0530
From: Yalagada Pavan Kumar <pavankumaryalagada@gmail.com>
To: netdev-bot+sinfo@kernel.org
Cc: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
	andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@google.com,
	kuba@kernel.org, pabeni@redhat.com,
	intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+e0abb1d45ac291ebebeb@syzkaller.appspotmail.com,
	kohei@enjuk.jp, aleksandr.loktionov@intel.com
Subject: Re: [PATCH iwl-next v5] e100: prevent shift-out-of-bounds in EEPROM
 access
Message-ID: <axV2Js-iM3VkraOl@user>
References: <20261206144039.7882-1-pavankumaryalagada@gmail.com>
 <179656819488.3307.399799721157617185@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179656819488.3307.399799721157617185@kernel.org>

On Sun, Dec 06, 2026 at 02:43:14PM +0000, netdev-bot+sinfo@kernel.org wrote:
> Hi!
> 
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
> 
>  - What hardware the change was tested on. For driver fixes please
>    mention the device (and if relevant firmware version) used for
>    testing, or say that the change was not tested on real hardware.

I tested this patch using the syzbot reproducer and the corresponding
kernel configuration in a QEMU virtual machine.

The patch was not tested on real hardware.

Thanks,
Pavan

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
