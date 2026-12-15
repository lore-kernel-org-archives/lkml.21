Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797309318;
	b=dMeQ+/ieqZOafW+C7iSVhsBfMtGnyZdjdl3EZn+SZJKlEBjkKPkB8EliaX9jfWZrbjhp
	 JZFVxTV5o7k0VDjAo/LcIyCR5OnyroYgq2FKHAVbo2SSxeX/VGKd7U7He9F5WvfEcmiUp
	 gc1HE1W4+bZTjRaK9ocoWAI6u9U84dkFSs4uMlk7Ac8yf3a2Ug51zeu5lB/yXzUNUTOZf
	 CVEkFxqzRGTkcDpzAneXpn8+YxlCvjR8je+KORcTdryhAFbVv6NAQc8afVoaoQrb9bVU6
	 TDANuQizWeO+n8hb9WxpZgIuWJ0K9YA8F7nL5w3Y32dlMnXnUh8nXPB4Mlwb08jdCRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797309318;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=yzdiesT3Gxkorp5lfDYoxXfZnzcZ3AiMfPc2PCEMhQY=;
	b=CWvXsOhGR7LAXB7TTbjo/oXTcmAs4wob3oTnMRk37jyxT3FxKI6+eJ+rhwscO/7WlYgn
	 4wsg5uWizwimqSjcGm2S3UVGr9hzpixJJq7EhbHhIYV7xxMiE5VnIOUAwubvxozMUMT9p
	 +myZZKeL7HW7esDPk5eZmIUA/t406MA2OV+FDUVZiqKNgN7NHdoUJmf/FJwNGSmqaAqAg
	 Iff71xX8y8JM+lOk2kXDAtDONbrBUaAS12oFNNrVpO0kCPusES6trNB5NvqWPkpamaq+4
	 JLePvXTQJs3ejSo/F/X8BuSNy/7SFZOIi6AYkvlZkm3owHewKD+nJH3/46sNmXAhm8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u1YK1iZD;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C12C606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 04:35:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C12C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u1YK1iZD
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b5e1644e2fso152039a91.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 20:35:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797309317; x=1797914117; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yzdiesT3Gxkorp5lfDYoxXfZnzcZ3AiMfPc2PCEMhQY=;
        b=u1YK1iZDKX/O8KhOCN2lL3suup3970xPa4EImaFnsOf+od/bLidbTysE0gfTpw2PLR
         QNZf60wGcplEx/6OaWAd2pFaplM6GzC/piXXdDlMJE5FSbvWTZ8JlkNJ8rT64U6TAVXz
         vcu/ks1nC9KIDiJ2B6w1BSFvvk2ZBucSOBvZQulfW0DgHm0xyrhWNnlmTTJ63PgvS5H9
         AArD2M7zz4pNZUx1Z0IIJVWTDCuNaLiIwGgL6mvLD/ENROgTF95mXbFkC6fLdAsS1MWs
         h2RswTuJS8OjYB2YqgwTFhk+SEfBu/lN87cknBGiodfCp6yNPOmmB3qxINv9LcCUvM4P
         51VA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797309317; x=1797914117;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yzdiesT3Gxkorp5lfDYoxXfZnzcZ3AiMfPc2PCEMhQY=;
        b=NeclBl4wsslXcFS2ixFvgVELuWVCTt2bn4OCbbjghzF5u3RLBZtBkm61vEkDH4RFX6
         Xzm7L8nQjKkrjF1+RVjfxCew2Dq+/757Pb2d9fT1ZWh7zpNNiTmk5NTQ9fyNEnb8PUph
         eZQ9EEG9mM21z4CNGfD90HUO2ObCsIQs2sCKBtd1vV8OubZ16ERHCwmIGp9ULAnLvRya
         m5xcsbCA5eaybiEKleWiDyYV4K7arBpyJTJZCVS+I5QFXjAA6fvABb6YmyTQrByyekPk
         yPguEL0+Lz43yV2WTKSuB0CHA52+GTQXSIjUuwJd+SMGPn7mDO8rJ32QV9OJRA4QF1zM
         atmg==
X-Forwarded-Encrypted: i=1; AL+hErGaeUCiyrkHp8iSyOMnWjKMdplRTe4b8Q88JlJA6kVFQ8lWf3kcewlnJ1HG4lqRhTEpm/Ta1zN9jVOw2AU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEcoWrV8qgbbYh1WupEunL91oqjhFktgtHbWnoDUpEUzK0m213J
	G8rrUxSE8V4v1d98As0wQ1oEjVNepMwH3dEhMHPMAYhq2Mvt0e40f5Mc
X-Gm-Gg: AZFdTZfBwZ9z3UJM3W/COrWgh9DpMr9If7MiRnDuiUZ2jSoY9kLk/T3hXKrpeQMJ1On
	Ux4XMwblSc36l4VQ5me3w9Zyek4o0D9FwqYMzfmwlQHXcIKq4f2P/NKtHru0Y1RdJ2XbovQu2mQ
	00InZICLC0aq20ge01c5l7PomfC1dBlRAi/fXMfV7qdfUfAWrdPccjFgDpp1QgM1e83QO8gbW9x
	WkvaA2L4rULT6mCY9+wPG91llstwXpSXRIeX6ynFvZVEZ21RwiXgIPILDcUTuED1Ee7QONZJXZQ
	M/ECtFHv0vXs/evwj/HATa8+6GfJJquZMMbSzk78hVxwaYm9lTwcjV1nVBL010RGxsK5GgiCoc5
	xSBILnpEMbyASorKuazWuE3WPnpMo7ct2EGFfXLOs7Ebkw3g7NpMaXbZm94a05XegWL84+Tic9T
	0W1TL+SbSeSWVxlS+W/Ocqd80rZZyV3a0Ahmh1+FaiZcs7bMKhilQhXaXIHVJnt4T2xOMTlKOky
	1AYvIwiAe+MYQF6zSowEwBgoWULEoas6ZLZhLWk7nRhJDvsCSWA5JTSlB176lvIa7yowfXvUe2Y
	y26c262/k08FcRsmNLXMnZPGMaAQXMN01U9msEh3GvZRHrCjT5oEYBKrNDXE5GfPlg1iZrNs4mM
	pkWe+RM1h5lhdGMhynj9ThWlv1m39LQ1Zpy9Fgqjt8TnKT6HL7vv/Gj0=
X-Received: by 2002:a17:90b:398b:b0:3b0:92b2:2e74 with SMTP id 98e67ed59e1d1-3b8ea05ca76mr7239678a91.62.1797309316763;
        Mon, 14 Dec 2026 20:35:16 -0800 (PST)
Received: from localhost ([153.61.198.243])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b93531975csm1027687a91.15.2026.12.14.20.35.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 20:35:16 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Tue, 15 Dec 2026 04:35:15 +0000
Message-Id: <DNL0Z94SW24G.2CZZL8FKJ0ZEC@gmail.com>
Cc: "Eduard Zingerman" <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi"
 <memxor@gmail.com>, "Martin KaFai Lau" <martin.lau@linux.dev>, "Song Liu"
 <song@kernel.org>, "Yonghong Song" <yonghong.song@linux.dev>, "Jiri Olsa"
 <jolsa@kernel.org>, "Emil Tsalapatis" <emil@etsalapatis.com>, "Ihor
 Solodrai" <ihor.solodrai@linux.dev>, "John Fastabend"
 <john.fastabend@gmail.com>, "Suren Baghdasaryan" <surenb@google.com>,
 <martin.lau@kernel.org>, <mason@kernel.org>, <bpf@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH bpf-next] bpf: Account the map owner allocation to its
 caller
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Aditya Merchant" <adityamerchant08@gmail.com>, <bot+bpf-ci@kernel.org>,
 "Daniel Borkmann" <daniel@iogearbox.net>, "Andrii Nakryiko"
 <andrii@kernel.org>
In-Reply-To: <20261214090257.30514-1-adityamerchant08@gmail.com>
References: <4e7cb8ec070224c89d1f14913a8f564894f1d510182bd20ff82b5e6af2dafff5@mail.kernel.org> <20261214090257.30514-1-adityamerchant08@gmail.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Mon, Dec 14, 2026 at 02:32 PM Aditya Merchant <adityamerchant08@gmail.com> wrote:
> It is there because Documentation/process/maintainer-netdev.rst asks bug
> fixes to say how the issue was found and how it was confirmed. If a v2 is
> needed I can shorten it to one sentence or drop it, whichever the
> maintainers prefer.

No need for v2. That's not a fix. Nothing is broken.
 
pw-bot: cr
