Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796962414;
	b=l6xl0gRHWxMMTuy9yHAuM1RtlY2VV5rvMUNUldibJ0WyCHGSpUQdwddFGKPR/DnBaPvp
	 p6ZJv2XvcDRvoQkRIr8MN85/i8j8JN3E/F1XR2BH9ORlLJ1TRn9A7PjboUXq6YEHBjbPQ
	 mhY4KV/BMzHfxTTKOchHFJOmkrVxwa9BvklQ0MjzqexpxeUrnZvNr4IxOZljD2jPdN4LB
	 4lts7zpjVBGnpV1vx4erU8hyg+xQEGdw/td+1twy2o3LADPTT7R+IvlovRD7oedzghcdQ
	 3mMO+KPxFhfhmvmqg1i8rv8uR3+5Pj2TKjh44zhSugfvvXAeClMa+AfDWqaTo5s/UUQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796962414;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=jlLTthJc7JTJybCofe8KS1ZMRPszm/0zMPDJ5dmVzJ8=;
	b=kPs2RfV+oF2D1TIuDenV7Tfx1IppGQvzPW171Vpb5f9Z0tCv9T42voY1MYUavLH3nt4X
	 Dv+XYOhQ7uoe27EOGuNjKU6EZ8mDB1ZO2/i8J3lCeYi76CzF0RsVcIlCMB8DKlfFsJ8OI
	 Kk5h8GcgemNySMIFYjOcqUfLT9rV4PC5d5634Z0b3h/9TCzo9F35qP6y3+NcTbj9v6UJ3
	 SFc4Xg3tXs++14l4860F8sXd+hXNLj6POcJ0DXKYxECccITvyIBTZEV3JG3eoC4s4Sir6
	 q0kur/aXLGKbxIg6u1NpeYhFzS6GzIorsgiAVIueSOtuhfI6Wf8lGefAAzO4Clthzvw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n9RVlFHi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00804606A327
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 04:13:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00804606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n9RVlFHi
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-53644b28706so6316141cf.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 20:13:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796962413; cv=none;
        d=google.com; s=arc-20260327;
        b=VjSFTXwt4D4Q0OPiP0U15dB7/XsQiAyg0jyuVO0VwstQ8okJthBbXNW6mhgR+R4dMA
         Vrl5zPJlYZHOc/YjiTmifimUHQviceDFpsTHMQZqH64KkbYpjzk3W2WjnJ6gt/kxnW5u
         KGiHjXl5/JVIXzjiCnIn/VO6jxsFsuEILYPsIPjOdz55GsADG0/3PwiYzdc3VLe1zWSN
         NtnOOvcdabELrEwizORRlOw9hJAOZLBbPeRFiqIh7JrS/RYznTwlX3kUySFGfhDecqmu
         m6e2whTXsHmPbnBQleqfbYaRxv77LVsRVrXQztf2vjqHCvqn/LmVRKnOc47ESK0BOi6g
         kIrQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=jlLTthJc7JTJybCofe8KS1ZMRPszm/0zMPDJ5dmVzJ8=;
        fh=zAqtxPaIjcE2WTSqcqk6Tztwz0ILWva+47Ie+IB6Ezk=;
        b=YGB+w0+6bVFOk1G7HAEtz+SqG/8vGp4RJqKQGaDGlL9FyP/VFSFrZj7BOQ2qbVUc9Y
         waxaLmIqR1FSkcy9Vyy/dc4NSRZ/2fwdd4L3QXGz41Xp+ksl6fgqPVi4ui1AgeHPhUqC
         BYUW2nv1J+z9/Pzu9XHS2pDnR7xyvOma6i9a4K15q1rFWdCdYlfWiUQKwyrUyqVPIfTI
         WUCJ1Tz+WuYN55ngwToL7Bq5+JapnVNM5FD8PP5MZTf6pMUo6L8vgrnzGTkWC1P1xBB7
         ZNLCYcyIKoSMOAionnRXk9uxLPzxy8AKM/uRuK79pSCNJ8oWss+sCE08e3fFr7o5HpQy
         kbjg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796962413; x=1797567213; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jlLTthJc7JTJybCofe8KS1ZMRPszm/0zMPDJ5dmVzJ8=;
        b=n9RVlFHiyMOscrq4Tv5KLujblI15lIaUIJvRzuJ4mgbYXIFcgWwlqmH8NjdGbXFDG8
         PBMH9iRHD/6tGqFMy6qv7H4H37ykTArKRfdqxW7eguf9WJ/ireCR96UzUmXGwSGX8KbM
         ps/Gh+XApjIWjcnbpO6zCw7loOV9QIA7fCIRwc6QVZUKrAWnT4R5AfAF51fM9UfRzXD4
         yvd8zq2igJZmQNQiVxtYLlfHQdVyRywRGkQ+/81pucKRqX5z/vyKHDl+e6KnjIic29T+
         94a+/tsOYFSx5xFDB3wpvxUf5Vaknzj2jllzxhj8pBQb2mu1+ZOFQTl+IfL7Qstz+Cxu
         QW1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796962413; x=1797567213;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jlLTthJc7JTJybCofe8KS1ZMRPszm/0zMPDJ5dmVzJ8=;
        b=U4Me622uF9q9ow2hNLik74Ctls0ObLK5VYzEaB+Rau7Q878sEnVQ2IXdbdFqPWL1ih
         +yOMPKCJ0W/lyLGhYrYKRyQbsljT7P8CdVCTSWWTt6aLGlWqCMgbhhVfdhwsHDAdN1bi
         CrWQCW2Ec1yCk7zCWBwKqdyk4xEzKMlcOTDMoVBR4ylY2gbskDWVPVsyLQgnSqPPnNdQ
         4PH6jYkexb3rpETD3UeJFFwI+jid+rh3AX57sjGErt+EHY4tIpqcHPxGYdWTk1JSQX7l
         p8OGbzwWJIQEnBjszw2Ppzg5I/bf/Rj7ulfRf75qcNHjgIGoC00BfuS1JKYUjJzCTZ8X
         sX4g==
X-Forwarded-Encrypted: i=1; AL+hErH9kdB3hqDwUwdgIBU8RMRVmazZuoZkUhRbAbQx6SqNN933MduWtqPyJHB69l04E0qFpmKkHinp8BeJv04=@vger.kernel.org
X-Gm-Message-State: APuU4Z+BROsfnWDqt0Yj0q1CYDcIaW4OOZsVXqq0AmkqwxEGaMWFa81k
	ZIv0TjPX7LbKgmJ7vW4onSVdDYyDttrW4QKJuOf0xRDnM/QxfarJ9b1SoRJLqTUupqQ/0NS2woV
	lqhTDPI7nv67FDSLn/8hH1C9nfd6WLjI=
X-Gm-Gg: AZFdTZdJ1QF1hoOq+ARb8lDgsA2Q1dn59lZPZ2YyA6z0TxEpB/xAAQthw/jpk6MA7JQ
	ufXr6iyXXKDvmvEuEJDiV7n2gO/EBgpaqTCk0LIIIob9Usp9Adq8I5RgIpDG3y6adjDuXlzAJTB
	mUI+P15RTg/fLqzz/D5HcqW9fGAaEeEZdoQQpNEoOvA3xmduJ4+bH0DQxmr0Re2/Y6kJZfdz660
	cCf9nWqtvbED9XjJtkWSgRpRioKV8CKN+Yu/25NCR6LfIoRnM1gfwGm6Ii7b0VoqMJKIfNkjYEG
	8v8VgMkAYRbodIpih3hLO22UwTx61+LsRJM5M6C3nojDurFKbsuzJMg02Ezrf7JNb1CAQKgGovD
	9BiiCLnMDpKlKg0xriCmnO5Digtp+53Sq89CGwdhJItorC6PcJcoLC5XxyUJ3CwoStsM1
X-Received: by 2002:a05:622a:1393:b0:536:7220:1d37 with SMTP id
 d75a77b69052e-55e99106befmr29245191cf.55.1796962412887; Thu, 10 Dec 2026
 20:13:32 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <179682523132.1752600.56310336593378823@gmail.com> <179682561290.3307.18334123472131415324@kernel.org>
In-Reply-To: <179682561290.3307.18334123472131415324@kernel.org>
From: Alex Guo <alexguo1023@gmail.com>
Date: Fri, 11 Dec 2026 12:13:20 +0800
X-Gm-Features: Aa3M54qefiH_SRM35DlUO4pBa1AK9T6FdxM_0I3LqlOmbZ3JNdW-itPqiGZqD4g
Message-ID: <CAAi4Z-eFyCzNO7KGGB0_YiKFvnOax5a=RoUMYQ0RXOSUhYv=Tg@mail.gmail.com>
Subject: Re: [PATCH iwl-net] ixgbe: report active DA cables as direct attach
 in ethtool
To: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com, 
	andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com
Cc: donald.c.skidmore@intel.com, intel-wired-lan@lists.osuosl.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

Some missing information for reviewers:

- How it was found: by an LLM-based static analysis tool that starts
from existing bug fixes and looks for other code with a similar bug
pattern. The report was then confirmed by manually checking the code:
ixgbe_identify_sfp_module_generic() and
ixgbe_identify_qsfp_module_generic() set ixgbe_sfp_type_da_act_lmt_core0/1
for active limiting DA cables, but the sfp_type switch in
ixgbe_get_link_ksettings() does not list them, so they fall to the
default branch and are reported as PORT_OTHER.

- Whether it was triggered: no, it has not been reproduced at runtime.
The report is based on code inspection only. The effect is limited to
the port type shown by ethtool; the link itself works.

- Testing: compile-tested only. It was not tested on real hardware.

Thanks,
Alex


<netdev-bot+sinfo@kernel.org> =E4=BA=8E2026=E5=B9=B412=E6=9C=889=E6=97=A5=
=E5=91=A8=E4=B8=89 22:13=E5=86=99=E9=81=93=EF=BC=9A
>
> Hi!
>
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.
>
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.
>
>  - What hardware the change was tested on. For driver fixes please
>    mention the device (and if relevant firmware version) used for
>    testing, or say that the change was not tested on real hardware.
>
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
>
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
> --
> The evaluation is done by an LLM so it may be wrong, if you think
> that is the case please reply and explain.
