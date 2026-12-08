Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.120.85.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796763115;
	b=ks5TxkCVxr5o63QQYvqYpv0TmC2Bbc5NC05Y4/BU3nlHzAydD37pqxrqg+/8pMKViRq8
	 pBNEKxWgdXVu/TH3FS+C4UNeEGaecfId3VdP+NwcLn5LBGeB5CXcOMB0lYuTlEIcExE0U
	 2pxXm7Uf8QVBbYgnLTiF8ZcPjMDf3225YgdH7d6k1NCZ/gMtI+GyMr8x6w+ni5xTaFUvG
	 l2el06vhMHn+Vubq8Dpkc429DQy7acKS3+DZfPptAZdVVjwqXMrCVR0BEdILN+Y0AP6cy
	 ODkjO5jTEuN6o1pPUsAfRn0XF7n4QArj5SGFLqrFNuMbUjMgeIkZkV4Rood5jtLR+0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796763115;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding:X-Report-Abuse:
	 Feedback-ID:X-smtpcorp-track;
	bh=275HUaa+4cpCk7PO96L+w9/qvXToexCvRJ94lWyTsGk=;
	b=22Hk8xj9fFSKvOM2fJ6c9wg2H2Fhp1CINyLm/EL4lGjIixZzonKU8owG14/clFXRDhBT
	 h9mNazHuZURuqJ6yYoHrFWwMGOuUrmr7qHvpmKU7GesMIF50wGrvlIVs5jhk7zaTQ45x+
	 9rtcqp5NvMTiVGxS+VntKP1UE0npewcMQJ+GOA3r7H9WvqlevJYTAZ+pTuSQ3zYmUWzzi
	 UDRr28gRNUWvHyUeEbIiCu2RSElUi9Y7CgO5DE0qUMPHkoFQoMEF2OhJj8QniSqoy6Lq0
	 anLgAuoVJftoaZqcIdtyUGaE94w+Hk7VU70NE3p7sw1zUVrye5sLU+9wFnJAYs8CRFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=paulson-ellis.org;
	spf=pass smtp.mailfrom=em992990.paulson-ellis.org;
	dkim=pass header.d=paulson-ellis.org header.i=@paulson-ellis.org header.a=rsa-sha256 header.s=s992990 header.b=HQp7nNZm;
	arc=none smtp.remote-ip=158.120.85.99
Received: from e3i355.smtp2go.com (e3i355.smtp2go.com [158.120.85.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4FE2606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 20:51:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4FE2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=paulson-ellis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=em992990.paulson-ellis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=paulson-ellis.org header.i=@paulson-ellis.org header.a=rsa-sha256 header.s=s992990 header.b=HQp7nNZm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=paulson-ellis.org; i=@paulson-ellis.org; q=dns/txt; s=s992990;
 t=1796763106; h=from : subject : to : message-id : date :
 list-unsubscribe : list-unsubscribe-post;
 bh=275HUaa+4cpCk7PO96L+w9/qvXToexCvRJ94lWyTsGk=;
 b=HQp7nNZmZP6dtaAxmzssXtb5PMdXguIaUk8noUgzA5uOHgNXyavHJNmKyvZgu4ACb1us6
 WnQJIc2b7A09V2DY6GeHshKgWOJbCnJYQJ9O90yKPkSorf6cDYDH8Q4l4dyeiVFANHEXJWF
 OzyWtAJCmLfR4qLEuCBsor00vSgl9syC9YTq9qaT520bzJxs/DlrDw4dRq67p0ojpnqX9NA
 5R02/k8cF3MY4pFauN+WMkYGYT1pKDusL5EukPDvzjiUEy1jx4TLtCN0qNBtAgKZ0mrMg0v
 tE+mvtXFCMMOQMX1X60btv2TUf9JxE5vx0/gGT1jWHW3F0h5TUVs7EQa7X2Q==
Received: from [10.133.246.224] (helo=mail-ed1-f52.google.com)
	by smtpcorp.com with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128:X25519)
	(Exim 4.100.3)
	(envelope-from <chris@paulson-ellis.org>)
	id 1xb2A4-FnQW0hPkRS7-gCKY
	for linux-kernel@vger.kernel.org;
	Tue, 08 Dec 2026 20:51:44 +0000
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6bc48670259so287877a12.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 12:51:43 -0800 (PST)
X-Forwarded-Encrypted:
 i=1; AL+hErHlwn7m5LTCJnyxGxwqfiqWRdzZc3MDMuJvpc9VeR3ccbNFRfnrG986GcZTYCnMF0Gn4IGviYxIFDDM9iY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFkh3f9lH/rF9Kub2IM86RkpuEXyzzaZWr2jyVMS/U1coMJwt1I
	cwWH2uZHVoPaCBeiPuHl6ZgVrsNuAf+VE/o7u2NSDLmOVRLz/jWGvPok/EETgTZKQaCm57VviEc
	rio0K0B4xBKdF0nMVPjCo/h8fh9ulgls=
X-Received: by 2002:a05:6402:370f:b0:6bb:b38b:5295 with SMTP id
 4fb4d7f45d1cf-6be65e2a83fmr230033a12.11.1796763103256; Tue, 08 Dec 2026
 12:51:43 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <58e11487-296b-4c95-b2e3-fbe60886a971@intel.com>
 <20261208104208.125856-1-dev@deq.rocks> <CAOo6X3_QfggPnw92NaGGm+bOhTpOkzHpLjqSK3wdEN=FvgxJcg@mail.gmail.com>
 <20261208192546.41b29c47@kait2en-mbp15-1>
In-Reply-To: <20261208192546.41b29c47@kait2en-mbp15-1>
From: Chris Paulson-Ellis <chris@paulson-ellis.org>
Date: Tue, 8 Dec 2026 20:51:32 +0000
X-Gmail-Original-Message-ID: <CAOo6X3_5a3FXk_yq7Yk5k12uSrZkb8kV+Qn6JK3oCE6YqEv+gw@mail.gmail.com>
X-Gm-Features: Aa3M54rj3YgdHaZnkyo1L_B9UQUgZziek5SYXw1I5V8g1XtRlXeRMq4yKoAcD-Q
Message-ID: <CAOo6X3_5a3FXk_yq7Yk5k12uSrZkb8kV+Qn6JK3oCE6YqEv+gw@mail.gmail.com>
Subject: Re: [PATCH v2] x86/cache: Restore AP cache state while bringing CPUs
 online on resume
To: =?UTF-8?Q?Andr=C3=A9_Eikmeyer?= <dev@deq.rocks>
Cc: tglx@kernel.org, mingo@redhat.com, bp@alien8.de, 
	dave.hansen@linux.intel.com, x86@kernel.org, hpa@zytor.com, 
	linux-kernel@vger.kernel.org, rafael@kernel.org, linux-pm@vger.kernel.org, 
	lukas@wunner.de, yu.c.chen@intel.com, Juergen Gross <jgross@suse.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Report-Abuse: Please forward a copy of this message, including all headers, to <abuse-report@smtp2go.com>
Feedback-ID: 992990m:992990a9tohFO:992990sIjReWnLp8
X-smtpcorp-track: 9z477YIlNyQe.3MVDJJIQ5StH.tRx-MQgjuio

On Tue, 8 Dec 2026 at 18:25, Andr=C3=A9 Eikmeyer <dev@deq.rocks> wrote:
>
> Re changing the MTRRs without disabling the cache. The hotplug path
> disables it.

Yes. The only difference is that as each AP is brought up the CPUs
that are _already_ up don't have their caches disabled and re-enabled
(with no further MTRR changes). You're saying that this is not a
requirement, which sounds right. You're also saying that if it's good
enough for CPU-hotplug, then it's good enough for resume. Fair enough.

> If you are fine with it, could you give your Tested-by?

Tested-by: Chris Paulson-Ellis <chris@paulson-ellis.org>

Regards,
Chris
