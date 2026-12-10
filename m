Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796931089;
	b=rOqOWM2s/KgrQVPUYeAddHOY/UwEVvCDktZMSFZbHH602SbI8Lt1bZ7k2VOytl1QYgc9
	 0NTEQrc8bH05SpoqwnmixWJhiOjtTHpSKxWWeflM5w0BOJTrUmsjCWtl30+t1kehHeZPa
	 HDMNcNhaiWZW7Ox535Kykzs8QNxvAR0af0VWIavT/aaxDleJOtUWCkciRnrUVubdfoG5W
	 SDhTcjGayhC8cN77vZln2Z5S9zi7n6QFtP0blS4/wGh9hBKtBW3+RtM7WoApehOCM4JOP
	 Uj7nBNejOsEnB+aq35vKgBEcAf+jJy1PCs5prALOD/Bby9370hMD8V92+g/fVHw3MIQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796931089;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=6QKTpSojEnAR+m8+OwewY025nCKThXvXEoxq1RXdgFw=;
	b=UozWkXYSW4JkNTr8ZxuefUc3hDBS7uPU+6HWYb8QdS7zi8xHsRYUfLM7SZ0iX8yyyN0n
	 VJ8ZMY19U4/nce8OzGYYuDbZ/vNmxSJ8aPzLl6QFsdiNixnIh8aqSIloDE0lfA7foYzZz
	 nak1VcE9E4Zc4xDmuwAzXufIqQxjB0jYRRA8lCcPe3i+mguAAcE1GFM/ZllQUiaoiSKRN
	 8fMtIhpGGdvHVXzBskfAGZfiC9qXb/reXPY6kAo9Rh0mPj05zdPw0TYRFsZobjwHwH2k2
	 gS0PsQ5sb0LVvwi5gahpidiW21X6l05X0lCm9xY8XEdmQ+gQq63tZP6xeEp3UzVwGOg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RrLUDnbR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82294606A329
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 19:31:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82294606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RrLUDnbR
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6ba4ce91e21so1905a12.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:31:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796931088; cv=none;
        d=google.com; s=arc-20260327;
        b=pPCGHA5xmX9QXqWgJDp9IOoBwfFm7uZoEXgpnn4JZtuCI3LN0I1NUryOf4QVY6tahA
         A2oaIov4Vs1+YyH2vKzvoGV0WuG+iMMP/6XZ3w9cf4BmzewbzPYGuzlDy1Rb8XcEToRZ
         qFhuPQuxtwA8GJpu66s/HgP91uoG1w3DHWmO7sFft73a2qOvA/rzmdYGoP6abn2tOrQY
         H6lxMrEM2Ut4hiRvNwBD2z48xwEx0yp2229U+m4tX/VfRACAndpsy4jMEYgEjnql8uhe
         ACESsiwjmlqiMWR2sT9spwKRqmM882CVFSrir3t9COwPyeBn/D8Wxfu054fQ70g3MbVU
         BfLQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=6QKTpSojEnAR+m8+OwewY025nCKThXvXEoxq1RXdgFw=;
        fh=UI4exqTICkwUitG7O1/3ab1GqvZKf+W1/LHKtM9F1Hg=;
        b=IfGBXjW8uhhcfkqO8fyrQlQxjfDpM3ICRljuRrYL9tIIkCwfFarqMF2zmwq31qldQB
         J4eHKOIbjbjJQlmIFqtrc3T9Vpe60PlStjpIuy7cjiyNFKs/90DY4PKT9LMnEzt8tV24
         Zj7ASpZsxXp0IPKI2wQJcZ7+0FQwDZndy2vrMdE8nxHwsb1Lm++QYs1OK1d4qbXmN29p
         hT565UtbjOPbpCt3f3NcMLPB+BBc51z5Todzpei45T2k/idb0Hp3+3GA5WYdiBRCTWAV
         SbWFve4JGKjQqAwJ3m3ZMJaL5rVmwos73483ZbdjaHDwO06G71Nv6J6Tfoe3TXrbYabS
         0dRw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796931088; x=1797535888; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6QKTpSojEnAR+m8+OwewY025nCKThXvXEoxq1RXdgFw=;
        b=RrLUDnbRojV+zRT4nusHNPVbiEOexMDQDaTBgr+KZZDqE0FPlscbWlADaBjIXFbxvO
         LUjdBVStCxKeljazMuU4iZiFyTgM9/N5t8YPLBVZQsb+2T60ASKY+pCztPditu1VLE16
         LoUwIyQ8G7GClUpHSIz79xes8DDf38sXtAhC8lG64zH8cz8CIVhx2MkmCFJkiYbZx4s1
         9iy6PqtVft+y0mFkf3jX9hb+DAJ7mcggbWlcApClHgUE7cpyVNwCuCYxWfmEsykck6hN
         W8oy4sCkBJEoFSRulLV6u2lCH1XYsGwhHEIHx4mYy3r67m3SmMOpVkXxl0/aJtLnZ4vq
         b47Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796931088; x=1797535888;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6QKTpSojEnAR+m8+OwewY025nCKThXvXEoxq1RXdgFw=;
        b=XLb5nVtNaFic4pJ01nXVC4mHJdFjD2YUmPsLzwOHFJN2EfsH5KKZb9DxC32+cuFZ/A
         jhTFeasOX1PQGJnTWlIVrIVOMppFdoMdEGxgsqM3xgkiZ10OcdfPzrY3D4np1oFtkS9/
         BCNk62BfsoyJJaGFheBwxWgQlWmgt4wQupnu1dzAvrS4dhH6zKKwxeyc06lLYfaD/uZa
         90BmidVzfBHVy7qcVj/P1ZE0RK8jPlavD3N3T6Fp+WosOCRYFPEYpiyvLbUj6Bw6990h
         H5LJt/JCJLOfRlhvp9zyb3cG6ORMcA+2l0kz8XsYnNsqYwFih3Ln9Rdm5l9CfRRORbp5
         eX9g==
X-Forwarded-Encrypted: i=1; AL+hErHRYg8Ji8HiMj5OWIwLs2RttwkaISqw+yXkJmWGeSNd5sDexfE2p1kiieUQn6r3KB00xzEvw8ij5F7oH1Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uHQdFGNmf/qvucql7EEnFxVUAn9pl+iT4aS3YLEDo/ZhUHjD1d6
	3Okzl4WvZz8tgqbvGMK6HNIQyEO0acBtSSlyC5NFrb6xKNjZ/0X+13ffXgsjHJYlOIEMfD+7Wkw
	qgGXjSfZIbEh46m7kFeJfbR/U7XKNclsyfPprcy2v
X-Gm-Gg: AZFdTZeKjojFXLTIs/0PQff26YJi4cL8DqMQleRHcD6zkfcj2ReBYLQ5fYt6jw6zKGe
	zl5cDMMGy7MAWN8SRzdwE6sWhiXf1CSUUXqJQhqze249PY+86JvGf2HJMGxDfJO463UELpOW9hj
	mjUdTIcsR3ri4Zqn4GYqtH0FPgIeUhj0Z5995fjiKsa1ug27prUN0dpAhPRRXD3OlwWyYW4At4J
	FFOeR3ZWJr5gkjPaw5bSwCKUIVStRIiVDfgOHVm1TcdSu9P4Nv+U1h/hRq/6UgrCB0aHfkiF6IN
	MLq2jIlHA1WUV3R8P8OgyZoCCqQQYRxyf4Z0so8ozQ6qmUCerr/fvL8C/x9F8Di7F48b/ndgkm3
	dMPfiv2Jze91XOJrnAjAKPH444WlWVQ7AyeIfMsYU5we+kvgaewF05QVdzjC5nLCRMs9+0f8H5h
	67LloFH+06K1YBmwrrpVCAzYzwPHIVfEHgLsJRsASEaIK+bOYdRsFLG9oed6tU4LtjkmxOaA==
X-Received: by 2002:a05:6402:c6d2:20b0:6bb:c9ea:bb82 with SMTP id
 4fb4d7f45d1cf-6c17719c074mr4727a12.2.1796931087348; Thu, 10 Dec 2026 11:31:27
 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206141144.713822-1-r772577952@gmail.com>
In-Reply-To: <20261206141144.713822-1-r772577952@gmail.com>
From: Mina Almasry <almasrymina@google.com>
Date: Thu, 10 Dec 2026 11:31:15 -0800
X-Gm-Features: Aa3M54oxU83cdmkKyWBTj_7Sn1kwHI75LM98MdDWKtY-wAcwjmY-kbzcpxxxp3M
Message-ID: <CAHS8izNs2S3QfDoaE2DqvzifXsWb+NuepezC7DCOTBBK3uhN1Q@mail.gmail.com>
Subject: Re: [PATCH] netdevsim: bound port_count and num_queues in new_device_store()
To: Jiaming Zhang <r772577952@gmail.com>
Cc: Jakub Kicinski <kuba@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org, Simon Horman <horms@kernel.org>, 
	Cong Wang <cong.wang@bytedance.com>, Peilin Ye <peilin.ye@bytedance.com>, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, 6 Dec 2026 22:11:44 +0800, Jiaming Zhang wrote:
> +             if (port_count > NSIM_BUS_DEV_MAX_PORTS) {
> +                     pr_err("Value of \"port_count\" is too big.\n");
> +                     return -EINVAL;
> +             }
> +             if (num_queues < 1 || num_queues > NSIM_BUS_DEV_MAX_QUEUES)=
 {
> +                     pr_err("Value of \"num_queues\" is out of range.\n"=
);
> +                     return -EINVAL;
> +             }

Wait, bounding port_count (256) and num_queues (4096) independently still
lets "0 256 4096" create 256 * 4096 =3D 1,048,576 queue pairs (>2M rx/tx
sysfs kobjects) in a single nsim_drv_probe() -> nsim_dev_port_add_all()
while holding both nsim_bus_dev_list_lock and devl_lock(devlink). That'll
still stall concurrent devlink dumps and devlink_pernet_pre_exit() past
the hung-task timeout. (Same concern with Hangbin's suggestion to double
them =E2=80=94 without also capping port_count * num_queues or picking much
tighter limits, the worst case just gets 4x worse; AFAICT the highest
queue count used by any in-tree selftest is 256 in tc-tests/qdiscs/mq.json.=
)

>  #define NSIM_BUS_DEV_MAX_VFS 4
> +#define NSIM_BUS_DEV_MAX_PORTS 256
> +#define NSIM_BUS_DEV_MAX_QUEUES 4096
>  struct nsim_bus_dev {

Two things here:

1. AFAICT new_port_store() -> nsim_drv_port_add() completely bypasses
NSIM_BUS_DEV_MAX_PORTS. Writing "0 0 4096" to new_device and then adding
ports via new_port only checks for duplicate port_index in
__nsim_dev_port_lookup() and never caps nsim_dev->port_list, leaving
nsim_dev_port_del_all() unbounded under nsim_bus_dev_list_lock and
devl_lock() on teardown. Shouldn't nsim_drv_port_add() enforce the port
(and total-queue) cap too?

2. This hunk fails to apply on net-next (which broke NIPA contest),
because commit c153da399354 ("netdevsim: support devmem RX and TX
bindings") added `struct device_dma_parameters dma_parms;` right below
`struct device dev;`. Please rebase cleanly (and if NSIM_BUS_DEV_MAX_QUEUES
is only needed in bus.c, it can live there instead of netdevsim.h).
