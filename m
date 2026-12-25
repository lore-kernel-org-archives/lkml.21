Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798241329;
	b=pYX31OeHL7AhcmLV8T+wcCKjz8rfOx+ElOQ+vxl+u+rJJUAz+EOu5NwwpfYXdddEi91j
	 U45lrCNFwCu6UO+5PnVqewkjrJL/jEQfJQYZixVLLi3DDgxjxw0tkzkqaHpsupjoHu9Pj
	 PFMBENNju/+AkvYFE0YoJb4iCkWj0LJS4B0NB5edn+q7ZiuWsn22nwhRTYrA+ZoC3dq8u
	 zIpj1V0vaXuPF8/0OF1UzGxNzrbBsjugKd8feHhEAqYFvaQtjKkR/msgd5u4hV8ZOSwEQ
	 qs7DVsi3hIZcKBb9PyqddzVxcTuPJSSztdRFekS+xM+8qsgfuk6jbJWCbokquIJ7+sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798241329;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=mH7bVidmP4/RV4TzlVu/QGfbxN0hAQM+apV2JYaO/lE=;
	b=duenLFVF8cFXFGFS3lkSmRcqFpRuf8fzwpdmBLavC8Z47dh6KFyC/fq4wlVfEYyJoUoq
	 /5GVcB/TA42XkdVULKlD7YeMvurVqG8jdRMrrJgCEL2kXJcA5RF++PY2X7GDMo8xk6db0
	 3ekqbkZfgYGgL6u6wa1xM9/+aa16w4hLEFU4NblhYjMJchqXXZocu5qQGRLI9y4w/4r2q
	 P8JRX1GjXBM41HSpE6jDS6z+gkVim+EbBz87LA/f5nyUU4np49GqVicoVCU7yO4Oib0VT
	 eOWs4LJbtKBNX1cras/V90cXmhT2ZJ6AjB4iRvs1aHVEKgaFx2UazPG+KISkaWmp8rQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b7S23Atf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 081A3606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 23:28:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b7S23Atf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D7F951F000DB
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 23:28:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798241328;
	bh=mH7bVidmP4/RV4TzlVu/QGfbxN0hAQM+apV2JYaO/lE=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=b7S23Atfb1R21Lu8RKSbMK4YIxWeLgIUEFVvwp6+vObthy/8dbE87aN9qVegepOD4
	 t5RWTz7v0ecsBmIirm/SA2wieYDzg4G2Dz6U9gzSiPv1w/8ZDoM6ZGNVbrmGOLFBNy
	 zVXjfK3L1AuK2fhaKnoJGeTcAmrFc5TQVwbCqwIegt3ueUrQfT4mjo9MxybFduKuFF
	 rIuVhSQjXtgRn+ueyS8aZKkrH/bCd8fPhX8PPJvg5fVc0W8/kcgRmMQMlnTi24bcss
	 rIgeYzfruD9pjzUMdWIGmfVYPo0rFlHeuk3tv5qgZfbD1Xw6qOr3/DcsPz/gOcvnFQ
	 Ur8l37nn9etWQ==
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b7ddb99db4so4711357a12.0
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 15:28:48 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFHmiW6Q7+VNIX8Y5h+pCttwL/eCy28sNOQ2C9JqcLqIRDXxdiQZlIB8H0HclhHaAPYRTNh1S0Bge7gGL8=@vger.kernel.org
X-Gm-Message-State: AB4q+uG9biO7j+7MijUWxF4XLtsSLDlPY+JLv7fZmYKxKopFZ27tnQKL
	zU9LAmZcGkUgjJZQV6hY5IpiE0EI0Nu06/pf4nnPL35XeKufHqfwyZW8wtwRk3UVcDROc+7iDJX
	DS1RYnFaCMi+GEoyAp/n6Zziik/cPf3w=
X-Received: by 2002:a05:6402:2713:b0:6d2:f173:66df with SMTP id
 4fb4d7f45d1cf-6d300559a48mr7332354a12.45.1798241327580; Fri, 25 Dec 2026
 15:28:47 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261225191239.hXnE786d-lkp@intel.com>
In-Reply-To: <20261225191239.hXnE786d-lkp@intel.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Sat, 26 Dec 2026 08:28:35 +0900
X-Gmail-Original-Message-ID: <CAKYAXd8_XJ=T7ja+FfSi3uDq5Ko3DG8B1PYgo_KTMnYfjsgzsQ@mail.gmail.com>
X-Gm-Features: Aa3M54rMwTrsyjeybvH7fL5SJPYyo4kIjCIYuMqnooWCXg3rdTk6NIIgKmFz9TM
Message-ID: <CAKYAXd8_XJ=T7ja+FfSi3uDq5Ko3DG8B1PYgo_KTMnYfjsgzsQ@mail.gmail.com>
Subject: Re: fs/smb/server/smb2pdu.c:1911:7-42: opportunity for
 str_enabled_disabled(conn -> rdma_transform_ids & BIT ( SMB2_RDMA_TRANSFORM_ENCRYPTION
 ))
To: kernel test robot <lkp@intel.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 26, 2026 at 3:22=E2=80=AFAM kernel test robot <lkp@intel.com> w=
rote:
>
> tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.gi=
t master
> head:   a79543c10b2022bbe6bc557a4c2f945f3b959e9e
> commit: f7157d148d05a800a9a24028266f8f821f8b2b98 ksmbd: make RDMA encrypt=
ion diagnostics conditional
> date:   4 months ago
> config: i386-randconfig-2102-20261225 (https://download.01.org/0day-ci/ar=
chive/20261225/20261225191239.hXnE786d-lkp@intel.com/config)
> compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
>
> If you fix the issue in a separate patch/commit (i.e. not just a new vers=
ion of
> the same patch/commit), kindly add following tags
> | Fixes: f7157d148d05 ("ksmbd: make RDMA encryption diagnostics condition=
al")
> | Reported-by: kernel test robot <lkp@intel.com>
> | Closes: https://lore.kernel.org/oe-kbuild-all/20261225191239.hXnE786d-l=
kp@intel.com/
>
> cocci warnings: (new ones prefixed by >>)
> >> fs/smb/server/smb2pdu.c:1911:7-42: opportunity for str_enabled_disable=
d(conn -> rdma_transform_ids & BIT ( SMB2_RDMA_TRANSFORM_ENCRYPTION ))
Okay, I will change it.
Thanks.
