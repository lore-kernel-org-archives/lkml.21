Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.120.83.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796138260;
	b=EaPdMaW/ecLf6T8bEp5e+pB6Y/jgFucByHmdwzr+dWkYBBktGns5PtoxX72S1HCUi7Q6
	 bbxo8/IWDxRNdARcyuef8yvQ3K7zp9pF5BPM2sTvX9UNW37BnjGh3vkacm6FqxEcoUagd
	 E27f3hD3i2zBMefy+F73rZitn2ajTm1eugMqSYSkpAGs53WyrjKfMmu1suXyeopwrMmLz
	 nZipd2m7tJFAmxiXjssWbNHUy37MH51i3PN9TYd+Z2hFl8uxEe+fZehm7q3zY/r0/c+Oq
	 iJu3Xno7f/4I03QvW0k4PEL9Kp8LgqcaKGygEqz8V19OANctM9VcaJdeHN6zRPhsn1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796138260;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding:X-Report-Abuse:
	 Feedback-ID:X-smtpcorp-track;
	bh=jIwpvxH2QguD6qZwIepNMrUbIBb3ki9fpuZNGL7AL+I=;
	b=Xm487i5oV3XQjLQh83daH+t+ECVvJ4caiXWPl8B/Y8QegKHlctQLw0QiIzMhGZGYIFEM
	 dj5KigGj5ukWHOQP9bXzW1jMkim8XVOrxWlXfXBmQE09L/OVyGKwOYDsBpJvQjv9+u7dQ
	 ruxg7C0pl1wE9Mzjxq1tZfGfZ8aPXIlHYfvRYwhMyc7+9AsKOlqY3oGrKrYejogOAcjDX
	 i3aq4VODToXNoP+klPuzrJ92Yzi6x8mdAMMYd/4NQJzJtvhOia4wFK21DUNVgWNAbGg4O
	 XAXcl45c7jYQbEsK0Cq2i0J1lq91KF1HJ0FKzPp69DJkw942LxpkVy54AYzGVa1yc/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=schn.dev;
	spf=pass smtp.mailfrom=em1293540.schn.dev;
	dkim=pass header.d=schn.dev header.i=@schn.dev header.a=rsa-sha256 header.s=s1293540 header.b=LN1D3DtY;
	arc=none smtp.remote-ip=158.120.83.102
Received: from a4i870.smtp2go.com (a4i870.smtp2go.com [158.120.83.102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D6BE606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 15:17:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D6BE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=schn.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=em1293540.schn.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=schn.dev header.i=@schn.dev header.a=rsa-sha256 header.s=s1293540 header.b=LN1D3DtY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=schn.dev;
 i=@schn.dev; q=dns/txt; s=s1293540; t=1796138252; h=from : subject :
 to : message-id : date : list-unsubscribe : list-unsubscribe-post;
 bh=jIwpvxH2QguD6qZwIepNMrUbIBb3ki9fpuZNGL7AL+I=;
 b=LN1D3DtYCCCjs0PzAD5tLmisBK1X9JP9ftm1XizAXoz49W2LevFUIc+86dgGhpwDRtHRd
 GRG4OU3Gh7MAVtVSjvrhrLNMpKCQAG0OdlDS+ZZ8o2XDOEaTSYJWGgL6PmiqZjwAnLNe9AL
 /qt5lsbJdkT5G6/vnMyWRqpzRUC9fDrXOIBT9xMG9Q8q/Nrj40d+uEs9XT8iRuW/UqJZwxL
 6JwoGrJ4eWI3tUOx2v+4yCFHX14+FPoDaMO9dFDGjjEgjEZprQi6RrBHBV3lxQZZe/2qSVs
 3m8M3cUX0422393jzQsEyH1u6MUn3nUiAzFfsL/AIYahudyeraoCgK8796YA==
Received: from [10.47.251.38] (helo=mail-pg1-f175.google.com)
	by smtpcorp.com with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128:X25519)
	(Exim 4.100.1)
	(envelope-from <sofia@schn.dev>)
	id 1xYPbm-4o5NDgriMH4-vvor
	for linux-kernel@vger.kernel.org;
	Tue, 01 Dec 2026 15:17:30 +0000
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-cdebab6fdb3so2722307a12.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 07:17:30 -0800 (PST)
X-Forwarded-Encrypted:
 i=1; AL+hErFdsvmbO5SlnA3hdwLh0G+x8FHaqkYOhyeBiQEDVlQhbvJ4unsUItKUe/NKlew6j41YbZw3jXnVZ+nFL0c=@vger.kernel.org
X-Gm-Message-State: APuU4Z9XgVEApPIcZQXS9wc38DCxYyDMDD8jAmRx26mnc4BsdXmKuhv5
	ix2eeQdZZ6di0UGVgXFJohoHUsZKR/QGItwoT1UpkKceWBYUc6iLkpha7AJo3T/1tInrPjzZbEk
	BWytcSPm/hagCgaLbb8JhzHCtyO8TMx8=
X-Received: by 2002:a17:90b:1d03:b0:3ab:7031:d962 with SMTP id
 98e67ed59e1d1-3b41caecd21mr36366012a91.41.1796138250374; Tue, 01 Dec 2026
 07:17:30 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260813155312.106584-1-me@idank.dev> <20260816104308.31972-1-me@idank.dev>
In-Reply-To: <20260816104308.31972-1-me@idank.dev>
From: Sofia Schneider <sofia@schn.dev>
Date: Tue, 1 Dec 2026 12:17:18 -0300
X-Gmail-Original-Message-ID: <CAMoDTWiXsrEs3QJs94idzxJfBp+q3qnK1QoWY0vJQJO5AGUafQ@mail.gmail.com>
X-Gm-Features: Aa3M54pN54d8qP2GQoEeA9dcO07UKHolieVYpbUZ_inAwC1n2dyWxkxHvO8CL-E
Message-ID: <CAMoDTWiXsrEs3QJs94idzxJfBp+q3qnK1QoWY0vJQJO5AGUafQ@mail.gmail.com>
Subject: Re: [PATCH v2] HID: hp: Add support for HyperX Cloud II Wireless
To: Idan Koblik <me@idank.dev>
Cc: linux-input@vger.kernel.org, linux-kernel@vger.kernel.org, 
	bentiss@kernel.org, jikos@kernel.org, jkosina@suse.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Report-Abuse: Please forward a copy of this message, including all headers, to <abuse-report@smtp2go.com>
Feedback-ID: 1293540m:1293540aeMqBQq:1293540sFFK2-wPTv
X-smtpcorp-track: n3zbO_b0QvnQ.2Vfsd6wAqwgR.MRf8bQkJoae

On Sun, Aug 16, 2026 at 7:43=E2=80=AFAM Idan Koblik <me@idank.dev> wrote:
>
> Add the device ID for HyperX cloud 2 wireless, which requires
> the same handling as the devices support by this driver.
>
> Tested with HyperX cloud 2 wireless.

Hi Idan,

Now that the base hid-hp driver (v6) has been applied to
hid.git#for-7.5/hp, could you please rebase this patch on top of that
branch (or hid/for-next once merged) and send a v3? The context in
drivers/hid/hid-hp.c and drivers/hid/hid-ids.h changed between v4 and
v6, so v2 won't apply cleanly as-is.

You can keep my Reviewed-by tag in v3.

Thanks,
Sofia
