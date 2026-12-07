Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796653764;
	b=mfxL7Fgw8R1bH5m6ETEXJva9B13x2jWRan6q8MIBtjkotRIFf3AQmR8SU4mrwH0NMKwd
	 L0K2ah0/24rNkNPoJ6AtAhBe0RPsAb+ZV8jgs5xtnkLZgV1uA8VVWmU96uB3yTwhV7gHT
	 pIdOvgdDAt11U+YX3kaG0FtGXfHKhoxG7tNpWkhlmT13/Gr7kZso+XAcszG8omIqhTAFo
	 9Na/zKIxIHywDsy2QkpqsoMXbEpoO14+lPidGG7TGLmHx3DUH2TyvKu1E8uinqbTgoOTK
	 xXaiwlqNlFjJzktNlEievBqWi84cce1pq9Nf9sC4ckx6DCxv2onmwNsdfgdQGnmWQIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653764;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=+M8F9sXFob/3r1PmE8U6bN0NNINv/I/axbPAjBbPsO0=;
	b=XWx9NtATKbkf0Z86MtvJjsaBWgGBp2Z3kVey/yqydP3leRynWkXK4A1nDNFbY4T0lpvx
	 kHElHtebNYAtz/TnfYAVFTEvMAXjQnw7d+npxnwZEJIyDt8w+6RYcEjES9cSUcOXw2b3x
	 mW5OX4wqU4mYT4HGoMVKUzI1gyPPxYHx6Iu+axJeWRW0nxU4M5dKD75ttC+vbjNxhR7HC
	 CeqqxgwffGjO5YhqMfIcCy8YgaQDdY89lFLWsXuqFduf8NNJJilWOTfnaHHwlpmTQb4dT
	 PZBwTTnfhpZgafufsPV89mTsfAMRorMyoWgerQgpFWoGXcmd1AJuViRwbDrtNqYMQeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=amutable.com;
	spf=pass smtp.mailfrom=amutable.com;
	dkim=pass header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=H9SbZUEi;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82D2F606A322
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 14:29:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82D2F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amutable.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amutable.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=H9SbZUEi
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4a5177d78c7so34563765e9.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 06:29:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amutable-com.20260707.gappssmtp.com; s=20260707; t=1796653762; x=1797258562; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=+M8F9sXFob/3r1PmE8U6bN0NNINv/I/axbPAjBbPsO0=;
        b=H9SbZUEi0wTYPhG1+zx9tWAR+Fh6AzbOoORY3d6uHEhKwr2rpCPRUKYMVmK+n+Pfjv
         dwJ+gEXnL7DrsJXODBpoQWh1xJf7LAxp8m38JXZzd4j8Ta0VeCOmwJMQuJ/5jS9f0tNI
         RUr/51oA0Eqz+3YygIvrbNSm3YN2mMomNLiY7Bpn1Y3T2gdjaVDvC9ZIggJZGonVuqbm
         Yf8n+Ro+sRM/mXoi0Eg1dUiU3mWVR3rt8rV3e5CbPdoOgnwwJ14HEB3GcON7aKbD7ECG
         1C3WGGO19fgMLaD6K3xG+IDPCm2nr8ckqC0nVh3WFPF3nPDKZbLpFK+eC9MsfkFMeywT
         riKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796653762; x=1797258562;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+M8F9sXFob/3r1PmE8U6bN0NNINv/I/axbPAjBbPsO0=;
        b=W+IPLhDGw9LxszfKIqXW3JsTTw/Nr6pJlEdQz5q/sK9//ec4JWZ/OhdeKTeHC/O2fo
         CreTrIqXazhZmVIimLHYMjiq3FoNUn5jNkFZgkPSYEGd8v3+YMmoskWhPU/OIvS7QQ06
         4ImxJHZcNApT/AtURlHf4J4lcLTcc1DQld/D8Hg9hIlm5VRChtkltfF3IKLtg78LB8lm
         NeEhTScxw3bCKbOtccKlRiX96cD/Hb1AVJYHAuBhkvXGkGbHOJHWgO5PgsWno2EGsCck
         HPp0BgY/OHGAANwlAUBh5YJa7u5J/ZJhhXsS40ri3/EMnLaMxKj9i6+ecEC4hnl32bDY
         mDJA==
X-Forwarded-Encrypted: i=1; AL+hErEML5+LPCXG+thH2gJvMAnqdPLko/7mC4g/FiTKueUoDU1sNqrD0k09CjopM6PeuZdAYlFNkQktyWXsrNA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9om3G9EC2yyEGalAoe7vL3Nvg9d4F7H7Z79w/+XwCIyT9RdVPM
	eUeL3f/vtVu/SH7euPhVhJKTJ49LZkaWHx1pKvrh93/8x726YDm++PkbsaNrkWwdckceDpZ5LKL
	vTcE4xoYX
X-Gm-Gg: AZFdTZdZnB1pivl52MMD+58VzyWzf5otM98PcajdClpgG79AbmgJVpAvvAsUMv2f5s2
	CU3ulHX3FAYo/+eBWyZl1j4EwlGqALo/XCxtvsBhDI/APAIEejOVPX6glGsXBuP7udFb0jL3XYj
	Cxpa6PEpWkpP7r88JnN0rOJaphkEDnXxPZH4xjOqd3L7CpBEJG/rOECH0Z/NEfcgkLeyxS3Bxjr
	hplEDFqf6ghyPgIlFhIyvFw1eekn4rLA6mgSn2ut9fxeJk0gy8iOkVniY7puh2rSFCcQ/+RzzKY
	Kr2bCTT3N4dw1VNONTb3S3lxuTG4+E/nrmr5pT+vcjw6F/y9pFdF5bDR/Etdfi90K3NiBAxFbeD
	xqwpLfHYlBUzpZv1Zx2W+SvJetHJ7ky/EFwMuyhoIfeq4iFmn3wx8goqmRPgXAinGPK8VFCdXSU
	JU2HNbjCXQMDubPXVokGAiGpQ23eccV4L72PMz7vUZ9a3BBqPkc4ZQKyU7NwkWK3Q2gSXuz43Ba
	frLK7Z4UuJxTpYsDK9qumVowrMLMJ5sp2QXllqnlxGLfa9/KW2xX5w+fA/xhCSqLv6BS2xVcPJL
	fCXBjvxHkvd/aSuwL5vhCqS/YtGqobAbGZBtdkHv2Y4Q9+kEQ9XR+C20mGTs3GUvr3FFY44nZvb
	ko9dQMjtsRVBqKXwK3KY+lKrHdJkjo4oHBMklHCrBr4YVoq5Hrp8q8+2b
X-Received: by 2002:a05:600c:620b:b0:4bb:c9f8:aeb with SMTP id 5b1f17b1804b1-4bbeb6ece1bmr197948245e9.1.1796653761931;
        Mon, 07 Dec 2026 06:29:21 -0800 (PST)
Received: from ?IPv6:2003:cf:572c:2800:b917:6cf0:14d0:3cb2? (p200300cf572c2800b9176cf014d03cb2.dip0.t-ipconnect.de. [2003:cf:572c:2800:b917:6cf0:14d0:3cb2])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00890f4sm404061985e9.8.2026.12.07.06.29.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:29:21 -0800 (PST)
Message-ID: <70ae462e096720ad818dd69bd4f55af233e892c6.camel@amutable.com>
Subject: Re: [PATCH v2] userns: skip id map lookup for init_user_ns
From: Alexander Mikhalitsyn <alex@amutable.com>
To: Li Qiang <liqiang01@kylinos.cn>, Christian Brauner <brauner@kernel.org>
Cc: Jan Kara <jack@suse.cz>, Seth Forshee <sforshee@kernel.org>, Alexander
 Viro	 <viro@zeniv.linux.org.uk>, Bradley Morgan <bradley.morgan@linux.dev>,
 	linux-fsdevel@vger.kernel.org, containers@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Date: Mon, 07 Dec 2026 15:29:20 +0100
In-Reply-To: <20261205095025.185272-1-liqiang01@kylinos.cn>
References: <20261205095025.185272-1-liqiang01@kylinos.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Sat, 2026-12-05 at 17:49 +0800, Li Qiang wrote:
> Converting a UID, GID or project ID in init_user_ns calls
> map_id_down()/map_id_up(), executes smp_rmb(), and walks a single
> immutable identity extent. Return the input directly in the six
> make_k*() and from_k*() helpers when the namespace is init_user_ns,
> avoiding the call overhead and barrier. For (u32)-1, this returns the
> same value as a failed lookup.
>=20
> An earlier equivalent version measured on a 256-CPU Hygon C86-4G
> running a 6.6 kernel with user namespaces and return thunks enabled
> gave:
>=20
> =C2=A0 Workload=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 Baseline=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0 Patched=C2=A0=C2=A0=C2=A0=C2=A0 Delta
> =C2=A0 getuid()=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 141.8 ns=C2=
=A0=C2=A0=C2=A0=C2=A0 128.5 ns=C2=A0=C2=A0=C2=A0=C2=A0 -9.4%
> =C2=A0 getresuid()=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 366.1 ns=C2=A0=C2=A0=C2=A0=
=C2=A0 326.6 ns=C2=A0=C2=A0=C2=A0 -10.8%
> =C2=A0 setfsuid(-1)=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 167.1 ns=C2=A0=C2=A0=C2=A0=C2=A0=
 141.6 ns=C2=A0=C2=A0=C2=A0 -15.2%
> =C2=A0 fstat() on tmpfs=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0 437.4 ns=C2=A0=C2=A0=C2=A0=C2=A0 413.0 ns=C2=A0=C2=
=A0=C2=A0=C2=A0 -5.6%
> =C2=A0 fstat(), 256 threads=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 447.3 Mop=
/s=C2=A0 485.3 Mop/s=C2=A0=C2=A0=C2=A0 +8.5%
> =C2=A0 fstat() in a child userns=C2=A0=C2=A0=C2=A0 437.6 ns=C2=A0=C2=A0=
=C2=A0=C2=A0 437.6 ns=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 0.0%
>=20
>=20
> Signed-off-by: Li Qiang <liqiang01@kylinos.cn>

Looks good to me.

Reviewed-by: Alexander Mikhalitsyn <alex@amutable.com>

> ---
> Changes in v2:
> - Drop the two three-argument wrappers. Check for init_user_ns in
> each
> =C2=A0 conversion function so the fallback uses that ID type's map (Alex)=
.
> - Drop the long comment (Alex, Bradley) and clarify the (u32)-1 case
> =C2=A0 in the commit message.
> - Identify the 6.6 kernel used for the v1 measurements.
>=20
> v1:
> https://lore.kernel.org/r/20261204064759.49001-1-liqiang01@kylinos.cn
>=20
> =C2=A0kernel/user_namespace.c | 24 ++++++++++++++++++------
> =C2=A01 file changed, 18 insertions(+), 6 deletions(-)
>=20
> diff --git a/kernel/user_namespace.c b/kernel/user_namespace.c
> index cd748e1cbace..6bfd7a0d1ad2 100644
> --- a/kernel/user_namespace.c
> +++ b/kernel/user_namespace.c
> @@ -422,7 +422,9 @@ u32 map_id_up(const struct uid_gid_map *map, u32
> id)
> =C2=A0 */
> =C2=A0kuid_t make_kuid(struct user_namespace *ns, uid_t uid)
> =C2=A0{
> -	/* Map the uid to a global kernel uid */
> +	if (ns =3D=3D &init_user_ns)
> +		return KUIDT_INIT(uid);
> +
> =C2=A0	return KUIDT_INIT(map_id_down(&ns->uid_map, uid));
> =C2=A0}
> =C2=A0EXPORT_SYMBOL(make_kuid);
> @@ -441,7 +443,9 @@ EXPORT_SYMBOL(make_kuid);
> =C2=A0 */
> =C2=A0uid_t from_kuid(struct user_namespace *targ, kuid_t kuid)
> =C2=A0{
> -	/* Map the uid from a global kernel uid */
> +	if (targ =3D=3D &init_user_ns)
> +		return __kuid_val(kuid);
> +
> =C2=A0	return map_id_up(&targ->uid_map, __kuid_val(kuid));
> =C2=A0}
> =C2=A0EXPORT_SYMBOL(from_kuid);
> @@ -490,7 +494,9 @@ EXPORT_SYMBOL(from_kuid_munged);
> =C2=A0 */
> =C2=A0kgid_t make_kgid(struct user_namespace *ns, gid_t gid)
> =C2=A0{
> -	/* Map the gid to a global kernel gid */
> +	if (ns =3D=3D &init_user_ns)
> +		return KGIDT_INIT(gid);
> +
> =C2=A0	return KGIDT_INIT(map_id_down(&ns->gid_map, gid));
> =C2=A0}
> =C2=A0EXPORT_SYMBOL(make_kgid);
> @@ -509,7 +515,9 @@ EXPORT_SYMBOL(make_kgid);
> =C2=A0 */
> =C2=A0gid_t from_kgid(struct user_namespace *targ, kgid_t kgid)
> =C2=A0{
> -	/* Map the gid from a global kernel gid */
> +	if (targ =3D=3D &init_user_ns)
> +		return __kgid_val(kgid);
> +
> =C2=A0	return map_id_up(&targ->gid_map, __kgid_val(kgid));
> =C2=A0}
> =C2=A0EXPORT_SYMBOL(from_kgid);
> @@ -557,7 +565,9 @@ EXPORT_SYMBOL(from_kgid_munged);
> =C2=A0 */
> =C2=A0kprojid_t make_kprojid(struct user_namespace *ns, projid_t projid)
> =C2=A0{
> -	/* Map the uid to a global kernel uid */
> +	if (ns =3D=3D &init_user_ns)
> +		return KPROJIDT_INIT(projid);
> +
> =C2=A0	return KPROJIDT_INIT(map_id_down(&ns->projid_map, projid));
> =C2=A0}
> =C2=A0EXPORT_SYMBOL(make_kprojid);
> @@ -576,7 +586,9 @@ EXPORT_SYMBOL(make_kprojid);
> =C2=A0 */
> =C2=A0projid_t from_kprojid(struct user_namespace *targ, kprojid_t
> kprojid)
> =C2=A0{
> -	/* Map the uid from a global kernel uid */
> +	if (targ =3D=3D &init_user_ns)
> +		return __kprojid_val(kprojid);
> +
> =C2=A0	return map_id_up(&targ->projid_map, __kprojid_val(kprojid));
> =C2=A0}
> =C2=A0EXPORT_SYMBOL(from_kprojid);
>=20
> base-commit: 007722b8211f7b34fdf21b1e6a9c32497633ea29
