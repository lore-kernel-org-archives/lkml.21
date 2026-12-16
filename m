Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797391491;
	b=bphk+yCS2g2mISWOrV+PWWvHORyrJNQ5pHxYVrSV6v4JA6o+SpBaFNZud8Vc3kDXxnAR
	 qXMKmHhJmQlEReO3Lt31LHnR1F80qUlC9/1elF7BogmDWmGnydvP+sS8HLXk8lCFufRG7
	 Z7TLToIWy10lxabo4Ylsm6O2tCiKQrlEp8/rXlQwvr6nAc3jNV+qtZswBzZ86jF1s3jIp
	 UuWGx7KGduAlmI+7E1cmq/toNPWl8l17FI+D0kwmzIUvMFsGqLZve1kia1X0/4GL2uTyP
	 ei7oS6G2Svhx5oQUZOC/CXsuyS/WUMjTrTKbciIH8E4uV3VO8kGFqXHXukL7xk+U2mg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391491;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=XELWAMQakvowfKnS3DHxl1aZDhz8l7D1CuQ3qcVtOCo=;
	b=LD9S7QWBUucb+eETfXoYS7DWkH4x+n+pj0SSRbgPhbXkedBrIWNrTHawLffNSs8ykiMs
	 +xkjyFZ9/IAXxRDelO3pZCvV9bfMQs9DkG4auWDOLA/FM5dlmn6v+ndW1mRe7Ez5TX8nf
	 fegjYAGxfC21aAxtuWLlvs2RSH7z65Oood2TsGEkG4J50yWbZqtpmBKIj3lji530e3bKl
	 476/r+wNxzm+dcZKFBmOkEvgIzd3yNvg/tt/LJfxAkScUGl+qL3AjHvR8tNyswcAi4sih
	 m/me7f4BR/rW7LrO5Xn1qwKoafO4oVdbyK9BKSPLzVPo4NPMImQ3kVvdDx982bziziw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IkVVPueV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.52
Received: from mail-lf1-f52.google.com (mail-lf1-f52.google.com [209.85.167.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5077606A33B
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 03:24:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5077606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IkVVPueV
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c3a2d1c96dso1330534e87.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 19:24:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797391489; cv=none;
        d=google.com; s=arc-20260327;
        b=qwjaj4cBV8mIy2jN5Yh+pnVWSHF+fQl5Y3E9/88KDVDki5+ncESGqus68FrYVWq/Ht
         ZG5qlKWG4m5NOG20QyyTvkVG01BPQZoyN2gynLG4RwrbuRVE6PXQUXgy7es4oXJtFw0V
         BUjcd2WP5laMFzj+b+Zl0bkfSj/kUypdqFTrjwpLTjA7wbWXlZVw1tTpN58fJ0u7uPkg
         2WC0Q845HmA/hOZXSKt2IGOrcEwMxTLX6p3xaY7fW9izE+Boeub5CDX0YlqH1+twSH2P
         MH6VPLTD1/F6ZCIotHtwwmY38OC1QVzpnnTcA5U+czuJbrYAniAv+V7S6j2gPt1SF4WI
         /nTQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=XELWAMQakvowfKnS3DHxl1aZDhz8l7D1CuQ3qcVtOCo=;
        fh=ZwTBnaNJ+nUZSbJxAsmiNBXSx/rLjOwgVNrVnNLS/v0=;
        b=HULRQSw7Y4VQBObs6l5jq7+3iGeO+AHNTEuK0pkMQc2BGpq+mEFTY9CtFqCbfu3kdO
         iegBCP6h65klWt6V5HYtSz1qNI+azCt7cay3Tztw2lgD7X7yJOfT31rqHD4qA5UgymNi
         jzWzdRKV1HFAmi0hyXVoQKIsYL1Zqk03AX+L1+pfM+37JRcNf4CrUTxTw7CwvU9hC6/q
         MA+E8TR6NOTfeFEtDtqPOIcf/PeLmNZa6V4a4suhTh1Str9Bng0h9qeCN91wrniP2GFv
         31EE0h6WESUX+smRiQHyl6QEePEbB8ksHKKYamHMYDY3MGSQ1iFyX3cC7Hhji+F9HahG
         6gyw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797391489; x=1797996289; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XELWAMQakvowfKnS3DHxl1aZDhz8l7D1CuQ3qcVtOCo=;
        b=IkVVPueVlV50CesC8gGBQPi9w0uuZ3svb6PLV0+Ef87eqlXSqAT4Yslvwss3yrC5Ly
         Xr+v3aAs386XDd9Ofpr95N2EmshzZB3q7OuptehiU+k9U6nF8KqF8EL+9nUWN0qxfCqX
         2npzXi/zpFuk/VlJy1bpUsv+2kUY2SA2d2bcpAqkRdIIOKX/tDSylzPNXCYeQTJGeCjC
         Cz4hmhO7/TCiGq9znk8UYwsbsieBS0tPVhFx+EQrhDY7GOUsa2utSXx28GxK+BkhaUkB
         vU8dwubpE4en1lseSob+f0grbugbixKsIVa3r1CX8poD218tvd1ywQGP4tSnXCi5gB6r
         5U9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797391489; x=1797996289;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XELWAMQakvowfKnS3DHxl1aZDhz8l7D1CuQ3qcVtOCo=;
        b=2P+K66Vi70ZDEEN0mSMigjDMFnm1lGU6+/B02JHHbBug0UEJpWWj/nYdryCiBFkRKr
         PIoCD8z+q6v4QVZAQMz7NFzY16VZlHlmvGAj8A4o2hLV3Xew6zzyrule9doWu9hfcW2D
         WgycZJ28k5nHtDeOdA7H1rCVAsNCrJn1dNojRrBRfE8aAhtmry2s7oL55V3kH5z3u5ox
         2k422d1jD0tT92bH6IWoU21IfbhByToA2mZSLB73o47VbCCFft6PtPGj6xT9moaqTdP3
         DwPj2Cxt8GCRJG8C75i0+bW2N1C+IssJnaJckcsnmQzIBYlDnoBjgVYIkzEBqNCzDnty
         nb7g==
X-Forwarded-Encrypted: i=1; AL+hErGQBGv02CvP/bJQ5amBpFkdBTbYG+0tKIkwVOkSmc7mMA7MvT33lKQqTbQk2Wtk1RRf2yVNK9r7W0wRA+Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uGwjKgh0GurQA5wPDbY2ZaEOIV+FpHsRMY6vEyVkhl2JuQpSY/C
	yD0EwyD86eOOhgCK9iqcSWsdtM/DMDemUgOLLWyOXHfFFDWUS2DZNIVA63ZSCuACgr2q9jUesVM
	Jurms+oGWEPef+++HW30MJm58qBOSlxqibFxWItiBdIG0RgwmPmmIwYNO
X-Gm-Gg: AZFdTZdC1G+BdQeHVjpff96MVyeLGE7M8A79d3RgU/8hwWNS182zegFIlO5UuRb4dzO
	JC4RAxzN649twgtgfFwQ0C/OV1mGO+MTSxDe/B59IXGaPUMChMhNERmCT+MENeMKI94F6E5JnFL
	aerV+kQ0R2pyTlAmuxMEg+8zSzIjaRryFjyq3p3DVQBUA5wU/WsXrp52UNHomniaPLSEKVz6fig
	AlY/lFOKxHPw8rMi9JyeuODj3r2oOzIBlfQkhJuyfCDu+VCUumM3/+AppIDzG4sJdDtAE69K8Q7
	d4RcmHJ0M+fSxER/4J6a+6BsuVa+Xem/uQ6df/OVC5XHU7vSPXmpG0aRvzR9+F7LScjaVqDo22o
	w+XX0rS7dFNBDzrn0ljfEAg2Ee9aRcneuKtf0+1SdQK98ZA8Sj815DpBnkuuVQs/Y0iuJgMIALf
	9bFV3OOBU08d/D1zf8K5dXU95MgP7hs7Oqs41GZ7MhkUxKpYKvbIFDxSV1mH3VB4vR7r7aaCkPj
	bm5/hKlGvTYFTvlyUaGfxztufdr592BNYMmYg==
X-Received: by 2002:a05:6512:304e:b0:5c3:8fd0:4b1d with SMTP id
 2adb3069b0e04-5c54dd2a39dmr162456e87.31.1797391488495; Tue, 15 Dec 2026
 19:24:48 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209090759.1214-1-chenaibing@cmss.chinamobile.com> <willemb.373cf8fe91856@google.com>
In-Reply-To: <willemb.373cf8fe91856@google.com>
From: Willem de Bruijn <willemb@google.com>
Date: Tue, 15 Dec 2026 22:24:11 -0500
X-Gm-Features: Aa3M54oEgd2OVw8EwAAUnWBbzIMh-f8-6QxVtcH65v5ecnArPTGztuMJU3ztqlA
Message-ID: <CA+FuTSdgBiOzv3PF4M+XB=aBYFGzMuEB-Jzg8d4VoWE=2seLWQ@mail.gmail.com>
Subject: Re: [PATCH net v9] net/rds: check the loopback address directly
To: Aibing Chen <chenaibing@cmss.chinamobile.com>, 
	Allison Henderson <achender@kernel.org>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 10:19=E2=80=AFPM Willem de Bruijn <willemb@google.c=
om> wrote:
>
> Aibing Chen wrote:
> > __rds_conn_create() decides whether a connection is loopback by calling
> > rds_trans_get_preferred() with the destination address.  That runs from
> > the rdma_cm handler path, where cma_ib_req_handler() already holds
> > handler_mutex, so the check ends up locking the probe id's own
> > handler_mutex, a different instance of the lock class that is already
> > held, or takes rds_trans_sem under handler_mutex.  Lockdep reports thes=
e
> > as recursive and circular locking, but neither is a real deadlock since
> > the probe id is private.
>
> Since this is a false positive lockdep warning only and given the stable
> backport warning below the --- this is more suitable for net-next esp.
> this late in the cycle. Applying it there.

But that does not apply. Can you retarget to net-next, or let me know
if and then why this should go to stable.

pw-bot: cr
