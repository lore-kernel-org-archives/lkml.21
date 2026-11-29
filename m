Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795980743;
	b=ubJTXWVm21Jh11BLbmzQ2VkWHrjuMel2aiKAa0pAVNGViOhmZ/+tfHU54+1xxNJfCXEp
	 QYXvMfrlgO2UgDc3PvBJ0xU5k6g1sG57mhZfQX6HRsxFqiWEZ20lEqsFx84qWxplCOU1x
	 UfGcXjrbwf9qZ4VnHc79Jq+M0Ykn4amrI8HTdCtIZYLsoNDevHjx5GOL9HX6xYzNmI84d
	 qhY8Txb0FTeWhrjm7d0ed5+eB/cUkUPM/Zg1FKvFstwTLlfecwwP8Xfzm9gHF6j2Ha1Dp
	 SQQxHKkeIXKQ6gtOwP/kP00H6r+p0ajbjYmi9KIDhZz2iuTFvogm+1WlGq2ntlJCTVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795980743;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=wq5e4cSFdl0F0xnud7cXR5P4jhvZzGonqMYQhhUl6vE=;
	b=t4MdyWkxZYRmNBiRL3nkxRZvlR1HLggzlApDpk6oamc7leRCPJDc8F+6iNQsqFs7+umt
	 9FSp2MExI+uxuHnsHS4G5hzX6N33RXFKXAc3Oajx2Yvokq27WIP+lvRTDsxLhIWITxAL2
	 Dg4bgqvadKi2SJMbG/kUmxl+qF+6flfXYphI7ubg4POXzom1BHjICQNkgBeqb6RWUcV7D
	 ZCMdkripomgQ16EYJ/UQcIEMt+BloxWNtT6TabcPKaTFxCeCEnc7/ZP+uTBD0VvzBV7KJ
	 mbN86OcBFwfT+VRIF+JCHwYidACe4Gmbb5DNwAoBBBO4hknVhmV5qZL0r5us9KCu43Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=KkppSg+s;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8CE20606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 19:32:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CE20606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=KkppSg+s
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 86A581575;
	Sun, 29 Nov 2026 11:32:18 -0800 (PST)
Received: from pluto (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 8EB1E3F86F;
	Sun, 29 Nov 2026 11:32:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1795980741; bh=cn028FxGQ8xh9Eq6WDmg9sJMXNNOtzMcfQTNUiF6xhk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=KkppSg+s5N3Pv3Gs/lXsnGhmelRL+EjqJ8I9LfgQwgrIEAkWTwdFESlW09e1uOnhX
	 p1PLLBxA/YYaP6xW0n3hORzD0soN4URkBvJ6ltkqLxkhbEUXcEEyWoXRMWOz1zmkIa
	 kbFIlFqrWvzQeSi/0wMb7dllWoAJOrpumD9Lecd4=
Date: Sun, 29 Nov 2026 19:32:15 +0000
From: Cristian Marussi <cristian.marussi@arm.com>
To: Jiawen Liu <1298662399@qq.com>
Cc: Sudeep Holla <sudeep.holla@kernel.org>,
	Cristian Marussi <cristian.marussi@arm.com>,
	Jassi Brar <jassisinghbrar@gmail.com>, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] mailbox: arm_mhuv3: fail frame init if cleanup cannot be
 registered
Message-ID: <awx9v_uEWKpYZ7Cp@pluto>
References: <tencent_C5BEA8E814525717C58919D0F197BDD2AF05@qq.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <tencent_C5BEA8E814525717C58919D0F197BDD2AF05@qq.com>

On Sun, Nov 29, 2026 at 05:44:46PM +0400, Jiawen Liu wrote:
> For an AutoOp Full frame, mhuv3_frame_init() asserts OP_REQ and then
> registers a devres action that withdraws the request. If registering the
> action fails, the reset helper clears OP_REQ immediately, but the ignored
> error lets probe continue and publish the mailbox controller.

Hi,

> 
> Propagate the registration failure so the controller is not registered
> after the operational request has been withdrawn.
> 
> Fixes: ca1a8680b134 ("mailbox: arm_mhuv3: Add driver")
> Signed-off-by: Jiawen Liu <1298662399@qq.com>
> ---
>  drivers/mailbox/arm_mhuv3.c | 7 +++++--
>  1 file changed, 5 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/mailbox/arm_mhuv3.c b/drivers/mailbox/arm_mhuv3.c
> index e4140005a662e..5d101c6d7df37 100644
> --- a/drivers/mailbox/arm_mhuv3.c
> +++ b/drivers/mailbox/arm_mhuv3.c
> @@ -813,7 +813,7 @@ static void mhu_frame_cleanup_actions(void *data)
>  static int mhuv3_frame_init(struct mhuv3 *mhu, void __iomem *regs)
>  {
>  	struct device *dev = mhu->mbox.dev;
> -	int i;
> +	int ret, i;
>  
>  	mhu->ctrl = regs;
>  	mhu->frame = readl_relaxed_bitmask(&mhu->ctrl->blk_id, id);
> @@ -838,7 +838,10 @@ static int mhuv3_frame_init(struct mhuv3 *mhu, void __iomem *regs)
>  	/* Request the PBX/MBX to remain operational */
>  	if (mhu->auto_op_full) {
>  		writel_relaxed_bitmask(0x1, &mhu->ctrl->x_ctrl, op_req);
> -		devm_add_action_or_reset(dev, mhu_frame_cleanup_actions, mhu);
> +		ret = devm_add_action_or_reset(dev, mhu_frame_cleanup_actions,
> +					       mhu);
> +		if (ret)
> +			return ret;

That is certainly a good point...on one side the operational mode is no
more asserted as desired on error, BUT also the devm_ failure can only
be due to memory exhaustion AFAICS, so we are probably doomed anyway
at this point.

I would add a noisy dev_err to flag this error more easily.

Thanks,
Cristian
