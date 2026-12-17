Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797482258;
	b=zqgMEdp4U9d5U1MWZG3Finhxvhy6FVV4CrXClHNrL+ZY7ZoCzxDZe313NTcj7pI1H/65
	 0DM8otLTwpiT/mTIq33NrPm+bU7gLsozRZQQEETItOhdF5Lf8p7A0qSTO5o7rHu/Ce2dd
	 uReDiUjR7X3Bg68rV5NwRytZ1aIqRovbtAwLf2MBKfpvzfUc8f8LqF9LqtATPUyTOKPa5
	 JP7F9VXUytgeWM3xsD7Q5+8Qe2n3zsLtbe89uJS5Ffae5Knmcrmh8vZ/XK5e107oykRxG
	 FGgUb88twdSZ5TVhxlZhaexRFnpDtCiOgdxmz9pzPVxqWwYrGVo2LIHgdVQ+E0ZWzAA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797482258;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=pahvFilzUf4osZX8ofB7GRVH/Qj4C3yfQnK4hoU8fEw=;
	b=Fn2cXfJ99UiZeF0YRuK67Kv0rtkqXKx3VwCm21wr0AjXx9xLkaIOAD6CRXKY2P0cpFHF
	 OWyU4a91Lf4/Yh8cxFsHut1iHVRLmqpwOOastSLur9/fMg/NkxiW8KHUc0iS6wzC3XUpl
	 spOXWrv7MMdKopuj3avOMXCxFlALn8WnUle62gA8tZpo5tl8ZAI8BziLycX83+RBX3GVv
	 v9DStlaARYxg0rMZvJ3Ug/V0lAQ2ik1gkchbKpB6X9JACMux96O10/rkz1r30JKo/CySV
	 0MrIAjeDn2EA++HCdnDWWBk4owUjqKRX/EuGqK65vE6LJf/lyloKrBMP0r++JLSh+kg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mHFiK7UB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99374606A322
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 04:37:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99374606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mHFiK7UB
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b7c4178744so3276707b3.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 20:37:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797482256; cv=none;
        d=google.com; s=arc-20260327;
        b=oXgoplii99MDPfG5ShkMJWbWOMHXUv+QivZmSn/VAkXwaeMZojmj3HaccRAoqAzTLZ
         wsVNlaspYhMjzvQtXMH+8LvFmxA7S/nhLFmoS39XltDAG+d5HRHwYE8TIo6TEJYRyu7x
         KFkeGkAua2OIRi3d75nnlE9JK5A2KF8jmuxm3T4duUbS25TpWEF70ii+PdPbb8/nSQuN
         N5uXNNE88bAg71yQ7DGMl2E6gC7NRM57+En8BF9KVY5gtHvMBHDMmkiHwEsPPU/5JGxU
         MQarImgs205SF1gW4GLxQTwEM503vzmb8ikS/G1OvEeZ7/ElUZogdhlTWSeaIiv/KLSo
         vOig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pahvFilzUf4osZX8ofB7GRVH/Qj4C3yfQnK4hoU8fEw=;
        fh=PU4CI8iA6SDT2P5TEkZJGqpzsmFgb+MvFB7CMnfg3KY=;
        b=FJzBBfDWGBeU46zizAeC6sb0CN050h3N/h3AstwuNw/rdwFsPxAZy7ixY/RgyoArq/
         bEu0Z0hQQLwjvgQ9kDA4zHz1Z8b2rliOW7had2XAV/Ijv6UwCZ0atu84oMza07q2JTkY
         xCogd8LBGi6cqxOaZ1opGChXGzpvVhce1x19YPV9FDpUK4r6zrQFpwr0VA8xOGq0sPdH
         vNZF5zHMjmifJHiD5cq7Merqw7IWzQLNLo/akkCy43pr6LuYVTS+Laza5ELxRa0OeDvP
         g8xG0gc6bA0U1lzlkharV6aQe9HGVlR8ouNMEqMiZsei1MFmzA44GODfORe5EZVq0Sib
         woDQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797482256; x=1798087056; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pahvFilzUf4osZX8ofB7GRVH/Qj4C3yfQnK4hoU8fEw=;
        b=mHFiK7UBvTsIMr11ySTMVUPi2iRP3sPGvddgd5L3gOAD9KUPBurbNuEuTv2zomQZpC
         YTbHFzVTB91oLGzB4TFYL8g74o/9SzAlWAyicTSB+zQ9zqK2tPe+aNjBODVh/UKjVbML
         hgzgL+QCehg8ou9QKRWXeXhEEZrzCiVR5M3nDXknUZS+gW5OWc+vSnxmTnw/408x2hfC
         SoxPC4s26bDnHWzgjPfcY3/fiUtLuqxmOsTn006s9mV6RQgNv5NCOhuKKsGGQjqSutX7
         c/geMSoIujb7k6Mtp7irr/yt81HrHuPIG6aLud5rIfDvl1FicSoSLTU/H0IQcQqoBKkf
         DKkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797482256; x=1798087056;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pahvFilzUf4osZX8ofB7GRVH/Qj4C3yfQnK4hoU8fEw=;
        b=lbK2HhRVvFU+DFVZEzpM1EnPy2fLfLM47NE4UozIsutT/qI4HPIhCC2V9L3Vmxy/Ic
         aQBi7pJvvC8q9ARu39Ubwrc/qDgYw9/CHNG9Hk2qCO+eqzx1BsixPcwMeMUwjYKwKLn4
         1OXGhgyOOxe8hW1rRpAgKwKMJdTZPKSr/ftixqzuoZGlLs26x7xYLVL7sh0WdEz+9XP4
         4cTEWLtLS0+d9gI+xjP6G35iuBfFSY5rWkdUhc6eJVdEMlTvRk/RMruLxHWNjQziv+Z9
         eoWkhpq0Ef7yEC5Gdx5OHiBGD5ePnPZqSXG0kkdcYx5m83ng5vA+mn2hAyqmtYETQWYp
         QzCQ==
X-Forwarded-Encrypted: i=1; AL+hErFoxr3ILJXppXlLBvAX6tLZJbbNHMsuVQ7c2TgWi+7JuJHtxDXIK5WFph47aUp7nDBOYATWrAtduYjLAEI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGYLU4kJKtkb1gMSoj/iChWtoD/0dwPktQRT/3jR9H5+mUSMQJm
	Eux/3U6nG/dD2kfsFW8ANfJoW/O9/+bbieim31QvtBymSwUZ9XSc4aXdscbdrgUN4D9PngEm3l2
	wpL+vLT/9Pn1RaoZjAm6Erv8AcRi30fc=
X-Gm-Gg: AZFdTZd3mxg50le7euk3nQZKPxoIYtpvH+LSbummM7lTf642EuxJmRNxVSbExp9+Hon
	F7EadMFSEnBxhqdpySgAxqsaePuxQ4nQQg3X4ZM/tD952nr3fyFmupHcZvUFRH7FmfR2tR14LoR
	rOrX9WrDMk/P8jikILjNVpgIo4EgG7A22hS8RA59ZfTX/4MUP4n/ejYhM+/8eKI+6ogLGoxmaig
	NO6hlcoRYxnCm86eGYP/xZP9Qndk0IMxtxuNqGlSVapufuF044gIcPzijHFAFjT5YAHeZNm+Lcm
	UFOGNBtxWkzBhtsrXscJAvb7lcfw2xtSdKtWvRlc28oK/iZaKtu7bw8QdAZA44cuHBSDVfWtF+6
	bJLxwU1cK/86xpJ4JNqcWvrBnSBZguVihZfK5no12wFNMJplIw1Nk8YSDEcNMxA64lCr56yjoZu
	Y+Z5BK
X-Received: by 2002:a05:690c:e087:b0:8b3:2e4f:6bfe with SMTP id
 00721157ae682-8b7d8a1c798mr1018797b3.70.1797482256631; Wed, 16 Dec 2026
 20:37:36 -0800 (PST)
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
In-Reply-To: <CADVnQy=D9n4z3CpU0GAVAyh8fQmUd_=+zR=Qr7LMnAXnAx7tuA@mail.gmail.com>
From: Jonathan Maxwell <jmaxwell37@gmail.com>
Date: Thu, 17 Dec 2026 15:37:00 +1100
X-Gm-Features: Aa3M54qUcFv13wHnL9HUwIkKfTtUE_C1Gooe1vix9-xGu-0urgAJ0WFAGPu7xbo
Message-ID: <CAGHK07CPCU=Y2-wTzG8p9AT2BVfvdo9UeSfpxyLRiJt4aVFJUw@mail.gmail.com>
Subject: Re: [PATCH net] tcp: fix tp->retrans_out leak after non-SACK undo
To: Neal Cardwell <ncardwell@google.com>
Cc: "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Kuniyuki Iwashima <kuniyu@google.com>, Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Jian Johnston <jian.johnston@gmail.com>, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 3:25=E2=80=AFPM Neal Cardwell <ncardwell@google.com=
> wrote:
>
> On Wed, Dec 16, 2026 at 10:47=E2=80=AFPM Jon Maxwell <jmaxwell37@gmail.co=
m> wrote:
> >
> > tcp_mark_skb_lost() only reconciles tp->retrans_out when the skb is
> > already marked TCPCB_LOST.  A spurious-RTO undo, however, clears
> > TCPCB_LOST on every skb in the retransmit queue
> > (tcp_undo_cwnd_reduction(), unmark_loss=3Dtrue) while leaving
> > TCPCB_SACKED_RETRANS set and the skb still accounted in
> > tp->retrans_out.
>

Hi Neal,

> Thanks for the report and patch!
>
> It seems bad to do an undo operation while there are retransmits out
> in the network. That's because, if some of those retransmits repair
> actual sequence holes, then that means there could be real packet loss
> that the connection never reacts to with congestion control. That's
> why tcp_try_undo_partial() checks for a non-zero tp->retrans_out and
> bails out if that's the case, rather than actually performing an undo.
>

That also explains why tp->retrans_stamp is not reset to 0 there.

> Do you have a sense of how the connections are performing an undo
> operation while there are retransmits out in the network? Do you
> happen to have traces or packetdrill tests for this case?
>

I don't have packet drill tests. Jian reproduced this by introducing a
partial ACK
and observed that tp->retrans_out leaked and then the connection got
a premature ETIMEDOUT on the next retransmission as tp->retrans_stamp
was stale. So the main outcome is the connection dies long before it should=
.

> I am busy with other stuff right now, but will ask an LLM to try to
> figure out what might be going on in your scenarios, and write a
> packetdrill repro test case.
>

Thanks please let us know if you find a better way to fix this?

> Thanks,
> neal

Regards

Jon
