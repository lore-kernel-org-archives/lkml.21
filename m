Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797751305;
	b=MFKYOakZqHoJQDJxfOjiTIwvmoQigO1enik06+3D7nwwUgB8Cjd/Kmb5kRHBgm9NLde1
	 7/sB1oTsYj26ITIa/kKWgKawDpa4haBmDxRcNhKyuoUo9Zzitfb9B5iI1oFSnkzYYaTUv
	 MnZBaXsBIWhaf7dXFIr+V4oXhG0oST2m1xDiIdBigMZN9uqozHIJd5sYCVMf8fSf7MObU
	 cMV35abie/7MN96rOYCIim3tER5Pd1VdJepk+28Vu2f4Q39k2WuoxjvbGkvmxk4Evkx3U
	 PYoS38C9Ja51etMAPfVOSfm81rgl738yZ0dr3EgAHVN8Di0geTZD020zmt0UQTVpX5A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797751305;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=hI1kF3IAAqpBRMNczmshNl7Kmy66SU+EaQluD70sxgA=;
	b=ePuzGnU8hrJrGaYTK6006lOis6K2VecKnHcJVR0e/g3Qxsd8Nriu0UVMlRqmHyEf6pyF
	 cnU9jIYfGawQ4Mm9twIKQN9tl33diZUB0/XRmQ5YUGUZUr+GpByLzLx4PqEA00WBDsDUS
	 DUj3DdL4Q6RPKsf8ac5CehMaml4kWwfLdIW6WUqK6DfOims3Q66a9Lu18TB0kZRDbJU7G
	 koT/3AEvGWZQqyfxH8Gtd+wFX9ZoYn8F8k+JKFQnvcEpJOY7OS1zIDtPfYy592qms88/K
	 +XaYPVSChTyXLALnckHMRmHoj8KuvTmxJFvH+J8ox7LmWMNu9OtuvepdBXRDxXBrHwA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vAorOFDa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.131
Received: from mail-yx2-f3.google.com (mail-yx2-f3.google.com [74.125.224.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5C7B606A32F
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 07:21:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5C7B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vAorOFDa
Received: by mail-yx2-f3.google.com with SMTP id 00721157ae682-8b7d2817e9cso11562877b3.1
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 23:21:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797751304; cv=none;
        d=google.com; s=arc-20260327;
        b=RMVcJWpytE/ELarMit7g2BX9MIIvJ31ipyDr+wROgyJRRJxF+iRNsMeON11KdrwqfU
         91pSNZjjg8bj22yAFdVSG+lXgeTkAXcsgJcRzsHFjQ8lTnLoKTp48uUeVBTlWEJerhfX
         1k3Razfc6yVVfkh6+2PxDreeOMyylCT9DuwhH+ypXo+dHnXo1bacyOWdvoZfcQKcFhn4
         sqhRDe66ZLCttTlKQNwirC8sQKacOgIqdwd8DYxLPjB27a/0epHUy6NLwbix1+Hn8q8z
         EbNl+CSZ64uxOsZpU5WG25+pAJrhCXOwmvt6DYrKKRU1dPngYJoB+mleQX7+1vSs9o+i
         TtYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=hI1kF3IAAqpBRMNczmshNl7Kmy66SU+EaQluD70sxgA=;
        fh=D2tGlwImw1KjWbzJhtE9EWqemm7VtfJs9kbHeqVgcwE=;
        b=cGpuuLQQlYdYhKoLd14g3RNhkJsCpP/mJEs1N/fO2NfS8+Jdi8HBLKMbhh9xc7LY68
         7KoFXF9hfwAMdk9CtlWDCtErVFrw64WJu0wF4EQQR+tMGqFfl9DsheS5BrKKRmpCdxSO
         vl7V8Uh6BG7b3wowftSs1sW8eFuDenEvR9DkpCwTH143337KRTXQc4gvnit+sVIbX2RR
         qantvHT9E7oWFJLvyocXfGl+hbj9pt1LLve7gy+m2fTqZz0vIPRwnTXXn14Vmvf8QPaj
         HB3HRFLkrH2F8dLRRK6ow1sJwrlq1e4AZN+FQSuz8d6Hke3o+vPiblpUQYUONf/J0lpL
         aRGA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797751304; x=1798356104; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hI1kF3IAAqpBRMNczmshNl7Kmy66SU+EaQluD70sxgA=;
        b=vAorOFDahPrIUUdvQHvpVmBAOw+p6EYxxgO7+wg8sp3WjUFzTun2SOi9Nq3wL70b2p
         yRYazsSiPMqZS5nYJB23hQn+ltYeR15ivNhEUgboXFuErfcv89BbDthGKDwvSGSKcwXW
         G7jCTsi56gCGcxfRjbPcXEnN+YTI1FEB05FRcCQW/C1XakusrO7S7ajr7YgDJ/Y1GSpb
         /obOACIX4WBXiJB4NwnIdB6m/XpyOdBzhs5BRVY1tLSUrgsk+Q7D+nYRqW5TzDVcrDYF
         3bcn72CbMt4++mdOPR5+WHeU1X++6oDkPeQOl/UE6pJouVAJ12trKl39VKCEZ1C8XnNW
         6MVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797751304; x=1798356104;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hI1kF3IAAqpBRMNczmshNl7Kmy66SU+EaQluD70sxgA=;
        b=0JJazGeJ+n6K8Tq+X6nkDEwA5QlFhiOkMVjy2st7XbM8ApnomZR4MfNRyDsEaz0Cdv
         zk7BA+2VWCtmBxUFCGqhoR1RBicZK7g5uB/8rEjpoVaPWmfFl0Lm28mrZp88kXQwLJiG
         Wu1WJhs/EHdEdmN14aZrPP/rmfNDDMMbPtibUeVzs3DCmdPQPzumUzFSYCeQ6r/5yqo1
         JJhCnxhBW35Jv9vXvf7rJ5rLEXI94iPZ0nE+9qjCCop3NOjhhyh/uHWVu9Tmnu3Cq427
         dO11NSPQ+5Gy59AZTHe4N6Yvk9d9hHh+ihQ0RNYesI8HZ9hzozTg37Or0nmu1jab3VvX
         SJ7A==
X-Forwarded-Encrypted: i=1; AL+hErElHYIAh/0sZDaCxvoX7SSZtNY/uF8EiWJNc2KxAJZJ/2kL5F9jqbb2LUEXFP7pyp/4JcCRvWhGI4suMRM=@vger.kernel.org
X-Gm-Message-State: AB4q+uE+cRIei73a7QZdJbn6vGNRfZiiI+jDI685YyVFTNhntAGXqYon
	up9surmVXAICvq8l1IQVdUZ+FvLiTxmGpwrSH6bcbtB5lfqP7fzaDrXYsqD8T5fvMrmvdirgqkh
	RvDsOUBq+hBuBijBbfKcKT8p7X5PuJ6U=
X-Gm-Gg: AZFdTZcCxKiakWROvfzlqOANeng4IoenA0TKJYtaevhH7OQ4dehb4tw68KCHnVVe2Si
	qK7i9oOTUQb4qkTWhbVuHWuDWdWLSlNIPA30cGPh67rVa5OODzkwRsnuT4jHo/xr+nX/TTXlCBC
	oSoDrSwq5m/mmh3ygK7L1nzcQQPNr/4dn+zIoQYx7c+vbESSxRauEIAoMFPPwBTxqIqkAwOcp5e
	jdzGtnnXJKSriW/x4Llt8QjkZwUsqbpocEK/C+LCcUTpMJ26wT2FlqX+Bm8vOrSM83+Whlvm8uk
	hivcMaPBGxCzyxuncm6FM2uzb2bkNWWZ/+1n9mREogBv59SNh6YXz8/6X9pIcSleWrdblvWS4hs
	B5aPl7X52AbHA9PSXAhd5/8TtgcA5mOKgDuS/5fl2J6pNqG2WtR8W8XjzKBlqjX6K1LgtuIMLqj
	WLh4zk
X-Received: by 2002:a05:690c:e1d2:20b0:8b4:e1c1:2387 with SMTP id
 00721157ae682-8b8e33d2677mr7901417b3.52.1797751303737; Sat, 19 Dec 2026
 23:21:43 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219132150.2175111-1-l1za0.sec@gmail.com> <2026121928-frying-sway-3d84@gregkh>
 <efe495b0-2d97-4661-af92-a938316e1afc@kernel.dk> <CAAwbnpeo0e6yGw5jtSDh_KyEosek=jUTx7+YERaVNmfE2QrLNw@mail.gmail.com>
 <2026122053-private-poet-f2e4@gregkh>
In-Reply-To: <2026122053-private-poet-f2e4@gregkh>
From: Li Zao <l1za0.sec@gmail.com>
Date: Sun, 20 Dec 2026 15:21:32 +0800
X-Gm-Features: Aa3M54rD4wiUcrb8JVyiBGzhUJ1spyud20lO4XXYnc5Q8Tl3HndJ0YbELm_pD0k
Message-ID: <CAAwbnpcuG9L5om+0VM9UHrY231LxuwCQMssqAuewrXartZBAWw@mail.gmail.com>
Subject: Re: [PATCH] block: count integrity segments across all cloned bios
To: Greg KH <gregkh@linuxfoundation.org>
Cc: Jens Axboe <axboe@kernel.dk>, cachen@purestorage.com, linux-block@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 20, 2026 at 3:15=E2=80=AFPM Greg KH <gregkh@linuxfoundation.org=
> wrote:
>
> On Sun, Dec 20, 2026 at 09:45:20AM +0800, Li Zao wrote:
> > On Sat, Dec 19, 2026 at 9:38=E2=80=AFPM Jens Axboe <axboe@kernel.dk> wr=
ote:
> > >
> > > On 12/19/26 6:30 AM, Greg KH wrote:
> > > > On Sat, Dec 19, 2026 at 09:21:50PM +0800, l1za0.sec@gmail.com wrote=
:
> > > >> From: Haocheng Yu <l1za0.sec@gmail.com>
> > > >>
> > > >> The integrity scatterlist mapper traverses all bios in the request=
.
> > > >> Counting only the first bio underestimates the required entries an=
d can
> > > >> trigger the segment-count assertion. Sum each bio against the lowe=
r
> > > >> queue limits and check the full count before storing it.
> > > >>
> > > >> This issue was identified by a tool developed by our research grou=
p,
> > > >> which combines static analysis with LLM-based analysis to identify
> > > >> potential bugs in the Linux kernel.
> > > >>
> > > >> The issue was identified through analysis only and has not been
> > > >> triggered or reproduced at runtime. The described failure scenario
> > > >> and impact are theoretical; we have no observed runtime symptoms o=
r
> > > >> corresponding kernel logs to report.
> > > >
> > > > You have done this for a LOT of patches right now.  Please slow dow=
n,
> > > > reproduce the issue with a real test, and then consider sending the
> > > > patch.  Otherwise maintainers are just going to delete all of these=
 as
> > > > you are are just throwing them at us with no feedback at all.
> > >
> > > This patch is also garbage, so yes very close to just blocking this
> > > sender.
> > >
> > > --
> > > Jens Axboe
> > >
> >
> > Sorry for the noise. We will make sure to carefully verify the issues a=
nd
> > reproduce them with a working PoC before submitting patches in the futu=
re.
>
> Please reply to all of your existing patches and ask for them to not be
> applied until you can properly verify them and resend them.
>
> thanks,
>
> greg k-h

Understood. I'll review all my outstanding patches, verify the issues prope=
rly,
and resend them only after verification.

Sorry for the trouble.

Best,
Haocheng, Yihe
