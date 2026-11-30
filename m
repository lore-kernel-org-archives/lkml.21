Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796062899;
	b=YOkCdXdO5Itnz0WQsX1EzEzo9z7Us4DES2NrRn0jAth0kNERtHALi5zFdWCaz0RS+aaj
	 uuS94xkbF9IP83rJFsotwyUUuQsGiIY4GTLfXSsjawk2goUp6fKSLYHwj0wQgF1rcNaAO
	 0ijjt9fqNXnVjNam5JgnxQ07TIJRkFbxx+66yFURd4khbjdq6y6ojY9dF9Srfsy+XNDIX
	 Pal/4BpjXmO+/25bJzDVJ/gAbeiNcPQ8zk9qCf3cy+8vx8ujN1RyyNlB0OHpd4Okktb8w
	 60kfQBCiWc9IuekDukUum2GFObYfZ9KFlpp6rIAyekN15QOwoZAm5fay0J5OcTzLv8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796062899;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 To:Cc:Subject:From:X-Mailer:References:In-Reply-To;
	bh=jHY5wr6pIiV3j20NbvIltheOsNYNbyOtrfkvgajPjwY=;
	b=Np+SRNRxnRoqvbfli05uj26x9ihzYq558+EkqEf5/STAHltHpT20MNRrLHJ9HgPQHUsR
	 O7rCnW7DP+WeKh8CnpSlXE++6wZj58AVYTpUwV+FxZTcpKeidL4dDbZ3YNh7RwG8IpZcf
	 55ZThfj9TOpIomtYPU7l02I/m8P5JTeqYEkcq1sm5mFFypcJaksbuB1Hhwl4I0YFBe0F6
	 W+dwjqJtmFGbMJCV9FYF9UbdA9hfHdhQHmud7d18DtwxunSPjT+IzsJO+qzyzn2jq+h5Z
	 U+iaLR6971rMI1qECZTeo4jd07JES4g4KGmLwyYSPavfVk1VjKint3BiPoh/xWY5akA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LKMz5G2M;
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8EFF606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 18:21:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8EFF606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LKMz5G2M
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-cded3aee68bso1607696a12.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:21:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796062898; x=1796667698; darn=vger.kernel.org;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jHY5wr6pIiV3j20NbvIltheOsNYNbyOtrfkvgajPjwY=;
        b=LKMz5G2MY257C65PKGohktQrO2fLRef6XYF3ijk8LDkvq0L8w15jL5XK2+F7B5NfH2
         lvWYcp8d2IITHRt06fyxb30eji0rO1jiplxccYHUTxBVOV/tevS8DM6W/vT2QpIogQuh
         fO/4wPoJG1nkK2/08pU91euY9sEDfijly+VLfBfO3RFsl/tHN5xkuCpFKVViOM3/10Ki
         asuTWnbZmf5pmolyTR6deE8a3pQSpEpjqAwilD/XD+VxUViMkHKbJEUs1iUkoJl6/x60
         uln7xCPKOjvenVmo5uPhC3eT0yZpC/TheVq9OAwVVHd9KXceEXkyeYRhRfmVqi7QuY5v
         RGxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796062898; x=1796667698;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jHY5wr6pIiV3j20NbvIltheOsNYNbyOtrfkvgajPjwY=;
        b=zQDw6yG7SeUnAl57Fncg7WFrxHFLBq/YP4r25/zF1ubiH0U11GnUWXeNFFC74yikdT
         2+e7KS1PPKaFiXFP6g7GOaBBqm1EyVlQFZcjYc7qNffx7lAiRbMi3Thhq5MwGKoQcpve
         RcJjPgN+hSUB0jxvEZ9xQWHsul1OoiRGV4MSaiuPEGGP/CMN2JiVan8Anbrs62ku+RK9
         wBbTBRloRbcxkTzttreLlKoprQyDTZ524UzYXmISgLwtx8Ia3Mnxfi0/3IQn2BG/1IkQ
         s4pwn41slbjA0O0eL38dYzKc6bgPWOpZEm5vksSelcDi8XE0N2ePbCzUmZKXEnWBpqfT
         IROg==
X-Forwarded-Encrypted: i=1; AL+hErEfcIzuJ+t1YcIuMbshB/9SE4X3CWWbGr4XOYP/rB9MBb1cGiqculOaRm6xqQbeIqLGqtVQUTLSo2mJeJE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9TfBcKSz5blitENGT5kJ7jVvX7u8qvaw05Phdzlj1Jj7zq7dJm
	qYn8EwFwF6tNfGO2py/2+/WM2Lr4YId1D4FpmTmkwsTGXrl9SO4975L2
X-Gm-Gg: AZFdTZesIjjWPg1sbf9kQg/3giQ1AsuwPyh54e0xFMFLHMz6rV20JZ3e6K5+UbDbczu
	z7Sof66skTDz9HZ2pNrYZBejzI+MMQ5XJ7CP51VfKvQQIcVUA+gzk0/U/AabCN5Y8iZpW86/sAA
	dnqtzk9AnCkC5z97f2WPeAn0gJk7g1pMNkjsPoKYsCDfJfD5Kv5/e5MwL+sj5n9PCnlP/L53BGT
	dYWuLPPzMu+RmrsT2i1IVwxbkqlmk2pAMJfKS90xMmc+XhFxMBAkM4tlwCwhwKFzg8kG+JF7Ro1
	ZOAvDHhhcF8PoREC+zHFsKqBrOFCk0gK5Vknx44kKGKPYoyGwP0vxjaKWeYFKIJ8SVwLZCiiL60
	+qtXLqG40jI5onyb6u4EJtggYgk2pimGAL0VP2sjMVbMbBJpUkA/KOhp1037ZfUg1rgoJzUpTRP
	UQPwQacqNq8M1TMV6UNfFS+EVU2RnljKYXWKJUvQisrMWFFU3pifVqz/DV9Tz97sI8RWs7zL8nv
	gtkT0n5ozbkp/HwMOEe7i0YlItoTLT4bYWrxsGvdFF0FHPTmiodr+ndEUA07neDP5Q5V1qTJIAw
	kQvhI4yepSoRpLep8QcnuRWqPxnwtS/s3FHFcWxK+kCqptqOAVpXIV1j8cGGIAho3gPbD2b5Rnw
	5dJyd4XDJmIbTD70tN1XHGnvVKMSmunKW1Q==
X-Received: by 2002:a17:90b:3cc7:b0:3b3:c6b1:2277 with SMTP id 98e67ed59e1d1-3b41c93cdc8mr24055429a91.32.1796062897780;
        Mon, 30 Nov 2026 10:21:37 -0800 (PST)
Received: from localhost ([153.61.198.243])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41abb2076sm54405238a91.2.2026.11.30.10.21.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 10:21:37 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 30 Nov 2026 18:21:36 +0000
Message-Id: <DN8R5S3LNSEC.3PYC9L01LXHW9@gmail.com>
To: "Mahe Tardy" <mahe.tardy@gmail.com>, "Sid Nayyar" <sidnayyar@google.com>
Cc: "Anton Protopopov" <aspsk2@gmail.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, "Daniel Borkmann" <daniel@iogearbox.net>, "John
 Fastabend" <john.fastabend@gmail.com>, "Andrii Nakryiko"
 <andrii@kernel.org>, "Eduard Zingerman" <eddyz87@gmail.com>, "Kumar
 Kartikeya Dwivedi" <memxor@gmail.com>, "Martin KaFai Lau"
 <martin.lau@linux.dev>, "Song Liu" <song@kernel.org>, "Yonghong Song"
 <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Quentin Monnet" <qmo@kernel.org>,
 "Shuah Khan" <shuah@kernel.org>, <bpf@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
 "Giuliano Procida" <gprocida@google.com>, "Neill Kapron"
 <nkapron@google.com>, =?utf-8?q?Thi=C3=A9baud_Weksteen?=
 <tweek@google.com>, "Maxime Ripard" <mripard@kernel.org>
Subject: Re: [PATCH RFC bpf-next 0/7] bpf: Support struct_ops in light
 skeletons
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
X-Mailer: aerc 0.20.1-355-gf870624f6c37
References: <20261106-lskel-struct-ops-v1-0-a4486ffc79cb@google.com>
 <f5a22a46-0fd8-4739-bf11-a20e0b3a443b@linux.dev>
 <DMR088J2OR6L.9TOD4IDBHTZ8@gmail.com>
 <CAGn_ityW5Z+JEcTL9wKnQOgLXhjXxC357Q=h95AgR9xP+pcmjA@mail.gmail.com>
 <CA+OvW8ZADPDZJYURT+a2kwvWcsgdJvzP5Q9sJuvXnnL2kgZ2dQ@mail.gmail.com>
 <aw29CkSnTXrly6az@gmail.com>
In-Reply-To: <aw29CkSnTXrly6az@gmail.com>

On Mon Nov 30, 2026 at 6:14 PM UTC, Mahe Tardy wrote:
>
> Hey Sid, I'm working with Anton and we are interested into merging this
> to have this for 7.5 eventually. We've been following this and since
> it's been something like 20 days, would that help if we re-send this
> patch set with Alexei's proposal. Thanks!

Pls send it asap, since I was about to do it myself as well.

