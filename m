Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796023784;
	b=mtoQcE8lAW0PpP0gR1Td39BvY2LhokDr+W00epsEdn3BPo0UbFTQcAfd/6rxmuz1+WIm
	 MlYvTBN2QYgXfJzQuFRGexua/ga+BKV3UO7PUK0xNahnjBkXUp0Gn832UeKyhaKdqFjMp
	 +UextML8vgimBoopLHF7zpbYpzpNa3u12MH0KRPVdNWN6cLw52IPW4KJEXQjgjI87qgQF
	 48o4GmCOyZbeU8+QLkOs2OdrE8yqZDT6g72QR8n3HM8iFdl/pVMQjaQ/6ivmb8DbuKkSi
	 6l6tn5ad967LYLBH79zHBHkvICGyx5H0/aY60p02dbgf000j050uzyGgZFopJHkB5wQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796023784;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=AH/oynIohE/4JAzUbhMHZMGbxqZlzK+eCbAwPta+83c=;
	b=1kTOiQwJAA6O0TMoL2t2NAIRIFO0Dn3ikIpzJVCM6w7RYIIxETL98mMLguHdax+lJTMt
	 SweXgTsIGPCL1/exTR1ZqLdlxMRgy77NEyb2PAXxxh0TyT+7h/uon26pOhXD/j3XoaKAt
	 9PvzrFqjVHVa51ZOj0Ru9RHhauq+vCPsSNMlR51otS1ccbb1LewydaMt5/Q65GOS8OzNr
	 NuaVimp6PqFgOb7itBHS7LTKrk7cyc+vodqQEJgFxIvtc4JmOfYhrMrx6QnUVRcM7ZKOp
	 rJCmAG4A623/YfF+92lh8CEv0xhVu9zdLjx4wr9lAKR4vYhnARtmZy8mWWKv53xI6FQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=motor-comm.com;
	spf=pass smtp.mailfrom=motor-comm.com;
	arc=none smtp.remote-ip=115.124.28.149
Received: from out28-149.mail.aliyun.com (out28-149.mail.aliyun.com [115.124.28.149])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 626F9606A325;
	Mon, 30 Nov 2026 07:29:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 626F9606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=motor-comm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=motor-comm.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07479435|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.00388137-0.00037932-0.995739;FP=16455952277949650614|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam011083006203;MF=kyle.switch@motor-comm.com;NM=1;PH=DS;RN=16;RT=16;SR=0;TI=SMTPD_---.kD9ojkH_1796023772;
Received: from 10.10.26.192(mailfrom:kyle.switch@motor-comm.com fp:SMTPD_---.kD9ojkH_1796023772 cluster:ay29)
          by smtp.aliyun-inc.com;
          Mon, 30 Nov 2026 15:29:34 +0800
Message-ID: <f0d10fd5-ece5-46ad-9791-99ac818f38cb@motor-comm.com>
Date: Mon, 30 Nov 2026 15:29:32 +0800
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
Subject: Re: [PATCH net-next v17 1/5] net: dsa: motorcomm: initialize
 dsa_switch based on chipid
To: Jakub Kicinski <kuba@kernel.org>
Cc: andrew@lunn.ch, olteanv@gmail.com, davem@davemloft.net,
 edumazet@google.com, pabeni@redhat.com, mmyangfl@gmail.com,
 horms@kernel.org, linux@armlinux.org.uk, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, ming.xu@motor-comm.com,
 xiaolin.xu@motor-comm.com, jianmin.wang@motor-comm.com,
 wei.zhang@gl-inet.com, sijia.huang@gl-inet.com
References: <20261105031442.4164960-2-kyle.switch@motor-comm.com>
 <20261110232650.2437095-1-kuba@kernel.org>
Content-Language: en-US
From: Kyle Switch <kyle.switch@motor-comm.com>
In-Reply-To: <20261110232650.2437095-1-kuba@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


On 11/11/26 07:26, Jakub Kicinski wrote:
> This is an AI-generated review of your patch. The human sending this
> email has considered the AI review valid, or at least plausible.
> ---
>> diff --git a/drivers/net/dsa/motorcomm/chip.c b/drivers/net/dsa/motorcomm/chip.c
>> --- a/drivers/net/dsa/motorcomm/chip.c
>> +++ b/drivers/net/dsa/motorcomm/chip.c
>> @@ -2574,6 +2574,67 @@ static const struct dsa_switch_ops yt921x_dsa_switch_ops = {
>>   	.setup			= yt921x_dsa_setup,
>>   };
>>   
>> +static const struct yt92xx_series yt92xx_series_table[] = {
>> +	[YT92XX_MODE_YT921X] = {
>> +		.name = "YT921x",
>> +		.max_ports = YT921X_PORT_NUM,
>> +		.num_lag_ids = YT921X_LAG_NUM,
>> +		.ageing_time_min = 1 * 5000,
>> +		.ageing_time_max = U16_MAX * 5000,
>> +		.dscp_prio_mapping_is_global = true,
>> +		.assisted_learning_on_cpu_port = true,
>> +		.switch_ops = &yt921x_dsa_switch_ops,
>> +		.mac_ops = &yt921x_phylink_mac_ops
>> +	},
>> +};
>> +
>> +static const struct yt92xx_series *yt92xx_series_lookup(u32 major)
>> +{
>> +	if (major == YT9215_MAJOR || major == YT9218_MAJOR)
>> +		return &yt92xx_series_table[YT92XX_MODE_YT921X];
>> +	else
>> +		return NULL;
>> +}
>> +
>> +static int yt92xx_register_switch(struct dsa_switch *ds)
>> +{
>> +	struct yt921x_priv *priv = dsa_to_yt921x_priv(ds);
>> +	struct device *dev = yt921x_priv_to_device(priv);
>> +	const struct yt92xx_series *series;
>> +	u32 chipid;
>> +	u32 major;
>> +	int res;
>> +
>> +	mutex_lock(&priv->reg_lock);
>> +	res = yt921x_reg_read(priv, YT921X_CHIP_ID, &chipid);
>> +	mutex_unlock(&priv->reg_lock);
>> +	if (res) {
>> +		dev_err(dev, "Unexpected chipid 0x%x\n", chipid);
>> +		return res;
>> +	}
>> +
>> +	major = FIELD_GET(YT921X_CHIP_ID_MAJOR, chipid);
>> +	series = yt92xx_series_lookup(major);
>> +	if (!series) {
>> +		dev_err(dev, "Undefined series info for the corresponding major\n");
>> +		return -ENODEV;
>> +	}
>> +	priv->series = series;
>> +
>> +	ds->assisted_learning_on_cpu_port =
>> +		priv->series->assisted_learning_on_cpu_port;
>> +	ds->dscp_prio_mapping_is_global =
>> +		priv->series->dscp_prio_mapping_is_global;
>> +	ds->ageing_time_min = priv->series->ageing_time_min;
>> +	ds->ageing_time_max = priv->series->ageing_time_max;
>> +	ds->num_lag_ids = priv->series->num_lag_ids;
>> +	ds->num_ports = priv->series->max_ports;
>> +	ds->ops = priv->series->switch_ops;
>> +	ds->phylink_mac_ops = priv->series->mac_ops;
>> +
>> +	return 0;
>> +}
>> +
>>   static void yt921x_mdio_shutdown(struct mdio_device *mdiodev)
>>   {
>>   	struct yt921x_priv *priv = mdiodev_get_drvdata(mdiodev);
> [Severity: Medium]
> If yt921x_reg_read() fails, yt921x_reg_mdio_read() returns before
> it writes *valp. That leaves chipid as uninitialized stack data when
> it is passed to dev_err() here.
>
> The message is also misleading. On this path the read failed and the
> chip ID was never obtained, so "Unexpected chipid" followed by a
> random value is no help to someone debugging a broken MDIO bus. KMSAN
> would also report it as an uninit-value use.
>
> Could you print the error code from res here instead? The chip ID can
> be reported in the !series branch, where it has actually been read
> and is the value that is unexpected.
>
> The YT922x patch later in the series already moves the message there.
> Please fold that change into this patch so each commit stands on its
> own and the series stays bisectable.

Thanks for your review, and sorry for late response. you're right,

it printed the error code from res on the failure path and move

the chip ID message into the !series branch. I will fix it in next

version.

