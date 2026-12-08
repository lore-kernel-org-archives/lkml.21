Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796755526;
	b=2niPDyZ+rTwTF6GWE5J0nyTV/jY+xJNN/4shh6Y38457XBjLNPGwqWh3lXOYYNkER1D5
	 ylaF9Ee21UOD6a7TQ3OzoUFesP+ERizfwjGm8amRk+PL6BX/D4RroPUCxxdRcz8IH0wDS
	 0mHUiQ1aTCLCZXMBQEUjFbXgeEgqYbfPUZcDThJup8eGcLMQx5ypwK7dHFwMblzGRteAO
	 Rg2EIX/5ZbhhYTjrbZ/+UI4MuUwrBT2nmkyuMXSWRe3zfu2s56O6RjpjxnI0u3J6PbTIX
	 g6OK8RTH0e3wqM5XIjahHh2bqSJDGRZcZZWge54njugt8FKRN3gupK7hfDRdfeTTPEA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796755526;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=GXKYBucOTHQnDloPh+5GNR2yesWK9kjgidAXOavlmyc=;
	b=vL51cZARp9aym4P1Br/F+len0voQ71puQnlHs/ZRMY0pnBnG1qXMfYAZCQhbb6qhmXkl
	 Ov340+h0hNTYVPN8HTxJiWy1gGpJzx9HnxEYUA4CpwwHoVt4UTGhiSTxS5Pp2HvXRoVx9
	 nqg9wXhpDLH+wzLNVNP0eR6qL9XeaoYJQo+8vG/YQvQAMaN+wQ66EX9K40g7c+y95WlXg
	 lFxF2NzKwxbQhaHnpS4zPJ2yj08FmbphcStlXeRwLBAMpF5s1NFFJgzyt+lQh+KtZkb++
	 MincjUmDNHuJAB4eTaT+ID5dQflxEhZfgiOHJKaC1QsPAnjfzqzV/JjGNctQT8NNQaQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Zc92Wchy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59984606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 18:45:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59984606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Zc92Wchy
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-55df91cf1e0so24961cf.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 10:45:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796755524; cv=none;
        d=google.com; s=arc-20260327;
        b=d/2+TuoxGtdrjnCBhMauXq19IMSdEq5/vwX8CSLhVjTrAuq1oxAIVx/wSsVYia3JSe
         pNZ8vbbiTXjN65TedDJTvdTpGFgr1iSFLXnEFj5DYbOFi7+Sj8PWHQ3rRpbvxTPtfHy8
         nkhzUMmPzKVk1BPEa6QL66oCh0D+HlrkMGnUoZPVW/X5VK9JLt4sIO7FVr3Y/5DUEw3e
         u6huonlGzmOjDshRZoVV+6VXrCtBO4V+ojcxQyxqG1/3a3Udtbbjjpdodc/5AqRnvTly
         TnyJ4igzWDnObsv3i2mbBYl0nOh+D1PSs53dV+/xf6+tJbZq6hNiQ+zAz0AXpP7NXo4c
         Uhog==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=GXKYBucOTHQnDloPh+5GNR2yesWK9kjgidAXOavlmyc=;
        fh=9gkGf5A80a38lUxaI8Oe4eVSrqlUzaWXlAlA3lHb3Pw=;
        b=BbNO/kOs8o43NmSdmx2AkzUlC1PQ87HNFDe/HBOT6czfGPf6jo3BHyBEsOi24Hpv0J
         SXQVxxxgGUGGt3RVtDioWcoSuwWylNHSRdvFG5bxXkmjs11dFZ1pT0eRARPak8rLXHSe
         F+ltoLNijy0x5ab/f6tqokjSBcsypHcX/velDyM5xHsu68SkeNS5kxRYZ88Wne2gJDkz
         TO7/DgEElePtXiBB5VBCJ6lTPC/JgZJzMrZ0wWMoWFyxmgkg++bbyNPpkAhekjUnu0JL
         veNdg5fyc3IEEZRaPVch5K5OoCrutgc3IorDF+XClWFe3yBqGHy9cQ/VmsKFY1Z6Uf7o
         EfyQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796755524; x=1797360324; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GXKYBucOTHQnDloPh+5GNR2yesWK9kjgidAXOavlmyc=;
        b=Zc92WchywT+yB5Xzaz69L9YXDLIOgJfxaZ1uJ2pnP5493e2qx/VA32/yfsCfZqx6FN
         tGEouIHgCJHT2E3FQ+1dWv8cu2I9RvrHsHZcKZx5Z4iRn/YIoRqTrIiAlDjRnSr1xVXR
         27j0TJvNuiPwDDOJJ35R2SHSqT/s89xbNmc/roAmMRwdc2YjpYD+dHK5bczKo99NJBo4
         w6gQJ8HuuNOPM6Md3+1nPJvSnf6tLxijdjIYAE7w0iQsQdBRp68cq1KSajS47j4uz7cf
         UY63MJwC87uD+ICs6ydDiu/jq8YR4T+Vls9w5ZUoWyA9NhqyBfQNXxAlIAh0okT9LxNA
         Bplw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796755524; x=1797360324;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GXKYBucOTHQnDloPh+5GNR2yesWK9kjgidAXOavlmyc=;
        b=jo7t3MsH5VK76JkfOFzdiiIRqjdhL9Puhmqo5UI9aAjG29DmNFY+jL0MMShpdSncUk
         l4mCCCm9v4sEbiEfw2VcBGzPPYISK6xDievjSj32zrV9nDkSZzoAuqZgoSoDJU71zjsU
         8A5/0CCyx2DbgSzXmOagJD3AQMzavVEaPkvRfAHFskToQZuaYj72WA3uhLw6gEc0rjR9
         Jsd6rphal6xe9UD4vf/QjWZyCrsIp0JGsp8WklFnMyn3wt6Km+rjfy65YyCkBAVYsN5Q
         M/iJutEnJZv0T3Y4VXkv8AoaXO/Mp8HMSvYUcHPCPyxMsEdl34xEsorfgdUq9bOa2uzS
         /v/A==
X-Forwarded-Encrypted: i=1; AL+hErEL6nZ1h/XRqR1C8u4bF7UibPDRlKKCjKPRsiC9SOzRPTaC+pvKpu1vpPEzTybn5x9GdNaSCa5ytzv2JLI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8zmltsgIQO3KT9EHMxXMzEH5Qg8xdjwjnbKF/OcCzuIAINl3NZ
	+S/yvOSnmGDrPrt3PvRhZKnWQEMGtPx8gZDGYwU91Rne9vWaeNPE994XkOWCI2LefN9LOTzv+kW
	CqT4v8LWecOVxg6wNJG41bj0deHg1vncd50kYeTdf
X-Gm-Gg: AZFdTZe2HSdVD6AR0GC+hb2Y4bTAV6Jj5X1xw8Xo+niDRjgp3Akt3/nCPpnlLu9zyyS
	2VJk54ypJPDqfEuY7+xVh7nASaUf7AqusPVrMJbl9OUelC6jkLWwt91Fv0WX9R5qm2wIAdtFOSI
	9hbQ1Xcd00h4Og9PE11si/IE4623uWJbrRuPmBht6sNfuidAbAj3wlEetu0khiUXS2Z7wxr/bQu
	u1bRmHe9GP2V484wLWKXrV7qlFZZLf1rT8iBsPvw259COjs+2qTfosB4EnOR4ltzkf0Y8CXGDuL
	3oG3LkepUNGs/KwUYv3+2heudMQRlqVOuRBCUitQlSd/dRPfXdcjFNMdH6G23Gyd2vCJoIhtNLl
	SF2dULr779Nay4oBUSI8XR/8ErFwFM57P9d0VBAdH5a/N/uU+5WgQN7/BuG9tpaLqKSoJST+9ms
	g08wUqL1gKW6ai
X-Received: by 2002:a05:622a:1e8c:b0:536:934f:7da2 with SMTP id
 d75a77b69052e-55e7d21cf98mr653641cf.2.1796755523543; Tue, 08 Dec 2026
 10:45:23 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207161601.1483420-1-lalitmaganti@gmail.com> <20261207161601.1483420-3-lalitmaganti@gmail.com>
In-Reply-To: <20261207161601.1483420-3-lalitmaganti@gmail.com>
From: Ian Rogers <irogers@google.com>
Date: Tue, 8 Dec 2026 10:45:11 -0800
X-Gm-Features: Aa3M54qEueTzMhDBXjCdVMPbO4eZX63xXsa0zIwQhYHN7CJgTWLwEFmx5Qx_hYY
Message-ID: <CAP-5=fVRwtmmxnKtvjhc4wO+LTTszA4mxS4LuLsnvFWyOxyf2g@mail.gmail.com>
Subject: Re: [PATCH v2 2/4] perf python: Add clockid attribute to session
To: Lalit Maganti <lalitmaganti@gmail.com>
Cc: acme@kernel.org, namhyung@kernel.org, adrian.hunter@intel.com, 
	james.clark@linaro.org, jolsa@kernel.org, mark.rutland@arm.com, 
	alexander.shishkin@linux.intel.com, peterz@infradead.org, mingo@redhat.com, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 8:16=E2=80=AFAM Lalit Maganti <lalitmaganti@gmail.co=
m> wrote:
>
> With perf record -k/--clockid, sample times come from the given clock
> instead of the perf clock, and the clock is saved in the perf.data
> header. perf.session doesn't expose it, so a script can't tell which
> clock its timestamps are in.
>
> Add a "clockid" attribute with the clockid_t from the header, or None
> if the default perf clock was used.
>
> Signed-off-by: Lalit Maganti <lalitmaganti@gmail.com>

Reviewed-by: Ian Rogers <irogers@google.com>

Thanks!
Ian

> ---
>  tools/perf/python/perf.pyi | 1 +
>  tools/perf/util/python.c   | 8 ++++++++
>  2 files changed, 9 insertions(+)
>
> diff --git a/tools/perf/python/perf.pyi b/tools/perf/python/perf.pyi
> index a206501c85d2..0fefeeb9a46e 100644
> --- a/tools/perf/python/perf.pyi
> +++ b/tools/perf/python/perf.pyi
> @@ -501,6 +501,7 @@ class session:
>          ...
>      e_machine: int
>      is_64_bit: bool
> +    clockid: Optional[int]
>      def process_events(self) -> None:
>          """Process all events in the session."""
>          ...
> diff --git a/tools/perf/util/python.c b/tools/perf/util/python.c
> index 2a9eb3fccb40..4e79b1e6ae4f 100644
> --- a/tools/perf/util/python.c
> +++ b/tools/perf/util/python.c
> @@ -5326,6 +5326,14 @@ static PyObject *pyrf_session__getattro(struct pyr=
f_session *psession, PyObject
>                         return PyBool_FromLong(sizeof(void *) =3D=3D 8);
>                 }
>         }
> +       if (!strcmp(name_str, "clockid")) {
> +               /* The clockid_t of perf record -k, None for the perf clo=
ck. */
> +               struct perf_env *env =3D perf_session__env(psession->sess=
ion);
> +
> +               if (!env->clock.enabled)
> +                       Py_RETURN_NONE;
> +               return PyLong_FromLong(env->clock.clockid);
> +       }
>         return PyObject_GenericGetAttr((PyObject *) psession, attr_name);
>  }
>
> --
> 2.56.1
>
