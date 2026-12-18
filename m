Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588023;
	b=NeJ9zoUUDwTcZls2+f6umw3/yxF8lb27LMIAmt9i72TiW/7TPF1z+ugeB2sQ9eevbGL0
	 PZIEjgJzOCGaM9F/8WGqKVirBBAoDGMq4tUawYOyUlrjSrDDmxduxj0L62oB9OHCjBXFH
	 RiVNONBOltmazHDG745HaOdQfCGMbcX+zYBEPpHerb3xxLjOcP5uJOjPkPgyYWfVMGt/p
	 IhWym+s5YpzTynM4nlKpvIuuLFjUBroQ/pZGGyqzFrHVh2W+x5gs/TuiOQ32h2f+PrCZR
	 OCNsF17+4gqllNi3H2QBMgToeUlKmXHaJfY/6xNCqYHIzilV7/WWVYwP7g/fA+yj2tA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588023;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=FFVmSplNQVmPa5GOc14vqInvZkyT/Upxr8zNSG5i018=;
	b=k181aO7NwwTIVPXdpPF2n6oMsHZ5rIBgH19niojdLfY9yBxX41i+9KMBVplQwEp8mZ2p
	 0o8lGRQWL3XIfEc8Gnri/7yjMyEoxr7XYk9CjK1LiGRlhcYUc5iW1+lFmlWgjJCHLyU8u
	 +mQ3MdsVnmaz9b5tX1X4HilTLt0SaCSyDshDzHXOdPLhA4JxfeYUhrx8hqw+ugRqH83o/
	 TNO0cancg5g/Y8yvX5EExgG5N57/E2o7RNs/HfkHlcVRnTGMGpFnI3eyzg3Irw/gEZZaI
	 0vcCZqEZtDP8b4vpObZuhrDkJqVTcaOC5eJ+dOCdlbbYM50nDigyFtAi5qMEy2ab8+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=amutable.com;
	spf=pass smtp.mailfrom=amutable.com;
	dkim=pass header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=aEcvM7ng;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62D3B606A333
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:00:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62D3B606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amutable.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amutable.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=aEcvM7ng
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4a32576da88so1019694f8f.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 02:00:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amutable-com.20260707.gappssmtp.com; s=20260707; t=1797588020; x=1798192820; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=FFVmSplNQVmPa5GOc14vqInvZkyT/Upxr8zNSG5i018=;
        b=aEcvM7ng4yv+ZDmuVAFoTx5iXYRxdzb0CPnSZf3eEStnFhvM/ASlBNO7435XNhfXav
         jq6av0R/m+mPJ2CG28643kWW4SS/rMMEGMkZSsWbjnv8SNZTBHLULK9K/gsHWyTKK6S3
         eddzlR0y9gVqJ6uHIAMW9Ec6B4C/dYZnUbAV3+4GHnRAtCRVZHkjzIqBgmzPwMC0vrL6
         IdYjgmh7gdga+JEzYGPNxyVibp+SjWW/HH/6XB+AgRbE5145YFVqAZwZBBf/Hrxp4ImE
         8Z6HAj60tkQIQZkwlEECg8C3cJBqNG99Cbr0Mlw/4qm4mtMFyENix+qJdDnb6KNG7TvO
         YvUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588020; x=1798192820;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FFVmSplNQVmPa5GOc14vqInvZkyT/Upxr8zNSG5i018=;
        b=qNJ1oDFRviUBOhVJFZWUnRHslUbKcYKLX0QqWkAQ9pZzWlA6899v2gGBZwuX3TZl0l
         iU5XnKJTaQCHzug57zJMKcNH9G44nWkja3IHqJXCKCisSfyHryPrhWSQF54ydB+G/QmO
         ARc6BnUfby2dbmEmn4nEoZ0XwXa44lBTIConHELBBfjRNwUfBK/8nomnmZsUgQWKgcL7
         VmdAYyoIlADvSI+I0ZfGeRt1o0+NcBrSsonlHduUn8tbprI+++v6KPKf9TxWfs8KjkL9
         K7fRf10yTl/4oEbPpE7MOdCTD/WdMJIDP2AJmD5hnYrYRPKOCsi27Y1+sn3OxCpXXadx
         lBGA==
X-Forwarded-Encrypted: i=1; AL+hErEPq/IwJ6gQUYokux4FSJSMY3gGO9IouCfeKaqO6uMdUfZiusL8ZJG4sXi5mSGBoKaKR4NhG64C+c2c4xM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGrQkk2YQFY9FTtTEV8aT79x/NwlpgqSdGm36XXgCjilJuhjIFc
	dyt1kKXh5pabA8OZH+PDfsq+YrIh2Ns6hCGpqD+h+wjovhhEEZkZ4CMjdnngMEsHV8gu
X-Gm-Gg: AZFdTZfGU1zCfTavY5f7EMzHZW8E6jb+sRpnJtGvZN4E0rgv9ALl197psbewQh1TR8J
	Fp9mv8VNmdLzBMYzmZipAiJVseqjVF/aHicn0e+BY8Z13VBie9TjrB/JaY1FPzh5SnvFPrPGHo3
	f+mv6rknjrcABKfREPXB2uj6CiW49bvY1FtSBMgL/US6rJvvpVWKNUqnu23hlX8etY1kNTcwE4f
	LpvY7b1FE3m+7bgpGf+yEFWg+cFWdjJcbXbS5JwjA9HFxji3NALGZtNJnRKzq3K3/FbXuHjDbN+
	Z+SZsW8IE5rQUttJmOOkgoCGWe+TKZo8ek4zN4jOPIV763L9LHXfAJva3Ua3Ww6IiSifnxnTylh
	w4la7TczGWOvozvwZwJrGUE6NIB8/VuYgpCzhHt42QVDbF3GvZX74uI29QDWoDXR81xVAyaFwU4
	fGHB9mmiVcREu4WjoP8xEAjz7HMz1VihYqgOM3c4vHFBEIHAsdP9t6bJyRxmaRMjUAhoegPvfgr
	x1Vt69ELBertCFOeVxZb99bzY2uuzW7JnkeUmYoOnChlO+vvPJ/VLSuhagmDBEoSYwu8/B3M6bx
	O4Q4r8hXsAR1Z+oLLkLsF7YRIz4erevn6ENSjll3M6qgF79EpgaDcWezFv9rBKPz/tZYSpXVHcc
	EkMzguVNy
X-Received: by 2002:a05:6000:4a17:b0:49d:78ad:a2ec with SMTP id ffacd0b85a97d-4ec1cfe52a1mr8411530f8f.25.1797588019611;
        Fri, 18 Dec 2026 02:00:19 -0800 (PST)
Received: from [10.0.0.233] (tmo-074-49.customers.d1-online.com. [80.187.74.49])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5bf52882sm18604237f8f.32.2026.12.18.02.00.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:00:19 -0800 (PST)
Message-ID: <45d7d2a7bcd402d0c17c5964537a039451acfd6b.camel@amutable.com>
Subject: Re: [PATCH] smb: client: don't send the raw value of a kuid_t
From: Alexander Mikhalitsyn <alex@amutable.com>
To: Josef Bacik <josef@bacik.io>, Paulo Alcantara <pc@manguebit.org>, Namjae
 Jeon <linkinjeon@kernel.org>
Cc: Ronnie Sahlberg <ronniesahlberg@gmail.com>, Shyam Prasad N
	 <sprasad@microsoft.com>, Tom Talpey <tom@talpey.com>, Bharath SM
	 <bharathsm@microsoft.com>, linux-cifs@vger.kernel.org, 
	samba-technical@lists.samba.org, linux-kernel@vger.kernel.org
Date: Fri, 18 Dec 2026 11:00:17 +0100
In-Reply-To: <20261215-b4-smb-sid-ids-v1-1-e9abf0b19f3e@bacik.io>
References: <20261215-b4-smb-sid-ids-v1-1-e9abf0b19f3e@bacik.io>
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

On Wed, 2026-12-16 at 15:18 -0500, Josef Bacik wrote:
> With idsfromsid, the client sends the fsuid and fsgid to the server
> as
> SIDs.=C2=A0 It uses the raw values of the kuid_t and kgid_t for that,
> which
> only happen to be the ids in the initial user namespace.
>=20
> Use from_kuid_munged() and from_kgid_munged() instead.=C2=A0 No functiona=
l
> change.
>=20
> Signed-off-by: Josef Bacik <josef@bacik.io>

LGTM. Please feel free to add:

Reviewed-by: Alexander Mikhalitsyn <alex@amutable.com>

Kind regards,
Alex

> ---
> =C2=A0fs/smb/client/cifsacl.c | 3 ++-
> =C2=A0fs/smb/client/smb2pdu.c | 8 +++++---
> =C2=A02 files changed, 7 insertions(+), 4 deletions(-)
>=20
> diff --git a/fs/smb/client/cifsacl.c b/fs/smb/client/cifsacl.c
> index fd5a0b72f5746..d0f6a55c61cd0 100644
> --- a/fs/smb/client/cifsacl.c
> +++ b/fs/smb/client/cifsacl.c
> @@ -1086,7 +1086,8 @@ unsigned int
> setup_special_user_owner_ACE(struct smb_ace *pntace)
> =C2=A0
> =C2=A0	pntace->sid.sub_auth[0] =3D sid_unix_NFS_users.sub_auth[0];
> =C2=A0	pntace->sid.sub_auth[1] =3D sid_unix_NFS_users.sub_auth[1];
> -	pntace->sid.sub_auth[2] =3D cpu_to_le32(current_fsgid().val);
> +	pntace->sid.sub_auth[2] =3D
> +		cpu_to_le32(from_kgid_munged(&init_user_ns,
> current_fsgid()));
> =C2=A0
> =C2=A0	/* size =3D 1 + 1 + 2 + 4 + 1 + 1 + 6 + (psid->num_subauth*4)
> */
> =C2=A0	pntace->size =3D cpu_to_le16(ace_size);
> diff --git a/fs/smb/client/smb2pdu.c b/fs/smb/client/smb2pdu.c
> index 8d6c11099f6a1..ca9a8b25be96d 100644
> --- a/fs/smb/client/smb2pdu.c
> +++ b/fs/smb/client/smb2pdu.c
> @@ -2767,6 +2767,8 @@ add_twarp_context(struct kvec *iov, unsigned
> int *num_iovec, __u64 timewarp)
> =C2=A0static void setup_owner_group_sids(char *buf)
> =C2=A0{
> =C2=A0	struct owner_group_sids *sids =3D (struct owner_group_sids
> *)buf;
> +	uid_t uid =3D from_kuid_munged(&init_user_ns,
> current_fsuid());
> +	gid_t gid =3D from_kgid_munged(&init_user_ns,
> current_fsgid());
> =C2=A0
> =C2=A0	/* Populate the user ownership fields S-1-5-88-1 */
> =C2=A0	sids->owner.Revision =3D 1;
> @@ -2774,7 +2776,7 @@ static void setup_owner_group_sids(char *buf)
> =C2=A0	sids->owner.Authority[5] =3D 5;
> =C2=A0	sids->owner.SubAuthorities[0] =3D cpu_to_le32(88);
> =C2=A0	sids->owner.SubAuthorities[1] =3D cpu_to_le32(1);
> -	sids->owner.SubAuthorities[2] =3D
> cpu_to_le32(current_fsuid().val);
> +	sids->owner.SubAuthorities[2] =3D cpu_to_le32(uid);
> =C2=A0
> =C2=A0	/* Populate the group ownership fields S-1-5-88-2 */
> =C2=A0	sids->group.Revision =3D 1;
> @@ -2782,9 +2784,9 @@ static void setup_owner_group_sids(char *buf)
> =C2=A0	sids->group.Authority[5] =3D 5;
> =C2=A0	sids->group.SubAuthorities[0] =3D cpu_to_le32(88);
> =C2=A0	sids->group.SubAuthorities[1] =3D cpu_to_le32(2);
> -	sids->group.SubAuthorities[2] =3D
> cpu_to_le32(current_fsgid().val);
> +	sids->group.SubAuthorities[2] =3D cpu_to_le32(gid);
> =C2=A0
> -	cifs_dbg(FYI, "owner S-1-5-88-1-%d, group S-1-5-88-2-%d\n",
> current_fsuid().val, current_fsgid().val);
> +	cifs_dbg(FYI, "owner S-1-5-88-1-%d, group S-1-5-88-2-%d\n",
> uid, gid);
> =C2=A0}
> =C2=A0
> =C2=A0/* See MS-SMB2 2.2.13.2.2 and MS-DTYP 2.4.6 */
> ---
> base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
> change-id: 20261215-b4-smb-sid-ids-544f949a91c8
