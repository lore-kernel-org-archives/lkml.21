Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796567111;
	b=IbPbkGW7fDsmMdiPqwlaAyeZKtFfeb9sT8CwSJA41RykeLAvAnj5WbUkUm7OjxH5a/3v
	 U+BD+bzPZF+wnRxWJnmSOhUl8R18LI5dZ6MAgo36rIZIPtjJhlX19YNSyhJ8Y/tQnpQrd
	 VyVmvwEqQfrbfSOOwBO87iX7Dgt9xx5v1KGB8zew8aRIUJXDfg6TOHQiIZu59KMpg9pLr
	 Xz8Ajg3XlmtjNRZlCYC4TKObaNZ8n/eIKiUf06pCkGELmKVBjfVtDaN3HKjaILvd6IqZO
	 ptEaKO6S0rNVZLsnOsvY+LUPdKMno9gTPez3mT0lJXuwKWJR26UQcctEFlw12eXZn4g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796567111;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=YotOE5yu9Bl75aFlTD9BIqxfSZN3SaGHhDJkQfQPrAM=;
	b=LS/jWMOQFpbU7lDTEbELZaGxVXZaPr/Z90l3UnH2J+Nmv6AGIdBgL2gwY6EPkyKycyCB
	 CyDpYwB2Ly9iNDK3UJuWua2N5RiaRzq9SmXWT6EbgtOQyH0Yro0l5EwuJiq10lBqbxxLw
	 e2qXUUOdAHY9Y+yJ6xN46e38HdUtyHXhNkZjSRNhj/rYBTE25ykYLSOFkDpYQdXIXVshB
	 aPuWOK96IVXKHqp5QWgspOVHEGLifccGcVP3mfaTBYAv/1OOewGbYMTEY3r++6HrhSQ++
	 WWFJR25gadxdhc7Utz3gU5s+CQdXNzTjF2bvzLm0CH4hvXkY4A/ViwxkRuYERLyLZfA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hF8udy0Y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5989B606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 14:25:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5989B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hF8udy0Y
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b3402105b9so15678817b3.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 06:25:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796567110; cv=none;
        d=google.com; s=arc-20260327;
        b=EsnOAPqYnqB0oURKTcSSrTgcl1O/auJq79lGv8rKDOUr6cHSNUPoNDLQkvhBCrtaZU
         RHj4+X1INSyOzyCb67nuEUy39mwC1z53ThORLjNbv4wUQOTMp/MyO66uJn/aflU8Pmd5
         9g0b/ibU+JgM79Ak1j+6h1P4NJqiGH2q+34T1fwejnbo34XaDcgDtCU9siwF0WOFA5GX
         /C3vvdQvpSYPNFo/AKfVXq8ZJjlFNhgDftGPsFwGQGDqCFK9cgYHqfhR38B0ubCIDUCG
         qQnpbATNIaV8dgm+yCLtucPy08tpirkNsEGNgTy1Ltu37Ep8C97kUte0vJpVz2ocT2IW
         DyMA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=YotOE5yu9Bl75aFlTD9BIqxfSZN3SaGHhDJkQfQPrAM=;
        fh=P5pCOuDhk/WcS7oqDhFhEz0bPDGQL5GWrp2hADhtFDc=;
        b=mVZUvw/bq7mD01ISYX6IjXnex931wdDI+Ou+6iJiTVKN/3PNrcOyZ5yO6xE8hQhrwJ
         PQJdE6pFXm2AiLc5fymrYtgJSbJoM9sVv13u2nSv/PlV0gD9YocQrFchUqyUAehuJPBF
         0qnbPs3h4wAxu0jHYqzVcyr9qC4DKfPNV4wVDzDE1+ueZkgEhsYWjRvqi9EKfA21U+Sm
         wxwLMu5PlFYYqKv4sGRgtWEc88KJIUUCNlkd2V4zUevsVvg8UPfcBoBVYxeKQ6YA3xOP
         jLC3G/7Eg6+GlInYpeIA+4FJGTJLliXs1wPzK2ftE+K9SvEKrk/bUNlPUKneDokCxpfy
         AHuQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796567110; x=1797171910; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YotOE5yu9Bl75aFlTD9BIqxfSZN3SaGHhDJkQfQPrAM=;
        b=hF8udy0YzyjXB20rIC1NOcIAHfXTbIsvuvRTsGBOdHp/5U3YnVgghDhWaHzSvSpIj9
         NSuqTYAfoZ6Pf193DGp0Aen1BN8kOCghW5IfveF8pFG524F0TdAByIukFfB+QPTkEa3o
         CGH8KptjPl8/8KA78LYUzY9eW9K1wwD4WXBP1ZytOSPH+pgIPM1LwqJ8+sk8/JQt9ApX
         Nshx+eX0bw2tKQ8gSThVy39bal8/fN0pAqE16dYUQc13F+Tt1PZznVL8qJsjzIaSUDkQ
         kiFEZPUSZjQlCN+t0m5bf3gTDd4eUGe+Gll3aha/LPZbroQytCvj/yUn+YCUGdahh9bE
         M4vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796567110; x=1797171910;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YotOE5yu9Bl75aFlTD9BIqxfSZN3SaGHhDJkQfQPrAM=;
        b=rFHvQAmXxF4lBvioVfunoCcK+zpeelIcRi0Y22ONSncIlV4nTQbKMAiKFO47TKF/Vz
         Gc/eXz6KVluB1NSMcGSwIFujkslrkDkkh0Ia85ihIyA3bbsB3KeXNJSYIiWHR/jc+pD4
         zI8piYvi2aOp2y8VCmqXNixQ1x+k8wqvJ+sSOngiv+1RqizQKTsgfXMszJzkGaYVLSuI
         Ht2/4JbogR/7GFd5etPr2SpsgGmqpDTX2orSQxUb3gqiamHDQpovRP3iY+F6kkOa2TpM
         2HfpwfDpW1rFlV8jcYugAR/Vw5ePM/KSox0tfpSkDQQtNjZOVrMKN8kf/KR15N5oLjdg
         jMNw==
X-Forwarded-Encrypted: i=1; AL+hErEBuyo4hiqyhi0BigZ5Pm4zuYTw3q4YrTJuXtwjKM4KRFNowy9USxDC6/KOsuzx1EQHFQ6qcrYr+uasz4E=@vger.kernel.org
X-Gm-Message-State: AB4q+uH9A4R5W40vQuZRkiuQZt9bfu4lWEu8l0GYofUuD1Y5dNAPZn7Y
	fjikWTFb2IR8WvoI1dlR6J9ooJE4GW3lERpwQhyI5o9NnCs/pOup0ehByWoqJa7XnskbaNJtdgt
	WMoVdOv7zpMd75mRW12U2pYPddGLYhubCa4GI
X-Gm-Gg: AZFdTZcqA3yXKzS46j0NtDPHvQLWzAidNP7JLX5gjhprus1J7eb/3W9w9JnaabGWzXx
	maTR8s2oFufYkNbRCqnYx/53pz/wiEmz5WLLq74vd14P3uWwI+IwIIUWV4B+NA7ODptFMaiokpS
	0iTAfMZbvDn32qBoGcZSOjU3vvcvSfYaUeF7j6m+jIhF6QT4HgFlWTcbyQP9NVMsK4I1fQog6mS
	cIIw40KO+MtYRzLDhxup2VJsF6Hd0Kl8/yykcBUNHKNWHq/Q8DnH7feoJNAfAX/EjJQACofyk/G
	cCFi5uV28rc3E3i0lkCfG2w8VPiw/CBa5Q87K8B0PA5mINzWMgqeNAVtMhrKCT2W+M2iBaruyqG
	M/Ebf0AuTZYdMRr9nhRIhRPitk5lqQirAAYoQ+5B+
X-Received: by 2002:a05:690c:450d:b0:8b5:9d75:1855 with SMTP id
 00721157ae682-8b66064a2ebmr30219557b3.28.1796567110238; Sun, 06 Dec 2026
 06:25:10 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206-rocket-component-v1-1-57d3585c69fd@gmail.com> <20261206134457.15009-1-sidong.yang@furiosa.ai>
In-Reply-To: <20261206134457.15009-1-sidong.yang@furiosa.ai>
From: Gyeyoung Baek <gye976@gmail.com>
Date: Sun, 6 Dec 2026 23:24:59 +0900
X-Gm-Features: Aa3M54rRNGBbdQ10_t5h7uYMEr8cXy7xfzfs4FF_bPPd7vanOLfIXlGTb8hZFD4
Message-ID: <CAKbEznv5Jv+9XGMoxJC7w_tGyrgZpX95w-_yV92g1TBj+j2BDA@mail.gmail.com>
Subject: Re: [PATCH RFC] accel/rocket: Use the component framework to
 aggregate the cores
To: Sidong Yang <sidong.yang@furiosa.ai>
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Heiko Stuebner <heiko@sntech.de>, 
	Oded Gabbay <ogabbay@kernel.org>, Tvrtko Ursulin <tvrtko.ursulin@igalia.com>, 
	Arun Iyengar <aiyengar1990@gmail.com>, dri-devel@lists.freedesktop.org, 
	linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Sidong,

On Sun, Dec 6, 2026 at 10:45=E2=80=AFPM Sidong Yang <sidong.yang@furiosa.ai=
> wrote:
>
> I ran it on a ROCK 5B+ (RK3588), backported to 7.2. With open() polled
> during module load, no open() saw a core that was still probing, neither
> in 20 plain reloads nor with a delay before drm_sched_init(), and
> inference on the three cores is fine.

Thanks for testing.

> One behaviour change: when the probe of one core fails there is no DRM
> device at all. With 97e48904cbdb ("accel/rocket: number the cores by
> devicetree position, not bind order") from drm-misc-fixes the remaining
> cores work in that case. On top of that commit core->index will also need
> rocket_core_hw_index(), as the bind order skips disabled nodes.

Right, with this RFC, if any core fails to probe, no DRM device is created.
Thanks for pointing it out.

> Arun's "Serialise core probe and removal" [1] closes the same window with
> a mutex over probe, removal and open, and keeps the cores independent.
> That patch alone also passed the same test here.
>
> Tomeu, which direction do you prefer? My patch is only the minimal change
> for [2], I can drop it if one of these goes in.

I'm fine with either direction. If this one is chosen, I'll address
your and Sashiko's comments and send a new version.

--=20
Thanks,
Gyeyoung
