Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.72
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796416290;
	b=qfgPSxZZKUUQx2IUBEQfasmr7XT7hGR0nbqyllxwlZ2VxEpnQG1HjZMHpep3IpRyNRGw
	 zwT44re1cdfXJv0/MLtdhJDCYN4RFF2hmGzTbVmNZKncLhKROUaTkPLEXDoIvk8DNJfqN
	 bOXNfCphAfsTFqsZWKX01QQ6SQt+NAj0w+gi7GUg4G0+NB/O9WAAYij45t0eW8pT+3mdf
	 /Vi/C/UkxYpP7cBQbq6KRmjo2pXioOKGrC55GuTqlObA/jzstekTCtpyqGjs+AhTc0hFT
	 35s0bsjnbK7UXq0b7wnpPhQMcLS6R3ZVIrQFQKxu58g/ItAeqA1NkDfwYJUY7OtOpug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796416290;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=sLSf4p7wjjIL6oI4mw3GTsmVIk9G+0orwjkC4hkyRAI=;
	b=Q8/wdHYqrJSTq49oNQLInHwp/SlEhjZpitO//wnMcwUUJr+8tnw6f47cixwC9qTONwO6
	 vDm5qJwSqrU2+youXK91DL50+mYEatTbeDE69JcoWuUGHhUV4KTpdPEpx7Tdkdy/qnYCL
	 3/0xFiRhU6offX7/JZSgrz7vo+J+dpy13w7WH+aTfpJmEb6p6JdTa5vaO1nkukUWlILAq
	 QWl5gJDOiaeKQqtMtJJrNT2pbGgACWNQrOzfQZvM5NpgLONTNaZOJUPz68h6fYsD7gHh4
	 zZYpwBDB/7F0bVKuMWXUVHWKmzZvEj8zO4dQuadE41AJit7CJFEMz8C4by9GOb/T74w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Yl/dgBOz";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.72
Received: from mail-oa2-f8.google.com (mail-oa2-f8.google.com [74.125.231.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32F02606A337
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 20:31:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32F02606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yl/dgBOz
Received: by mail-oa2-f8.google.com with SMTP id 586e51a60fabf-48f1c6a7779so792388fac.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 12:31:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796416289; cv=none;
        d=google.com; s=arc-20260327;
        b=jvREzJbcBauK3oEfkkfoY5Pqi6aiUrwO3Q7nrQRUh8X82l6VnUVwJcHM5bfPVnK9e8
         nN9eBb/27Z/o578KWjbayXYLbmabLBLjNQfN8QknK1CfCtFJJZWciMiGbMCsqBtuQyfy
         34Vr5BUtxwh7TRnKUwO0TOZAnJscrAG+PO1O9grT2aai/IFnLUOJTwgFr31Y0YWP7MVj
         yKckcYIKMpa/j98md1CS91ptHEnAxiQBmLPibe00oAuXh3nYDRmqTkZGxbr90ZqQIYau
         wpJJ5Q/kyauJuzx504csEpKziHay+NkivnLgr54G8ed3bmoypCFOqaQtHgULXd2qP1uK
         lWBQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=sLSf4p7wjjIL6oI4mw3GTsmVIk9G+0orwjkC4hkyRAI=;
        fh=M2pREO4ZB7YhfvUZYi4/XeHMLwpCnFdPwKbSrVX7EkQ=;
        b=OVP2oQW1sSNGTEc3qDgWrRGaEgtlOYL6aqZ2kb6Xo+Aek3UDKS0Ik0C5p4shieeojX
         Jjm3mqcnyLGlB6V/J1VIdj6EcCKecdVYMDKqWyZ+9pIfzWMhK2UO19wWQVRtY+KERpfS
         JgoO3mg83XKkMqvHNClgRAJjFKz6D5ToRt2rvm31yCOemawdT+MIZU6WtwfZdmdXgJEg
         oCg0WPlw1HcLJQMpY6I18p0bR7U9FuY7i4xNk6HFz/y+I7fJYjL5uI4kjSvYOyuw27jo
         nqriNGF/K/zMTag2JVy1bT1oqmOa+j8MvZzNyCz5Qyv0OEhgmFiG/5/+H69Uk1pq53JN
         WSaA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796416289; x=1797021089; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sLSf4p7wjjIL6oI4mw3GTsmVIk9G+0orwjkC4hkyRAI=;
        b=Yl/dgBOzgKYwZS+7IuEabiP3sqHsmYDzjnZlYQFYxaKxo75hN2Pi2l0+5854aqbFSd
         /gsoEB7r6qYSGWwV2KPrlweOajrGy/2VKicymbCr+BdFtS1Ya1wuna1fVUA3G/VM4yEl
         pgFsSHUkEAmWuO/8xqZUo8FF2S/mHS8Oe/n+CK40y39id9FI0Sd+x/iTjMv8bpdZWCll
         2M9Fa5n196UbA7pZCeEEiJsbFnFszF7Oj9YL/49MnEnjuOWcp/q3c0quwqAI1vXUXQy9
         aW62VGvqSTeJn/krrhguWlFnOWGWEVika445HWQZSvnySW+QFWPMMIfJ2xw2DcWzwJvK
         xfgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796416289; x=1797021089;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=sLSf4p7wjjIL6oI4mw3GTsmVIk9G+0orwjkC4hkyRAI=;
        b=VpnxvXGmhJ4ybHmK399lqSx5glYb93e0yptKs4VY3fCIARFXB6ooA6giqMIac1r2yt
         48xscYUQmOXUPuklzLh2Znj+siXbhXelR3litxpaWuitn6aDyN0ZzQq8EAhM1eIAbSLO
         5oen7T5xD0RiSQzyDF8dWjUEZwUuiUL0pXIu+jC/6Erfyw4Vky9t3oEQAwKxzdMfSyEC
         tOdYW4gw5RJwu0rsGjE4bOtOqk0IGQw3ViYx5BGZwDhW6exBbmT81uKOtgQP/CEtIHTM
         xC9mbzUBFDsCRa/5K43j8Fz80sIhIF3HktCr3hGh8WgA3wDO+HhmcvGCYlwiica7DpJF
         cxJA==
X-Forwarded-Encrypted: i=1; AL+hErF9hDC53XRI8HVM8lcoYOZ888zaxuDJfChsAvK9Z9XQZPdK9+fSDWnZK3rFVbMJCqia0rxWssNFWd2YosQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/VionbpS99N69IITYCuWJ/H+SEv4PbgkFqNkxsip2TcqW8yAYt
	1uK6Vyc1cVKKtazKEdY6WYTSTSu1diCozepvDbysW5JTOUoOmV93w11euSmkEV7cKN4wd/4rIuZ
	nfvrhua72ZEnaTaKo4BbmhuK1xf28q3I=
X-Gm-Gg: AZFdTZfRnuJ7Rm6Wc1208d8pa961o+BITdocRChysnLM1Sijg2HTrdiLalxT1e4P/gk
	mygrNgdoRUnDj328kIQuejitg5aZd+JAddyoBVDXBNOwc2ri8EG2lhcBGxVOjIkoXyWTbWkfXF5
	6R/spHUzLddhjKs6usDn25H7VHmxJVPDAeUo5FDiO4BEgtoVdvKaD14Ij5g9lqfTtVxuattUNMn
	GGInfr1yo4lIH8RGqHmBBRUp9k+mxWabsdmIPn1KMb0ybCh0/iQ/3eIjh7ROARFVSz0Z+gBKsi+
	19jIycX+z4VterKqStb8J5uDCUDfSAwzYONS8WuCXDwqnkAlVENxeIeYFO0M6tS0Oaq2XMMyjOn
	QPFqSiUb5EClKkreF9vIsCthA7Xoxk4cIMVFYHoeCh3gVPADpdl0cvLytNkR114caaaOhQ8daSn
	rGkSCj88OxGMj3TLmDjW2Qw8jqx9COu6FsT1RbRkUnIbtHeqZOvc6N
X-Received: by 2002:a05:6820:1c92:b0:715:10ef:578b with SMTP id
 006d021491bc7-71bf21ac234mr2756281eaf.62.1796416289126; Fri, 04 Dec 2026
 12:31:29 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261120090022.44526-1-dennylin0707@gmail.com>
In-Reply-To: <20261120090022.44526-1-dennylin0707@gmail.com>
From: Hungyu Lin <dennylin0707@gmail.com>
Date: Fri, 4 Dec 2026 12:31:18 -0800
X-Gm-Features: Aa3M54okLixln3VzqT14IFXv-UgbOhdVdudzpD8A1wZIEa4eUPBXxLFTJH6nK5A
Message-ID: <CAGEkeHcFgMC52C6JTvFNvf764u1Ywk=4wRF8+CX4nhLwEkO5_g@mail.gmail.com>
Subject: Re: [PATCH v2] fs/resctrl: Use open-time credentials for task move
 permission checks
To: tony.luck@intel.com, reinette.chatre@intel.com
Cc: x86@kernel.org, Dave.Martin@arm.com, james.morse@arm.com, 
	babu.moger@amd.com, ben.horgan@arm.com, fustini@kernel.org, tglx@kernel.org, 
	josef@toxicpanda.com, linux-kernel@vger.kernel.org, 
	"fenghuay@nvidia.com" <fenghuay@nvidia.com>
Content-Type: text/plain; charset="UTF-8"

On Fri, Nov 20, 2026 at 1:00 AM Hungyu Lin <dennylin0707@gmail.com> wrote:
> Writing a PID to a resctrl group's "tasks" file moves that task into the
> group. Whether the move is allowed depends on the PID written, so
> rdtgroup_task_write_permission() checks it at write time, applying the
> same cred_ids_allow_move() rule as __cgroup1_procs_write().
>
> It checks current's credentials. That may allow a less privileged
> process to trick a more privileged one into writing into a fd that it
> opened. Commit 1756d7994ad8 ("cgroup: Use open-time credentials for
> process migraton perm checks") closed the same hole in cgroup by using
> the credentials saved at open time. rdtgroup_task_write_permission()
> still uses current_cred().

Tony, Reinette, gentle ping. This still applies cleanly to tip/master
and linux-next. Could you take a look?

Thanks,
Hungyu
