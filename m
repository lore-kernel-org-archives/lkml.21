Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797390606;
	b=j709hNO3ZC2MICgd7ksAo3qk51UQ6/VY26C5UjSsv9MBhYr2rXBiUf8732DPh1JCihgO
	 iLbrZv7xM+y0diZP6XEd0gjn+W6STPehocfQLIugfxAcpczZqV+z+IQ8cLhUlQj8wRi1J
	 /oiAg2Hqv/BGq7vE+NHKoeF1A7PD88JIxJ+T9pJ4XMm6yQAGQI0Hl47beGpTS/BjgP1rt
	 irKARXz69gu3MS8zPFhJiBTarjdlTjSMqmoF2ABBbXj7tRX3aEnH9wN2yTJ6T2WzIuJYp
	 9QnbwUvAfJi4qpp154OpEkxXs4DX3L2rg7KpMdw/71NJytITZud/jqQTOCM/TsHufMg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797390606;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=tSnj+h1ILAD7pqxqarnZbpDYGGZLgzM1LHep8nVIoVA=;
	b=BivskfoYXPuzeR+85wGitmlXKQL7ihhOHlzmQ2pcTGVyQeWnYAWmGNUDTT7G9TJyy5Ys
	 Cum/3TdmkrqyTKnaRaRg5C9KJS/MPprisapWZ0KC+6uo6gcevXrNbb1WfexawoKa2LBd4
	 Cnv1D6ShHKU6cXRkWkzHksmeYfVwykWhkVC8VnWKcTWCeORJ7xjSw8Hf97dAWN2owtRpQ
	 Yr8TGqzzNfEUKIrE47HklL8a2FVmgEwdlIyfKPgfjWFjOEbdQaLkJM0b7mHtymt0JaHso
	 a3QWPPmy4EyUi+zElRXZtIGNZDHUkWXs9ykfqYlVQPVBc3luxwpVfvlq3nS8n8tOAZA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eq+f0ImL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EAD9606A322
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 03:10:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EAD9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eq+f0ImL
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc36889656so10443695e9.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 19:10:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797390604; cv=none;
        d=google.com; s=arc-20260327;
        b=c6GX4rwUMEOwD5IAmkOiCFBZUKrI7CQx5PRYWnAgfKD7A6kkTjfBAQ5xdeXC7uXKzB
         2PHVjARkwsVupW2Av+WWjUWGXyiQdfaF9JxN+QqzwHjM87swZcaGmOLJgUlkJHJhcw0d
         rAHQJHeS1hdOd+CbapoMjFt5mbyng99DsCj4D3/v5EE6mGMJL1R+LMyIFVHG4tGR/Sbr
         zx4fR5XyV6UAw/MbLvuPHCkTHoXODxXth/nfi4m59FJOKqf20evGOTSJGVlXVMsEsEMs
         h+F0RhDFPFT7PqeAV/j3gT8ZWvY6KoRt7Cc/4uLxOIRUTk7+GkEssBNcg82NSbsSQdTU
         x7cA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=tSnj+h1ILAD7pqxqarnZbpDYGGZLgzM1LHep8nVIoVA=;
        fh=d2eSC6IA9j4bDloXgpLBpANZvRmRZggc4MauC9aiii8=;
        b=EaSZABZgDxX9aOeAFjfl7ommyw7Pr22g90XzCCJnyahls5iAyJq1nxec8q4YpU8rpY
         WpkA82RVbDVPcv/+y651Q90LLqIpfRN9bsbNAoOlQXCX7U/bfB2y/QFXs/nbYShWmuXT
         mSPxs76oEXWlHLDkOQr/KSkxwGa88Phl5xvIOxSE4yqL+xIw/Ov9g16+RglB1jPp0IND
         U3930cREamS63OuYA2wvVlahLGobgyVH/fblZHTCOMEIjvByF47MgdfDcsnbNgqsyi/m
         YYi7GvTWe3WTPJeEoBw0y1Ow/QZfQDkxW/KBAuGHrmcHgWTq+0suuUc8k53btoPTyqah
         e/6A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797390604; x=1797995404; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tSnj+h1ILAD7pqxqarnZbpDYGGZLgzM1LHep8nVIoVA=;
        b=eq+f0ImLpzNRWFOHsvVOhc2hN+xpcQjSZyGcOLgHQrC04KuwicMihD7MowQ4FlacSk
         8he1TDg5I1muMNo5AXVwBYw+nezPv53tDKWeErUiteJgrxfhF6P9jf7ng0j9CXc7Hg8B
         ayjUXS8ZIeWKlJx98nZs3zMHF5EfQRXyLTCGiUJ4HBzHw5UiV406iXabjIKajkAnzGgQ
         HqAdmXBCpW4H5X6ergxd+t61UH//XZovDp54tRdGO2N/54D8BVSQnm/vv6IPJurc3npE
         fN4M3HmTtHJwJ9VeFwOskS7AKbPRM1u4ygL5Znb3pf0GC2mC2mC9cqKR1FRmlu5zQGHB
         lFDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797390604; x=1797995404;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tSnj+h1ILAD7pqxqarnZbpDYGGZLgzM1LHep8nVIoVA=;
        b=NvdUzjjm6sM1WlnzCNUutgMrNmGyI40YXpPXRKv4ZGG3e3Jnxe+Y7HbTPp8ZwB40zM
         7Ih0/eoKrJk3Cx+ItgsjzaHOh4/lconLks9EEpagW6410T8UWklUlVFFlweQXOySlfN2
         teWRuml24qB5s5p47xROeZo8vaiXhWC4SwlMY98+fYCqXAxFl+Ebmt6xtyKy47dpWSUR
         ecxADbF0QSs7TX95IGBxgk47Bs0FoZgeQYTljrVlktXbRMSSJz7LTFqZSikZghGMlLNU
         EK74zdSbT/a8NMNivp7UGJvkWuElhQWc6riiJaXIrHrN0QiHd8xLv69fk1sRK5MeFbwS
         +tDQ==
X-Forwarded-Encrypted: i=1; AL+hErFYWstN5JfUnExj8GGi86IM49uPaXxe7IeFN4X9BzUyHRCS0j6cpMt3b1155oTW3R0I5JvewNcBJ6g+IyA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFM2yLirt6m0sw3l4Ew3CY2n8I+7nyc/iyUt6Lf+IUhILbVrEh9
	rC1OKfrU98KQf/h7LZBm1PltXkRS7dEFNVk/LX6+ZDvqE7C6vfTWP1k0YgZkBjbtkEtloFX1wGt
	YECM0oKPj7FUHPrD+hYwnHRowxleEM70oy9R4sEWo
X-Gm-Gg: AZFdTZeolRmFH8DSsg6+OTK2C4y5/rpoxKgPlYR6ZaOoQGLLR42Xp/F2g+WETCVYF91
	kDZfeooPah18QQiBIRObHoLng2AHntOyYdBL9HRCTtUppZEl1UYuHbhZR8j4VLI2LXMPBE6tqWz
	OWYD5Kxg2DcKXhCcfC22QEZbPZKGDP6eRx/0XoMW3YvuyaWRcTjwGx95T0z2wDhArL7XLKF6kK/
	WjpBH0cdUQVg3AYDPT4UQVKUgwEjC2E7sMMPSuez5gYWrvv4hlqltGw0Du7LaTbK7izbc5tbRQL
	6dTw1invyQOfiQFIPpag0yFKQaJQA8pIatqhiwJ8tzYKFv2VYj5HAQcJ0i0Z7wyzaqaQEwenSm0
	Ze0/JkjWublxgidGAhtdxef1MRI2sfcbNIv7L8wxN52soHubDno7Hv2GyYVr8oAeAAMWzLjMoas
	WjMt7Pmdh1BNlz
X-Received: by 2002:a05:600c:1d2a:b0:4bc:366c:3a34 with SMTP id
 5b1f17b1804b1-4bd936aa02dmr15746775e9.14.1797390604137; Tue, 15 Dec 2026
 19:10:04 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204012637.2469388-1-jthies@google.com> <CAMMMRMcLAmAu7ceRK6+dbt=2U8DYPhOMFsxiv6yWmi1QrJUR1A@mail.gmail.com>
 <CAMFSARecv6Q5ysuwidU8Cvr=05aTyvZuLXu9+1dA1zb7EkGq3Q@mail.gmail.com>
 <CAMMMRMea4KRVtokHJJaFp0XkWKwbFJC=Pq2qqwdmpODsbK4JOQ@mail.gmail.com>
 <CAMFSARfeNR=CeAzVNELQg06Nuui5Hx0c2kTSedF+SzpN3eNmLw@mail.gmail.com> <2026121500-stiffness-retrial-39e4@gregkh>
In-Reply-To: <2026121500-stiffness-retrial-39e4@gregkh>
From: Jameson Thies <jthies@google.com>
Date: Tue, 15 Dec 2026 19:09:52 -0800
X-Gm-Features: Aa3M54pVVdzd-n-J-MmLuW0hJENRRZNwXNloLgD2obRwyssvBwEaq927M18ptGs
Message-ID: <CAMFSARcCeP0-73jTxz_TbzCOXzvPVnFO0UC1GWKUELOrQdU0HA@mail.gmail.com>
Subject: Re: [PATCH v2] usb: typec: ucsi: Enable notifications before
 registering connectors
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Andrei Kuchynski <akuchynski@chromium.org>, 
	Heikki Krogerus <heikki.krogerus@linux.intel.com>, linux-usb@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Benson Leung <bleung@chromium.org>, mitltlatltl@gmail.com, 
	yzddmr6@gmail.com, tvlad744@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Greg,

On Mon, Dec 14, 2026 at 11:43=E2=80=AFPM Greg Kroah-Hartman
<gregkh@linuxfoundation.org> wrote:
> There is no context here at all :(

Sorry about that, I trimmed too much.

Earlier in the thread, Andrei Kuchynski wrote:
> The mutex_unlock() at the end of ucsi_register_port() already acts as
> a full release barrier, ensuring all connector initialization writes
> are globally visible before the plain ucsi->connector pointer
> assignment.

My concern is that the store to ucsi->connector comes after the
unlock, so the unlock doesn't order it. This is why the v2 patch uses
smp_store_release()/smp_load_acquire(), similar to what the Sashiko
review suggested on v1.

But [1] puts ucsi->connector under a spinlock. If that lands first I
can rebase on it and drop the barriers, which resolves this.

[1] https://lore.kernel.org/all/20261211161608.1773-2-tvlad744@gmail.com/

- Jameson
