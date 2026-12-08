Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796724062;
	b=IVpIJGvWA7WSvtJmJEFck0eqdC3PmM0QfQb46xIIbWQ5tYGZbyW1BcJr6KlzS/HHmwhU
	 yMilyQcqO/JrCIKe3hdoyjxmO3NSoPat1i4I24y0Gqt+8rvWT1F+l+pldQ7YkPX/K58Sj
	 RJQPWshR+M9sez4BriJaTBJPcrJQ7XHwYmW48P+3tyZxleydYv0MfNJhXzEgOM0whp+ES
	 qhFQs/hHIzHYKFsaqAl3dFsn6v3TLNpvMgcEXaIZYccXM4yBZ0xQTmcGIoMLBSz7OUhUu
	 CsVMqmxBIjUg6I34U9H4qf0MVs7FrKyIRL4Ux30vDQcZtv3Fgvn2dV66U9eI6Nq/R/g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796724062;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=grDhphZe/ujFsb8OCYgArxUheHXcQdq3Oag01aIA5ys=;
	b=IxjfUWR+4qmubukqlCt2pIOqnOZTix1JQAUL16Vv+kABf+JyzoDN/ePqKQxGxKQ7NOCj
	 mDliLEbez9TvW3EvYMp7Vf1x2uURcGDRodEdR/H+pgiZqbtwsCfjgFY5e5UgrMkwK0+jX
	 KFv4lD9R8Mk3gB53XnkxwKmEe+HfcVTGKFzSMEWK21WbR5rN2HrZhPmxM4BpsAPfzLMdn
	 1nC2HgzCiP3nb8RBNbCbbIysmLkEzRPbUQOdO5sAKvLCODNo6ndTp/9K4pDPhVyZhGkCs
	 XGyE8JZzmgVzkgLXqjYZwLRDP6Mj28YuRB+Blw1DCjqyDgs+MBlUOQVeM1hFbSXeirg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d42ryC0N;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDE32606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 10:01:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDE32606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d42ryC0N
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso3027517f8f.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 02:01:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796724060; cv=none;
        d=google.com; s=arc-20260327;
        b=s6nM9J+CeaBIL5EeSulz7hi0RdNdpro8q7B/8VQUj83byjK0me8ExCiCKlwJY0OHBh
         VyYrkPH604NHyIYdh8n2KDYvmOZi+YDI2sy1GRQEcmZEaYD1CX+qKqo8bhw4GXVjc7RO
         RuNqzL7LNZCp6tWskm/uKnXVgOe1JmkLv01uoGNq7vUTDb5YT6kRVZYqzh2S2PszLMP+
         OtPJZchP/vb0lDgZjoV6OZxRNQswDgRJFKxob44t++STFzrcTu5ojWvnvbmQpFZE6k2L
         YaDIIVbKYnmXfoaLDtuiR4enfOZvR0mPEmojJ6BGl/dfDkkg4tyzKh+lSi4iRg7wdB5y
         ZmBQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=grDhphZe/ujFsb8OCYgArxUheHXcQdq3Oag01aIA5ys=;
        fh=GOdQ9JUDebaM7boP2bqZUGD11HFxIlv0r+467GiiIkc=;
        b=EzaI85OyYwOc8/f9jymkXUozMRGHHATnNCRVnLvlNO3/hKEAVEJwEco/XT0KaX6qmP
         gQwUvUMM8hxbsbLNIcAIhIRpcaSrNd+elYIOIDu1O9L1LVl6G/Z0AbMD2F5Zf1wDA3ji
         DHDb3iBhYG90U85dUVyQtBkx1FraZL9C3uyrWNxBW4bJKgbTFMmQvdDnt0XazsYAIKW+
         X8TFgbPs0+adzJ/y7L7yrFYgFeboqdXMFdJc+eB0G0gwTHtPLIz4yN9+eNxydOmG/vpw
         A3ycGaCALSs3jeTlZdgLuJpTXJVdFT80u8GQogsPOsi2krt/WU7pDzZut1bB0tT+6i1P
         6hvA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796724060; x=1797328860; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=grDhphZe/ujFsb8OCYgArxUheHXcQdq3Oag01aIA5ys=;
        b=d42ryC0NrivWDgDxY84Jr909apXw2+G6G0JOX7BObHG85EIyi0DnsvVgc4nYkjB2gN
         XEjUZipQBuhhJoDt97xraegLxJVT0StcZWyqQkw6SjmfNk4LaQ0phkMrusRrmaMRoeAR
         uRzO1/ECV3vjWnDAsoX1y17rQDcxriUzOajBeUCL73jHf3wAVPRH7YY1CGoCpoe8XkKR
         tb7NnLEwhgSjt4scBvGz2dhSDGkXSVxMi/CytFJjQHa+anKxKUlnO0g37rucZSU7YLnE
         gy2G5aF2yhzHWdn+3Ph2+WDpARLrdlUsHOqevUef+fGywn+D+S7vP2MiyvEtJ3eS702s
         8Knw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796724060; x=1797328860;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=grDhphZe/ujFsb8OCYgArxUheHXcQdq3Oag01aIA5ys=;
        b=QZCrSosmD0l4RojmO7r65Dc67v52rcG5iU3DBETa5EURUeVybe56NNSz3MLNmyHdCW
         GbIzRrVxnggwaTymFY+jj9QEdwUUqP/PfmaRLH/dEmaeeYSDuY+Er8tKwdfBCXXVCAIs
         LQKiqVgt2Mxh2pYrlEr2MdI8iEeMHcPfll/h+LT5xA3kaCVQqS6+A807KpWtYRq89ua6
         8YBLoB1V4HwiPIvcz1hIEYzaor3F4L9f6CClsdSyNyW+tuAaXzUwY6ZF8Vu9tj67KZhf
         gQWEYeE8z+zeBuB+e8GEUW0R4LwSsNX4BERAC3etHKmDOFMMcrWsr/zMOxd8Ahd7aOKp
         IMqg==
X-Forwarded-Encrypted: i=1; AL+hErHn6+zeaJ71+UA5tnhVA0qHDsAyRQZCwAcjzRf1pcWNAzVBRDy5wmETADxWUT/uGz3r3AQR5sF8FnidFLU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGVEd6sK0kwgTcZNbgyxLBZB7B2eL7aggWlVCIMhpgOK6iHP7PA
	zqdp4Tuc/BZQ2QH3hI/4h04HTRoOcRJJ6nJzYttgoHcmj6bMjN8MDYVN0avBt8pkFfgtNxfWm3u
	le+VHAb/zWndpdmU+hVnrWY55j1wDa0g=
X-Gm-Gg: AZFdTZfpRYvgjlhWIiCseGVyQXc2uIe6LHJb47VfTUFfd17sUamT4OAa8Ah44dH+PQz
	MVUtq9PobzMjiV9pSbFZh11Y0DRmJmHVENTyVUVes9AHURctQO1Ac0fkuvGwlJyuqfiMCSe4r1o
	I6RIQGLT+Em0dxl8HO2L/7C/O+FGbVF9PZQfreO2pq4z4rWeOhl9bxoFw0SyF82+DMqitrD1uWD
	hYb7u6IVUQgrubvYy1B7nI4V7htj2zoUhbFR1t/41JDzV/A/oJIKFGoQ9MM5++C81eG+h2XKYpu
	K2gAOUnRUmG7FFwSaMXCqFnuPJD4ppy4oWK71eXV1U8Jy1dHNxDKVdN7lBqGfLqHFCsene0RMzW
	qtCt3E2SbCxYXCspzaxwG2Dl0z+6WhiUTV3rQskhuymdHfCDo3Ez0lfuh232d7+uYdbEU43/Nhl
	ss4c9XgKIToqe0T+D+Ekr06r0OaVGU0P9zoD1XiDuuWVxsSqYpuV3Jvg==
X-Received: by 2002:a05:6000:2904:b0:48e:d7c:4bc8 with SMTP id
 ffacd0b85a97d-4d1e291e0a9mr27788320f8f.7.1796724059977; Tue, 08 Dec 2026
 02:00:59 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796703590.git.baolin.wang@linux.alibaba.com> <d170c41d98620f40ccfdf7c59ac577eb520bcc94.1796703590.git.baolin.wang@linux.alibaba.com>
In-Reply-To: <d170c41d98620f40ccfdf7c59ac577eb520bcc94.1796703590.git.baolin.wang@linux.alibaba.com>
From: Nhat Pham <nphamcs@gmail.com>
Date: Tue, 8 Dec 2026 17:00:47 +0700
X-Gm-Features: Aa3M54pSFQGrEt4ZcVV4CGzgEP0QT6Ns3Cy9gDSFkfYNNm_IDUe3V8eI9ujdaB4
Message-ID: <CAKEwX=OOPv_Xdf6XmOotfivpHa4jhpzDh8LxnrJHcU_9bS_Liw@mail.gmail.com>
Subject: Re: [PATCH 1/4] mm: shmem: exclude swapin-error markers from swap usage
To: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: akpm@linux-foundation.org, david@kernel.org, hughd@google.com, 
	chrisl@kernel.org, kasong@tencent.com, baoquan.he@linux.dev, 
	baohua@kernel.org, youngjun.park@lge.com, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 12:30=E2=80=AFPM Baolin Wang
<baolin.wang@linux.alibaba.com> wrote:
>
> shmem_partial_swap_usage() counts all XArray value entries as swapped
> pages. This includes swapin-error markers, whose swap slots have already
> been freed, inflating the swap usage reported by smaps and smaps_rollup.
>
> Count only values representing real swap entries with softleaf_is_swap().
>
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/#/bug/linux-4cc5f131-bf0e-4e62-ba50-77624c312=
f3b
> Fixes: 6cec2b95dadf ("mm/shmem: fix infinite loop when swap in shmem erro=
r at swapoff time")
> Signed-off-by: Baolin Wang <baolin.wang@linux.alibaba.com>

Reviewed-by: Nhat Pham <nphamcs@gmail.com>
