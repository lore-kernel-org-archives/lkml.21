Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796711826;
	b=BEAZG8zslOi/xYl1iuFSaiOcy8W1rLpNGNcYUB3f/Ra24Hrx0oz7LCf7ObTJV/BFaQqg
	 HDGPF2NytIB2567ssvn99Viudlt0N7dl8QVEQQBdl8p7kcv8685e0VNfDSpAZhSmx0OHc
	 MrfAqZUmMWmk8rPypUTOORBl49Ehn7fKeIQw702Jn53WFUR1GKfQtkWcGacn9WCNGkYLk
	 sdQeSTZc3c30W5GV2QPpNMwVldeSOvUgz0+mCUGbpdUsktH/Dg9elTr9XEa7iGI51biHH
	 NJB98mAZRIGnIKortWxPUGWZAou4LWuCK4IQckhY/e48QWM6wSiC/29dHRgCmRi1jOg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796711826;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=3+flec3bj7s3I9jlpDXWXOzqshLEga/Q3USbJonnCQI=;
	b=y0qkYgDU/Wap6nnVjcwG7HgKtna6xDuqLHeP5r6iY0TEWw8kXTylM0qW7V+Ba+X9opKM
	 wGGHpu6/gGB2xxBVoNa9+tpMOL6+WCiLSbtzZvF4lgDWHSA3LDtTv+wubBlqVpB8gKq8m
	 H/qpT3ZTL+J7q++A5Ru15FdcoMe5Uv4GyCkwr763kC5lBLJjobZhetQdgiItGcoutze6F
	 JoJzDVUM6sXbNb5/Neix+Eozut/HFCOCGk8WOkLtanN49Rn3YLswXu37B+am0p8oSbrB8
	 dE0CVvd4DAjKqipVznn782nK/7twcg4HMAKKtrdQhZboRjeB4I7IyXoBzaQa10iIFNw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gny2bS7q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.171
Received: from mail-lj1-f171.google.com (mail-lj1-f171.google.com [209.85.208.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EF3A606A333
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 06:37:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EF3A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gny2bS7q
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3b03082c3d9so4673521fa.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 22:37:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796711824; cv=none;
        d=google.com; s=arc-20260327;
        b=RPyJIvxKqsY1mxSZT9wpJss6ZdP3133YPLd+qNupfWK9/3DRi11H61EedAH3hGZ6v9
         C3vIOq2GpGSxO8NJcdc7S6Llc3jhv8+Qzp4wfmc819HTXDlQgMlWWHTeXuqpDROw4iuP
         alI0JMN4dhZvpMmZ0Qj+7Q6pQoTU1QmJgc7/Kr8xmV5Kw2SYXId1Js5Hbo/+O+W875QT
         abTusvf7fgi22o7I34lUOIm2qAt7udL7/3Su7Ge0Ge7XAwq0QanMqoz+y96XeYIv1+9h
         wNKWMMvHGm8lZEctCJFV+fAW3N4UqDa90LLLX64HcO8O4j3MHaowBY4DWx7dhHsBxScy
         Twig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=3+flec3bj7s3I9jlpDXWXOzqshLEga/Q3USbJonnCQI=;
        fh=evqRi57/VHfgxlyUPbgN5/lVcOtELWzMelDPL1k1k4o=;
        b=BVk8j2q5rd/FOA8h7wtQxKwbkEKaH1fZ8ddsyLZc90RExyDxyc7FGAkah+cH0PbtwZ
         UvRb5xfSpaUXA5US0nBUMwlbtZbmg3H8etx9//y0kW9w3YNlmh9/ECw2uM1ZKDn4a60Z
         Zp1MhWYh0hb9ggvllAR7rJ8e5Ki9WEZRCbMWbNLQ3UVbOBCqBYuZdE3o4Kcz2l/r2T0k
         FKq6z9SyttjO4mOapxjVp0XyhbqbSvf2soP02xbeibcraA7ZL0JK4+fmLpa4QjHHfHg/
         qgkTXJm38PqfaTk5KVani3EAiVm1tMukEfdc3vZq2brRkV2YXlQ6w3D/Puaa5WNJIsXo
         XvUw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796711824; x=1797316624; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3+flec3bj7s3I9jlpDXWXOzqshLEga/Q3USbJonnCQI=;
        b=Gny2bS7qjV4tpBCU/+YXxIgmK94P714hrNfMPavbhynXfzdfMn3z1LKWpIZvlQ9QLM
         PEvdqpIAefx58pLrmlFfxfXUfURtLi4cXzcMUJgMm9pjwOW8WPtKYhLAFH4qmd3szV8m
         qVk3joxzL7qseAQsvDhk9/vGUv6BhohtBKP6D4n+PfaalAc/daBAqOWSzOaStEu+kraF
         QW2DiFp2Onz4plbOAvVKOq2ukBxU9vqn6pWMaMejz1sCo5vEZIIsztHF6PBuEwlcl9MH
         Agc5YcVN5cHY7wZBJ7LjoQ4CybVFX1xltVMIwhrRH9tD5y97jcSl6O9/b2hZAqraSa3f
         O2Gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796711824; x=1797316624;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3+flec3bj7s3I9jlpDXWXOzqshLEga/Q3USbJonnCQI=;
        b=TVZp9thyLK9mOzWfsboXH5K5ZCJT0NHq4qtzvroT4MK4ERXxnTyT79XkS96fRJyIX+
         MCUGqdXjrgCJQXwNFzOnx4P1bLFw+zoQzIEY4B2tcDnuoVdl0obWXgYFp/hOzQ+/L2qy
         AigUIUibJNz09ZlVDvPPcui2kXJ2h4Zk8F4bpz9nbgU+bJN5yEubn76qVTRYM83oD1zj
         D1yE14I6pcwTjIn0NUZM9vL5Fh4+sif9I/KwNvzmEr2Ri0xK+aTJywOL9Vt85phXRXrn
         HejWBoUe4aIXSc47umXDxrtmLIjrwNficI4S6MVOn7PBWvzW60Mg4PSaJCoK+Q7R3MSq
         2ylg==
X-Forwarded-Encrypted: i=1; AL+hErEOP+JUN45dIWzCQ1O4WZOYkUtgKcYAEQzn1Vn53Nwhz+te0GRCb/6S9xlqTiBv/CrfR7IMDk8js7Zl9tY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFXxwwwY17D/ZKwR4YO0SG+WilkZS573L1Zvq+SenRl6aOLAlPh
	Jw+SIH3AMH3DsqNszbe8+K7JK1DcIz+NltvMC8ajhQBC0vk9BeZep8bs4gr+hhkDxWOsrfizJyE
	hBZts6mkGasPDNoe3DVRzk2Q0rL36gT8=
X-Gm-Gg: AZFdTZfrtTo18g/6kiu0ZQsxyN15d0Wd3ARbMbBzf/4l1qhKT8btpn1JMCPPefnz+w9
	krXU/AXtHTa4p2T1zFoWWihbKYqyo2TnAeixAZyE3saU+0qxXOTuLvmlviBo0/xafC4EBUxhUDm
	TXRE1wFMLTkme+a1GHlVgP/5/vo0yPGkbCloo18bhK+NTY8kaf1tDxoIdtmfkf4abM77UaX4B3l
	/1/Cnk5ftD4zqbpis0dov2gM0rOHXOJC2YdUx2gqENrGrECbz2hs3jV2dFsiM5sCDW29dLLcg5c
	ku8TphHxIqmbWq9GNT32h0K/bCA9tzIMeo/IANE9UpjalG5bOTL6HmrruG52EYEeQ3XtG8/noTq
	iYSIXVafopAwmDnP/03TgT70viMkN5MseZGMrtA==
X-Received: by 2002:a2e:b8d3:0:b0:3ac:e4cd:d824 with SMTP id
 38308e7fff4ca-3b0044d34c8mr29123841fa.25.1796711824439; Mon, 07 Dec 2026
 22:37:04 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201053711.8090-1-kanchanapsridhar2026@gmail.com>
 <20261201053711.8090-10-kanchanapsridhar2026@gmail.com> <axcHf9CgdfA2oxu1@google.com>
In-Reply-To: <axcHf9CgdfA2oxu1@google.com>
From: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Date: Mon, 7 Dec 2026 22:36:52 -0800
X-Gm-Features: Aa3M54q4j5W_rL5qkU-rTmPOHB6GixM4aX9Pn1LIThsLbtpztE_vHLAENse4Kro
Message-ID: <CACpmpodQWVfzOLYVOH_MwP0EAG_sn_Ns47J4afm-U0GqmYqCfA@mail.gmail.com>
Subject: Re: [PATCH v5 9/9] mm: zswap: Batched zswap_compress() for storing
 large folios in batches.
To: Yosry Ahmed <yosry@kernel.org>
Cc: hannes@cmpxchg.org, nphamcs@gmail.com, chengming.zhou@linux.dev, 
	akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, 
	davem@davemloft.net, linux-crypto@vger.kernel.org, 
	linux-kernel@vger.kernel.org, rientjes@google.com, willy@infradead.org, 
	senozhatsky@chromium.org, 
	"Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 11:25=E2=80=AFAM Yosry Ahmed <yosry@kernel.org> wrot=
e:
>
> On Mon, Nov 30, 2026 at 09:37:11PM -0800, Kanchana P. Sridhar wrote:
> > A new batching implementation of zswap_compress() is provided for
> > compressors that do and do not support batching. This eliminates code
> > duplication and facilitates code maintainability with the introduction
> > of compress batching.
> >
> > The vectorized implementation of calling the earlier zswap_compress()
> > sequentially, one page at a time in zswap_store_pages(), is replaced
> > with this new version of zswap_compress() that accepts multiple pages t=
o
> > compress as a batch.
> >
> > When the crypto_acomp is used to set up the per-CPU acomp_ctx
> > during CPU onlining, the compressor's batch_size is obtained by calling=
:
> >
> >   crypto_acomp_batch_size(acomp_ctx->acomp)
> >
> > This is bounded by ZSWAP_MAX_BATCH_SIZE to limit the memory
> > overhead and to reflect the store batch constraint of max # of pages in
> > a batch. The clamped batch_size is stored in the per-CPU
> > acomp_ctx->comp.compr_batch_size.
> >
> > As noted in previous commits in this series, ZSWAP_MAX_BATCH_SIZE
> > per-CPU compression buffers are available for sequential and batching
> > compression algorithms.
> >
> > Regardless of compression batching, we always process large folios in
> > batches of ZSWAP_MAX_BATCH_SIZE.
> >
> > If the compressor does not support batching, each page in the batch is
> > compressed sequentially. For batching compressors, up to
> > acomp_ctx->comp.compr_batch_size pages in the batch are compressed per
> > call to crypto_acomp_compress(). The first phase of zswap_compress()
> > thus only calls crypto_acomp_compress() until all pages in the batch
> > have been compressed. When this finishes, the compressed buffers and
> > compressed lengths for the batch are available in the
> > acomp_ctx->comp.sg_table->sgl scatterlists.
> >
> > A new zswap_update_entries() then iterates through the (up to)
> > ZSWAP_MAX_BATCH_SIZE SG lists in acomp_ctx->comp.sg_table->sgl,
> > allocates zsmalloc memory and copies all compressed buffers to
> > the compressed pool. All existing functionality on zswap
> > writeback_enabled (or not) fallbacks under various error conditions
> > denoted by the crypto_acomp_compress() return value [compression error
> > is also stored in the individual acomp_ctx->comp.sg_table->sgl
> > sg->lengths in the crypto_acomp_compress() fast path], is essentially
> > preserved.
> >
> > A significant zswap architectural change is that the batched
> > zswap_compress() incorporates Herbert's suggestion for SG lists to
> > represent the batch's inputs/outputs to interface with the crypto API
> > [1].
> >
> > The introduction of zswap_update_entries() presents an opportunity to
> > optimize the task of storing a batch of compressed buffers. Subsequent
> > RFC patch series will be submitted to optimize this phase by replacing
> > zsmalloc with the SLUB allocator to improve zswap_store()/zswap_load()
> > latencies.
> >
> > The batching framework introduced in this series improves zswap_store()
> > latency by a lot.
> >
> > Validation was done with mm-unstable as of 11-17-2026 and with this
> > patch series.
>
> I said it before, and will say it again. Please drop this patch. I don't
> think the complexity for this is justifiable. The improvement it adds on
> top of the store batching is not worth it in my opinion.

I don't believe this is a good idea, since data I published in v4 and
v5, and based on the data I will be posting with v6, we do see
significant latency improvements with zswap compress batching, and not
just with store batching. My cover letter in v5/v6 also includes an
analysis of why we see the latency gains.

>
> You're holding the rest of the series hostage by insisting on combining
> them.
