Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795940450;
	b=3jFfq+noPKBGztbBEKJVBM82nPtcy44uNSSPAKro1yzL9hmzKFWnCOpLW0uFTvHVA3ZH
	 s3ywX5ctXh5yjpP26gpqyIhkZXmwU7bcRByND/mr5S6BZHax5XFItyis94Z8b+3vtwoY8
	 4qOaWZqJ0gNSkP/w0Q2KVDj5Ft5kA3Bnwo0Y/PH2M+z7DEMAYbHlMePcjAijriUbKiY2c
	 8n6g3Ca2f4fSlBG/Sc81m4iOlfXhdxaT+TuMMZOlgQPqgJikdOc1yrh45smyrLAomeAci
	 EQpz0LmNHxEhEa0DvCEcbZvyDx2cF4HzfeL8qG6XgPa2/UNPADxL2Cfba7kV/RlD97g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795940450;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=cHojPb8UUJUC4ajGmMqtqKB5iVuWqvS6DCfGjbztIds=;
	b=h/wZiVLq11ZVoJ4h6vYLxmC3oraU28jtHIg0TMmL8I3/N3YWhQAJtrQnYeYKPfQWGWrd
	 +9Jz2PYp8GulIkDqCg7fX/GWpG0/k++THy6zqt3asVOuxZS66nxns0yQ5FmoPw2iwLG0j
	 Y54Oq297jn/1wPkJ3kR5M++dapX5XGJ/DPbJEZJKI42Y3Oloq/QN3ToqpWvDAOKIWgGTY
	 ttN6NjFd8gDOyPh9V+VdreN+p5DVwqWifL4nSO6S9bntuvA9T+iR8oJrlaAhsWaIC3LRR
	 kmftHcD/cM2hEavgLR4F/HYV932fbOWiVeeEG1p0xz8WSlswNSTGbi7La0fH10vQcHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=VAkh+Sz6;
	arc=none smtp.remote-ip=209.85.222.97
Received: from mail-ua1-f97.google.com (mail-ua1-f97.google.com [209.85.222.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89772606A323
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 08:20:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89772606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=VAkh+Sz6
Received: by mail-ua1-f97.google.com with SMTP id a1e0cc1a2514c-99e1b352df9so2586668241.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 00:20:44 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795940443; x=1796545243;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:dkim-signature
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=cHojPb8UUJUC4ajGmMqtqKB5iVuWqvS6DCfGjbztIds=;
        b=kXQ2sAaa7coJHWpa6rotfgt76PCy90wfmrK+jNUveEQg0BCQ+OW3jPvmE5xEVObowl
         W7j3oRbWUI5/5m0LdsyA1A6TInjstdXajA0rLKqTtad84Cr7uYbBvz7egbsB96aNslVL
         xUYIV28+HLnyFlgkvi/ALKErgCRADoq1IJUVZC/jLPwv66F+ybKPors4BXv80f+9arav
         RXjL0bqt2uoPBe3nH9aEVV3yKjw8g7WVUOHiCjGKoyQnvr8CNGG9slgBS/EfpqkaqnMG
         AaILSeHuFCBqbmdJyJ1ENdYnmKBILbr/ufs8tKiC/d42AkNeN6x+6pgyWcFzAuoAfQGM
         n+LA==
X-Forwarded-Encrypted: i=1; AL+hErGCIpCHZEgrDnFHXgJxbSl30lOPyXeLktgZy7sOPLOOWO25DcQLLiSz2jZZcp/KQ/JUa+PyU/Vi4dkftgo=@vger.kernel.org
X-Gm-Message-State: APuU4Z8yq6VpBG0b17AbKacU/EAUTwSgYzf5pJpmme0mS1q3v6bITLW1
	95BI5mIUW8XHKX/ZsSELPMv48x8Rx4MM0A8ozuVVIcNAx7rTpwEKBcoxQmHRr9S8GT6NFt501uD
	hFhFvxVJUerwYO54OF4q+yfXLBuyf8fv1ln8NKzeL+CEHy8z0SXjVjq8SOb/3wWpJYOVuO3OUlK
	cjypbdT2plP/KX+jQSqIUCuOHY83GGQ1dd6fmB52rA9AukvP5rhLG1litprZD/mhlyF/oaE6YD5
	tRud5T2doqNTiAm4bxr3w==
X-Gm-Gg: AZFdTZcabtJq/uc9ClIdVuHLGez+FJNdpYFvmUOIFhr/A4L5Dz8tvHheS4Fu64bfobQ
	fhGE2kTcN9y6jUIoqC6hFn6P+rONsaCu7l16uRAZZZyyjdwzi17uhtOT5QTbDJwZpwWp0akAlHN
	sMQr7nyPApRu6QRSO2DDH2xL86i/oKKog/0ndp3/HF7MS2SYy1pNuucOgby2aMaH5Dcis64wlxz
	5ntA2OaCt+cQhAuwp0cfO6r4CkoMnx1t/zIp/RIuHtPkOvJHmHJgBuw6KmxdJ0R0iqDNdnRltFy
	85cqikI7JTHjn6pjRioM5sAiEkYAFCzUS/tkYEyEGke22s+bEjFAILu6kHQRvxoovRAZFHEOCL1
	1y0ezejWot6s3yy6gOQ4+YjilMDCR6qdbwhI0mT3VCr128YrRI71ScRt0Iw5gvLrba+DA2VFKmO
	ALQt1DjEtVlU+Ai8gR8iAuHzYvBEdeujU1JTPCgg==
X-Received: by 2002:a05:6102:6890:b0:7c3:fc96:fbdc with SMTP id ada2fe7eead31-7d7396b5a8amr15701452137.37.1795940443272;
        Sun, 29 Nov 2026 00:20:43 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-28.dlp.protect.broadcom.com. [144.49.247.28])
        by smtp-relay.gmail.com with ESMTPS id a1e0cc1a2514c-99e6e0faa1fsm2401026241.5.2026.11.29.00.20.42
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sun, 29 Nov 2026 00:20:43 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8b647bbf8a9so8274552b3a.0
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 00:20:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1795940442; x=1796545242; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cHojPb8UUJUC4ajGmMqtqKB5iVuWqvS6DCfGjbztIds=;
        b=VAkh+Sz6a0WuiTUDMGdQ7EL/KJXhN56BIRwzlhKDCByWaVR2twIP9BSDpltqJKSgP8
         fi0PoiIhD7F4oTbmjXsKwtfgS+quDEgBeL1CXkfeW7loJwfpPQJMGr0TcHjzcCej6zBE
         mGkV2IFq5Wo/yI8V0iD37ZxBAGouhnBodcans=
X-Forwarded-Encrypted: i=1; AL+hErEYs2labNgjDygIrkSN6f9aGbPheuUGceTNF5tsU3Ia3eRjOXuF5ubVBFS3YH4gZ6Cw/InIzFQOeTbcFkY=@vger.kernel.org
X-Received: by 2002:a05:6a00:2d06:b0:878:34d7:697c with SMTP id d2e1a72fcca58-8c87c8602cemr28577351b3a.42.1795940441898;
        Sun, 29 Nov 2026 00:20:41 -0800 (PST)
X-Received: by 2002:a05:6a00:2d06:b0:878:34d7:697c with SMTP id
 d2e1a72fcca58-8c87c8602cemr28577340b3a.42.1795940441499; Sun, 29 Nov 2026
 00:20:41 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261116074849.475815-1-stefan.chulski@broadcom.com>
 <CAKYAXd9KT=1vLYsnRKxmiM6pLJQNACXuodD8wNQzb8S5apiuRQ@mail.gmail.com>
 <CA+Fu+LPL7xqpV_vjjjehedOFtuuBqgZHZTSqJ+FgweUpYo2uBw@mail.gmail.com>
 <CAKYAXd--x9UajLQwzRUwxRZ7PFW5T02xyHdSAnThAo326p_kxw@mail.gmail.com>
 <CA+Fu+LPnXMd9rMtywkZL77XzLq8n+8AiBW2T8Cau10YnVbofiQ@mail.gmail.com>
 <CAKYAXd-xM=gmpjz7g0+n+ZBA4Vb0Sz2i7B89Cs7XdHUY7U6WdA@mail.gmail.com>
 <1840b905-479a-46e3-97a9-b2f40cd50c29@kylinos.cn> <CA+Fu+LNry=dgUdEpULq6vZhnLRdVX39syn4E0Qafia36dHTn8w@mail.gmail.com>
In-Reply-To: <CA+Fu+LNry=dgUdEpULq6vZhnLRdVX39syn4E0Qafia36dHTn8w@mail.gmail.com>
From: Stefan Chulski <stefan.chulski@broadcom.com>
Date: Sun, 29 Nov 2026 10:20:29 +0200
X-Gm-Features: Aa3M54qXMnqx8hJ9rNw-Gdd7yCZuMXyMqbvFHhBvYar6VTC1CitLzXKF1Vnz8qU
Message-ID: <CA+Fu+LO0zw-pnZuBUeYg1eKsNqMVzG+e+HkPdVtFr-11QgTnsA@mail.gmail.com>
Subject: Re: [PATCH RFC v1] ksmbd: add use_unbound_wq module parameter for the
 ksmbd-io workqueue
To: Huiwen He <hehuiwen@kylinos.cn>
Cc: Namjae Jeon <linkinjeon@kernel.org>, Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Tom Talpey <tom@talpey.com>, ChenXiaoSong <chenxiaosong@chenxiaosong.com>, 
	linux-cifs@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ilya Lifshits <ilya.lifshits@broadcom.com>, 
	Gil Benamar <gil.benamar@broadcom.com>, Florian Fainelli <florian.fainelli@broadcom.com>, 
	bcm-kernel-feedback-list@broadcom.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On Tue, Nov 17, 2026 at 4:57=E2=80=AFPM Stefan Chulski
<stefan.chulski@broadcom.com> wrote:
>
> On Tue, Nov 17, 2026 at 4:40=E2=80=AFPM Huiwen He <hehuiwen@kylinos.cn> w=
rote:
> >
> > Hi Namjae, Stefan,
> >
> > Simply routing WRITE requests to an unbound workqueue is not sufficient=
,
> > as I've observed performance regressions across a number of workloads.
> > I've since developed a more complete approach and will post it soon.
> >
> > Thanks,
> > Huiwen
>
> Sounds good, please cc me on the new patchset when you post it.
> I originally tried to keep my changes as simple as possible, but I
> look forward to seeing your approach.
>
> Regards,
> Stefan

Hi Huiwen,

Any update on this?

Regards, Stefan.
