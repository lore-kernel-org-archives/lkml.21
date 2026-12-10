Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796937455;
	b=WJWSTjTeXi+CGlApZVmngWhf9k5dTC+Oaq0nEDWVp5p4eABzfDE7qWs6oBxFZUBOLCu8
	 KSc1Pc91uuHzcolCds/sjHnpeyqqOBT8sIz92eE9XSheq+G30c7EffPT4T28IO/7/ofAO
	 wBCB0pXS1sKaEo/lW1LGZASlyQj8jDGgiVlz78BOFC6IKRXS+NAHRrwX0G3HrEDGgup34
	 iDFySWCD78y2NdZ/i7tUqEsAcHGupbj2YRtZMPc0BGrzNY+DtI0n5IpQz44KmwGQMwInp
	 KU0kmcHARMTrL3pLz4xXr5WFSlNNCT1QBM2ofYIHsfSi4I1BMRdiSQ0iUSNNzPA2yew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937455;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=GKbzekKRvgh3uIqqBXz6xmjeQd806RRMXf0ysScjaiM=;
	b=KD2/biB797bHk2YPNSshnB2r/f7u5MPNShIlbQQFuRApsVSBPFKA8zw+6Z9hbijgA1cu
	 GKf7fCkhGvSNNaE9JFaUpSPiccUAyxUAUrZM4vCoLQUStBOOJYm9xUWgZN6O7k+PvVevv
	 xwWCoiRcCh9FGIDIYJ9NNWkM6gpeDH/BbizvAcGDq4hlp90LqAqWiX3M52DBLDlpVXLk+
	 kaqII2CU8n1WLb3Mucrs5ObWnmsokR7Ko1HPG9TS6wf1oVVB24VDYR6Oxb7mGB64J4Bup
	 W9ola2cXR7xCdP9AoNqf4p2UZZMwIgEz08ShT13QXvNNLBxOm87FWJJIr/pvCpUJRjw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BV39e6Mo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B42F606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 21:17:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B42F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BV39e6Mo
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6ba85ac95b7so15658a12.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 13:17:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796937453; cv=none;
        d=google.com; s=arc-20260327;
        b=TZ9I/W7TeXXJddi0Sb9x7ilocJV+BLDJ0d+LkJD78BCN8b8idg6avcMNMftniIFGVq
         WmEFCFJEmLWm/yblX+ukXmJbMZe1tetALT7vDyGLlVGMfYL2Macpu+i3BuTPbwSjSNkQ
         N0Mv3+uqDcEix7Lmz7aiBzDC+BpUP3xWuNDK9ndSZL2yj8CH9OkrEG0X6tbgWHLvZaeb
         gmbfMAy5viNidShVI46Z0VG1NuVU3x0GGli3voWqrxbA4y1JohBg5qvWqFeN39XQTfQJ
         KUzD4ubgosM9SnCF0bIoOx5fWQOISMB5SYdMsUOLvyayVzXmQFhXTwXVJ94T62dPxBmv
         Lfeg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=GKbzekKRvgh3uIqqBXz6xmjeQd806RRMXf0ysScjaiM=;
        fh=lRqquHhOZr+cHJClWzkzgnVoGnIWKtUqCsaaeaDCHic=;
        b=Qrh8sQsCsO9z9eTt9cd6XAIM/M0EM14CJG5KeRtCUsibjbGq/c33/ZjzT1jR+1rlH3
         p86yIyq8dKbaUabYAgh8OQcD5DUgsvPC/ld37liFyXmlrVH5dU4hdDpe0ZzGKepIh5AB
         ifrDo3zU0ctttOlWkWR+ig/rq6GoGMaunH3cO/OFada9OR/7ht+Rmho8fmOEMI0Xrv93
         fZtJ9NgN7lSn/1mglRlCGip60CPREK6M8IxvQ9m8Zdt573q9w1yrhULYVR1PKCfaLlrA
         xNtc4y8HWuaVQbFpI8pyz7nZCIfVJRVIjaA6aPeUMQBPlHUdapInLcxCR6TBqmSKT4BE
         8aKg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796937453; x=1797542253; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GKbzekKRvgh3uIqqBXz6xmjeQd806RRMXf0ysScjaiM=;
        b=BV39e6ModTZAexjldRpSY8oR6XxojemLVKAM4aYm6vt7DFpF2t625KLPD51dfa5gAr
         6GUkhuEjF3qaKOxDVJnRKkCZ4zptpAok2m9uwfp9zP5MwURr1mJLXQS8REZ4GjySwqD2
         xnHoUNDQlM7zbTr8No6lklVAXjVJBOaDLQqZAViRwe7i5Gp5oX8ADBdAxzPaFh8QccMQ
         ioNlDTSPYOnzxumsC3AHHJzBZ+eABnbcfCWcV5A+3R7IG2No984xXPbXOCHg4SgBGtpV
         WOhi1yTcPhe/qy5ITjVP9R2glJlcdGgNaorSIaXWWi1dJEBTJLjwryBf+X9YUT2uXzGx
         CZPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796937453; x=1797542253;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GKbzekKRvgh3uIqqBXz6xmjeQd806RRMXf0ysScjaiM=;
        b=kpyHYRwpE/NpJFTWGukY/R0WgWeifq9vU5A642dmt7nnb8KteBhSRh+fVDZV4Rbybc
         Y/AfNF4li/BsU3t6Ak8djtHgQpYWjtqw1WY0/8GbnTKiyMAus5fU4fIGmbejFMaM+cq2
         95/oHLcITks/teSUImi0fzjQ1Akvq4xKHp3Y4XRYJgikvBlAAIE9YE9yl8Q3PHuR59ag
         CryqJY5s17SGYQLFwMF3eS7yy71VyaZAyRgWzjWpTyHh7P8+ztTNoLCYul68Lbbi81E6
         Cqdae40Aey9IDShYgqLOo8y1/sVwDbc7qV8Cf6kQHE07sPk/hP8aX5cPyAp3YQ5ZxDCY
         uJCg==
X-Forwarded-Encrypted: i=1; AL+hErEbI9uj+wEZ7b8hahR4Kf6rQn3eiCgQfC1b9/nYs5VfKX1YMB34OEW0OqD5pmETdhsZC2R3ShEervB/F30=@vger.kernel.org
X-Gm-Message-State: AB4q+uE4MBaAxrjh+ZjieWuDK/1zCQfI03568SMibkHjtuUd8yDS0NNH
	T3HdJrRGWfMzN1lAQKSUev81NaXgvsoG3hE7KEsZDYHWWdbpXW0j7yqMcIPoviXxKMd+6WSt3Op
	hkxdomfsZi0X+ucfQ+ZmO90+VbY21+3o=
X-Gm-Gg: AZFdTZd7ybRQz2JffYEESNKmGTp9pxwyfTK/024qxuBSgedlDuqnfjQgCxwT054lA+t
	+VEuMDYpmj6oEE9tFk8F1c8zLzGHunLSVPVMe7igDHDh2wEhDEDeYxjmeqh6Kie6ZxFR/EhquQ5
	PrrIXn0ZQ2QN/DX8YvPA+ZuDyzksVPfuOFLli5cO4molfzHsVMxaTCBIaJ7QV/FU+GUYhbjOfqm
	AUKh4lEex54zPO4s64B3PbAI0MRn+o+Ss3+CWggbQ+ZzMwOmHL0wbkK0TkYmndAcpLvFL+BTFbL
	uVguk2ASkhwQWInU8UnmiFKOpFk24RGQkRil6CQ/IHq6EEhy3NowJQVRqhAK9X5gWt8aFhLgwrH
	GhacUyX/lcNJOsl1uyNErTfuYxiPOIdmD4fEjpKHW24YFw+p0zHCljblbk+lZqARjy6CbByz1Ww
	SWQjhJjPPhnbqDXZgj
X-Received: by 2002:a17:906:704f:b0:c52:3341:b4f1 with SMTP id
 a640c23a62f3a-c55d0ccf3d5mr31720366b.1.1796937452775; Thu, 10 Dec 2026
 13:17:32 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261029-ti-keystone-rproc-v2-1-7fac1d72f4b3@gmail.com>
 <179449169755.340135.1858110679427620923.robh@kernel.org> <CAOWyW_6RNmsF5=-WosGB=dUKRpmwn0pKOLgFzJkYUXQwRODWtQ@mail.gmail.com>
 <axrLBxGFoF-rYBc6@p14s>
In-Reply-To: <axrLBxGFoF-rYBc6@p14s>
From: Bhargav Joshi <j.bhargav.u@gmail.com>
Date: Fri, 11 Dec 2026 02:47:20 +0530
X-Gm-Features: Aa3M54rUrAibq50omlLto1BTOIJ6ti9buDZiwt6udR17_8paKv3jgZLglYKFqt4
Message-ID: <CAOWyW_4hF7LyrHKKk3_xcJarzQpLHaXviFH+sxzNHwvOVSBv2g@mail.gmail.com>
Subject: Re: [PATCH v2] dt-bindings: remoteproc: ti,keystone-rproc: Convert to
 DT schema
To: Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: "Rob Herring (Arm)" <robh@kernel.org>, devicetree@vger.kernel.org, m-chawdhry@ti.com, 
	linux-remoteproc@vger.kernel.org, Krzysztof Kozlowski <krzk+dt@kernel.org>, simona.toaca@nxp.com, 
	Bjorn Andersson <andersson@kernel.org>, linux-kernel@vger.kernel.org, 
	Conor Dooley <conor+dt@kernel.org>, Suman Anna <s-anna@ti.com>, daniel.baluta@gmail.com, 
	goledhruva@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 9:23=E2=80=AFPM Mathieu Poirier
<mathieu.poirier@linaro.org> wrote:
>
> On Thu, Dec 10, 2026 at 02:12:42AM +0530, Bhargav Joshi wrote:
> > On Thu, Nov 12, 2026 at 7:25=E2=80=AFPM Rob Herring (Arm) <robh@kernel.=
org> wrote:
> > >
> > >
> > > On Thu, 29 Oct 2026 04:47:18 +0530, Bhargav Joshi wrote:
> > > > Convert TI Keystone DSP remoteproc binding from legacy text format =
to DT
> > > > schema. No functional changes are introduced during conversion.
> > > >
> > > > Signed-off-by: Bhargav Joshi <j.bhargav.u@gmail.com>
> > > > ---
> > > > Changes in v2:
> > > > - Removed unnecessary refferences.
> > > > - Rebased to latest mainline.
> > > > - Link to v1: https://lore.kernel.org/r/20261006-ti-keystone-rproc-=
v1-1-41f7f078b44e@gmail.com
> > > > ---
> > > >  .../bindings/remoteproc/ti,keystone-rproc.txt      | 182 ---------=
------------
> > > >  .../bindings/remoteproc/ti,keystone-rproc.yaml     | 126 +++++++++=
+++++
> > > >  2 files changed, 126 insertions(+), 182 deletions(-)
> > > >
> > >
> > > Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
> > >
> > Hi,
> > Gentle ping on this patch, Rob has already reviewed the patch. I just w=
anted to
> > check if this is good to merge.
> >
>
> It no longer applies to rproc-next due to this commit:
>
> 210278ab8b94 dt-bindings: reset: Convert the ti,syscon-reset binding to D=
T schema
>
> Please rebase and I'll pick up your patch.
sure, thanks.
>
> > thanks,
> > bhargav
