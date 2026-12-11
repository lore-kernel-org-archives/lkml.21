Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797000333;
	b=chgM6WkISDmQnRBXXsJeZKv315K+lrqI7bYvigQTPAEVAvVUrJsQjZG1B9nwhGG2+WCp
	 pBMCxJldinJsvC56eUQaznsO6fqUHOaIAnjfCptpvarnUI6w3QfviZnulGEROXSMFzrvS
	 uZzPWznLCHv/DP6w3D/Uo4QWlvRXxtj6o2Prnt2QiCsyQezs8Eg9g9yu+cBoQs6DWPBcq
	 t/mJ7SpIUxjzwtZmMLzhstR543k8/LxIlL5VEHtRkv08POFrau2PLWbZiFbtxOnxH97jQ
	 /xNjfVDsShHISooq+CLENIKp7uj+tOdE6GvraC1GWgznIwPmIduqcK+nKq8Q9k87jng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000333;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=qrfBoPSQRrZ5s5ws6bC87Gs0RRHYgH8kOliji7Adwcc=;
	b=sYk2SfDusZQPJpzMTLlVwOi0V2e0g76QSNyy2nabj974D858VkQJZy1HGZU6/XHqV19r
	 86cpuB4FeL3pdu9veo7XFkFekzm6p1aPKgIOK9sLfzV8g0YfLX6nkjc+Y60Tq1dJQW0jX
	 7dVhfUjQWdPGi2nOyMdcZlD+lWcTOu3ntTt6UmMZ9d/7l0L6as5fXe3le/01FQAaT+WoY
	 u8SVDsP8lHHrJTjFYUxHLcAjO+RR2WB+wVak+d3NrD5pvGcEc6tAeIlYCC87UYVgW1+sK
	 Ja18MRO3l+lRpThrQB5pidG7lcZ2ufEr2gmJTBoNPZ7Xlim1mxIDKYnza4K9rIIo1/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Dz8QFItc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1EDE606A327
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:45:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1EDE606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Dz8QFItc
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b5e015ce05so707132a91.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:45:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797000327; cv=none;
        d=google.com; s=arc-20260327;
        b=SZf++DKxo4RE47FmMaQ+YGKsCWTBpL+NFBeSMsfq18W1YD7kEtP73Dj170lkH7Q9ui
         SO+D4EwEL4K5Vt6+3KxEniiaKk9pMcwepmAFGUiuwDUh2ltjFqdILtnR2V8XTL97dc3f
         1ufbJVhur08k0griH793QWe9WGZqL+ax99myoZohF7ESRxe6i+PYYGseCGo73Filv/Yo
         bILiO8iFjH9wDsEyjP/sjQfxonnwrm//glfRJFdVT/t35d/Dv8BZVZ7CA1Cafdt/8nHk
         KH3s35hNU6nOugNxjKr86ROJW3U5LWDNSMSxPEMZx+QHZorFVsuU6H5SC2M8IFHLjLwM
         9hSA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=qrfBoPSQRrZ5s5ws6bC87Gs0RRHYgH8kOliji7Adwcc=;
        fh=WSMUOOEBCAjVQkGwAnENn+lGn+seygpurCdm+YSk5Fg=;
        b=gs3pdNGTnxws8+j0j4rodnQeQIdwdGJ3GqP3AMk6M8mBxpFr9rWDZDMwKMNKkPki5C
         xH2kd+MFLCofaUX8CEH8Yw5ViUIqOGZ+LswHFj3ly+mLtFRX4R3Zfv94a3AUw0m1eOFT
         D0J48PaVRFl8YPVFxyz/YoxvEqLglqaFvTY8OvDBBVZ6kkEkDGAm+WmLaswE1Fc9IyCp
         qGDRMCZLQRY8z2PPNkYIpW70OBZm8YIT3Dwkiwzr9lqXWginAd4rjHdLH5me0H0tyCEa
         AOTJeEJgJFJ4ztSqinGrmRLM42vOdlJtSgTMMc4ZsDhwCKwx5k2/Ewo3jnCJFGW92vh/
         KLPw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797000327; x=1797605127; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qrfBoPSQRrZ5s5ws6bC87Gs0RRHYgH8kOliji7Adwcc=;
        b=Dz8QFItc+khT/eaYH3VYSpai1bJDwtUK+hKC/TGFL5adaek5ngLuxaHtiV3E0LtJxQ
         iYJl3GpqJ5SOtWvvU0cuYf8VeEAHfKsub4Kvp+Rm922HRIclGX+ciNrvl8M1tMxNj1Rc
         phZtw3wPUFWa+LWI6VdqOvtTMXvvaMRufnIA0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797000327; x=1797605127;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qrfBoPSQRrZ5s5ws6bC87Gs0RRHYgH8kOliji7Adwcc=;
        b=shF2Xq5yhI18rIXR42gpUSlEC8VuEhOUFneSmJ09zxVc6hcRJXkFI/MQDJ2f98pPEt
         bpXUr1ZYQNI+rZcTnelnm8DsFIeGb2Euq1SxyTU2+T5WiKhoG+RfR+eGM3JrygIcI5kC
         aHICh9wA5R8/NbDo69XaLs8pmIpvwjS6XCKXxqLan1E6nCMafKCIFQV0GZNcbS1EPRqr
         YInoSfE18S2HKEW3uIlhbliiYsEvtfnitQmKq2RTd5Bfx26FO5NHSXhZmGmYPIcBwVha
         dnRzSH6p4q7EizKIMV2cfLiwfE6G3k+AnM7G8cF/a4kFBsKCPg8Z7UyBgdmVSSLCiERQ
         33Ag==
X-Forwarded-Encrypted: i=1; AL+hErH1KvhL8HR/dyLf80utw4o17pqNoLylLAC4FKGnCzik4nQ0NuQk/i/gzcKpm3KI+FQIESIHHdXIfrecdVQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEjVYUP+DdcN76KLiEXGvDvreID+vsv1hLHNVDWacC8Sb9bUA9d
	gQsFFktoqyW+P8a02O+3HR+XwTiGcIID6lkSPbJpMXFHdmXrw97S3nOo0xbqDQEPcOBQJA+liCK
	jgz50LmuSnUnEaYfYrB8xVCCraE/6ql3TqbGeAiKQ
X-Gm-Gg: AZFdTZc713MUiP0fb1P72IUXxr/UkamIvc+VraMo/8W1mmak0RI2COxmLjjY1Ejs8af
	2XXhhWze3wqiMaKulrvMNmiF4j90ltM2lbkogq5enC33VXM2CPoP1MY+B5vu53ofef60NU5VvRF
	v2MJmMAg7M0wfb4NCuM7JTzRJAXexMmWWEo3XFoLCeIcIszRpi/duBHVTlW9qDcGNdTgBCyEA0/
	XLz0VNj1iIrXT4VNb7uJN2x7f42B89QAdfXHzIyoQp0D15Xb4rgXWynOiFMwJ0Iie4Oq+6vvchR
	9hinV7c8DwSYz0z8gEpdKpfn/kbtvFQCd363Gi4x0j3CscA8DvY/zy9DvPDryah046BstwzLgb3
	o8zcvKi7LbfBJYTfcfK1EfzZhldnkwIycDnDoRgXWG0EgcH5qkYU6J3XOubuywii2hF8t5EcOC9
	+NKAuPbFF26RcfPQ==
X-Received: by 2002:a17:90b:2d48:b0:3b4:bef:9bc7 with SMTP id
 98e67ed59e1d1-3b8ba1c732bmr2444397a91.7.1797000327095; Fri, 11 Dec 2026
 06:45:27 -0800 (PST)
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
In-Reply-To: <CAMFSARecv6Q5ysuwidU8Cvr=05aTyvZuLXu9+1dA1zb7EkGq3Q@mail.gmail.com>
From: Andrei Kuchynski <akuchynski@chromium.org>
Date: Fri, 11 Dec 2026 15:45:15 +0100
X-Gm-Features: Aa3M54prEeGUDR-fe3-SY3YDvRfwex6VeY3c-jypWmiUwlCCLgaZI3eBO5uHHw8
Message-ID: <CAMMMRMea4KRVtokHJJaFp0XkWKwbFJC=Pq2qqwdmpODsbK4JOQ@mail.gmail.com>
Subject: Re: [PATCH v2] usb: typec: ucsi: Enable notifications before
 registering connectors
To: Jameson Thies <jthies@google.com>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-usb@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Benson Leung <bleung@chromium.org>, mitltlatltl@gmail.com, 
	yzddmr6@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 2:28=E2=80=AFAM Jameson Thies <jthies@google.com> w=
rote:
>
> Hi Andrei,
> thanks for taking a look.
>
> > But it seems to me that here we can simply assign to ucsi->connector
> > without using any additional memory barriers.
>
> I think we may get into an ordering issue there.
> ucsi_connector_change() reads ucsi->connector from the notifier path
> without taking any lock, then schedules con->work. A weakly ordered
> CPU could see the new pointer before the connector setup in
> ucsi_register_port() is visible.

Hi Jameson,

The mutex_unlock() at the end of ucsi_register_port() already acts as
a full release barrier, ensuring all connector initialization writes are
globally visible before the plain ucsi->connector pointer assignment.
I don=E2=80=99t see any reason for problems to arise here.

Thanks,
Andrei

>
> Responding to the Sashiko AI review [1]:
>
> - UAF on re-registration: this is pre-existing, since
> ucsi_unregister() never cleared ucsi->connector or ucsi->ntfy. [2]
> sets ucsi->connector to NULL in ucsi_unregister(), which closes it
> with this change. I've left that out of this patch to avoid a merge
> conflict.
> - Gaokun EC IRQ stalls: [3] moves the two-second wait in
> gaokun_ucsi_notify() to delayed work, which should avoid this.
> - smp_mb() before read_cci(): this ordering hasn't changed recently
> and a full fix needs barriers in the glue drivers too, so I'd rather
> keep it out of this patch.
>
> [1] https://sashiko.dev/#/patchset/20261204012637.2469388-1-jthies@google=
.com
> [2] https://lore.kernel.org/all/20261205-upstream3-ucsi-unregister-reset-=
v1-1-201f7b2f4107@gmail.com/
> [3] https://lore.kernel.org/r/20261205002923.1370-1-getfeus@gmail.com/
>
> - Jameson
