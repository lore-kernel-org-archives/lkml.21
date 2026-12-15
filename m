Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797327941;
	b=0N1vcwcTiU2kwsa0YMLeqqMH4F+7d0qDvOuW2LgZqeuBr1ypj3q8r3M538Nf0gEf4oEM
	 v4X4Cu9wQQLlFJl/XFUp9RJvk9cAdNWinlo1rk6jj9PIADFPNX/6OUb3ZvQaKsU4H6kbe
	 62zhVm3Whiaho8jNhofBYqJ4US+UWg1ajCRSQyqKFEh/KNXxdDCc/I0uTeESkChOg1dOO
	 NSMeuU5ThTwngU2s9bhu4wCfcGQxrQ5GqkO7AsLGlHPWeiBftu4WTfWUzAKDhi6pQIy7G
	 QDaDQnXLAFYXM700p4aYhxxJz7Pa3AovaXkzcIZDqvVGWj/0TVKykDiQshbMK0Ozi8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797327941;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=PT1MpdwsZBfXlihjpqxjDajn+bfRx2+xWv+IgnOCFyU=;
	b=m1FvxBL2CACzF5Aib6L5A8O/0RWNfLHf1SUYQ4SUsYjhuHLfU9iAbvBbhIKUvuZd6OaD
	 O8wvIbMqGrIWKOpXBqLDexUz6rjvdAabs6s2XOx182he5ukWnw4v782d9B9g2qE8L02sc
	 GYVdd/xUqIVXg7wpZl0PbE66lCi/e8atGaBHddBuiVR2dbIYTcEGqb/saITdPECE67WXn
	 fR9t5psVvcttZO4nFrAYEFbyDzxyT+H1kYgqejMABTnF/BqPZdPhaKyQLz1+XnOxSEZtI
	 QZaUA+kO+KD/q9ijBIOOsu1SOd7jkVKymsP6eVTXT3rnwZkVMYA3aWgBR6RHxsHewhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=dqUYiqpF;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 768C8606A322
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 09:45:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 768C8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=dqUYiqpF
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id E75011A1AC4;
	Tue, 15 Dec 2026 09:45:38 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id B40BF60080;
	Tue, 15 Dec 2026 09:45:38 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 039E2103C1C44;
	Tue, 15 Dec 2026 10:45:33 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797327937; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=PT1MpdwsZBfXlihjpqxjDajn+bfRx2+xWv+IgnOCFyU=;
	b=dqUYiqpFRiCmC9G2jJE/XDILH6YORfHPEeOvZMRXkWvLq/R6x9IwtKCqECBcsAAV7Xx/Vq
	8ORlw4JqyyrHJFRMY/lSN+lNPHAHwk4JB/XmiVUiQ66MTaxpkURp2L36yBWREwQzx4HXQU
	uSx3SI7WMJ9luCgcZnfB6qgwGg1vVV/V4wMtfMhpIUtEM7+d2hMyxEcLX9p546TGlgy4HA
	88SdEnmamUp+3qVz8Q+PY6O7rn3dk//i1VC1+Ntjix09yoWMem0j1lS3TQr4oc2THfmjj7
	zI1R7LZm1ppRJrIGxHRYNSPexx4q/XKu5UOCjSrk162J2yQxs/jNtd+Yzut9YA==
Message-ID: <771866e5-c5a3-4709-a191-de9410710d8d@bootlin.com>
Date: Tue, 15 Dec 2026 10:45:32 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Betterbird (Linux)
Subject: Re: [PATCH v4 2/3] drm/panel: ilitek-ili9881c: Add support for
 two-lane configuration
To: Luca Ceresoli <luca.ceresoli@bootlin.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 devicetree@vger.kernel.org
References: <20261208-feature_sfto340xc-v4-0-f1d2d843788f@bootlin.com>
 <20261208-feature_sfto340xc-v4-2-f1d2d843788f@bootlin.com>
 <179726913802.265576.11502954984296058607.b4-review@b4>
From: Kory Maincent <kory.maincent@bootlin.com>
Content-Language: en-US
In-Reply-To: <179726913802.265576.11502954984296058607.b4-review@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3



On 12/14/26 18:25, Luca Ceresoli wrote:
>> Enable support for two-lane configuration which is done by setting the
>> LANSEL_SW_EN and LANSEL_SW bits in the Pad Control register.
>>
>> Configure the number of DSI data lanes from the data-lanes property of
>> the remote (DSI host side) endpoint.  This property takes priority over
>> the panel descriptor value, which is now only used as a fallback.
>>
>> Signed-off-by: Kory Maincent <kory.maincent@bootlin.com>
>>
>> diff --git a/drivers/gpu/drm/panel/panel-ilitek-ili9881c.c b/drivers/gpu/drm/panel/panel-ilitek-ili9881c.c
>> index 0854c4cf7ebd..f0fa2f995bbd 100644
>> --- a/drivers/gpu/drm/panel/panel-ilitek-ili9881c.c
>> +++ b/drivers/gpu/drm/panel/panel-ilitek-ili9881c.c
>> @@ -2612,6 +2612,16 @@ static void ili9881c_send_cmd_data(struct mipi_dsi_multi_context *mctx, u8 cmd,
>>   	mipi_dsi_dcs_write_buffer_multi(mctx, buf, sizeof(buf));
>>   }
>>
>> +static void ili9881c_set_lanes_cfg(struct mipi_dsi_multi_context *mctx)
>> +{
>> +	if (mctx->dsi->lanes != 2)
>> +		return;
>> +
>> +	ili9881c_switch_page(mctx, 1);
>> +
>> +	ili9881c_send_cmd_data(mctx, 0xB7, 0x3);
>> +}
> 
> I'd feel safer if you always write the register value, not only in the
> 2-lane case:
> 
> 	ili9881c_send_cmd_data(mctx, 0xB7,
> 	                       mctx->dsi->lanes == 2 ? 0x3 : 0x??);

Ok.

>>   static int ili9881c_prepare(struct drm_panel *panel)
>>   {
>>   	struct ili9881c *ctx = panel_to_ili9881c(panel);
>> @@ -2652,6 +2662,8 @@ static int ili9881c_prepare(struct drm_panel *panel)
>>   					       instr->arg.cmd.data);
>>   	}
>>
>> +	ili9881c_set_lanes_cfg(&mctx);
>> +
>>   	ili9881c_switch_page(&mctx, 0);
>>
>>   	if (ctx->address_mode)
>> @@ -3012,14 +3024,20 @@ static int ili9881c_dsi_probe(struct mipi_dsi_device *dsi)
>>   	if (ret)
>>   		return ret;
>>
>> +	dsi->mode_flags = ctx->desc->mode_flags;
>> +	dsi->format = MIPI_DSI_FMT_RGB888;
>> +	ret = drm_of_get_data_lanes_count_remote(dsi->dev.of_node, 0, -1, 2, 4);
>> +	if (ret < 0 || ret == 3) {
> 
> Out of curiosity, is 1-lane a potentially valid configuration?

I don't think so. In the datasheet I have, its only 2 or 4.

>> +		dev_info(&dsi->dev, "No or wrong devicetree lanes number\n");
>> +		dsi->lanes = ctx->desc->lanes;
Regards,
-- 
Köry Maincent, Bootlin
Embedded Linux and kernel engineering
https://bootlin.com

