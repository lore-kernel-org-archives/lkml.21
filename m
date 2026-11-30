Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796075305;
	b=2UkTtJHE1mzswMSqeJzykiFbuiplEcOlBILjh5vynW/AgwuzdL8hKgpN9vIQdHe3cNL7
	 ibGYUwt0pK2/9XFlMXwCq9d5T0CHMtKfuuyhaXlcXAVTNSrrQRInJ3dtZBNyEJakHfGFF
	 w8TPzrXN67j/fyjiudWUMKbLnuKSHA8HAIhoTNAkK2XeHxucYczL4NN41JjnDWNERgtsa
	 Ce3toCxXxdjuuAG3NkRUwceijcRs6x9S+W51O6cfCDbADta1c80/+wFaPNPeZj9IvNj6m
	 oMH1PpXFnudcZv13PC8Dt64O/FDvGry0GR47UKgSBS/O/RSnC0Y8/KNQTTHOtqucIsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796075305;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=iUCpB5JmOy3d6GxjVwA/c9q94zrg6y1GnZGX2I0UX3s=;
	b=FjiGcs0K7/Xot0quCcGFz5Um5WU7F+VvurDaxv9XhrKyJ3YGEP1mgX8ArgNDF9XozV/j
	 sgTJH6qB/5qJ/em9OCV0icPLiALQ7301KJIbP7GewsvHUqxDxcJIy4SBYB1S+L9vT2Q81
	 OKQqMd4YAd+Qbfklv4OCnQiwgIzMuxgIlH5qqnv+RRSzLLsxx2TdZP5oRIxze36PxTAI2
	 ncSpPgKAJzPoR6vrAwV9155OuE0bhtsgp+R0vC+16Wwk5JOkgogc3a3Rjvx2isw7eysgO
	 1KFLKSdiKZ7VwMX8L1QQ4DfMjugxwwfk4qZ6WVZpCcOHX5EhjSBs8cvCL71ElN1NrgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GTnQlBow;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A7A0606A331
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 21:48:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GTnQlBow
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 01EE31F00899;
	Mon, 30 Nov 2026 21:48:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796075305;
	bh=iUCpB5JmOy3d6GxjVwA/c9q94zrg6y1GnZGX2I0UX3s=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=GTnQlBow/tzQkToDDp1cAKEF/8ievCyjFMktp+kL9s0LAElxsYZpDms/Ij/cvg4QX
	 ZL4kXaCLYT3HqbVxJeyYKnFrJrcjbtctmGbNoH4uODVTD6jsemwhXpiCLUIf0Kojrl
	 8D3Jgm4SQl6jNMuMAmdO0Yq/BBMc8XvgwzzTf3JguJrlTYDHPNaz4vytrLXdeeDoDx
	 uynvF1LR39+o37mDtjFULGWZrBokkJAxfmbWPbvbNJ+Iy4YQY8rgqPfKYpL7eJS2ZA
	 BJPVAHP/9aaorgh8tQSxZaINtevaL16/++hR41pXRM8SliTbWaVUwna17cWZfSoYPY
	 hb3RPhcqcRhLg==
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfauth.ams.internal (Postfix) with ESMTP id 346B11980047;
	Mon, 30 Nov 2026 16:48:22 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-02.internal (MEProxy); Mon, 30 Nov 2026 16:48:22 -0500
X-ME-Sender: <xms:I-8Na7REpW6MJrKc3lDIH0TFKphjjm5ZNrQIUzfng9KXXMncTrfpdA>
    <xme:I-8Na3nMluGHtKKQvV09VxPo8pWAtaoMl5PRsoCaLM4Nac9LUS41WjP08oSzhRnvn
    Ml2NjDukNOsKl9ycjsWMsJb5vqxzm90vKgD7IRFjRdVY024rfFIdrE->
X-ME-Proxy-Cause: dmFkZTEaqBb/5j+fiucv4EghdJinb+rt3ytnT74tYxCh0qqY0Ohsfq2pL0kbBUz1fDp1A2
    zHsUzyYwWg8CTqiR8Bo25RGF3ALzHpPkT+RnuOipj4oEaPAP2h1ldvPxDUE4b6swDE3BXn
    aZ6PNx4dqFNUsAuosF1uvkEn0Ru7ku791YpoqgkiUti9TFm1GrOXAYZ5FZrdoRWSsFIPKE
    Pyj7UODDUL+/VNZFtOT8iLbszwj70p9j8MI/Xx93Um3NFpZj2QzM9tVNmPMVlyu1Zbp+96
    ElPpi1y0K6LXoo9j3OE9tZp96h/ShQ9mnazSn/GT++IgJqS1uc8zI97TREJrndYpMCHeCM
    wi2zbGMPOlNJJjfTZGwmjUMKIhtpHcaUlHD2qjNTnf6jRaWb3RFoX7t2LdWL+F9HwpEIl6
    +sw5ZmYx5hD6fKA1B4ql2p039IpUKh/rZEYC/Oyxwun9yUliERJ58j8xsSlv705iwjqqVX
    hM6K8LHrp/BEwNbLXgQ5+bvOffqKyRLvwNNKI+gEENfsXQFSgx9t7/hj6ojmLb3irVDL4X
    aQq2jKxrwZ2nhjkn3E1wID2/iPSiqPv3CQciv/ijpHjnDOAHWV767hsh+fjRu49Ha07ojR
    DNNHtjRPmxxGKaoQHdaRMjDiFxdr0zHSHlunk1QeI+zApKb7aZpIa7krTvDA
X-ME-Proxy: <xmx:Ju8Na80JFSkgmdMX1zhV5tmmtTK4HBZbQUSmLjOE98HW8sgdnmUU6w>
    <xmx:Ju8NawemJQU26JiW7eIJ4ielJgftEQJ8fLSsOy3G44xa3XpdWEJ-Vg>
    <xmx:Ju8Na9Y4pfS5QrIkUXzt2nLFmjJrkMEQa90BPB4IVBPXuwqrD7BegQ>
    <xmx:Ju8Na1X16dDLVknWjSOhOYkXkO_Np1wtIPueTMFL08YC308dKTpNtw>
    <xmx:Ju8NawTZEOXN-pK9FF80BBDIs6nEjL0WmeB8FSkNN4lZ45kSkwg2fjIG>
Feedback-ID: i36794607:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id CB25432A0099; Mon, 30 Nov 2026 16:48:19 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: ALll4xLUewT-
Date: Mon, 30 Nov 2026 22:47:34 +0100
From: "Arnd Bergmann" <arnd@kernel.org>
To: TriplEight <pisarevden@gmail.com>
Cc: "Lee Jones" <lee@kernel.org>, "Mark Brown" <broonie@kernel.org>,
 "Shengjiu Wang" <shengjiu.wang@gmail.com>,
 "Shengjiu Wang" <shengjiu.wang@nxp.com>,
 "Hans Verkuil" <hverkuil+cisco@kernel.org>,
 "Linus Walleij" <linusw@kernel.org>,
 "Krzysztof Kozlowski" <krzk+dt@kernel.org>, mfd@lists.linux.dev,
 linux-media@vger.kernel.org, linux-sound@vger.kernel.org,
 devicetree@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Message-Id: <5b779bb2-cfcc-4fad-a06a-576012bfd7e9@app.fastmail.com>
In-Reply-To: <20261130132847.2982114-1-pisarevden@gmail.com>
References: <20260909132153.1596191-4-arnd@kernel.org>
 <20261130132847.2982114-1-pisarevden@gmail.com>
Subject: Re: [PATCH 03/14] mfd: remove unused si476x driver
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Mon, Nov 30, 2026, at 14:28, TriplEight wrote:
> From: Denis Pisarev<pisarevden@gmail.com>
>
> On Wed, Sep 09, 2026 at 03:21:40PM +0200, Arnd Bergmann wrote:
>> The si476x driver was added in linux-3.9 without devicetree
>> support, and has always failed the probe function in the
>> absence of a si476x_platform_data definition.
>
> I tried to disprove this and could not for mainline, but I found an
> out-of-tree user that I think should be on Cc before this goes in.
>
> Mainline: on mfd/for-mfd-next (5a9a62afea20) si476x_core_probe()
> still returns -EINVAL when dev_get_platdata() is NULL. There is no
> of_match_table or fwnode parsing. A DT node with compatible "si4761"
> would still bind through the i2c_device_id fallback, but probe then
> fails on the missing platform data. No board file, .dts or defconfig
> in the tree instantiates the device.
>
> Out of tree: NXP's BSP kernel still ships it on the i.MX6 SABRE Auto
> board, in both lf-6.12.y and lf-6.18.y of github.com/nxp-imx/linux-imx:
>
>   - drivers/mfd/si476x-i2c.c is patched to log "Using default platform
>     data." and fill in defaults instead of returning -EINVAL, and to
>     set of_compatible = "si476x-codec" on the codec cell;
>   - imx6qdl-sabreauto.dtsi has si4763@63 (compatible = "si4761") with
>     a si476x-codec child, and a sound-fm node using
>     "fsl,imx-audio-si476x";
>   - imx_v7_defconfig has CONFIG_MFD_SI476X_CORE=y and
>     CONFIG_RADIO_SI476X=y.

Thanks for taking a closer look at this!

I suspect that the patches to use this driver have been forward-ported
for many years without actually being tested.

The oldest branch I could find in the imx git tree that references
this driver is imx_3.10.53_1.1.0_ga_caf and it has the exact same bug
of requiring but failing to define the platform data.

Obviously if someone is actually using this driver, we can fix it
using whatever patches they have, but it does seem quite unlikely.

> The fsl-asoc-card support that this patch removes was added for that
> board (77f1ff751037, "The si476x codec is used for FM radio function
> on i.MX6 auto board"). Shengjiu, does NXP still need FM radio on SABRE
> Auto, and would you upstream the DT support? If not, I see no
> technical reason to keep the driver in mainline, and NXP would carry
> it downstream.
>
> Two small things for the next revision:
>
>   - Documentation/.renames.txt still has
>     "media/v4l-drivers/si476x admin-guide/media/si476x". With the .rst
>     gone, tools/docs/gen-redirects.py warns "target does not exist" on
>     every docs build. a3fb9a5bf660 (smc91c92 removal) deleted its line
>     in the same commit.

ok, fixed

>   - fsl,imx-audio-si476x remains in
>     Documentation/devicetree/bindings/sound/fsl-asoc-card.yaml (the
>     sashiko report). No in-tree .dts uses it, but the NXP BSP does.
>     Do you want to drop it in this patch or in a follow-up, depending
>     on the answer above?

Not sure, I tend to leave those untouched normally but I suspect this
also trips up scripts that check for removed users of bindings.

> The patch no longer applies to for-mfd-next because of f06fa446a04c
> ("mfd: si476x-i2c: Cancel RDS drainer work before freeing RDS FIFO")
> and mainline changes since v7.3-rc2. The only conflicts are
> modify/delete in radio-si476x.c, si476x-i2c.c, si476x-core.h and
> sound/soc/codecs/si476x.c, and deleting the files resolves them.
>
> The driver keeps getting fixes while this is pending, which will also
> cause cross-tree conflicts:
>
>   - broonie/sound for-7.5 has 7b2c273dbadf ("ASoC: codecs: si476x:
>     Handle hw_params return value"). git merge-tree of the rebased
>     removal with sound/for-7.5 (0dc77105b79d) gives one modify/delete
>     conflict in sound/soc/codecs/si476x.c; fsl-asoc-card.c merges
>     cleanly.
>   - Uwe's "mfd: Use named initializers for arrays of *_device_data" v5
>     and Jiale Yao's "mfd: si476x: queue polling work on freezable
>     workqueue" (no reply yet) both touch si476x-i2c.c.
>   - The docs/zh_CN media translation series (v4) adds "si476x" to its
>     driver todo list.

Those are usually no problem.

      Arnd
