Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589448;
	b=TUmUlM1s0KCM3+hNhaHLuSpeX42GyY/7BsBOgp9KFE6nU3HDCmsba9M6l3HcZyZclU8N
	 ZFTRgQfQXGkb48oafcxjRn1aDyHdG5q8jAw4p4wI5+j1UgRbTg3qxNkqQUtRETjb3JT8C
	 ZIbagWmB1sWrCRFyT9QYQ3F/czI3MnIvRBk9Q/qP2+9puyy4OntNKpiwXZcV9mbOOE/2X
	 fqnpIR+pq/LGybCZmW+mEyI/Cb1hKZ0pRXLlVA56bPqiR2lAk/MfoMtNUY3VX/lRf7rrW
	 7EssshoS9Ga8sIucbJGJJ06WZpf+i1t04ai8liLJYbhFx6KenbmDvNDIVFE0uIWIjyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589448;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=duCy/4mi5oBm3PjU4vnbozvz++lRRLYGTdgsnd7NeOI=;
	b=Oef1jothYeXjfpyPM3Zb1XQmuzjwe/XmsfeB00rAwq8LlVqnBIaglfYikma9VtmzoIJn
	 WNs5i8ucpM0f65QP8fL1ABSyqAFuNWnyK0hEEo2ndFII1FTi/SzPtmM3CNRgB7MDL8vu8
	 z/fT9G0ovNxscUHZMbBizwQbxElDF2afYV5WiQS/Nyra9SmAGXvdwfl2EZv2umN1l1E4o
	 9bU3mCQofEjLW2M/9RE5USBoNoQFZq8rRoUb2mJdmUeVUm3cQatFxlg6hOE7KULOqr0M1
	 XCOjUhYjCSsJoiOXxL7crxcbED8614RMrDOqClYhb2KpDUWsNLnFYBUU4vK+6FWJapw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=amutable.com;
	spf=pass smtp.mailfrom=amutable.com;
	dkim=pass header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=cvG+3wo+;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35152606A33E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:24:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35152606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amutable.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amutable.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=cvG+3wo+
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bd86ee2b3cso13229445e9.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 02:24:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amutable-com.20260707.gappssmtp.com; s=20260707; t=1797589446; x=1798194246; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=duCy/4mi5oBm3PjU4vnbozvz++lRRLYGTdgsnd7NeOI=;
        b=cvG+3wo+bhO2b2jWVXGF4jZ0A7Axp4O57yJgfhNBlCf1hzhWclza8jLaK44l3p6yyT
         Ds9DYWOvi3aBJvU99TtQpMxwLwIEfT9Cg9aYhz0P6NVuZR37evj07RfYSOkggQi9mpGo
         NuOVXHwWwrzqJ+/bCBIz5uyQfB6Y8QrvolUwfFhAVwqQDbDDCskaYE+bGBaIZobl5uqF
         VMaqBfXzmJMA1hBvZPBAwxp0vrUZf/sngWcjbAjfO/CcLdNquNPzfHXw+0MWY2kCKLnQ
         Tuzion8PRjMiVE+Rgi5va+x7ylhgCGchIIkJKZ7APnEht3nHFwFfMAdq03o+CjA3ePza
         sOdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589446; x=1798194246;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=duCy/4mi5oBm3PjU4vnbozvz++lRRLYGTdgsnd7NeOI=;
        b=GKXw2CeEN07qgfDEK5ENpBMCwzQjG/ys7ovptNMky6yYNXJxaKhQLen5agcYWow4mQ
         eMSSM695jFQZQ2+aVZkIhH+fMAWcWC++hGA03/2u5w8ha6llAb2iWCAYZebH7AWlp2i1
         KIngYxN+c5i9ZC2wqRGybZJMO08QDRM9Vhc7CQp9LM204ScmBPsncJcFS433UIokOqRz
         X9DNOmYFysYIzpp1GtLasbQOzymbrHrtisMPnDAuKSxv63P/vCf+zuHlG5PT3tgxooLS
         DArivYN6KYxtEUxohsYRUMF70ATmteB+0dP/Lin9sGIEQCulDXuZY1LDzAxWagDX2Zbj
         e0YQ==
X-Forwarded-Encrypted: i=1; AL+hErEvp9UC0jcJdA/B1QABPDnzdX9WIlrlLCyY/IK3fBRP4auuPs+d6OE1hpKHrq64VCzQAfpqhwlrL6GBbKo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEGuvdhMM9aUawZJmPfsH9VPnbyFRT+w6fq6H43oVGbMlDTZnfp
	pirmTM78YyLQ9MD8Vc+bNpZUSv0NRacyOP2lM5mDYyj1dr8BcMjsh1eMDwQ2vktV4XNO
X-Gm-Gg: AZFdTZdSGR5ri7VEWyRMbzqJI6PMyNUMPVDdb/f/HpfROjzR8H34RjfVliHhbT/7hH/
	PIoKFqtv6z3XFI2N/Zbef5h9d3nnHYOv/SJkGzKrgAvJVdmeODjTBTCosyWvegYiUG1MwBmsZJ9
	K8V8wf32hzd7AliUKHUU9lTBALLJYq2Jj2jciIWqmxztnved74WEA9XO76ciG2bhv3yPHnVyCkf
	h1yjyvHczvq/Gob9Hap/qJZYUPCiHuMGB6QAfNeVXivRmm7MVAgnF7RVwD4SFt02PcoJxJ0BnOi
	kWQYnAc7n8bIRj8o7TklfzcYTLM8nGjspYqpWaL0NjTmp9BGkFv5zHGujUsX0GjyFHwjDqOuixE
	CTor9TG0ASDcGX7Ar8F2BSJdekmN4pPSz/of/WU+S2NBR+Ma+2QsydRPL9EShbB6gbDlbrOC3e3
	yd+RtNdaO5ebeMCHDWg9/Jkz+ANiwUOXVXzeppHQ9QVWURJf+Hca3D1vGHwAS2zvb0G6oZsB0MC
	Eq4VtwTvyHjgE69XvnFw6pKDMRC9Wr4szsqgbCcS1kmg7hJ1sajdVD7A5X1w0SLzw7czti80rop
	CewWXRwAQKs0g/QC5KO8UDKzpKL91ybHCEJHeOC1pXxQHv5wOC3OfuP58iKbTSg5eNHRL4oiAcK
	EHsgxdO+I
X-Received: by 2002:a05:600c:621b:b0:4bc:2730:fb32 with SMTP id 5b1f17b1804b1-4bd9e0efdf2mr78759215e9.9.1797589446568;
        Fri, 18 Dec 2026 02:24:06 -0800 (PST)
Received: from [10.0.0.233] (tmo-074-49.customers.d1-online.com. [80.187.74.49])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4ad3e6esm31561835e9.2.2026.12.18.02.24.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:24:06 -0800 (PST)
Message-ID: <b4469c3758d313a96431c11491eefe763843147e.camel@amutable.com>
Subject: Re: [PATCH v2] ima: don't print the raw value of a kuid_t
From: Alexander Mikhalitsyn <alex@amutable.com>
To: Josef Bacik <josef@bacik.io>, Mimi Zohar <zohar@linux.ibm.com>, Roberto
 Sassu <roberto.sassu@huawei.com>
Cc: "Serge E. Hallyn" <serge@hallyn.com>, Dmitry Kasatkin
	 <dmitry.kasatkin@gmail.com>, Eric Snowberg <eric.snowberg@oracle.com>, 
	linux-integrity@vger.kernel.org, linux-security-module@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Date: Fri, 18 Dec 2026 11:24:04 +0100
In-Reply-To: <20261217-b4-ima-show-ids-v2-1-815be5f27d3d@bacik.io>
References: <20261217-b4-ima-show-ids-v2-1-815be5f27d3d@bacik.io>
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

On Thu, 2026-12-17 at 10:34 -0500, Josef Bacik wrote:
> ima_policy_show() prints the raw values of kuid_t and kgid_t, which
> only
> happen to be the ids in the initial user namespace.=C2=A0 Use from_kuid()
> and
> from_kgid() instead.=C2=A0 We have these helpers so that we don't have to
> audit
> all the users when we change something about these types.
>=20
> And this prepares such a change.=C2=A0 With isolated user namespaces a
> container
> gets all the uids and gids for itself, and doesn't need a range of
> the
> host's.=C2=A0 kuid_t and kgid_t get 64 bits for that, and the upper half
> says
> which user namespace the id is from.=C2=A0 So the raw values don't fit in
> a %d
> anymore.
>=20
> No functional change.
>=20
> Signed-off-by: Josef Bacik <josef@bacik.io>

LGTM. Please feel free to add:

Reviewed-by: Alexander Mikhalitsyn <alex@amutable.com>

Kind regards,
Alex

> ---
> v1:
> https://lore.kernel.org/all/20261215-b4-ima-show-ids-v1-1-ab25149a44c5@ba=
cik.io/
>=20
> v1->v2:
> - Said what it's for (Mimi, Serge).
> - No change to the code.=C2=A0 from_kuid() does a bit more work than
> printing the
> =C2=A0 raw value, but this only runs when somebody reads the policy.
>=20
> =C2=A0security/integrity/ima/ima_policy.c | 18 ++++++++++++------
> =C2=A01 file changed, 12 insertions(+), 6 deletions(-)
>=20
> diff --git a/security/integrity/ima/ima_policy.c
> b/security/integrity/ima/ima_policy.c
> index 2dc1d93aa768e..46e08a0bca667 100644
> --- a/security/integrity/ima/ima_policy.c
> +++ b/security/integrity/ima/ima_policy.c
> @@ -2221,7 +2221,8 @@ int ima_policy_show(struct seq_file *m, void
> *v)
> =C2=A0	}
> =C2=A0
> =C2=A0	if (entry->flags & IMA_UID) {
> -		snprintf(tbuf, sizeof(tbuf), "%d", __kuid_val(entry-
> >uid));
> +		snprintf(tbuf, sizeof(tbuf), "%d",
> +			 from_kuid(&init_user_ns, entry->uid));
> =C2=A0		if (entry->uid_op =3D=3D &uid_gt)
> =C2=A0			seq_printf(m, pt(Opt_uid_gt), tbuf);
> =C2=A0		else if (entry->uid_op =3D=3D &uid_lt)
> @@ -2232,7 +2233,8 @@ int ima_policy_show(struct seq_file *m, void
> *v)
> =C2=A0	}
> =C2=A0
> =C2=A0	if (entry->flags & IMA_EUID) {
> -		snprintf(tbuf, sizeof(tbuf), "%d", __kuid_val(entry-
> >uid));
> +		snprintf(tbuf, sizeof(tbuf), "%d",
> +			 from_kuid(&init_user_ns, entry->uid));
> =C2=A0		if (entry->uid_op =3D=3D &uid_gt)
> =C2=A0			seq_printf(m, pt(Opt_euid_gt), tbuf);
> =C2=A0		else if (entry->uid_op =3D=3D &uid_lt)
> @@ -2243,7 +2245,8 @@ int ima_policy_show(struct seq_file *m, void
> *v)
> =C2=A0	}
> =C2=A0
> =C2=A0	if (entry->flags & IMA_GID) {
> -		snprintf(tbuf, sizeof(tbuf), "%d", __kgid_val(entry-
> >gid));
> +		snprintf(tbuf, sizeof(tbuf), "%d",
> +			 from_kgid(&init_user_ns, entry->gid));
> =C2=A0		if (entry->gid_op =3D=3D &gid_gt)
> =C2=A0			seq_printf(m, pt(Opt_gid_gt), tbuf);
> =C2=A0		else if (entry->gid_op =3D=3D &gid_lt)
> @@ -2254,7 +2257,8 @@ int ima_policy_show(struct seq_file *m, void
> *v)
> =C2=A0	}
> =C2=A0
> =C2=A0	if (entry->flags & IMA_EGID) {
> -		snprintf(tbuf, sizeof(tbuf), "%d", __kgid_val(entry-
> >gid));
> +		snprintf(tbuf, sizeof(tbuf), "%d",
> +			 from_kgid(&init_user_ns, entry->gid));
> =C2=A0		if (entry->gid_op =3D=3D &gid_gt)
> =C2=A0			seq_printf(m, pt(Opt_egid_gt), tbuf);
> =C2=A0		else if (entry->gid_op =3D=3D &gid_lt)
> @@ -2265,7 +2269,8 @@ int ima_policy_show(struct seq_file *m, void
> *v)
> =C2=A0	}
> =C2=A0
> =C2=A0	if (entry->flags & IMA_FOWNER) {
> -		snprintf(tbuf, sizeof(tbuf), "%d", __kuid_val(entry-
> >fowner));
> +		snprintf(tbuf, sizeof(tbuf), "%d",
> +			 from_kuid(&init_user_ns, entry->fowner));
> =C2=A0		if (entry->fowner_op =3D=3D &vfsuid_gt_kuid)
> =C2=A0			seq_printf(m, pt(Opt_fowner_gt), tbuf);
> =C2=A0		else if (entry->fowner_op =3D=3D &vfsuid_lt_kuid)
> @@ -2276,7 +2281,8 @@ int ima_policy_show(struct seq_file *m, void
> *v)
> =C2=A0	}
> =C2=A0
> =C2=A0	if (entry->flags & IMA_FGROUP) {
> -		snprintf(tbuf, sizeof(tbuf), "%d", __kgid_val(entry-
> >fgroup));
> +		snprintf(tbuf, sizeof(tbuf), "%d",
> +			 from_kgid(&init_user_ns, entry->fgroup));
> =C2=A0		if (entry->fgroup_op =3D=3D &vfsgid_gt_kgid)
> =C2=A0			seq_printf(m, pt(Opt_fgroup_gt), tbuf);
> =C2=A0		else if (entry->fgroup_op =3D=3D &vfsgid_lt_kgid)
> ---
> base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
> change-id: 20261215-b4-ima-show-ids-75961dd6fcc0
