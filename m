Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796488061;
	b=PBzjCQ8nCoX9OgG70koTiOrty4jPtQZIHYJiP0S7td3gc/QlvpGE866/zMQwNA7T+Mql
	 MyhiZPckRAT25fPKw4qhe/izdxOd4Si0eVaWw7jnJW5lDRZsxQpvRabWoHAxUx0h+Lv8J
	 QaPaJG2xSRvm0x1XFWW2UUIhI9ta3lP0YpTSopH3R1RCKQBA28XSbcgWXWIxkxMvuavTE
	 PHVfcwvLteM35ol2mP79uvGEtnM7TIeqHlktsgXRqqZkk7nHPvoqJKNuWgIoUmdkjcmmQ
	 8JDvM0FLSfH8pSzoInbD/q452BfQ3wOdnYuPqelxKNrPFrcL1CG3ikZcEU1PpMgDYtg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796488061;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=6eOkNOGNGL3GQTVAOwv6siIQHqjm/j8JpfR3r8OuI5w=;
	b=Ouyf0tS+4uJFOZRGY33kiM/laVxnVn8uuLiFExmIGNTWCaC7HURxkLAj1LJL7/Pwk0Vr
	 BYnbrw4vLEcwUBNTj2h9YzpPKqLTdHOZdtW1DPp+s8dBPyqGNnqx8mZvs4qOO4iymfAE7
	 9VWVi9VbdEEd3X5sJDBNrpoWrq+uy2R4u53Uds2mF0HofqNOG9qM698DkrdE7ZY0mjSup
	 4iOnuoxM7e6zksh2wBFibHg0xwSUXmRYO4HvmrKI/d79WyKbSBt3JxrxQE2cp9MH4vpke
	 352w6BvIhSNNOM+BZg8qTaqa4QHWJwnvX8N205R8UaX+vJjmhyxdA4FgDANRrghwaeQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gXkUhzY7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.181
Received: from mail-oi1-f181.google.com (mail-oi1-f181.google.com [209.85.167.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50CA2606A32F
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 16:27:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50CA2606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gXkUhzY7
Received: by mail-oi1-f181.google.com with SMTP id 5614622812f47-4a451915d8aso1526936b6e.2
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 08:27:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796488060; cv=none;
        d=google.com; s=arc-20260327;
        b=LhdPLhffPpArQBXpIk+OCa9CaOthnGa7iIK441KndEhHWlKQJQZ70S9GzTOmN0oklB
         XR8BCBwSpRqUfIgRbn+jWJNCcAbP5njo/PBW4rSLJRGb8/forWTfnoNh49uOmR021M2S
         vAtKJwQue1F1IAN+aGrOkle6AXVjTY0B22VmbszCCwzoQOLaaIn6uxCYMfhtKOToP3Ks
         i1/YD6ZaCbX/py7lLZfWMPNn1uaUtP/DSm6pJsAEVB42onLJYZsMZZa6WiP1D5h+wakT
         InQbH3iemRWXaVkw6ve4WZmweTDWA5CdFbe8XD9/oy+Vk/mceqm1jlF+QO/pMOR0JbVy
         TXBA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=6eOkNOGNGL3GQTVAOwv6siIQHqjm/j8JpfR3r8OuI5w=;
        fh=VC43L97gKCEL78OzhLuQP+YBpWqfw4O1tFRdHAT6Ztk=;
        b=KAscd+He7Ui2564tOmBxgqHqh7clTu9XOEZkzrmnuX4d1HRGqwUCk1vBE4IO+SgDTe
         ZFtXtnvvEuDlumupLgJo8QmeU+LD5nYIEEPfxPG4xfRCQ2jcSFwSILSEBN0/wtmF8+yf
         Gutc11fp0iZrNaJfgh05YkEzGD8k0Vz+h/1I03Go/lh/X5M7COQuKel0TY1kjSIqGmsc
         rKmHqi0oinjsWxTLn+pxOZxR/WOWgT17OP0m5Le2jmppTL+I52V0qX18jsPaOZ3Wei7j
         MKgHV5E4ysPgdNLDzppyXohxNuDem3SantOrPfQlwKAVLF1CphNcm0MIugZE15WVujmL
         Np4Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796488060; x=1797092860; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6eOkNOGNGL3GQTVAOwv6siIQHqjm/j8JpfR3r8OuI5w=;
        b=gXkUhzY7civ/gTjLDOZykj2vzEJgn0nTwpCIa7FHCsJNdwdxRic4X7idq0xD38sL6E
         c3ZjyQFmJxe1/pQ2yaTqtAxMj/vUUbdep6+faduH/+fkjVfujAEKBJSxX5gO9WfBY6zM
         CMTde1oAjhvcxJDPrU1NlB4Wlfmiv6fAqskrBV+cm75F8Wec408eejq8Sdrbqu8pkbgI
         12mttzgwAtVI6vZFBrTn2WOahdYrsgZ1Jny6A/7FG30wk5kMnR71UERmFeqvNpxReVDR
         pQlmX7mP6qP7JhOacXXeKYUEcWqPDmwmwaq913q2D2reNOvGchOibLpiMiYXDY5nheGA
         wh+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796488060; x=1797092860;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6eOkNOGNGL3GQTVAOwv6siIQHqjm/j8JpfR3r8OuI5w=;
        b=qpVByaLLgOB579DlMpZV7S1jIO8qRDsUY/mBWyBpp+mrCR1dzmxZTwWfxw+jmn1aUd
         nBSkdhNWifIP2y7402i53zupNEESo+RFt/xbQi5YFG9HUoT7CtM2V2hd4uhaQJskDsqV
         vxDbO3fmml68pN7g/jEXYuFSxG1OQFMuzzd3d5r4kMLqwJdb7LlmDyz40q7V6c/nIbNt
         kJM63Kc/cy5Axr8ClmdHiU/NuifqJeuWDojVC2FzRAqVRYlY1993/hOLJ5Rv0aL8Ma0t
         2+F4RgQc8k5pHoCtR+o/xYZpXzXuvGRlKug0Ldc2r+8XFr8LBsNndlc4GuUTT0NhgPot
         82Zg==
X-Forwarded-Encrypted: i=1; AL+hErHTMPZDl4lEhqlmGJgE/j6COrc4hvjQiDoqUA6iiGP8B0B2gmN3eGSbrNaxnBq55eLBWSxqHfBrI1at39A=@vger.kernel.org
X-Gm-Message-State: APuU4Z/fiYCvR8+tw7C/QXek+M2W4uIrBnKKhh5+X8geN6tRBtC/OHmQ
	eku/2MYmKoSEcQZahJCPu8mf+3dttH4Qn6kwzQHXT91EUalWUqqkAyFumjYGWbOoGrhiMb/nqd6
	CE76XnGwc3iGiB0aMKiE1P8I9A57HKJM=
X-Gm-Gg: AZFdTZfkuYA9phIxWJFij2BqoYnWT+B2oF9qyXDvG0rTh1qdpWdC1L5dDLTEvtwr/NJ
	7XVXx4g84VR3Jy28rjp+CQtoCbesLXI3v2NH+WtD77pmb0eB4y6YllUEQ+c1Yzll8Y23G/S9g3e
	p04Z3UIraypE3aSh79TY9M1+0qbAui0jZkOipU0fY+85DwoI1f+nQSeY6Zx647vVUQdwEopqo9W
	Q5EY6srkpdFt2q+Of4z341OscwyhwzBe/YgfAroS9ZEVPazz2LxF/1P4FkOdFFoHUuCXhzyxSi8
	M4QbZxuQ2wWzU1e9SPp0uZ/GKVLUfwgKsZCo7P6TGZOEcp6Q7HUNTjqo/fvUEOKKkAOBrIde4tu
	p9bKDoOKRxXzIxv46gpuxeg4ALD8fhdpBRjSu+TxCQ95bSOaF5F/jE+hJcDauLuRcRuaxFtMZRC
	wgCf68MBb93JhV3vTeGWrdwOA+5BqwHhA=
X-Received: by 2002:a05:6808:c1a5:b0:4f4:9314:af39 with SMTP id
 5614622812f47-57f207f56c0mr5181884b6e.28.1796488060069; Sat, 05 Dec 2026
 08:27:40 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127061147.506129-6-ragulbaby@gmail.com> <20261203091446.3360602-6-arend.vanspriel@broadcom.com>
In-Reply-To: <20261203091446.3360602-6-arend.vanspriel@broadcom.com>
From: Jie Feng <hjf3108@gmail.com>
Date: Sun, 6 Dec 2026 00:27:03 +0800
X-Gm-Features: Aa3M54ru2EH-uiYblZ9OikM3yDDLEJ5K5LwTrdFoskn9b_fm_THXH8fY1CTKzA0
Message-ID: <CABOQOSXu3gkGP4GL_caT4v_LA0UmDDhiThga0rtOvLR2N=cgYg@mail.gmail.com>
Subject: Re: [PATCH wireless-next v2 05/11] wifi: brcmsmac: round short-GI
 L-SIG lengths up to whole symbols
To: Arend van Spriel <arend.vanspriel@broadcom.com>
Cc: Ragul Balaji <ragulbaby@gmail.com>, linux-wireless@vger.kernel.org, 
	Johannes Berg <johannes@sipsolutions.net>, brcm80211@lists.linux.dev, 
	brcm80211-dev-list.pdl@broadcom.com, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Thu, 3 Dec 2026 at 17:15, Arend van Spriel
<arend.vanspriel@broadcom.com> wrote:
>
> On Fri, 27 Nov 2026 14:11:35 +0800, Ragul Balaji <ragulbaby@gmail.com> wrote:
> > The L-SIG length of a mixed-mode frame covers its HT part in 4 us
> > legacy symbols.  For a short guard interval, the HT PHY's TXTIME counts
> > the data symbols at the guard-independent bits per symbol, then rounds
> > their 3.6 us each up to 4 us units.
> >
> > brcms_c_calc_lsig_len() instead divides the bits by the short-GI rate,
> > which rounds the symbols down before scaling them and uses the rounded-
> > up rates of the MCS table, so it can count one symbol less than the
> > frame takes.  Count the symbols at the long-GI rate and scale them.
> >
> > Signed-off-by: Ragul Balaji <ragulbaby@gmail.com>
> > Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
> > ---
> >  drivers/net/wireless/broadcom/brcm80211/brcmsmac/main.c | 8 +++++---
> >  1 file changed, 5 insertions(+), 3 deletions(-)
>
> [...]
>
> > @@ -7114,9 +7114,8 @@ brcms_c_calc_lsig_len(struct brcms_c_info *wlc, u32 ratespec,
> >                * the payload duration calculation matches that
> >                * of regular ofdm
> >                */
> > -             /* 1000Ndbps = kbps * 4 */
> > -             kNdps = mcs_2_rate(mcs, rspec_is40mhz(ratespec),
> > -                                rspec_issgi(ratespec)) * 4;
> > +             /* 1000Ndbps = kbps * 4, at the long-GI rate */
> > +             kNdps = mcs_2_rate(mcs, rspec_is40mhz(ratespec), false) * 4;
> >
> >               if (rspec_stc(ratespec) == 0)
> >                       nsyms =
> > @@ -7129,6 +7128,9 @@ brcms_c_calc_lsig_len(struct brcms_c_info *wlc, u32 ratespec,
> >                           CEIL((APHY_SERVICE_NBITS + 8 * mac_len +
> >                                 APHY_TAIL_NBITS) * 1000, 2 * kNdps);
> >
> > +             /* short-GI symbols (3.6 us) in 4 us units, rounded up */
> > +             if (rspec_issgi(ratespec))
> > +                     nsyms = CEIL(nsyms * 9, 10);
> >               /* (+3) account for HT-SIG(2) and HT-STF(1) */
> >               nsyms += (tot_streams + 3);
> >               /*
>
> Please make the commit message more clear with a numeric example, such as
> MCS7, 20 MHz, short GI and a 1500-byte MPDU: 47 HT symbols require 43 L-SIG
> units, while the old calculation can produce 42.
>
> As this changes the L-SIG length placed in every HT short-GI mixed-mode TX
> header and A-MPDU, it should not be part of the shared-code refactor.
> Please send it as a standalone fix targeting wireless, with an appropriate
> Fixes tag.
>
> This change better be tested on brcmsmac hardware. Do you have any devices
> to verify this. I can have a look what I have lying around here and give it
> a spin. Capturing a sniff would be ideal, but my setup lacks it.
This was tested by me in a quite roundabout way, I managed to add
BCM43227 support to brcmsmac and tested the changes there. Some other
bugs were found, but only this one affects bcm4323x series adapters,
so was added in. I can send some of these in as a patch series.

About the BCM43227 port:
Most of it was adding register accesses here and there, and totalled
+422/-27, with about ~350 of them being lists of register access, the
rest being quite simple new logic being added. I can also send this in
as an RFC if anyone wishes to see it.

> Regards,
> Arend

Best regards,
Jie Feng
