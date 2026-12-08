Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796761529;
	b=zSJbPKmV00iL22fBGTxkCOt4nTWt+vQsBGFtVhzwuqKzZJbhDb/vIvWpBtAipvmrRbsj
	 IhndfAjc0PlnMDpk5avhyQm1fI8T1XPBVXKGEJ4PeMu2YiOCIf8uyaeVPGDZQNLojosqe
	 jsyOB7FgEd6hwXNn62HvXfNh8YC3OglQIu0Cdfzt4O2eB3jrJHK9YWywEutetXnUiyLpJ
	 gaolYtqqGEdQADJzJHxGwF8B/pNGHJPKTAlaJBmVwNTbVgKBPe5Z6ztoyw9ba1NEUHFFP
	 /CMLY7ffFD0Y+ReP2aLfFro3nY/kFMNNKyQC3dj61QkvO/tVAycblNBGKxlMWoXALJQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796761529;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=58nNd21tudChxwn2VU1oVdMjKIwhNg+1rSk8d9w6QrE=;
	b=klkiOG1nPWA4yM43UyeXqw5wjlLL1VYwdOV1kbMCi3skAcn8Z72fbgYWrencVafc0SoM
	 grtzc2KAYu5Tlvq5RWEHSc/QeZQHCZ4/Nm3pEIExgYnca6HBpUwvXhLu96T4yDo1bPkbt
	 AWWZot6F6h3AJuGnrrv57rXuJ1pYjAvxuQKM/RJQZwMO3PKMdZTx67HGjvhK7iEHnjSzk
	 sM32SqrMdc+ouHp1rhCDZB+o9SvZH5+jN1WuY4cPXLvgLdpuuE7JrRUDZkMt8o0GH0LrB
	 dCxBcgzFKGbpdKYX2tT4fMSqV+FO43Ui3KNpwa8rdeapSUErL4HcrUrepIX9famUuaA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="uOc/GdZb";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F1E7606A333
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 20:25:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F1E7606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uOc/GdZb
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b4d26094beso2716197b3.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 12:25:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796761528; cv=none;
        d=google.com; s=arc-20260327;
        b=auwt9CZRQ3WABT3eUkBByTOg85vgwAC7fex/oc+IRZx3wsvpAPSokY3UZ9QdUCqVnF
         bY6jLdN3YEEan1R5l9vKVmch1tqXJm0uiX6NBfu5gkj9H6ZV4PJ55BfA/c6avp0lwzBn
         1R5Rnw3is9WhjZU4NKhdbAhg8RZ7SKlbkXT8WfJknlYh8Z8UO8JyXDwK0D3pTX+ectMr
         T9BtokUUJgrgCi2DH1Wmigptxia+GJWYmyhnSLvXrrJ1bt7wXbULi8D5tTHLB08IUx1d
         m2hzrm4myqr0IYh8X2yRRJ+yqbf/TuNsCHJA9jUhhoRgUOuC+sjq4Ccwx1mQ3sA7d6Qa
         qTGg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=58nNd21tudChxwn2VU1oVdMjKIwhNg+1rSk8d9w6QrE=;
        fh=w6D+136tW4qbEBLEjd4oIStDgnLn792Cq73nBjDPKb8=;
        b=oDc22c1mmMk6GGeY23qAjJNicuKJEF13546ZNeA1u9Xx7fdKjXk7cUw9BP1ChzlFW9
         MaFm0fPjVlyY/knj7Kz1OfRyxZAAtIZzY0VholScQw9eN3ybB452TQ1TVXuXWMPIwAp/
         cEPnDbK9C8YDCuaykWWHNcGC1DlHvE/W+GvI2aqJeNAExg/YYb4/A4483Sb5Sv+eO3R2
         HbpMPH9ZKtatSeXL3NiDWxRmxdZMzdLUXyVaFMnk6vHj6zqhhF6qg3ZbklhLwlkhyXCA
         xxcWCX5u+rzYlSl0waYUe9RRHTjilRtwGUgjidYSa1PcplkjFApf6tk3r1NvfBVH07Bv
         P1Ew==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796761528; x=1797366328; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=58nNd21tudChxwn2VU1oVdMjKIwhNg+1rSk8d9w6QrE=;
        b=uOc/GdZbCc2YtB5aga+t/XpgiPbWNKSGmNYLLo7pJTaK4VJ1wCfAG+U9BJtQyBbXFm
         QfJgJ2f8ahvy6a8sWpkURx3oMJX3/X1VyyWRGWqI+qwK+Yh98z6Q0Ab0cfQ4uX0PcU1x
         POltacMNkpE+BJ4FWGqaUoi4lOcrivhi7ohHV41Q4BIWz1uyIrw6tAQD9hE2qEPE2JZ1
         iwPyZb7WRqLKrsdDmqrJRRV1FpmH8rEK4d5finl1eZHBLj75QDwlXJKkskytHonQL2M7
         TYmmB2MbhjGPtTlfzHv3DuyPzmMZzwwPrbDxKtY7QA3RpcrBzDlJCa0gMHDbd6Clq351
         YPVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796761528; x=1797366328;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=58nNd21tudChxwn2VU1oVdMjKIwhNg+1rSk8d9w6QrE=;
        b=aL46+dekYFhGIuMitRvJEv499y3f3YWEnDTuKvXpzCG86G+S5JDABp+QRrS8hMXQMR
         yYn8b0vsEfjinj5s2VJXhUVqk45g1yGKvgc048Os1UrTQKSbXdJDO5g380l4G2hgZ84s
         LqwhadI7O5GQ9Rs5pJO7neZgDx6vsXf1SPM3G2ORjWMkZADW0wjCVy1TnI3yK0X01yCN
         bbuy5v5ywLqvcN+u9id+Q2hJdAJyie1bZVnHfm4LQvFKaxawMatKHPvNKuR81LlmoNbW
         OQbSNfMTbFQ/E0bwAhhNYJtAxE7aiyYnCuKGNhWtHya009WKYloa5/cpJmtUgywwsS4S
         9Hog==
X-Forwarded-Encrypted: i=1; AL+hErE2M+iPiNJTgQWZVFVEB1sE3A5XHA+wU5jwjjKc7ckdeE3Lz0btYNZkd4eYYF2qirhpnCwA1QREqbpfgpg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGbdb8wGzoSDfb6h66sfuALuz30oFY/C0E/ZB5U4czvPH70B2rA
	GCGVueEElqAYTJII00/jJL7IgaFUkihJDTw9riCilNHDi4IAYnS+te0i3jNK6E2hMOZEo8QPx2Y
	9b1M/X9ghryQ10vIA9RPujixLqt3WW1I=
X-Gm-Gg: AZFdTZfCLOQjumf3Z+k1AWG9gOreUMg/E3JfcnpHDO4PVNwRVVoixBhvDxQoeX4dMMd
	6NEmc2Rtsdr5986ZQzMhLxoNRUP+EiHAzuPfAMTV6ysBsGwifuFYHi38TU/20zJLqmX6HafvZV8
	iEeWrSpZ8L9EvPN68tvBRXeiPZZE3XKhUJsWJJvyJuZA1fszazm/7+VtuTThJ+m1GDnhSaujTJo
	XMCllevVKi/hDbcDwtjawwKzCDYLaw593BSacU4mhxjbWq8hoBmoVgeAr24sHu+aEf39uiig89u
	ZPzNFZo5yupuH6ydLbT+PYVAgymDW9uGpeJubl19XbcTRCsAd03RAwg15BsdEcCHHjFsgYpOxH/
	1al7mw82NqEOQ1+dEiAEyJhi/o6AQjtSAxJtA0VZ6fCq3tCfMz5fcNqjfqf/bFlklfxN7LkZL0P
	Oh9JxjpOQp1fLI+tSfhqp8VCjFxJJ8ayJd4FlKFPrkWAj16gftKi5rlyuI
X-Received: by 2002:a05:690c:6e87:b0:8b4:cba5:fd6d with SMTP id
 00721157ae682-8b735b9f8efmr1735337b3.66.1796761528100; Tue, 08 Dec 2026
 12:25:28 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208114537.148960-1-dev@deq.rocks> <CABBYNZKeaFbpbnMER7DhwRLEk3sAJ-7bME86JHPhtuZrEh19eQ@mail.gmail.com>
 <AD0424DA-599B-4B64-9A8E-058CB009E37B@deq.rocks> <CABBYNZK_8iKesVQ5ZdxYigOKVLiL2yaRq2GeOL+P0n1vwka=kQ@mail.gmail.com>
 <20261208210552.5c93cb2e@kait2en-mbp15-1>
In-Reply-To: <20261208210552.5c93cb2e@kait2en-mbp15-1>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Tue, 8 Dec 2026 15:25:15 -0500
X-Gm-Features: Aa3M54oq3ttWCWqQtLvyXpY2YMY-Sgx4SagtO2_vhUkYZExtuxAioRUZeD3FZIA
Message-ID: <CABBYNZLg0WUGeZ_XRqq5pMWRZ-JRQ10wx9+NY8J+VrN6yan=JQ@mail.gmail.com>
Subject: Re: [PATCH v4 0/3] Bluetooth: hci_bcm4377: resume after ACPI S3 and ASPM
To: =?UTF-8?Q?Andr=C3=A9_Eikmeyer?= <dev@deq.rocks>
Cc: sven@kernel.org, marcel@holtmann.org, j@jannau.net, neal@gompa.dev, 
	asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Raymond Berger <ray.berger@archive.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Andr=C3=A9,

On Tue, Dec 8, 2026 at 3:05=E2=80=AFPM Andr=C3=A9 Eikmeyer <dev@deq.rocks> =
wrote:
>
> On Tue, 8 Dec 2026 11:39:34 -0500
> Luiz Augusto von Dentz <luiz.dentz@gmail.com> wrote:
>
> > Also, typically I only agree
> > to ignore low-severity issues; you must try to clear everything else
> > with Sashiko.
>
> I understand and respect your opinion on this. But at this point I am
> out, because that would add around 200-250 lines of code and comments
> for actually rather simple fixes. V4 only exists because Raymond's
> clanker found something that doesnt happen on my 9,1 but on his 9,1 for
> reasons unknown (Omarchy/modified kernel?). Now Sachiko found something
> in this possibly unneccessary fix and we are already at v4. I feel a bit
> like a ping-pong ball between AIs. What they say may all be correct,
> but it isn't the fun it should be. I mean Linus could be my younger
> brother.
> Oh well...I will leave this to others and touch grass instead.

Well if those 200-250 lines would prevent another vulnerability report
I would take it. And yes, I totally agree it is no longer 'fun' to
submit contributions and deal with a ton of corner cases that only
occur on a full moon of a Friday the 13th, but that is the world we
live in. Don't get me started on having rounds over rounds of review
to get through even simple fixes and I have to read all of them, but
in my experience 90+% is accurate so I can't let it pass as if it
never happened.

--=20
Luiz Augusto von Dentz
