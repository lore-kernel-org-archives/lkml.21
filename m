Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796326722;
	b=leSatweqyq5yBTQ2mYEQG9JyN4541EsJhoxdcuwxHADLvt1cJ9k64BwaLde/89/orQAK
	 b6DkIZAyw4kCV2ufphfXCnnHqvnZCNIwYgkzbebwxN2GMctNly/uPlyxnxtqh+2UBvVMH
	 102jVBgj6nIyHv4SSCS3kidktmL9ZSsnze64DBBQdasqz4GMq5ifjSsGM7IOSbDfVvkiK
	 kmveiCLMwmFDqwBevpnxwc1IcpGt+6rDDX2G+Kbnq1mVOhNXE6iR2MIzInoxXhlgraLf1
	 my92tw6v3BBZdOGH02PDTS4dp7cJ2m+p9rxm9diJEsyeTpGyuSz/+emezSnNjp3/rXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796326722;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=zv257IPbkYR1npbl2Me+/aomY/ltM+uewjNlpTgscQI=;
	b=yJm/5mCip5lCBV/WjHSNQvH/tluoi5zxW1HXZ2phwmjdrzNZQg2f4MwFfeQBQw6lDtuD
	 QNpq+1nP6NF91B2DjheDLiG7v9ey/4Ru93+V8GVwQyL7ng8G97X+BZAiIs8uUH+yHMrMu
	 IPHOxFxk/Nv4acRNx6+Im0uUe96UeFR5gOrN1QATxTgmInYL3450cfBpA4A+PSs4TThsb
	 eRTbrQu7DqXUBUGH3WchKVuX1ME1bwv0h9rQ0QTb5CGcpa42AJRopOtFcfTSDQjOl+ddl
	 vFgTgfHk0b/NQcxoR6hdG3HAOELE9EMsphVgTFLhYTjB5AeaYwXL4/Nozid2qYFbyNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Be0CX6t1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B4EF60A3808;
	Thu,  3 Dec 2026 19:38:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Be0CX6t1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C87F41F000C2;
	Thu,  3 Dec 2026 19:38:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796326721;
	bh=zv257IPbkYR1npbl2Me+/aomY/ltM+uewjNlpTgscQI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Be0CX6t1cLn6GcNXp1M/EmnBuRWDY1c6PnRnf5sx4zXb//r4ZEcHrrdWV5XqGF796
	 5XWIk6exxNth+Njy8gnirzgdrlKfg6n2LmNIksgtwRFQbpellQpHS4CnoMmGlBm0Se
	 3GGUsnzvaA8yPsPYGzqmnMYkkSRlX3PlAM6cbc/5RDMAA6iVwQ5g3iScYWLW9G0BhA
	 f6YjL5yTpQoWDkTR/f3Yhc/q1ZQ4kC5/2u7VpsAMPDJmkIMNuEdxYgA2PNFLD6E8GS
	 RhngwKQvUpStdgjpw1nhRDDWuqd8UWVFOGgKUHbi+bmNA/y61Elv2jCY8GL21LYvLS
	 q3o+RaLeatjYg==
Date: Thu, 3 Dec 2026 11:38:40 -0800
From: Drew Fustini <fustini@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org
Subject: Re: [PATCH v13 1/5] riscv_cbqri: Add capacity controller core
Message-ID: <axHFQP0br3RLk8-2@thelio>
References: <20261203-dfustini-atl-sc-cbqri-dt-v13-0-eaa688b1624c@kernel.org>
 <20261203-dfustini-atl-sc-cbqri-dt-v13-1-eaa688b1624c@kernel.org>
 <sashiko-outbox-247531@kernel.org>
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
In-Reply-To: <sashiko-outbox-247531@kernel.org>

On Thu, Dec 03, 2026 at 10:14:14AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] riscv_cbqri: incomplete AT-mirror verification in
>   cbqri_apply_cache_config()
> --
> 
> commit a00d96c0d30cb11391c930e3a47a96f149912607
> Author: Drew Fustini <fustini@kernel.org>
> 
> riscv_cbqri: Add capacity controller core
> 
> This commit adds the core driver for RISC-V CBQRI capacity controllers,
> including capability probing and MMIO operations to program and read back
> per-RCID capacity block masks.
> 
> > diff --git a/drivers/resctrl/cbqri_devices.c b/drivers/resctrl/cbqri_devices.c
> > new file mode 100644
> > index 0000000000000..d6c2e08a5546d
> > --- /dev/null
> > +++ b/drivers/resctrl/cbqri_devices.c
> 
> [ ... ]
> 
> > +int cbqri_apply_cache_config(struct cbqri_controller *ctrl, u32 closid,
> > +			     const struct cbqri_cc_config *cfg)
> > +{
> 
> [ ... ]
> 
> > +	/* Capacity config limit operation for the AT half implied by cfg->at */
> > +	err = cbqri_cc_alloc_op(ctrl, CBQRI_CC_ALLOC_CTL_OP_CONFIG_LIMIT,
> > +				closid, cfg->at, cfg->cbm);
> > +	if (err < 0)
> > +		return err;
> > +
> > +	/*
> > +	 * CDP-off mirror: on AT-capable controllers, also program the
> > +	 * other AT half with the same mask so the two halves stay in sync.
> > +	 */
> > +	if (need_at_mirror) {
> > +		u32 other = (cfg->at == CBQRI_CONTROL_REGISTERS_AT_CODE) ?
> > +			    CBQRI_CONTROL_REGISTERS_AT_DATA :
> > +			    CBQRI_CONTROL_REGISTERS_AT_CODE;
> > +
> > +		err = cbqri_cc_alloc_op(ctrl,
> > +					CBQRI_CC_ALLOC_CTL_OP_CONFIG_LIMIT,
> > +					closid, other, cfg->cbm);
> > +		if (err < 0) {
> > +			int rerr;
> > +
> > +			/*
> > +			 * Best-effort revert of the cfg->at half so the two
> > +			 * halves stay in sync. A schemata read sees only one
> > +			 * half, so silent divergence would otherwise report
> > +			 * the new value as if the write had succeeded.
> > +			 */
> > +			rerr = cbqri_cc_alloc_op(ctrl,
> > +						 CBQRI_CC_ALLOC_CTL_OP_CONFIG_LIMIT,
> > +						 closid, cfg->at, saved_cbm);
> > +			if (rerr < 0)
> > +				pr_err_ratelimited("AT-mirror revert failed (err=%d), AT halves diverged\n",
> > +						   rerr);
> > +			return err;
> > +		}
> > +	}
> > +
> > +	/* Read the limit back to verify the block mask landed */
> > +	err = cbqri_cc_alloc_op(ctrl, CBQRI_CC_ALLOC_CTL_OP_READ_LIMIT,
> > +				closid, cfg->at, 0);
> > +	if (err < 0)
> > +		return err;
> > +
> > +	/*
> > +	 * Read the capacity block mask and narrow to u32 to match resctrl's CBM
> > +	 * width. cbqri_probe_cc() rejects ncblks > 32 so the upper bits are
> > +	 * reserved zero.
> > +	 */
> > +	reg = cbqri_readq(ctrl->base + CBQRI_CC_BLOCK_MASK_OFF);
> > +	if (lower_32_bits(reg) != cfg->cbm) {
> > +		pr_err_ratelimited("CBM verify mismatch (reg=%llx != cbm=%llx)\n",
> > +				   reg, cfg->cbm);
> > +		err = -EIO;
> > +	}
> 
> [Severity: Low]
> Can the two AT halves still diverge when need_at_mirror is true?
> 
> The post-write CBQRI_CC_ALLOC_CTL_OP_READ_LIMIT check only reads back
> cfg->at, so a silent failure to apply cfg->cbm on the mirrored other
> half goes undetected and cbqri_apply_cache_config() returns 0.
> 
> In addition, because cfg->at is verified after other has already been
> written, a readback error or mismatch on cfg->at returns -EIO without
> reverting other to saved_cbm.
> 
> Verifying cfg->at before programming other, and then verifying other
> while reverting cfg->at to saved_cbm on either error or mismatch, would
> keep both halves checked and consistent.

This is not a problem. Both CONFIG_LIMIT operations check the status
that the controller reports, and a failed mirror write already puts the
first half back. The read back only catches a controller that reports
success without applying the mask.

Drew
