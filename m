Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796867222;
	b=cgyD4x4b3DTvGDO7L0jTDlW6c902ocdSGHsagebp43K+V3RWJSjvVRQspCEKd31zYTdY
	 Zf5ePY4igg2WqRwiAM33AiipaVCVDHwKzce15bz4g17DqpmLCzPoNO5kw6Nuyseaw3tFk
	 uykRdcCsJnMLGNzk4VurAjB9jNQRI/xdDejgKa5FDQu4tNPNhmuKObYogpaROZDb8MXIR
	 b9JbMOPj/vvealwvlYDEDGm7IXyxjl22bbWAn9ziAr0Ui51Zdf3nMTfQKw1LZItEGo7DW
	 QsePlFK83SXyZwMV1uBDCk0wYHpPewXt5mCeZV77TbKP3mH6U/6DQIBCYDTFZbZQfpw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796867222;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=l/75kLI1jHSMXZBbHp+Wb2+8MrD6Hu+hopj+n7dxBrI=;
	b=Y+ACY35K9y17Xq3DkPTA5Ps6Fx7vzvfgcNAf3rOr34biwPV/hDm8l4FD+qWrkBKO/hZO
	 PIbDIgMw5h4ajMGFpJoQBufiX7JZSJJ1/jsSpWII/XcQ/BJzxinZgKyRjFCE3jx+QLb9y
	 bqcDMTUmRjYU2NSkK6dqBpDvX+0I3zGRZP/ANY2pkOMNsnDl4uewOly7j7p4uKJJyig5P
	 PQfCJaaNNBr8R0P+kak0UwJLaKC7Nrn60Uw8wQj8e+NANGkmFxta8KVx4UZFNAqwxPmwv
	 TKPtsMqOZteUQYnCqAtkXMcVIwGRiyxsRrgwyIY8XNyNABfhATHTto/N6ayEcW3Q8FQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b="Av9/q82K";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE0EA606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 01:47:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE0EA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=Av9/q82K
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-ce14f644f55so57922a12.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 17:47:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796867221; cv=none;
        d=google.com; s=arc-20260327;
        b=eM8N9Xt8X8OOGIBFhbQz1MB8L6c0LhZuQY6ZdH/2Cwszu8hAkK46BANFnO6K1QvAv/
         MBxVq46OOWAjYALaI4jXjtC6npA0sCgWcNxHymCiCqNVKk/6yC3M//U6F7Mybuq1VlJh
         g+zFdfCZBPELG3o0EmZLRiBTn2Kw3UokToE03uR50Awzh8vk28aXpWGouJkrUzKbMzuN
         nhOaIgXFKGkN0cJLr5oV1fdafjuh2gqk9/T+oxFk7aROhtX8F5u+ooWzQYryrdWwGtvG
         /vLXZGXgUaQlgL6+wGKUdUYnMRnS04Up17zPDcDod7c+2+8y8SHm5O8orpeXTnuh4nP4
         0nMg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=l/75kLI1jHSMXZBbHp+Wb2+8MrD6Hu+hopj+n7dxBrI=;
        fh=2+kSfevvqMj+dBClUmppqd+bINUT7Xxobn6fBA8A5IA=;
        b=nWa9R0O9ILgR6cok+s5MTCBHk0c7TUz6ek6lbp9IdDo/oar2ypb2hozRKyrXiKv4Ui
         pfv3YHgF0/HAUpCds2gGVeWUpNWFSgflzGj1Elb4C3voNxMVJ4oH914F4wuu33T7OBj8
         kjPPEGMsy/vxRYud3neyaHSWwiQQyre//NYu62LKgk4AcmcYXN+MvE+PuSOpPEovgh0l
         zPQl8U+5yu9WSzAA2Wzj9/L2t40D4b6YMovbobQrgtrXMTHy60L9Ly4+BqIZvfBZorJ2
         ArtlVQQ7gF001oNvtbyyzPEdDi+vJVWpP27EwT7SNb9b0z8tFdYuTFeMOIIDc8jiASjq
         /3pg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796867221; x=1797472021; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=l/75kLI1jHSMXZBbHp+Wb2+8MrD6Hu+hopj+n7dxBrI=;
        b=Av9/q82KaSpOiVMfR9CBKl9dWBSMyDxbco5irQ40VflrmAdsRI+CwWFe8pktp5vhoe
         odVn3bLPde03RIzOgVNW5zmMMECAN7bZXM5XWH97lfaZ1exkKi0n6/gCNbfkAnWuvLMc
         0+1sdntxPycBV5YW9T5iizV/0yNqBiJR1lN0guI8Q/Y7Muas2vUGQQBius7c2YUfhqoI
         L6CVrq1AQu6dr7BFrEawK1uCHpm95KPKAu5Uf1dXkEOBjZwzbZLmQPyr41bM2PDx/2fM
         JFTc+bQ6BYv4OwKIERdNrF2awhfC5Y/FjQsHp9if4tXxSxF4brPGhyfPzILVeLSWJ2XP
         huoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796867221; x=1797472021;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l/75kLI1jHSMXZBbHp+Wb2+8MrD6Hu+hopj+n7dxBrI=;
        b=d1os4iNmssDgEI7xathveUe3+TGh8W6kRY65SFTS3SuRtIFOfVZO3a4hNjAw517Vca
         /Bn2UUiObgJbfyiJDdEfSnhs5J42gkS/NlFIy+Nw3n+M2NJB4gJH408Fz6FDMM+vn4nv
         x240R5LumPQjXfzq8aBotAc/8x+YopvQdn1OpWdNHvWwC9UEPaScfCLhaps/5iS7FN6U
         VmX4k9mDgEtZqMA5IaMgAX3T2AkGV8gkyfx+6RCyL33T+NChaG6GUiDgO4nO3XsnQEVx
         NX7AcRo9WvXnlhTxfwlA2y1JeAf9VtH31BaE7psVoEYSvPlNCOl7YdwRg7ndG+XrPjoA
         TiCQ==
X-Forwarded-Encrypted: i=1; AL+hErE3wMf4ZNygQhGPLDn9Q7aDoWB4nI3e/6NVVeXxy+GzILCfl0GO1kKfclJpGJVn4widCl51w4qNi1rr84w=@vger.kernel.org
X-Gm-Message-State: APuU4Z9NPDwrtlPuj9bYSVkpOP0zBCm+EjaGdJ7bbgdf57fhJF/t8n7B
	wbYGaBuQuMU2uZ4TWpw8cMmUSbWNo5llLsKuvhwbdJ2ILtoQm5PF9Wym7iS33gjxh0PY2mBh6DQ
	mbtw/hd0YIJdD/NgCXWlydnY7WdxvkqOxQwxFYQbi
X-Gm-Gg: AZFdTZdiZlXHMswQnNNUxIPagU4gPgCkE8uK/LHqTJRprlwD80Bv+Jend0yh5hBly/Q
	pHxOqLSF9T2mfEzLJZX84XOfAyfp6vfPrmvarWVJTMb5+TG5XK3MjuudPMupn3JsgFAP9vVwu2F
	v4BoVN169reYChpj6Vd5yIFgAY32MmNt0XBr/FXaL/PWAfi4sV0Xac3qAGRN3xNDhKjsKb3Fppj
	L6XZHZZFMloztnEFy5CeiNLSUUXWu5F3H90ntl5NHKSD5V6nUMIYDnLJTVgcFpkbYjXeE5b0i3O
	fpdRYHA4y58A9Z7lNHuhpbeCsuHoysyKT3eFpQsJPZo7IGJbUm+MX6gzgAg5GrDmAiEpdOg2k2/
	5jqvC9DtiwRucpM1KKd8k/CoQO1a3+VT+amcUSlcuhm1GXQZgeINruo267VNpfyHjy8+m
X-Received: by 2002:a05:6a21:468a:b0:3eb:3b69:77b1 with SMTP id
 adf61e73a8af0-41c5bdd1f68mr4760777637.46.1796867221338; Wed, 09 Dec 2026
 17:47:01 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207114433.2340643-1-caixinchen1@huawei.com>
 <20261207114433.2340643-5-caixinchen1@huawei.com> <CAHC9VhQR3gkf5H7hc2uG+nGHCvJVoDg1vQyv6G2SDx1_usAVdg@mail.gmail.com>
 <e00e996a-1372-44ec-849f-990f24a71727@huawei.com>
In-Reply-To: <e00e996a-1372-44ec-849f-990f24a71727@huawei.com>
From: Paul Moore <paul@paul-moore.com>
Date: Wed, 9 Dec 2026 20:46:49 -0500
X-Gm-Features: Aa3M54pimV-qnuzWW_jEPxJstX60aF5SK3PDvs2mpid57rKZCgYGvgicGfp1-BY
Message-ID: <CAHC9VhSa+eK1GVRsm=AdJd_UbJyWgmakSo-wOONyGJJ8BEgHXQ@mail.gmail.com>
Subject: Re: [PATCH v5 4/8] lsm: remove unused lockdown audit data
To: Cai Xinchen <caixinchen1@huawei.com>
Cc: nicolas.bouchinet@oss.cyber.gouv.fr, xiujianfeng@huawei.com, 
	jmorris@namei.org, serge@hallyn.com, shuah@kernel.org, kalevi@kolttonen.fi, 
	maguicai@kylinos.cn, linux-security-module@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	bpf@vger.kernel.org, lujialin4@huawei.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 8:34=E2=80=AFPM Cai Xinchen <caixinchen1@huawei.com>=
 wrote:
>
> Take this via the LSM tree, thanks you.

Merged into lsm/dev, thanks!

> On 12/10/2026 4:19 AM, Paul Moore wrote:
> > On Mon, Dec 7, 2026 at 6:13=E2=80=AFAM Cai Xinchen <caixinchen1@huawei.=
com> wrote:
> >> Commit f5d0e5e9d72d ("selinux: remove the SELinux lockdown
> >> implementation") removed the only producer of LSM_AUDIT_DATA_LOCKDOWN.
> >> The type, the u.reason union member and the audit formatting case are =
now
> >> dead, so drop them.
> >>
> >> Reviewed-by: Nicolas Bouchinet <nicolas.bouchinet@oss.cyber.gouv.fr>
> >> Signed-off-by: Cai Xinchen <caixinchen1@huawei.com>
> >> ---
> >>   include/linux/lsm_audit.h | 2 --
> >>   security/lsm_audit.c      | 4 ----
> >>   2 files changed, 6 deletions(-)
> > This looks fine to me, and we can probably merge this regardless of
> > the other patches in the patchset, would you like me to take this via
> > the LSM tree now, or would you prefer to take it via the Lockdown
> > tree?
> >
> > Acked-by: Paul Moore <paul@paul-moore.com>

--=20
paul-moore.com
