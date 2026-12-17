Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797548571;
	b=Pf0j513/P3Sj/NpwklgWGZ4SFCJKPFhGG1vXCEYgwQig5HAEdqAi8dTzbkQrhj2Sadk9
	 yWGi3pfGw9BKFky+z2OnKpgUvCiq4H/b5waSY+9j3uPLiHGGxZAie6ZPH+mFKFWtQLubA
	 sWsuwOGwdI+nZptnMwKego3FgwhDe1qV2Is8S236PZiZwPDaspYZxTvTvjQcnUGbAvCTJ
	 hwIJ3zegMgGZG89eujtQQP7cpYhqJk3I5HuOLyltBhLunOwX0yor6vD24UojNMlOeM6QQ
	 7usGrZTMEx0/4+WoRlS84WQAzyQK4nT//u0leZOG7zyZQoeqyTf60+y4rKAUNQdLbLQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797548571;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=hGlAekBr0LawRRVMBqnJJip8mDZJhyxMjTNma1DnblM=;
	b=JpOKuhHQoyMWzM5ut4CmtF1G6YybEULr+fOje6Sb7TdZL/gbMA/Uyy4eXi4LzEfvwsgA
	 WknPqppU/PS/0e5WsUwTj+Y8oRYpYMRwRQtnT5WWBC4WnpA22lN1z1swygaZYhlMi9fbv
	 6asZvJF9gk0Rdi++AOHHgJWPa7b8bglOUEFERp7anJurAd01FOVglb3wNF0JYFtW+sGQ7
	 JALpiq9A8z/667ebrvJfHYaqusAJnYeE9p67c8wohr0Vn94PhD9kIcLVIuII0d10+x436
	 rdUOWB5uUS0ZqrewLsICgBqlWgd/NMJ/KhloiyUGHFj2WQLuoOwPYNnX+/YSrgRY4jA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qtyehe8u;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA043606A329
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 23:02:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA043606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qtyehe8u
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-8661aa3ff7dso187402a34.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 15:02:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797548570; cv=none;
        d=google.com; s=arc-20260327;
        b=oG/g89R7F0UnSzluhObTbmhknTfPYpYfVkrS1KGFXG9p4e8aFSthVNqIXtKAHrFi6o
         ik6TUSYAlFtzy3ZjWYgXhHQNorsThYocorsdgwQ1F8/jE/wvsY7hlHwJs2oBJnLd0bQg
         qMlITqKGKFp9+xD+Zg3aHXXPe58Lk5kkNuggzEEJdwrR1AEK/dPmjnCK5zhGM8mkYfNQ
         bkOdEA7smqZiOUj60aQHg3dk1PgJ8elNdmDfPFAT4fEQ5tlWOSWDRwF6x8AWshAQmoqm
         ZdUVToW9KFdR6+fru3An8u0+WZg58S596bQAGI4HVQ7LgbfVIqBDsRufysr48aVKHZsj
         U28Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=hGlAekBr0LawRRVMBqnJJip8mDZJhyxMjTNma1DnblM=;
        fh=O/wi1724fsUFQ5/7GZhxoURz0dI970a5UM79roU+Nbc=;
        b=Cy+vEqrOAPgF3Cw5HNZOyDpYnzul+0VI0jZ7BVrRjj/KL3sajnV9b11lxvi4IXHTP5
         7XG1BpWyzsOisIrVQZ7iW8fUCmS+c8Gqd4NDpMRzyNhIdohzNRwKWmZcdr2WHjotgytr
         dDH7MXFL8FyROH/aPCdOvsibZE+5/zRjEwBHDhKTwrBlYi3MjXs8ILIiFUcWdX1lKbPr
         aUz0ZydDdDPyhyIvYjzRVj1KtoIkffY3aHT9v3rG8Scbhs8ezeuGXlhP2CN1ZYVZcZHo
         Bacjo3bfw6nZfIpQaqrLc0uSnyu3IpZHGIjfxLCa63g8nd2mTRDrnJvB55zuDbDEecbk
         +BSg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797548570; x=1798153370; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hGlAekBr0LawRRVMBqnJJip8mDZJhyxMjTNma1DnblM=;
        b=qtyehe8uN9gBbCycVqyhUmqcxZeF3p7uY24GPIFIhgGDBZChe0gTPJGS4bMa8OXPEu
         ueX7TrcdofVXuW6OarFbEMtpaL0WIzD74oEmoyO0AumgLXkW2+HopH4zVmcfTkDmMXoO
         zFQWD5vC505QUgrzCEybBoaF2GyZgGBW9YYggKqkI598erbSMU2R7kCc6pQx84sappFg
         h8VVxEum2yzACjTCjC1o8ZqzMnR1S/rOlBbw44BUmWWfdXMP0m7uPaweqTXb/kxJVAr8
         WBhLt2O0ubi167fKkHkZOgednIxa/VMLgQSvnKTGYpNR2nlfUDLfA26EuC6x+DRl/rpm
         0pFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797548570; x=1798153370;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hGlAekBr0LawRRVMBqnJJip8mDZJhyxMjTNma1DnblM=;
        b=t5yZ7M71XdZF/MEjlQZLRaYTwN1bMYk7KHH2lxQbWX70p9xX0lRFfcMrQxS23PlMEQ
         Gxn2V07Gj32kb5cM1afw62HPJmCVWBgL/DHFMPCRxFAsLOzcw0amdrDKckOSgINXtyYZ
         oRVN1oBZ8ht2063BgFUMiO8SyyekZMurzdxQa6izRNUuPBTYwPIMZ0f5ZeTvg+zdo6uV
         OTfFCztcsuYqH6MlBCxBY/DGy6NJcoGSJuBH3bPp+FYVsH55Q8lEfgTsOF7oJ+LsA1MW
         8wd/fFj2+z3zbhr0ac2OZrbWgIhKPVymBR4pGn2IrC6tWWavLl8iJifm9ag+KEVrHuu0
         57rA==
X-Forwarded-Encrypted: i=1; AL+hErGlyBjyBfSVQTPzHGrPfYUoaZHsuYx6SewVSr3uJRR5Vck3cxybT8mLYKhLe3nXoc+awee2Uk0W37W8dEQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHlrSIiBRU7QJgAnzn6FKeUdWo/VI+wLizOiKOXNKmVZJ/HRkCy
	RtVt8WwOge8EN1Cx286T9bq/E7QMp8WurD+M+9AceZIHzvfUEgRS+6QQ2hQFZvWQQ5yzEjiEMf4
	mTp+TnPju6IwCe5rsm72snhPH5PQ3cRs=
X-Gm-Gg: AZFdTZcLBYE/Y5twSgYbWxY8JXKqJDjLUKINcBDzCRyStssE/llytAzorw0PO9Xswrx
	adIWKD1vTOfnPruMw1ZlOjUBLklSSY/wrdbz+nZ1fhSwnfZBpwHRfi9Kk/zi2OE54tPQGqO/Cc8
	SOSLXFRxSZOLqaYgdJiQOqZI9SdzEP2BahTSbsbeysj6it4GlXfHHz/24+6i6pL7iLzvqcZeYOg
	3W2uoH4B30TEZOrOJlnHDYfAoU+8L/nzcJ+44h+uCBKvbvLT1VgfpnwSMOT7jsVXckIdYh3NBMS
	TAYNRwAMh3xddrfz7ZPu6S5wozxFAfv7z41XD9qXjbUwp7PiLcuhLloacV4P7BCROWBjQnGZ18Y
	Fm0FrYJV5t/fUvaDJmjXPzZD8TLHE0TH9rRdrcNkEkhQ4mLsj0k6eulM5z8o3uuZu6cvYBIZs02
	yf8d5jE7ORe4GNDN7VQOryRv2lnpS8vu8reU0DT7DOqrO9fzPWZF9edKaCEgUZNwMvEStza3Kb+
	edCCVRI3w==
X-Received: by 2002:a05:6830:2b25:b0:863:d804:ec11 with SMTP id
 46e09a7af769-8663025d633mr4592896a34.0.1797548569765; Thu, 17 Dec 2026
 15:02:49 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203-gfx9-wave-limit-v1-0-8575fdbae19b@protonmail.com> <SeEyHbrY-au9fKktK-R-N-OVEwCNGwk0t8aMaQ06MobRSAl-D0Fb7tN7s8xLHKfgtB-5DpplqVU0f11szvH0IbUe09-jMQWd9CkS1_xA2dM=@protonmail.com>
In-Reply-To: <SeEyHbrY-au9fKktK-R-N-OVEwCNGwk0t8aMaQ06MobRSAl-D0Fb7tN7s8xLHKfgtB-5DpplqVU0f11szvH0IbUe09-jMQWd9CkS1_xA2dM=@protonmail.com>
From: Alex Deucher <alexdeucher@gmail.com>
Date: Thu, 17 Dec 2026 18:02:37 -0500
X-Gm-Features: Aa3M54oCfQT7XwlFcW68a4-_X64DvTaRE2NJgSxTDIhBDIUfK5jjzvjkkKKZaBg
Message-ID: <CADnq5_NK4q0wLFZi-v8M81aiV+nCOL7qz5G+ZmTrFyrOO_sKOQ@mail.gmail.com>
Subject: Re: [PATCH 0/2] drm/amdgpu: count both wave limit writes in gfx8/gfx9
 compute frames
To: =?UTF-8?Q?Eren_=C3=96zen?= <erenozen@protonmail.com>
Cc: Alex Deucher <alexander.deucher@amd.com>, 
	=?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Nirmoy Das <nirmoyd@nvidia.com>, 
	amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Reviewed and applied.  Sorry for the delay, I'm way behind on patch
review these days due to the increased volume.

Thanks,

Alex

On Thu, Dec 17, 2026 at 12:05=E2=80=AFAM Eren =C3=96zen <erenozen@protonmai=
l.com> wrote:
>
> Hi Alex, Christian,
>
> Gentle ping on this series. Both patches still apply cleanly to
> amd-staging-drm-next (e7b61e848adb).
>
> Thanks,
> Eren
>
