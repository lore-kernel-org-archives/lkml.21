Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796121181;
	b=Ch9lNbkirxyyyoaP3z02y8n0lpYJ2/v31Uq7vUZbfm5d4dEl350qDBvDd88JXgGPwx5O
	 7v/R8g4MMy/Jv+ZKoFDX+3q3vMGTkHZwxfb9xVmdT8xMPdSb76Yp5qpkmhirRVyhiQ7OC
	 mEY6qJ+5iwh0fpqrex4OUnYTRI9KxXimJJpE0GzMcxz22ZKvrEzJ2nfA7HDlq9UAIVVIi
	 QizVZwDFRe/tfN96m6bMrYc6akfjd/TezydxHk8NMv1hr+soX2SSWL5T5B48v2dEU+rj2
	 i7VMSRNPFBzGZhpP5qI73IvQ3p7j0UEN8rQgyYf9gVwNv34RlHfyKK2usFlw7lEF1UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796121181;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=2Ud4J36uP0SVSPpMEF87JlUvitd/BJWb182lNsMMJbs=;
	b=eZ85bYHoOTVlVVCaKdzdOlJwcYwVrkSN77zi3tr2E1p9jMzgvLLt7roeIXvuyinU7zvt
	 8niASeB/q7kI3kZso35RBEnq3ZOAtigU1SjVhdmB6o6N7FDy4C0MnA+XkwSH+w8Y9HmUx
	 5VZrKVlEneiwkdkYiw2ndf2LyjTSzp4FZqk2+4lx7MMEX+BOomKD4H1gSbeq1/hmIu6mA
	 hPAjZmqJPU2GR/T5Y/v7JWlBBgWxLYwzNKyyVEmDPpMomfcAKAYF4Ni+Zcv9NqHmoG4Su
	 bleoqQ475MU1DIU66iWxHd/SSIZCOjMt2rxVZbWeqRZ2RpCg59P1YxyA9Hx2JBp5ckQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gFYtzUTa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE939606A320;
	Tue,  1 Dec 2026 10:33:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gFYtzUTa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC7901F000C1;
	Tue,  1 Dec 2026 10:32:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796121180;
	bh=2Ud4J36uP0SVSPpMEF87JlUvitd/BJWb182lNsMMJbs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gFYtzUTaSR5Z8laOwchnUJEiNZLGvcDE1QsJcYFQblGV5OOmrL6cqFcuSS9HxKruW
	 ZMpyH4RJFgtgVFQhuBXg3UASIYjw8vFNf6xet4CaKDM5ItibJ3tbSd4+HZdX6Wbwo3
	 P4IJRsQh7a0QAfYnCSUhNNPT2Kd1HvuIBPvElP7pWWLnecFh9D511zAqDVVmtLFJGk
	 f2ITkE1YBgg99cBV2c5pDwSTDiO3JCrk/FZoqhCBsxpI82cs6LDvyk5Eh4+2MqtQa5
	 abzpuD8WjV6SkkMfnZPiU8h5SHqjRGVM4qwd0+B3w5xkXGXoldh+hXOoS9vGcpSpox
	 Uz+s3SBhcuQPQ==
From: Geert Uytterhoeven <geert@kernel.org>
To: Mark Brown <broonie@kernel.org>
Cc: Dave Stevenson <dave.stevenson@raspberrypi.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Kees Cook <kees@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-next@vger.kernel.org,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>
Subject: Re: linux-next: manual merge of the v4l-dvb tree with the origin tree
Date: Tue,  1 Dec 2026 11:32:56 +0100
Message-ID: <20261201103256.2439448-1-geert@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <awRNvzJzGfwCbnm_@sirena.org.uk>
References: <awRNvzJzGfwCbnm_@sirena.org.uk>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

	Hi Mark,

On Mon, 23 Nov 2026 14:29:19 +0000, Mark Brown wrote:
> Today's linux-next merge of the v4l-dvb tree got a conflict in:
> 
>   drivers/media/i2c/imx678.c
> 
> between commit:
> 
>   4dd10fbbeb9c3 ("treewide: Convert devm_kmalloc() family to the devm_kmall=
> oc_obj() family")
> 
> From the origin tree and commit:
> 
>   371d2cfa91880 ("media: imx678: Rework into a common Starvis 2 sensor driv=
> er.")
> 
> From the v4l-dvb tree.
> 
> I fixed it up (see below) and can carry the fix as necessary. This
> is now fixed as far as linux-next is concerned, but any non trivial
> conflicts should be mentioned to your upstream maintainer when your tree
> is submitted for merging.  You may also want to consider cooperating
> with the maintainer of the conflicting tree to minimise any particularly
> complex conflicts.
> 
> (Deleted the file)

Due to the rename drivers/media/i2c/{imx678.c => sony-starvis2.c}, the
change in 4dd10fbbeb9c3 to imx678.c should be applied to
sony-starvis2.c:

diff --git a/drivers/media/i2c/sony-starvis2.c b/drivers/media/i2c/sony-starvis2.c
index ec74b00b0f4e2134..cea5d8a6ad9f2885 100644
--- a/drivers/media/i2c/sony-starvis2.c
+++ b/drivers/media/i2c/sony-starvis2.c
@@ -2383,7 +2383,7 @@ static int starvis2_probe(struct i2c_client *client)
 	struct starvis2 *starvis2;
 	int ret, i;
 
-	starvis2 = devm_kzalloc(&client->dev, sizeof(*starvis2), GFP_KERNEL);
+	starvis2 = devm_kzalloc_obj(&client->dev, *starvis2);
 	if (!starvis2)
 		return -ENOMEM;
 
Gr{oetje,eeting}s,

						Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
							    -- Linus Torvalds
