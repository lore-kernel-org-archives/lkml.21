Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796152707;
	b=x9q3TWjsPLv4SufmuNeFyEaF5BCngVsC668tb9RNwwIkX0AP+BeWJmEkChQsFVXZsFqn
	 AT0UAozFHIOCBfhgGATGB+6WA8us1N/p9eoc71bFRJ+xj66i0yrU8sr1DtgZV4mLG7qgu
	 v8ysGxweLOD5MfLk0EKsnDbUg1QvTBhjHiDOByFoawhJLQRo7A3wSHoK1E7F7LmJfBGFm
	 /IL/XDCX5vkmORSFTM7lvtC0SyTMNOlYLJ6qz9AGdJ4yP3AkyCasRMt5HjWogz4IfRYWP
	 cU4Go6HcIsFm5Hxz/me2hMQD8Kgl/TXps5Y8Lch740Yd5kmud1+AfgXhShyR1x39I4w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796152707;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=9L/siGQaeT5Xaih5QD6H5VABE0sDzkYlbnSCoXnJ+3A=;
	b=GMHJQOsVq4kEwfaUHsEUzaRmEE5aGUoo1WuWTuChbmg+l9nXg9jJ1P8ThH1ewyJiZKyk
	 0Vtv/QPFa343wYVkpJJtMzom4TH28i4UG9M8G5z7qKZx9Uttic6eXYiqzlRsWihL4eg3F
	 7Bn8Yjpzt3w5llF1Q1+Yu3xQIsl6ENxujbN6kngWiJ6fxhV77qv2ur8ZtzRoRasUghcay
	 v1SUY8TS45K3UyPGkLcSd50/ZzOyjTNSUPkuUBJ8mmEWMVD7UPDaIWBr3WTlVjsrf4UZd
	 5mcsI+Sbpyl75lPy5yNQ/8BvmaZj0xxToaBJvR7bQ4+yxYPCXSNWpnUsw6dZgi1TkJQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RA02QA3n;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.179
Received: from mail-vk1-f179.google.com (mail-vk1-f179.google.com [209.85.221.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41FFD606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 19:18:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41FFD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RA02QA3n
Received: by mail-vk1-f179.google.com with SMTP id 71dfb90a1353d-5ee1e4e3abcso4398565e0c.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 11:18:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796152706; cv=none;
        d=google.com; s=arc-20260327;
        b=W7pK/E2WVDcU6vmHBt836TFxPDXHrhKCWmx8R/AS8ZECRchV4smbCXu/zusSg0adXz
         NSPmAsLDSo4B6CkTSu+8ugq2zvQsmhl5o+hrgegIcLcatgsTVBYkF9TwyflR4kHHdJHs
         j9KJmH7f7PHU6LCKreYgA1byW4feCyFnBj3Mhkb9WOkNGAGJszMW1EDAkzXm6tCodkLg
         B4+Ql9I9DBeosUSJIQMDb7fi8Fzi14eBemWdB9j/CyfQX2bWz1Dua0UhrDuMJ17GF8LU
         c9T0xpLY1CGswpCy/z/zNrGNTxDaYRO9Xrz9j/MlZWXqA5w2GT7hD13sZ5Rr46+cd3C7
         ShgA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9L/siGQaeT5Xaih5QD6H5VABE0sDzkYlbnSCoXnJ+3A=;
        fh=GlzjlcA2/6b4jom5Ce8WE6kSWJOmddS3spQXvTb9FMg=;
        b=lV+3tDHkEXUKFq0U5WYMvGdFqKQd3IveZ2Azlg9HM6wR7GdX4s5aOe7WdN1OCclVRo
         tAR4P2thkAxNpF+p/SfvUfsu2ADDOTFObIxMgD84QZaLMzciVfp2A8EyGYP32/TTsK8W
         9aL3oWXnpb2d9bex5vrx4LdeTN1zewHmrZQ2kVZ9JeJjyeMT3UIVUPSQyww5TOe9370p
         S90x92WRkrqOhad4yBh+EzDoH2H8frele1DeHoi2E0C6wY3RR+li7fbJ0hVX3LkbIi2K
         SZbYk5FWguIP6vxqfPaFsugkiBhGOnKio6rMxTvajNEvJKfoAZa/5QRGPCyadQ252sf9
         a5kA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796152706; x=1796757506; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9L/siGQaeT5Xaih5QD6H5VABE0sDzkYlbnSCoXnJ+3A=;
        b=RA02QA3nKwSIPhk0akC8dKf2dN1nBMkuq4SxvM0NvvKDBzVvByEAH3gF6h17l4kafW
         6iV8UsI8AZiDD6eYyjGf6DKcP+jy3wN0J4SeQBmyzk7NzyLlKeoprvMvGxzTUDC8S/c7
         VynaVYAWRO63Hm/LYMEgiScYA8XDgrWfBD2YfN4JHGAh9HROEfjcGqdyRfONjxzKDV+E
         /nOXn/Plw2j/gm1XSOIKOLEJQYxQFcxUb0bz8iX8A5VIknEIJFgKjrHLMk8piT7LXf6O
         ZtB2MtS4pVWLDnm7cx2Put6m45HiR0eZ7vil1GyhkOwyqDgPxGiYmQU2jGVGiNnvdmGQ
         Avyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796152706; x=1796757506;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9L/siGQaeT5Xaih5QD6H5VABE0sDzkYlbnSCoXnJ+3A=;
        b=NtM9YWTigvGhA9ZTPWmtkaUhcaPNUkLw1ROBfLrlzSE4Qdi9kbSE+fQFlM69GZwyxB
         /foS0WVjsOHSX6rqQTbPLioMKFngk128vLm80agf7aCJxd0hO8D0kIWFB9L7pDkTcfSq
         LT74lF05M2Hog9Wd5/UVzdBsnJHzIVQ+rFzwhdRNXNSRLzJCRh6S60IZc7/aifKu/RAS
         9prFKGcq41t4DVJftkUKxNxXAGaq3L0clRwBQ1JsMfvzuY4OcfqcXgzimpDW/oz7d+47
         7yUhbDaj7NtdHsLsJ3SuENjw61MdiqHsqrgjvq6nz5WwqsfKU+nz/3cTMk3ewbosfS2P
         X+ZQ==
X-Forwarded-Encrypted: i=1; AL+hErHen6usFmBwTylWJ88GjyMmg1MlVJZJO+CnDlfkX1JoTN+n5ZCxb/dFiFLC/mU7rxBqvvNS9y3CJ6rDUuM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8pOFxoiENmdiL63nWItx+1ouSg0XHCwYNSAsXn8xZsA9mf8+3R
	YhJm4ubR1IWgUkUnr/ZDWssoAosYTq1rCW/mu2hzY6zIm1H8rtV93UluG1sV9+TJti1HSaoCLfw
	TzLt+1zkXOzse9QYAjOZ1TVyTS0CBEEvlBQ==
X-Gm-Gg: AZFdTZeayHmu2OjQzPyEUfnMskLHwrbQqPQuTnVa5jEXlU3mXiZ31L7m0mtij8k5sHK
	0QeAmEqOLcBKfu142FjYZ9a7v5mX1Zz8mgW782QjF4XnLH2GFE71H5C1aorEY1elw5P66s4M8lF
	iocNSj74y+OZo6VacAhnjd3iIosVyrSGWsz4y949vmN5s3aFJpAGHIOgxJWoXSaoR1TPDNFvRm4
	4swXb/STHtw3NxaPTiqiMT4ulRzOXHQ3oGeBdtJAoKriEKFNd2i9Ka8uieS4wdi9OfFC6aUfbke
	4rBHHoX5HgoeWAiELIY491W5ySR+5M1070mqkaxQhrW+F1zkW+Tu/LbBA+lEzx9YgdVSoe8SFZT
	I7rUfejwKUezYVXffpyfV/NIyUwEuGIG1cp14
X-Received: by 2002:a05:6122:8b83:b0:5ee:28b4:915 with SMTP id
 71dfb90a1353d-5ee8af6044fmr25576450e0c.19.1796152706296; Tue, 01 Dec 2026
 11:18:26 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261128001825.38905-1-rzn.tom@gmail.com> <DN6FH90QBQNL.3TQOK2LID5S8D@gmail.com>
 <DN932NX9YHGW.1S2WTU00TNYIV@gmail.com>
In-Reply-To: <DN932NX9YHGW.1S2WTU00TNYIV@gmail.com>
From: Tom Roozen <rzn.tom@gmail.com>
Date: Tue, 1 Dec 2026 20:18:15 +0100
X-Gm-Features: Aa3M54qC2384MjtS6PPiL-1nwiUWRZHZKAwt7H6KZbWT6jCSFePLIg20zu_gj50
Message-ID: <CAO0pjS-_P+0gPviSSHb1bNnuE618jPa+OH_e+VqfxZrsG7wf5Q@mail.gmail.com>
Subject: Re: [BUG] bpf: hard lockup with ringbuf used from NMI and
 sched_switch on hpet clocksource
To: Kumar Kartikeya Dwivedi <memxor@gmail.com>
Cc: Alexei Starovoitov <ast@kernel.org>, Andrii Nakryiko <andrii@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
	x86@kernel.org, bpf@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 4:41=E2=80=AFAM Kumar Kartikeya Dwivedi <memxor@gmai=
l.com> wrote:
> Tom, could you try the patch below? It's not supposed to the final thing
> intended for submission, but to double check whether it fixes the deadloc=
k you
> are currently seeing.

Hi Kumar,

Tested it (on v7.4-rc4) and it indeed fixes the deadlock.

Thanks,
Tom Roozen
