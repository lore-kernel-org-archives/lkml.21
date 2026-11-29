Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795974044;
	b=xwd/6xqo25RJs8sim5CTAalYgM6olKBJuwuSqEWK1p01zb37AEQVt7nzYvdrugbqp7Eo
	 CFRSHr/OG/ddBg/A3Pe9yZbq/uMfSqIssKP87dZ38RFi517j8eUIY3C6f47w6zlfiJ9TD
	 bU/pdn01cVaIdzeudFB3i/0A7JhpVvE5hqeZ0TDqL9qtwDYSitcmDRhF2kdfnY/7EK29F
	 2et+5tbiB32TIPRS3osDRhy4Nv4zLoltq79Htmf1CLn2LkpkUNtZUz3bJIXr37gb+w8pU
	 iHyVTaJ4FBKPtPWL9t4iFgnu4nl6P9xxQshrsl7MBqYozPalB2lPeH4gRW7hrsTzSew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795974044;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=tHtViJJsVpO7ochSSDMwQjvEK9IB3st1eAn9hl774cE=;
	b=KrcpLG0jqK+/BW9s+UmmsksNzDjc1f0/XLGDKmwnHrtFu05z+XMYVrh5Own8K5+yN/XB
	 NxONVIF2EeUJtM68bA50Q2D37kZVmoZTRiWVkjLQFMrGdbm03ibh2FOJiBLRXPQiygyNr
	 SVHjpDamwp6hteK3aPnA74mzm9lgqvR8BJi+zOlGI2cfXPg0AcoCY5G8FE7S0yIJMJPcX
	 CX/T1TwbKXdUP4Tj3D4oE8EOQez36s5R+Bxm6iDya7j7MifFqMu1eEJlxt08uqsicxEgL
	 CqXi18t69sxM4Ug1VxlNA0B8DZprDGB51trp2Cm8IxG3axwL+gSaZ1Qet/HWGzJ97VA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=hTt1uvnj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F832606A323
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 17:40:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F832606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=hTt1uvnj
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6b894a5ce3dso4462934a12.2
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 09:40:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795974042; cv=none;
        d=google.com; s=arc-20260327;
        b=Aly/ht79kvQ01RMPf4i+oI/KcGsjpgl3rsh0kNyH8RR1JQKhcOdact3EV/uoACI8WC
         pxxl3WiBwHFPpgSxvi4D+cbebHvjUKv5/ewLanxwxF7CQ2z+vxHYqXl5r27JXm93t5oN
         RdHhN5LxRmAAqtAYTiFAiBpHUcFkGisbEXrPKTR1qYkxYseoEO3Q37c2mO4mQ0BnTkN8
         7itHti8oSkirLdv+R/wnsNajp9OW+/tndLpjdmNfqJMxErvn1CtaIVwz/mJqvmW5jjBc
         QYwK3GlQXQ0k4oRNMR0AOO/ZfIO/6R0fCnFk7SPzXAXYYK1fge5DKldtMXo8+OKrRx/u
         Qkog==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=tHtViJJsVpO7ochSSDMwQjvEK9IB3st1eAn9hl774cE=;
        fh=F3UelprcvnQK3e7Gxj03HHc6+t0M2ad1rMnnfQ7HbsU=;
        b=bY/WrDYA3ZSf4ZDEuCZY+P1DHcgPFQqw+7sL5DnxyO5X1ugrhDvGeZcFo4gkWaR713
         2PV4xFpIYlnHBkg+SneiZdYD1iwrEoLb7zSHlE9AC6kiQEpge++WSSdyukyATMQ321qs
         2QK2DM+rkKm19wJ67FGC0iMgeDpW01V+VS8vRKwCD/YYToMm62HnauzlYrlXyIo03PH7
         x3Ytrxch1wywAC56/w1AycN7CskAA10w4WuPoix/L91GBQoNdWw53xyMEzxzfUlNEleg
         mcTFGUjOvWk5TKHhleGrf0FpLbMHdJWvbK+JzBROfi3/HdIYhWdaMbPSYxqB/UQq6Za3
         YB8A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1795974042; x=1796578842; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tHtViJJsVpO7ochSSDMwQjvEK9IB3st1eAn9hl774cE=;
        b=hTt1uvnjRnJ1pZLFfc+gL5lvRp4Ab1quikjbLWGVt97LE+w8c/luwjh+YSuTbwfBZH
         LhOCXo6k3coiv9iv1Jpee4ojeHLgGBFSvpzK3g/jIlTtyPzxb3KILDOd8jhcL0bTEyCS
         wo4SeVAHQFF0Q+dbQaOOZryV6ljC4TegPNEdI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795974042; x=1796578842;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tHtViJJsVpO7ochSSDMwQjvEK9IB3st1eAn9hl774cE=;
        b=I4OZvWh7vRem/x0PVQsB9lEQ7VOuqYwpOWXA6PyP0NAfK9oOY4F/v+g/DzxeuDuFsK
         9X/u3EhF00+eq6du4PjOevQRyWhpg+MFWSU3zMgCnFIWfODU499GrgN9v+E6uaAqDckm
         3fkNS3QuolVQ0rLFf0YJvL3Qmx41w3/zH2VMdREwkCe0S4UvnTUgjnoSSPWftrXZaown
         Flo0PL9zZggAKTLzciD/En+bwmeyvegZsNCt29cdvmQsy+02JJtEevhzB3yI9MPzdvBY
         rp3lFZeG7kxhmZi7kvOGfA/P4wwV5IuEti3bD/Ob0z8FUEK27QYtM3LiPKwKOCV/oRzd
         gfYw==
X-Forwarded-Encrypted: i=1; AL+hErGChuUPWtANof79nDhDrQC2IgW8UKR7Y7wcw7W9abWYThXMjRfgtNeZhhX7ccNP7XceQuGE4LgpJRP52V8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8rAmy8Nb0BIdpgp5ZFuP2mTY6aT1LB+dAhKYmovT/M3ijKilNx
	JvYsxZCSn115quu/jr/FOCbDiL1mrG7hAULDcBNwWgIZ//obChhkyB8sokn9TfP7acR8hLuEskm
	mywIUY2GYn75f8ymAued0NcmSWQDuID+R2zjtek5z1Q==
X-Gm-Gg: AZFdTZf0kuHp+8t0K22W9Iqqt5XJzGOB5bQcNUyItbjYMJGmDUmJxolrSc3tpLHGgY5
	gV71ntFixbLv2F2gUaMDY0TFAak+koAg6w52sB7KnVvkMiUbyLemcDU13KPfR8xudoQFu0WM+uT
	K830otbZWMXZ2k6Kzq92f3E7hSSjbTgpxEl1Zg3UsjTP1eib/E5EOIe852g/nDgw8fNiOPCNguL
	+rRnDTJQuRuRmbWKSN+C4fbNUOJNouPRAxuVINy/K7SlTMy2h+mhhW6kbOpbAPtzfaUucYFjAss
	JeavQiJUpecaaX+TItaYcxr893vEJFP4m+cP5Ja50O9Go1nof93AmRW/Hv9rTnJQrDBWd3Fb+JX
	Lg8ka5XXF25Is8F0pSsLBJXtnUa9hgGvH3Qn6WEfIq4lQrZYZ58hy0gjs0UwSyXRvR/5tQzgG/M
	HdwU782p0C+cYFcgoqajWuXQPezrof9Yivgq6IEXl+aJybpew5HgobqBM=
X-Received: by 2002:aa7:d94a:0:b0:6b4:2960:d38e with SMTP id
 4fb4d7f45d1cf-6ba37e874dcmr17141505a12.26.1795974042422; Sun, 29 Nov 2026
 09:40:42 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124003526.78471-1-piyus@iiitd.ac.in> <20261124003526.78471-2-piyus@iiitd.ac.in>
 <ac39fb1720fc03069317f8a74aa0f34d86db2e30.camel@sipsolutions.net>
In-Reply-To: <ac39fb1720fc03069317f8a74aa0f34d86db2e30.camel@sipsolutions.net>
From: Piyus Kedia <piyus@iiitd.ac.in>
Date: Sun, 29 Nov 2026 23:10:32 +0530
X-Gm-Features: Aa3M54qxn3bBLYEHAMHXf21pSJAt-pwUYdMenrkhNTAbF94rdNp7QwVCcPeHZas
Message-ID: <CADq=QSwzYDiqmrnVtFAT791p0EfsYXaFv4CvcDNyudbMR7f2Og@mail.gmail.com>
Subject: Re: [PATCH wireless 1/2] wifi: mac80211: do not copy the mesh RSN IE
 twice into the beacon
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Kapil Vaswani <kapil@presceralabs.ai>, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Johannes,

Sorry for the delay. We have submitted another patch by condensing the
commit message and the comments. The link to the patch is as follows:
https://lore.kernel.org/all/20261129171732.1877563-1-piyus@iiitd.ac.in/

Please let us know if this is OK.

Thanks and regards,
Piyus Kedia
Kapil Vaswani


On Tue, Nov 24, 2026 at 7:32=E2=80=AFPM Johannes Berg <johannes@sipsolution=
s.net> wrote:
>
> On Tue, 2026-11-24 at 06:05 +0530, Piyus Kedia wrote:
> > ieee80211_mesh_build_beacon() budgets the user's extra IE blob once:
> >
> >       tail_len =3D ... +
> >                  ifmsh->ie_len;
> >
> >       bcn =3D kzalloc(sizeof(*bcn) + head_len + tail_len, GFP_KERNEL);
> >
> > but two of the builders that fill the tail draw from that blob.
> > mesh_add_vendor_ies() emits everything from the first vendor IE to the
> > end of it:
> >
> >       offset =3D ieee80211_ie_split_vendor(ifmsh->ie, ifmsh->ie_len, 0)=
;
> >
> >       if (offset < ifmsh->ie_len) {
> >               len =3D ifmsh->ie_len - offset;
> >               data =3D ifmsh->ie + offset;
> >               ...
> >               skb_put_data(skb, data, len);
> >
> > while mesh_add_rsn_ie() searches the whole blob:
> >
> >       data =3D cfg80211_find_ie(WLAN_EID_RSN, ifmsh->ie, ifmsh->ie_len)=
;
> >
> > A blob that begins with a vendor IE therefore has its RSN IE emitted
> > twice - once inside the verbatim vendor range, once on its own - and th=
e
> > tail copy runs past the allocation:
> >
> >   BUG: KASAN: slab-out-of-bounds in ieee80211_mesh_build_beacon+0xe3f
> >   Write of size 479 at addr ffff88805ca1887b by task syz-executor
> >    __asan_memcpy
> >    ieee80211_mesh_build_beacon          net/mac80211/mesh.c:1110
> >    ieee80211_start_mesh                 net/mac80211/mesh.c:1187
> >    ieee80211_join_mesh                  net/mac80211/cfg.c:3330
> >    rdev_join_mesh
> >    __cfg80211_join_mesh                 net/wireless/mesh.c:214
> >    nl80211_join_mesh                    net/wireless/nl80211.c:15399
> >
> > One NL80211_CMD_JOIN_MESH carrying such an NL80211_ATTR_IE is enough.
> >
> > Confine the RSN search to the non-vendor part of the blob, so the two
> > builders cover disjoint ranges and their total cannot exceed the single
> > ifmsh->ie_len the beacon was sized with.  The blob reaches us having pa=
ssed
> > validate_ie_attr(), which walks the element chain and requires it to en=
d
> > exactly at the end of the attribute, so the split returns an element
> > boundary that is not past ifmsh->ie_len.
> >
> > An RSN IE placed behind a vendor IE is still emitted, as part of that
> > verbatim vendor range; nothing that a well-formed configuration sends i=
s
> > dropped.
> >
> > How this was found: by AI-driven fuzzing built on top of syzkaller.  It=
s
> > analysis was checked by hand against the code, the fault was reproduced=
 on
> > net.git main under KASAN, and the patched kernel is clean on the same
> > reproducer with ordinary secure-mesh beacons unaffected.
> >
>
> Please write a better commit message. This is *mostly* just stating the
> obvious, as LLMs always do.
>
> johannes
