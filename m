Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796729773;
	b=2jW0k3NPQHgVZ0xS0pN2ChexcJ45/vn1BYzIw+3QGDjgDCUwr1NIV9J7PG759l91IkB2
	 7bd2+JpnQEQNmLr4VNTfB0ddjsHCUi+ms8GItCpbovdkI75uInwU1loEg0tgO60utiFw8
	 iWDSwfNWH7lw78pOzYMvBlcf3xKuLnFNKz5cWtCvQgEnxHFmuyI8CnonB0enrx6cvM1nT
	 QldmZ4qF+e4KaPHL9EMwxVhqedTr0Wi8E7vhrocYc6EHwB8c9PIi1NL/d/caCdpdVfSvE
	 XQlWlZBP6GLeIhvqQUwqc67gLWax11awGQvYxdrdpjxH/a6c8ZZ7c6O0kngEjvoBmWA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796729773;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Kfrl8ewCtxf+5M72ZUmZk/SWoyWDZ9kEOpEZRUEoqSg=;
	b=L+BNpCyzWXojAuQGE01l4245Fw8cinL9GNEsXDKhPp4bpk6wNZ69Bhycs1cWJfb67N70
	 B6zsifAa+kIO/lb+aI2vgSuYnkTauPdhDde3feBU50LOLJPcDX8kK9gvrST0Dl/B2e8ur
	 Tkl/LSoAvSBlOmsvtiNy/B9jyfaxo52vMr6SRQcjxe3qc25m/v4n57Rn5jJ+GEnP8a9jc
	 xGpSqkzxS7WAObaC0mzBUs37+d//HMqaXHoAX4Gb77kiizEnar5pfgGVGYsMiM/9AJviC
	 7GOJg9PHmfVKQo21TQrsjMslIoZPvS8xpovNyxFw1g0vnepoMIiGC0z5lk90XOiGU+Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=UKF9l3In;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 007C4606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 11:36:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 007C4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=UKF9l3In
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6b8627e0eb2so5445438a12.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 03:36:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796729771; cv=none;
        d=google.com; s=arc-20260327;
        b=MvR37f7jWSBvSPBmlnZbTR/cJekL3Xt3Qal8K/2woVanFJ5g1YsZaIdEm5KWuMe9xc
         mzZsAgxTP7ZBiiofpAU9/x7k+a41Je4Pj8LEo5NiedahjlG6L0jRrKo6Gc4a5v3sIanI
         /+AKf0c36R/XtlBT6/FJeSnGUzVQuTCriyCV9tv6dPXfFffJwJ1w79iu1W8VjzP/R1My
         X3ptEMXWcYyFd8jp2isZc2IyEHBhJPHE0tgyeN/toF6LxMmf8vNThupQrrtNipo9Ekjy
         7uJv92YiNRB90yy6HYDxtAhXxDD2GoJ2/HULRFZeOnbxYpySnXD3JcTimjurUcvBaH63
         DM6w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Kfrl8ewCtxf+5M72ZUmZk/SWoyWDZ9kEOpEZRUEoqSg=;
        fh=M4X4Vsl+0TGMjTvjNP7BHniV8z7I2DGet4b8HBS3OEE=;
        b=QlfVV2JK0HZs9FRbnem5xudurmfofLYpHjINnH1AghXALftBJp5vm9/ltHM6YdicY+
         gf8L1HGpuL0IL+r2hXrE/9s/+2fVSD/rSLG3vbksW7UFbSmHRB3RaTR5bGjrM3ihBdbn
         /SAYv+408XklB00PqSiEBLANumzmxSRJoGshxNcbxLqdAnRa500vtFXR3RlAg/dLkMOo
         qIhH5ux1vxaE5DOdWjiNtTdh63BfDdmLNQQ7rPxeQYZK9waiUe5zZD+6j3EfZ3zeIxsK
         nbrpyQcEAltKWqp+oKs7I8uugaeeb+wbUmWvUClXQzFuQAcWanH/EaEJP5F0GieSeEMR
         0Yzw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796729771; x=1797334571; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Kfrl8ewCtxf+5M72ZUmZk/SWoyWDZ9kEOpEZRUEoqSg=;
        b=UKF9l3In61neycl30OioquRDtCMDPgtkmpLtWLQvMGSE/xTkyPgF4UaoCTwtFjBhOy
         arCrjuOFIq9+ktiyR+9u8UiC9co71iB2tXdiZjrIkctbZGbiUiJ37L+EA+4GEmTysOdw
         eHeB1a28j0U+/o0iVpB5kMP7hseYekedi6bYY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796729771; x=1797334571;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Kfrl8ewCtxf+5M72ZUmZk/SWoyWDZ9kEOpEZRUEoqSg=;
        b=xVL7bcvyOAvArRbjU5JaGHrOco4TnH7VtGOjgLZUfeaDReqSvC8X1S/U7dp9qyQpB1
         yJNIqYttYNAkqkiXo9kDhGmd1J378dOc8uimbiTppZyQhXkGFt9Qx1glFlckPkUTGF+v
         lqaVWJbaj07HMm0dJdujKHj8AsWF9PuNxHzzYA062pRbfW6wYxg9RWbFsyQdqUogaBpM
         UGLA61B+Iysgmv30fcNwxB1jeqbysO9y7ddK+JeCbR97BGS3f32yFFj+k5kP9ZRKah5/
         DD9oJTO/BY2lYuCAuHJfVArX8rU25F6FSegAWwxmp/QmbvsBybMBJruvVKMkrcdNEXo0
         Pjug==
X-Forwarded-Encrypted: i=1; AL+hErHXc0PFB1G1uYWoKw+0S2NBx+7NsJc9mfs8TpG7wIdnTWULfC64Ahv1EaCCHqrtNipGSBXBkwJji2QN5j4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHDOocS8m3abhJzh6IeZ65b6shFPY1u0CDHeTY4kFFFaV+cEAfk
	rfam8s/bATMwRCuYhu4gvnpA56GppJvzWMU1cv5+PaxmcUbuVEoGHcoV/+INXzgFWt33gZ9M8ha
	W2mFGtSaphPMzL1fjcHpguttRGfgk/+NRX7IYNkaIkw==
X-Gm-Gg: AZFdTZcDm5wH1oeivKdQZczOHkPa0MKvPva1ERo7Z6ba/uadxELt4LjnJ8wNqEo/T8L
	4crKYVtbBBoKP6x/2GxFY+yohNCCS+bjssxGtIV7HF/f7ye2PCQ76Wr1SQBt28D5u0yVlNXU9Df
	NCxZ/MpRqOD3wBb3Qp9ehiO/IDwRBPw+BTE1+t9PDiyu5yPaGMrSTnY1e/ujzi+CKENCc/XLfuc
	/ImueCWJARlifmzBZM1DD6dAzvuU329/IPy4pjhKnoSQUsi85BR09GG3BpjlplBpRm3RxQfkcB1
	/6KC48EEZtGEnqBo8qaEGJ+ZLN6LfoScVgPcSekIfU6Dg2WG2IRQFydWY5qwKmP56EyLZWmQv3P
	x2DUTNASQbupe+v+O98kLlJXkUJD1LEauK1Pzu1CmPD/jVvQBTKAY3YSRCVrYojbG3y2913Ozsb
	qsIB8zqUzibDnNZOJnGrVcXUk9rsqHW71r+1st3trRNhmSDju7pIn8BNI=
X-Received: by 2002:a05:6402:5106:b0:6b7:b872:27c0 with SMTP id
 4fb4d7f45d1cf-6bcc226318bmr8831263a12.44.1796729771349; Tue, 08 Dec 2026
 03:36:11 -0800 (PST)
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
 <CADq=QSyGSevkyxVBEz39X1nf3JQc02V5DaqXMma6sshCSri2Zw@mail.gmail.com>
In-Reply-To: <CADq=QSyGSevkyxVBEz39X1nf3JQc02V5DaqXMma6sshCSri2Zw@mail.gmail.com>
From: Piyus Kedia <piyus@iiitd.ac.in>
Date: Tue, 8 Dec 2026 17:06:00 +0530
X-Gm-Features: Aa3M54onEWFL1x-JU2_5sD31KLA5abQZ3xF6ACqBuv3R1eT0_zjCWzyFwlqyjKE
Message-ID: <CADq=QSyiZxOzaDrwCSwCibvF7UgEov6ZQtXdBJrZd-md3dSb-w@mail.gmail.com>
Subject: Re: [PATCH wireless v3] wifi: mac80211: mesh: avoid duplicating RSN
 IE after vendor IEs
To: netdev-bot+sashiko@kernel.org
Cc: johannes@sipsolutions.net, linux-wireless@vger.kernel.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, kapil@presceralabs.ai, 
	stable@vger.kernel.org, kuba@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Posted in a wrong thread. Extremely sorry about this.

On Tue, Dec 8, 2026 at 5:02=E2=80=AFPM Piyus Kedia <piyus@iiitd.ac.in> wrot=
e:
>
> Sorry, we somehow missed this email.
>
> > Do the two helpers still use the same boundary when the split position
> > is 256 or more?
>
> No.  The u8 offset in mesh_add_vendor_ies() wraps and the RSN IE is
> copied twice even without a vendor element, as you describe.  With
> your 511-byte layout v2 still writes past the beacon here, and so does
> the reproducer from our original report, which takes the same route.
>
> > Could the u8 truncation itself be removed instead?
>
> Yes.  v3 makes ifmsh->ie_len and the lengths in both helpers size_t
> and drops the clamp, so it no longer depends on the separately posted
> "wifi: mac80211: store the mesh IE blob's length without truncating
> it":
>
> https://lore.kernel.org/all/20261208112510.4039322-1-piyus@iiitd.ac.in/
>
> Best,
> Piyus
>
> On Mon, Nov 30, 2026 at 10:51=E2=80=AFPM <netdev-bot+sashiko@kernel.org> =
wrote:
> >
> > Thank you for your contribution! Sashiko AI review found 2 potential
> > issue(s) to consider.
> >
> > Critical: 0 =C2=B7 High: 1 =C2=B7 Medium: 0 (1) =C2=B7 Low: 1
> >
> > If you believe none of the issues are legitimate, please reply to each
> > issue of Medium severity or higher and explain why the AI is wrong.
> > If any of them are legitimate and you plan to respin, please let patchw=
ork
> > know by including "pw-bot: cr" as a separate line at the end of your re=
ply
> > (one such reply per series is enough).
> >
> > - [High] The fix is incomplete.
> > - [Low] The Signed-off-by chain does not show what role Kapil Vaswani
> >   played.
> >
> > Pre-existing issues:
> > - [Medium] The uAPI policy and the internal field width disagree.
> >
> > --
> >
> > wifi: mac80211: mesh: avoid duplicating RSN IE after vendor IEs
> >
> > This patch limits the RSN element search in mesh_add_rsn_ie() to the pa=
rt
> > of the mesh IE blob before the first vendor IE. The goal is that
> > mesh_add_vendor_ies() and mesh_add_rsn_ie() no longer both emit the sam=
e
> > RSN IE. The split offset is also clamped to ifmsh->ie_len, because a
> > truncated u8 ie_len can end in the middle of an element.
> >
> > Link: https://lore.kernel.org/all/20261125043805.883952-1-piyus@iiitd.a=
c.in/
> >
> > > Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
> > > Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
> >
> > [Severity: Low]
> > This isn't a bug, but the From: author is Piyus Kedia, the first
> > Signed-off-by is Kapil Vaswani's, and there is no Co-developed-by: tag.
> >
> > Documentation/process/submitting-patches.rst says co-authors get a
> > Co-developed-by: tag, followed right away by their Signed-off-by:. It a=
lso
> > says the SOB order should follow the patch's history.
> >
> > Is a Co-developed-by: tag missing here, or should the SOB order change?
> >
> > > diff --git a/net/mac80211/mesh.c b/net/mac80211/mesh.c
> > > index 8f88141253758..3e1a3273801be 100644
> > > --- a/net/mac80211/mesh.c
> > > +++ b/net/mac80211/mesh.c
> > > @@ -377,14 +377,27 @@ int mesh_add_vendor_ies(struct ieee80211_sub_if=
_data *sdata,
> > >  int mesh_add_rsn_ie(struct ieee80211_sub_if_data *sdata, struct sk_b=
uff *skb)
> > >  {
> > >       struct ieee80211_if_mesh *ifmsh =3D &sdata->u.mesh;
> > > +     size_t prefix;
> > >       u8 len =3D 0;
> > >       const u8 *data;
> > >
> > >       if (!ifmsh->ie || !ifmsh->ie_len)
> > >               return 0;
> > >
> > > +     /*
> > > +      * Only search before the first vendor IE: mesh_add_vendor_ies(=
)
> > > +      * copies everything from that point onward verbatim, so an RSN=
 IE
> > > +      * after a vendor IE would otherwise be emitted twice and overr=
un
> > > +      * the beacon allocation.
> > > +      *
> > > +      * Clamp to ifmsh->ie_len because ieee80211_ie_split_vendor() c=
an
> > > +      * overshoot if a truncated ifmsh->ie_len ends mid-element.
> > > +      */
> >
> > [Severity: Medium]
> > This is a pre-existing issue, but the truncation this comment mentions
> > seems to come from a mismatch between the uAPI policy and the field wid=
th.
> >
> > mesh_setup_params_policy in net/wireless/nl80211.c accepts up to
> > IEEE80211_MAX_DATA_LEN (2304) bytes:
> >
> >         [NL80211_MESH_SETUP_IE] =3D
> >                 NLA_POLICY_VALIDATE_FN(NLA_BINARY, validate_ie_attr,
> >                                        IEEE80211_MAX_DATA_LEN),
> >
> > copy_mesh_setup() in net/mac80211/cfg.c kmemdup()s the whole buffer. It
> > then stores the size_t length in the u8 ifmsh->ie_len without a range
> > check:
> >
> >         ifmsh->ie_len =3D setup->ie_len;
> >         ifmsh->ie =3D new_ie;
> >
> > So any IE blob of 256 bytes or more is cut down modulo 256 without any
> > error, and the cut can land inside an element.
> >
> > Would beacons and peering frames then carry a partial or malformed
> > element? When the length is an exact multiple of 256, would they carry =
no
> > IEs at all?
> >
> > > +     prefix =3D ieee80211_ie_split_vendor(ifmsh->ie, ifmsh->ie_len, =
0);
> > > +     prefix =3D min_t(size_t, prefix, ifmsh->ie_len);
> > > +
> > >       /* find RSN IE */
> > > -     data =3D cfg80211_find_ie(WLAN_EID_RSN, ifmsh->ie, ifmsh->ie_le=
n);
> > > +     data =3D cfg80211_find_ie(WLAN_EID_RSN, ifmsh->ie, prefix);
> >
> > [Severity: High]
> > Is the clamp enough to keep the two helpers' ranges disjoint? The clamp
> > exists only here. mesh_add_vendor_ies() still stores the same split res=
ult
> > in a u8:
> >
> > net/mac80211/mesh.c:mesh_add_vendor_ies() {
> >         u8 offset, len;
> >         ...
> >         /* fast-forward to vendor IEs */
> >         offset =3D ieee80211_ie_split_vendor(ifmsh->ie, ifmsh->ie_len, =
0);
> >
> >         if (offset < ifmsh->ie_len) {
> >                 len =3D ifmsh->ie_len - offset;
> >                 data =3D ifmsh->ie + offset;
> >         ...
> > }
> >
> > Suppose ieee80211_ie_split_vendor() overshoots to 256 or more. Here,
> > prefix becomes ifmsh->ie_len. In mesh_add_vendor_ies(), offset wraps
> > modulo 256 instead, so it can pass the offset < ifmsh->ie_len check.
> >
> > As an example, take a well-formed 511-byte NL80211_MESH_SETUP_IE with
> > three elements:
> >
> > - an RSN element with 252 bytes of data at offset 0
> > - an element with 0 bytes of data at offset 254
> > - an element with 253 bytes of data at offset 256
> >
> > The call chain then goes like this:
> >
> > copy_mesh_setup()
> >     ifmsh->ie_len =3D 511 & 0xff =3D 255 (full 511-byte buffer kept)
> >
> > ieee80211_ie_split_vendor(ie, 255, 0)
> >     walks 0 -> 254 -> 256, returns 256
> >
> > mesh_add_rsn_ie()
> >     prefix =3D min(256, 255) =3D 255
> >     finds the 254-byte RSN at offset 0 and emits it
> >
> > mesh_add_vendor_ies()
> >     offset =3D (u8)256 =3D 0
> >     0 < 255, so all 255 bytes are copied again, RSN included
> >
> > That is 509 bytes of IEs. ieee80211_mesh_build_beacon() reserves only o=
ne
> > ifmsh->ie_len in tail_len to cover both helpers.
> >
> > The skb_tailroom() checks look at the scratch skb, not at the beacon_da=
ta
> > allocation. If unused optional IEs (HT/VHT/HE/EHT) leave slack there,
> > those checks pass, and the final copy writes past beacon_data:
> >
> > ieee80211_mesh_build_beacon()
> >         bcn->tail_len =3D skb->len;
> >         memcpy(bcn->tail, skb->data, bcn->tail_len);
> >
> > Can this still overflow beacon_data the same way as the KASAN report in
> > the commit message? mesh_plink_frame_tx() uses the same two helpers. Wo=
uld
> > it also still emit a duplicate RSN IE in peering frames?
> >
> > The commit message and the new comment both say the two helpers cover
> > disjoint ranges:
> >
> >   Restrict mesh_add_rsn_ie() to the prefix before the first vendor IE s=
o
> >   the two helpers cover disjoint ranges
> >
> > That doesn't seem to hold for this input. Any of these might close the
> > gap:
> >
> > - compute the offset in mesh_add_vendor_ies() the same way (size_t with
> >   the same clamp, or a shared helper)
> > - reject setup->ie_len above 255 in copy_mesh_setup()
> > - widen ifmsh->ie_len
> >
> > Would one of them make sense?
> >
> > --
> > Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/pat=
chset/20261129171732.1877563-1-piyus%40iiitd.ac.in
