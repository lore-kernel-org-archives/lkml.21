Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796782011;
	b=FdIintK9DW0ik67xKHANM/kBYcnwXEZbsz+Xbh9/PwYp+VR+0tXRv7Q5MjjShYztKDcB
	 c1dvGR0rijhqqLV8K9TrUCbVYj7KXNyC6oN1SMUoi2uKLyLcsWDLuU9PZRykswmvS7bVw
	 RdpzkW2Mrr9mbkmjtrfDAzyhXeF9tfTuFnCwBcukeJzydoAjS0Sn66PsbMJvnguKkAfTK
	 R5UglK8OhnMFYD10awwMOIxcWAY1u8bFNM2twGisFQ5L3s2nQ122v1vsN3idv5TdOMPI1
	 H4PDW/bBSoS8O+hOsrxZMrfo1NZiOWLWZrj2/okJTib6YcVAbd+ZUqMP1NLbuWanXXA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796782011;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=4ACjfcX4MlbZvnm4j7Q7hx1RZO2IgV8vZX1bgk9cE1o=;
	b=VgdwcuzmfFqy+QHCCxI6XcVhDDENv8d8HdrwGUE43ccr4cTFQS0Id+CA63v0S6o9a6ns
	 tuVgrPFC02TzmZTcF5lZbmrSIFAtLp2Q/L4hrI3OT6iGedjIF0jl+8UJC+C9di9SHuWrZ
	 1JhFA4v8kG2z72DOS+ENzEXxnmKIqr6Hm4pxxJp9JhlBTR1XflCI+roTovsrcbDZNXCZM
	 hioohYPbJC6Ry9xIUrGuYi3EHPKYttZhr3RptQonhl7HbeUmPF/TiY8Dno8Qzjei5Dzfj
	 Aaua2L2vV0bAh3sL80q9ln32jltNJMbiJdWEf938oNEhKXVw3xhhiT5eSefTZDPdYkw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="PJVPgSY/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1E37606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 02:06:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1E37606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PJVPgSY/
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so281052f8f.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 18:06:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796782009; cv=none;
        d=google.com; s=arc-20260327;
        b=ROlJJu2tNACT3mjcRIAB2EsaWb8CqZYTJCCq7emrwgviQ/aEK+G3ozHBeQ/M/HGvLy
         HRwJjmJfQCn8VUU4EspNIXURAaVM/c+Uv+tdCbcMDdgLT+1/Mr3+c+Qh9WQ/G/PI9SjF
         9+VpqpywXOLnwvm1ePHrdp4lKwS44mWb67Qe4cjwzBtTi+SjR6Yh8Lk5NUJpCk0S9TYu
         AXHb9sGAkMMv7rXLFssnyZZ+xEMak4U3NBMdAyaqbGWO5PYnudNPP1QFthlMjwAvvDrO
         Fj/08BS68fyCr00065cn6TyJ8Y/yyHSarcyD3A+CR9vv5LMYkVfDBmEYoUv3EBP8ZCS4
         Qmmw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4ACjfcX4MlbZvnm4j7Q7hx1RZO2IgV8vZX1bgk9cE1o=;
        fh=LfFtR8DqFo8n937qTBubVWIaAY5oY5R2QxvUU0tfZBY=;
        b=T9eUo69rfETCrgOmJdzhlIXsoyt1vdPGB2ucdJgDo2EN1kvAk7ndIYiL/yLjwWmx7Q
         W0417MHm0drocPF7Z0PdQi32NzWwmDSZ5GW0g50WeK3ZCcE8NhdvdnrPx//1UEJa4IbQ
         B3W34F2It9oDhalbLi8NW7P8tFtji15U5kZiu+aieHcUvaoNFIU5RQeUiVfpnxdFXv7s
         YEAh31lY8WoU/7HjfpzS19CRAd1Nk2ndeU9uOypNZlERT23Fsglth9yhdY2I6sOVF1af
         n84VkWCHfT3ZOqFn6o41W3krfMLnCini70lq1SfBde6SUA48XRlrWvYWzZh4yCUF2B2y
         Ib1w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796782009; x=1797386809; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4ACjfcX4MlbZvnm4j7Q7hx1RZO2IgV8vZX1bgk9cE1o=;
        b=PJVPgSY/nVxftOjIClnbc34tOEPv7g7iu23Ce6rd5E7z4CexXCfsseWcLxS2CNpnQE
         P3rB66bKpVp0Dw96hPIitxfITfw2dKYPMohRZnNJPsMPiYNS7rkF+TyCS8BTvyi2PQHC
         eLwD7RlFH0i463grs5fGf4tcg7Uwf/PVUAhZaIJw/Xy1QK2rYwgbA0e4pY3XUi73JyJX
         xRC9OUfotpOEIuIs2oO9iM53oxTkY6DthKxV18gAeRxqF7uj46G9z3D92Qz7tksaxyCD
         vpLs8b42bb+z5W8srZtKnoTJ9BZsOGQGBcBpGFy4vGSiMFdplGh/zAHqzmbJSMYHoJD/
         TluA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796782009; x=1797386809;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4ACjfcX4MlbZvnm4j7Q7hx1RZO2IgV8vZX1bgk9cE1o=;
        b=ypCQAhk+mYhrXIGPnysrC0A+i8gElxo8HTxuE/m7NESai5NkZHGpRUxwXfDx1hcd41
         2jHXF+WN9G6lKg8UJIybgJuk+lQZJM+u5hzB8ul0AWjGs9Hqw85Be//sruDvutiVfBkF
         3Z5AzCFT9YwLR3Bq6HYt3ZOqFpX72f3HuKilkK/HMNhgDBvU0MPlgDPiAT1uvQwj02rs
         WmU0/6Ie5QoaewTh8Zx1edMR7iCrGN+BxjTPOwdg0HCevTUMZfbNol0qH0f7xXxNusL9
         ie07FZeBx1tlkJvAteCQf3TrBhS5VTWSI9lf7TRXin6BUmsRRQ2etO5Y/4Z8lGPYSi8d
         i+OQ==
X-Forwarded-Encrypted: i=1; AL+hErFRdG8zEinlpL50A9tgNyfahk1XheuaMW3ZEktJhgFu5KNQKNS5OOwEHwsbWAXAA7tjajgGJr01/0PX5SQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGLSkNBVNf+bWvaoMWLcYFIrmVvjRpPqAZHtmXuM5kUOAKDwKKU
	/0vr6//40O5KUPszUxRiwKFHwCwJazb80nCPVwpwePBE1SMN1hqPq1YX+hKKIT6dBVgKurScZEr
	e63lZGmDM7xkzn8CkuxYsY3BmdHEEnf4=
X-Gm-Gg: AZFdTZcckYlpnFXcrhzq7YQnvq64XO2BbNqZbTNvp/imeRzJZlgrvQ8BQLvZysWR7IZ
	lxrszYeicTNlwJX3l2zO6HLF+k2onAh8+wxNCNAKBa23eINmyQtpj8BoEo74nP2/c+Q9jIGin01
	SWvoBnL9fNEvLEDbvSgSFHFfRI1iUM+pzlq0tzbWyvxG8xewv9sDFg0XMnUddVTCQ8DNJRi1iWz
	6OS+Z75GE5HN7CqcOd9/lKvmbNpaPqRxBSTiFVdq4Go4fWo/yajXUe+oBQA9X0ffV6narVtGuIi
	71f0Fp2bMYk5OnFWPjDD1JEhKCc18/pKeeI+meLPlR+0KGrPpDAOkQt7qU0tTTPpzizDQyG56wS
	rzzm6AavlzjxqQpgaNp9lSrk9iW+i8hdu/43QQ7i/5y4UiL8qcloXNEK7FIBzvP/9A8y7ltLHhE
	LRITpyTjIgaDafy8Ys+ma29iGKw80trUeUJl9IZUX+ViPygd0Ffta0
X-Received: by 2002:a5d:5e08:0:b0:4a7:ed95:7c95 with SMTP id
 ffacd0b85a97d-4e04b2b844fmr2311020f8f.51.1796782009023; Tue, 08 Dec 2026
 18:06:49 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208222554.1468689-1-yosry@kernel.org>
In-Reply-To: <20261208222554.1468689-1-yosry@kernel.org>
From: Nhat Pham <nphamcs@gmail.com>
Date: Wed, 9 Dec 2026 09:06:37 +0700
X-Gm-Features: Aa3M54rd0LKn_JVa48Q6LW_UTeX4ZjJdofzAphPCU5qGFe8WJy7-7nFFRuVfx9A
Message-ID: <CAKEwX=OORHiwB8RNXFYxPfbXVb_fqDYsW8cgt0ZOtmvh=LYcHQ@mail.gmail.com>
Subject: Re: [PATCH 1/2] mm: zswap: Rename mem_cgroup_zswap_writeback_enabled()
To: Yosry Ahmed <yosry@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Muchun Song <muchun.song@linux.dev>, 
	Harry Yoo <harry@kernel.org>, Chris Li <chrisl@kernel.org>, Kairui Song <kasong@tencent.com>, 
	cgroups@vger.kernel.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 5:26=E2=80=AFAM Yosry Ahmed <yosry@kernel.org> wrote=
:
>
> In preparation for adding a folio_*() variant, shorten the already long
> name by replacing the mem_cgroup_*() prefix with memcg_*().
>
> No functional change intended.
>
> Signed-off-by: Yosry Ahmed <yosry@kernel.org>

Reviewed-by: Nhat Pham <nphamcs@gmail.com>
