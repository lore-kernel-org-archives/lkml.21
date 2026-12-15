Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797364474;
	b=00oXWQHJfm/FxHu0zu62kSOKqwAP4xHn1M2W9tk3LvwI3sEB/LTn6aDtBcSl3Nfz4qDd
	 fporOGdr1V/LOtLOgIURD8/lf78vb9XEXEDe1cuiKzbObFqziTbanRv5dcAJ0vkS9TFGS
	 +N5g/8NG/wGghxeZQ0eBED2X1ymszyTRX5ePFP2RplbNNkHTo2jj3aE5zd87GzYLTjiJV
	 T7vV/tEXzt6gbhMu2tG8CB2fDwrk9IJli7oYJYIkqOQc2D5Ey7HvRQ2EczlTZUWmn9WR0
	 LskYkc9RArvvNEdugoS+Iku97rv6dbbAqfd9sbIwtDHDIh9CrC6KBE52ky5cW6l160Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797364474;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Wjga3v9Maog/nIf1GKTCDIUZw5s8DyRsnoQPI1UZbkE=;
	b=1bBsgtn2sI07v9nJjJ7+CFO8FQmeTI6s/9ziY+jSFD/BEyqTn2Oom4xb6wBmHsnjiZAP
	 x2YY54JwN//VDxObpnZJPYDASxKgO70wYsI8IZt8GQ9d46UpO94PfOTfovtFQJ5CLFtN9
	 26/kLwZjvSy6WUlmY3DEAWQVEtj8vGu6jMmymCcu8yMgaYF2K31glWsCzgG2ueqGAqMJ4
	 TLZ9uHo6TZ/NY4jcsFGe+X1R3qYYpogsCWkj5aUVpzHe68tG95JbH+YHSPjxoiLGsn/Qv
	 i41PSOUoK6ASWcM795atlgYRAYOwBWJv0d6F0ynnpRM1x8LIRjmYNiAV2l8dQH7niEg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kWAu0TzR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1006606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 19:54:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1006606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kWAu0TzR
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c55ca0025c1so215857966b.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:54:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797364472; cv=none;
        d=google.com; s=arc-20260327;
        b=bpAm7fB03qGjE/Oxfmkdmquf3UndPh4AKCldzxD0/QPlxxE9ANpVpku2Yu5+DVHP7B
         RheI9TGdZ50utQBQZpyTx/sjN4GqOCGc0L6NVzbF+QyibZcOyJx7qqOcLD9sKepnsR/6
         Jx8Rp0u14jDAdN095t2uZ8x0J/ethZilkwYN3aG5OklhFj4p96VNWvhfdtJz/+17OvpA
         ZAmb2w7OT/eB6yf6XAIZpiFwmSnL9iHf8o5grKtniqsIUsFe6apg8YLrSqzl9uga26DC
         9A91bHtaVu+YYW6NNn5WIQufqNmsnrc2Q+lx6L1/DEZnyOla61raYqOc2hIoDJ8MEV9a
         kRsw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Wjga3v9Maog/nIf1GKTCDIUZw5s8DyRsnoQPI1UZbkE=;
        fh=0DP2W7hXOw2LNf1T5I1FKR4dY5Yuq2evYfyOxiX6Qjs=;
        b=LbEJKIMcajOW+m7CB1ixyAtc35wgexwpcWLxn72bwPZO6iizCi4fWl3qwTg85N2dQD
         zZ/ynLEt6gmweu0uBbEbrXfWyUipFs2HgLuzle+TIcMs85ZqFbbijHTu/xf3qkN+IBPF
         uYSvJz1ALbl9QIxasLg5ku5iG+3j6vSFhuUXolWZ67uG0jpRT2C7dAR4xvx4uCRRqHVh
         HUmykswSo5MCmjgNo0XdnRkxMPlrdVnTVKMO5mzvZvIeuZUX8uepW+yYzSQ27ydUwZ2R
         0vZqjkU+nTg/mkrD93HQ0uXk9yaDlwS+y6oLI+PyziQPDW3fh+0nWMesEyVYs9eAUPL/
         yABw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797364472; x=1797969272; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Wjga3v9Maog/nIf1GKTCDIUZw5s8DyRsnoQPI1UZbkE=;
        b=kWAu0TzRbSQmmPA7DOAEzwB8gqWWVyG/6hTdfkOX/LGmA2/Hf3HUrgdvvWVMXXKgL7
         WS9F9L3mOA507ADeqZNJ0aQEWEaTd7ZbbzYN1vva4uRIYB/VkrvzPO6kpCWz1LpLQg1K
         NVJvMSKjWantgYARwrvsP3WS/14gU8i2gR1UlOTSEcRyBGukU5gPf99Hodsu5qqY7ZMS
         rp8RoBU7ShJuEXB36E7WfVSdSt4Kq505Br0LkU605Brsj8R5oFuwNyEI10ahVyBFLINq
         meajvQ4jgFWJPa59ysbt5MZ0q8Bv1NGfJ6QtogLrtGXweO8sQuX7IT1EPjjdKHD4aJyc
         HuwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797364472; x=1797969272;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Wjga3v9Maog/nIf1GKTCDIUZw5s8DyRsnoQPI1UZbkE=;
        b=TV+gZ5IukcNyiZ26HpBhXt/c215AQP5roHPJf3QdqKw2epjuSp5IHRezbFgb0v9070
         g9IzYltT0nq8texoXWaY8D09sOy8vpjZmX0Z4i7U4xp0Aw1gzHP2fCHGoVkD9D2+6Hz0
         AEgj1M0UNPK4F+fpZ2AIWx73XYj+YGtqqUw8dDwNeOTsnNBB49sNV8OJD2InSNWxC7ca
         w3rUv1Cdn8OMMJ6iqQGB+OECwsuDMHN6bFFlth5/kCrbe9eTAzya6nTXuGM9KbPSS6Ye
         F6yszL2w+2qxMBizF1OadbUBbUWa94Dz/+qSXvDnOGIKZEj5EJTIweJ286WQPqDythdS
         dwcA==
X-Forwarded-Encrypted: i=1; AL+hErFLnT/y25kVDv2WKHYR6kqfVbAnQsElpT0fg4bcPDDBLPoMyLYvOPv2awAQ1kr288slWfGP4lWKKdrcRLI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHYJ6ZAzY4WCommHS1k0+nmRa59V++wTxLS7IVbj8BR9tv90uxe
	z96u+exqttG91CLocYjEIsXxpf9K3ux0haG4Bl7S8cwmXdqHllXpK8EnKP5jBVaGwMwso6HWF0i
	HYi6rPflwN5/bOxRmInWz5pUsFn/xakzJuARoZmw6
X-Gm-Gg: AZFdTZc8moygtwMukGd2wqexeEjg5bmylHrAg35Snti/P7Ayu+eaeTseI1NYhXPXCEh
	7dXISoOXND/P4CKLeTJC38drm8aaIpF4DyOHXHDyEX7jFGnmkyv2m8w7mm+uy4ztOHyF6in4bzP
	yKf4a5UuGOYBzD9aTBBvx5p8xYqFa8GQwIKR3w3qsRyJOTaND/GFOdfo9RTZhK7CJ6CnjRDGnjd
	DnGAzF22GZkCAHIqubRkvBOroKrK/qvNF9QM07qTv1bXMlkJDKX+1KgqRg6vdMiAroL0sPdS6uJ
	89Gh1+wnWL5PGKXY/jFZBrl6mMvCO9zWYFQQ1wN7Xg8OCHYrbz5eweca/eNglPEKA2tDRLZQJ+n
	a957bfNsPRSvNTumPD1gR5ADH0nOng8i66sjvTF0+M/InEbcnbyq4T4YGKKM=
X-Received: by 2002:a17:907:a0c9:b0:c55:a0c9:740f with SMTP id
 a640c23a62f3a-c566e759177mr53142666b.40.1797364471746; Tue, 15 Dec 2026
 11:54:31 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211042352.276765-1-tatashin@kernel.org>
In-Reply-To: <20261211042352.276765-1-tatashin@kernel.org>
From: David Matlack <dmatlack@google.com>
Date: Tue, 15 Dec 2026 11:54:04 -0800
X-Gm-Features: Aa3M54qk3GAv70o9ht_6iZdOCJK7P0ANdXfLptIvIXJVK1k48zyN9hcLvDQb_Fg
Message-ID: <CALzav=ctxCAFwh8j9bLttRqg3DeMwhek6571NJiNNBjOYM9Nkw@mail.gmail.com>
Subject: Re: [PATCH] MAINTAINERS: update mailing list for live update
To: Pasha Tatashin <tatashin@kernel.org>
Cc: rppt@kernel.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	kexec@lists.infradead.org, pratyush@kernel.org, liveupdate@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 8:23=E2=80=AFPM Pasha Tatashin <tatashin@kernel.org=
> wrote:
>
> Live Update has a new mailing list at liveupdate@lists.linux.dev.
>
> Replace kexec@lists.infradead.org with liveupdate@lists.linux.dev in the
> MAINTAINERS entries for KEXEC HANDOVER (KHO), LIVE UPDATE, and PCI LIVE
> UPDATE.

Will you be enabling Sashiko reviews for the new list?
