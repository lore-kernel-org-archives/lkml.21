Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589392;
	b=NZXt5wPORX7OdbcTxXCCCpUVLCtwGXR9iKh4McraLHSzSijM7UgLm8I6j4IRvgimWFpo
	 xbjdsqkzDAYDOrAt6bftlZ2mR82RGYu3KdOFg/vwM1T7cARrHoXwwuyqM36PYroS0TaGE
	 Pma8lZHq0S4Ez+iWyhihT2HAIhJOV0yZBMa7NBmPRpG843iUJny1mRz1K9Asai3RiP8YN
	 TccCRe+X96RMTCOiuf+HE6WullAFBCl+SzFigFqb5yzVKedKpstqYayY8krYNcOUkMter
	 pRKqAR+P9nXfNpj6uQo+R0nNNyDyE82BQQvm99d88Hqbsw7Ux+x9T479NqQ7kzUO6nQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589392;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=Qodh0wOWisVxnOJAGrHMKvTidxGVZCruEa9I6iB/Jr8=;
	b=022j/uAKg0ury9nxwPhYa6wZqzQtpSOgRgh0Tr9/tUJWKzHx0feTtVDW1I58LnrD0nnw
	 YhLYjxuiWyWZPKEZyu6l/hTPZVuJDWClKTZ7+FVw8eBRM+JmIX+GtQue6UeK89vt3Aqu1
	 qqpb8gOwlzp/pSnR8iJfDn/4O7WzbeXoFFDg+6JvE2CwK5s4TuazBMQZcuchqaWpAVvD4
	 jNvaIHSiGl01fkBsHfYYls+6QtGYGFrSBX9SZCC60QfeUXg2xeTcADniQAV+soRvrhao7
	 uX0iRMlsWlFiCuirIV2fPy6oDlmyB39fOXwUxs1bnf/igxddJw6fTNHQbbc6OL2K+6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=amutable.com;
	spf=pass smtp.mailfrom=amutable.com;
	dkim=pass header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=W55s3zUo;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E936606A6AD
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:23:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E936606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amutable.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amutable.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=W55s3zUo
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so14443105e9.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 02:23:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amutable-com.20260707.gappssmtp.com; s=20260707; t=1797589390; x=1798194190; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Qodh0wOWisVxnOJAGrHMKvTidxGVZCruEa9I6iB/Jr8=;
        b=W55s3zUoyvqDtV/audPZeo3Qqu9vIOrdflEvx1WpxMgZP3cN3992JGGtkMw1ZcR23S
         nSNFZjU/k6Y0ktGp9u5/VqWgbs+LtbmQf1JOPIOkw44JoVR2AmV8aRHevwR5wKRsXNAK
         i+PqlsMdsA1wlqGG8QrfkrlGa3Lkr7/rCN4ViPs/01iGyLIRAbKvZ20JKqZ21/RzdyeY
         Ffu34A1CxG/AxXBm2Ec3KqVyEMGz0555MsTAkd5sGzEtdhj+dyuUntOWImNsc5CnuPau
         SS/obKkP5/OjJXFrIy6OD3gt6N3TaWZbwaRozeB3hfzdtyYuARjoLoNbfZORg6/Y/EL0
         2zmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589390; x=1798194190;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qodh0wOWisVxnOJAGrHMKvTidxGVZCruEa9I6iB/Jr8=;
        b=TWk+y1BJLWFTiQhFDpVgbMPoyeosjRXxOpPaMBbNPrPZx9qYsl95TIYDp8ZTaYTtzn
         OqYk4a9iCpl9jAcM+/9cxWMo9kib1J+HUrZDkrzRZlMfwtuTsI9yrug0N1yAwjhGVc0o
         Nsr63vfdKd93I7XY21b5UMODCvD6HiwzhR+mlsfjZXHpQjp9W3Us4LCUUTf0zJJBc84g
         w/bgwVEqopUP/6wGH7zMC3k4gBmq2DAmiLcFsiKhxW1X44ndybrxqz7Qmg0lq/KuJOj6
         /gD0NAtWnRg7MBR9qUiluBr5suUi/4wUiKIjFDI3iDanQ8M1RioE4GT4kv2cRebvwz1+
         UXyg==
X-Forwarded-Encrypted: i=1; AL+hErEq+HcOK2v2scfPfsw9CF9e3UVyNhXiXJnQSAOx26NtecH2CODEQlyD5s+VovuLVkqjtJp/unmYf/BsPhA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEjvFtzaY5OWg9PDsebtOeM+vQ3ySDtZoFWYfMseuBv5/rIAXN/
	rIrCRUG/BHgnmFUxVr5991dfebzvPVE5jjByuHtDWO94nv2F37INpVk//EesnLnCmlU1
X-Gm-Gg: AZFdTZf6fKdx+C9J9DLV3/si4N0OZyzZfyFlpcDOA2CLYPdoLogRQ42zFZukeR5FZp2
	oahXBHjf0YJHkSCjtD9LS8Xk/jSbWEOSrlWpJZtRHL4zU9a+lPy7L4C6H6rZr8m88YrMvSoqWJV
	pde4szypqCnHgVRqieBzVAJ3W3Gtr9jrOlBitxmiJoNav8ApCPOx4xQptz3wcU035ZygcJQmvU8
	6IcgScQY7D2KNXXpklLSjRVNF0QVbfwXjiqbTvZDSc5e2AIvUl54R0QfaGAqjnmGvBgb7y6uXB5
	FmQ8Njs5W7Syhnx/s8HmX09cRwoUPOpSZ+24ZNghTI3krnjoEjvlgymvNqmBNba/Fq1Ud/MSpFQ
	1xyxyNHK6lMRF8+45eMX5wAtou6uvyw09/1peCG9dpk0UZbofSv5D/vTYSywevYl7fq2sruov+V
	lM2kfgjNKQXdetMkpk9IoPk+IXCIKXwES85gjuibpL/qiTqse6bzi+dylY1HeRp0e0/Prcf4BYm
	hfNY+PdnGy1/0P2UOe52EMt6KorUltXmVI0c3Cm5+bn0voId//9sEzpXW2vuRnzegj7ri9zsIu6
	1lAnrzBEArh7rWmOCDfIMVQOjhGZQy337uQdNu71x+IrYWODm81VReTBsQKCHYBSae0GrF6JHkv
	/or/q62XZikkC4y+epSpd/6Oed/0TVA==
X-Received: by 2002:a05:600c:628c:b0:4bd:9417:6a0 with SMTP id 5b1f17b1804b1-4bd9e0cb19cmr77352695e9.20.1797589390374;
        Fri, 18 Dec 2026 02:23:10 -0800 (PST)
Received: from [10.0.0.233] (tmo-074-49.customers.d1-online.com. [80.187.74.49])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfcaf37sm278940075e9.11.2026.12.18.02.23.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:23:09 -0800 (PST)
Message-ID: <cbfb4a4d1fc0a243598afb8ee6717265509ed7b5.camel@amutable.com>
Subject: Re: [PATCH] ima: don't print the raw value of a kuid_t
From: Alexander Mikhalitsyn <alex@amutable.com>
To: Mimi Zohar <zohar@linux.ibm.com>, "Serge E. Hallyn" <serge@hallyn.com>
Cc: Josef Bacik <josef@bacik.io>, Roberto Sassu <roberto.sassu@huawei.com>, 
 Dmitry Kasatkin <dmitry.kasatkin@gmail.com>, Eric Snowberg
 <eric.snowberg@oracle.com>, 	linux-integrity@vger.kernel.org,
 linux-security-module@vger.kernel.org, 	linux-kernel@vger.kernel.org
Date: Fri, 18 Dec 2026 11:23:08 +0100
In-Reply-To: <bee2ef91348bd2a7fa081f969b805ecf19ede760.camel@linux.ibm.com>
References: <20261215-b4-ima-show-ids-v1-1-ab25149a44c5@bacik.io>
		 <85375dc867b33a59cc40e5ea8e6b5fc74cc27b28.camel@linux.ibm.com>
		 <ayMJqQ8tNQvMmQ7x@hallyn.com>
	 <bee2ef91348bd2a7fa081f969b805ecf19ede760.camel@linux.ibm.com>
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

On Wed, 2026-12-16 at 18:56 -0500, Mimi Zohar wrote:
> On Wed, 2026-12-16 at 15:59 -0600, Serge E. Hallyn wrote:
> > On Wed, Dec 16, 2026 at 04:49:49PM -0500, Mimi Zohar wrote:
> > > Hi Josef,
> > >=20
> > > On Wed, 2026-12-16 at 15:18 -0500, Josef Bacik wrote:
> > > > ima_policy_show() prints the raw values of kuid_t and kgid_t,
> > > > which only
> > > > happen to be the ids in the initial user namespace.
> > > >=20
> > > > Use from_kuid() and from_kgid() instead.=C2=A0 No functional change=
.
> > > >=20
> > > > Signed-off-by: Josef Bacik <josef@bacik.io>
> > >=20
> > > The patch looks fine, but what is the motivation for it? Reading
> > > the securityfs
> > > IMA policy file requires CAP_SYS_ADMIN in the initial user
> > > namespace, so the IDs
> > > displayed will be the same as before.
> > >=20
> > > Is there a cover letter, or a link to an LWN article, that
> > > explains the reason
> > > for the change?
> >=20
> > And again, as with
> > 20261215-b4-safesetid-ids-v1-1-17f381ae737c@bacik.io=C2=A0,
> > the from_kuid(&init_user_ns, kuid) is effectively the same as
> > __kuid_val(kuid),
> > just with a bit more work.
>=20
> Josef,
>=20
> As I said above, the patch looks fine. However, I don't understand
> why it's
> needed. Is it preparation for changes to kuid_t/kgid_t?=C2=A0 If so, the
> patch
> description should say so.

Dear friends,

these changes are a preparation for the changes we do on so-called
"isolated user namespaces". Hopefully, a good overview of this is a
talk of St=C3=A9phane Graber and myself at LPC 2024 [1]. Also, there is
an old demo for it [2].

Right now Josef, Christian, myself and a few other folks are trying
to shape it and send for a review early next year ;-)

[1] https://lpc.events/event/18/contributions/1804/
[2] https://github.com/mihalicyn/isolated-userns/tree/main

Kind regards,
Alex

>=20
> Mimi
