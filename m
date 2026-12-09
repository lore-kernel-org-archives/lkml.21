Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796819611;
	b=pdCjcu06mHhUqj1MlsA8GA+9x3laVg2A6kmg8VTxVt3ZNYVupIRwE4LmqEKFIgUNo5j7
	 Av/8dX+qNVlsVhfvxGzfs1tNy+m4SjfR7oXhVyj2q30ngP1Oc5NtH7FAQqvKp3gmsIYAZ
	 tZ5yM6QAdLHuzyUV2ncu6fxzNDip1w14wFm7zWROh5Za+xpeVvsJaYPOfHNf/a+41Rk5l
	 QqH3Ud3TSMdoRleiM3m5AxuAiIQd+Bt7QTyxtBxc5KlNQy+0B/TFCzK7NlPI9azPXQpC2
	 +arh5rCci3yNCwoQ+c1ZXzXUTGn3Z8Iw5avBKWXPujCXSeoIyrZ/ynT6nJ6MMvfyUgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796819611;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=FochOhxWoJP+nRnCFySXI0/wiQtWcWGcJ7JPPes1Cls=;
	b=oOed0bNYR4qdJsrq+ukNQArury1JzPgRJb2v1Fx8vAIgO7AKlCXDY3jHoY1DhjKBYQfo
	 aMx2cqP9IAvbWLuxL5LGhEeDSGSSxnB6JLkM5zP6nltzbfXu2EZ+UKQLQlcMCd30lY9YJ
	 QIvrfhgx5AZ01HGtQ7s1RBdxl8dvLfnt0GmUdVsB/eFml6wEerhDSxbScqA8g7s3aAo2U
	 xkznr8rBBS5WM7x0eEn0gLUrGICv1R8iy7HNPotudVL282VPal0//hvJPmu78Pwoqo7Zf
	 SzZXb1S7gSIK9Q8N8EqQPXzAXUf970/IHHpxwX81UUCOkssJfUyXLcvoqOITM+4j1xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EFxl1HyP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D32D0606A32D;
	Wed,  9 Dec 2026 12:33:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EFxl1HyP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E0D391F00A04;
	Wed,  9 Dec 2026 12:33:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796819611;
	bh=FochOhxWoJP+nRnCFySXI0/wiQtWcWGcJ7JPPes1Cls=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=EFxl1HyPc1lkOebwJVsiySVzXdW5FzQfBB8hUttLwkKOin6Hy0IZ/x79jjf8OUX9z
	 S1q4RfCZSI9yBg066q8zaX/Tu2eWSGDcSZWFoBjLW3m7TeLFnwZI/MKmL9ivQ3EkQP
	 AHSL7ATjKn32VRUzm1GYjl0sl+NiKkC62rpxzgsilTqzvPitPTZBMZsItygQQlyG1p
	 fEv3u4JRNIupILUc7CLgbWRGXofiFEDW8dCylPOSQJ6giJ1SsDmL2UrBLi2cNpkEk1
	 jcgqjVg+78e5hABTrzan7jjIPqU8RCOPNveiMufEcyBYAi9jXuVuNpjkGPOcvHu73L
	 KNlZFK1w1CWdg==
Subject: Re: [PATCH net-next 1/3] net: ipa: set DDR max_reads_beats to 120 for
 IPA v4.1
From: netdev-bot+sashiko@kernel.org
To: robertijtsma@gmail.com
Cc: elder@kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, konrad.dybcio@oss.qualcomm.com,
 linux-arm-msm@vger.kernel.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Wed, 09 Dec 2026 12:33:30 +0000
Message-ID: <179681961046.3148.11333336067239410138@kernel.org>
In-Reply-To: <20261206-qcom-ipa-sc8180x-qsb-v1-1-07c845ffa369@gmail.com>
References: <20261206-qcom-ipa-sc8180x-qsb-v1-1-07c845ffa369@gmail.com>
X-sashiko-severity: High
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The patch has no effect on the hardware.

--

net: ipa: set DDR max_reads_beats to 120 for IPA v4.1

This commit sets .max_reads_beats = 120 on the IPA_QSB_MASTER_DDR entry
in the IPA v4.1 QSB configuration table. The goal is to program
GEN_QMB_0_MAX_READS_BEATS in QSB_MAX_READS with the 120-beat DDR read
limit instead of 0.

> diff --git a/drivers/net/ipa/data/ipa_data-v4.1.c b/drivers/net/ipa/data/ipa_data-v4.1.c
> index 9e12419684d74..bc10d29a39c80 100644
> --- a/drivers/net/ipa/data/ipa_data-v4.1.c
> +++ b/drivers/net/ipa/data/ipa_data-v4.1.c
> @@ -48,12 +48,14 @@ enum ipa_rsrc_group_id {
>  /* QSB configuration data for an SoC having IPA v4.1 */
>  static const struct ipa_qsb_data ipa_qsb_data[] = {
>  	[IPA_QSB_MASTER_DDR] = {
> -		.max_writes	= 8,
> -		.max_reads	= 12,
> +		.max_writes		= 8,
> +		.max_reads		= 12,
> +		.max_reads_beats	= 120,

[Severity: High]
Does this value ever reach the QSB_MAX_READS register?

The v4.1 table has both a DDR and a PCIe entry. ipa_data_v4_1 sets
.qsb_count = ARRAY_SIZE(ipa_qsb_data), so qsb_count is 2.

In ipa_hardware_config_qsb() in drivers/net/ipa/ipa_main.c, the QMB 0
fields are encoded into val first. The qsb_count > 1 branch then
overwrites val with a plain assignment:

drivers/net/ipa/ipa_main.c:ipa_hardware_config_qsb() {
    ...
	val = reg_encode(reg, GEN_QMB_0_MAX_READS, data0->max_reads);
	if (ipa->version >= IPA_VERSION_4_0)
		val |= reg_encode(reg, GEN_QMB_0_MAX_READS_BEATS,
				  data0->max_reads_beats);
	if (data->qsb_count > 1) {
		val = reg_encode(reg, GEN_QMB_1_MAX_READS, data1->max_reads);
		...
	}

	iowrite32(val, ipa->reg_virt + reg_offset(reg));
}

On IPA v4.1, GEN_QMB_0_MAX_READS_BEATS would then still be written as 0
after this patch. GEN_QMB_0_MAX_READS would also be written as 0 rather
than 12. Only the PCIe (QMB 1) fields would end up in the register.

The QSB_MAX_WRITES block in the same function uses |= for the QMB 1
field:

	if (data->qsb_count > 1)
		val |= reg_encode(reg, GEN_QMB_1_MAX_WRITES, data1->max_writes);

That suggests the = in the QSB_MAX_READS block should be |=. Other SoCs
with two QSB masters that set DDR max_reads_beats = 120, such as v4.5,
appear to lose their DDR settings the same way.

The later patches in the series do not touch ipa_hardware_config_qsb().
To fix what the commit message describes, does that assignment in
ipa_main.c also need to change to |=?

>  	},
>  	[IPA_QSB_MASTER_PCIE] = {
> -		.max_writes	= 4,
> -		.max_reads	= 12,
> +		.max_writes		= 4,
> +		.max_reads		= 12,
> +		/* no outstanding read byte (beat) limit */
>  	},
>  };

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261206-qcom-ipa-sc8180x-qsb-v1-0-07c845ffa369%40gmail.com
