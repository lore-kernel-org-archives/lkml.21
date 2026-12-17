Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504717;
	b=BKg9hSoOz3Np3eyjm9BQVfe/PjH0af0QF90GFGkmzCHu7FQzfjiVnpCtGJiTFLD3s62h
	 tD/CBZ20aZ2UGiMTctO4N+N+FV+2o7p9VAlq2JJ8Lv5rw9tbuO7NdHuY76q9YyiFYGvIc
	 tn6HrfG3ZV7NlRV0DIKOBSTM/VNtKEnaCXNYpzVi++WtfAijXZvZB3cpHgF1Z+UYLX2Ty
	 I0g9LZ634MJpBr/bnFZjWBdo338ye72YI71XGH31xCVr5hk1slUNnNdlcL0JLxcac9ZBJ
	 b+UCr5E+/TG+5lEmxpiOXQm+Aq4rqmfNxSpgPoTd4RUjNIx6M9+XZ2qPqoJGA6xqldw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504717;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:To:
	 Cc:References:Subject:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=0za3eyfSH5OBR3McMM92b2j45OkBlZRLPbSmS9ZVG+M=;
	b=xDHMY8K2k3aoTtDjpdC3uyXSUgOWQtOo7cKyGc7geCcHP39tMYICsuvbx7KotfISYYoR
	 eqQzt6rb5qVuVj223cxHjnYSCJlRfUYnh67oO0syL6aFJ8G9/bmPZBYxkMIEXDlpY9mVL
	 56QH9i2H0I2nu1qkEapcvQQmg/2e3uwWGzmgHa9oCx52jHJeyAsHMcZZ9U4s0yPIWfJGc
	 MyYX8ikGub56hPKyxc8M5x93bdJUbaUxuocmOvduYoPbaD/y5W4nqmUwNvDht3RCeRJ3R
	 ENyTOCsKkaLpYhiO6cQx9Plzvz+w/kuDONO5CywQMtBJrNIOjroILEry0fl26cZxoOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	dkim=pass header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=cHrtPs7A;
	arc=none smtp.remote-ip=212.227.15.4
Received: from mout.web.de (mout.web.de [212.227.15.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7CB4606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:51:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7CB4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=web.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=cHrtPs7A
DKIM2-Signature:  i=1; m=1; t=1797504707;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
 d=web.de;
 s=s29768273:rsa-sha256:qvnXJ3FVNcEzq/f6E0EX0ivW/mTG
   tPBhl+s6e1ARt/+MoY+J3apG7FyaEXz8OUrxXBE+1UnzS6s9rv1soUZQFb9UCKnl2+umd1zdCcq
   gIplZQ5jMV2gw4xnX39bizOhjdqdzf/vbdhLB848c688/QeWHjdVdfjHhUeCBnWjpQq41s7UDni
   tCCAxX+r7CYte40gdDSE/QI23d4+xCsWexcJGF/PfgiSh0EwdgwogxE5R+Z83nG9Sr0mY11LZpE
   ULapQRhaGEjv4RefJyH4+qSMnAQ74xCOXZOx3fGQULKXu1DPoKmoDFhD7C8cEN0XPBqY8daJeQP
   Vd0bbUKEZhhz4w==;
Message-Instance:  m=1;
 h=sha256:
   JtdXIblVSJSJzQ1hNyRbyrYBgK/xMp1n9m2CynC+BUo=:
   hA0/ao8KdCLB5xV7IEn8/LE6EBwJ9srcrW2IbGFtpYg=,
  sha512:
   488sdCYE7eC4sN1LIF2fMHCF7lFgBGMqWYtgdSpF7xWamkOivTUOyGQfoeUCcwMaYPmbz+kNGIp9oQJyJtqoOw==:
   Jl8QS24VNPgHpDeNQuKRNxO7cwlxnxezbU9mG7dlTuOBsho4TQ7zGw2gU3vD/AimmCHfUo06Az/zOflCFbXneQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1797504673; x=1798109473; i=markus.elfring@web.de;
	bh=0za3eyfSH5OBR3McMM92b2j45OkBlZRLPbSmS9ZVG+M=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:To:Cc:References:
	 Subject:From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 cc:content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=cHrtPs7AJz9S2ztu9MiluVkgnBw+T7snrjl5SO3LU+/zSjTYEezPT8Q8aojIDuM1
	 N2usUOBtIM+COoSstMIiTMPytkK1JV4CeuKCj/bQbJ/taHwKegpVPrfUUdXy5XdA9
	 wSLlnOiz+aqfRWzuJR5ccQZS1+u7Kwgoza7V0tTVjB16jkaJ5egCg+vESxsac+d9o
	 A3l6dBRPpL2EvlJgmbaJ7XcM9u6EeEdhYamaPYxslf/DcTycee3/rpe7WjgXx4z1u
	 SiczycATeRnkDU9nAK1IOcPKyoO9O79h7Tpd8i7qv7ugsIH7lzzRmxfvFQGAlH8eO
	 M3+g99XU3LaLbST3Ng==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb005
 [213.165.67.108]) with ESMTPSA (Nemesis) id 1M6YNJ-1xkRg12hdB-001jL3; Thu, 17
 Dec 2026 11:51:12 +0100
Message-ID: <098513d3-bb2a-4e1d-badd-1b740d4672b3@web.de>
Date: Thu, 17 Dec 2026 11:51:10 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Jesse Zhang <Jesse.Zhang@amd.com>, =?UTF-8?Q?Timur_Krist=C3=B3f?=
 <timur.kristof@gmail.com>, amd-gfx@lists.freedesktop.org
Cc: LKML <linux-kernel@vger.kernel.org>,
 Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Lijo Lazar <lijo.lazar@amd.com>, mnovales@amd.com
References: <20261217063402.2388301-2-Jesse.Zhang@amd.com>
Subject: Re: [PATCH v7 02/14] drm/amdgpu/ring: preserve pending backups across
 reset escalation
Content-Language: en-GB, de-DE
From: Markus Elfring <Markus.Elfring@web.de>
In-Reply-To: <20261217063402.2388301-2-Jesse.Zhang@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:mPzg2XavLvphl+R3jnpCU0m3+7R/6kp8VFjnPGrUv4IKLuS0tb4
 YUdAt/rr5RhvxWKXslue2GkspambK4LAmGqJjYibwym1kXNHlvbTo8GvCpT16FQ/elhuq+5
 3rMhbInQYzqxz5rilH/t55TkxK/mNk4Hdu9nyU97DukhzcA8QYfe/8V9nCjUzz4qyxKBRRs
 2OrOEHvluEEnoOLO9hbRw==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:Vz15msVvB68=;gVIVWejueENP1Wg3haSTNMuWw0p
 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
 JI6dZL4WcxILhUjtnSXQlyTr

=E2=80=A6
> Consume the backup after a successful ring test and replay decision.
> A failed ring test leaves the backup available to the next recovery
> step. Discard it when full recovery forces fence completion or when
> pipe recovery leaves the original ring running.
>=20
> v2: Skip the begin helper for a guilty ring already backed up by the
>     failed ring reset (Jesse).
> v6: Preserve each ring's backup across reset escalation, even if empty.
>     Clear the pending flag before schedulers resume.
>=20
> Link: https://lists.freedesktop.org/archives/amd-gfx/2026-November/15870=
5.html
> Link: https://lists.freedesktop.org/archives/amd-gfx/2026-November/15871=
4.html
=E2=80=A6
> ---
>  drivers/gpu/drm/amd/amdgpu/amdgpu_device.c |  2 ++
=E2=80=A6

Patch version descriptions may be specified behind the marker line.
https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/tree/Do=
cumentation/process/submitting-patches.rst?h=3Dv7.4-rc7#n786

Regards,
Markus
