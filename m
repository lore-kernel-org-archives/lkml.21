Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798571433;
	b=bB5Qm6k/uzS5S90bIW38b8aZvaPeSKptwFqSrUM037G6PNBSIqqHaOMPgJQoBBox4cNt
	 B1FCZnKoq8+p58WXz+Me1DtqI31cksqgqEpNRvsPpppIBor3O07Db4SxL5/kYoDkBoOIB
	 TYiZVRaVkFaiS3hU8xXN9Sdp7MhuT2JRpo4Ee0oHRsGQeCItm6CDvcb4pOh1kdRuK4zTB
	 RIIkqRiJHOmizG/U2vrHSdV3h6yOwuXD0+XZGHHtVbqs5Vor8rkCbR8K/DYMhif7ZVkCV
	 O8WgrAzF5YVuE4PosAvN9Do5JKFejO3TorpQ3ghdpSPmoz/5Tf6JIWansKOKgRdmU6w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798571433;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=pLHKdmknMWdSUDHuKI5EmkbDtpKWOmfHkJeiwFFM//A=;
	b=mB19q7S5E1mG4tiAUf1Lca8xaB+UH4WlkULYeJGhh0hq2cVW2BCLXku3So5NXbE6KgMF
	 td+4c5G/vfNC+t3g8fLKFPC6X8Mbp9UZiSG3XOLRajpQmD+NMSQobmAgk3oZTuskQ9pL5
	 ORLCkLqGendHuRBqx7T/5FquEdrInjVXD5X79KZpRJVEkSWpL4aSPeAhbShMgYSl/2PkB
	 tjkuddz8roMf8+NqsJLKYQm1O+GFdcZnHKlSssw+cfTfFK2NKN0biQi4GqimdOMVdZd9x
	 rT9lZtUBqlELKI+sLqQbt5YS4YrJO+aS+WIBmFdtbf+1kg/4ujwKH7ZPJHM5x0BOK5A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AQVg2D7q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C099E606A68B
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 19:10:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C099E606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AQVg2D7q
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6b8627e0eb2so7909430a12.2
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 11:10:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798571431; cv=none;
        d=google.com; s=arc-20260327;
        b=hbV1HJmJ9APOGHsv4I5LZ5luGF62bBoJ/xNXi6HBNM2cTSa9lxC7IWDJEaCbe/NCM3
         a3jCoOHH3CQliAN02BVn5K6xoiLKoYCT348U7iwzBXoU3pYdqs+uTRL8+0BF9FWtTjfi
         e9LVVWMZc/gxhWdZRkQZIS0apHCdWuCGKNH8P80KUKLIpDEVULBNGVZUmo4Mp1V8meFY
         GainvUi5njSHvMpYW++8Cehjwf0ao+/HXjDB+VvTx0WRMnlY+JQ8JOOhR2Q9VuKMoIz0
         NzWvRKwQNRMP+tJlqu3l8BzsVOBaF63YBIlRUBhdyw9g4xkteEhCrGec5e8OhPkBh3jR
         tDIA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pLHKdmknMWdSUDHuKI5EmkbDtpKWOmfHkJeiwFFM//A=;
        fh=WLJPgQnOmf6WnUX1K8NdrZfBZ4wlnofS+zmMtV06IJ8=;
        b=O4zk+AtZ9LC+8wjyiKK5eq9+9ujvaouKN3vHwv6U1tOrPDygBjvzW4HNFaHOwXrgPl
         B1CGh84sxVw+4fbg9bgknYae2bHbmueNmj5gy7jtdf1ZfefTAfbKzlvzNbR1kY8+kujS
         k3haQcSd0YSs+XHYFQ8GNcoOfkDh74tOzDwt+gDG1otaEhQLdFwSPf+G7+b7hChD6May
         nT3F6CepBhfn53NeI9uYmp1CwZLqPChj4wpo6QU730VDZ33mS9m6k8T+hkSEnbjDfDq+
         zws4N/p3Cdr7iO+mCbo0fRETmhQK0FmwaHF75210/Ds3K7KrMC43Y7FIZR6M/NT9NTep
         9u7g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798571431; x=1799176231; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pLHKdmknMWdSUDHuKI5EmkbDtpKWOmfHkJeiwFFM//A=;
        b=AQVg2D7qm6h9vKgXT1IC7Zs80U6S2GCSKZcPn7Q+2WHO3w61ulDorKqcbfvt7oT918
         QDjzAZgIkEYBgIuLAw7tOCisRjQwXBu6KoPqyNrLP6cLod5gOPnMAecSqDCff9EytMna
         j6DPVR3XIL8w7KT9yo/gI5TA3/7V24oNJ3xD+N1c/MQmAoWq2hMdAtzvG/GdzgKgB6n/
         Zip64wmvO4zWtYz3r/cJCbHXlgVdJrfrPXysbYUAEsVXAJs1RiYH27oBpuYOYjG2vn47
         l8lkIYaDqkHrN4eVyKa2ANsjQ7XkSPTtfrTHDgOn+c2XGzBUKlu+oLmm/CX3+BvBJcz7
         0NFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798571431; x=1799176231;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pLHKdmknMWdSUDHuKI5EmkbDtpKWOmfHkJeiwFFM//A=;
        b=t5kUFDQ9T1q14BGtQgog5tHFmNk3TsnQVAV0Yh7BewcXrQtqs0m9S+fw/W1f2dQLsn
         HgUF3eRXitJHF3fIAKnAi3odSXMpTgiQRQL3EC1ed8dfiaaPbLAy0QxzCJLlW+hGhTqh
         avwjMiOMCMCZZR0xUfDO/7hd+HBDL9xoVEqdsJuAmD7b1U0bAurYlthstaOAaBuWlylC
         HD2aYkGXr6UxPNBAwjvAM6oP2mgkEIgJxwoDH61yu/eis3oOjZUEes5S19IXkiJG7e5Y
         yBtkU6qkjfJ11zht98NVtplmC5L3manFRofNcltolT3tXzwtD7bv0PfiQ6qCkAisAPiH
         yMzQ==
X-Forwarded-Encrypted: i=1; AL+hErEL1bWZN8m4igH0w8vFdK6wr9xhMnTRZWL4pFx69AZpF3amhiW1VjEw47sNRZxsEriEfdHaBUqz4pj6Ke0=@vger.kernel.org
X-Gm-Message-State: AB4q+uH8WrQvjlIQi5EcNkowG4/enTrM3VmFJ5eBjdi6rw6MNC6MAivX
	GcLk5UVyWLNibGm1FLgY/IPLJ1LziVF4I3g9O3dzOtq3pnn4oUYjL9dNmbWYc83sFC0Zn4JuXTQ
	usFqgfFPrL6nK019iZXZB2V7ygo1u63Q=
X-Gm-Gg: AZFdTZdNVmbeS+H0+XG3btO/eSMSEI5HRkO5oeoPrUk6sBlZqVsWNDdrqxdNKN9qiMl
	oKb2GUoGSpm1IKfmCYGnlPIwIKdFaQkZz507hdqiABy3WeloSOqqjLgnHcuEbTvQjW3qFxzDPVU
	TqHMEWiG+53aeDRT7liOyE7KqUOhhHuT/uPM6inI0EhuGi8JF6bsy3q4sZI7LR2TW2+tUGBdzrA
	Iv6dOgEzCfGa7zb4tsbdTYrT2+sf3Yt5VynkJYB6PKRbjK3ptaE9OX7kpdRA4JdEGXkmWo9kzvs
	XTimTWhEUtcLbHwOe62jIP5COpf/X40b9I+onB211cfvb64gfMqAteQGBsDcYBtOwHHpVRh6hZk
	2pdKwkHYfm0p47Me8moVy/LXGNrAFbxahcf3So1/Xa0GBkRoKgWEPYONvlJ5r7RkFjnOipUCjMS
	qFKuusls4fQyB+ag==
X-Received: by 2002:a05:6402:1e90:b0:6bc:5423:2976 with SMTP id
 4fb4d7f45d1cf-6d2fcc616c2mr11380792a12.2.1798571430931; Tue, 29 Dec 2026
 11:10:30 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAKy8djRxp33J0PgR3yBhefF93Ma1Yv6riNC+1Q3ab9gOsgR+Vg@mail.gmail.com>
 <azJrwjyrIkxkaK5I@gmail.com>
In-Reply-To: <azJrwjyrIkxkaK5I@gmail.com>
From: Vincenzo Palazzo <vincenzopalazzodev@gmail.com>
Date: Tue, 29 Dec 2026 20:10:19 +0100
X-Gm-Features: Aa3M54oR5SJK0qfUdf9kSfGO8csrvrbPZqz_J8X63T0GZ4g_4WTAbKxAeh0i1go
Message-ID: <CAKy8djQSiYUQHZBS+NLn8M-Z8WpR9pH9TMKsDE9a1ZGRFZQsaQ@mail.gmail.com>
Subject: Re: [PATCH] wifi: mt76: mt7925: fix NULL dereference in CSA worker
To: Gris Ge <cnfourt@gmail.com>
Cc: nbd@nbd.name, lorenzo@kernel.org, ryder.lee@mediatek.com, 
	matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com, 
	stable@vger.kernel.org, shayne.chen@mediatek.com, sean.wang@mediatek.com, 
	mingyen.hsieh@mediatek.com, lucid_duck@justthetip.ca, 
	yu-ching.liu@mediatek.com, leon.yen@mediatek.com, 
	linux-wireless@vger.kernel.org, 
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Gris,

Thanks so much for the feedback!

I checked the Ubuntu nvidia kernel again. The patch does not look
landed yet. Noble is still on linux-nvidia-7.0, latest in updates is
7.0.0-1028.29~24.04.1, and the changelog does not mention
e238cb144718. There is no linux-nvidia-7.1 package, so the stable
backport to 7.1+ will not reach this Spark by itself.

Cheers!

Vincent

On Mon, Dec 28, 2026 at 3:01=E2=80=AFPM Gris Ge <cnfourt@gmail.com> wrote:
>
> On Mon, Dec 28, 2026 at 02:22:50PM +0100, Vincenzo Palazzo wrote:
> >
> > Adding one more data point, this time on aarch64.
> >   CPU: 9 Comm: kworker/u80:6 Tainted: G O 7.0.0-1025-nvidia #26~24.04.1=
-Ubuntu
> >   Hardware name: NVIDIA NVIDIA_DGX_Spark/P4242, BIOS 5.36_0ACUM027 06/1=
2/2026
> >   Workqueue: phy0 mt7925_csa_work [mt7925_common]
> >
> > Vincent
>
> Hi Vincent,
>
> The bug does not impact 7.0 vanilla kernel(the `mt7925_csa_work()` only
> introduced by 7900da40e315 in 7.1), it seems your linux-nvidia-7.0 has
> backported wifi patches from 7.1+.
>
> Anyway, nbd has my patch merged into his/her branch:
> https://github.com/nbd168/wireless/commit/e238cb144718f05f637162aa81b2e83=
d78ae5e8f
>
> So I would assume it is on its track to upstream. And the linux-stable ro=
bot
> will backport to 7.1+ as stated in commit message.
>
> --
> Gris Ge
