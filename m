Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796163471;
	b=A5dh+l+a++YrzwjWUuYNWLiHjcZ+I/OvadzyF16MzVJBHTtnjBpOwpL/TdQ2xLQvQ4Qe
	 SNO66SMaSqx3AthEhKstDa/Pp+KMSHuNMty7ew5JMAmhsmqXT/XZGQEWOBBAIw0InJzS2
	 XeBQKekOLpXdk5Yjvs8RtK6KxuEaYKiM3ILtNSDddnOxkVlolLQO/SFFbGb4hH0+tzPzg
	 MAN3CwJGAy9qa8dtEwnxcR7nCpGG/kRFckD5DNIfCsQOTu3IPvTtBByImFidP2pofqhl1
	 Nnr9VFu8NOLZylMPnPNXPttHF2+u6UBUEZT5s8I2CKLPl+a46LMYTbrrmJn5CARgPkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796163471;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=yZU7tq4FymITNoDT8hOLvlB9rbj4c3r5wn2U/qGbuFg=;
	b=x34d4JdG7LsAIqXT46mq0d3oGI2HTaHRrxvq0PF2xvYSQ3DNmQQUO1cs+ElZZWqE4nXg
	 cgcpgfLsEqawV67OIcp+aEny2z88IH2FzwKQLYXjAaNbBidRtjsH0fo7jcKTSty84OUze
	 4corlTpCtL7poAcGEYINii0n8Q2V1x0XZqiy31qjJgupYA2PWDwV2LHEclyUMzpQ4RAYJ
	 FVGq6gFx5vFQ3ZxKtNzTyWUR5DA5FNawTH9XeF97LMN7BfR2U5QHkOf7W1cPbc0UCekKq
	 G615BbAPI3ozmdvP/lUGl7xkRGEgrAiTqjPk8xQIo4YxBbzdPvVTO1eiiWSvvAOf/Mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PfvI6fri;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42BBB606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 22:17:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PfvI6fri
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE69F1F0089A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 22:17:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796163470;
	bh=yZU7tq4FymITNoDT8hOLvlB9rbj4c3r5wn2U/qGbuFg=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=PfvI6frikLlq7kZcEboecg1Ic3JEsMTNtOW3T1ZvHlqQf76Kf3zae0yI4iD88JcMU
	 nMvGLYm1LJ7dRviRs7n9n6f6NfB2wXEs6wDczLHrk9NCyQzoG/0XpFVP4nCV1PfSVY
	 EJfixxoGt6ugkH7m6/+mjUAHyi6IK+uSsin7ib4o4/TbUYDT5Sx/vroLfOGC4XMg+h
	 qtmX0roxjTJrY1ZCAAngXpNduO8/pkEZpCIWeCzUgY263KH9IlKy2gtCrTd/i4N5bH
	 SaFMPrPYBBH1ha4MzE77Msek/oAJ0Qk8gZrnUnTYDboVJ0Is7X5dCox0dF4L5lvpnf
	 ECLaLsaf1Z1Cg==
Received: by mail-lj1-f176.google.com with SMTP id 38308e7fff4ca-3afa1c39cbdso68091161fa.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 14:17:50 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGnn/QGElVB1dqFdXECGU7hJ3CiP/IPDzlO0nZEAmtePGcpWHoa9eD934cXxThrxa9DgnzkRY3E4ZhLZUI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9rW+mmAf+U47YunpOE1yS7j2UycDDNMOnRvkue3hkJBsRIW3q1
	gpizpk+RqGt7hVHAVPpbcNOyN96IiKcqf8wY0Wlntho7XNngb7Gn0XHX+KTBcnuwrZKw8t5VEGZ
	iXt42WyueUE6dkyWGiPzlrjDsQDE++iA=
X-Received: by 2002:a05:6512:6687:20b0:5c1:53b5:92c9 with SMTP id
 2adb3069b0e04-5c1bc7d109fmr7541924e87.12.1796163469709; Tue, 01 Dec 2026
 14:17:49 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-s2p-asoc-bind-v1-0-2f9fb8031225@mbzuai.ac.ae> <20261201-s2p-asoc-bind-v1-4-2f9fb8031225@mbzuai.ac.ae>
In-Reply-To: <20261201-s2p-asoc-bind-v1-4-2f9fb8031225@mbzuai.ac.ae>
From: Linus Walleij <linusw@kernel.org>
Date: Tue, 1 Dec 2026 23:17:37 +0100
X-Gmail-Original-Message-ID: <CAD++jLkBoXZS6qBGHXQgixSMW0+SZajdYpfPp_nLF+z64V73MQ@mail.gmail.com>
X-Gm-Features: Aa3M54rcKAWdd9YRQ76VIOsHtGupJyeBjeAx8tKXzP3MCwMDvZK_5T97IDEDSgo
Message-ID: <CAD++jLkBoXZS6qBGHXQgixSMW0+SZajdYpfPp_nLF+z64V73MQ@mail.gmail.com>
Subject: Re: [PATCH 4/4] ASoC: ux500: Do not allocate the DMA data on every
 DAI probe
To: arina.kharlamova@mbzuai.ac.ae
Cc: Lars-Peter Clausen <lars@metafoo.de>, =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>, 
	Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Peter Ujfalusi <peter.ujfalusi@linux.intel.com>, linux-sound@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 8:12=E2=80=AFPM Arina Kharlamova via B4 Relay
<devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org> wrote:

> From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
>
> ux500_msp_dai_of_probe() is the DAI probe callback and runs every
> time a sound card binds the MSP DAI. It allocates the playback and
> capture struct snd_dmaengine_dai_dma_data with devm_kzalloc_obj() on
> the MSP platform device, so the two allocations are released only
> when that device is unbound and every card bind adds two more.
>
> Keep the two structures in struct ux500_msp_i2s_drvdata, which lives
> as long as the platform device is bound, and only fill them in the
> DAI probe.
>
> Fixes: f382acbe163a ("ASoC: ux500: Store DMA data in the DAI differently =
in the pdata and DT case")
> Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

Looks reasonable:
Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
