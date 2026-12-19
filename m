Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797704598;
	b=Ft9bi1gluFJljHq7Er9HmOXJfgx0CMVuwRVKlzqXL2IUExz8W81ZlXOR6O1m2qcsptjA
	 MA2MYgvUEmbZ4uwBmJr4bEZB0BhhTsYHiqZZLoVJ7WzeyJmdIHL2fV/CyS7cqk5HnneKA
	 78FCEScfSTRYEosvSUEj2nkq/6c0tJM4TmB4X5e++mdp6on3uNC9lU2iH6QuFb/iMCo2L
	 EIaIQ/RbnFE0NZ4tbU1YPGiUNa/7MQ2d4XK52ZLXr8O4Ke0sslydW7E3YNXHgKv6O6PzC
	 q0WJEzHQtPRYkaQluHYLxgTOcJgAGkrsAhaclYrVI2xVQicvlTo+wf/KvW8Iof8k+FA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797704598;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=OSg4QNqwtS/K2WLanlkzCiDpIp4RHVIGzzNEc0N/4ck=;
	b=C/Ozb3b3L5RXSZaqnzAZePd9fyXIP325O92b1YgsQEA7Z5JN/QoqihRq209RziGENOi3
	 yoJzJ8yW0/aHGUncGShBR/ahEr2ZmTFsjkrGTqTqeqF9f0FCVp/GlIf4jDGTBuLDNqAs/
	 WlaX6TlFkr3E+vdgz2Xlo9L4U3zO7TKMkubb0mNpl9rNgsIEI2n5uRTGADUGA41VYgoHN
	 ix9kTOiCDpcu/hEK8mpPyMxFqJAmDizAidbIwp3DDf0gQJePKmdi5BsRsMZA6hm7zjVlR
	 YJkU4tjyuR7Z2H1Y622JqJqm/jNR4Rqxy4oI+pGOByuB11TJo4guznpdeTkyUXvPXgw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zGWJ8OEJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.182
Received: from mail-vk1-f182.google.com (mail-vk1-f182.google.com [209.85.221.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49A24606A33B
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 18:23:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49A24606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zGWJ8OEJ
Received: by mail-vk1-f182.google.com with SMTP id 71dfb90a1353d-5f1c5dd24fcso794154e0c.3
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 10:23:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797704597; cv=none;
        d=google.com; s=arc-20260327;
        b=Kb4FV/jM0TweeGpIlAZuZ9T+I21xQBlIW+I17jxFKiNg63EJy7FJJE3XgCZkfi9afr
         TkQsvVxts3uRKkUym9p1PtUxqxe8fYofhFxSPsKcd7OuY6mNgKSQvKgU60g3gVcDS4pJ
         3n0SHrIkbCHNdFRt7DpKG37/f0IawVcxtAAD7r8SZrb9c5Vx5alqL93wELa2bkBshitw
         X7Nu5+Z4b+DvBQfQyOfHheRF5ix0nlSRBv3d1tMVMmtQHKtrLpx276oPjiqy8poIz8rc
         GsF4L2p9jwS68nYynYhM/xfEPbLqmYST/X/4PmxkgATtKGVA1lAJ08n6F3PS8IxaBnAp
         nJWw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=OSg4QNqwtS/K2WLanlkzCiDpIp4RHVIGzzNEc0N/4ck=;
        fh=awi5mO+7iVO8Bz7JJw+mv4fJqBqfs5WNIpLYra5LrzE=;
        b=FVeX4Or/KadceAVa14LqVI0KGaaihd/lJC1CQ1sBZwunaWJz5GcTDBRx30E3QmWke1
         Akfaql2SyMtEzMa6X8dR/KzGijQ/qx+GCo2x6LuLbYULEc+9omt7Tbf238d4FsMpyMuJ
         lcoWuMSu8speaUf0B10tA3IP+IMpVM+xrcZHoSBnBHkaaCUgf/aW6zRYNxe/6RSuouAp
         tEqkcJBjOBBa1o+1BNoJVPVSArZRBWiO/lqdRXVp/oSn9KxRGgtkcvkxDNxArX21SVXm
         kUM8CWfJEiDM01xC5qyrHHt4p7MZkflCDFk7MJsNpr+7ZbaCjR0yPPjEa/fxzKY7HZ4Z
         4daA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797704597; x=1798309397; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OSg4QNqwtS/K2WLanlkzCiDpIp4RHVIGzzNEc0N/4ck=;
        b=zGWJ8OEJnbmvgISR/ZFN2jFnXBEEXKCzc+vuD0feABP2LngWs/JV9Mu9hb6Y++t/F4
         5DmIVSbpxEA1iio0P/MR0EL9B/2V36f8ekmaDNrf1dgxWuv8IcJ2Stsjl0skL+cCQPdh
         huLJg4rHVeDk3xlCtSON5+Nx7rDE7XKemf8mMwjTq65f66g3foB9B66aDIfUT17jWGD9
         Frd8VBi68+0BdfaE3QR3fmvFpdLgf5yul9SdFX+ZJ5vcbVkVNBkxtFEkR7pVz6mRAxr1
         jPNzrWAZjue+p8Be8JmG7TiW/EN9ztOB9DSA+n1yZ0r0jwevtUmkv5LpF5X8ZYrfRevX
         wkEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797704597; x=1798309397;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OSg4QNqwtS/K2WLanlkzCiDpIp4RHVIGzzNEc0N/4ck=;
        b=2bW2E5Cdei66bHGOc+h88fJW7u3ABfeTJ52IMa1nDZbXliuhqBmWy9de8C8GVdRwph
         RLKkorSQx8TKMj9gAfyNrj58ewhtYdCNMlYgOazlE0NCpc6FiHj5Md0lxwyMwvLV/lv+
         7mYskc/DsuaV2fnpgOaUgIIuvYGSKnY2SJn1g29VoGQa/RxXrA9SDO4/sJOm4ZWNrtej
         lCiksHk0Nj2Ou2n8k7eLG3Q4aBu0fE25nj7Xy+aS9zFP7fvFViGxmhzafSki6GE2xJuH
         Gk0i/MmzvEMs+6CRowcY/wJUHiNBeNl5STcqhSa+YNfmuVFD4B1PNEQhvqkd/3VnWzh4
         EjYQ==
X-Forwarded-Encrypted: i=1; AL+hErGCRFGONkFmJCGMlwErLbg1zqDkBjBmMYaDQethh2dUnpnUCMVsh1URmhq0hM4pvmhjn2SNOTRPzUoF5l8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFKf0yxbs7K8RIv1sVmLZhDEqeLwZvDi7vs382+Qr3yPThyw67S
	v0H2TGxPOdV2Zfe0fFqO4G+26Kag2E/OKssWNJYECL71fgR085IRWl/g+Uzp0QeyzVzXCvvFHdp
	G15eQl3qpUAdpCnkdxf0YXJ2sroVC6Ho=
X-Gm-Gg: AZFdTZdiRyZ/YTbjOxZ6NbWklAvfoK8wk58kQMb1arv6b+7QGjty8WnE+ZQ4dMco/HU
	uZyMbdtOs3ez1U88zkiF2xtQyCCK5NTCuf4Zk6WZZNjfQHM5QTvPYzSyUFroh9hCpVaYg7hNlqa
	ZJFemBecAySDpbLd+Si6ghNt6XC3W7k1EpxIt98Cbieq9tahU4q867CPwz3vzVU+pBsMVodC+qT
	4AmP0UxQIsf3eZQOI0NUDpW7Q+0ahsI5JjiZW1pqWtRyPR6RNz9nL55H/PPe6sZtddw/WB6uv2W
	jFjIyIR/92Kg6eoPpI49CY1W5+8KxJCrJq6Sz0TEb2LqvX4knUGcq0dcHn0oQkBORaeDzzqQFdY
	z5vqItB++SAdslfjOsXcxF1QnlBOoahlCglEeM9sG6U1ViFMN8tLz5peMB2VtvdtXupqgn9oJqd
	90McyhI2by4RCa7ZYWhLY9wY2KQ3QNM5a+XVfhs1tEQf+9VjAtpTQzlECFrghwShiVk0RN1le/d
	tWZ9NFyKTxOB91TjfGIiHmNS6OQbU82i4A3uJxvQH9jOpQOUWPA
X-Received: by 2002:a05:6122:3127:b0:5f1:ba8b:f4ec with SMTP id
 71dfb90a1353d-5f1d89592e0mr700062e0c.5.1797704597176; Sat, 19 Dec 2026
 10:23:17 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-submit-acx00-phy-stats-v1-v7-0-d32bb6de5669@gmail.com>
 <20261210-submit-acx00-phy-stats-v1-v7-2-d32bb6de5669@gmail.com>
 <2d96ae6c-8e91-43b0-9a20-1d5887273737@lunn.ch> <20261218165645.3d0311dc@kernel.org>
 <CADvTj4oP5Qn2OBghSo2B9+3hQvXqLGc48r=BUSWfzinY61M=xQ@mail.gmail.com> <20261219072828.10d2e8bb@kernel.org>
In-Reply-To: <20261219072828.10d2e8bb@kernel.org>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 11:23:05 -0700
X-Gm-Features: Aa3M54rdeCboZqr7J_Q_Dv39AtnrTSyHzsTdg1J4Qu3ed3e_LD2ZyzgFv_PIt-8
Message-ID: <CADvTj4ormO7B6askCjZbxwyPAV2Pzkhb90QdfWZpyqfKUNDe2Q@mail.gmail.com>
Subject: Re: [PATCH net-next v7 2/3] ethtool: document PHY-dependent receive
 counter coverage
To: Jakub Kicinski <kuba@kernel.org>
Cc: Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>, 
	Russell King <linux@armlinux.org.uk>, Willem de Bruijn <willemb@google.com>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Oleksij Rempel <o.rempel@pengutronix.de>, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 8:28=E2=80=AFAM Jakub Kicinski <kuba@kernel.org> wr=
ote:
>
> On Fri, 18 Dec 2026 18:13:54 -0700 James Hilliard wrote:
> > On Fri, Dec 18, 2026 at 5:56=E2=80=AFPM Jakub Kicinski <kuba@kernel.org=
> wrote:
> > > "may or may not" sort of definitions are pretty useless for the
> > > consumers IMHO. The commit message talks about how hard it
> > > is to subtract bad bytes, but the documentation now adds:
> > >
> > >   +Do not assume that adding ``RxErrors`` to ``RxFrames`` gives a tot=
al.
> > >
> > > So frames.. AFAICT there was some back and forth on this topic (why n=
ot
> > > subtract errors in drivers which need it), but I think we swung too f=
ar
> > > back.
> >
> > So, doing subtraction like this is somewhat complicated when
> > it comes to correctly handling edge cases, the values are polled
> > separately which makes things somewhat complex as you don't
> > really get an atomic snapshot of both values at the same time.
> >
> > We can do subtractions for frame counters but not byte counters,
> > in fact it's AFAIU entirely impossible to do for the byte counters
> > since the hardware does not report error bytes.
>
> I already complained that you're making an argument about bytes
> and then broadening it to frames.

It seems weird to expose a total bytes counter but not a total frame
counter. Especially when the PHY definition of an error frame is going
to vary between PHY's quite a bit I would assume.

Do we care more about internal consistency between counters for a
particular PHY or do we care more about consistency between different
PHY's. IMO internal consistency is probably a better target in practice
if hardware diagnostics is the main use case. It also gives a simpler
more robust implementation if we can avoid subtraction.

>
> > Since these are likely rarely used diagnostics I think it's probably
> > good enough to just report them more or less as-is from the PHY
> > registers.
> >
> > > In my mind the definition of "success packets/bytes" should
> > > be what was passed to the next layer.
> >
> > From my analysis, that isn't possible with this hardware as there
> > are frames which affect the PHY counters but appear impossible
> > to forward to the MAC.
>
> You're saying that the counters of the device do not unambiguously
> express number of _frames_ that come out of the upstream interface?

No, I'm saying the MAC is not capable of receiving some frames that
the PHY counters do see. It seems to be due to some hardware filtering
that can not be disabled in the MAC as this limitation appears to exist
even with the MAC in loopback mode.

For example a 63-byte, invalid FCS frame will increment the PHY byte,
total and error frame counters but can not be seen by the MAC at all.

> If that's the case the HW is garbage, and the stats will be garbage.
> IOW it's not a Linux bug to report the wrong thing.
>
> > > If we truly can't do the
> > > math that's fine, let's add a small asterisk. But let's _try_
> > > to have consistent definition across the devices.
> >
> > I mean, we can't do it with bytes on this hardware since the PHY
> > hardware does not report error byte counts, and we know the
> > bytes it counts include frames that increment the error frame
> > counter.
> >
> > I'm guessing precise behavior will vary a bit in practice between
> > hardware so a looser definition is probably the most practical
> > option.
>
> Again, I already told you that loose definitions are useless.

Are they though? Aren't these counters used for hardware
diagnostics typically? In that case even a loose definition for the
hardware counters seems like it would likely be useful even if say
the exact definitions of the PHY error counters are not strict.

This seems like it would be especially the case with the error counter
where the definition of what an error frame is will likely vary by the
hardware implementation. The MAC itself detects more specific types
of frame errors than the PHY does, but the MAC can not see all frames
the PHY does, so both MAC and PHY counters can be useful despite
not even being able to see exactly the same frames.

I guess what I'm questioning here is what is the purpose of a precise
PHY counter definition when it seems the hardware is not very
standardized in behavior. Like is there an underlying reason to make
diagnostic counters like these exactly match a particular definition or
is just using a reasonably close definition good enough for practical
purposes?

In previous discussions it was suggested that hardware specific
counter details could later on be added via metadata which seems
like it would be a more practical approach to providing more precise
definitions without having to be overly strict when it comes to these
phy stats field definitions:
https://lore.kernel.org/all/avsBVtVgsluPNpVY@pengutronix.de/

> Please focus on reading and understanding what people say.
> We don't have time to argue with 100s of LLM generators on the list.
