Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798449221;
	b=IgRbUkQAuaN44jO9/uN/AgjDqRSA/7fbzzWQq1Ijcwn8nvbYLjMpyFzEZcetUGPqYtW/
	 UpSj7KIZLcZKPzCVimQpHsf216YWxUJb/ur58B8H34P9t/Q/jF9wIDESDAdxgIXJ9SaKf
	 dYDl6/gtaD173ZmpRHfxORO4m3VsnGCDsBybuqvMUcKAEzUXuF7YkKVvusTamqMGYf9mr
	 vsZdcTyL+1ppu5mzt89vjpBzGUnMRiOOJPEPB65TIvKnfxiZN4YgDTuqzg8WHMKlsPbIz
	 FLkHbZuQ0NaT+LfyemewhhIDHxvuSKQg3G9+LJ5gBNoiMzlGD9eo4mP214VLAh9uHqg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798449221;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=na0QQCdfKo9nBXzf3MnweHawNc5PIBun6h8E7m7m0Nk=;
	b=TF5gkw/nvTY3WzJ6WwJXi+HhhltQokZpNZKUR7H/PfKyh0bGp5NU6FytTQ4AYENsPXKV
	 is4btCvyg6TqryWDtd1hf25ZvsmOytADRUZuf6BEEC7YMCdQ6mNU3lwDrQg5z3iypXEEI
	 4azig3GIxs6bT/s9M+3paYxq4cCi3PRIM7Gh7FH70tcN9dmT8CyYboySlmZO+xZKaAj6E
	 OZlxpBC4rMT6Ren98Bt5RBJGOhY8CQpmuXH2uejW3z4j1g0+VMOTeCopjHTUhbUvwnsFg
	 0INUez9BP1SNRwe92sF5P2N6V1Fu2v7NYTrdayqL3y613b1tCJyLtTPACXfeQPpLLuw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yKK8eDGK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E64CE606A68A
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 09:13:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E64CE606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yKK8eDGK
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38aa699ce1cso8577059eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 01:13:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798449220; cv=none;
        d=google.com; s=arc-20260327;
        b=JRRLlnqs7MVYFgbwEQv2EVWPycqxRzheMl3pcaVlsC6yWCeCyj6bkFjRzS82aX2+6W
         rO/EEfy0eLMffv9TuxhB5qkp8DZOqF0IZ7HrOvqxnmn6cIaB8rN7lJH1gkkD8kvCeV9m
         1T4lOuwiKMjAhs/Idz19z7BNxTnWofljXqs8Ep05El2WEDSfdRbmhCjEd8N7keJzG4tp
         dpEwoXcn/e1QL0cnuC8sH1f1MNCQAmehcoWu3WdqPvDN/AQhhdWsWk6V0BTqWvAAlhz6
         5KQdSQKkJrG78R1+v5nlQcyQPrVuWxqB5u+B3LOEvw+Q8iDgOsYL0iOSTRIZmjEsZoj1
         1ZJA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=na0QQCdfKo9nBXzf3MnweHawNc5PIBun6h8E7m7m0Nk=;
        fh=BKgTBrS4b7GFl+yBZUw3tdhy8lsLkLcv/XemJVLoauQ=;
        b=FsxGLvmS0i6kxLNG7+kOzi/C0oaNcMGOn08mZ/sFt4m10Ggr5QSTD1zz58t2TtHLwM
         sCbxdCihbMjdBa/IicJMwGD19C2DW9hEOLCJoLroPf7JHz798WOQPoyr46v7BryBi9Yz
         jpogJ1GmUyYA64RTEvnc9w8AU8NrALggl9zhTky/4lkfT03pzGU482kjvAEcGl0fyCxT
         RYtkT+4yoB1rIDPdh3tK/fId+MGJ50z2+2wA7LzCO2FdAc8laKPpki0kHEjMcL3Jf/vn
         3+YqbpE7xsjyd04+JbxdrEIuKypWsexYtvBxd/2xPxpNUoeOhzkI7vlDRszjqIarHJ97
         g79A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798449220; x=1799054020; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=na0QQCdfKo9nBXzf3MnweHawNc5PIBun6h8E7m7m0Nk=;
        b=yKK8eDGKf25DHJQ8Zz+5JPOC0fjVJV7/IdcqsBFrDAYIN8RGr30XSRhw3QoyRYWi6C
         VEfj15osBsy4/m1e2l0TyEuXnFVPfCs4DBhLZubLqCphpC9SV3etVVOoYyOf8rzQ6c7k
         BvhIfNspWUDoLw4KTYOqX0xAfuFrT7muIogj6ifBrNaPuaP8shquzfmWbYqw/NVsFL5w
         SYLJaI1z56s/ztWXELIchIHL5wm0gEffjNtS3iTBn4Nqg730o3QoFtZX0lQO1tLQBRkq
         eWOH0QKcfQI1dH3Yhoi3sxOnqMtBJj4GVCWbO8BIRc1WMDs0CDeX4sRWtFYpjWLHQPHB
         kGzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798449220; x=1799054020;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=na0QQCdfKo9nBXzf3MnweHawNc5PIBun6h8E7m7m0Nk=;
        b=roj4yfDAHwXJvOnxQNQ5Oy71rtqroPEWuTBRRmgCWUKu6CkueHIx2wv9PHJI8ZAsGK
         dWF5snVZgvB/9RgMVLBz0RUKgcvGqWRFHH+ILShxDmkfvkmU4v/Aq4ZBT+Ttj0C71n4l
         yC5ZTEiAPfU05z6fSIMcED++tzwqVVcvLMXIfzxnVD8ggeeC+h/XYThfp8r8botFwfBT
         5FWW7atjIrkl2LgpDShiyOdUVV1Uj75IYjHRGQXy2anNOMKa98G0AY4q1JgRWG3dxidj
         s8xp/hM69l0ziaq+T82dvuQygOYYsMfpeQF1yqjme7BUWxSb41IqCDzTHo58y375iigJ
         xBoQ==
X-Forwarded-Encrypted: i=1; AL+hErH4FuhcnCrYwkwMMeCM0LaNGeOa27BHB6Deh3judjgoU9yY+v64Lfx2UIlJth+HRTmLn16ul1TMkFZh6ZA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFfa4W+WkeRToPVdrqxifI4bdg/xHCtFX+mWUW8Pg4rBU5fe60y
	DdOiB1o+76N1Ovk5vGEoLh2fj389z+Gb51mO1NJoklbEIT2T4kEtXV5wLYtKvbHmP/ztzE8GBCw
	wtVYNdydo2wf2BoRocnYeOPevSTGs7KY=
X-Gm-Gg: AZFdTZeU7kq2xDAlagpYbJ+SkKo3K0MGEqLRbPdZp3QZ2EYZCKnt5s1BE4tyM25UVIa
	kj0IrK2rvVKHs+BzbOirjmZLUTgzXCBYKqWmejBWRSFrkMZLmbg9OiH4ZsTzYbc7nAsD+uGTcDq
	1/ukv9sBcKsqyoWl20mqt7N8WMupjxXAle+NhUEXW4oco23hD66KAI9LqIT7MOzMVvoCsJSHWoQ
	J2sc3+xraC6+bkuSRMUvIR+LZWeZgyWZn7Xddd456SZuQsDHR1LXea4J/fFEep7eSf3kAMQWy6M
	I98XGDI2p16bVBEun4844fhEcMKf4ePngMpVrasbyt55rM5M8PLHlsaE7Uq2Z1Bv0uHvKJXVGTW
	oQJ2ySVHsr2EfYoqTbocamZD03/sl/CXbVXy0cOqFnjJR3owS+lT+Zn13VDgykQKMRSq4sXk0d3
	IEaJLx16SFMKZo3SZMmwWY9TAhY8x5/VnhB29Y6T0Pj2rzJMVD8uvOHQi4yvLx+LI9In/utMAmt
	Q==
X-Received: by 2002:a05:7300:372c:b0:38d:1c2:d942 with SMTP id
 5a478bee46e88-38d01c2db43mr27757978eec.22.1798449219805; Mon, 28 Dec 2026
 01:13:39 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261227204822.831800-1-alan241093@gmail.com> <a6361399f7944b01a0ece674cdebd612@realtek.com>
In-Reply-To: <a6361399f7944b01a0ece674cdebd612@realtek.com>
From: Alan Almeida <alan241093@gmail.com>
Date: Mon, 28 Dec 2026 14:43:28 +0530
X-Gm-Features: Aa3M54okLHTY4r1b_yfj-DuhBl30elz4p0U1Ua7x7EK-zWBW-lK04AoTkA2o3hY
Message-ID: <CACfKefCiVugcdK9KqxurrPEc9qJnzChyzE7A=pi1k6TMN35w_A@mail.gmail.com>
Subject: Re: [RFC PATCH rtw-next] wifi: rtl8xxxu: advance the DTIM count and
 buffer group frames on 8188e
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: Jes Sorensen <Jes.Sorensen@gmail.com>, 
	"linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, 
	Martin Kaistra <martin.kaistra@linutronix.de>, Bitterblue Smith <rtl8821cerfe2@gmail.com>, 
	=?UTF-8?Q?Krzysztof_Soko=C5=82owski?= <krzysiek.sokolowski@gmail.com>, 
	Mehmet Fide <mehmet.fide@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Ping-Ke Shih <pkshih@realtek.com> wrote:
> question: How many stations did you connect to AP mode simultaneously?

Only one at a time for the results in v1. I have now tested three at
once, an mt7921u and two phones, all in power save. All group frames
were sent after a DTIM beacon. The details are in the notes of v2.

> > +               IEEE80211_SKB_CB(skb)->control.vif =3D vif;
>
> Is this necessary? mac80211 missed to set vif for buffered BC?

No, ieee80211_xmit() sets it before the frame is buffered. I removed
the line and tested again.

I sent v2 as a normal patch, with the LLM disclosure in the notes.

On Mon, Dec 28, 2026 at 1:25=E2=80=AFPM Ping-Ke Shih <pkshih@realtek.com> w=
rote:
>
> Alan Almeida <alan241093@gmail.com> wrote:
> > In AP mode the driver uploads a beacon once and the chip repeats it. Th=
e
> > DTIM count in it never changes, the multicast bit of the TIM is never s=
et,
> > and group addressed frames are sent right away. Stations in power save
> > sleep through most of them, ARP requests included.
> >
> > rtw88 lets the hardware count (REG_DTIM_COUNTER_ROOT, 0x5a8), but the
> > 8188e does not have that counter: 0x5a8 always reads back 0. What it do=
es
> > have is a high queue that holds frames until the next beacon, whatever =
the
> > DTIM count of that beacon is.
> >
> > So do it like mt76x02u: get a new beacon from mac80211 for every beacon
> > interval, halfway between two beacons according to the TSF, and let
> > mac80211 buffer the group addressed frames
> > (IEEE80211_HW_HOST_BROADCAST_PS_BUFFERING). Once a DTIM beacon has been
> > uploaded, put the buffered frames in the high queue, and the chip sends
> > them right after it.
> >
> > Limit how much is queued per DTIM to what fits in the 12 ms ATIM window=
.
> > The frames go out at 1 Mbps, and about 10 frames with 60 bytes of paylo=
ad
> > or a single one with 1400 bytes were seen per beacon. The rest waits in
> > mac80211, so it cannot fill the TX buffer of the chip.
> >
> > This is only enabled for the 8188e, the other chips are not tested.
> >
> > Tested on RTL8188EUS (TL-WN722N v2/v3) with a DTIM period of 2:
> >
> > - On air, the DTIM count is right in 419 of 419 beacons and all held fr=
ames
> >   follow a DTIM beacon that has the multicast bit set.
> > - A phone with the screen locked answers 45 and 48 of 50 broadcast ARP
> >   requests in two runs, and 5 of 50 without this change.
> > - With a station asleep and 50 broadcast frames per second offered,
> >   mac80211 fills its buffer of 128 frames, no beacon update fails, and
> >   after that a station still joins in 0.4 s and answers 25 of 25 pings.
>
> question: How many stations did you connect to AP mode simultaneously?
>
> >
> > Assisted-by: Claude:claude-opus-5-6
>
> No need this tag now.
>
> > Signed-off-by: Alan Almeida <alan241093@gmail.com>
>
> Only a small question. You can send format patch by next version.
>
> [...]
>
> > @@ -5843,6 +5852,67 @@ static void rtl8xxxu_send_beacon_frame(struct ie=
ee80211_hw *hw,
> >                 dev_err(dev, "%s: Failed to read beacon valid bit\n", _=
_func__);
> >  }
> >
> > +/*
> > + * The chip sends the frames in the high queue right after the next be=
acon,
> > + * whatever its DTIM count is, so hand them over only once the DTIM be=
acon is
> > + * in place. What does not fit in the ATIM window stays in mac80211 un=
til the
> > + * next DTIM, otherwise the high queue fills up the TX buffer of the c=
hip.
> > + */
> > +static void rtl8xxxu_send_buffered_bc(struct ieee80211_hw *hw,
> > +                                     struct ieee80211_vif *vif)
> > +{
> > +       struct sk_buff *skb, *next;
> > +       struct ieee80211_hdr *hdr;
> > +       u32 bytes =3D 0;
> > +
> > +       skb =3D ieee80211_get_buffered_bc(hw, vif);
> > +
> > +       while (skb) {
> > +               bytes +=3D skb->len + RTL8XXXU_BC_OVERHEAD;
> > +               next =3D bytes < RTL8XXXU_BC_BYTES_PER_DTIM ?
> > +                      ieee80211_get_buffered_bc(hw, vif) : NULL;
> > +
> > +               if (!next) {
> > +                       hdr =3D (struct ieee80211_hdr *)skb->data;
> > +                       hdr->frame_control &=3D ~cpu_to_le16(IEEE80211_=
FCTL_MOREDATA);
> > +               }
> > +
> > +               IEEE80211_SKB_CB(skb)->control.vif =3D vif;
>
> Is this necessary? mac80211 missed to set vif for buffered BC?
>
> > +               rtl8xxxu_tx(hw, NULL, skb);
> > +               skb =3D next;
> > +       }
> > +}
>
>
