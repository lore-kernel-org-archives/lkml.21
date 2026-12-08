Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796736146;
	b=lRISyFErV1fYpjpJGbRj7gfFZUMYbPmi6lS7zO8Gov3eLNQ/W0uVxtbo/wqftP5Vv+tY
	 ECN4yXDlnBY3uTj1Jw5RIYzt1pCVIHUvwCAiwA+kZ90ZK5aEdUn2zyJ5jZyIEyMSbXt8B
	 PAhG5bzzV+FYm3cU0Tn1paJxrtlcUF+MOBzeG3Ta5RwwfUudDbeGVrk8NtdQ5z4BARZMh
	 GGcd+8aRj+TIROrEo2J2k1hAp2UndBXF8bUehy8b64bj9GtEsyfsVNEGV+zyMxVeznymM
	 J5Tmyo19lOEMiboPyKkfaZej79Z/Q4BI9jjjN+2gnz6beheygXoW6yo6imOnPA9pw9g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796736146;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=NylVbw21xptfHlkNkIvwh4SBllOVgnlJSYPTsBFK0Wo=;
	b=fFMT6LqtT5yv8tEmC+Lf0QHSMX8n/boe8aNFykKft1DKaLHYRnDN3ChJp66UcO2I0XmW
	 a02Tj2OlPc+CRfnJq1fC4pTMIXEmIfayWAJuUhpWr6ayIKoA52WlXya6+V4tPC1YiLkUX
	 6ZJrP5SvX9PAxUKQzkwtoU6tqu28sIpoqohdsOChBKkit/IlRRNXr/M97w3YA66ziNgvL
	 QwM/Dii9MCtK8nayAGDwTihK57+kQ2+Pr9ba3nHSHFC5ti5E91mbsjzK+KJ6Fcygu1laO
	 x3xS5bs1qK+AFLe7iopHfdRdHAXsOzaXmlzk1UOt8qZxOHMmHEKmb+slao3NrWyOJbA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pi5RwHUH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 076E1606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 13:22:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 076E1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pi5RwHUH
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-492f0a1b685so3737521f8f.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 05:22:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796736144; cv=none;
        d=google.com; s=arc-20260327;
        b=D1gAsgtwlsNEVaicOsYV7jRC98IlduoMop1vI2nlfEi/egn/6+MGSDtGZYXeYA5I55
         fiZAKIYUHXTO9y8pr7w+56tIq/ENyXaZuo3/YJ2x0WUDqMBwcFRAfRm1AofZamqzHvJN
         45kleQ7Ab3MnK9QFyKUFgYJFVJv6V5sTY4ypVqcL0RZPyqy2+T20IShVPfsClAkiqDHc
         kMN/RaRvg6ndv4tqov0KgG8BcUtGGtUzJUpNhVsCiLWNR4cumgD7Od4YbRm2NSY7vuV3
         nqcwPbkuB7hmFs+mM/1YX0Wfyl550pjoHEDs5fm5WOCiYa1KkCAGUvUwzalTfpe9LDEd
         4msA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=NylVbw21xptfHlkNkIvwh4SBllOVgnlJSYPTsBFK0Wo=;
        fh=cDxlRMvc62tgqat6hw3yoyNc88UOETKSeqzzqV4DhgY=;
        b=XtDCsfL1q+KGPNFXjl/TfuwEHZATSPPUkDaxuD3bT9bUygO3BXlW875xZ38q7y+Puv
         0K1W8WZCRLEyvaA0cVkbV1vrUtJq3MYOUWplY+XrEpDstGGrBgj7wqyODH03lLjAcvg2
         8MLoNtX7KzBfp5gqhxwkYB/AVQWnFuVjcl8wZYcc5ea/+OCXYnJnpnZEvfN69AtmHfxR
         JZ0Jm8QFX+MeybDYHSmNIzZe6vfqQ3SBNGddrMFg4xLddNJFGytB7upJjtkI+KOExAUH
         fAfGXNW04d+DiL0ySOnSrnHLWSAwLbkw7IHJBzdubMyCpItyHp1+cMNXUQ7CmurTAIP3
         zAfg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796736144; x=1797340944; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NylVbw21xptfHlkNkIvwh4SBllOVgnlJSYPTsBFK0Wo=;
        b=Pi5RwHUHLnYSd6tlYQ8qD1j5at77M/peryUM1TbMit+m4Pffve3BS77pDB6Q7KZvIe
         tW8znSC4SnAq3oSsqI1gFYjiehi9MwB+bPpVsGtVGY4BOtrNMUDd4TJ/Vl8reMdAS5vV
         oQqPuWZ7RS9eeQRx1VtGW/6J+jzJRhlzPZetbc+w5U85c+bXCanB1KWrlTzYMId5d4/+
         vxPk31Ay8P7VlnYKCaSOLpMiHpPWelprf3YRPOsRkKrFyBksAby5mxEM+gEh7INc0xnU
         HM5/KO9+O5lKxYIk8qzN56OAyY3T0bNT+Qpre/SGVwPC6Scn+By7d8yKBIy81LqAVKM9
         1iRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796736144; x=1797340944;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NylVbw21xptfHlkNkIvwh4SBllOVgnlJSYPTsBFK0Wo=;
        b=UAJqqmIiupPfp8lRUTTgeXnGJIaVfeT2MQfk+9gtWlgzWfJSQXlKD7KsMKjYse0ZJr
         5Lwtu0wvx5WTOd9dNb8BQxUdn2SJCSTjqhNQOzVaS3ocJ+4C8WixvGRgOe0YdZlP8oNg
         D1MV61hl5czakZs8pAMpDJ6QU5GES8GaNF6vRW/VADKlARs+bH7AGr9b9Q6unsIdwf7R
         Nu+wV0L3pSUPo/3tH3uwXxn87rWftmQLY+ZisS3zeqZ+giNxfQ6eRgIbEUighnVvh9sw
         HR/rFd4CsG7ssAg6NwSxn62zTSotlWxlyWEh0kbPNZPLTAs//vxa0fEhRN+u9FtrnhTs
         CmCw==
X-Forwarded-Encrypted: i=1; AL+hErELIJ8VnVbj8vMboZTl7ej1zWKv3mdW+C7+4lI+edFzq1GtYZXDoSUdK2KU7gM2efOVrKhiS/nseLFhnTo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEjFbfwWpl/HoUYgzXZdNPkJfoee9F2vC1tN58trPoCCZxZcxjb
	1kTp7pTbjRVtY3EgfsUu/qnpqPsJeKz+fbwLIItDn0UGmJWgSvkYLWyzH4dJEKhBRJk9H8YBT9u
	QxvOQagGIXtdKCoAl4aJ003CqDlFRm8Y=
X-Gm-Gg: AZFdTZfFqMJemsEcMAn9KHxyChBa5UQGvUkLEeLruyLcqe0KnSiYtqjddxVZCu0j97Q
	OOZlPsgmNTp31SZRDlgbEIJK9UBYXUJpv4ZUQNYvPaDJfPFaNoYLIm4V7YNSEOOXdy7396VPCWg
	XIldRkNFRpEoobh911B2BTIP0UfCZZvjCq/TdH8o/6/Zy+bUmMRINs8gDCjZrE8JzAe5RvhN0CU
	ug2qgFjSn9kl3Y1n4TnZZ734l/V/arjHl4xRqK/iJpOZFuGy+vDDeyenUBRrVadPa5Od8GiEyb9
	NNVaV9fAo3lcNe2sWD0DilTQxW2EJpLilPCy0GsEz6vDP2J0nYtOdWk88Ipag0oBRTqTL1Zsb2c
	vXBjD8o9dFmqkdPQcrpnQ2gOu3OcxB7DSh02cJ8ZpLRo3nUJIHlTYl0SwEtM=
X-Received: by 2002:a5d:5e89:0:b0:4a7:b8ab:df75 with SMTP id
 ffacd0b85a97d-4d1ebca08f3mr26499228f8f.44.1796736144085; Tue, 08 Dec 2026
 05:22:24 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260910105359.12915-1-syedtayyabfarooq08@gmail.com>
 <CAKD4hN7z8Mf-EXJ9DUhDuxzbbEWShGM1aSQ2=5SQ=8F1wfVprw@mail.gmail.com>
 <2026112020-reviving-pretense-0353@gregkh> <CAKD4hN7AhdD9qC9-7_w-0Xqv84kR33dtPF8yq+8NocjwNVyNjw@mail.gmail.com>
In-Reply-To: <CAKD4hN7AhdD9qC9-7_w-0Xqv84kR33dtPF8yq+8NocjwNVyNjw@mail.gmail.com>
From: Syed Tayyab Farooq <syedtayyabfarooq08@gmail.com>
Date: Tue, 8 Dec 2026 18:22:11 +0500
X-Gm-Features: Aa3M54oS9R2EMCJzwDcZQYzkmXppYcXWl8xMGAfAYiGeBJddb4ejmL8QFEr7tMg
Message-ID: <CAKD4hN7fZqB+D+fa7eD76ebMGnT39=CkAy+dyMjrbmvwTDsWsw@mail.gmail.com>
Subject: Re: [PATCH v2] usb: gadget: u_serial: fix use-after-free between tty
 open/close and gserial_free_line
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: "open list:USB SUBSYSTEM" <linux-usb@vger.kernel.org>, open list <linux-kernel@vger.kernel.org>, 
	syzbot+fe63e4d633540f230624@syzkaller.appspotmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

Ping on this=E2=80=94did you get a chance to look over my comments on the
sashiko.dev reviews?

Thanks,
Tayyab

On Mon, Nov 23, 2026 at 5:53=E2=80=AFPM Syed Tayyab Farooq
<syedtayyabfarooq08@gmail.com> wrote:
>
> Hi,
>
> I have gone through the concerns. Both points look valid, but I believe b=
oth are
> pre-existing and independent of the lifetime bug this patch fixes, so I
> would prefer to handle them in follow-ups to keep this fix minimal.
>
> > If a concurrent USB disconnect triggers gserial_disconnect() while the
> > lock is dropped [in gs_open()], it will see port->port.count =3D=3D 0 a=
nd
> > call kfifo_free().
>
> Agreed, this race exists today. gs_open() drops port_lock around
> kfifo_alloc(), and ports[].lock only serializes openers against each
> other, so gserial_disconnect() can free a kfifo that is half-allocated.
> From my reading of __kfifo_alloc()/__kfifo_free() the likely result is a
> NULL data pointer with a non-zero mask (NULL dereference on a later
> write) or a leaked buffer, rather than a write into freed memory, but
> either way it is a real bug. This patch does not touch that code path.
> A possible fix is to free the kfifo from the port destructor instead of
> gserial_disconnect(), or to allocate into a local kfifo and install it
> under port_lock. I can send that separately.
>
> > Could this wait_event() block the caller (configfs rmdir)
> > indefinitely if a userspace process keeps the TTY device open?
>
> Yes, that behaviour is pre-existing. The wait was what kept the port
> from being freed while a tty was open. With the port now refcounted via
> tty_port_get()/tty_port_put(), I agree the wait is likely redundant.
> Removing it changes rmdir semantics (rmdir would succeed while a tty is
> still open), so I would rather do that as a separate patch where that
> change can be reviewed on its own.
>
> Please let me know if you would prefer either of these folded into this
> patch instead.
>
> Best Regards,
> Tayyab
>
> On Fri, Nov 20, 2026 at 6:55=E2=80=AFPM Greg Kroah-Hartman
> <gregkh@linuxfoundation.org> wrote:
> >
> > On Tue, Oct 20, 2026 at 05:41:33PM +0500, Syed Tayyab Farooq wrote:
> > > Hi,
> > >
> > > syzbot has tested this against the reported issue, and the test passe=
d
> > > successfully.
> >
> > Yes, but the reviews for it are not ok:
> >         https://sashiko.dev/#/patchset/20260910105359.12915-1-syedtayya=
bfarooq08@gmail.com
> >
