Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798373493;
	b=WSB+SJQH7PBhCN5yuY7Cg/i1/G2aMUGfHenUDXaJCt8MLRRFTvOTTUJB7ePI/Y1RTO8e
	 bfdk5AQN2JlzPt+yMxvpsW85uQUyFv4Y2b2KPSElAhzl1KY0IB6VernA1Tzh2gLnRndp2
	 /haC0UNqwYiVj5cxELF0xhPbymBhvEn3VbV8HbIIesH7JRXuOk++VC7T+7um7c784mTn3
	 exkrq4AtY3A6lLJUQTVcU9d2BIXE6Jqh7cOgKdo+I0QU5e8w4Hl6MpGCPIAIpqH3w83Qo
	 8K6Sxpdk+6IBnJS/bledGMlQObw2wUNJkMYJ+k9FUXyP3c0Y8pr8rhNyTjXjdQ0943Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798373493;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=VAY4h5GitnP22wUyPPGCc4aI8LTwvlZqMGb/F2e9Bbk=;
	b=b6SV69OgoKF9LmXLbDAejOUp0cCtIUUcyq1JkFM4yJxRlZHc3IJbfDg94zg4Q5+4mKrm
	 1GRRiWJNOTVG/4UNRkvHVyQ0H/FDAamaNUy8F5KDVtiNqE45wbY8V6CejacuWxElunesM
	 ENRbO7qYHZONlJu+eVGBkJDkW83FHROMmpOGhVED5BuGMkVIDwUgKqV14GXAAqR+9R/sx
	 YjFAV0BO1bejRCn+R6/M6wty5t8nqD2rCZ09d5jLDMxtezDm7WD3rxqqxsIyq94lfEuDN
	 kgSLxUzXLBkFN+VF6MCren4XhZm/n35kZbPnEXi1lbCSpmwp6lM3UskpdWWQLkO5++Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=bTDmDtHW;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56B3F606A322
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 12:11:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56B3F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=bTDmDtHW
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4f156d4b91cso1051626f8f.3
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 04:11:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798373491; x=1798978291; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VAY4h5GitnP22wUyPPGCc4aI8LTwvlZqMGb/F2e9Bbk=;
        b=bTDmDtHW0FMHJRyR6rsig0rPDxqQklUooqcqJ7QynVTHTv2LHkw7Fg2LDSrsumSMZI
         cSqBuH2RsuWpAXoGTOyjZuEQqQ6RY48+es6yO9uE7rt1f0vZOXJXJRFgpcuTD+zUqj3w
         WMhM7p5o4l4OtTMqQ5q50yx9qXtpZJRkhpn9rB0hjA8ZpgKYKF7JL9xhmzouUmVcc3yn
         7VQmFmkzIYF0wdkbSsdq7QfjDQwKWNZjqaUpfv2pnNeaPjb/rSz8qSM5Wgxn07nCW/gA
         2isqLgOQnsatK1RWUbVE4TeGb/TiHdQjrB3wbAA9B4KBmcopUHE4SjS3nWKU8b+NqR4r
         evrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798373491; x=1798978291;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VAY4h5GitnP22wUyPPGCc4aI8LTwvlZqMGb/F2e9Bbk=;
        b=DydYy4x1FBAFjKyvTRkhAzCT0Y0mDbUA6m4N+fFKsk9ACMR15jWz1XTBZ4Yaa53dq1
         FLYkM3eAs+w1IhRrQugRZ+WfQZ+LkvgUJsNqmvpV8A1CtAjbB/eFSvVXtmWVCId5oHQu
         1t+31XrjsHHK+qdB2sO8RRLmSOKpr9TESBvpIz2fUtQphaK8GktZ1GF29g8OZK3VSfJ9
         qa9taJSVXxnBlBw2ciw+cE6CiQaDObfHalZI6jhYg3FBUCSUnJYwFmZ1QWriTi1P7v5N
         Cb7Ze4Is1YCzRtFKoA4bBTfxXi+7szBnh43igN+wDQO0s34LaBC4LFAFS5nZtnpCJg0f
         qUiQ==
X-Forwarded-Encrypted: i=1; AL+hErErOz5tTHNRLM1gXAqekC/nfFHoNurMi/liDXdWP16RUumcMvCK8Kme3ga+02RyGbhJO0s/DfnPBDn28yw=@vger.kernel.org
X-Gm-Message-State: AB4q+uH+M4QCnt2ZSatevk0rNTYXHX6qY/eWnchOQnj+DXNPVv3iH344
	rfjFT8bhmGwEeWWTbVV08c57qbZyX02XD0JS3rJhUyVsjfjRVRb5j9czbR3DTU3G2fg=
X-Gm-Gg: AZFdTZclu7Rp7//Ag3EskqHWInJLcwVlG4NnFF3WLZX6N1wbmWi4QmYPOa2lEocE7tW
	CMr6Q/jAcSo64RZbAud828Vyr5+102bKRRXvwjFQ5Td9NvuDo4G8UiGivwFcS6yQzLFxIH2ycgZ
	AXxXMaiokvb9qReive1IIU5FTn+Q8yfunQ4oSVabj2erKJvg2DGM7JxgQnPabWOUm0rhz2UOOE0
	AP0O7shqpwwH19jWadcOl/BKc9l5q/MP3GllMwM8aKsa9n9Zmfj+I3DQ0+M8Jxc1jNDo1W28Jd+
	vO8QFjYY4swRvjUqGtL1wZA0A4eIXz/9cIAdASVSl3LXWmAcCCc5C8QW02dx6+KDKheyzOMTxSU
	HWRAkh74iEBPFlrHMBKXSP/FKWxyM9tw06+x9AHgkTnkvCzJcp+sNr/0QbgIYaPrw5DVpz6i1wE
	xm14Ne31svAFvLDHy9OZMGK/XnP/McE/gQQyfoDji6pnYoMjg1+I4PoxHqG0LnKx5tJvt6Mjp9o
	kXWjOXv39TmkRbkRsBRwYAh547twKfsdUJ8U6sZms0A6MI2p73vZUpvadZ8epJUvfKbdn4x1RyS
	r7BlwRcgZOnmjR9XKh/ZJfEwaMHdKwr9N03t2g70sk0r/Yt70xwpA+x4OjK9ybU=
X-Received: by 2002:a05:6000:41d1:b0:4ef:df7b:223e with SMTP id ffacd0b85a97d-4f00e1d6275mr27632024f8f.48.1798373490522;
        Sun, 27 Dec 2026 04:11:30 -0800 (PST)
Received: from [192.168.0.163] ([51.37.238.74])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1426d1134sm28312562f8f.35.2026.12.27.04.11.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 27 Dec 2026 04:11:30 -0800 (PST)
Message-ID: <b26ec966-be95-40dd-97ef-32f0705d23b4@linaro.org>
Date: Sun, 27 Dec 2026 12:11:28 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v8 08/23] media: qcom: camss: csid: Scale the clocks with
 the CSI-2 link rate
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
 Bryan O'Donoghue <bod@kernel.org>, Vinod Koul <vkoul@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>, Robert Foss
 <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Frank Li <Frank.Li@nxp.com>
Cc: linux-phy@lists.infradead.org, linux-media@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org
References: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
 <20261202-add-support-for-camss-on-sm8750-v8-8-a07210023c55@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261202-add-support-for-camss-on-sm8750-v8-8-a07210023c55@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 02/12/2026 09:59, Wenmeng Liu wrote:
> From: Loic Poulain <loic.poulain@oss.qualcomm.com>
> 
> Only the gen1 "csiN" clocks are scaled with the link rate of the sensor,
> the CSID core and CSIPHY receive clocks of all the other SoCs are set to
> the first rate of the resource table. A SoC can therefore only be
> described for one sensor bandwidth: the lowest rate first breaks fast
> sensors, the highest one burns power with the slow ones.

Its not clear if this paragraph describes what does happen or what 
should happen, or its clear enough but you have to read it a number of 
times to get what its saying.

> Compute the minimum rate from the link frequency for all generations.

If this is the proposed solution then say "The solution is X"

> The CSIPHY passes each D-PHY lane to the CSID over an 8 bit wide
> interface clocked by the receive clock, so that clock has to run at the
> per lane bit rate divided by 8, which is link_freq / 4. The core clock
> must not be slower,

slower than what ? the receive clock ? Again not a very elucidating 
statement.

  hence the same minimum for it and the cap of the
> receive clock at the core rate. The clocks are matched by suffix and
> voted for with clk_set_rate_range(), as the CSIDs of the recent SoCs
> share them.
> 
> Up to 1.8 Gbps/lane the selected rates are unchanged on every supported
> SoC.
> 
> Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> Signed-off-by: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
> ---

>   drivers/media/platform/qcom/camss/camss-csid.c | 212 ++++++++++++++++++++-----
>   1 file changed, 170 insertions(+), 42 deletions(-)
> 
> diff --git a/drivers/media/platform/qcom/camss/camss-csid.c b/drivers/media/platform/qcom/camss/camss-csid.c
> index e8ecac3505b7789f84ecc233ebe62457b6690ff1..15bde95bea0788a307d2769a1ee780314a6b7b10 100644
> --- a/drivers/media/platform/qcom/camss/camss-csid.c
> +++ b/drivers/media/platform/qcom/camss/camss-csid.c
> @@ -16,6 +16,7 @@
>   #include <linux/platform_device.h>
>   #include <linux/pm_runtime.h>
>   #include <linux/regulator/consumer.h>
> +#include <linux/string.h>
>   #include <media/media-entity.h>
>   #include <media/mipi-csi2.h>
>   #include <media/v4l2-device.h>
> @@ -532,72 +533,197 @@ const struct csid_format_info *csid_get_fmt_entry(const struct csid_format_info
>   	return &formats[0];
>   }
>   
> +/* Match the core clock of the CSID */
> +static bool csid_match_core_clock_name(struct camss_clock *clock)
> +{
> +	/* "csid", "vfe0_csid", "vfe_lite_csid", ... */
> +	if (strends(clock->name, "csid"))
> +		return true;
> +
> +	/* Named after the CSI port on the SoCs with a gen1 CSID */
> +	return !strcmp(clock->name, "csi0") || !strcmp(clock->name, "csi1") ||
> +	       !strcmp(clock->name, "csi2") || !strcmp(clock->name, "csi3");
> +}

> +/* Match the clock of the CSIPHY to CSID interface */
> +static bool csid_match_phy_rx_clock_name(struct camss_clock *clock)
> +{
> +	/* "csiphy_rx", "csid_csiphy_rx", "vfe0_cphy_rx", ... */
> +	return strends(clock->name, "phy_rx");
> +}

Instead of hard-coding this into runtime, we could "just" populate 
elements in the resource structure and compare against that.

This is the neater swe solution so lets do that.

> +/* Match a clock whose rate depends on the CSI-2 link rate */
> +static bool csid_match_scaled_clock_name(struct camss_clock *clock)
> +{
> +	return csid_match_core_clock_name(clock) ||
> +	       csid_match_phy_rx_clock_name(clock);
> +}
> +
>   /*
> - * csid_set_clock_rates - Calculate and set clock rates on CSID module
> - * @csiphy: CSID device
> + * csid_get_min_clock_rate - Get the rate the CSI-2 link requires
> + * @csid: CSID device
> + *
> + * The CSIPHY deserialises every D-PHY data lane into bytes and passes them to
> + * the CSID over an interface which is, as per the CSID HPG, 8 bits wide per
> + * lane and clocked by the CSIPHY receive clock. That clock has to run at the

"The CSIPHY receive clock" ?

> + * per lane bit rate divided by 8 at the very least. The link frequency is the
> + * DDR clock of the link, i.e. half the per lane bit rate, which makes the
> + * minimum rate link_freq / 4.

Maybe just give the equation as the sentence

> + *
> + * Qualcomm recommends clocking the CSID core at least as fast as the CSIPHY
> + * receive clock feeding it, so the same minimum applies to the core clock.
> + *
> + * C-PHY maps 16 bits onto 7 symbols and needs a different ratio, but CAMSS
> + * does not support it so far.
> + *
> + * Return the minimum rate in Hz, clock margin included, or 0 if the link
> + * frequency of the sensor is not known
>    */
> -static int csid_set_clock_rates(struct csid_device *csid)
> +static u64 csid_get_min_clock_rate(struct csid_device *csid)
>   {
> -	struct device *dev = csid->camss->dev;
>   	const struct csid_format_info *fmt;
>   	s64 link_freq;
> -	int i, j;
> -	int ret;
> +	u64 min_rate;
>   
>   	fmt = csid_get_fmt_entry(csid->res->formats->formats, csid->res->formats->nformats,
> -				 csid->fmt[MSM_CSIPHY_PAD_SINK].code);
> +				 csid->fmt[MSM_CSID_PAD_SINK].code);
>   	link_freq = camss_get_link_freq(&csid->subdev.entity, fmt->bpp,
>   					csid->phy.lane_cnt);
>   	if (link_freq < 0)
> -		link_freq = 0;
> +		return 0;
> +
> +	min_rate = link_freq / 4;
> +	camss_add_clock_margin(&min_rate);
> +
> +	return min_rate;
> +}
> +
> +/* Get the lowest level of a clock above min_rate, or -EINVAL if there is none */
> +static int csid_find_clock_level(struct camss_clock *clock, u64 min_rate)
> +{
> +	int i;
> +
> +	/* Play safe with the highest level if the link rate is not known */
> +	if (!min_rate)
> +		return clock->nfreqs - 1;
> +
> +	for (i = 0; i < clock->nfreqs; i++)
> +		if (clock->freq[i] > min_rate)
> +			return i;
> +
> +	return -EINVAL;
> +}
> +
> +/* Lower a level down to max_rate, but never below what min_rate needs */
> +static int csid_cap_clock_level(struct camss_clock *clock, int level,
> +				u64 min_rate, u64 max_rate)
> +{
> +	while (level > 0 && clock->freq[level] > max_rate &&
> +	       clock->freq[level - 1] > min_rate)
> +		level--;
> +
> +	return level;
> +}

There's a little too much going on in this patch in one place. Please 
break it up into more digestable and logical chunks.

> +/*
> + * csid_set_clock_rates - Calculate and set clock rates on CSID module
> + * @csid: CSID device
> + */
> +static int csid_set_clock_rates(struct csid_device *csid)
> +{
> +	struct device *dev = csid->camss->dev;
> +	u64 min_rate = csid_get_min_clock_rate(csid);
> +	u64 core_rate = 0;
> +	int i, j;
> +	int ret;
> +
> +	/*
> +	 * Settle the rate of the core clock first, as the receive clock must
> +	 * not outrun it and the clocks are not listed in a fixed order.
> +	 */
>   
>   	for (i = 0; i < csid->nclocks; i++) {
>   		struct camss_clock *clock = &csid->clock[i];
>   
> -		if (!strcmp(clock->name, "csi0") ||
> -		    !strcmp(clock->name, "csi1") ||
> -		    !strcmp(clock->name, "csi2") ||
> -		    !strcmp(clock->name, "csi3")) {
> -			u64 min_rate = link_freq / 4;
> -			long rate;
> +		if (!clock->nfreqs || !csid_match_core_clock_name(clock))
> +			continue;
>   
> -			camss_add_clock_margin(&min_rate);
> +		j = csid_find_clock_level(clock, min_rate);
> +		if (j < 0) {
> +			dev_err(dev, "Link rate is too high for the %s clock\n",
> +				clock->name);
> +			return j;
> +		}
>   
> -			for (j = 0; j < clock->nfreqs; j++)
> -				if (min_rate < clock->freq[j])
> -					break;
> +		core_rate = max_t(u64, core_rate, clock->freq[j]);
> +	}
>   
> -			if (j == clock->nfreqs) {
> -				dev_err(dev,
> -					"Pixel clock is too high for CSID\n");
> -				return -EINVAL;
> -			}
> +	for (i = 0; i < csid->nclocks; i++) {
> +		struct camss_clock *clock = &csid->clock[i];
>   
> -			/* if sensor pixel clock is not available */
> -			/* set highest possible CSID clock rate */
> -			if (min_rate == 0)
> -				j = clock->nfreqs - 1;
> +		if (!clock->nfreqs)
> +			continue;
>   
> -			rate = clk_round_rate(clock->clk, clock->freq[j]);
> -			if (rate < 0) {
> -				dev_err(dev, "clk round rate failed: %ld\n",
> -					rate);
> -				return -EINVAL;
> -			}
> +		if (!csid_match_scaled_clock_name(clock)) {
> +			/* The remaining clocks run at their lowest level */
>   
> -			ret = clk_set_rate(clock->clk, rate);
> -			if (ret < 0) {
> -				dev_err(dev, "clk set rate failed: %d\n", ret);
> -				return ret;
> -			}
> -		} else if (clock->nfreqs) {
>   			clk_set_rate(clock->clk, clock->freq[0]);
> +			continue;
> +		}
> +
> +		j = csid_find_clock_level(clock, min_rate);
> +		if (j < 0) {
> +			dev_err(dev, "Link rate is too high for the %s clock\n",
> +				clock->name);
> +			return j;
> +		}
> +
> +		/*
> +		 * There is nothing to gain from running the receive clock
> +		 * faster than the core clock, as long as the link rate is
> +		 * still covered.
> +		 */

The annotation is an LLMism "still covered" provides no information here 
to me anyway.

> +		if (core_rate && csid_match_phy_rx_clock_name(clock))
> +			j = csid_cap_clock_level(clock, j, min_rate, core_rate);
> +
> +		/*
> +		 * Vote for the rate as a minimum, as the clock may be shared
> +		 * with another CSID which needs it to run faster.
> +		 */

> +		ret = clk_set_rate_range(clock->clk, clock->freq[j], ULONG_MAX);
> +		if (ret < 0) {
> +			dev_err(dev, "clk set rate range failed: %d\n", ret);
> +			return ret;
>   		}
>   	}
>   
>   	return 0;
>   }
>   
> +/*
> + * Drop the minimum rates the CSID votes for and take its clocks back to their
> + * lowest level, or to the lowest level the other users of a shared clock need.
> + */
> +static void csid_release_clock_rates(struct csid_device *csid)
> +{
> +	int i;
> +
> +	for (i = 0; i < csid->nclocks; i++) {
> +		struct camss_clock *clock = &csid->clock[i];
> +		long rate;
> +
> +		if (!clock->nfreqs || !csid_match_scaled_clock_name(clock))
> +			continue;
> +
> +		clk_drop_range(clock->clk);
> +
> +		/* Round first, so that the rate respects the other votes */
> +		rate = clk_round_rate(clock->clk, clock->freq[0]);
> +		if (rate > 0)
> +			clk_set_rate(clock->clk, rate);
> +	}
> +}

This is too much to expect to go in in one patch... its not grokable - 
break it up !

> +
>   /*
>    * csid_hw_version - CSID hardware version query
>    * @csid: CSID device
> @@ -705,11 +831,11 @@ static int csid_set_power(struct v4l2_subdev *sd, int on)
>   
>   		ret = csid_set_clock_rates(csid);
>   		if (ret < 0)
> -			goto err_regulators_disable;
> +			goto err_release_clock_rates;
>   
>   		ret = camss_enable_clocks(csid->nclocks, csid->clock, dev);
>   		if (ret < 0)
> -			goto err_regulators_disable;
> +			goto err_release_clock_rates;
>   
>   		csid->phy.need_vc_update = true;
>   
> @@ -723,6 +849,7 @@ static int csid_set_power(struct v4l2_subdev *sd, int on)
>   	} else {
>   		disable_irq(csid->irq);
>   		camss_disable_clocks(csid->nclocks, csid->clock);
> +		csid_release_clock_rates(csid);
>   		regulator_bulk_disable(csid->num_supplies,
>   				       csid->supplies);
>   		pm_runtime_put_sync(dev);
> @@ -734,7 +861,8 @@ static int csid_set_power(struct v4l2_subdev *sd, int on)
>   err_reset:
>   	disable_irq(csid->irq);
>   	camss_disable_clocks(csid->nclocks, csid->clock);
> -err_regulators_disable:
> +err_release_clock_rates:
> +	csid_release_clock_rates(csid);
>   	regulator_bulk_disable(csid->num_supplies, csid->supplies);
>   err_pm_put:
>   	pm_runtime_put_sync(dev);
> 

