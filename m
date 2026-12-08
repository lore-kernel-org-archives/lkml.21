Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796729534;
	b=WUNLShjCVTgDeJbnQadgrBtcRQVc7b99x7sgqtV2CS/U2Fv87UwtxGVvhcwI2cDLhjQ+
	 3/NYBxGJeR7dW+1Yn8BD1OEMZ7nj444O6UY4N/icxFIDuNIncYOCl8otXKHeH8P0/k498
	 1zXFee1ePDnBYqh/85Ozj7/HK0rANWCmQkemcaMn4DQGQoyX+Kt61baods5IsoVJlkJ7g
	 ldDpiszCGfmVAj14e3aDWG/CURsqgaCdtTSR9xPNrlV/tlnUJioPbcp+tSgZyDzbaCQXJ
	 DzinRWl69xTJpdaDfplgHcSLMxEgFgj0GyIe+hBd05ZHFHwIJ/OOBCpJUmbwVh8uc0g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796729534;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=f9LsecHYMzFaXZUi7S2lIcuJbX46V8ooDhC2Fzu8EJI=;
	b=DCS7trlqAO/qgh4a9IM/Mi9P5Kos5ACOe+nnN6GTVQc1hG2+QI5bkDqOL+A9Xce59n/r
	 Hztjz2XNibIDWqAI8ckAWt6KhSw38f64bad8NlcNS0KNxkRBSqu5HjytIhjGFrUY3g5eR
	 9dH0OTNzhnig2ORsswYCo5INFn8m/GROQ1d8EqcQ55lpTVMUHx9kmvNzwTlHeCcShjfKK
	 O2drdUpBtqhdzgikIiGwkHlm7Iel33SOrGsZUEU10ehdsZdCrtgYZ9zzhxIfOn0r1xPKH
	 ynvgsAELUq7Ej+gv274+DPayhBHXfZaGzeo2AVSYyP1suln4nGLw+ROQCn+n2RZt2LA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=E49hwmFh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7D11606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 11:32:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7D11606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=E49hwmFh
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6b87408c797so1025581a12.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 03:32:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796729532; cv=none;
        d=google.com; s=arc-20260327;
        b=gW3dIrQQUC27rMyjT/zFJCy1l9ewYr64KzdGTsKhwIFUM86xOPGuk5oJ3LIi0Eh5um
         XYsCD+eNwZsKskb7qmYSzS9zsd3/VRvNf3ns0+D1fWyXbErT+7FlC55gcUiUK9Al1cBy
         BbRaX3WWZfMYOusQPJxCHOj5iJGigZnmuaDV1EkayPiT9snZObi1Gnj4rtshg+Gwuqot
         eVxqfAzEt1BJ6iuXYSzJY1lWF3twLI1B5JlR+dcChalIqKTS754h3p0+na0vYL0WnGNH
         HIDME/72q8Qqs24Wxv4vSFzYYTaaGJ4WbP3O4mzFlCWRZH7XAIxEBUU7FMtuZ0mLnajw
         gz7g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=f9LsecHYMzFaXZUi7S2lIcuJbX46V8ooDhC2Fzu8EJI=;
        fh=59IamHAUIdbaqsp37Cizg5vvegFB6vIJEF5AAihFaqk=;
        b=DDM/I9WFHZctywO6/KM8SqLFh93Xql+9PUHFW2HdPMoTBxs3S6DgIsO/srFmIC1q9e
         rzDCAbeU+GCBkJiOC5s/i8ETs0URwxBcOvRoixS3BQ9R46/shtHJL38vMR+inU4Tvvlb
         8OXhAiniOgnXDuxd3+XOXZS8gphW5KusodryrhqyYCEUobvVpBeEbh/FrfuXu9Vf8IpA
         cC4h03aT8GxSTkaO6hbiGKj45F2dxGyWYH/6PJtHWSpfS/Ic6s1G/d6APYxqq1iz+Ni4
         nQfba0PHK9R7HKsDIFn45NFI1vLfu2WENP7D20brv8OBf9uEI6fAadcit4/XRoE5IDXd
         D/qQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796729532; x=1797334332; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=f9LsecHYMzFaXZUi7S2lIcuJbX46V8ooDhC2Fzu8EJI=;
        b=E49hwmFh2Jy4bMPvuk73b6I96Aa09AZu2xYVFlbqmtte0TEb+MkES/6HYIWiaBAMrl
         kEkyHkVSA2Rldw6PZYrYhzU+BQqRV5YGrtEklyPSdqQ9gkIhsadzokd9JViC3GIc6ri2
         +Q5sycAgxrV7hv4Hg50fRlWIT4rmB/MHc8Jqc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796729532; x=1797334332;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f9LsecHYMzFaXZUi7S2lIcuJbX46V8ooDhC2Fzu8EJI=;
        b=fgqREUJ0b3rkwHMZ5Q1CsoXPx9ip7BX9lR1VTKmWaHge6Ih8U9RBJhU6dBiI/YhWvf
         HoSVyFd2Vr288Q12JzSa+eZANZLNdh1V2HppRPiAk/gA2KaYS8jmuvo1k4EeeTg6g/m0
         1jlh3cbHlcZJkumJrxpkrf0Kynlm6Xrzvnfi3rCSVMFLoglqG5hVewvmP/PDbbB0Tltm
         sD7pJ9aX0JL3u1lYgtCfNzLhlkPwQ0nrrj+Qyht71Tw8es9fU1bXLkRAlcrt6vRuJ08l
         TCCk25YUzwq/HsC7E++2X/rU7ZCXchN3dvaDeZ2VZiMGQWD4urZO/OY2e3Y6rSf9G1eW
         zUeQ==
X-Forwarded-Encrypted: i=1; AL+hErGtayR5rR7IMP3DwWhIRs+Vlbc5SZRUAYuvE3jTBJVMgA0ogN9ZzEDhQlbw8YLScCGspBJrklGb2U5Ryyo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEPktQ1U21T4ubszZnJXXaYR5niQ/Os2DzUDIeyl1JTZX8zB9Xb
	FxEFk1Tc0NBth9RICDeNoEk7vNW+dRGrTX4GtxFqmCmXB1CwFRMiWM+ehqHrdNt44Mg+HbRD1Ph
	d5S3Cy0N1cvW3WcgZHDK6lLdTpwztR3DgaYbnmygmuw==
X-Gm-Gg: AZFdTZcc1ME0kGSJnLKMhFzwRB877KVJbjUplSipVxmHBRWn5pmJ5PXIfm6HqvdYiq4
	d8UNmfto1tPvrv07bFTsaqT8rOACa8m+Pqu28/PS5uBh9VAuS4MJQ/hNUCTXvdnHTMuHhBJzUu3
	8gnZV6JHgwAjpOtPgLqvPoMPLAeiNPVq0XiOFokq7nce4wj28qZj7fbEtzqWf+e5uO/1/RwPWF2
	XUaTwub5IngAcFB/41d/1JU9G6lkzlu1YFp/hbkbc3t9W5wOFBw89D8V8XbxiAY9rE5+chG3XsS
	5KUwSyfiq2BME02/hJjUDa+mo86+XdvBafq87vp7+MrbD7gDPF6gl2V3rsaA1gvqd4rlbYTZd8w
	fUyl2EAC3xfVA3E11Ki19nCw4dY0LLOjrLG1frt9ZU/lxIdja0txRbvM/aakUcU9v2S731cqjiQ
	0OPsAZvNYJmpna9TzPYT8/dY2LvXqMh7LsQh4H0jQXyoV5IYzBJntJh6FBRyr3Jpw1J1G58gQhc
	K/FMg==
X-Received: by 2002:a05:6402:4590:b0:6ba:6fc6:b27 with SMTP id
 4fb4d7f45d1cf-6bcc1f2a981mr7326714a12.16.1796729532323; Tue, 08 Dec 2026
 03:32:12 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129171732.1877563-1-piyus@iiitd.ac.in> <179605927904.3146.1761227326662245564@kernel.org>
In-Reply-To: <179605927904.3146.1761227326662245564@kernel.org>
From: Piyus Kedia <piyus@iiitd.ac.in>
Date: Tue, 8 Dec 2026 17:02:00 +0530
X-Gm-Features: Aa3M54oKCzj6AqJ600JSWK0DnpqhO3pugb0qMl36wiNJ5jZWs3iMR97tCcp6AK0
Message-ID: <CADq=QSyGSevkyxVBEz39X1nf3JQc02V5DaqXMma6sshCSri2Zw@mail.gmail.com>
Subject: Re: [PATCH wireless v3] wifi: mac80211: mesh: avoid duplicating RSN
 IE after vendor IEs
To: netdev-bot+sashiko@kernel.org
Cc: johannes@sipsolutions.net, linux-wireless@vger.kernel.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, kapil@presceralabs.ai, 
	stable@vger.kernel.org, kuba@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Sorry, we somehow missed this email.

> Do the two helpers still use the same boundary when the split position
> is 256 or more?

No.  The u8 offset in mesh_add_vendor_ies() wraps and the RSN IE is
copied twice even without a vendor element, as you describe.  With
your 511-byte layout v2 still writes past the beacon here, and so does
the reproducer from our original report, which takes the same route.

> Could the u8 truncation itself be removed instead?

Yes.  v3 makes ifmsh->ie_len and the lengths in both helpers size_t
and drops the clamp, so it no longer depends on the separately posted
"wifi: mac80211: store the mesh IE blob's length without truncating
it":

https://lore.kernel.org/all/20261208112510.4039322-1-piyus@iiitd.ac.in/

Best,
Piyus

On Mon, Nov 30, 2026 at 10:51=E2=80=AFPM <netdev-bot+sashiko@kernel.org> wr=
ote:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 1 =C2=B7 Medium: 0 (1) =C2=B7 Low: 1
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [High] The fix is incomplete.
> - [Low] The Signed-off-by chain does not show what role Kapil Vaswani
>   played.
>
> Pre-existing issues:
> - [Medium] The uAPI policy and the internal field width disagree.
>
> --
>
> wifi: mac80211: mesh: avoid duplicating RSN IE after vendor IEs
>
> This patch limits the RSN element search in mesh_add_rsn_ie() to the part
> of the mesh IE blob before the first vendor IE. The goal is that
> mesh_add_vendor_ies() and mesh_add_rsn_ie() no longer both emit the same
> RSN IE. The split offset is also clamped to ifmsh->ie_len, because a
> truncated u8 ie_len can end in the middle of an element.
>
> Link: https://lore.kernel.org/all/20261125043805.883952-1-piyus@iiitd.ac.=
in/
>
> > Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
> > Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
>
> [Severity: Low]
> This isn't a bug, but the From: author is Piyus Kedia, the first
> Signed-off-by is Kapil Vaswani's, and there is no Co-developed-by: tag.
>
> Documentation/process/submitting-patches.rst says co-authors get a
> Co-developed-by: tag, followed right away by their Signed-off-by:. It als=
o
> says the SOB order should follow the patch's history.
>
> Is a Co-developed-by: tag missing here, or should the SOB order change?
>
> > diff --git a/net/mac80211/mesh.c b/net/mac80211/mesh.c
> > index 8f88141253758..3e1a3273801be 100644
> > --- a/net/mac80211/mesh.c
> > +++ b/net/mac80211/mesh.c
> > @@ -377,14 +377,27 @@ int mesh_add_vendor_ies(struct ieee80211_sub_if_d=
ata *sdata,
> >  int mesh_add_rsn_ie(struct ieee80211_sub_if_data *sdata, struct sk_buf=
f *skb)
> >  {
> >       struct ieee80211_if_mesh *ifmsh =3D &sdata->u.mesh;
> > +     size_t prefix;
> >       u8 len =3D 0;
> >       const u8 *data;
> >
> >       if (!ifmsh->ie || !ifmsh->ie_len)
> >               return 0;
> >
> > +     /*
> > +      * Only search before the first vendor IE: mesh_add_vendor_ies()
> > +      * copies everything from that point onward verbatim, so an RSN I=
E
> > +      * after a vendor IE would otherwise be emitted twice and overrun
> > +      * the beacon allocation.
> > +      *
> > +      * Clamp to ifmsh->ie_len because ieee80211_ie_split_vendor() can
> > +      * overshoot if a truncated ifmsh->ie_len ends mid-element.
> > +      */
>
> [Severity: Medium]
> This is a pre-existing issue, but the truncation this comment mentions
> seems to come from a mismatch between the uAPI policy and the field width=
.
>
> mesh_setup_params_policy in net/wireless/nl80211.c accepts up to
> IEEE80211_MAX_DATA_LEN (2304) bytes:
>
>         [NL80211_MESH_SETUP_IE] =3D
>                 NLA_POLICY_VALIDATE_FN(NLA_BINARY, validate_ie_attr,
>                                        IEEE80211_MAX_DATA_LEN),
>
> copy_mesh_setup() in net/mac80211/cfg.c kmemdup()s the whole buffer. It
> then stores the size_t length in the u8 ifmsh->ie_len without a range
> check:
>
>         ifmsh->ie_len =3D setup->ie_len;
>         ifmsh->ie =3D new_ie;
>
> So any IE blob of 256 bytes or more is cut down modulo 256 without any
> error, and the cut can land inside an element.
>
> Would beacons and peering frames then carry a partial or malformed
> element? When the length is an exact multiple of 256, would they carry no
> IEs at all?
>
> > +     prefix =3D ieee80211_ie_split_vendor(ifmsh->ie, ifmsh->ie_len, 0)=
;
> > +     prefix =3D min_t(size_t, prefix, ifmsh->ie_len);
> > +
> >       /* find RSN IE */
> > -     data =3D cfg80211_find_ie(WLAN_EID_RSN, ifmsh->ie, ifmsh->ie_len)=
;
> > +     data =3D cfg80211_find_ie(WLAN_EID_RSN, ifmsh->ie, prefix);
>
> [Severity: High]
> Is the clamp enough to keep the two helpers' ranges disjoint? The clamp
> exists only here. mesh_add_vendor_ies() still stores the same split resul=
t
> in a u8:
>
> net/mac80211/mesh.c:mesh_add_vendor_ies() {
>         u8 offset, len;
>         ...
>         /* fast-forward to vendor IEs */
>         offset =3D ieee80211_ie_split_vendor(ifmsh->ie, ifmsh->ie_len, 0)=
;
>
>         if (offset < ifmsh->ie_len) {
>                 len =3D ifmsh->ie_len - offset;
>                 data =3D ifmsh->ie + offset;
>         ...
> }
>
> Suppose ieee80211_ie_split_vendor() overshoots to 256 or more. Here,
> prefix becomes ifmsh->ie_len. In mesh_add_vendor_ies(), offset wraps
> modulo 256 instead, so it can pass the offset < ifmsh->ie_len check.
>
> As an example, take a well-formed 511-byte NL80211_MESH_SETUP_IE with
> three elements:
>
> - an RSN element with 252 bytes of data at offset 0
> - an element with 0 bytes of data at offset 254
> - an element with 253 bytes of data at offset 256
>
> The call chain then goes like this:
>
> copy_mesh_setup()
>     ifmsh->ie_len =3D 511 & 0xff =3D 255 (full 511-byte buffer kept)
>
> ieee80211_ie_split_vendor(ie, 255, 0)
>     walks 0 -> 254 -> 256, returns 256
>
> mesh_add_rsn_ie()
>     prefix =3D min(256, 255) =3D 255
>     finds the 254-byte RSN at offset 0 and emits it
>
> mesh_add_vendor_ies()
>     offset =3D (u8)256 =3D 0
>     0 < 255, so all 255 bytes are copied again, RSN included
>
> That is 509 bytes of IEs. ieee80211_mesh_build_beacon() reserves only one
> ifmsh->ie_len in tail_len to cover both helpers.
>
> The skb_tailroom() checks look at the scratch skb, not at the beacon_data
> allocation. If unused optional IEs (HT/VHT/HE/EHT) leave slack there,
> those checks pass, and the final copy writes past beacon_data:
>
> ieee80211_mesh_build_beacon()
>         bcn->tail_len =3D skb->len;
>         memcpy(bcn->tail, skb->data, bcn->tail_len);
>
> Can this still overflow beacon_data the same way as the KASAN report in
> the commit message? mesh_plink_frame_tx() uses the same two helpers. Woul=
d
> it also still emit a duplicate RSN IE in peering frames?
>
> The commit message and the new comment both say the two helpers cover
> disjoint ranges:
>
>   Restrict mesh_add_rsn_ie() to the prefix before the first vendor IE so
>   the two helpers cover disjoint ranges
>
> That doesn't seem to hold for this input. Any of these might close the
> gap:
>
> - compute the offset in mesh_add_vendor_ies() the same way (size_t with
>   the same clamp, or a shared helper)
> - reject setup->ie_len above 255 in copy_mesh_setup()
> - widen ifmsh->ie_len
>
> Would one of them make sense?
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261129171732.1877563-1-piyus%40iiitd.ac.in
