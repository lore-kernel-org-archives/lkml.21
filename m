Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796271176;
	b=sLAvAKrP7//Xbqgy+VD4bkyDX7r/svCBhMKlmxZ5jv2FQhhfWbtzoSHIvI4G1oyWBx6G
	 vIdoIJTjfcsHoKotp4OPlR7qzzNec3H5+kbQa5sUD6Ofe5gl08+jnEmBkXyKDONxZEsg3
	 1QWO4PpX40VEZxmq+6IYgp3ThtryA7dM74PB8rVBEaRwCqNh7jlG3qiRL1bDfxTckn984
	 Igu97PweBPvsO9kNo4SB3ANmvOxRULJT0hpCjcbnWt6wqpLUVfHrL9LI9NQi9HyjQZMZx
	 qKIDx5bsw+wJ1yVnCya43cv0uMR5WydrJPLaSdDyqGSDYto+1UeRZKvuvpWqhjIjjPA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796271176;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=u7NbEdvodsIqX8R87znW8QJaE4bw4IBd33Ad+5yzbXI=;
	b=Jdmv8wpsTnOZVY5ciaTdjAdH6h2p94aLB1W73XmWHSDAggIFYF+jrFEvVTWAnYInAcC6
	 LN2719H4jKTyvFmwNtGmiHfnZeu7dyXddOdg0m9rz0VRckg4c/9WfgWaboG0eSmBjFI99
	 lrEg/MQ+lRSQUdraGZWDZuDhkC/jcSYHgtFv8nzg3eYeGTKrXQ3KcamXOn+yfR69wE+MR
	 gApS+g0QhWUuxdjEh3vClkATNoUPQ2sFTl1QdJPnag+lkwWl3N3RfXhlPzGQxZVGsZHZY
	 WZey3eBSW9q3mWdp+9ORrBglOdTdqrEPypqIFbeXncWkbTxrkevRkIAX6rt3+FKNSzQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dPU24qC6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
Received: from mail-yx1-f43.google.com (mail-yx1-f43.google.com [74.125.224.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A33AC606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 04:12:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A33AC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dPU24qC6
Received: by mail-yx1-f43.google.com with SMTP id 956f58d0204a3-6767d92cde6so15008005d50.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 20:12:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796271174; cv=none;
        d=google.com; s=arc-20260327;
        b=U1inO9qkr2zGwIgEcO3tSJgAzn3A4ANfCUTiqcU6M6FD1RPACm9ZfnVwtVjB6SIQfX
         C79BShEc6L7x17Mu+NupT4Vdp5RDawbfF8Bo3CeAjt/CqFp8xVH7AkxZrInwGkhbTY7m
         Ho81AV+v360+GLdwVm0DFyCXC49C2YwWvGieCdAUYTtsiAV0MwQIeSrEBMFJQlLtWdzY
         Z85AxNL4asfiH1WThUTOlngorDAAGa/cmISPLLN23ZhzfBbsBYTm/cUEjNnVc7HXFXZe
         CpQCjcjTsT2PkrbCvgGSalBNqmpZzNrgWCLC170bNeMp2rnDizDsggYXBYgMdQi5s8Bu
         n6gw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=u7NbEdvodsIqX8R87znW8QJaE4bw4IBd33Ad+5yzbXI=;
        fh=pQEzAEuV50GIZpKDlAe9CvWLmlybeCcdz1GTkOyt8B8=;
        b=VfkfaFjwX1DAAb+/BjyP1HwKzQfGipbw8R1ex4IvTXxOvtZGH1JI9P0zqn5Uy8Wqn6
         /6nBDuyNuN2wxLVv+NUh4Ed8Sx7w5mCM/eTQcLEDOofret4e3ZWo5N1HEt1Go5kPuz5p
         sN5AB//abZgpY9GPBMN2klXgV7zr/+5Bjg5wjgvY/hm6N4pDOg7DJQ9IJclDLJIIpJu8
         RNFjXBpzpdwK7t/K/HmK9qP3JC2rO0hgINBgzL1o1FOadiSjKvQy9xtMYDJD4EXi2QBK
         ITITOZspvqhBSAgJHd1rL+a1RWfKsSVMHet0J0PosKGxhE2z1GLocLdfFJku/bvDvoYm
         2zeA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796271174; x=1796875974; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=u7NbEdvodsIqX8R87znW8QJaE4bw4IBd33Ad+5yzbXI=;
        b=dPU24qC6ScjfybFMVolIRHBFv8LtWjUvEHuH0qHuvnDSyNllJwDPDGUvzNdkTBZHG/
         ytiURYtypnCByF94ZQgykpKaqLTnmBbLHgiKBi1obpPKWG1FEgZ2FOxybya3/lXt2h5J
         /a2k169GpSf2V8nhWkG5B29+pdiQ0oQxtPHWNNB6w3CVqJxSYpyzP1ofIIqF+YCouZPu
         nabmXgzGhGu7QET39O5+SgIU6WqvE/dZ6MonXiNd0iDvqpAP1/IftBs6kwtyg6kx9syb
         fQJ1eDIoI4Qmxb8dAJWuNC8UR7UkNulKBRERRtLqA8XyIhy3lQ4yddq0o14NouhpVN3t
         ROxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796271174; x=1796875974;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u7NbEdvodsIqX8R87znW8QJaE4bw4IBd33Ad+5yzbXI=;
        b=qLmYM7o532wlGuNXYE+sxp2RIAlpHBi+5/JeGNXK1YUsFsQSqErZp/oWbv2IzoVeXV
         FW6XJu+fH14/I8AmDnMCBWHI68PPe6lIW6L5ud7+0Dl9i1lE+Auu+g/Px1p/Tsvh7coD
         eWCAKMr9gZXYHFZagJ1c/1tdKb/zQxDFSAbtGcvzPSgAV24DajtT5Ey+Q85Ct7tl8wS0
         VZbavFcLAr7D/5bCG4b9uukrgY3/aEvBkINo69oIxWpa7anvf7ZzXLiUMKCGaqdFRDEl
         zXSZbnrWdIgrKwnIMoxYYFw94PuytXJEZhiqTUU+xk4rp/HwDEjd9bqQAsbKrtzx3u+o
         84Ww==
X-Forwarded-Encrypted: i=1; AL+hErGZfc/Ki9jFDdqibfjJSOdSuMseHhNNH3xXxBPQfAOmITADjFUJu41QkEd82xrX4eIpb3oNAwfgr01jW+Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z8I/xqWPCg6tsbdPNE/B8M6QDb1mEM1tMRDWmrKsnanM1cgKVdq
	NlDBIICnhelt8Vf5YB+2Jqt+S4MOrub11Yvhnc2fgxO/+HNZCfZ/S849hnLJ0h/2WtWGCsSlU11
	+wzcea4dZg7wFFJ2wHyeKfjVjHrVbaJU=
X-Gm-Gg: AZFdTZfFEyodXqmL0V2iYTBDiPLIYWcB7Kb3v/30PK8Be7HON+ao5yO58dkxkiOtDGy
	kUEJs5a+E22f7ul0SF+P5efu/d7WKTofeuY+ugCDaq4LGdOUtCt3iQB/gvFJfA2EFA74d6NGFE7
	Ly9RTMiMZNa1t5Xh6jEocGGANjeHq1B+B5iVMM+IQu91PrJPvqB2ioEbQUccZoDBdCJ/WU50F1N
	WWJT8TbMxp6ZomNwWCK1ZbgMdY/XlX/HWwfL8RCTaLFs5Jdy2s0UQwKdqCU7INFmRXADMLMbTM1
	E/0aNn91/S6Py4prTwReUHf3zGmG7oOSmJ5YyjfxVS5OhMIi/DnKA/x3Yb+smOgvRPimx21lWPK
	z6HB4H7JoijV4OhqVu+g26uYuLAhGPDrcZgYfqI8YSacDYGn2H5jnQhyHo2w=
X-Received: by 2002:a05:690e:1c1b:b0:67d:b425:fb83 with SMTP id
 956f58d0204a3-67df43ce37dmr20008098d50.33.1796271174594; Wed, 02 Dec 2026
 20:12:54 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202100555.3122236-1-gye976@gmail.com> <29badb49-7a4c-44af-be4d-f464e949452b@ursulin.net>
 <fe7eedbe-02ff-412e-91c8-f81e937b12d9@ursulin.net>
In-Reply-To: <fe7eedbe-02ff-412e-91c8-f81e937b12d9@ursulin.net>
From: Gyeyoung Baek <gye976@gmail.com>
Date: Thu, 3 Dec 2026 13:12:42 +0900
X-Gm-Features: Aa3M54rwF9ZW0O5Dgo9GjVj_bRRMY_agEJuppIcdPpRvH-RTmBiXX7Qm4DME5-0
Message-ID: <CAKbEznsUgT=n=eya3gk3d-RTft7FsDh+J2ANh0UNpgN-wgiwSg@mail.gmail.com>
Subject: Re: [PATCH] accel/rocket: Parallelize independent jobs across cores
To: Tvrtko Ursulin <tursulin@ursulin.net>
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Oded Gabbay <ogabbay@kernel.org>, 
	Heiko Stuebner <heiko@sntech.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, dri-devel@lists.freedesktop.org, 
	linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Philipp Stanner <phasta@kernel.org>, Danilo Krummrich <dakr@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Tvrtko,

On Thu, Dec 3, 2026 at 2:27=E2=80=AFAM Tvrtko Ursulin <tursulin@ursulin.net=
> wrote:
> > Strictly speaking you could give all schedulers to all entities, right?
> > Existing sched->score tracking *should* make sure different entities
> > submitting in turn get assign different schedulers via
> > drm_sched_pick_best().
> >
> > With that I am not sure you would need to complicate things with own
> > sched selection logic - sounds like it is partly implementing different
> > drm_sched_pick_best().

I think drm_sched_pick_best() can replace the part that picks the
core. I'll look into it, thanks.

> > In general, the problem with why a single entity does not work really i=
s
> > that drm_sched_entity_select_rq() has this artificial coupling
> > preventing run queue / scheduler changes while there are queued or
> > active jobs in the entity. In the ideal world it should work.
>
> Scratch this, I got confused due context switching. One entity shouldn't
> execute in parallel to itself is fundamental.

Yes. So an entity alone can't run jobs that don't depend on each other
concurrently on the cores of hardware like rocket.

I think drm_sched needs a new queue object, separate from the entity,
that orders jobs only by their dependencies:

- An entity orders its jobs in two ways:
  1. the dependency fences of each job
  2. the order in which the jobs were queued

- The problem is 2. Because of it, a job waits for the job queued before
  it even without a dependency, so rocket had to work around it with one
  entity per core.

- 1 can express 2: if each job depends on the previous one, we get 2.
  So an interface that orders jobs by 1 alone is the more general one.

I also think drm_sched should provide this, as other multi-core
accelerators need the same (e.g. the thames driver). I only did it in
rocket to start small.

Please let me know if I got anything wrong so far. Otherwise I'll send
an RFC.

--=20
Thanks,
Gyeyoung
