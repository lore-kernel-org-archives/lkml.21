Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797530999;
	b=rxidje8H3IzW0BMSA3f8Fvh3Sy63rG5+SEy3fVjQzR5rqjm+wdOyQMQ9ZDASoO+ZFsp/
	 oJ93kb2YrqoCoUZ54MitkSyKOsQn5ExyNAyBwf55bpqyt/nYSqWl3T16h7Uodh9PoFvtk
	 VT0l3axJXTXK1HmB10jdCge5m5OHAAkax9HG+TNAjnH48FXhDNrVuz+r1nVN9U7aWW2p6
	 vydII0tnAkwMraIYkXl4paa03QiNhcpcIJjPS3yiRZDu43jXdTwcf4VRP0C2oIVfvshY8
	 SMBh6W0jgnCvW4n/6RV1NpdrhKzx6O6Zzuq7yhEgpn9OumShFd86D55G6c2I8LRiwZQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530999;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=fde0ZDsT0yWw9Esz/vvTcvUVKeOhVkKp2ADnJa50luI=;
	b=3NvcRQDDrq7cLaDeLUyuXma/JajRMV+XgV3rbS0SZnQpZAOgh6uO7QP9T359tK6vNGhZ
	 0s1XknfJJjIujWR0FWvk4zn9P5259wKUZQZZzFpM5h7t8V+xPZmLAXJLhyOHNeQl7nMsl
	 jpZVG27kt34Kqpu8z4xY2XXRibdaR+dlZYaw3iByBwhVTC7Dyb0VD/kWdUOQdPZ7CErvO
	 zD0RApxCopuY7fstcvgfcD41WfWql2achEhIK6Kjg4YWKhqfYKrlvWT0lQ5HUjmYj0T1i
	 pRgM4jOQSMAAi+W1R2n2UXJRAUqSF+oGzOTJQ525FPi2vMrQw+R0CwrxzRvgKnh/aMg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WtWhoQyB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C8C2606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:09:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C8C2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WtWhoQyB
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-54492d8a988so62921cf.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:09:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797530998; cv=none;
        d=google.com; s=arc-20260327;
        b=Kd/g4/o+h1b81HlHe4S0TINOg8yQ+K+FimunxwtJ3ZdLFW3O2F9NEmmqfQk6tjJw59
         jB/ZSDm41mOY5NeRX4b8bo6BeZmJMYCclZ0hjIKU51H6klF6nheGdkFDoIvUYGaPHtrL
         mJ9MKoXIM6qIfASC8bpmNSgRpntlahLcGMQrw2xU2RKAG0lqn9B7nPu/dKJ/f56JTNy5
         xdTwzEYVt68A4g+UNdolv6D0nd0IXF+PcFmo7hFseVWZev29PcN8XEgrX31wigYIyUP1
         d2Ln9m6rZFX0yLcyAIIp4CLfAcAAnGbh2vLH0T7lvzmDYxZgIbRsQYcDaj0TzcSUzYDB
         N0oQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=fde0ZDsT0yWw9Esz/vvTcvUVKeOhVkKp2ADnJa50luI=;
        fh=eoVbQtgCDx/HD+mj8h+rizGT2Uw4G7PMqi0h4ALPIJI=;
        b=Q+Kdq93Uoh8Soh/UxcKONdR42RaZZhJiwJ2lroy9npPZY+9RnhbWg7zyiA1qorlkxv
         ms1TVi53q5TDneHg9taElgzhOwtDpTvurohPcfofZXP0Q2mwMSMXzvN61pe8kkOToMKw
         cDeSNtCfETz/ggRy/UIN6ZcB7dcjPyod1HfofrnSIOAV1ZcU0zUYm85J1+Fzd+Vrza7M
         TybN7NGvHZoXZOmeFlbQi7hTvVw93xZm+OWOxJIsOd0CMaLxvWRjZtuU+jCrtN6uYjhv
         xQ72A7S63cBvWrhV+sTEcG+ImsTPr+QBu/n78ZQEsA9hROL9sf+PgZgaQQymdxZ3F0E4
         MzAQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797530998; x=1798135798; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fde0ZDsT0yWw9Esz/vvTcvUVKeOhVkKp2ADnJa50luI=;
        b=WtWhoQyBLtl97fQnMQOAzEPNPrWgxHDlkXk/9X7Ly7T13tFg2b93Go7Fpyu+2Vb0No
         6UzNb90Qz1e2cFFdjgOUINY7zoVGmY2agygnlTJuVFj+BIAAkhuUR133oxpj1x8yBow+
         8QEcVi1b1/wkfGl/cWktS6CzzHVVHGOLfJuZ19lzwkPr5U6ikFBfqzvaaD+Wk3HWWmzU
         Jdh2rs7FpbgWbkJ7/xnxm3yiniA6duyZul3bbFFzaSBMpF9yKEsDl5YJNKEO3VOKZYYG
         ZHSRpwFtQQMY/sCnkom9NBDhc9x3Jqk8qYe0LWMnZPVQ+4kTFR/7X8PgQVsHA8/Dlx3V
         ttSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797530998; x=1798135798;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fde0ZDsT0yWw9Esz/vvTcvUVKeOhVkKp2ADnJa50luI=;
        b=xE5VLYewC3DVt01g/wH5KH4KZKpWcb5VM2Pnl1b/nqx3ccjwbmoeAwBf2fwOXoeHq6
         wG/ney1dQuVIbbm/l9YCbDrCht4IMlM7IRAiiAdsHiHVi9WtFZrx+YU56dmuUyOEJemW
         e0+j/WIHfmbN5SUT5tUx3D/KACKG+4w4zZha4LCbgTDQ6LZU90QtTeMURsWSTKcpFfaK
         tKqiXR6oL9XThiCP4JzbXjFGrxPTh7cVU/RXDSTMeK4YQ0xZ5LXAdjIGf4aDcUOiKj2W
         KIlOX7xch2TVVaD28G9nZ75gJSNA0DUhWOR5Lm7/hOTCedpHZqTuk0RekQEOiVF9BMlq
         WMcQ==
X-Forwarded-Encrypted: i=1; AL+hErF80S8c6tPq+3tw926szUZLLlp97negr1I6p+tGH3DYFUdctvgc7n+vm/qgm6GAeSvY/jXZ0+YNbtIgwfk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFdAn8j+/rlzj88lO/2n1BFrImgdttbKvnJJEOeyj+XPro8sQeq
	SQY0SaOLSp1BWtY76/ojGA1f8QAbKqfR8FTd4nJzwv1ip+gmZh+J22gOB2bvbLFC2IMbJGq52/b
	MKo0T4faBFX+TGsn1kOVItJMdpjq9FmzWFfpk2M4s
X-Gm-Gg: AZFdTZcxwp/DAfy0rvKTGRA9c8pT8ekM9dQWBRiinW5p3a6MIkwlkjzFFUpFQg+LoPM
	76jgDZ0E7V235jzovRFptQK5p+s2oliSEuLvHxOL+j98xlHK5wHd3cQfNDCPZPhA7RElPa034Ij
	/4G174tu0RqgOcGvSj1D1bwtH+OcWgTEJxt32L+BuSQ/zbxMkchnHQ7/jybxDei7gwXwS034zLu
	yUODiyuchG+YLmZ+bLEqu5VanWaRDTS9xmQ4UZuDt/DHob+7N38PH8Wci+26TqCT6mAEBzSsgTk
	X0AbSeX74nXMekKaJDYb3UFSOEQSUO6y15t7fnFfLA0M6R8ztdfWm99yXtpLuRvTgoeWh3I4qbx
	XoSgKUYb0i5FR4LFeI4AUR0iFGKh5/MxH7J8xsMTNm53/H+C43Y5dZyh7miYK8ve2K2hfXfQr2H
	sLxTPtHC3PeKf8fZc/lI9VYrHrrBcJTLCAZg1Dfux7y9gOiFdcTDpD7e/YglLTN+Kd5nwDQg==
X-Received: by 2002:a05:622a:8441:10b0:55e:36e0:29e3 with SMTP id
 d75a77b69052e-5605abacaadmr1412351cf.20.1797530997732; Thu, 17 Dec 2026
 10:09:57 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217034734.253531-1-jmaxwell37@gmail.com> <CADVnQy=D9n4z3CpU0GAVAyh8fQmUd_=+zR=Qr7LMnAXnAx7tuA@mail.gmail.com>
 <CAGHK07CPCU=Y2-wTzG8p9AT2BVfvdo9UeSfpxyLRiJt4aVFJUw@mail.gmail.com>
In-Reply-To: <CAGHK07CPCU=Y2-wTzG8p9AT2BVfvdo9UeSfpxyLRiJt4aVFJUw@mail.gmail.com>
From: Neal Cardwell <ncardwell@google.com>
Date: Thu, 17 Dec 2026 13:09:40 -0500
X-Gm-Features: Aa3M54qFDzRJ24jZquZ0B-IcjqqpHfW4T3nB0Y_h_FEAB2Xg4En_LpBCYFmRjkY
Message-ID: <CADVnQy=sErgwaFYehXcvYHi_jLqh-kzR9hq-f+kSygiZ2zb20g@mail.gmail.com>
Subject: Re: [PATCH net] tcp: fix tp->retrans_out leak after non-SACK undo
To: Jonathan Maxwell <jmaxwell37@gmail.com>
Cc: "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Kuniyuki Iwashima <kuniyu@google.com>, Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Jian Johnston <jian.johnston@gmail.com>, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
	Yuchung Cheng <ycheng@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 11:37=E2=80=AFPM Jonathan Maxwell <jmaxwell37@gmail=
.com> wrote:
>
> On Thu, Dec 17, 2026 at 3:25=E2=80=AFPM Neal Cardwell <ncardwell@google.c=
om> wrote:
> >
> > On Wed, Dec 16, 2026 at 10:47=E2=80=AFPM Jon Maxwell <jmaxwell37@gmail.=
com> wrote:
> > >
> > > tcp_mark_skb_lost() only reconciles tp->retrans_out when the skb is
> > > already marked TCPCB_LOST.  A spurious-RTO undo, however, clears
> > > TCPCB_LOST on every skb in the retransmit queue
> > > (tcp_undo_cwnd_reduction(), unmark_loss=3Dtrue) while leaving
> > > TCPCB_SACKED_RETRANS set and the skb still accounted in
> > > tp->retrans_out.
> >
>
> Hi Neal,
>
> > Thanks for the report and patch!
> >
> > It seems bad to do an undo operation while there are retransmits out
> > in the network. That's because, if some of those retransmits repair
> > actual sequence holes, then that means there could be real packet loss
> > that the connection never reacts to with congestion control. That's
> > why tcp_try_undo_partial() checks for a non-zero tp->retrans_out and
> > bails out if that's the case, rather than actually performing an undo.
> >
>
> That also explains why tp->retrans_stamp is not reset to 0 there.
>
> > Do you have a sense of how the connections are performing an undo
> > operation while there are retransmits out in the network? Do you
> > happen to have traces or packetdrill tests for this case?
> >
>
> I don't have packet drill tests. Jian reproduced this by introducing a
> partial ACK
> and observed that tp->retrans_out leaked and then the connection got
> a premature ETIMEDOUT on the next retransmission as tp->retrans_stamp
> was stale. So the main outcome is the connection dies long before it shou=
ld.
>
> > I am busy with other stuff right now, but will ask an LLM to try to
> > figure out what might be going on in your scenarios, and write a
> > packetdrill repro test case.
> >
>
> Thanks please let us know if you find a better way to fix this?

Thanks again for finding this issue and sending the patch! Gemini
constructed several packetdrill reproducers for the bugs you
uncovered. The blast radius is quite wide: this problem affects SACK
and non-SACK connections, and impacts basically all undo mechanisms
except for the Eifel/timestamp undo of fast retransmit (which has
protections, as discussed above): it affects Eifel/timestamp undo of
RTO, DSACK undo, and F-RTO undo.

I am building a patch series with undo fixes, undo tests, a version of
your patch for catching and fixing the bad retransmit bookkeeping, and
some patches to add WARN_ONCE warnings to catch these kinds of cases.
I'm having Gemini review the series and run the tests. I'll send an
update when I have the results.

Thanks!
neal
