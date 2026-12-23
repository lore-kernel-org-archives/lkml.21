Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797999065;
	b=FCnKS7XZh0AaX06kVNW49ULzWYgLKD16d/b/XEvbdDbAzSM0HX9kFKtvGel2ims6zS1P
	 LofeaBkfGXqsYkw2eo3vcDcy7EqaAceIKmtgfH3xFu/r0zkG3EBi2bBtsWeT5LFEvCe2I
	 GJtzAJ75d9zsbkGMRR8BtmCn4dm6dsHmyh03Za+vnXRi5OYI6N361bbQiWzvQVsbMGmAi
	 rkkWG/Mxg2WjImVD1i1lsOBwjr5s26+WcUwYWAjMheaTs6AHpGmznyZfJMYHMtM+lnsEX
	 epk2skTo6ZzQBCHFkW6TyoAKgABHNnfvAYIHjhVkiQrlANY5d7lwYJ7m7MMEwtAzX0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797999065;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=1kQKQ9dsxO2/PyiwpAHZphgaNPrI3nXVikY0QV51Eyw=;
	b=Iquea17A8YUbj4dxe8Mk1C9MVI6klwPWTwInKila2Jvx9z5s1d1Ps/WUaKWzzWfpeUdI
	 zqCmjtCvTAHLs5ftBFjeWpbYMxB+RTyz5Mb/eOSuikmV8P/uZkMjq6J1CCeAmivJsmhGv
	 IhPk7FRgo7uZ8EyDly89hPwFF4+Ni0NyBoOtFih5rcWcoPjIBqiglBo7FT13SlSUciyKn
	 mmSxlYGdwGbp/ZHzKJ+rT7GSlsSWl8wdD1wLYA5dNuAfLeQtBL0uGMJVf52nXzav8fG7X
	 hEUzp1wB4gNBLZhd1dRMgA/n7UFHJHcVfRFcypwVgchMRtseosjCflZW/9FJ2z1UvgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eddLxyOk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94762606A681;
	Wed, 23 Dec 2026 04:11:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eddLxyOk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D43EF1F008B5;
	Wed, 23 Dec 2026 04:11:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797999065;
	bh=1kQKQ9dsxO2/PyiwpAHZphgaNPrI3nXVikY0QV51Eyw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=eddLxyOkWRTmpNDUT/h663qCJJrY1fwBb34sdOsyCBsK33a5VgcTrd35zSl1HXjK+
	 bS5gV3hvJUYiu9JtqrsOZ7dzv6x8cmh6JLiJbepjbxwtq4lNOoo9LyjeV3ADX4pqyS
	 349Zkmt+YL8mN85aPBcIFk0FGPRGfBAE61JbhJH8ZTPDnMn0/nmMaypEd1RbhaiKXU
	 tk0LSXcm9Orzo1DcOLTUcMXI5Fe32FwabD1Mn6/IwGySWmrDWQYPh7fsvkcFovXBI5
	 pp3kBoZkoWWDZrrCWsV+Al7AKBHD8nJUiSQfFsrzsAndCLjrp/0EuaeYtclZ5MQr5N
	 JS2KCDIrQQUVA==
Subject: Re: [PATCH net-next v19 08/13] dpll: sit9531x: add support to get and
 set priority on input pins
From: netdev-bot+sashiko@kernel.org
To: arouhi@sitime.com
Cc: jiri@resnulli.us, ivecera@redhat.com, vadim.fedorenko@linux.dev,
 arkadiusz.kubalewski@intel.com, kuba@kernel.org, pabeni@redhat.com,
 davem@davemloft.net, edumazet@kernel.org, horms@kernel.org,
 willemb@google.com, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org,
 donald.hunter@gmail.com, lgirdwood@gmail.com, broonie@kernel.org,
 prabhakar.mahadev-lad.rj@bp.renesas.com, cjubran@nvidia.com,
 Oleg.Zadorozhnyi@devoxsoftware.com, netdev@vger.kernel.org,
 devicetree@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Wed, 23 Dec 2026 04:11:03 +0000
Message-ID: <179799906337.179043.13964482582080687634@kernel.org>
In-Reply-To: <20261218225925.63198-9-arouhi@sitime.com>
References: <20261218225925.63198-9-arouhi@sitime.com>
X-sashiko-severity: Medium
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

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] When a priority-table commit fails and no write-back is
  pending, sit9531x_prio_table_commit() (drivers/dpll/sit9531x/core.c,…

--

dpll: sit9531x: add support to get and set priority on input pins

This adds prio_get and prio_set callbacks for the input pins. The driver
keeps a configured priority per input and PLL and rebuilds the priority
table when the input is listed. Table writes now sample the lock state and
routed source before the forced holdover, and the poll also notifies when
a pin's priority changes.

> diff --git a/drivers/dpll/sit9531x/core.c b/drivers/dpll/sit9531x/core.c
> index bbe27afffd62d..92617543098da 100644
> --- a/drivers/dpll/sit9531x/core.c
> +++ b/drivers/dpll/sit9531x/core.c

[ ... ]

> @@ -1104,6 +1161,65 @@ static int sit9531x_prio_table_apply(struct sit9531x_dev *sitdev, u8 pll_idx,
>  	return sit9531x_prio_table_commit(sitdev, pll_idx, srcs, false);
>  }
>  

[ ... ]

> +int sit9531x_input_prio_set(struct sit9531x_dev *sitdev, u8 pll_idx,
> +			    u8 input_idx, u8 prio)
> +{

[ ... ]

> +	rc = sit9531x_prio_table_apply(sitdev, pll_idx, chan->prio_mask);
> +	/* Keep it only if the source is still listed and the table holds it */
> +	if (rc && (!(chan->prio_mask & BIT(input_idx)) ||
> +		   !sit9531x_prio_table_held(sitdev, pll_idx,
> +					     chan->prio_mask))) {
> +		chan->cfg_prio[input_idx] = old_prio;
> +		chan->cfg_known = old_known;
> +	} else if (rc) {
> +		/* The table took; the poll retries a failed holdover release */
> +		rc = 0;
> +	}
> +
> +	return rc;
> +}

[Severity: Medium]
Can cfg_prio and the hardware table get out of step after a failed commit
here?

When sit9531x_prio_table_commit() fails and no write-back is pending, it
reads the device table back and records that table as seen. It does not
reload cfg_prio from it:

drivers/dpll/sit9531x/core.c:sit9531x_prio_table_commit() {
    ...
	} else if (!sit9531x_prio_table_read(sitdev, pll_idx, now)) {
		sit9531x_prio_mask_build(sitdev, pll_idx, now);
		memcpy(chan->seen_srcs, now, sizeof(chan->seen_srcs));
		chan->seen_valid = true;
	}
    ...
}

The @seen_srcs kernel-doc in core.h calls it the "table last written or
read into @cfg_prio". The poll reseeds only when the read-back differs from
it:

drivers/dpll/sit9531x/core.c:sit9531x_chan_state_fetch() {
    ...
		if (!chan->seen_valid ||
		    memcmp(srcs, chan->seen_srcs, sizeof(chan->seen_srcs)))
			sit9531x_prio_cfg_seed(sitdev, pll_idx, srcs);
    ...
}

Suppose an I2C tool rewrites the table after the last poll, so the cached
prio_srcs is out of date. Then a prio_set or state_set request commits and
an I2C write fails partway through.

The rollback restores only the slots it wrote, using the old cached
prio_srcs. So the read-back holds the old cached slots followed by the
external tool's slots.

That read-back becomes seen_srcs, but cfg_prio is not updated. Every later
poll then compares equal and never calls sit9531x_prio_cfg_seed().

In sit9531x_input_prio_set(), sit9531x_prio_table_held() then compares the
table built from cfg_prio with the read-back prio_srcs. It finds a
difference, restores the old cfg_prio and returns the error, so the
mismatch stays.

sit9531x_dpll_input_pin_prio_get()->sit9531x_input_prio_get() reports
cfg_prio to userspace. That value would no longer match the order the
hardware uses. A source added by the external tool could show as
DPLL_PIN_STATE_SELECTABLE with a stale or default priority.

The next successful driver write would rebuild the table from the stale
cfg_prio and undo the external change. That seems to contradict the commit
message:

  A table rewritten by a profile reload, or by an I2C tool that restores
  the page select, becomes the new configuration.

The failure-path branch in sit9531x_prio_table_commit() came from the
previous patch ("dpll: sit9531x: implement input pin state on a DPLL").
This patch is the first to report cfg_prio through prio_get.

Should that branch also reload cfg_prio from the read-back, as the
@seen_srcs comment describes?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218225925.63198-1-arouhi%40sitime.com
